Updates for CONC 641 VSNM Updates for Light CONC 685

Det error handling corrected

Changed Document Status from

Node Detection Configuration per

 Det error handling corrected Bug fixes and editorial changes

 Revised Error Classification Added support for Car Wakeup Bug fixes and editorial changes

Revised Partial Networking

Extended Production Errors

Harmonization of API description

 Added Trigger Transmit feature Car Wakeup support completed Immediate TX Transmission

 Harmonization of API Minor corrections

Final to published

 Header file cleanup Minor corrections

channel

corrected

Editorial changes

Requirements

Editorial Changes

Minor changes

1 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Document Change History**

Document Title Specification of UDP Network

Management

**Date Release Changed by Change Description**

Release Management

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

**Document Identification No** 414

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Revised Spontaneous Transmission

Removed chapter(s) on change

Added updated production errors

 Support coordinated shutdown New traceability mechanism

Harmonization of NM interfaces

ComStack Harmonization

 Minor bug fixes Editorial Changes

Editorial changes

documentation

Networking

Editorial changes

Initial Release

Added support for Partial

**Document Change History**

**Date Release Changed by Change Description**

Management

Administration

Administration

Administration

Administration

Release

Release Management

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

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

3 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-6-0"></span>**1 Introduction and Functional Overview**

mode of the network.

[\[9\].](#page-8-2)

This document describes the concept, core functionality, optional features, interfaces and configuration issues of the AUTOSAR UDP Network Management (UdpNm). UdpNm is intended to be an optional feature. It is intended to work together with a TCP/IP Stack, independent of the physical layer of the communication system used. The AUTOSAR UDP Network Management is a hardware independent protocol that can be used on TCP/IP based systems (for limitations refer to chapter [4.1\)](#page-10-1). Its main purpose is to coordinate the transition between normal operation and bus-sleep

In addition to the core functionality optional features are provided e.g. to implement a service to detect all present nodes or to detect if all other nodes are ready to sleep. The UDP Network Management (UdpNm) function provides an adaptation between Network Management Interface (Nm) and a TCP/IP Stack (TCP/IP). For a general understanding of the AUTOSAR Network Management functionality please refer to

7 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Figure 1: Extended AUTOSAR Communication Stack.**

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*BSW* Basic Software *CWU* Car Wakeup *EthIf* Ethernet Interface *DET* Default Error Tracer *IP* Internet Protocol *NM* Network Management *PDU* Protocol Data Unit *PNL* Partial Network Learning

*SDU* Service Data Unit

*Term: Description:*

*PDU* 

*Repeat Message Request Bit Indication*

*transmission ability is disabled*

*Top-level PNC coordinator*

*Intermediate* 

*Subordinated PNC node*

*message*

*PN shutdown* 

*PNC coordinator*

*TCP* Transmission Control Protocol

*UDP* User Datagram Protocol *PNI* Partial Network Information *UdpNm* UDP Network Management

them.

*TCP/IP* A family of communication protocols used in computer networks

service UdpNm\_DisableCommunication.

Vector of a received NM message.

methodology of the NM algorithm.

This means that the NM message transmission has been disabled by the optional

UdpNm\_SoAdIfRxIndication finds the Repeat Message Bit set in the Control Bit

The top-level PNC coordinator is an ECU that acts as PNC gateway in the network

channels. If synchronized PNC shutdown is enabled, the top-level PNC coordinator triggers for these PNCs the shutdown, if no other ECU in the network request

and that handles at least one PNC as actively coordinated on all assigned

An intermediate PNC coordinator is an ECU that acts as PNC gateway in the network and that handles at least one PNC as passively coordinated on at least one assigned channel. If synchronized PNC shutdown is enabled, it forwards received shutdown requests for these PNCs to the corresponding actively

A subordinated PNC node is an ECU that acts not as a PNC coordinator at all in the network. It processes PN shutdown message as usual NM messages.

synchronized PNC shutdown across the PN topology. A PN shutdown message is as NM message which has PNSR bit in the control bit vector and all PNCs which

A top-level PNC coordinator transmit PN shutdown messages to indicate a

*NM PDU* Refers to the payload transmitted in a packet. It contains the NM User Data as well

as the Control Bit Vector and the Source Node Identifier. *NM Packet* Refers to an Ethernet Frame containing an IP as well as a UDP header in addition to the data (PDU) transmitted by the NM in the payload section. *NM Message* Most abstract term referring to any single information item transferred within the

*Bus-Off state* Refers to a situation where no cable is connected to the Ethernet HW.

*Description:*

*API* Application Programming Interface

*Acronym or Abbreviation:*

8 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

coordinated channels and starts their shutdown accordingly.

are indicated for a synchronized shutdown set to '1'.

<span id="page-8-0"></span>**3 Related documentation**

[1] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] Requirements on Network Management AUTOSAR\_SRS\_NetworkManagement.pdf

[4] Specification of Ethernet Interface AUTOSAR\_SWS\_EthernetInterface.pdf

[7] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[8] Specification of BSW Scheduler AUTOSAR\_SWS\_BSW\_Scheduler.pdf

AUTOSAR\_SWS\_ComManager.pdf

<span id="page-8-4"></span>[2] General Requirements on Basic Software Modules

[5] Specification of FlexRay Network Management AUTOSAR\_SWS\_FlexRayNetworkManagement.pdf

[6] Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes.pdf

<span id="page-8-2"></span>[9] Specification of Generic Network Management Interface

AUTOSAR\_SWS\_NetworkManagementInterface.pdf

<span id="page-8-3"></span>[10] Specification of Communication Manager

<span id="page-8-5"></span>[11] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

[12] Specification of Operating System

[13] Specification of Default Error Tracer AUTOSAR\_SWS\_Default ErrorTracer.pdf

[14] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

[15] Specification of Platform Types AUTOSAR\_SWS\_PlatformTypes.pdf

AUTOSAR\_SWS\_OS.pdf

<span id="page-8-1"></span>**3.1 Input documents** 

9 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[16] Specification of Compiler Abstraction AUTOSAR\_SWS\_CompilerAbstraction.pdf

[18] Specification of Socket Adaptor AUTOSAR\_SWS\_SocketAdaptor.pdf

[20] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-9-0"></span>**3.2 Related standards and norms**

[23] IEEE

<span id="page-9-1"></span>**3.3 Related specification**

[19] Requirements on Ethernet AUTOSAR\_SRS\_Ethernet.pdf

[17] Basic Software Module Description Template AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-9-2"></span>[21] General Specification of Basic Software Modules

AUTOSAR\_PRS\_NetworkManagementProtocol.pdf

http://www.opengroup.org/onlinepubs/000095399/

BSW General), which is also valid for UDP Network Management.

required specification for UDP Network Management.

[22] Specification of the AUTOSAR Network Management Protocol

[24] ISO 14229 Road Vehicles – Unified Diagnostic Services (UDS)

AUTOSAR provides a General Specification on Basic Software modules [\[21\]](#page-9-2) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

10 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

1. One instance of UdpNm is associated with only one NM-Cluster in one network. One NM-Cluster can have only one instance of UdpNm in one node. 2. One instance of UdpNm is associated with only one network within the same

[Figure 2](#page-10-3) presents an AUTOSAR NM stack within an example ECU belonging to two

3. UdpNm is only applicable for TCP/IP based systems.

**id AUTOSAR NM Stack over UDP**

**:Nm**

**:UdpNm :UdpNm**

**:SoAd**

<span id="page-10-3"></span>**Figure 2: AUTOSAR NM stack within an example ECU belonging to two UDP NM-clusters**

[SWS\_UdpNm\_00131]⌈ The AUTOSAR UdpNm algorithm shall support up to 250

Note: The AUTOSAR UdpNm algorithm can support an arbitrary number of nodes per NM-cluster (even more than default 250 nodes per cluster, if necessary) – it is only a matter of configuration, since the upper limit is not fixed and depends on the trade off between response time, fault-tolerance and resulted bus load configured for the AUTOSAR UdpNm coordination algorithm. This might depend on the physical

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-1"></span>**4.1 Limitations**

ECU.

UDP NM-clusters.

nodes per NM-Cluster by default.

**4.2 Applicability to car domains**

<span id="page-10-2"></span>layer used. ⌋()

N/A

11 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Det\_ReportError

<span id="page-11-0"></span>**5 Dependencies on other modules**

**Nm**

**UdpNm**

**SoAd**

**id UdpNm**

UdpNm\_\*

SoAd\_\*

<span id="page-11-1"></span>**5.1 File Structure**

<span id="page-11-2"></span>**5.1.1 Code File Structure**

UDP Network Management (UdpNm) uses services of the TCP/IP Stack and

provides services to the Generic Network Management Interface (Nm).

Nm\_\*

UdpNM\_\*

12 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Figure 3: Dependencies on other modules.**

[SWS\_UdpNm\_00081]⌈ The code file structure shall not be fully defined within this

These files shall contain all link time post build time configurable parameters.

⌋(SRS\_BSW\_00419, SRS\_BSW\_00346, SRS\_BSW\_00158, SRS\_BSW\_00308)

specification. However, the code file structure shall include the following files:

UdpNm\_PBcfg.c (for post build time configurable parameters)

UdpNm\_Lcfg.c (for link time configurable parameters)

AUTOSAR CP R20-11

**DET**

SWS\_UdpNm\_00468

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

<span id="page-12-0"></span>**6 Requirements traceability**

RS\_Nm\_00153 The Network Management shall

SRS\_BSW\_00005 Modules of the µC Abstraction

SRS\_BSW\_00006 The source code of software

dependent.

platforms.

SRS\_BSW\_00160 Configuration files of AUTOSAR

SRS\_BSW\_00161 The AUTOSAR Basic Software

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00168 SW components shall be tested

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00172 The scheduling strategy that is

SRS\_BSW\_00306 AUTOSAR Basic Software

system

abstraction layer

drivers or modules

higher software layers

SRS\_BSW\_00010 The memory consumption of all

detect present nodes

**Requirement Description Satisfied by**

optionally provide a possibility to

Layer (MCAL) may not have hard coded horizontal interfaces

modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler

Basic SW Modules shall be documented for a defined configuration for all supported

SRS\_BSW\_00158 - SWS\_UdpNm\_00081

Basic SW module shall be readable for human beings

shall provide a microcontroller abstraction layer which provides a standardized interface to

shall provide a hardware

service routines shall be done by the Operating System, complex

by a function defined in a common API in the Basis-SW

Components shall provide information about their dependency from faults, signal

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall be compiler and

SRS\_BSW\_00305 Data types naming convention SWS\_UdpNm\_NA\_00999

qualities, driver demands

13 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_00081

SWS\_UdpNm\_00081

platform independent

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

separate the interrupt frame definition from the service

AUTOSAR Basic Software Modules shall be enumerated

routines and functions that are running in interrupt context shall

Modules shall avoid the

instead of functions where source code is used and runtime

strictly separate error and status

shall be specified if it is called from interrupt context or not

provide an XML file that contains

contains all needed informations

Modules shall provide at least a

SRS\_BSW\_00347 A Naming seperation of different SWS\_UdpNm\_NA\_00999

basic set of module files

according specific rules

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_UdpNm\_NA\_00999

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00309 All AUTOSAR Basic Software

SRS\_BSW\_00314 All internal driver modules shall

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00325 The runtime of interrupt service

be kept short

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00331 All Basic Software Modules shall

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules shall

the meta data

SRS\_BSW\_00335 Status values naming convention

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00346 All AUTOSAR Basic Software

information

is critical

duplication of code

the C file

keyword

routine

14 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_00081

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

instances of BSW drivers shall

report wake-up reasons

return a module specific types

instances of BSW modules shall

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the DEM is fully

configuration parameter is implemented as "const" it should be placed into a separate c-file

interfaces shall be describable with the means of the SW-C

functions shall not be allowed to

template shall provide means to model the defined trigger conditions of schedulable

consistency of data which is shared between BSW modules

and documented in the BSW module description template

main processing functions for read/receive and write/transmit

startup of all Nodes at any Point

SRS\_BSW\_00429 Access to OS is restricted SWS\_UdpNm\_NA\_00999

be in place SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

SRS\_BSW\_00410 Compiler switches shall have defined values

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

operational.

SRS\_BSW\_00419 If a pre-compile time

SRS\_BSW\_00423 BSW modules with AUTOSAR

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00432 Modules should have separate

SRS\_Nm\_00046 It shall be possible to trigger the

data path

in Time.

objects

enter a wait state

Template

header file

be done

15 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

SWS\_UdpNm\_00379, SWS\_UdpNm\_00466,

SWS\_UdpNm\_00014, SWS\_UdpNm\_00111, SWS\_UdpNm\_00112, SWS\_UdpNm\_00113, SWS\_UdpNm\_00119, SWS\_UdpNm\_00120,

SWS\_UdpNm\_00315, SWS\_UdpNm\_00317, SWS\_UdpNm\_00377, SWS\_UdpNm\_00464,

SWS\_UdpNm\_00178, SWS\_UdpNm\_00215,

SWS\_UdpNm\_00045, SWS\_UdpNm\_00475

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_00467

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_00121, SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_00479

SWS\_UdpNm\_00216

SWS\_UdpNm\_00478

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SRS\_Nm\_00050 The NM shall provide the current state of NM

SRS\_Nm\_00052 The NM interface shall signal to

SRS\_Nm\_00054 There shall be a deterministic

switched off.

SRS\_Nm\_00137 NM shall perform communication

SRS\_Nm\_00142 NM shall guarantee an upper

by NM itself.

SRS\_Nm\_00144 NM shall support communication

SRS\_Nm\_00147 The NM algorithm shall be

SRS\_Nm\_00151 The Network Management

NM cluster

SRS\_Nm\_00153 The Network Management shall

SRS\_Nm\_00154 The Network Management API

SRS\_Nm\_02503 The NM API shall optionally give

SRS\_Nm\_02509 The NM interface shall signal to

SRS\_Nm\_02512 The NM shall give the possibility

active NM node

SRS\_Nm\_02540 The NM Control Bit Vector shall

SRS\_Nm\_02541 The Nm of intermediate PNC

received Nm frames.

bit.

anymore.

detect present nodes

communication bus

behavior.

the application that all other

time from the point where all nodes agree to go to bus sleep to the point where bus is

system error handling for errors that have impact on the NM

limit for the bus load generated

algorithm shall allow any node to integrate into an already running

optionally provide a possibility to

shall be independent from the

the possibility to send user data

the application that at least one other ECUs is not ready to sleep

to enable or disable the network management related communication configured for an

contain a PN shutdown request

coordinators shall evaluate the PN shutdown request bit of

clusters of up to 64 ECUs

processor independent.

ECUs are ready to sleep.

16 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

SWS\_UdpNm\_00474, SWS\_UdpNm\_00475, SWS\_UdpNm\_00476, SWS\_UdpNm\_00477,

SWS\_UdpNm\_00475

SWS\_UdpNm\_00480

SRS\_Nm\_02542 The NM of the top-level PNC

SRS\_Nm\_02545 NM shall handle requests for

one PNC is released

coordinator shall set the PN shutdown request bit if a least

synchronized PNC shutdown

17 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>**7.1 Coordination algorithm**

procedure itself, please refer to [\[10\].](#page-8-3)

by the following two key-requirements:

transition into the Bus-Sleep Mode shall be performed. ⌋()

seen from the point of view of one single node in the NM cluster. ⌋()

communication system.

defined as follows:

18 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

The AUTOSAR UdpNm is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient depending only on the UDP packets received and/or transmitted within the

The AUTOSAR UdpNm coordination algorithm is based on periodic NM packets, which are received by all nodes in the cluster via broadcast transmission. Reception of NM packets indicates that sending nodes want to keep the NM-cluster awake. If any node is ready to go to the Bus-Sleep Mode, it stops sending NM packets, but as long as NM packets from other nodes are received, it postpones transition to the Bus-Sleep Mode. Finally, if a dedicated timer elapses because no NM packets are

If any node in the NM-cluster requires bus-communication, it can keep the NMcluster awake by transmitting NM packets. For more details concerning the wakeup

The main concept of the AUTOSAR UdpNm coordination algorithm can be defined

[SWS\_UdpNm\_00087] ⌈ Every network node shall transmit periodic NM PDUs as

[SWS\_UdpNm\_00088] ⌈If UdpNmStayInPbsEnabled is disabled and bus communication in a UdpNm cluster is released and there are no Network Management PDUs on the bus for a configurable amount of time determined by UdpNmTimeoutTime + UdpNmWaitBusSleepTime (both configuration parameters)

The overall state machine of the AUTOSAR UdpNm coordination algorithm can be

[SWS\_UdpNm\_00089] ⌈ The AUTOSAR UdpNm state machine shall contain states, transitions and triggers required for the AUTOSAR UdpNm coordination algorithm as

**Note: A UML state chart of the AUTOSAR UdpNm state machine from the point of view of one single node in the NM cluster can be found in the API specifications chapter [8](#page-47-0)**

long as it requires bus-communication; otherwise it shall not transmit NM PDUs. ⌋()

received anymore, every node initiates transition to the Bus-Sleep Mode.

This chapter describes the operational modes of the AUTOSAR UdpNm coordination

[SWS\_UdpNm\_00092] ⌈ The AUTOSAR UdpNm shall contain three operational

[SWS\_UdpNm\_00093] ⌈ Changes of the AUTOSAR UdpNm operational modes shall

[SWS\_UdpNm\_00094] ⌈ The Network Mode shall consist of three internal states:

<span id="page-18-2"></span>[SWS\_UdpNm\_00095] ⌈ When the Network Mode is entered from Bus-Sleep Mode or Prepare Bus-Sleep Mode, by default, the Repeat Message State shall be entered.

[SWS\_UdpNm\_00096] ⌈ When the Network Mode is entered, the NM-Timeout Timer

[SWS\_UdpNm\_00097] ⌈ When the Network Mode is entered, the UdpNm shall notify

[SWS\_UdpNm\_00098] ⌈ Upon successful reception of an NM PDU (call of UdpNm\_SoAdIfRxIndication) in Network Mode, the NM-Timeout Timer shall be

[SWS\_UdpNm\_00099]⌈ Upon transmission of an NM PDU (call of UdpNm\_SoAdIfTxConfirmation with E\_OK) in the Network Mode, the NM-

<span id="page-18-1"></span>be signalled to the upper layer by means of call-back functions. ⌋()

<span id="page-18-0"></span>**7.2 Operational Modes**

Network Mode

**7.2.1 Network Mode**

shall be started. ⌋()

restarted. ⌋()

⌋()

modes visible at the modules interface:

Prepare Bus-Sleep Mode

Bus-Sleep Mode ⌋()

Repeat Message State Normal Operation State

Ready Sleep State ⌋()

the upper layer by calling Nm\_NetworkMode. ⌋()

successful Network Management PDU transmission.

Timeout Timer shall be restarted. ⌋()

algorithm.

19 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Note: As no transmission confirmation is available from the SoAd or the TCP/IP stack it is assumed that each Network Management PDU transmission request results in a

[SWS\_UdpNm\_00206] ⌈ The NM-Timeout Timer shall be reset every time it is started

[SWS\_UdpNm\_00468] {DRAFT} ⌈ If function UdpNm\_PnLearningRequest is called on a channel where UdpNmDynamicPncToChannelMappingEnabled is set to TRUE and UdpNm is in the Network Mode the UdpNm module shall set the Repeat Message Bit and the Partial Network Learning Bit in the [CBV](#page-41-1) to 1 on this channel and

[SWS\_UdpNm\_00469] {DRAFT} ⌈ If the bits Partial Network Learning and Repeat Message Request both are received with value 1 on a channel where UdpNmDynamicPncToChannelMappingEnabled is set to TRUE and UdpNm is in the Network Mode the UdpNm module shall set the Partial Network Learning Bit in the [CBV](#page-41-1) to 1 on this channel and change to or restart the Repeat Message State. ⌋()

For nodes that are not in passive mode (refer to chapter [7.7.3\)](#page-30-0) the Repeat Message State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible for the other nodes on the network. Additionally it ensures that any node stays active for a minimum amount of time (UdpNmRepeatMessageTime). Optionally it can be used for detection of present

[SWS\_UdpNm\_00100] ⌈ When the Repeat Message State is entered from Bus-Sleep Mode, Prepare-Bus-Sleep Mode, Normal Operation State or Ready Sleep State transmission of NM packets shall be (re-) started unless passive mode is enabled. ⌋()

[SWS\_UdpNm\_00101] ⌈ When the NM-Timeout Timer expires in the Repeat

[SWS\_UdpNm\_00102] ⌈ The NM shall stay in the Repeat Message State for a configurable amount of time determined by the UdpNmRepeatMessageTime (configuration parameter); after that time the Repeat Message State shall be left. ⌋()

[SWS\_UdpNm\_00103] ⌈ When Repeat Message State is left, the Normal Operation State shall be entered, if the network has been requested (see

[SWS\_UdpNm\_00106] ⌈ When Repeat Message State is left, the Ready Sleep State

shall be entered, if the network has been released (see [SWS\\_UdpNm\\_00105\)](#page-24-3). ⌋()

Message State, the NM-Timeout Timer shall be restarted. ⌋()

change to or restart the Repeat Message State.⌋(RS\_Nm\_00153)

or restarted. ⌋()

nodes.

**7.2.1.1 Repeat Message State**

[SWS\\_UdpNm\\_00104\)](#page-24-2). ⌋()

20 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00107] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE UdpNm

⌈ If UdpNmDynamicPncToChannelMappingSupport is set to TRUE UdpNm shall clear the Partial Network Learning Bit when leaving the Repeat Message State. ⌋()

The Normal Operation State ensures that any node can keep the NM-cluster awake

[SWS\_UdpNm\_00116] ⌈ When the Normal Operation State is entered from Ready Sleep State, transmission of NM PDUs shall be started unless passive mode is

[SWS\_UdpNm\_00117] ⌈ When the NM-Timeout Timer expires in the Normal

[SWS\_UdpNm\_00118] ⌈ When the network is released and the current state is Normal Operation State, the Normal Operation State shall be left and the Ready

<span id="page-20-0"></span>[SWS\_UdpNm\_00119] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE and Repeat Message Request bit is received in the Normal Operation State, UdpNm shall

<span id="page-20-1"></span>[SWS\_UdpNm\_00120] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Normal Operation State,

[SWS\_UdpNm\_00121] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Normal Operation State,

enabled or the NM message transmission ability has been disabled. ⌋()

Operation State, the NM-Timeout Timer shall be restarted. ⌋()

Sleep state shall be entered (refer to [SWS\\_UdpNm\\_00105\)](#page-24-3). ⌋()

UdpNm shall enter Repeat Message State. ⌋(SRS\_Nm\_00153)

UdpNm shall set the Repeat Message Bit. ⌋(SRS\_Nm\_00153)

enter Repeat Message State. ⌋(SRS\_Nm\_00153)

**7.2.1.3 Ready Sleep State**

awake.

shall clear the Repeat Message Bit when leaving Repeat Message State. ⌋()

[SWS\_UdpNm\_00470] {DRAFT}

**7.2.1.2 Normal Operation State**

as long as the network functionality is required.

21 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

The Ready Sleep State ensures that any node in the NM-cluster waits with transition to the Prepare Bus-Sleep Mode as long as any other node keeps the NM-cluster

[SWS\_UdpNm\_00108] ⌈ When the Ready Sleep State is entered from Repeat Message State or Normal Operation State, transmission of NM PDUs shall be

Note: If passive mode is enabled no NM PDUs are transmited, no action is required.

[SWS\_UdpNm\_00109] ⌈ When the NM-Timeout Timer expires in the Ready Sleep State, the Ready Sleep State shall be left and the Prepare Bus-Sleep Mode shall be

[SWS\_UdpNm\_00110] ⌈ When the network is requested and the current state is the Ready Sleep State, the Ready Sleep State shall be left and the Normal Operation

<span id="page-21-1"></span>[SWS\_UdpNm\_00111] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE and Repeat Message Request bit is received in the Ready Sleep State, UdpNm shall

<span id="page-21-2"></span>[SWS\_UdpNm\_00112] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Ready Sleep State,

[SWS\_UdpNm\_00113] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Ready Sleep State,

The purpose of the Prepare Bus Sleep state is to ensure that all nodes have time to stop their network activity before the Bus Sleep state is entered. Bus activity is calmed down (i.e. queued messages are transmitted in order to empty all Tx-buffers)

[SWS\_UdpNm\_00114] ⌈ When Prepare Bus-Sleep Mode is entered, the UdpNm

[SWS\_UdpNm\_00115] ⌈ If UdpNmStayInPbsEnabled is disabled UdpNm shall stay in the Prepare Bus-Sleep Mode for a configurable amount of time determined by the UdpNmWaitBusSleepTime (configuration parameter); after that time the Prepare

and finally there is no activity on the bus in the Prepare Bus-Sleep Mode.

shall notify the upper layer by calling Nm\_PrepareBusSleepMode. ⌋()

Bus-Sleep Mode shall be left and the Bus-Sleep Mode shall be entered.⌋()

State shall be entered (refer to [SWS\\_UdpNm\\_00104\)](#page-24-2). ⌋()

UdpNm shall enter Repeat Message State. ⌋(SRS\_Nm\_00153)

<span id="page-21-0"></span>UdpNm shall set the Repeat Message Bit. ⌋(SRS\_Nm\_00153)

enter Repeat Message State. ⌋(SRS\_Nm\_00153)

**7.2.2 Prepare Bus-Sleep Mode**

stopped. ⌋()

entered. ⌋()

22 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Note:** This requirement implicitly contains that if UdpNmStayInPbsEnabled is enabled UdpNm will never be left due to a timeout, i.e. UdpNm will stay in Prepare Bus-Sleep Mode until either ECU goes to Power Off or any restart reason applies

[SWS\_UdpNm\_00124] ⌈ Upon successful reception of an NM PDU in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be entered; by default the Repeat Message State is entered (refer to

[SWS\_UdpNm\_00123] ⌈When the network is requested in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be entered; by default the Repeat Message State is entered (refer to

[SWS\_UdpNm\_00122] ⌈When the network has been requested (see [SWS\\_UdpNm\\_00104\)](#page-24-2) in the Prepare Bus-Sleep Mode and the UdpNm module has entered Network Mode and if UdpNmImmediateRestartEnabled (configuration parameter) is TRUE, the UdpNm module shall transmit a Network Management

Rationale: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above transition into the Bus-Sleep Mode shall be

Caused by the transmission offset for Network Management PDUs in UdpNm, the transmission of the first Network Management PDU in Repeat Message State can be delayed significantly. In order to avoid a delayed re-start of the network the

Note: If UdpNmImmediateRestartEnabled is TRUE and a wake-up line is used, a burst of Network Management PDUs occurs if all network nodes get a network

The purpose of the Bus-Sleep state is to reduce power consumption in the node,

The communication controller is switched to sleep mode, respective wakeup mechanisms are activated and finally power consumption is reduced to the adequate

If UdpNmStayInPbsEnabled is disabled and configurable amount of time determined by the UdpNmTimeoutTime + UdpNmWaitBusSleepTime (both configuration parameters) is identically configured for all nodes in the network

avoided and bus-communication shall be restored as fast as possible.

transmission of a Network Management PDU can be requested immediately.

(e.g. see following requirements).

SWS\_UdpNm\_00095).⌋()

SWS\_UdpNm\_00095)⌋()

<span id="page-22-0"></span>request in Prepare Bus-Sleep Mode.

when no messages are to be exchanged.

**7.2.3 Bus-Sleep Mode**

level in the Bus-Sleep Mode.

PDU.⌋()

23 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

management cluster, all nodes in the network management cluster that are coordinated with use of the AUTOSAR NM algorithm perform the transition into the

Note: The parameters UdpNmTimeoutTime and UdpNmWaitBusSleepTime should

Depending on the specific implementation, transition into the Bus-Sleep Mode takes place approximately at the same time. The time jitter experienced for this transition

NM-task cycle time (if tasks are not synchronized with a global time),

For a best case estimation only oscillator drift should be taken into account for a configurable amount of time determined by the value UdpNmTimeoutTime +

[SWS\_UdpNm\_00126] ⌈ When Bus-Sleep Mode is entered, the UdpNm shall notify the upper layer by calling Nm\_BusSleepMode; this shall not be the case if Bus-Sleep

[SWS\_UdpNm\_00127] ⌈ When the UdpNm module receives successfully Network Management PDU in the Bus-Sleep Mode (call of UdpNm\_SoAdIfRxIndication), the UdpNm module shall notify the upper layer by calling the callback function

Rationale: To avoid race conditions and state inconsistencys between Network and Mode Management, UdpNm will not automatically perform the transition from Bus-Sleep Mode to Network Mode. UdpNm will only inform the upper layers which have to make the wake-up decision. NM packet reception in Bus-Sleep Mode must be handled depending on the current state of the ECU shutdown or startup process.

[SWS\_UdpNm\_00128] ⌈ If UdpNm\_PassiveStartUp is called in the Bus-Sleep Mode or Prepare Bus Sleep Mode, the UdpNm module shall enter the Network Mode; by default the Repeat Message State is entered (refer to

Note: In the Prepare Bus-Sleep Mode and Bus-Sleep Mode is assumed that the

[SWS\_UdpNm\_00129]: ⌈When the network is requested in Bus-Sleep Mode, the UdpNm module shall enter the Network Mode; by default the UdpNm module shall

network is released, unless bus communication is explicitly requested.

NM PDUs waiting time in the Tx-queue (if transmission confirmation is made

Bus-Sleep Mode at approximately the same time.

internal clock precision (oscillator's drift),

UdpNmWaitBusSleepTime (both configuration parameters).

immediately after transmit request).

Mode is entered by default at initialization. ⌋()

[SWS\\_UdpNm\\_00095](#page-18-2) and [SWS\\_UdpNm\\_00104\)](#page-24-2). ⌋()

Nm\_NetworkStartIndication. ⌋()

depends on the following factors:

have the same values within all network nodes of the NM-cluster.

24 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

enter the Repeat Message State (refer to [SWS\\_UdpNm\\_00095](#page-18-2) and

Network states (i.e. 'requested' and 'released') are two additional states of the AUTOSAR UdpNm state machine that exist in parallel to the state machine. Network states denote, whether the software components need to communicate on the bus (the network state is then 'requested'); or whether the software components don't have to communicate on the bus (the bus network state is then 'released'); note that if the network is released an ECU may still communicate because some other ECU

<span id="page-24-2"></span>[SWS\_UdpNm\_00104] ⌈The function call UdpNm\_NetworkRequest shall request

<span id="page-24-3"></span>[SWS\_UdpNm\_00105] ⌈ The function call UdpNm\_NetworkRelease shall release

[SWS\_UdpNm\_00141] ⌈ After successful initialization the Network Management

Note: The UdpNm module should be initialized after SoAd is initialized and before

[SWS\_UdpNm\_00143] ⌈ When initialized, by default, the UdpNm module shall set

[SWS\_UdpNm\_00144] ⌈ When initialized, by default, the UdpNm module shall enter

[SWS\_UdpNm\_00145] ⌈If AUTOSAR UdpNm is not initialized it shall not prohibit bus

[SWS\_UdpNm\_00060] ⌈The function UdpNm\_Init shall select the active configuration set by means of a configuration pointer parameter being passed (see

the network. I.e. the UdpNm module shall change network state to 'requested'.⌋()

<span id="page-24-1"></span>the network. I.e. the UdpNm module shall change network state to 'released'. ⌋()

<span id="page-24-0"></span>[SWS\\_UdpNm\\_00104\)](#page-24-2).⌋()

**7.3 Network states** 

still request the network.

**7.4 Initialization**

state shall be set to BusSleep Mode. ⌋()

the network state to 'released'. ⌋()

the Bus-Sleep Mode. ⌋()

traffic. ⌋()

[8.3.1\)](#page-49-1).

⌋()

any other network management service is called.

25 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00033] ⌈After initialization the transmission of NM messages shall be

[SWS\_UdpNm\_00025] ⌈After initialization each byte of the user data bytes shall be

<span id="page-25-3"></span>[SWS\_UdpNm\_00085] ⌈After initialization the Control Bit Vector shall be set to 0x00.

[SWS\_UdpNm\_00148] ⌈ All instances of UDP NM on different ECUs in one NM

[SWS\_UdpNm\_00146] ⌈ The AUTOSAR UdpNm coordination algorithm shall be processor independent, meaning it shall not rely on any processor specific hardware support and thus shall be realizable on any processor architecture that is within the

[SWS\_UdpNm\_00246] ⌈ The configuration parameter UdpNmTimeoutTime shall

[SWS\_UdpNm\_00247] ⌈ The configuration parameter UdpNmRepeatMessageTime

[SWS\_UdpNm\_00248] ⌈ The configuration parameter UdpNmWaitBusSleepTime

[SWS\_UdpNm\_00249] ⌈ The optional configuration parameter UdpNmRemoteSleepIndTime shall determine the AUTOSAR UdpNm timing

shall determine the AUTOSAR UdpNm timing parameter Wait Bus-Sleep Time. ⌋()

shall determine the AUTOSAR UdpNm timing parameter Repeat Message Time. ⌋()

determine the AUTOSAR UdpNm timing parameter NM-Timeout Time. ⌋()

<span id="page-25-0"></span>cluster shall use the same UDP receive port.⌋()

parameter Remote Sleep Indication Time. ⌋()

stopped.

set to 0xFF. ⌋()

**7.5 Execution**

<span id="page-25-2"></span>scope of AUTOSAR. ⌋()

**7.5.2 Timing parameters** 

<span id="page-25-1"></span>**7.5.1 Processor architecture**

⌋()

⌋()

26 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-26-0"></span>**7.6 Communication Scheduling**

NM message transmission ability is enabled.

means of UdpNmPassiveModeEnabled (see chapter [10.2\)](#page-74-2). ⌋()

<span id="page-26-1"></span>**7.6.1 NM Message Transmission**

able to shut down synchronously.

Management PDUs periodically. ⌋()

"Normal Operation State".

the repeat message state. ⌋()

NM messages.

UdpNmPassiveModeEnabled is FALSE.

27 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00334] ⌈When entering the Repeat Message State from Bus Sleep Mode or Prepare Bus Sleep Mode because of UdpNm\_NetworkRequest() (active wakeup) and if UdpNmImmediateNmTransmissions is greater zero, the NM PDUs shall be transmitted using UdpNmImmediateNmCycleTime as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the transmission the Message Cycle Timer shall be reloaded with

Note: The transmission mechanisms described in this chapter are only relevant if the

[SWS\_UdpNm\_00072] ⌈ The transmission of NM messages shall be configurable by

Note: Passive nodes do not transmit NM messages, i.e. they can not actively influence the shut down decision, but they do receive NM message in order to be

Note: The transmission mechanisms described in this chapter are only relevant if

[SWS\_UdpNm\_00237] ⌈ The UdpNm module shall provide the periodic transmission mode. In this transmission mode the UdpNm module shall send Network

Note: The periodic transmission mode is used in the "Repeat Message State" and

[SWS\_UdpNm\_00005] ⌈If the Repeat Message State is not entered via UdpNm\_NetworkRequest OR UdpNmImmediateNmTransmissions is zero the transmission of NM PDU shall be delayed by UdpNmMsgCycleOffset after entering

Note: This requirement covers also the case if Repeat Message State is entered from Network Operation State or Ready Sleep State due to Repeat Message Request or Bit (see [SWS\\_UdpNm\\_00111,](#page-21-1) [SWS\\_UdpNm\\_00112,](#page-21-2) [SWS\\_UdpNm\\_00119,](#page-20-0) [SWS\\_UdpNm\\_00120\)](#page-20-1). This means that in this case the immediate transmission is not used (even if UdpNmImmediateNmTransmissions > 0 and independent from configuration of UdpNmPnHandleMultipleNetworkRequests) i.e. UdpNmMsgCycleOffset will always be applied. This mechanism prevents bursts of

UdpNmImmediateNmCycleTime. The UdpNmMsgCycleOffset shall not be

[SWS\_UdpNm\_00006] ⌈If Normal Operation State is entered from Ready Sleep State

[SWS\_UdpNm\_00454] ⌈If UdpNmPnHandleMultipleNetworkRequests is set to TRUE UdpNm\_NetworkRequest shall trigger a state transition from Network Mode to Repeat Message state. If PDU transmission ability is enabled the NM PDUs shall be transmitted using UdpNmImmediateNmCycleTime as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the transmission the Message Cycle Timer shall be reloaded with UdpNmImmediateNmCycleTime. The UdpNmMsgCycleOffset shall not be

Note: UdpNmImmediateNmTransmissions has to be greater zero in this case due

[SWS\_UdpNm\_00330] ⌈If NM PDUs shall be transmitted with UdpNmImmediateNmCycleTime (See SWS\_UdpNm\_00334 and SWS\_UdpNm\_00454), UdpNm shall ensure that UdpNmImmediateNmTransmissions (including first immediate transmission) with this timing are requested successfully. If a transmission request to SoAd fails (E\_NOT\_OK is returned), UdpNm shall retry the transmission request in the next main function. Afterwards UdpNm shall continue transmitting NM PDUs using the

Note: While transmitting NM PDUs using the UdpNmImmediateNmCycleTime no other Nm PDUs shall be transmitted (i.e. the UdpNmMsgCycleTime transmission

[SWS\_UdpNm\_00032] {DRAFT} ⌈ If transmission of NM PDUs has been started, the UdpNm Message Cycle Timer expires and when UdpNmSynchronizedPncShutdownEnabled is set to either FALSE or if set to TRUE and no request for a synchronized PNC shutdown is pending, then the UdpNm

<span id="page-27-0"></span>[SWS\_UdpNm\_00472] {DRAFT} ⌈ If transmission of NM PDUs has been started, the UdpNm Message Cycle Timer expires and UdpNmSynchronizedPncShutdownEnabled is set to TRUE and requests for synchronized PNC shutdown are pending, the transmission of the NM PDU shall be postponed to the next corresponding UdpNm\_Mainfunction\_<Instance Id> call. ⌋()

modul shall transmit an NM PDU by calling SoAd\_IfTransmit. ⌋()

the transmission of NM PDUs shall be started immediately. ⌋()

applied in this case. ⌋()

applied in this case. ⌋()

to [ECUC\\_UdpNm\\_00075.](#page-85-0)

UdpNmMsgCycleTime. ⌋()

cycle is stopped).

**Note:**

28 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

 The synchronized PNC shutdown has to be sent immediately and therefore processing of cylic NM messages transmitted with UdpNmMsgCycleTime has to be delayed. In rare cases this could lead to a delay of more than one main

 The NM timing has to consider that an NM message transmitted with UdpNmMsgCycleTime may be delayed for more than one main function cycle time. Therefore the following condition has to be fulfilled to tolerate multiple

(UdpNmPnResetTime – UdpNmMsgCycleTime) > n \* UdpNmMainFunctionPeriod, where n denotes the number of tolerated

delays before the PnResetTime expires, if no NM message is received.

[SWS\_UdpNm\_00040] ⌈ If the UdpNm Message Cycle Timer expires it shall be

[SWS\_UdpNm\_00051] ⌈ If transmission of NM PDUs has been stopped the UdpNm

[SWS\_UdpNm\_00007] ⌈ If parameter UdpNmRetryFirstMessageRequest (see [ECUC\\_UdpNm\\_00085\)](#page-91-0) is TRUE and if the first transmit request after transition from Bus Sleep to Repeat Message State is not accepted by SoAd, the message request shall be repeated in the next main function until one transmit request is accepted by

Note: This feature can be used in case of partial network wakeup filter to avoid a blocking of all messages in case of passive start-up and first message request is not accepted by SoAd due to EthSM could not enable transmission path fast enough

[SWS\_UdpNm\_00379] ⌈ If UdpNm\_SoAdIfTxConfirmation is called with result E\_NOT\_OK, UdpNm shall call the function Nm\_TxTimeoutException. ⌋

If an NM message has been successfully received, the SoAd will call

[SWS\_UdpNm\_00035] ⌈ Upon a call of UdpNm\_SoAdIfRxIndication, the UdpNm module shall copy the data of the Network Management PDU referenced in the

function cycle time.

delays of those NM Messages:

restarted with UdpNmMsgCycleTime. ⌋()

Message Cycle Timer shall be canceled. ⌋()

(e.g. in case of asynchronous transceiver handling).

SoAd. ⌋()

<span id="page-28-0"></span>(SRS\_Nm\_00137)

**7.6.2 NM Message Reception**

UdpNm\_SoAdIfRxIndication.

function parameter to an internal buffer. ⌋()

(configuration parameter) is TRUE. ⌋()

29 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00037] ⌈ When an NM PDU has been received, the Nm function Nm\_PduRxIndication shall be called, if UdpNmPduRXIndicationEnabled

<span id="page-29-0"></span>**7.7 Additional features**

parameter). ⌋()

<span id="page-29-1"></span>**7.7.1 Detection of Remote Sleep Indication (optional)**

in Normal Operation State will still keep the bus awake.

Sleep Indication') by calling Nm\_RemoteSleepIndication. ⌋()

Cancellation') by calling Nm\_RemoteSleepCancellation. ⌋()

Sleep Cancellation') by calling Nm\_RemoteSleepCancellation. ⌋()

<span id="page-29-2"></span>shall not be executed and E\_NOT\_OK shall be returned. ⌋()

**7.7.2 User Data (optional)**

The "Remote Sleep Indication" denotes a situation, where a node in Normal Operation State finds all other nodes in the cluster are ready to sleep. The node still

[SWS\_UdpNm\_00149] ⌈ Detection of remote sleep indication shall be statically configurable with use of the UdpNmRemoteSleepIndEnabled switch (configuration

[SWS\_UdpNm\_00150] ⌈ If no NM PDUs are received in the Normal Operation State for a configurable amount of time determined by the UdpNmRemoteSleepIndTime (configuration parameter), the NM shall notify the Generic Network Management Interface that all other nodes in the cluster are ready to sleep (the so-called 'Remote

[SWS\_UdpNm\_00151] ⌈ If Remote Sleep Indication has been previously detected and if an NM PDU is received in the Normal Operation State or Ready Sleep State again, the NM shall notify the Generic Network Management Interface that some nodes in the cluster are not ready to sleep anymore (the so-called 'Remote Sleep

[SWS\_UdpNm\_00152] ⌈ If Remote Sleep Indication has been previously detected and if Repeat Message State is entered from Normal Operation State or Ready Sleep State, the UdpNm shall notify the Generic Network Management Interface that some nodes in the cluster are not ready to sleep anymore (the so-called 'Remote

[SWS\_UdpNm\_00154] ⌈ The NM shall reject a check of Remote Sleep Indication in Bus-Sleep Mode, Prepare Bus-Sleep Mode and Repeat Message State; the service

[SWS\_UdpNm\_00158] ⌈ Support of NM user data shall be statically configurable

using the UdpNmUserDataEnabled switch (configuration parameter). ⌋()

30 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00159] ⌈ When UdpNm\_SetUserData is called, the NM user data for NM packets transmitted next on the bus shall be set; operation of setting the NM user

[SWS\_UdpNm\_00160] ⌈ When UdpNm\_GetUserData is called, the NM user data contained in the payload of the most recently received NM PDU shall be provided;

Note: If NM user data is configured it will be sent for sure in the Repeat Message

[SWS\_UdpNm\_00312] ⌈ If UdpNmComUserDataSupport is enabled the API

[SWS\_UdpNm\_00317] ⌈ If UdpNmComUserDataSupport is enabled and NM-PDU is not configured for triggered transmission in SoAd (SoAdBswModules/SoAdIfTriggerTransmit = FALSE), the UdpNm shall collect the NM User Data from the referenced NM I-PDU by calling PduR\_UdpNmTriggerTransmit and combine the user data with the further NM bytes each time before it requests the transmission of the corresponding NM

Note: In case of triggered transmission no data is needed at the transmission request, just the length is needed. The data will be collected within UdpNm\_SoAdIfTriggerTransmit (see chapter [8.4.3](#page-65-1) 

[SWS\_UdpNm\_00464] ⌈ If UdpNmComUserDataSupport is enabled and if UdpNm is in RepeatMessage state or NormalOperation state and if UdpNm\_Transmit is called, UdpNm shall request an additional transmission of the NM PDU with the

In Passive Mode the node is only receiving NM messages but not transmitting any

[SWS\_UdpNm\_00161] ⌈ Passive Mode shall be statically configurable with use of the

UdpNmPassiveModeEnabled switch (configuration parameter). ⌋()

operation of providing the NM user data shall guarantee data consistency. ⌋()

State. In Ready Sleep State the user data will not be sent.

UdpNm\_SetUserData shall not be available. ⌋()

message. ⌋(SRS\_Nm\_02503)

[UdpNm\\_SoAdIfTriggerTransmit\)](#page-65-1).

<span id="page-30-0"></span>current user data. ⌋(SRS\_Nm\_02503)

**7.7.3 Passive Mode (optional)**

instances within one ECU. ⌋()

NM messages.

data shall guarantee data consistency. ⌋()

31 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00162] ⌈ Passive Mode shall be statically configured consistent for all

[SWS\_UdpNm\_00163] ⌈ If Passive Mode is used (configuration parameter

(configuration parameter UdpNmBusSynchronizationEnabled)

(configuration parameter UdpNmRemoteSleepIndEnabled)

(configuration parameter UdpNmNodeDetectionEnabled) ⌋()

<span id="page-31-0"></span>**7.7.4 State change notification (optional)**

<span id="page-31-1"></span>UdpNmStateChangeIndEnabled is TRUE). ⌋()

shall disable the NM PDU transmission ability. ⌋()

long as the NM PDU transmission ability is disabled.

or a wrong usage of communication control.

**7.7.5 Communication Control (optional)**

Bus Synchronization

Remote Sleep Indication

Node Detection

[SWS\_UdpNm\_00166] ⌈ All changes of the AUTOSAR UdpNm states shall be notified to the upper layer by calling Nm\_StateChangeNotification if the callback Nm\_StateChangeNotification is enabled (configuration parameter

[SWS\_UdpNm\_00168] ⌈ Communication Control shall be statically configurable with

[SWS\_UdpNm\_00170] ⌈ The optional service UdpNm\_DisableCommunication

Note: The NM coordination algorithm cannot work correctly if NM PDU transmission ability is disabled. Therefore it has to be ensured that the ECU is not shutdown as

If UdpNm\_NetworkRelease is called and NM PDU transmission ability has been disabled, ECU will shut down. This ensures that ECU can shut down also in case of race conditions (e.g. diagnostic session left shortly before enabling communication)

[SWS\_UdpNm\_00172] ⌈ The optional service UdpNm\_DisableCommunication

[SWS\_UdpNm\_00173] ⌈ When the Network Management PDU transmission ability is disabled, the UdpNm module shall stop the UdpNm Message Cycle Timer in order to

shall return E\_NOT\_OK, if the current mode is not Network Mode. ⌋()

stop the transmission of Network Management PDUs. ⌋()

use of the UdpNmComControlEnabled switch (configuration parameter). ⌋()

UdpNmPassiveModeEnabled) the following options must not be used:

32 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00174] ⌈ When the NM PDU transmission ability is disabled, the NM-

[SWS\_UdpNm\_00175] ⌈ When the NM PDU transmission ability is disabled, the

[SWS\_UdpNm\_00178] ⌈ When the Network Management PDU transmission ability is enabled, the transmission of NM PDUs shall be started latest within the next NM

[SWS\_UdpNm\_00179] ⌈ When the NM PDU transmission ability is enabled, the NM-

[SWS\_UdpNm\_00180] ⌈ When the NM PDU transmission ability is enabled, the

[SWS\_UdpNm\_00181] ⌈ The optional service UdpNm\_RequestBusSynchronization shall return E\_NOT\_OK if the NM PDU

When having more than one coordinator connected to the same bus a special bit in

the CBV, the NmCoordinatorSleepReady bit is used to indicate that the main

coordinator requests to start shutdown sequence. The main functionality of the

[SWS\_UdpNm\_00320] ⌈If the UdpNm called NM\_CoordReadyToSleepIndication and is still in Network Mode it shall notify the Nm by calling Nm\_CoordReadyToSleepCancellation on the first reception of a NM message with the NmCoordinatorSleepReady bit (see [CBV\)](#page-41-1) set it to 0

[SWS\_UdpNm\_00364] ⌈If UdpNm has entered Network mode or called Nm\_CoordReadyToSleepCancellation before it shall notify the NM by calling Nm\_CoordReadyToSleepIndication on the first reception of NM message with

detection of Remote Sleep Indication Timer shall be suspended. ⌋()

detection of Remote Sleep Indication Timer shall be resumed. ⌋()

**7.7.6 NM Coordinator synchronization support (optional)**

the NmCoordinatorSleepReady bit (see [CBV\)](#page-41-1) set to 1

Timeout Timer shall be stopped. ⌋()

main function. ⌋(SRS\_Nm\_02512)

Timeout Timer shall be restarted. ⌋()

<span id="page-32-0"></span>transmission ability is disabled. ⌋()

algorithm is described in the Nm module.

⌋()

⌋()

33 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00321] ⌈If UdpNmCoodinatorSyncSupport is set to TRUE and the API UdpNm\_SetSleepReadyBit is called UdpNm shall set the "NM Coordinator Sleep Ready Bit" bit to passed value and trigger a single Network Management

[SWS\_UdpNm\_00322] ⌈The API UdpNm\_SetSleepReadyBit() and the feature "Coordinated Bus Shutdown" shall only be available if

[SWS\_UdpNm\_00328]⌈ If the UdpNmPnEnabled is FALSE, the UdpNm shall perform the normal Rx Indication handling and the partial networking extensions shall be

[SWS\_UdpNm\_00329] ⌈If UdpNmPnEnabled is TRUE, the PNI bit in the received NM-PDU is 0 and UdpNmAllNmMessagesKeepAwake is TRUE, the UdpNm module shall perform the normal Rx Indication handling and omitting the extensions for

[SWS\_UdpNm\_00462]⌈ If UdpNmPnEnabled is TRUE, the PNI bit in the received NM-PDU is 0 and UdpNmAllNmMessagesKeepAwake is FALSE, the UdpNm module

[SWS\_UdpNm\_00331] ⌈If UdpNmPnEnabled is TRUE and the PNI bit in the received NM-PDU is 1, UdpNm module shall process the Partial Networking Information of the

[SWS\_UdpNm\_00473] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled is TRUE, the PNI bit in the received NM-PDU is 1, the PNSR bit in the received NM-PDU is 1 and the corresponding ComMChannel configured via UdpNmComMNetworkHandleRef where this NM-PDU was received is actively coordinated (ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_ACTIVE), then the UdpNm module shall ignore the received NM-PDU. Additionally, the UdpNm

UdpNmCoordinatorSyncSupport is set to TRUE.⌋()

<span id="page-33-0"></span>**7.8 Partial Networking**

<span id="page-33-1"></span>**7.8.1 Rx Handling of NM PDUs**

shall ignore the received NM-PDU. ⌋()

to the Default Error Tracer

NM-PDU as described in chapter [7.8.3](#page-35-0) to [7.8.5.](#page-38-0)⌋()

PDU.⌋()

disabled.⌋()

partial networking.⌋()

module shall:

⌋()

34 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

report the runtime error UDPNM\_E\_INVALID\_PN\_SYNC\_SHUTDOWN\_REQUEST

 request a transmission of a NM-PDU with the current PN information lastet in the next main function call of the affected UdpNm-Channel, If UdpNmTopLevelPncCoordinatorErrorReactionEnabled is set to TRUE

[SWS\_UdpNm\_00332]⌈If UdpNmPnEnabled is TRUE the UdpNm module shall set

[SWS\_UdpNm\_00333] ⌈If UdpNmPnEnabled is FALSE the UdpNm module shall set

[SWS\_UdpNm\_00474] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled is set to TRUE and the UdpNm module is indicated via UdpNm\_RequestSynchronizedPncShutdown, the UdpNm module shall store the given PNC (pncId) per given UdpNm-Channel (nmChannelHandle) as pending

**Note:** The aggregation of all PNCs which are requested for a synchronized PNC shutdown and the transmission as PN shutdown message (set the PNSR bit in the [CBV](#page-41-1) to 1) is done asynchronously in the context of the corresponding

<span id="page-34-1"></span>[SWS\_UdpNm\_00475] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled is set to TRUE, requests for synchronized PNC shutdown are pending and no transmission confirmation (indicated via UdpNm\_TxConfirmation) of a previous call is pending, then the UdpNm module shall request in the next main function call of the corresponding NM-channel a transmission of a NM message by calling SoAd\_IfTransmit. In case the NM-PDU is not configured for a triggered transmission in the SoAd (SoAdBswModules/SoAdIfTriggerTransmit = FALSE), UdpNm shall set for this message additionally the following data beneath the

 Overwrite the PN information in the user data (after NM User Data has been fetched, if UdpNmComUserDataSupport is enabled) by setting bits that corresponds to PNC IDs stored as pending request for a synchronized PNC shutdown to 1 and all other bits to 0.⌋( SRS\_Nm\_02540, SRS\_Nm\_02542,

**Note:** The UdpNm modul has to aggregate all PNCs which were indicated for a synchronized PNC shutdown and transfer the pncId's to a byte array (PN Info range). Each bit (PN bit) of the PN Info range represent a particular PNC. The byteIndex and

bitindex within the PN Info range of PN bit shall be determined as follows:

**Note:** The usage of the CBV is mandatory in case Partial Networking is used.

<span id="page-34-0"></span>**7.8.2 Tx Handling of NM PDUs**

UdpNm\_Mainfunction.

normal data:

Set the PNSR bit in the [CBV](#page-41-1) to 1

SRS\_Nm\_02545 )

 byteIndex = (PncId div 8) bitIndex = (PncId mod 8)

the value of the transmitted PNI bit in the CBV to 1.⌋()

the value of the transmitted PNI bit in the CBV always to 0.⌋()

request for a synchronized PNC shutdown ⌋( SRS\_Nm\_02545 )

35 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00476] {DRAFT} ⌈If UdpNmSynchronizedPncShutdownEnabled is set to TRUE, the UdpNm module has requested a transmission due to synchronized PNC shutdown (see [SWS\\_UdpNm\\_00475\)](#page-34-1) and UdpNm\_TxConfirmation is called with result E\_OK, the UdpNm shall consider those PNC IDs stored as pending request for a synchronized PNC shutdown as

**Note:** UdpNm has to ensure that new request for a synchronized PNC shutdown (indicated via UdpNm\_RequestSynchronizedPncShutdown) are not lost, during

[SWS\_UdpNm\_00477] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled is set to TRUE, the UdpNm module has requested a transmission due to synchronized PNC shutdown (see [SWS\\_UdpNm\\_00475\)](#page-34-1), UdpNm\_SoAdIfTxConfirmation is called with result E\_NOT\_OK or an expexted transmission confirmation (via UdpNm\_SoAdIfTxConfirmation) is pending, the UdpNm module shall keep those PNC IDs stored as pending request for a synchronized PNC shutdown as long as the corresponding EIRA PN reset timer is running and the PN is neither externally nor interally requested again. ⌋(

 UdpNm has to perform a retry transmission handling for PN shutdown messages in the context of the corresponding main function calls, if transmission of the PN shutdown message was not confirmed by the lower layer (either with E\_NOT\_OK or UdpNm\_SoAdIfTxConfirmation was not called).The retry transmission requests should cover error cases, were the lower layer cannot transmit the Nm messages. In the worst case this collide with a post poned NM message transmitted with UdpNmMsgCycleTime (see [SWS\\_UdpNm\\_00472\)](#page-27-0). But in any case, if the capability to transmitted NM messages is not re-covered within the PN reset time (EIRA), the PNCs will shutdown not synchronized, which might lead to timeout errors on application

 The dependency to a pending transmission confirmation indicated by the lower layer, should support reliable communication, e.g. ensure PN shutdown message was transmitted on the network or avoid transmissions of outdated PN shutdown messages, if for example queueing in the lower layer is

completed and remove them from storage.⌋( SRS\_Nm\_02545 )

an on going transmission of a PN shutdown NM frame.

SRS\_Nm\_02545 )

level.

**Example**:

configured.

<span id="page-35-0"></span>**7.8.3 NM PDU Filter Algorithm**

- UdpNmPnInfoOffset = 3

bytes). This range is called PN Info Range.⌋()

**Note:**

36 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00335] ⌈The range (in bytes) that contains the PN request information (PN Info Range) in the received NM-PDU is defined by UdpNmPnInfoOffset (in bytes) starting from byte 0 and UdpNmPnInfoLength (in

- UdpNmPnInfoLength = 2

there is no request for this PN.⌋()

ECU and which not.

relevant for the ECU⌋()

further Rx Indication handling. ⌋()

corresponding PN are released.

transfer the data to the upper layers.

processing. ⌋()

Only Byte 3 and Byte 4 of the NM message contains PN request information

Each bit of UdpNmPnFilterMasskByte has the following meaning:

is not kept awake if this bit is set in a received NM-PDU.

is kept awake if this bit is set in a received NM-PDU.⌋()

the corresponding byte in the PN info range of the NM message. ⌋()

[SWS\_UdpNm\_00336]⌈Every bit of the PN Info Range represents one Partial Network. If the bit is set to 1 the Partial Network is requested. If the bit is set to 0

[SWS\_UdpNm\_00337] ⌈By means of the configuration parameter UdpNmPnFilterMaskByte the UdpNm is able to detect which PN is relevant for the

0 The PN request is irrelevant for the ECU. The communication stack of the ECU

1 The PN request is relevant for the ECU. The communication stack of the ECU

[SWS\_UdpNm\_00338] ⌈ Each PN filter mask byte shall be mapped (bitwise AND)to

[SWS\_UdpNm\_00339]⌈If at least one bit within the PN Info Range of the received NM-PDU matches with a bit in the NM filter mask the PN request information is

[SWS\_UdpNm\_00460] ⌈ If no relevant PN is requested in the received NM-PDU and UdpNmAllNmMessagesKeepAwake is FALSE the PDU shall be dropped from further

[SWS\_UdpNm\_00461] ⌈ If no relevant PN is requested in the received NM-PDU and UdpNmAllNmMessagesKeepAwake is TRUE the PDU shall not be dropped from

**Note**: This feature is used by every ECU that has to switch I-PDU-Groups because of the activity of partial networks. (e.g. to prevent false timeouts) I-PDU-Groups shall be switched on if the corresponding PN is requested internally or externally. I-PDU-Groups shall not be switched off until all internal and external requests for the

<span id="page-36-0"></span>**7.8.4 Aggregation of Internal and External Requested Partial Networks**

37 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

The logic for switching the IPDU-Groups is implemented by ComM. The UdpNm only provides the information if a PN is requested or not. The COM module is used to

To switch the I-PDU-Groups synchronously on all direct connected ECUs, UdpNm shall provide the information of a request change to the upper layer at (almost) the same time on every ECU. This is why the reset timer is restarted on every received

<span id="page-37-2"></span>[SWS\_UdpNm\_00344] ⌈If UdpNmPnEiraCalcEnabled is TRUE, the UdpNm shall provide the possibility to store external and internal requested PNs combined over all relevant channels (all UdpNm Channels where UdpNmPnEnabled is TRUE). At

And the requested PNs are set to 1 within the [configured PN filter mask] then

And the requested PNs are set to 1 within the [configured PN filter mask] then

UdpNm shall store the request information (value 1) for these PNs.⌋()

[SWS\_UdpNm\_00345] ⌈If UdpNmPnEiraCalcEnabled is TRUE,the UdpNm module shall provide a possibility to monitor each PN, if this PN is still externally or

**Note**: This means, only one timer is required to handle one PN on multiple connected physical channels. For example: only 8 EIRA reset timers are required to handle the

This is possible because the switch of PN PDU-Groups is done global for the ECU

[SWS\_UdpNm\_00349] ⌈If UdpNmPnEiraCalcEnabled is TRUE and a PN is requested by message reception or sending (see [SWS\\_UdpNM\\_00347](#page-37-0) and [SWS\\_UdpNm\\_00348\)](#page-37-1) the monitoring for this PN shall be restarted with respect to

UdpNm shall store the request information (value 1) for these PNs ⌋()

The aggregated state of the internal/external requested PNs is called External

initialization the values of all PNs shall be set to 0 (not requested) ⌋()

PNs are requested within this message (bits are set to 1)

PNs are requested within this message(bits are set to 1)

internally requested on at least one of the relevant channels.⌋()

requests of a Gateway with 6 physical channels and 8 partial networks.

and every sent NM message (see below).

UdpNmPnEiraCalcEnabled is TRUE

UdpNmPnEiraCalcEnabled is TRUE

and not dependent of the physical channel.

UdpNmPnResetTime.⌋()

NM-PDU is being requested to send by UdpNM

Internal Requests Aggregated (EIRA).

<span id="page-37-0"></span>[SWS\_UdpNm\_00347] ⌈If

<span id="page-37-1"></span>[SWS\_UdpNm\_00348] ⌈If

a NM-PDU is received

38 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Note**: UdpNmPnResetTime shall be configured to a value greater than

than

able to send the next NM message.

PN shall be set to 0 (not requested) ⌋()

[SWS\\_UdpNM\\_00344](#page-37-2) and [SWS\\_UdpNM\\_00355\)](#page-39-0).⌋()

other (required) physical channels of a central gateway.

gateways. This logic shall be implemented by the ComM.

<span id="page-38-0"></span>**7.8.5 Aggregation of External Requested Partial Networks**

to Prepare Bus Sleep.

[SWS\\_UdpNm\\_00478\)](#page-40-1)

UdpNmMsgCycleTime. If UdpNmPnResetTime is configured to a value smaller

UdpNmMsgCycleTime and only one ECU requests the PN, the request state toggles in the EIRA because request state is rested before the requesting ECU is

**Note**: UdpNmPnResetTime shall be configured to a value smaller than UdpNmTimeoutTime to avoid that the timer could elapse after NM already changed

<span id="page-38-1"></span>[SWS\_UdpNm\_00351] ⌈If UdpNmPnEiraCalcEnabled is TRUE and a PN is not requested again within UdpNmPnResetTime the corresponding stored value for this

[SWS\_UdpNm\_00352] ⌈If UdpNmPnEiraCalcEnabled is TRUE and the stored value for a PN is set to requested or back to not requested (see [SWS\\_UdpNm\\_00347,](#page-37-0) [SWS\\_UdpNm\\_00348](#page-37-1) and [SWS\\_UdpNm\\_00351\)](#page-38-1) UdpNm shall inform upper layers by calling PduR\_UdpNmRxIndication() for the

configured EIRA PDU (i.e changed EIRA information shall be passed to COM). ⌋()

**Note:** If a PN shutdown message is received (PNSR is set to 1), no special handling is needed, because the according PNC state machines need to stay in COMM\_PNC\_READY\_SLEEP. Only the ERA PDU is handled in a different way (see

<span id="page-38-2"></span>[SWS\_UdpNm\_00372] ⌈If UdpNmPnEiraCalcEnabled is TRUE and UdpNmPnEraCalcEnabled is TRUE, the PN status information shall be stored separately for both, the EIRA and ERA information (compare to

**Note**: This feature is used by the Gateways to collect only the external PN requests. The external PN requests are mirrored back to the requesting bus and provided to

In case of a sub gateway the requests bit must not be mirrored back to the requesting physical channel in order to avoid static waking between central- and sub

The UdpNm module provides the information if the PN is externally requested or not. The COM module is used for data transmission to the upper layer.The aggregated state of the external requested PNs is called "External Requests Aggregated" (ERA).

39 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-39-0"></span>[SWS\_UdpNm\_00355] ⌈If UdpNmPnEraCalcEnabled is TRUE, the UdpNM shall provide the possibility to store external requested PNs on each relevant channel. At

and the requested PNs are set to 1 within the [configured PN filter mask] then

UdpNm shall store the request information (value 1) for these PNs⌋()

**Note:** PNSR Bit set to 1 is only possible if a synchronized PNC shutdown is requested. A synchronized PNC shutdown should be handled across the PN topology, therefore it is assumed that either all coordinators have the synchronized PNC shutdown enabled or all coordinators have the synchronized PNC shutdown disabled. A mixture of both would lead to an unsynchronized PNC shutdown, which

[SWS\_UdpNm\_00358] ⌈ If UdpNmPnEraCalcEnabled is TRUE, the UdpNm module shall provide a possibility to monitor each relevant channel and for each PN if this PN

**Note**: This means, a separate timer is required to handle one PN on multiple physical

For example: 48 ERA reset timers are required to handle the requests of a gateway with 6 physical channels and 8 partial networks. It is not possible to combine the reset timer like EIRA timers, because the external request mustn't be mirrored back to the requesting bus by a sub gateway. Thus it is required to detect the physical

<span id="page-39-1"></span>[SWS\_UdpNm\_00359] ⌈If UdpNmPnEraCalcEnabled is TRUE and a PN is requested by message reception ( see SWS\_UdpNM\_00357) the monitoring for this

UdpNmMsgCycleTime. If UdpNmPnResetTime is configured to a value smaller than UdpNmMsgCycleTime and only one ECU requests the PN, the request state toggles in the ERA because request state is rested before the requesting ECU is able to

PN shall be restarted with respect to the UdpNmPnResetTime.⌋()

**Note**: UdpNmPnResetTime shall be configured to a value greater than

initialization the values of all PNs shall be set to 0 (not requested) ⌋()

PNs are requested within this message (bits are set to 1)

[SWS\_UdpNm\_00357] {DRAFT} ⌈If

a NM-PDU is received

PNSR bit is 0

has to be avoided.

channels.

is still externally requested.⌋()

send the next NM-PDU.

to Prepare Bus Sleep.

channel that is the source of the request bit.

UdpNmPnEraCalcEnabled is TRUE

40 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Note**: UdpNmPnResetTime shall be configured to a value smaller than UdpNmTimeoutTime to avoid that the timer could elapse after NM already changed

<span id="page-40-2"></span>[SWS\_UdpNm\_00360] ⌈If UdpNmPnEraCalcEnabled is TRUE and PN is not requested again within UdpNmPnResetTime then the corresponding stored value for

[SWS\_UdpNm\_00361] ⌈If UdpNmPnEraCalcEnabled is TRUE and the stored value for a PN changes to requested or back to not requested (see SWS\_UdpNm\_00357 and [SWS\\_UdpNm\\_00360\)](#page-40-2), the UdpNm module shall inform the upper layers by calling PduR\_UdpNmRxIndication()for the configured ERA PDU (i.e. changed

**Note**: In case both UdpNmPnEiraCalcEnabled and UdpNmPnEraCalcEnabled are set to TRUE, the PN status information is handled as specified in

<span id="page-40-1"></span>[SWS\_UdpNm\_00478] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled is TRUE and the PNSR bit of the received NM PDU is set to 1, then the UdpNm module shall set the bits in the ERA PDU to 0 of the corresponding bits which are set to 1 in the received PN info range, stop the according monitoring for these externally requested PNs (see [SWS\\_UdpNm\\_00359](#page-39-1) ) and inform the upper layers in the given

 call Nm\_ForwardSynchronizedPncShutdown() with the configured NetworkHandle (UdpNmComMNetworkHandleRef) ⌋( SRS\_Nm\_02541 )

**Note:** The PN information of a received PN shutdown message shall be used to release the PNCs for a synchronized shutdown and pass this ERA information to the ComM module by writing the corresponding ERA PDU. The synchronized PNC shutdown has to be handled as fast as possible, therefore the Nm module is

**7.8.6 Spontaneous Transmission of NM-PDUs via UdpNm\_NetworkRequest**

UdpNmPnHandleMultipleNetworkRequests is set to TRUE and UdpNm is in Ready Sleep State, Normal Operation State or Repeat Message State, UdpNm shall

Note: If UdpNmPnHandleMultipleNetworkRequests is set to TRUE the UdpNm

[SWS\_UdpNm\_00362]⌈ If UdpNm\_NetworkRequest is called,

Note: The PN Control Module (e.G. ComM) is responsible to call

UdpNm\_NetworkRequest if the PN request bits changes.

change to or restart the Repeat Message State⌋() .

feature 'Immediate Transmission' is mandatory.

call PduR\_UdpNmRxIndication() for the configured ERA PDU

this PN shall be set to not requested (value 0)⌋()

[SWS\\_UdpNm\\_00372.](#page-38-2)

<span id="page-40-0"></span>informed immediately.

order:

ERA information shall be passed to the COM module).⌋()

41 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-41-0"></span>**7.9 Payload (PDU) Structure** 

**Note:** 

user data bytes.

**CBV** Res PNI

Bit

Partial Network Learning Bit

Bit 0: Repeat Message Request Bit 0: Repeat Message State not requested 1: Repeat Message State requested

The figure below shows an example for n bytes PDU length:

*Byte 0* Source Node Identifier (default) *Byte 1* Control Bit Vector (default)

*Byte 2* User data 0 *Byte 3* User data 1 *Byte 4* User data 2 *Byte 5* User data 3 *…* … *Byte n* User data n-2

*Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0*

**Figure 4: NM packet payload (NM PDU) default format.**

The length of the Network Management PDU is defined by the PduLength parameter in the "global" ECUC module ([EcuC003\_Conf], see Ecu Configuration specification). The difference between number of enabled system bytes and length is the amount of

[SWS\_UdpNm\_00074] ⌈ The location of the source node identifier shall be

[SWS\_UdpNm\_00075] ⌈ The location of the control Bit vector shall be configurable

[SWS\_UdpNm\_00076] {DRAFT} ⌈ The length of an NM packet shall not exceed the

*Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0*

Res

PN Shutdown Request Bit

Repeat Message Request

NM Coordinator Sleep Ready

**Figure 5: Control Bit Vector.**

MTU(Maximum Transmission Unit)of the underlying physical transport layer. ⌋()

configurable by means of UDPNM\_PDU\_NID\_POSITION to Byte 0, Byte 1, or off. ⌋()

by means of UDPNM\_PDU\_CBV\_POSITION to Byte 0, Byte 1, or off. ⌋()

The figure below describes the format of the Control Bit Vector:

Active Wakeup Bit

**Note:** Bit 1 and 2 were used in R3.2 as NM Coordinator ID (Low Bit)

<span id="page-41-1"></span>[SWS\_UdpNm\_00045] {DRAFT} ⌈ The Control Bit Vector shall consist of:

42 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Bit 1: PN Shutdown Request Bit (PNSR)

Bit 5 Partial Network Learning Bit (PNL)

Bit 6 Partial Network Information Bit (PNI)

Bit 2,7 are reserved for future extensions

0: PNC learning is not requested 1: PNC learning is requested

request

[SWS\\_UdpNm\\_00085\)](#page-25-3).

ActiveWakeupBit in the CBV. ⌋()

ActiveWakeupBit in the CBV.⌋()

for at least one PNC

Bit 4 Active Wakeup Bit

Bit 3 :NM Coordinator Sleep Bit

0: NM message does not contain synchronized Partial Network shutdown

0: Start of synchronized shutdown is not requested by main coordinator 1: Start of synchronized shutdown is requested by main coordinator

0: Node has not woken up the network (passive wakeup) 1: Node has woken up the network (active Wakeup)

0: NM message contains no Partial Network request information 1: NM message contains Partial Network request information

0 : Disabled / Reserved for future usage ⌋(SRS\_Nm\_02540)

Note: The Control Bit Vector is initialized with 0x00 during initialization (also refer to

[SWS\_UdpNm\_00013] ⌈ The source node identifier shall be set with the configuration

[SWS\_UdpNm\_00366]⌈ If the UdpNm performs a state change from BusSleep state or PrepareBusSleep state to NetworkMode due to a call to UdpNm\_NetworkRequest() (i.e. due to an active wakeup) and UdpNmActiveWakeupBitEnabled is TRUE, the UdpNm shall set the

[SWS\_UdpNm\_00367]⌈ If the UdpNm module leaves the NetworkMode and UdpNmActiveWakeupBitEnabled is TRUE, the UdpNm module shall clear the

parameter UDPNM\_NODE\_ID unless UDPNM\_PDU\_NID\_POSITION is set to off. ⌋()

1: NM message does contain synchronized Partial Network shutdown request

43 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-43-0"></span>**7.10 Functional requirements on UdpNm API**

<span id="page-43-1"></span>TRUE, otherwise to FALSE. ⌋(SRS\_Nm\_00153)

UdpNmCarWakeUpBitPosition.⌋()

**7.11 Car Wakeup** 

indication handling.⌋()

Wakeup request

⌋()

[SWS\_UdpNm\_00014] {DRAFT}⌈If UdpNmRepeatMsgIndEnabled is set to TRUE and the Repeat Message Request bit set to 1 is received UdpNm module shall call the callback function Nm\_RepeatMessageIndication. In case the Partial Network Learning Bit is also received and UdpNmDynamicPncToChannelMappingEnabled is set to TRUE the parameter pnLearningBitSet in this function call shall be set to

[SWS\_UdpNm\_00373]⌈ The position of the Car Wakeup bit in the NM-PDU is defined by the configuration parameters UdpNmCarWakeUpBytePosition and

[SWS\_UdpNm\_00374]⌈ If the Car Wakeup bit within any received NM-PDU is 1, UdpNmCarWakeUpRxEnabled is TRUE, and UdpNmCarWakeUpFilterEnabled is FALSE UdpNm shall call Nm\_CarWakeUpIndication and perform the standard Rx

[SWS\_UdpNm\_00375]⌈ If UdpNm\_GetPduData is called in the context of Nm\_CarWakeUpIndication and if UdpNmNodeDetectionEnabled or UdpNmUserDataEnabled or UdpNmNodeIdEnabled is set to TRUE, UdpNm shall return the PDU data of the PDU that causes the call of Nm\_CarWakeUpIndication.

Note: This is required to enable ECU to identify detail about the sender of the Car

[SWS\_UdpNm\_00376]⌈ If UdpNmCarWakeUpFilterEnabled is TRUE, the Car

Wakeup bit within any received NM-PDU is 1, UdpNmCarWakeUpRxEnabled is

TRUE and the Node ID in the received NM-PDU is equal to

UdpNmCarWakeUpFilterNodeId the UdpNm module shall call

Note: The Car Wakeup filter is necessary to realize sub gateways that only consider

Nm\_CarWakeUpIndication and perform the standard Rx Indication handling⌋()

the Car Wakeup of the central Gateway to avoid wrong wakeups

44 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

This section describes how the UdpNm module has to manage the error classes that

The general requirements document of AUTOSAR [\[2\]](#page-8-4) specifies that all basic software modules must distinguish (according to the product life cycle) two error

**Development errors:** these errors should be detected and fixed during the development phase. In most cases, these errors are software errors. The detection errors that should only occur during development can be switched off for production code (by static configuration, namely preprocessor

**Production errors:** these errors are hardware errors and software exceptions that cannot be avoided and are expected to occur in the production (i.e.

series) code. This kind of error is commonly known as a run-time error.

[SWS\_UdpNm\_00223] ⌈ On errors and exceptions, the UdpNm module shall not

*Type of error Related error code Error* 

API service used without module initialization UDPNM\_E\_UNINIT 0x01

set doesn't exist UDPNM\_E\_INIT\_FAILED 0x04

API service called with wrong channel handle UDPNM\_E\_INVALID\_

API service called with wrong PDU ID. UDPNM\_E\_INVALID\_

Null pointer has been passed as an argument UDPNM\_E\_PARAM\_

UdpNm initialization has failed, e.g. selected configuration

<span id="page-44-0"></span>**7.12 Error Classification**

switches).

modify its current module state. ⌋()

<span id="page-44-1"></span>**7.12.1 Development Errors**

**[SWS\_UdpNm\_00018]**⌈

⌋()

applicable. ⌋()

types:

may occur during the life cycle of this basic software.

45 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00189] ⌈ Development errors shall not be returned by API functions; in case of a development error, the respective API function will return E\_NOT\_OK, if

AUTOSAR CP R20-11

*value*

CHANNEL 0x02

PDUID 0x03

POINTER 0x12

UDPNM\_E\_NETWORK\_

UDPNM\_E\_INVALID\_PN\_ SYNC\_SHUTDOWN\_

REQUEST

TIMEOUT 0x11

<span id="page-45-0"></span>**7.12.2 Run Time Errors**

**[SWS\_UdpNm\_00465]**⌈

Operation state)

⌋()

ComM PNC Gateway.

<span id="page-45-1"></span>**7.12.3 Transient Faults**

<span id="page-45-2"></span>There are no transient faults.

**7.12.4 Production Errors**

<span id="page-45-3"></span>There are no production errors.

**7.12.5 Extended Production Errors**

<span id="page-45-4"></span>There are no extended production errors.

**7.13 Scheduling of the main function**

NM-Timeout timer has expired outside Ready Sleep State (either in Repeat Message state or in Normal

A NM message with PN Shutdown Request Bit was received on a channel that is actively coordinated by the

46 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral.*

*Type of error Related error code Error* 

[SWS\_UdpNm\_00466] ⌈ When the NM-Timeout Timer expires in the Repeat Message State, the UdpNm module shall report the runtime error

[SWS\_UdpNm\_00467] ⌈ When the NM-Timeout Timer expires in the Normal Operation State, the UdpNm module shall report runtime error

UDPNM\_E\_NETWORK\_TIMEOUT to the Default Error Tracer. ⌋(SRS\_Nm\_00137)

UDPNM\_E\_NETWORK\_TIMEOUT to the Default Error Tracer. ⌋(SRS\_Nm\_00137)

AUTOSAR CP R20-11

*value*

0x20

<span id="page-46-0"></span>**7.14 Application notes**

<span id="page-46-1"></span>**7.14.1 Wakeup notification**

(configuration parameter). ⌋()

**7.15 Version check**

<span id="page-46-4"></span>**7.16 Parameter check**

⌋()

reported. ⌋()

**7.14.2 Coordination of coupled networks**

<span id="page-46-3"></span>Nm\_SynchronizationPoint is not supported.

47 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-46-2"></span>Wakeup notification is defined in detail in the ECU State Manager specification [\[11\].](#page-8-5)

[SWS\_UdpNm\_00185] ⌈ Support of bus synchronization on demand shall be statically configurable with use of the UdpNmBusSynchronizationEnabled switch

Note: Since the shutdown of UdpNm can be done at any time, the call of the API

[SWS\_UdpNm\_00196] ⌈ If detection of development errors is enabled by UDPNM\_DEV\_ERROR\_DETECT (configuration parameter), validity checks for all input

[SWS\_UdpNm\_00197] ⌈ Parameter type checking shall be performed at compile time; if types do not match, the compilation process shall be stopped and respective compilation warnings or errors shall be returned as far as supported by the compiler.

[SWS\_UdpNm\_00198] ⌈ Parameter value check (for parameters of the constant value) shall be performed at configuration time; if the value is invalid, the configuration process shall be stopped and the respective configuration error shall be

[SWS\_UdpNm\_00199] ⌈ Parameter value check (for parameters of the variable value) shall be performed at execution time; if the value is invalid, execution of a

service shall be denied and the respective development error shall be reported. ⌋()

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

parameters shall be performed for each UDP NM API service call.⌋()

[SWS\_UdpNm\_00244] ⌈ The UdpNm module shall reject the execution of a service

AUTOSAR UdpNm API consists of services, which are UDP specific and can be called whenever they are required; each service apart from UdpNm\_Init refers to

[SWS\_UdpNm\_00190] ⌈ Production errors shall not be returned by API functions; in case of a production error, the respective API function will return E\_NOT\_OK, if

[SWS\_UdpNm\_00192] ⌈ When NM API service with an invalid network handle is called, the called function shall not be executed, but instead of that it shall report UDPNM\_E\_INVALID\_CHANNEL to the Default Error Tracer (if development error

detection is enabled) otherwise it shall return E\_NOT\_OK to the calling function⌋()

Note: The network handle is invalid if it is different from allowed configured values.

report UDPNM\_E\_INVALID\_PDUID to the Default Error Tracer. ⌋()

<span id="page-47-1"></span>Note: NULL Pointer checking is specified within BSW General [\[21\].](#page-9-2)

*Module Header File Imported Type*

ComStack\_Types ComStack\_Types.h NetworkHandleType

error shall be reported at generation time. ⌋()

The following types of Std\_Types.h are imported:

**8.1 Imported Types**

boolean uint8 uint16 uint32

**[]**⌈

[SWS\_UdpNm\_00463] ⌈ When UdpNm Callback Notifications with an invalid Pdu ID are called, the called function shall not be executed and E\_NOT\_OK shall be returned if possible. If Development Error Detection is enabled then additionally UdpNm shall

[SWS\_UdpNm\_00314] ⌈ If UdpNmComUserDataSupport is enabled and the UdpNm User Data length does not match with the length of the referenced I-PDU an

called with an invalid parameter and shall inform the DET. ⌋()

<span id="page-47-0"></span>**8 API specification**

one NM channel only.

applicable. ⌋()

48 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

ComStack\_Types.h PNCHandleType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

Nm

Std

<span id="page-48-0"></span>⌋()

**8.2 Type Definitions**

<span id="page-48-1"></span>**8.2.1 UdpNm\_ConfigType**

*Name* UdpNm\_ConfigType

implementation specific

*Type* --

**8.2.2 UdpNm\_PduPositionType**

*Name* UdpNm\_PduPositionType

its sub containers.

**[SWS\_UdpNm\_00308]**⌈

*Kind* Structure

*Elements*

*Available* 

<span id="page-48-2"></span>⌋()

*Description* --

*via* UdpNm.h

**[SWS\_UdpNm\_00304]**⌈

*Kind* Enumeration

ComStack\_Types.h PduLengthType

NmStack\_types.h Nm\_ModeType

NmStack\_types.h Nm\_StateType

Std\_Types.h Std\_ReturnType

This type shall contain the parameters of the container UdpNm\_GlobalConfig and

Config and its sub containers.

*Comment* This type shall contain the parameters of the container UdpNm\_Global

Std\_Types.h Std\_VersionInfoType

49 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Range* UDPNM\_PDU\_BYTE\_0 0x00 Byte 0 is used

UDPNM\_PDU\_BYTE\_1 0x01 Byte 1 is used

*Description* Used to define the position of the control bit vector within the NM PACKET.

const UdpNm\_ConfigType\* UdpNmConfigPtr

*(in)* UdpNmConfigPtr Pointer to a selected configuration structure

*Available via* UdpNm.h

<span id="page-49-1"></span>**8.3.1 UdpNm\_Init**

**[SWS\_UdpNm\_00208]**⌈ *Service Name* UdpNm\_Init

**8.3 Function definitions**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

void UdpNm\_Init (

<span id="page-49-0"></span>⌋()

*Syntax*

*Service ID [hex]* 0x01

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* UdpNm.h

stack.

shall be used as the instance id. ⌋()

Configuration: Mandatory

*Rationale: the value 0 x 00 is not error value but instance ID*

UDPNM\_PDU\_OFF 0xFF Node Identification is not used

50 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00210] ⌈ If an error has to be indicated to the DET the value 0x00

Initialize the complete UdpNm module, i.e. all channels which are activated at configuration time are initialized. A UDP socket shall be set up with the TCP/IP

Caveats: This function has to be called after initialization of the TCP/IP stack.

E\_OK: No error E\_NOT\_OK: Passive startup of network management has

Passive startup of the AUTOSAR UdpNm. It triggers the transition from Bus-Sleep Mode or Prepare Bus Sleep Mode to the Network Mode in Repeat Message State.

<span id="page-50-0"></span>**8.3.2 UdpNm\_PassiveStartUp**

)

*Sync/Async* Asynchronous

*Service Name* UdpNm\_PassiveStartUp

Std\_ReturnType UdpNm\_PassiveStartUp ( NetworkHandleType nmChannelHandle

failed

[SWS\_UdpNm\_00147] ⌈If UdpNm\_PassiveStartUp is called in the Network Mode,

the UdpNm module shall not execute this service and shall return E\_NOT\_OK.⌋()

Std\_ReturnType UdpNm\_NetworkRequest ( NetworkHandleType nmChannelHandle

*Reentrancy* Reentrant (but not for the same NM-Channel)

*(in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

**[SWS\_UdpNm\_00211]**⌈

*Syntax*

*Service ID [hex]* 0x0e

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Syntax*

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*Available via* UdpNm.h

**[SWS\_UdpNm\_00213]**⌈

*Service ID [hex]* 0x02

<span id="page-50-1"></span>**8.3.3 UdpNm\_NetworkRequest** 

)

*Sync/Async* Asynchronous

*Service Name* UdpNm\_NetworkRequest

*Reentrancy* Reentrant (but not for the same NM-Channel)

51 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

E\_NOT\_OK: Requesting of network has failed

Request the network, since ECU needs to communicate on the bus. Network

Configuration: Optional (Only available if UdpNmPassiveModeEnabled == false)

*Parameters (in)* nmChannelHandle Identification of the NM-channel

state shall be changed to 'requested' Caveats: UdpNm is initialized correctly.

Std\_ReturnType UdpNm\_NetworkRelease ( NetworkHandleType nmChannelHandle

*Return value* Std\_ReturnType E\_OK: No error

*Parameters* 

*Parameters* 

*Description*

⌋()

*Syntax*

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Available via* UdpNm.h

**[SWS\_UdpNm\_00214]**⌈

*Service ID [hex]* 0x03

*(inout)* None

*(out)* None

*Available via* UdpNm.h

<span id="page-51-0"></span>**8.3.4 UdpNm\_NetworkRelease**

*Service Name* UdpNm\_NetworkRelease

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Network state shall be changed to 'released'. Caveats: UdpNm is initialized correctly.

)

*Sync/Async* Asynchronous

52 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Return value* Std\_ReturnType E\_OK: No error

E\_NOT\_OK: Releasing of network has failed

Release the network, since ECU doesn't have to communicate on the bus.

Configuration: Optional (Only available if UdpNmPassiveModeEnabled == false)

E\_OK: No error E\_NOT\_OK: Disabling of NM PDU transmission ability has

Disable the NM PDU transmission ability due to a ISO14229 Communication

Configuration: Optional (Only available if UdpNmComControlEnabled == true)

[SWS\_UdpNm\_00307] ⌈ If the module operates in passive mode (UdpNmPassiveModeEnabled) the service UdpNm\_DisableCommunication

<span id="page-52-0"></span>**8.3.5 UdpNm\_DisableCommunication**

)

*Service Name* UdpNm\_DisableCommunication

*Reentrancy* Reentrant (but not for the same NM-Channel)

Control (0x28) service

Std\_ReturnType UdpNm\_DisableCommunication (

NetworkHandleType nmChannelHandle

Handle Identification of the NM-channel

failed

Caveats: UdpNm is initialized correctly.

<span id="page-52-1"></span>shall have no effects and shall directly return E\_NOT\_OK. ⌋()

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Parameters (in)* nmChannelHandle Identification of the NM-channel

**8.3.6 UdpNm\_EnableCommunication**

)

*Service Name* UdpNm\_EnableCommunication

**[SWS\_UdpNm\_00215]**⌈

*Service ID [hex]* 0x0c

*Sync/Async* Asynchronous

*Parameters (in)* nmChannel

*Return value* Std\_ReturnType

*Available via* UdpNm.h

**[SWS\_UdpNm\_00216]**⌈

*Service ID [hex]* 0x0d

*Sync/Async* Asynchronous

*Syntax*

⌋(SRS\_Nm\_02512)

*(inout)* None

*Parameters (out)* None

*Syntax*

*Parameters* 

*Description*

53 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Std\_ReturnType UdpNm\_EnableCommunication (

NetworkHandleType nmChannelHandle

E\_OK: No error E\_NOT\_OK: Enabling of NM PDU transmission ability has

Enable the NM PDU transmission ability due to a ISO14229 Communication

Configuration: Optional (Only available if UdpNmComControlEnabled == true).

[SWS\_UdpNm\_00176] ⌈ The optional service UdpNm\_EnableCommunication shall enable the NM PDU transmission ability if the NM PDU transmission ability is

[SWS\_UdpNm\_00177] ⌈ The optional service UdpNm\_EnableCommunication shall return E\_NOT\_OK if the NM PDU transmission ability is already enabled when the

[SWS\_UdpNm\_00305] ⌈ The service UdpNm\_EnableCommunication shall return

[SWS\_UdpNm\_00306] ⌈ If the module operates in passive mode (UdpNmPassiveModeEnabled is TRUE) the service UdpNm\_EnableCommunication shall have no effects and shall directly return

*Parameters* 

*Description*

disabled. ⌋()

*(inout)* None

*Parameters (out)* None

*Return value* Std\_ReturnType

*Available via* UdpNm.h

⌋(SRS\_Nm\_02512)

service is called. ⌋()

<span id="page-53-0"></span>E\_NOT\_OK. ⌋()

*Syntax*

**8.3.7 UdpNm\_SetUserData**

*Service Name* UdpNm\_SetUserData

)

**[SWS\_UdpNm\_00217]**⌈

*Service ID [hex]* 0x04

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

failed

Caveats: UdpNm is initialized correctly.

Control (0x28) service

E\_NOT\_OK, if the current mode is not Network Mode. ⌋()

54 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Std\_ReturnType UdpNm\_SetUserData ( NetworkHandleType nmChannelHandle,

const uint8\* nmUserDataPtr

*Parameters (in)*

*Parameters* 

*Parameters* 

*Description*

<span id="page-54-0"></span>⌋()

*Syntax*

*Parameters* 

*Parameters* 

*Description*

*(out)*

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* UdpNm.h

**8.3.8 UdpNm\_GetUserData** 

*Service Name* UdpNm\_GetUserData

)

nmUserData

Ptr

Type

**[SWS\_UdpNm\_00218]**⌈

*Service ID [hex]* 0x05

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)* nmChannel

*Return value* Std\_Return-

*Available via* UdpNm.h

*(inout)* None

Type

returned without error.

Caveats: UdpNm is initialized correctly.

UdpNmPassiveModeEnabled==false).

Std\_ReturnType UdpNm\_GetUserData ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

uint8\* nmUserDataPtr

nmChannel

Handle Identification of the NM-channel

nmUserDataPtr Pointer where the user data for the next transmitted NM

E\_NOT\_OK: Setting of user data has failed

Set user data for all NM messages transmitted on the bus after this function has

Configuration: Optional (Only available if UdpNmUserDataEnabled==true and

E\_OK: No error

Pointer where user data out of the most recently received NM

E\_OK: No error

message shall be copied from.

55 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Get user data from the most recently received NM message.

Caveats: UdpNm is initialized correctly.

message shall be copied to.

E\_NOT\_OK: Getting of user data has failed

Configuration: Optional (Only available if UdpNmUserDataEnabled == true).

Pointer where the source node identifier from the most recently

E\_OK: No error E\_NOT\_OK: Getting of the node identifier out of the most recently received NM PDU has failed or is not configured for this network

<span id="page-55-0"></span>⌋()

*Syntax*

*Service ID [hex]* 0x06

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

*(out)*

⌋()

*Syntax*

**8.3.9 UdpNm\_GetNodeIdentifier**

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Service Name* UdpNm\_GetNodeIdentifier

nmChannel

nmNodeId

Ptr

Type

*Return value* Std\_Return-

*Available via* UdpNm.h

**[SWS\_UdpNm\_00220]**⌈

uint8\* nmNodeIdPtr

Std\_ReturnType UdpNm\_GetNodeIdentifier ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

handle.

<span id="page-55-1"></span>PDU if UdpNmNodeIdEnabled is set to TRUE. ⌋()

**8.3.10 UdpNm\_GetLocalNodeIdentifier**

*Service Name* UdpNm\_GetLocalNodeIdentifier

)

uint8\* nmNodeIdPtr

*Description* Get node identifier from the most recently received NM PDU. Caveats: UdpNm is initialized correctly.

received NM PDU shall be copied to.

[SWS\_UdpNm\_00132] ⌈ The service call UdpNm\_GetNodeIdentifier shall provide the node identifier out of the most recently received Network Management

**[SWS\_UdpNm\_00219]**⌈

56 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Std\_ReturnType UdpNm\_GetLocalNodeIdentifier (

NetworkHandleType nmChannelHandle,

E\_OK: No error E\_NOT\_OK: Getting of the node identifier of the local node has

failed or is not configured for this network handle.

*Service ID [hex]* 0x07

*Parameters* 

*Parameters* 

⌋()

*Syntax*

*Service ID [hex]* 0x08

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* nmChannel

*Return value* Std\_Return-

*Available via* UdpNm.h

**[SWS\_UdpNm\_00221]**⌈

)

*Sync/Async* Asynchronous

*Parameters (in)* nmChannel

*(inout)* None

*(out)* None

Type

<span id="page-56-0"></span>UdpNmNodeIdEnabled is set to TRUE. ⌋()

**8.3.11 UdpNm\_RepeatMessageRequest**

*Service Name* UdpNm\_RepeatMessageRequest

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Description* Get node identifier configured for the local node.

Caveats: UdpNm is initialized correctly.

*(inout)* None

Handle Identification of the NM-channel

*(out)* nmNodeIdPtr Pointer where node identifier of the local node shall be copied to.

[SWS\_UdpNm\_00133] ⌈ The service call UdpNm\_GetLocalNodeIdentifier shall provide the node identifier configured for the local host node if

Std\_ReturnType UdpNm\_RepeatMessageRequest (

NetworkHandleType nmChannelHandle

Handle Identification of the NM-channel

57 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Return value* Std\_Return- E\_OK: No error

Type E\_NOT\_OK: Setting of Repeat Message Request Bit has failed or

is not configured for this network handle.

*Description* Set Repeat Message Request Bit for all NM messages transmitted on the bus

[SWS\_UdpNm\_00137] ⌈ If the service UdpNm\_RepeatMessageRequest is called in Repeat Message State, Prepare Bus-Sleep Mode or Bus-Sleep Mode, the UdpNm

after this function has returned without error.

<span id="page-57-0"></span>module shall not execute the service and return E\_NOT\_OK. ⌋()

uint8\* nmPduDataPtr

Std\_ReturnType UdpNm\_GetPduData ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

*Description* Get the whole PDU data out of the most recently received NM message.

*(out)* nmPduDataPtr Pointer where NM PDU shall be copied to.

Caveats: UdpNm is initialized correctly.

*Available via* UdpNm.h

**8.3.12 UdpNm\_GetPduData**

*Service Name* UdpNm\_GetPduData

)

**[SWS\_UdpNm\_00309]**⌈

*Service ID [hex]* 0x0a

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* nmChannel

*Return value* Std\_Return-

*Available via* UdpNm.h

Type

*(inout)* None

⌋()

*Syntax*

*Parameters* 

*Parameters* 

⌋()

58 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00138] ⌈ The service call UdpNm\_GetPduData shall provide whole payload (Source Node ID, Control Bit Vector and User Data) of the most recently

configured for this network handle.

E\_OK: No error E\_NOT\_OK: Getting of NM PDU Data has failed or is not

received Network Management PDU if UdpNmNodeDetectionEnabled or

<span id="page-58-0"></span>UdpNmUserDataEnabled or UdpNmNodeIdEnabled is set to TRUE. ⌋()

Std\_ReturnType UdpNm\_GetState ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

copied to.

copied to.

Caveats: UdpNm is initialized correctly.

void UdpNm\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

Configuration: Mandatory

*Return value* Std\_ReturnType E\_OK: No error

Returns the state and the mode of the network management.

nmStatePtr Pointer where state of the network management shall be

nmModePtr Pointer where the mode of the network management shall be

E\_NOT\_OK: Getting of NM state has failed

 Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

**8.3.13 UdpNm\_GetState** 

**[SWS\_UdpNm\_00310]**⌈

*Service ID [hex]* 0x0b

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* nmChannel

*(inout)* None

*Available via* UdpNm.h

**[SWS\_UdpNm\_00224]**⌈

*Service ID [hex]* 0x09

*Sync/Async* Synchronous

**8.3.14 UdpNm\_GetVersionInfo**

*Service Name* UdpNm\_GetVersionInfo

)

*Syntax*

*Parameters* 

*Parameters (out)*

*Description*

<span id="page-58-1"></span>⌋()

*Syntax*

*Service Name* UdpNm\_GetState

)

59 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

**[SWS\_UdpNm\_00226]**⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

⌋()

*Syntax*

*Service ID [hex]* 0x14

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Available via* UdpNm.h

*Available via* UdpNm.h

60 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Return value* Std\_ReturnType E\_OK: No error

Enabled==true and UdpNmPassiveModeEnabled==false).

Configuration: Optional (only available if UdpNmBusSynchronization

E\_NOT\_OK: Requesting of bus synchronization has failed

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

[SWS\_UdpNm\_00318] ⌈ If DET is enabled for the UdpNm module, the function UdpNm\_GetVersionInfo shall raise UDPNM\_E\_PARAM\_POINTER, if the argument

Std\_ReturnType UdpNm\_RequestBusSynchronization (

NetworkHandleType nmChannelHandle

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Request bus synchronization.

Caveats: UdpNm is initialized correctly.

*Description* This service returns the version information of this module.

<span id="page-59-0"></span>versioninfo is a NULL pointer and return without any action. ⌋()

**8.3.15 UdpNm\_RequestBusSynchronization**

*Service Name* UdpNm\_RequestBusSynchronization

Pointer where check result of remote sleep indication shall

E\_OK: No error E\_NOT\_OK: Checking of remote sleep indication bits has

Configuration: Optional (only available if UdpNmRemoteSleepIndEnabled ==

[SWS\_UdpNm\_00130] ⌈ The service call UdpNm\_RequestBusSynchronization shall trigger transmission of a single Network Management PDU if

Rationale: This service is typically used for supporting the NM gateway extensions.

[SWS\_UdpNm\_00187] ⌈ If UdpNm\_RequestBusSynchronization is called in Bus-Sleep Mode and Prepare Bus-Sleep Mode the UdpNm module shall not execute

Std\_ReturnType UdpNm\_CheckRemoteSleepIndication (

NetworkHandleType nmChannelHandle,

be copied to.

failed

Check if remote sleep indication takes place or not.

Caveats: UdpNm is initialized correctly.

boolean\* NmRemoteSleepIndPtr

UdpNmPassiveModeEnabled (configuration parameter) is FALSE. ⌋()

<span id="page-60-0"></span>the service and shall return E\_NOT\_OK. ⌋()

)

**[SWS\_UdpNm\_00227]**⌈

*Service ID [hex]* 0x11

*(inout)* None

*Sync/Async* Synchronous

*Parameters (out)* NmRemoteSleep

*Return value* Std\_ReturnType

*Available via* UdpNm.h

already detected or not). ⌋()

IndPtr

true)

*Syntax*

*Parameters* 

*Description*

⌋()

**8.3.16 UdpNm\_CheckRemoteSleepIndication** 

*Service Name* UdpNm\_CheckRemoteSleepIndication

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Parameters (in)* nmChannelHandle Identification of the NM-channel

61 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00153] ⌈ The service call UdpNm\_CheckRemoteSleepIndication shall provide the information about current status of Remote Sleep Indication (i.e.

E\_OK: No error E\_NOT\_OK: Writing of remote sleep indication bit has

<span id="page-61-0"></span>**8.3.17 UdpNm\_SetSleepReadyBit**

*Service Name* UdpNm\_SetSleepReadyBit

)

nmChannel

Std\_ReturnType UdpNm\_SetSleepReadyBit ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

failed

*Description* Set the NM Coordinator Sleep Ready bit in the Control Bit Vector

Std\_ReturnType UdpNm\_Transmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

PduIdType TxPduId,

nmSleepReadyBit Value written to ReadySleep Bit in CBV

boolean nmSleepReadyBit

**[SWS\_UdpNm\_00324]**⌈

*Service ID [hex]* 0x16

*(inout)* None

*Parameters (out)* None

*Return value* Std\_ReturnType

*Available via* UdpNm.h

**8.3.18 UdpNm\_Transmit**

**[SWS\_UdpNm\_00313]**⌈

*Service ID [hex]* 0x49

*Parameters (in)*

*Sync/Async* Synchronous

*Service Name* UdpNm\_Transmit

)

*Parameters (in)*

*Parameters* 

<span id="page-61-1"></span>⌋()

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

62 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

TxPduId Identifier of the PDU to be transmitted

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted. E\_NOT\_OK: Transmit request has not been accepted.

E\_OK: No error E\_NOT\_OK: PN Learning Requesthas failed or is not

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* UdpNm.h

<span id="page-62-0"></span>(SRS\_Nm\_02503)

*Service* 

*Syntax*

*Service ID [hex]* 0x4a

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*Available via* UdpNm.h

feature.

**Tags:**atp.Status=draft

*(in)*

Type

**8.3.19 UdpNm\_PnLearningRequest**

*Name* UdpNm\_PnLearningRequest (draft)

*Reentrancy* Reentrant (but not for the same NM-channel)

**[SWS\_UdpNm\_91004]**{DRAFT} ⌈

)

*Sync/Async* Asynchronous

nmChannel

*Description* Requests transmission of a PDU.

63 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

configured for this network handle.

Set Repeat Message Request Bit and Partial Network Learning Bit for NM messages transmitted next on the bus. This will force all nodes on the bus to enter the PNC Learning Phase. This is needed for the optional Dynamic PNC-to-channel-mapping

[SWS\_UdpNm\_00315] ⌈ If UdpNmComUserDataSupport or UdpNmPnEnabled is

enabled the UdpNm implementation shall provide an API UdpNm\_Transmit. ⌋

Std\_ReturnType UdpNm\_PnLearningRequest ( NetworkHandleType nmChannelHandle

Handle Identification of the NM-channel

[SWS\_UdpNm\_00471]⌈ If the function UdpNm\_PnLearningRequest is called in "Prepare Bus-Sleep Mode" or "Bus Sleep Mode" no functionality shall be executed

Std\_ReturnType UdpNm\_RequestSynchronizedPncShutdown (

Identifier of the NM-Channel where the given PNC (pncId) is

E\_OK: Request has been accepted.

pncId Identifier of the PNC which is requested for a synchronized

E\_NOT\_OK: Request has not been accepted.

Requests transmission of a NM-PDU with PNSR bit set to 1 (PN shutdown

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannel

shutdown across the PN topology

⌋()

*Syntax*

<span id="page-63-0"></span>and E\_NOT\_OK shall be returned.⌋()

**[SWS\_UdpNm\_91002]**{DRAFT} ⌈

)

Handle.

nmChannel Handle

*Service ID [hex]* 0x4b

*Parameters (in)*

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* UdpNm.h

⌋(SRS\_Nm\_02545)

Type

message)

**Tags:**atp.Status=draft

*Sync/Async* Synchronous

**8.3.20 UdpNm\_RequestSynchronizedPncShutdown**

*Service Name* UdpNm\_RequestSynchronizedPncShutdown (draft)

PNCHandleType pncId

NetworkHandleType nmChannelHandle,

assigned to.

64 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00479] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled is set to TRUE the UdpNm implementation shall provide an API

UdpNm\_RequestSynchronizedPncShutdown. ⌋( SRS\_Nm\_02503)

<span id="page-64-0"></span>**8.4 Call-back notifications**

)

**[SWS\_UdpNm\_00228]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

*Available via* UdpNm.h

result passed by SoAd ⌋()

and is implemented by the UdpNm module.

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

context.

*Sync/Async* Synchronous

*Syntax*

<span id="page-64-1"></span>**8.4.1 UdpNm\_SoAdIfTxConfirmation**

*Service Name* UdpNm\_SoAdIfTxConfirmation

 PduIdType TxPduId, Std\_ReturnType result

void UdpNm\_SoAdIfTxConfirmation (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

Note: The callback function UdpNm\_SoAdIfTxConfirmation is called by the SoAd

Note: The callback function UdpNm\_SoAdIfTxConfirmation is either called on interrupt level (interrupt mode) or on task level (Polling Mode) with respect to the

The value passed to UdpNm via the API parameter TxPduId shall refer to the NM channel handle, i.e. a mapping from PduId to NM channel handle is not necessary.

[SWS\_UdpNm\_00316] ⌈ If UdpNmComUserDataSupport is enabled the UdpNm shall call PduR\_UdpNmTxConfirmation within the message transmission confirmation function UdpNm\_SoAdIfTxConfirmation called by the SoAd and with

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

65 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

<span id="page-65-0"></span>**8.4.2 UdpNm\_SoAdIfRxIndication**

*Service Name* UdpNm\_SoAdIfRxIndication

)

RxPdu

Pdu InfoPtr

*Sync/Async* Synchronous

void UdpNm\_SoAdIfRxIndication (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Id ID of the received PDU.

PDU.

PduIdType RxPduId,

**[SWS\_UdpNm\_00231]**⌈

*Syntax*

*Service ID [hex]* 0x42

*Parameters* 

*Parameters* 

*Parameters* 

of the SoAd.

<span id="page-65-1"></span>necessary.

*Service* 

*Syntax*

*(inout)* None

*(out)* None

*Return value* None

*Available via* UdpNm.h

**[SWS\_UdpNm\_91001]**⌈

**8.4.3 UdpNm\_SoAdIfTriggerTransmit**

*Name* UdpNm\_SoAdIfTriggerTransmit

 PduIdType TxPduId, PduInfoType\* PduInfoPtr

*(in)*

⌋()

66 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Std\_ReturnType UdpNm\_SoAdIfTriggerTransmit (

*Description* Indication of a received PDU from a lower layer communication interface module.

The callback function UdpNm\_SoAdIfRxIndication called by the SoAd and implemented by the UdpNm module. It is called in case of a receive indication event

The value passed to UdpNm via the API parameter udpNmRxPduId shall refer to the UdpNm channel handle, i.e. a mapping from PduId to UdpNm channel handle is not

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of copied bytes. E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be

used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

Std\_- Return-Type

*(out)* None

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

NOT\_OK without changing PduInfoPtr.

normal data within the call of UdpNm\_TriggerTransmit:

Set the PNSR bit in the [CBV](#page-41-1) to 1

byteIndex = (PncId div 8)

*Service ID [hex]* 0x41

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

⌋()

*Available via* UdpNm.h

67 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Note:** The UdpNm modul has to aggregate all PNCs which were indicated for a synchronized PNC shutdown and transfer the pncId's to a byte array (PN Info range). Each bit (PN bit) of the PN Info range represent a particular PNC. The byteIndex and

[SWS\_UdpNm\_00377] ⌈ If UdpNmComUserDataSupport is enabled the UdpNm shall collect the NM User Data from the referenced NM I-PDU by calling PduR\_UdpNmTriggerTransmit and combine the user data with the further NM

[SWS\_UdpNm\_00480] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled is set to TRUE and requests for synchronized PNC shutdown are pending, then the UdpNm module shall set for this message additionally the following data beneath the

 Overwrite the PN information in the user data (after NM User Data has been fetched, if UdpNmComUserDataSupport is enabled) by setting bits that correspond to PNC IDs stored as pending request for a synchronized PNC

bytes within the call of UdpNm\_SoAdIfTriggerTransmit. ⌋(SRS\_Nm\_02503)

shutdown to 1 and all other bits to 0.⌋( SRS\_Nm\_02545 )

bitindex within the PN Info range of PN bit shall be determined as follows:

[SWS\_UdpNm\_00378] ⌈ The function UdpNm\_SoAdIfTriggerTransmit shall

Note: The function UdpNm\_SoAdIfTriggerTransmit might be called by the SoAd

Main function of the UdpNm which processes the algorithm describes in that

UdpNm\_MainFunction\_0() represents the UdpNm instance for the UDP channel 0 UdpNm\_MainFunction\_1() represents the UdpNm instance for the UDP channel 1

copy the NM PDU data of the according NM PDU requested by TxPduId. ⌋()

void UdpNm\_MainFunction<Instance\_Id> (

<span id="page-67-3"></span>In this chapter all interfaces required from other modules are listed.

*File Description*

Mode.

bitIndex = (PncId mod 8)

**8.5 Scheduled Functions**

 void )

*Available via* SchM\_UdpNm.h

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*API Function Header* 

<span id="page-67-1"></span>**8.5.1 UdpNm\_MainFunction\_<Instance Id>**

*Name* UdpNm\_MainFunction<Instance\_Id>

document. E.g.:

<span id="page-67-0"></span>in an interrupt context.

**[SWS\_UdpNm\_00234]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x13

*Description*

the module.

Nm\_BusSleep-

Nm\_Network-

**[]**⌈

<span id="page-67-2"></span>⌋()

68 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Mode Nm.h Notification that the network management has entered Network Mode.

Mode Nm.h Notification that the network management has entered Bus-Sleep

This chapter defines all interfaces which are required to fulfill the core functionality of

Notification that a NM-message has been received in the Bus-Sleep Mode, what indicates that some nodes in the network have already

entered the Network Mode.

Sleep Mode.

Transmit SoAd.h Requests transmission of a PDU.

BusSleepMode Nm.h Notification that the network management has entered Prepare Bus-

Nm\_Network-

Nm\_Prepare-

SoAd\_If-

⌋()

StartIndication Nm.h

69 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-69-0"></span>**8.6.2 Optional Interfaces**

**[SWS\_UdpNm\_91006]**⌈

*API Function Header* 

*File Description*

Det\_ReportError Det.h Service to report development errors.

request.

of the module.

Nm\_CarWakeUp-

Nm\_CoordReady-

Nm\_CoordReady-

Nm.h

Nm.h

Nm.h

PduR\_ Udp Nm.h

PduR\_ Udp Nm.h

Nm\_Forward-Synchronized-PncShutdown

Nm\_PduRx-

Nm\_Remote-Sleep-Cancellation

Nm\_Remote-

Nm\_Repeat-Message-Indication

Nm\_State-Change-Notification

Nm\_TxTimeout-

PduR\_UdpNmRx-

PduR\_UdpNm-TriggerTransmit

Indication

ToSleep-Cancellation

70 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

without changing PduInfoPtr.

This chapter defines all interfaces which are required to fulfill an optional functionality

Indication Nm.h This function is called by a <Bus>Nm to indicate reception of a CWU

the Control Bit Vector is set back to 0.

ToSleepIndication Nm.h Sets an indication, when the NM Coordinator Sleep Ready bit in the

SleepIndication Nm.h Notification that the network management has detected that all other

Exception Nm.h Service to indicate that an attempt to send an NM message failed.

interface module.

Control Bit Vector is set

**Tags:**atp.Status=draft

Indication Nm.h Notification that a NM message has been received.

Mode.

Nm.h Cancels an indication, when the NM Coordinator Sleep Ready bit in

Notification that the network management has received a PN shutdown message on a particular NM-channel. This is used to grant a nearly synchronized PNC shutdown across the entire PN topology.

Notification that the network management has detected that not all other nodes on the network are longer ready to enter Bus-Sleep

Service to indicate that an NM message with set Repeat Message Re- quest Bit has been received. This is needed for node detection

Indication of a received PDU from a lower layer communication

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfo Ptr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK

nodes on the network are ready to enter Bus-Sleep Mode.

and the Dynamic PNC-to-channel-mapping feature.

Nm.h Notification that the state of the lower layer <BusNm> has changed.

The lower layer communication interface module confirms the

transmission of a PDU, or the failure to transmit a PDU.

PduR\_UdpNmTx-Confirmation

<span id="page-70-1"></span>Not applicable

Not applicable

<span id="page-70-0"></span>⌋()

PduR\_ Udp Nm.h

**8.6.3 Configurable interfaces**

**8.7 Service Interfaces**

71 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

The following figure shows an UML state diagram with respect to the API specification. Mode change related transitions are denoted in green, error handling

Network Mode

/Start NM-Timeout Timer; Start Repeat Message Timer; Nm\_NetworkMode();

Network Mode

Wait Bus Sleep Timer has expired /Nm\_BusSleepMode()

UdpNm\_NetworkRequest();

UdpNm\_PassiveStartUp();

UdpNm\_NetworkRequest();

/Start Repeat Message Timer

UdpNm\_SoAdRxIndication();

Repeat Message State

Repeat Message Timer has expired

Normal Operation State Ready Sleep State

[UdpNmPnHandleMultipleNetworkRequests

UdpNm\_NetworkRelease();

UdpNm\_NetworkRequest();

== FALSE]

[Network Requested]

Repeat Message

[Network Released]

Repeat Message Bit Received, UdpNm\_RepeatMessageRequest(); /Start Repeat Message Timer;

[UdpNmPnHandleMultipleNetworkRequests == TRUE]

related transitions in red and optional node detection related transitions in blue.

UdpNm\_NetworkRequest();

<span id="page-71-0"></span>**8.8 UML State chart diagram**

Bus-Sleep Mode

PowerOff

UdpNm\_PassiveStartUp();

UdpNm\_SoAdTxConfirmation(); /Start NM-Timeout Timer;

Repeat Message Bit Received, UdpNm\_RepeatMessageRequest(); /Start Repeat Message Timer;

NM-Timeout Timer has expired /Start NM-Timeout Timer;

NM-Timeout Timer has expired /Start NM-Timeout Timer;

PowerOff PowerOff

UdpNm\_Init() /Initialization of UdpNm

UdpNm\_SoAdRxIndication(); /Nm\_NetworkStartIndication();

UdpNm\_SoAdRxIndication(); /Start NM-Timeout Timer;

72 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Figure 6: State chart diagram.**

AUTOSAR CP R20-11

Prepare Bus-Sleep Mode

NM-Timeout Timer has expired /Start Wait Bus-Sleep Timer; Nm\_PrepareBusSleepMode();

Message Timeout Timer

<span id="page-72-0"></span>**9 Sequence diagrams and Transition Tables**

«module» UdpNm: UdpNm Message Cycle Timer

UdpNm\_SoAdIfTxConfirmation(PduIdType, Std\_ReturnType) UdpNm\_SoAdIfTxConfirmation()

SoAd\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

SoAdIf\_Transmit()

StartTimer(UdpNmMsgCycleTime)

TimerExpired()

StartTimer(UdpNmTimeoutTime)

**Figure 7: Sequence diagram – PDU transmission.**

*Call direction Action/Decision Description*

SoAd->UdpNm UdpNm\_SoAdIfRxIndication()

<span id="page-72-1"></span>**9.1 UdpNmTransmission**

loop repeated for every transmission

<span id="page-72-2"></span>**9.2 UdpNm Reception**

«module» Nm: Nm

73 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

AUTOSAR CP R20-11

«module» SoAd: SoAd

Message Timeout Timer

Message Cycle Timer

StartTimer(UdpNmTimeoutTime)

UdpNm\_SoAdIfRxIndication()

**Figure 8: Sequence diagram – PDU reception.**

UdpNm\_SoAdIfRxIndication(PduIdType, PduInfoType\*)

«Module» :UdpNm

loop repeated for every transmission

74 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

AUTOSAR CP R20-11

«Module» :SoAd

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-74-1) describes fundamentals. It also specifies a template (table) to be use for the parameter specification. Chapter [10.1](#page-74-1) is intended to remain in the specification document to ensure

Chapter [10.2](#page-74-2) specifies the structure (containers) and the parameters of module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation

The configuration parameters are divided into parameters used to enable features, parameters affecting all instances of the UdpNm and parameters affecting the

[SWS\_UdpNm\_00026] ⌈ All configuration items shall be located outside the kernel of

[SWS\_UdpNm\_00202] ⌈ The container UdpNm\_ChannelConfig specifies configuration parameter that shall be located in a data structure of type

[SWS\_UdpNm\_00203] ⌈ Runtime configurable parameters listed in container

UdpNm\_ChannelConfig shall be configurable for each NM-cluster separately. ⌋()

<span id="page-74-1"></span>Chapter [10.3](#page-101-1) specifies published information of module UdpNm.

**10.2 Containers and configuration parameters**

<span id="page-74-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

respective instances of the UdpNm.

comprehensiveness.

<span id="page-74-2"></span>*SWS\_BSWGeneral.*

UdpNm.

specific.

specific.

the module. ⌋()

UdpNm\_ConfigType. ⌋()

75 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

UDP NM configured from the CanTrcv Module perspective.

<span id="page-75-0"></span>**10.2.1 UdpNm**

*Included Containers* 

*Module Name UdpNm Module Description* -- *Post-Build Variant Support* true

<span id="page-75-1"></span>**10.2.2 UdpNmGlobalConfig**

*Parent Container* UdpNm

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00001 :**  *Container Name* UdpNmGlobalConfig

*SWS Item* **ECUC\_UdpNm\_00006 :** 

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00013 :**  *Name* UdpNmComControlEnabled

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*Name* UdpNmBusSynchronizationEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_UdpNm\_00088 :** 

*Container Name Multiplicity Scope / Dependency* 

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

UdpNmGlobalConfig 1 This container contains all global configuration parameters of

*Description* This container contains all global configuration parameters of UDP NM

*Description* Pre-processor switch for enabling bus synchronization support.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured from the CanTrcv Module perspective.

This feature is required for gateway nodes only.

It must not be defined if UdpNmPassiveModeEnabled==true.

This parameter shall be derived from NmBusSynchronizationEnabled.

76 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Description* Pre-processor switch for enabling the Communication Control support.

dependency: calculationFormula = If (UdpNmPassiveModeEnabled ==

False) then Equal(NmComControlEnabled) else Equal(False)

dependency: If UdpNmPassiveModeEnabled == True then

dependency: UdpNmCoordinatorSyncSupport has to be set to FALSE if

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00055 :**  *Name* UdpNmComUserDataSupport

*Description* Enable/disable the user data support.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* UdpNmDynamicPncToChannelMappingSupport

handling.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables/disables the coordinator synchronization support.

*Link time* -- *Post-build time* --

UdpNmPassiveModeEnabled is set to TRUE.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Description* Switches the development error detection and notification on or off.

UdpNmComUserDataSupport = False

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00059 :** 

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00002 :**  *Name* UdpNmDevErrorDetect *Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00094 :** 

*Parent Container* UdpNmGlobalConfig

*Name* UdpNmCoordinatorSyncSupport

77 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Description* Precompile time switch to enable the dynamic PNC-to-channel-mapping

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic PNC-to-channel-mapping is enabled

**Tags:**

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00009 :** 

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00014 :**  *Name* UdpNmNumberOfChannels *Parent Container* UdpNmGlobalConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_UdpNm\_00010 :**  *Name* UdpNmPassiveModeEnabled

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00011 :** 

*Name* UdpNmImmediateRestartEnabled

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: ECU

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Number of NM channels allowed within one ECU.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling support of the Passive Mode.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling the immediate transmission of a NM

PACKET upon bus-communication request in Prepare-Bus-Sleep mode.

Must not be defined if UdpNmPassiveModeEnabled== true.

78 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

This parameter shall be derived from NmPduRxIndicationEnabled.

*Name* UdpNmPduRxIndicationEnabled

*Description* Pre-processor switch for enabling the PDU Rx Indication.

*Link time* -- *Post-build time* --

*Description* Specifies if UdpNm calculates the PN request information for internal and

false: PN request are not calculated

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies the runtime of the reset timer in seconds. This reset time is valid

UdpNm Channel

external requests. (EIRA) true: PN request are calculated

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmPnEnabled == true for at least one

for the reset of PN requests in the EIRA and in the ERA. The value shall be the same for every channel. Thus it is a global config parameter.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00066 :**  *Name* UdpNmPnEiraCalcEnabled *Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_UdpNm\_00065 :**  *Name* UdpNmPnResetTime *Parent Container* UdpNmGlobalConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Class* 

*Class* 

*Scope / Dependency* scope: local

79 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

dependency: only available if UdpNmPnEnabled == true for at least one

received a PN shutdown message on a NM-channel which refer to a ComM channel that is actively coordinated by a PNC gateway.

dependency: This parameter shall only be set to TRUE if

It must not be defined if UdpNmPassiveModeEnabled==true. This parameter shall be derived from NmRemoteSleepIndEnabled.

This parameter shall be derived from NmStateChangeIndEnabled.

UdpNmSynchronizedPncShutdownEnabled is set to TRUE on at least one

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00096 :** 

**Tags:**

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00005 :** 

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00012 :** 

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00004 :**  *Name* UdpNmUserDataEnabled

*Name* UdpNmStateChangeIndEnabled

*Name* UdpNmRemoteSleepIndEnabled

UdpNm Channel.

*Name* UdpNmPnSyncShutdownErrorReactionEnabled

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

channel.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling remote sleep indication support.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

This feature is required for gateway nodes only.

*Description* Pre-processor switch for enabling reaction, if a top-level PNC coordinator

80 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Description* Pre-processor switch for enabling the UDP NM state change notification.

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00003 :**  *Name* UdpNmVersionInfoApi *Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00062 :**  *Name* UdpNmPnEiraRxNSduRef *Parent Container* UdpNmGlobalConfig

*Type* Reference to [ Pdu ]

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Description* Pre-processor switch for enabling user data support.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling version info API support.

*Link time* -- *Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Reference to a Pdu in the COM-Stack. Only one SduRef is required for

UdpNm because the EIRA is the aggregation over all Ethernet Channels.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

This parameter shall be derived from NmUserDataEnabled.

81 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

UdpNmVersionInfoApi: EcucBooleanParamDef defaultValue = false

UdpNmRemoteSleepIndEnabled: EcucBooleanParamDef

UdpNmImmediateRestartEnabled: EcucBooleanParamDef

UdpNmPduRxIndicationEnabled: EcucBooleanParamDef

UdpNmComControlEnabled: EcucBooleanParamDef

UdpNmComUserDataSupport: EcucBooleanParamDef

UdpNmDynamicPncToChannelMappingSupport: EcucBooleanParamDef

dependency: only available if UdpNmPnEnabled == true for at least one

*Scope / Dependency* scope: local

*Included Containers* 

UdpNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

UdpNmGlobalConfig:

UdpNm Channel

UdpNmChannelConfig 1..\* This container contains the channel-specific configuration

parameters of the UdpNm.

EcucBooleanParamDef defaultValue = false

UdpNmUserDataEnabled: EcucBooleanParamDef

UdpNmBusSynchronizationEnabled: EcucBooleanParamDef

UdpNmPassiveModeEnabled: EcucBooleanParamDef

UdpNmStateChangeIndEnabled: EcucBooleanParamDef

UdpNmNumberOfChannels: EcucIntegerParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

UdpNmCoordinatorSyncSupport: EcucBooleanParamDef

UdpNmPnSyncShutdownErrorReactionEnabled: EcucBooleanParamDef

min = 1 max = 255

+parameter

+parameter

+parameter

+parameter

*Container Name Multiplicity Scope / Dependency* 

UdpNmPnInfo 0..1 PN information configuration

EcucParamConfContainerDef UdpNmDevErrorDetect:

+parameter

+parameter

+parameter

+parameter

82 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Figure 9: Diagram: UdpNmGlobalConfig**

<span id="page-82-0"></span>**10.2.3 UdpNmChannelConfig**

*Configuration Parameters*

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_UdpNm\_00089 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*Name* UdpNmAllNmMessagesKeepAwake

*Description* Specifies if UdpNm drops irrelevant NM PDUs.

*Class* 

*Class* 

*SWS Item* **ECUC\_UdpNm\_00017 :**  *Container Name* UdpNmChannelConfig *Parent Container* UdpNmGlobalConfig

*SWS Item* **ECUC\_UdpNm\_00074 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*Name* UdpNmActiveWakeupBitEnabled

module.

the UdpNm.

*Description* This container contains the channel-specific configuration parameters of

*Description* Enables/Disables the handling of the Active Wakeup Bit in the UdpNm

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

dependency: This parameter is only valid if UdpNmPassiveModeEnabled is False.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

this ECU triggers the standard RX indication handling

false: Only NM PDUs with a PNI bit = true and containing a PN request for

true: Every NM PDU triggers the standard RX indication handling

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

83 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

dependency: only available if UdpNmPnEnabled == true

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmCarWakeUpRxEnabled == TRUE UdpNmCarWakeupBytePosition ≥ number of enabled system bytes (CBV,

source node identifier UdpNmCarWakeUpFilterNodeId is considered as

dependency: only available if UdpNmCarWakeUpRxEnabled == TRUE

*Description* Specifies the Bit position of the CWU within the NM PDU.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies the Byte position of the CWU within the NM PDU.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* false

*SWS Item* **ECUC\_UdpNm\_00086 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucIntegerParamDef

*Name* UdpNmCarWakeUpBytePosition

NID)

*Name* UdpNmCarWakeUpFilterEnabled

CWU request.

*SWS Item* **ECUC\_UdpNm\_00077 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*Class* 

*Class* 

*SWS Item* **ECUC\_UdpNm\_00087 :**  *Name* UdpNmCarWakeUpBitPosition

*Parent Container* UdpNmChannelConfig

*Type* EcucIntegerParamDef

84 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Description* If CWU filtering is supported, only the CWU bit within the NM PDU with

FALSE - CWU filtering is not supported TRUE - CWU filtering is supported.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the CWU bit within the NM PDU with source node identifier UdpNmCarWakeUpFilterNodeId is considered as CWU request.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmCarWakeUpFilterEnabled == TRUE

dependency: only available if UdpNmCarWakeUpRxEnabled == TRUE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Enables or disables support of CarWakeUp bit evaluation in received NM

FALSE - CarWakeUp not supported. TRUE - CarWakeUp supported.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Name* UdpNmDynamicPncToChannelMappingEnabled

mapping feature.

*Description* Source node identifier for CWU filtering. If CWU filtering is supported, only

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_UdpNm\_00076 :**  *Name* UdpNmCarWakeUpRxEnabled

PDUs.

*Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00095 :** 

*Parent Container* UdpNmChannelConfig

*SWS Item* **ECUC\_UdpNm\_00078 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucIntegerParamDef

*Name* UdpNmCarWakeUpFilterNodeId

*Class* 

*Class* 

85 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

False: Dynamic PNC-to-channel-mapping is disabled

*Description* Channel-specific parameter to enable the dynamic PNC-to-channel-

True: Dynamic PNC-to-channel-mapping is enabled

*Link time* X VARIANT-LINK-TIME

UdpNmDynamicPncToChannelMappingSupport is TRUE

UdpNmImmediateNmTransmissions NM PDU transmissions.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the value is zero no immediate NM PDUs are transmitted. The cycle time of immeditate NM PDUs is defined by UdpNmImmediateNmCycleTime.

**Tags:**

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00079 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Name* UdpNmImmediateNmCycleTime

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

<span id="page-85-0"></span>*SWS Item* **ECUC\_UdpNm\_00075 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucIntegerParamDef

*Name* UdpNmImmediateNmTransmissions

*Class* 

*Scope / Dependency* scope: local

atp.Status=draft

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

dependency: This parameter is only valid if

*Description* Defines the number of immediate NM PDUs which shall be transmitted. If

UdpNmImmediateNmTransmissions is greater one.

dependency: Shall only be TRUE if

*Description* Defines the immediate NM PDU cycle time in seconds which is used for

86 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

dependency: If UdpNmImmediateRestartEnabled = true then

If UdpNmPnHandleMultipleNetworkRequests == True then

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

This parameter is only valid if UdpNmPassiveModeEnabled is disabled.

This parameter is only valid if UdpNmPassiveModeEnabled is disabled.

UdpNmImmediateNmTransmissions = 0

UdpNmImmediateNmTransmissions > 0

*Description* Call cycle of UdpNm\_MainFunction\_x for the respective instance in [s].

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

for transmit scheduling.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Period of a NM-message. It determines the periodic rate and is the basis

NmTimeoutTime = n \* UdpNmMsgCycleTime

of the transmission. < UdpNmMsgCycleTime

*Description* Time offset in the periodic transmission node. It determines the start delay

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00032 :**  *Name* UdpNmMainFunctionPeriod *Parent Container* UdpNmChannelConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_UdpNm\_00029 :**  *Name* UdpNmMsgCycleOffset *Parent Container* UdpNmChannelConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_UdpNm\_00028 :**  *Name* UdpNmMsgCycleTime *Parent Container* UdpNmChannelConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*SWS Item* **ECUC\_UdpNm\_00090 :** 

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

87 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Name* UdpNmNodeDetectionEnabled

*Description* Pre-processor switch for enabling the node detection support.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Pre-processor switch for enabling the source node identifier.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the position of the control bit vector within the NM PACKET.

This parameter shall be derived from NmNodeDetectionEnabled. This parameter shall only be enabled if UdpNmNodeIdEnabled == true.

If(UdpNmPduCbvPosition != UDPNM\_PDU\_OFF) then Equal(NmNodeDetectionEnabled) else Equal(False).

*Link time* X VARIANT-LINK-TIME

dependency: Not available if UdpNmPassiveModeEnabled

*Link time* X VARIANT-LINK-TIME

This parameter shall be derived from NmNodeIdEnabled.

*Link time* X VARIANT-LINK-TIME

The value of the parameter represents the location of the control bit vector in the NM PACKET (UDPNM\_PDU\_BYTE\_0 means byte 0, UDPNM\_PDU\_BYTE\_1 means byte 1, UDPNM\_PDU\_OFF means the control bit vector is not part of the

dependency: This parameter is only relevant if UdpNmNodeIdEnabled ==

*Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00031 :** 

*Parent Container* UdpNmChannelConfig *Description* Node identifier of local node.

*Type* EcucIntegerParamDef

True.

*SWS Item* **ECUC\_UdpNm\_00091 :**  *Name* UdpNmNodeIdEnabled *Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* UdpNmNodeId

*Multiplicity* 0..1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00026 :**  *Name* UdpNmPduCbvPosition *Parent Container* UdpNmChannelConfig

NM PACKET)

88 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

if (UdpNmPduCbvPosition != UDPNM\_PDU\_OFF && UdpNmPduNidPosition != UDPNM\_PDU\_OFF) then UdpNmPduCbvPosition != UdpNmPduNidPosition

if (UdpNmPduCbvPosition != UDPNM\_PDU\_OFF && UdpNmPduNidPosition == UDPNM\_PDU\_OFF) then UdpNmPduCbvPosition = UDPNM\_PDU\_BYTE0

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

The value of the parameter represents the location of the source node identifier in the NM PACKET (UDPNM\_PDU\_BYTE\_0 means byte 0, UDPNM\_PDU\_BYTE\_1 means byte 1, UDPNM\_PDU\_OFF means source node identifier is not part of the

See also UdpNmPduNidPosition

UDPNM\_PDU\_BYTE\_1 -- UDPNM\_PDU\_OFF --

*Post-build time* --

*Description* Defines the position of the source node identifier within the NM PACKET. ImplementationType: UdpNm\_PduPositionType

> if (UDPNM\_PDU\_NID\_POSITION != UDPNM\_PDU\_OFF && UDPNM\_PDU\_CBV\_POSITION != UDPNM\_PDU\_OFF) then UDPNM\_PDU\_NID\_POSITION != UDPNM\_PDU\_CBV\_POSITION

if (UDPNM\_PDU\_NID\_POSITION != UDPNM\_PDU\_OFF && UDPNM\_PDU\_CBV\_POSITION == UDPNM\_PDU\_OFF) then UDPNM\_PDU\_IND\_POSITION = UDPNM\_PDU\_BYTE0

UDPNM\_PDU\_BYTE\_1 Byte 1 is used.

UDPNM\_PDU\_OFF Node Identification is not used.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope /* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope /* 

*Configuration* 

*Dependency* 

*Value* 

*Class* 

*Value* 

*Class* 

*Configuration* 

*Dependency* 

*Type* EcucEnumerationParamDef

scope: local

NM PACKET)

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_UdpNm\_00061 :**  *Name* UdpNmPnEnabled *Parent Container* UdpNmChannelConfig

See also UdpNmPduCbvPosition

*Range* UDPNM\_PDU\_BYTE\_0 Byte 0 is used.

*Post-build time* --

*Description* Enables or disables support of partial networking.

*SWS Item* **ECUC\_UdpNm\_00025 :**  *Name* UdpNmPduNidPosition *Parent Container* UdpNmChannelConfig

*Range* UDPNM\_PDU\_BYTE\_0 --

89 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

false: Partial networking Range not supported

true: Partial networking supported

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

requests. (ERA)

*Description* Specifies if UdpNm calculates the PN request information for external

false: PN request are not calculated true: PN request are calculated.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmPnEnabled == true

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmPnEnabled == true

true: UdpNm\_NetworkRequest triggers a change from NO to RM.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_UdpNm\_00063 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*Name* UdpNmPnHandleMultipleNetworkRequests

*Description* false: UdpNm\_NetworkRequest is ignored in NO.

*SWS Item* **ECUC\_UdpNm\_00060 :**  *Name* UdpNmPnEraCalcEnabled *Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*Class* 

*Class* 

*Class* 

*Type* EcucBooleanParamDef

90 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

dependency: only available if UdpNmPnEnabled == true

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

It defines the time in [s] how long it shall take to recognize that all other

The value of n decremented by one determines the amount of lost NM packets that can be tolerated by the Remote Sleep Indication procedure.

It defines the time in seconds how long the NM shall stay in the Repeat

dependency: UdpNmRepeatMessageTime = n \* UdpNmMsgCycleTime; UdpNmRepeatMessageTime > UdpNmImmediateNmTransmissions \*

Typically it should be equal to: n \* UdpNmMsgCycleTime, where n denotes the number of NM PDUs that are normally sent in the Repeat Message

The value of n decremented by one determines the amount of lost NM PDUs that can be tolerated by the node detection procedure. The value 0 denotes that no Repeat Message State is configured. It means that Repeat Message State is transient what implicates that it is left immediately after entrance and in result no start-up stability is guaranteed and no node

Typically it should be equal to: n \* UdpNmMsgCycleTime, where n denotes the number of NM packets that are normally sent before Remote Sleep

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00023 :**  *Name* UdpNmRemoteSleepIndTime *Parent Container* UdpNmChannelConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*SWS Item* **ECUC\_UdpNm\_00022 :**  *Name* UdpNmRepeatMessageTime *Parent Container* UdpNmChannelConfig

*Type* EcucFloatParamDef

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

*Description* Timeout for Repeat Message State.

State.

*SWS Item* **ECUC\_UdpNm\_00092 :**  *Name* UdpNmRepeatMsgIndEnabled

*Parent Container* UdpNmChannelConfig

Message State.

*Description* Timeout for Remote Sleep Indication.

nodes are ready to sleep.

Indication is detected.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

UdpNmImmediateNmCycleTime

detection procedure is possible.

91 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Description* Enable/disable the notification that a RepeatMessageRequest bit has been

*Link time* X VARIANT-LINK-TIME

dependency: UdpNmRepeatMsgIndEnabled = FALSE if

<span id="page-91-0"></span>UdpNmDynamicPncToChannelMappingEnabled == TRUE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: UdpNmRetryFirstMessageRequest = false if

*Link time* X VARIANT-LINK-TIME

UdpNmWaitBusSleepTime. If this parameter is enabled Prepare Bus-Sleep Mode can only be left if ECU is powered off or any restart reason

UdpNmPassiveModeEnabled == TRUE or (CanNmNodeDetectionEnabled

== FALSE && UdpNmDynamicPncToChannelMappingEnabled ==

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

UdpNmRepeatMsgIndEnabled = TRUE if

*Description* Specifies if first message request in UdpNm is repeated until accepted by

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

UdpNmPassiveModeEnabled == true

*Description* If this parameter is disabled Prepare Bus-Sleep Mode is left after

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

received.

FALSE).

*Name* UdpNmRetryFirstMessageRequest

SoAd.

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00085 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00093 :**  *Name* UdpNmStayInPbsEnabled *Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00097 :** 

applies.

*Name* UdpNmSynchronizedPncShutdownEnabled

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Scope / Dependency* scope: local

92 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

synchronized PNC shutdown across a PN topology. This is only used for ECUs in the role of a top-level PNC coordinator or intermediate PNC coordinator. Thus, the PNC gateway functionality is enabled and therefore

*Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucFloatParamDef *Range* [0.002 .. 65.535]

*SWS Item* **ECUC\_UdpNm\_00021 :**  *Name* UdpNmWaitBusSleepTime *Parent Container* UdpNmChannelConfig

*Description* Timeout for bus calm down phase.

*SWS Item* **ECUC\_UdpNm\_00020 :**  *Name* UdpNmTimeoutTime *Parent Container* UdpNmChannelConfig

*Description* Network Timeout for NM packets.

*Class* 

*Description* Specifies if UdpNm handle PN shutdown messages to support a

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

UdpNmPnEraCalcEnabled == TRUE.

It shall be equal for all nodes in the cluster. It shall be greater than UdpNmMsgCycleTime.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

before transition into the Bus-Sleep Mode is initiated.

packets that can be tolerated by the coordination algorithm.

*Link time* X VARIANT-LINK-TIME

FALSE: synchronized PNC shutdown is disabled

TRUE: synchronized PNC shutdown is enabled

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: Only available if UdpNmPnEnabled == TRUE and

before transition into Prepare Bus-Sleep Mode shall take place.

Typically, it should be equal to: x \* UdpNmMsgCycleTime, where n denotes the number of NM PACKET cycle times in the Ready Sleep State

The value of n decremented by one determines the amount of lost NM

It denotes the time in [s] how long the NM shall stay in the Prepare Bus-Sleep Mode before transition into Bus-Sleep Mode shall take place.

It denotes the time in [s] how long the NM shall stay in the Network Mode

ERA calculation is used.

**Tags:**

atp.Status=draft

93 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

It shall be equal for all nodes in the cluster.

*Description* This reference points to the unique channel defined by the ComMChannel

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Reference to a Pdu in the COM-Stack. The SduRef is required for every

shall be mandatory.

ComMChannelId.

*Type* Symbolic name reference to [ ComMChannel ]

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_UdpNm\_00073 :**  *Name* UdpNmPnEraRxNSduRef *Parent Container* UdpNmChannelConfig

*Type* Reference to [ Pdu ]

*Scope / Dependency* scope: local

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*SWS Item* **ECUC\_UdpNm\_00018 :** 

*Parent Container* UdpNmChannelConfig

*Name* UdpNmComMNetworkHandleRef

It shall be long enough to empty all Tx-buffer empty.

*Link time* X VARIANT-LINK-TIME

and provides access to the unique channel index value in

*Link time* X VARIANT-LINK-TIME

UdpNm Channel, because ERA is reported per channel.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: In case UdpNmStayInPbsEnabled is disabled this parameter

94 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Preprocessor switch for enabling the Tx path of Com User

Use case: Setting of NMUserData via SWC.

dependency: only available if UdpNmPnEnabled == true

*Scope / Dependency* scope: local

UdpNmUserDataTxPdu 0..1

*Container Name Multiplicity Scope / Dependency* 

UdpNmRxPdu 1..\* This container describes the UdpNm RX PDU's. UdpNmTxPdu 0..1 This container describes the UdpNm TX PDU's.

Data.

*Included Containers* 

95 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

UdpNmChannelConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

UdpNmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

max = 65.535 UdpNmWaitBusSleepTime: EcucFloatParamDef

upperMultiplicity = 1 UdpNmRepeatMessageTime: EcucFloatParamDef

+parameter

+parameter

+literal

+literal

+literal

+literal

+literal

+literal

min = 0.001 max = 65.535 lowerMultiplicity = 0

+destination

UdpNmRemoteSleepIndTime: EcucFloatParamDef min = 0.001 max = 65.535

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

UDPNM\_PDU\_BYTE\_0: EcucEnumerationLiteralDef UDPNM\_PDU\_BYTE\_1: EcucEnumerationLiteralDef UDPNM\_PDU\_OFF: EcucEnumerationLiteralDef

UDPNM\_PDU\_BYTE\_0: EcucEnumerationLiteralDef UDPNM\_PDU\_BYTE\_1: EcucEnumerationLiteralDef UDPNM\_PDU\_OFF: EcucEnumerationLiteralDef

> UdpNmMsgCycleTime: EcucFloatParamDef min = 0.001

UdpNmStayInPbsEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

UdpNmTxPduRef: EcucReferenceDef

UdpNmTxConfirmationPduId: EcucIntegerParamDef min = 0 max = 4294967296 symbolicNameValue = true UdpNmRxPduId: EcucIntegerParamDef min = 0 max = 4294967296 symbolicNameValue = true

UdpNmRxPduRef: EcucReferenceDef

+reference

+parameter

defaultValue = False UdpNmImmediateNmTransmissions: EcucIntegerParamDef min = 0 max = 255

+reference

+parameter

+parameter

+parameter

UdpNmTxUserDataPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 UdpNmTxUserDataPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true +destination

+destination

+destination

UdpNmCarWakeUpBytePosition: EcucIntegerParamDef min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

> UdpNmCarWakeUpFilterEnabled: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

> > +parameter

UdpNmAllNmMessagesKeepAwake: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

UdpNmSynchronizedPncShutdownEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

max = 65.535 UdpNmMsgCycleOffset: EcucFloatParamDef

+parameter

+parameter

upperMultiplicity = 1 UdpNmMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF

+parameter

+reference

+parameter

UdpNmTimeoutTime: EcucFloatParamDef min = 0.002

+parameter

+parameter

+parameter

+reference

min = 0.0 max = 65.535

UdpNmPduNidPosition: EcucEnumerationParamDef

UdpNmPduCbvPosition: EcucEnumerationParamDef

UdpNmImmediateNmCycleTime: EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = 65.535 UdpNmNodeId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0

+parameter

+parameter

+subContainer

+subContainer

+parameter

+parameter

UdpNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

UdpNmUserDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

+parameter

UdpNmActiveWakeupBitEnabled: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmRetryFirstMessageRequest: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> UdpNmCarWakeUpBitPosition: EcucIntegerParamDef min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1 UdpNmCarWakeUpRxEnabled: EcucBooleanParamDef defaultValue = false

> > UdpNmCarWakeUpFilterNodeId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

UdpNmNodeDetectionEnabled: EcucBooleanParamDef UdpNmNodeIdEnabled: EcucBooleanParamDef UdpNmRepeatMsgIndEnabled: EcucBooleanParamDef

96 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

+parameter

UdpNmDynamicPncToChannelMappingEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10: UdpNmChannelConfig**

*Description* ID of the RxPdu that will be used by a RxIndication of the lower layer.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* The reference to a PDU in the global PDU structure described in the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

the UdpNm module to derive the PDU Id.

*Link time* X VARIANT-LINK-TIME

AUTOSAR ECU Configuration Specification. This reference will be used by

*Link time* -- *Post-build time* --

<span id="page-96-0"></span>**10.2.4 UdpNmRxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00038 :** 

*SWS Item* **ECUC\_UdpNm\_00043 :** 

*Description* This container describes the UdpNm RX PDU's.

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* UdpNmChannelConfig

*Container Name* UdpNmRxPdu

*Name* UdpNmRxPduId *Parent Container* UdpNmRxPdu

*Range* 0 .. 4294967296

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00039 :** 

*Name* UdpNmRxPduRef *Parent Container* UdpNmRxPdu

*Type* Reference to [ Pdu ]

97 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-97-0"></span>**10.2.5 UdpNmTxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00036 :** 

*SWS Item* **ECUC\_UdpNm\_00042 :**  *Name* UdpNmTxConfirmationPduId

*Description* This container describes the UdpNm TX PDU's.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Id of the TxPdu that will be used by a TxConfirmation from the lower layer.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* The reference to a PDU in the global PDU structure described in the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

the UdpNm module to derive the PDU Id.

*Link time* X VARIANT-LINK-TIME

AUTOSAR ECU Configuration Specification. This reference will be used by

*Link time* -- *Post-build time* --

*Parent Container* UdpNmChannelConfig

*Container Name* UdpNmTxPdu

*Parent Container* UdpNmTxPdu

*Range* 0 .. 4294967296

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00037 :** 

*Name* UdpNmTxPduRef *Parent Container* UdpNmTxPdu

*Type* Reference to [ Pdu ]

98 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-98-0"></span>**10.2.6 UdpNmUserDataTxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00057 :**  *Name* UdpNmTxUserDataPduRef *Parent Container* UdpNmUserDataTxPdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_UdpNm\_00056 :**  *Container Name* UdpNmUserDataTxPdu *Parent Container* UdpNmChannelConfig

*SWS Item* **ECUC\_UdpNm\_00058 :**  *Name* UdpNmTxUserDataPduId *Parent Container* UdpNmUserDataTxPdu

*Description* Preprocessor switch for enabling the Tx path of Com User Data.

*Description* This parameter defines the Handle ID of the NM User Data I-PDU.

*Link time* -- *Post-build time* --

*Description* Reference to the NM User Data I-PDU in the global PDU collection.

*Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

Use case: Setting of NMUserData via SWC.

99 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-99-0"></span>**10.2.7 UdpNmPnInfo**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

*Range* 1 .. 63 *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 1 .. 63 *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00067 :** 

*Description* PN information configuration

*SWS Item* **ECUC\_UdpNm\_00069 :**  *Name* UdpNmPnInfoLength *Parent Container* UdpNmPnInfo

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_UdpNm\_00068 :**  *Name* UdpNmPnInfoOffset *Parent Container* UdpNmPnInfo

*Type* EcucIntegerParamDef

*Description* Specifies the length of the PN request information in the NM message.

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmPnEnabled == true for at least one

dependency: only available if UdpNmPnEnabled == true for at least one

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies the offset of the PN request information in the NM message.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

UdpNm Channel.

UdpNm Channel.

*Container Name Multiplicity Scope / Dependency*  UdpNmPnFilterMaskByte 1..63 PN information configuration

*Container Name* UdpNmPnInfo *Parent Container* UdpNmGlobalConfig

100 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

UdpNmGlobalConfig: EcucParamConfContainerDef

UdpNmChannelConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

UdpNmPnEraRxNSduRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

UdpNmPnEiraRxNSduRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmPnHandleMultipleNetworkRequests: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmPnResetTime: EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

UdpNmPnInfo: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

101 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

UdpNmPnEraCalcEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmPnEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+parameter

**Figure 12: Diagram: UdpNmPNConfig**

+parameter

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

UdpNmPnInfoOffset: EcucIntegerParamDef

min = 1 max = 63 defaultValue = 1 UdpNmPnInfoLength: EcucIntegerParamDef min = 1 max = 63 defaultValue = 1 UdpNmPnFilterMaskByte: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 63

UdpNmPnEiraCalcEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+subContainer

AUTOSAR CP R20-11

UdpNmPnFilterMaskByteIndex: EcucIntegerParamDef min = 0 max = 63

UdpNmPnFilterMaskByteValue: EcucIntegerParamDef min = 0 max = 255 defaultValue = 0

+parameter

+parameter

<span id="page-101-0"></span>**10.2.8 UdpNmPnFilterMaskByte**

*Parent Container* UdpNmPnInfo

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Range* 0 .. 255 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-101-1"></span>**10.3 Published parameters**

*Range* 0 .. 63 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00070 :**  *Container Name* UdpNmPnFilterMaskByte

*Description* PN information configuration

*SWS Item* **ECUC\_UdpNm\_00071 :**  *Name* UdpNmPnFilterMaskByteIndex *Parent Container* UdpNmPnFilterMaskByte

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_UdpNm\_00072 :**  *Name* UdpNmPnFilterMaskByteValue *Parent Container* UdpNmPnFilterMaskByte

*Type* EcucIntegerParamDef

byte array.

*Description* Parameter to configure the filter mask byte.

102 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

*Description* Index of the filter mask byte. Specifies the position within the filter mask

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmPnEnabled == true for at least one UdpNm Channel. UdpNmPnFilterMaskByteIndex < UdpNmPnInfoLength

dependency: only available if UdpNmPnEnabled == true for at least one UdpNm Channel; UdpNmPnFilterMaskByteIndex < UdpNmPnInfoLength

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

[SWS\_UdpNm\_NA\_00999] ⌈ This specification item references requirements that are

not applicable to this specification. ⌋ (SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00336, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00160, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00335, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00377, SRS\_BSW\_00306, SRS\_BSW\_00309, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_Nm\_00151, SRS\_Nm\_00046, SRS\_Nm\_00050, SRS\_Nm\_00052, SRS\_Nm\_02509, SRS\_Nm\_00153, SRS\_Nm\_00054, SRS\_Nm\_00142, SRS\_Nm\_00144,

<span id="page-102-0"></span>**11 Not applicable requirements**

SRS\_Nm\_00147, SRS\_Nm\_00154)

103 of 103 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement