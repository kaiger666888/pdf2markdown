Added handling of internal

Improved synchronized Pnc

NM PDU filter algorithm and

obsolete and replaced Traceability directly to RS\_Nm

 Updates for CONC 641 VSNM Updates for Light CONC 685

Det error handling corrected

Changed Document Status from

Node Detection Configuration per

 Det error handling corrected Bug fixes and editorial changes

 Added Trigger Transmit feature Car Wakeup support completed Immediate TX Transmission

 Harmonization of API Minor corrections

Final to published

 Header file cleanup Minor corrections

channel

corrected

Editorial changes

aggregation of internal and external requested partial networks is now

requested Pnc

shutdown

Minor changes

1 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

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

2021-11-25 R21-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 414

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

 Revised Error Classification Added support for Car Wakeup Bug fixes and editorial changes

Revised Partial Networking

Extended Production Errors

Requirements

Editorial Changes

Editorial changes

documentation

Networking

Editorial changes

Initial Release

Added support for Partial

 Minor bug fixes Editorial Changes

Harmonization of API description

Revised Spontaneous Transmission

Removed chapter(s) on change

Added updated production errors

 Support coordinated shutdown New traceability mechanism

Harmonization of NM interfaces

ComStack Harmonization

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release

Release Management

Management

Administration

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

2010-02-02 3.1.4 AUTOSAR

2 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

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

3 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-6-0"></span>**1 Introduction and Functional Overview**

mode of the network.

[\[9\].](#page-8-2)

This document describes the concept, core functionality, optional features, interfaces and configuration issues of the AUTOSAR UDP Network Management (UdpNm). UdpNm is intended to be an optional feature. It is intended to work together with a TCP/IP Stack, independent of the physical layer of the communication system used. The AUTOSAR UDP Network Management is a hardware independent protocol that can be used on TCP/IP based systems (for limitations refer to chapter [4.1\)](#page-10-1). Its main purpose is to coordinate the transition between normal operation and bus-sleep

In addition to the core functionality optional features are provided e.g. to implement a service to detect all present nodes or to detect if all other nodes are ready to sleep. The UDP Network Management (UdpNm) function provides an adaptation between Network Management Interface (Nm) and a TCP/IP Stack (TCP/IP). For a general understanding of the AUTOSAR Network Management functionality please refer to

7 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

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

*PN shutdown message*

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

*NM PDU* Refers to the payload transmitted in a packet. It contains the NM User Data as well

as the Control Bit Vector and the Source Node Identifier. *NM Packet* Refers to an Ethernet Frame containing an IP as well as a UDP header in addition to the data (PDU) transmitted by the NM in the payload section. *NM Message* Most abstract term referring to any single information item transferred within the

*Bus-Off state* Refers to a situation where no cable is connected to the Ethernet HW.

*Description:*

*API* Application Programming Interface

*Acronym or Abbreviation:*

8 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

coordinated channels and starts their shutdown accordingly. *PNC leaf node* A PNC leaf node is an ECU that acts not as a PNC coordinator at all in the

are indicated for a synchronized shutdown set to '1'.

network. It processes PN shutdown message as usual NM messages.

A top-level PNC coordinator transmit PN shutdown messages to indicate a

synchronized PNC shutdown across the PN topology. A PN shutdown message is as NM message which has PNSR bit in the control bit vector and all PNCs which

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

9 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[16] Specification of Compiler Abstraction AUTOSAR\_SWS\_CompilerAbstraction.pdf

[18] Specification of Socket Adaptor AUTOSAR\_SWS\_SocketAdaptor.pdf

[20] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_SWS\_BSWGeneral.pdf

[23] Specification of SystemTemplate AUTOSAR\_TPS\_SystemTemplate

<span id="page-9-0"></span>**3.2 Related standards and norms**

[24] IEEE

<span id="page-9-1"></span>**3.3 Related specification**

[19] Requirements on Ethernet AUTOSAR\_SRS\_Ethernet.pdf

[17] Basic Software Module Description Template AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-9-2"></span>[21] General Specification of Basic Software Modules

AUTOSAR\_PRS\_NetworkManagementProtocol.pdf

http://www.opengroup.org/onlinepubs/000095399/

BSW General), which is also valid for UDP Network Management.

required specification for UDP Network Management.

[22] Specification of the AUTOSAR Network Management Protocol

[25] ISO 14229 Road Vehicles – Unified Diagnostic Services (UDS)

AUTOSAR provides a General Specification on Basic Software modules [\[21\]](#page-9-2) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

10 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-10-0"></span>**4 Constraints and assumptions**

1. One instance of UdpNm is associated with only one NM-Cluster in one

[Figure 2](#page-10-3) presents an AUTOSAR NM stack within an example ECU belonging to two

**id AUTOSAR NM Stack over UDP**

**:Nm**

**:UdpNm :UdpNm**

**:SoAd**

<span id="page-10-3"></span>**Figure 2: AUTOSAR NM stack within an example ECU belonging to two UDP NM-clusters**

[SWS\_UdpNm\_00131]⌈ The AUTOSAR UdpNm algorithm shall support up to 250

Note: The AUTOSAR UdpNm algorithm can support an arbitrary number of nodes per NM-cluster (even more than default 250 nodes per cluster, if necessary) – it is only a matter of configuration, since the upper limit is not fixed and depends on the trade off between response time, fault-tolerance and resulted bus load configured for the AUTOSAR UdpNm coordination algorithm. This might depend on the physical

3. UdpNm is only applicable for TCP/IP based systems.

network. One NM-Cluster can have only one instance of UdpNm in one node. 2. One instance of UdpNm is associated with only one network within the same

<span id="page-10-1"></span>**4.1 Limitations**

ECU.

UDP NM-clusters.

nodes per NM-Cluster by default.

**4.2 Applicability to car domains**

<span id="page-10-2"></span>layer used. ⌋()

N/A

11 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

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

12 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Figure 3: Dependencies on other modules.**

[SWS\_UdpNm\_00081]⌈ The code file structure shall not be fully defined within this

specification. However, the code file structure shall include the following files:

UdpNm\_PBcfg.c (for post build time configurable parameters)

These files shall contain all link time post build time configurable parameters.

UdpNm\_Lcfg.c (for link time configurable parameters)

⌋(SRS\_BSW\_00419, SRS\_BSW\_00346, SRS\_BSW\_00308)

AUTOSAR CP R21-11

**DET**

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_00467

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_00216

SWS\_UdpNm\_00379, SWS\_UdpNm\_00466,

SWS\_UdpNm\_00014, SWS\_UdpNm\_00111, SWS\_UdpNm\_00112, SWS\_UdpNm\_00113, SWS\_UdpNm\_00119, SWS\_UdpNm\_00120, SWS\_UdpNm\_00121, SWS\_UdpNm\_00468,

SWS\_UdpNm\_00315, SWS\_UdpNm\_00317, SWS\_UdpNm\_00377, SWS\_UdpNm\_00464, SWS\_UdpNm\_00479, SWS\_UdpNm\_00495

SWS\_UdpNm\_00178, SWS\_UdpNm\_00215,

<span id="page-12-0"></span>**6 Requirements traceability**

RS\_Nm\_00046 It shall be possible to trigger

RS\_Nm\_00050 The NM shall provide the

Point in Time

RS\_Nm\_00052 The NM interface shall signal to

RS\_Nm\_00054 There shall be a deterministic

switched off.

RS\_Nm\_00142 NM shall provide a mechanism

64 ECUs

RS\_Nm\_00151 The Network Management

RS\_Nm\_00153 The Network Management

nodes

RS\_Nm\_00154 The Network Management API

RS\_Nm\_02503 The NM API shall optionally

RS\_Nm\_02509 The NM interface shall signal to

anymore.

data

RS\_Nm\_02512 The NM shall give the

node

to limit its bus load.

running NM cluster

communication bus

shall optionally provide a possibility to detect present

shall be independent from the

give the possibility to send user

the application that at least one ECU is not ready to sleep

possibility to enable or disable the network management related communication configured for an active NM

RS\_Nm\_00137 NM shall perform

RS\_Nm\_00144 NM shall support

current state of NM

**Requirement Description Satisfied by**

the startup of all Nodes at any

the application that all other ECUs are ready to sleep.

time from the point where all nodes agree to go to bus sleep to the point where bus is

communication system error handling for errors that have impact on the NM behavior.

communication clusters of up to

algorithm shall allow any node to integrate into an already

13 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

RS\_Nm\_02519 The NM Control Bit Vector shall SWS\_UdpNm\_00486, SWS\_UdpNm\_00489,

SWS\_UdpNm\_00045, SWS\_UdpNm\_00475,

SWS\_UdpNm\_00478, SWS\_UdpNm\_00488

SWS\_UdpNm\_00475, SWS\_UdpNm\_00490

SWS\_UdpNm\_00474, SWS\_UdpNm\_00475, SWS\_UdpNm\_00476, SWS\_UdpNm\_00477, SWS\_UdpNm\_00480, SWS\_UdpNm\_00490, SWS\_UdpNm\_00494, SWS\_UdpNm\_91002

SWS\_UdpNm\_00486, SWS\_UdpNm\_00487, SWS\_UdpNm\_00489, SWS\_UdpNm\_00493

SWS\_UdpNm\_00486, SWS\_UdpNm\_00489,

SWS\_UdpNm\_00493

SWS\_UdpNm\_00487

SWS\_UdpNm\_00490

SWS\_UdpNm\_00493

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

contain a PNI (Partial Network

contain a PN shutdown request

algorithm dropping all NM messages that are not relevant

layout of NM messages.

one PNC is released

coordinator shall set the PN shutdown request bit if a least

synchronized PNC shutdown

Networking on Ethernet

and evaluate the need for Partial Networking Learning

Layer (MCAL) may not have hard coded horizontal

modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler

Basic SW Modules shall be documented for a defined configuration for all supported

AUTOSAR Basic SW module shall be readable for human

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software

shall provide a hardware

Information) bit.

RS\_Nm\_02527 Nm shall implement a filter

bit.

RS\_Nm\_02541 NM shall define a common

RS\_Nm\_02542 The NM of the top-level PNC

RS\_Nm\_02545 NM shall handle requests for

RS\_Nm\_02546 UdpNm shall support Partial

RS\_Nm\_02547 Nm shall be able to propagate

(optional)

interfaces

SRS\_BSW\_00006 The source code of software

dependent.

SRS\_BSW\_00010 The memory consumption of all

platforms.

beings

layers

SRS\_BSW\_00161 The AUTOSAR Basic Software

SRS\_BSW\_00162 The AUTOSAR Basic Software

abstraction layer

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00005 Modules of the µC Abstraction

for the ECU

RS\_Nm\_02540 The NM Control Bit Vector shall

14 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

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

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00168 SW components shall be tested

SRS\_BSW\_00172 The scheduling strategy that is

system

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

the C file

SRS\_BSW\_00309 All AUTOSAR Basic Software

keyword

routine

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00314 All internal driver modules shall

SRS\_BSW\_00325 The runtime of interrupt service

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use

shall be kept short

runtime is critical

Modules shall avoid the duplication of code

macros instead of functions where source code is used and

SRS\_BSW\_00170 The AUTOSAR SW

service routines shall be done by the Operating System, complex drivers or modules

by a function defined in a common API in the Basis-SW

Components shall provide information about their

dependency from faults, signal qualities, driver demands

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

separate the interrupt frame definition from the service

AUTOSAR Basic Software Modules shall be enumerated according specific rules

routines and functions that are running in interrupt context

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_UdpNm\_NA\_00999

platform independent

SRS\_BSW\_00305 Data types naming convention SWS\_UdpNm\_NA\_00999

15 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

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

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_00081

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_00081

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules

convention

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

informations

SRS\_BSW\_00346 All AUTOSAR Basic Software

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

SRS\_BSW\_00410 Compiler switches shall have defined values

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00416 The sequence of modules to be

fully operational.

separate c-file

SRS\_BSW\_00423 BSW modules with AUTOSAR

Template

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00419 If a pre-compile time

shall be done

SRS\_BSW\_00347 A Naming seperation of

contains all needed

basic set of module files

report wake-up reasons

return a module specific types

the instances of BSW modules

exclusively for one module shall be separated into a dedicated header file

initialized shall be configurable

the SW-C shall report error events only after the DEM is

configuration parameter is implemented as "const" it should be placed into a

interfaces shall be describable with the means of the SW-C

SRS\_BSW\_00424 BSW module main processing SWS\_UdpNm\_NA\_00999

different instances of BSW drivers shall be in place

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00335 Status values naming

status information

shall strictly separate error and

shall be specified if it is called from interrupt context or not

shall provide an XML file that contains the meta data

Modules shall provide at least a

16 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

SWS\_UdpNm\_NA\_00999

functions shall not be allowed

template shall provide means to model the defined trigger conditions of schedulable

data consistency of data which is shared between BSW

and documented in the BSW module description template

main processing functions for read/receive and write/transmit

SRS\_BSW\_00429 Access to OS is restricted SWS\_UdpNm\_NA\_00999

to enter a wait state

SRS\_BSW\_00425 The BSW module description

objects

SRS\_BSW\_00426 BSW Modules shall ensure

modules

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00432 Modules should have separate

data path

17 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>**7.1 Coordination algorithm**

procedure itself, please refer to [\[10\].](#page-8-3)

by the following two key-requirements:

communication system.

defined as follows:

The AUTOSAR UdpNm is based on decentralized direct network management strategy, which means that every network node performs activities self-sufficient

The AUTOSAR UdpNm coordination algorithm is based on periodic NM packets, which are received by all nodes in the cluster via broadcast transmission. Reception of NM packets indicates that sending nodes want to keep the NM-cluster awake. If any node is ready to go to the Bus-Sleep Mode, it stops sending NM packets, but as long as NM packets from other nodes are received, it postpones transition to the Bus-Sleep Mode. Finally, if a dedicated timer elapses because no NM packets are

depending only on the UDP packets received and/or transmitted within the

received anymore, every node initiates transition to the Bus-Sleep Mode.

If any node in the NM-cluster requires bus-communication, it can keep the NMcluster awake by transmitting NM packets. For more details concerning the wakeup

The main concept of the AUTOSAR UdpNm coordination algorithm can be defined

[SWS\_UdpNm\_00087] ⌈ Every network node shall transmit periodic NM PDUs as

long as it requires bus-communication; otherwise it shall not transmit NM PDUs. ⌋()

[SWS\_UdpNm\_00088] ⌈If UdpNmStayInPbsEnabled is disabled and bus communication in a UdpNm cluster is released and there are no Network

transition into the Bus-Sleep Mode shall be performed. ⌋()

seen from the point of view of one single node in the NM cluster. ⌋()

Management PDUs on the bus for a configurable amount of time determined by

UdpNmTimeoutTime + UdpNmWaitBusSleepTime (both configuration parameters)

The overall state machine of the AUTOSAR UdpNm coordination algorithm can be

[SWS\_UdpNm\_00089] ⌈ The AUTOSAR UdpNm state machine shall contain states, transitions and triggers required for the AUTOSAR UdpNm coordination algorithm as

**Note: A UML state chart of the AUTOSAR UdpNm state machine from the point of view of one single node in the NM cluster can be found in the API specifications chapter [8](#page-52-0)**

18 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

This chapter describes the operational modes of the AUTOSAR UdpNm coordination

[SWS\_UdpNm\_00093] ⌈ Changes of the AUTOSAR UdpNm operational modes shall

[SWS\_UdpNm\_00094] ⌈ The Network Mode shall consist of three internal states:

<span id="page-18-2"></span>[SWS\_UdpNm\_00095] ⌈ When the Network Mode is entered from Bus-Sleep Mode or Prepare Bus-Sleep Mode, by default, the Repeat Message State shall be entered.

[SWS\_UdpNm\_00096] ⌈ When the Network Mode is entered, the NM-Timeout Timer

[SWS\_UdpNm\_00097] ⌈ When the Network Mode is entered, the UdpNm shall notify

UdpNm\_SoAdIfRxIndication) in Network Mode, the NM-Timeout Timer shall be

[SWS\_UdpNm\_00098] ⌈ Upon successful reception of an NM PDU (call of

UdpNm\_SoAdIfTxConfirmation with E\_OK) in the Network Mode, the NM-

[SWS\_UdpNm\_00099]⌈ Upon transmission of an NM PDU (call of

<span id="page-18-1"></span>be signalled to the upper layer by means of call-back functions. ⌋()

[SWS\_UdpNm\_00092] ⌈ The AUTOSAR UdpNm shall contain three operational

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

19 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Note: As no transmission confirmation is available from the SoAd or the TCP/IP stack it is assumed that each Network Management PDU transmission request results in a

[SWS\_UdpNm\_00206] ⌈ The NM-Timeout Timer shall be reset every time it is started

<span id="page-19-0"></span>[SWS\_UdpNm\_00468] {DRAFT} ⌈ If function UdpNm\_PnLearningRequest is called on a channel where UdpNmDynamicPncToChannelMappingEnabled is set to TRUE and UdpNm is in the Network Mode the UdpNm module shall set the Repeat Message Bit and the Partial Network Learning Bit in the [CBV](#page-46-0) to 1 on this channel and

<span id="page-19-1"></span>[SWS\_UdpNm\_00469] {DRAFT} ⌈ If the bits Partial Network Learning and Repeat

UdpNmDynamicPncToChannelMappingEnabled is set to TRUE and UdpNm is in the Network Mode the UdpNm module shall set the Partial Network Learning Bit in the [CBV](#page-46-0) to 1 on this channel and change to or restart the Repeat Message State. ⌋()

Note: Restart in [SWS\\_UdpNm\\_00468](#page-19-0) or [SWS\\_UdpNm\\_00469](#page-19-1) means that UdpNm is

For nodes that are not in passive mode (refer to chapter [7.7.3\)](#page-31-0) the Repeat Message

State ensures, that any transition from Bus-Sleep or Prepare Bus-Sleep to the Network Mode becomes visible for the other nodes on the network. Additionally it

(UdpNmRepeatMessageTime). Optionally it can be used for detection of present

Mode, Prepare-Bus-Sleep Mode, Normal Operation State or Ready Sleep State

[SWS\_UdpNm\_00101] ⌈ When the NM-Timeout Timer expires in the Repeat

[SWS\_UdpNm\_00102] ⌈ The NM shall stay in the Repeat Message State for a configurable amount of time determined by the UdpNmRepeatMessageTime

(configuration parameter); after that time the Repeat Message State shall be left. ⌋()

[SWS\_UdpNm\_00103] ⌈ When Repeat Message State is left, the Normal Operation

[SWS\_UdpNm\_00100] ⌈ When the Repeat Message State is entered from Bus-Sleep

transmission of NM packets shall be (re-) started unless passive mode is enabled. ⌋()

ensures that any node stays active for a minimum amount of time

Message State, the NM-Timeout Timer shall be restarted. ⌋()

State shall be entered, if the network has been requested (see

already in Repeat Message State and then a complete re-entry of the Repeat

change to or restart the Repeat Message State.⌋(RS\_Nm\_00153)

Message State has to be performed once.

**7.2.1.1 Repeat Message State**

[SWS\\_UdpNm\\_00104\)](#page-24-2). ⌋()

nodes.

Message Request both are received with value 1 on a channel where

or restarted. ⌋()

20 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00106] ⌈ When Repeat Message State is left, the Ready Sleep State

[SWS\_UdpNm\_00107] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE UdpNm

⌈ If UdpNmDynamicPncToChannelMappingSupport is set to TRUE UdpNm shall clear the Partial Network Learning Bit when leaving the Repeat Message State. ⌋()

The Normal Operation State ensures that any node can keep the NM-cluster awake

[SWS\_UdpNm\_00116] ⌈ When the Normal Operation State is entered from Ready Sleep State, transmission of NM PDUs shall be started unless passive mode is

enabled or the NM message transmission ability has been disabled. ⌋()

Operation State, the NM-Timeout Timer shall be restarted. ⌋()

Sleep state shall be entered (refer to [SWS\\_UdpNm\\_00105\)](#page-24-3). ⌋()

UdpNm shall enter Repeat Message State. ⌋(RS\_Nm\_00153)

UdpNm shall set the Repeat Message Bit. ⌋(RS\_Nm\_00153)

enter Repeat Message State. ⌋(RS\_Nm\_00153)

[SWS\_UdpNm\_00117] ⌈ When the NM-Timeout Timer expires in the Normal

[SWS\_UdpNm\_00118] ⌈ When the network is released and the current state is Normal Operation State, the Normal Operation State shall be left and the Ready

<span id="page-20-0"></span>[SWS\_UdpNm\_00119] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE and

<span id="page-20-1"></span>[SWS\_UdpNm\_00120] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE and

[SWS\_UdpNm\_00121] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE and

function UdpNm\_RepeatMessageRequest is called in the Normal Operation State,

function UdpNm\_RepeatMessageRequest is called in the Normal Operation State,

Repeat Message Request bit is received in the Normal Operation State, UdpNm shall

shall clear the Repeat Message Bit when leaving Repeat Message State. ⌋()

[SWS\_UdpNm\_00470] {DRAFT}

**7.2.1.2 Normal Operation State**

as long as the network functionality is required.

shall be entered, if the network has been released (see [SWS\\_UdpNm\\_00105\)](#page-24-3). ⌋()

21 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

The Ready Sleep State ensures that any node in the NM-cluster waits with transition to the Prepare Bus-Sleep Mode as long as any other node keeps the NM-cluster

[SWS\_UdpNm\_00108] ⌈ When the Ready Sleep State is entered from Repeat Message State or Normal Operation State, transmission of NM PDUs shall be

Note: If passive mode is enabled no NM PDUs are transmited, no action is required. If passive mode is disabled, in some cases NM PDUs have to be transmitted in Ready Sleep State to grant a synchronized shutdown in the network, e.g. re-

[SWS\_UdpNm\_00109] ⌈ When the NM-Timeout Timer expires in the Ready Sleep State, the Ready Sleep State shall be left and the Prepare Bus-Sleep Mode shall be

[SWS\_UdpNm\_00110] ⌈ When the network is requested and the current state is the Ready Sleep State, the Ready Sleep State shall be left and the Normal Operation

<span id="page-21-1"></span>[SWS\_UdpNm\_00111] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE and Repeat Message Request bit is received in the Ready Sleep State, UdpNm shall

<span id="page-21-2"></span>[SWS\_UdpNm\_00112] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Ready Sleep State,

[SWS\_UdpNm\_00113] ⌈ If UdpNmNodeDetectionEnabled is set to TRUE and function UdpNm\_RepeatMessageRequest is called in the Ready Sleep State,

**7.2.1.3 Ready Sleep State**

transmission of PN shutdown messages.

State shall be entered (refer to [SWS\\_UdpNm\\_00104\)](#page-24-2). ⌋()

UdpNm shall enter Repeat Message State. ⌋(RS\_Nm\_00153)

<span id="page-21-0"></span>UdpNm shall set the Repeat Message Bit. ⌋(RS\_Nm\_00153)

enter Repeat Message State. ⌋(RS\_Nm\_00153)

**7.2.2 Prepare Bus-Sleep Mode**

awake.

stopped. ⌋()

entered. ⌋()

22 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

The purpose of the Prepare Bus Sleep state is to ensure that all nodes have time to stop their network activity before the Bus Sleep state is entered. Bus activity is

calmed down (i.e. queued messages are transmitted in order to empty all Tx-buffers)

and finally there is no activity on the bus in the Prepare Bus-Sleep Mode.

[SWS\_UdpNm\_00114] ⌈ When Prepare Bus-Sleep Mode is entered, the UdpNm

[SWS\_UdpNm\_00115] ⌈ If UdpNmStayInPbsEnabled is disabled UdpNm shall stay in the Prepare Bus-Sleep Mode for a configurable amount of time determined by the UdpNmWaitBusSleepTime (configuration parameter); after that time the Prepare

shall notify the upper layer by calling Nm\_PrepareBusSleepMode. ⌋()

Bus-Sleep Mode shall be left and the Bus-Sleep Mode shall be entered.⌋()

shall be entered; by default the Repeat Message State is entered (refer to

entered; by default the Repeat Message State is entered (refer to

[SWS\_UdpNm\_00122] ⌈When the network has been requested (see

avoided and bus-communication shall be restored as fast as possible.

(e.g. see following requirements).

SWS\_UdpNm\_00095).⌋()

SWS\_UdpNm\_00095)⌋()

request in Prepare Bus-Sleep Mode.

PDU.⌋()

**Note:** This requirement implicitly contains that if UdpNmStayInPbsEnabled is enabled UdpNm will never be left due to a timeout, i.e. UdpNm will stay in Prepare Bus-Sleep Mode until either ECU goes to Power Off or any restart reason applies

[SWS\_UdpNm\_00124] ⌈ Upon successful reception of an NM PDU in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode

[SWS\_UdpNm\_00123] ⌈When the network is requested in the Prepare Bus-Sleep Mode, the Prepare Bus-Sleep Mode shall be left and the Network Mode shall be

[SWS\\_UdpNm\\_00104\)](#page-24-2) in the Prepare Bus-Sleep Mode and the UdpNm module has entered Network Mode and if UdpNmImmediateRestartEnabled (configuration parameter) is TRUE, the UdpNm module shall transmit a Network Management

Rationale: Other nodes in the cluster are still in Prepare Bus-Sleep Mode; in the exceptional situation described above transition into the Bus-Sleep Mode shall be

Caused by the transmission offset for Network Management PDUs in UdpNm, the transmission of the first Network Management PDU in Repeat Message State can be

Note: If UdpNmImmediateRestartEnabled is TRUE and a wake-up line is used, a

burst of Network Management PDUs occurs if all network nodes get a network

delayed significantly. In order to avoid a delayed re-start of the network the transmission of a Network Management PDU can be requested immediately.

23 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

The purpose of the Bus-Sleep state is to reduce power consumption in the node,

mechanisms are activated and finally power consumption is reduced to the adequate

coordinated with use of the AUTOSAR NM algorithm perform the transition into the

Note: The parameters UdpNmTimeoutTime and UdpNmWaitBusSleepTime should

Depending on the specific implementation, transition into the Bus-Sleep Mode takes place approximately at the same time. The time jitter experienced for this transition

NM-task cycle time (if tasks are not synchronized with a global time),

For a best case estimation only oscillator drift should be taken into account for a configurable amount of time determined by the value UdpNmTimeoutTime +

[SWS\_UdpNm\_00126] ⌈ When Bus-Sleep Mode is entered, the UdpNm shall notify the upper layer by calling Nm\_BusSleepMode; this shall not be the case if Bus-Sleep

[SWS\_UdpNm\_00127] ⌈ When the UdpNm module receives successfully Network Management PDU in the Bus-Sleep Mode (call of UdpNm\_SoAdIfRxIndication),

Rationale: To avoid race conditions and state inconsistencys between Network and Mode Management, UdpNm will not automatically perform the transition from Bus-Sleep Mode to Network Mode. UdpNm will only inform the upper layers which have to make the wake-up decision. NM packet reception in Bus-Sleep Mode must be handled depending on the current state of the ECU shutdown or startup process.

the UdpNm module shall notify the upper layer by calling the callback function

NM PDUs waiting time in the Tx-queue (if transmission confirmation is made

The communication controller is switched to sleep mode, respective wakeup

If UdpNmStayInPbsEnabled is disabled and configurable amount of time determined by the UdpNmTimeoutTime + UdpNmWaitBusSleepTime (both configuration parameters) is identically configured for all nodes in the network management cluster, all nodes in the network management cluster that are

have the same values within all network nodes of the NM-cluster.

<span id="page-23-0"></span>**7.2.3 Bus-Sleep Mode**

level in the Bus-Sleep Mode.

depends on the following factors:

when no messages are to be exchanged.

Bus-Sleep Mode at approximately the same time.

internal clock precision (oscillator's drift),

UdpNmWaitBusSleepTime (both configuration parameters).

immediately after transmit request).

Mode is entered by default at initialization. ⌋()

Nm\_NetworkStartIndication. ⌋()

24 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00128] ⌈ If UdpNm\_PassiveStartUp is called in the Bus-Sleep Mode or Prepare Bus Sleep Mode, the UdpNm module shall enter the Network

Note: In the Prepare Bus-Sleep Mode and Bus-Sleep Mode is assumed that the

[SWS\_UdpNm\_00129]: ⌈When the network is requested in Bus-Sleep Mode, the UdpNm module shall enter the Network Mode; by default the UdpNm module shall

Network states (i.e. 'requested' and 'released') are two additional states of the

AUTOSAR UdpNm state machine that exist in parallel to the state machine. Network states denote, whether the software components need to communicate on the bus (the network state is then 'requested'); or whether the software components don't have to communicate on the bus (the bus network state is then 'released'); note that if the network is released an ECU may still communicate because some other ECU

<span id="page-24-2"></span>[SWS\_UdpNm\_00104] ⌈The function call UdpNm\_NetworkRequest shall request

<span id="page-24-3"></span>[SWS\_UdpNm\_00105] ⌈ The function call UdpNm\_NetworkRelease shall release

the network. I.e. the UdpNm module shall change network state to 'requested'.⌋()

<span id="page-24-1"></span>the network. I.e. the UdpNm module shall change network state to 'released'. ⌋()

[SWS\_UdpNm\_00141] ⌈ After successful initialization the Network Management

Note: The UdpNm module should be initialized after SoAd is initialized and before

[SWS\_UdpNm\_00143] ⌈ When initialized, by default, the UdpNm module shall set

Mode; by default the Repeat Message State is entered (refer to

network is released, unless bus communication is explicitly requested.

enter the Repeat Message State (refer to [SWS\\_UdpNm\\_00095](#page-18-2) and

[SWS\\_UdpNm\\_00095](#page-18-2) and [SWS\\_UdpNm\\_00104\)](#page-24-2). ⌋()

<span id="page-24-0"></span>[SWS\\_UdpNm\\_00104\)](#page-24-2).⌋()

**7.3 Network states** 

still request the network.

**7.4 Initialization**

state shall be set to BusSleep Mode. ⌋()

the network state to 'released'. ⌋()

any other network management service is called.

25 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00144] ⌈ When initialized, by default, the UdpNm module shall enter

[SWS\_UdpNm\_00145] ⌈If AUTOSAR UdpNm is not initialized it shall not prohibit bus

configuration set by means of a configuration pointer parameter being passed (see

[SWS\_UdpNm\_00033] ⌈After initialization the transmission of NM messages shall be

[SWS\_UdpNm\_00025] ⌈After initialization each byte of the user data bytes shall be

<span id="page-25-2"></span>[SWS\_UdpNm\_00085] ⌈After initialization the Control Bit Vector shall be set to 0x00.

[SWS\_UdpNm\_00485] {DRAFT} ⌈During initialization and if UdpNmPnEnabled is TRUE, the UdpNm module shall set each byte of the PNC bit vector to 0x00.⌋()

[SWS\_UdpNm\_00148] ⌈ All instances of UDP NM on different ECUs in one NM

[SWS\_UdpNm\_00146] ⌈ The AUTOSAR UdpNm coordination algorithm shall be

processor independent, meaning it shall not rely on any processor specific hardware support and thus shall be realizable on any processor architecture that is within the

<span id="page-25-0"></span>cluster shall use the same UDP receive port.⌋()

[SWS\_UdpNm\_00060] ⌈The function UdpNm\_Init shall select the active

the Bus-Sleep Mode. ⌋()

traffic. ⌋()

[8.3.1\)](#page-54-2).

stopped.

set to 0xFF. ⌋()

**7.5 Execution**

<span id="page-25-1"></span>**7.5.1 Processor architecture**

scope of AUTOSAR. ⌋()

⌋()

⌋()

⌋()

26 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00246] ⌈ The configuration parameter UdpNmTimeoutTime shall

[SWS\_UdpNm\_00247] ⌈ The configuration parameter UdpNmRepeatMessageTime

shall determine the AUTOSAR UdpNm timing parameter Repeat Message Time. ⌋()

[SWS\_UdpNm\_00248] ⌈ The configuration parameter UdpNmWaitBusSleepTime

shall determine the AUTOSAR UdpNm timing parameter Wait Bus-Sleep Time. ⌋()

Note: The transmission mechanisms described in this chapter are only relevant if the

[SWS\_UdpNm\_00072] ⌈ The transmission of NM messages shall be configurable by

Note: Passive nodes do not transmit NM messages, i.e. they can not actively influence the shut down decision, but they do receive NM message in order to be

Note: The transmission mechanisms described in this chapter are only relevant if

mode. In this transmission mode the UdpNm module shall send Network

[SWS\_UdpNm\_00005] ⌈If the Repeat Message State is not entered via

UdpNm\_NetworkRequest OR UdpNmImmediateNmTransmissions is zero the

[SWS\_UdpNm\_00237] ⌈ The UdpNm module shall provide the periodic transmission

Note: The periodic transmission mode is used in the "Repeat Message State" and

UdpNmRemoteSleepIndTime shall determine the AUTOSAR UdpNm timing

determine the AUTOSAR UdpNm timing parameter NM-Timeout Time. ⌋()

[SWS\_UdpNm\_00249] ⌈ The optional configuration parameter

means of UdpNmPassiveModeEnabled (see chapter [10.2\)](#page-80-2). ⌋()

<span id="page-26-1"></span>parameter Remote Sleep Indication Time. ⌋()

**7.6 Communication Scheduling**

NM message transmission ability is enabled.

<span id="page-26-2"></span>**7.6.1 NM Message Transmission**

able to shut down synchronously.

Management PDUs periodically. ⌋()

"Normal Operation State".

UdpNmPassiveModeEnabled is FALSE.

<span id="page-26-0"></span>**7.5.2 Timing parameters** 

27 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

transmission of NM PDU shall be delayed by UdpNmMsgCycleOffset after entering

Note: This requirement covers also the case if Repeat Message State is entered from Network Operation State or Ready Sleep State due to Repeat Message Request or

[SWS\\_UdpNm\\_00120\)](#page-20-1). This means that in this case the immediate transmission is not used (even if UdpNmImmediateNmTransmissions > 0 and independent from

UdpNmMsgCycleOffset will always be applied. This mechanism prevents bursts of

<span id="page-27-0"></span>[SWS\_UdpNm\_00334] ⌈When entering the Repeat Message State from Bus Sleep Mode or Prepare Bus Sleep Mode because of UdpNm\_NetworkRequest() (active wakeup) and if UdpNmImmediateNmTransmissions is greater zero, the NM PDUs

shall be transmitted using UdpNmImmediateNmCycleTime as cycle time. The transmission of the first NM PDU shall be triggered as soon as possible. After the

UdpNmImmediateNmCycleTime. The UdpNmMsgCycleOffset shall not be

[SWS\_UdpNm\_00006] ⌈If Normal Operation State is entered from Ready Sleep State

<span id="page-27-1"></span>[SWS\_UdpNm\_00454] ⌈If UdpNmPnHandleMultipleNetworkRequests is set to TRUE UdpNm\_NetworkRequest shall trigger a state transition from Network Mode to Repeat Message state. If PDU transmission ability is enabled the NM PDUs shall

transmission of the first NM PDU shall be triggered as soon as possible. After the

Note: UdpNmImmediateNmTransmissions has to be greater zero in this case due

UdpNmImmediateNmTransmissions (including first immediate transmission) with

(E\_NOT\_OK is returned), UdpNm shall retry the transmission request in the next main

this timing are requested successfully. If a transmission request to SoAd fails

function. Afterwards UdpNm shall continue transmitting NM PDUs using the

UdpNmImmediateNmCycleTime. The UdpNmMsgCycleOffset shall not be

be transmitted using UdpNmImmediateNmCycleTime as cycle time. The

Bit (see [SWS\\_UdpNm\\_00111,](#page-21-1) [SWS\\_UdpNm\\_00112,](#page-21-2) [SWS\\_UdpNm\\_00119,](#page-20-0)

configuration of UdpNmPnHandleMultipleNetworkRequests) i.e.

transmission the Message Cycle Timer shall be reloaded with

the transmission of NM PDUs shall be started immediately. ⌋()

transmission the Message Cycle Timer shall be reloaded with

[SWS\_UdpNm\_00330] ⌈If NM PDUs shall be transmitted with

[SWS\\_UdpNm\\_00454\)](#page-27-1), UdpNm shall ensure that

UdpNmImmediateNmCycleTime (See [SWS\\_UdpNm\\_00334](#page-27-0) and

the repeat message state. ⌋()

NM messages.

applied in this case. ⌋()

applied in this case. ⌋()

to [ECUC\\_UdpNm\\_00075.](#page-93-0)

UdpNmMsgCycleTime. ⌋()

28 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Note: While transmitting NM PDUs using the UdpNmImmediateNmCycleTime no other Nm PDUs shall be transmitted (i.e. the UdpNmMsgCycleTime transmission

[SWS\_UdpNm\_00032] {DRAFT} ⌈ If transmission of NM PDUs has been started, the

<span id="page-28-0"></span>[SWS\_UdpNm\_00472] {DRAFT} ⌈ If transmission of NM PDUs has been started, the

The synchronized PNC shutdown has to be sent immediately and therefore

processing of cylic NM messages transmitted with UdpNmMsgCycleTime has to be delayed. In rare cases this could lead to a delay of more than one main

UdpNmMsgCycleTime may be delayed for more than one main function cycle time. Therefore the following condition has to be fulfilled to tolerate multiple

UdpNmMainFunctionPeriod, where n denotes the number of tolerated delays before the PnResetTime expires, if no NM message is received.

UdpNmSynchronizedPncShutdownEnabled is set to TRUE and requests for synchronized PNC shutdown are pending, the transmission of the NM PDU shall be postponed to the next corresponding UdpNm\_Mainfunction\_<Instance Id> call. ⌋()

The NM timing has to consider that an NM message transmitted with

[SWS\_UdpNm\_00040] ⌈ If the UdpNm Message Cycle Timer expires it shall be

[SWS\_UdpNm\_00051] ⌈ If transmission of NM PDUs has been stopped the UdpNm

[SWS\_UdpNm\_00007] ⌈ If parameter UdpNmRetryFirstMessageRequest (see [ECUC\\_UdpNm\\_00085\)](#page-99-0) is TRUE and if the first transmit request after transition from Bus Sleep to Repeat Message State is not accepted by SoAd, the message request shall be repeated in the next main function until one transmit request is accepted by

Note: This feature can be used in case of partial network wakeup filter to avoid a blocking of all messages in case of passive start-up and first message request is not accepted by SoAd due to EthSM could not enable transmission path fast enough

(NmPnResetTime – UdpNmMsgCycleTime) > n \*

UdpNmSynchronizedPncShutdownEnabled is set to either FALSE or if set to TRUE and no request for a synchronized PNC shutdown is pending, then the UdpNm

modul shall transmit an NM PDU by calling SoAd\_IfTransmit. ⌋()

cycle is stopped).

**Note:**

SoAd. ⌋()

UdpNm Message Cycle Timer expires and when

UdpNm Message Cycle Timer expires and

delays of those NM Messages:

restarted with UdpNmMsgCycleTime. ⌋()

Message Cycle Timer shall be canceled. ⌋()

(e.g. in case of asynchronous transceiver handling).

function cycle time.

29 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00379] ⌈ If UdpNm\_SoAdIfTxConfirmation is called with result

[SWS\_UdpNm\_00035] ⌈ Upon a call of UdpNm\_SoAdIfRxIndication, the UdpNm

module shall copy the data of the Network Management PDU referenced in the

[SWS\_UdpNm\_00037] ⌈ When an NM PDU has been received, the Nm function Nm\_PduRxIndication shall be called, if UdpNmPduRXIndicationEnabled

The "Remote Sleep Indication" denotes a situation, where a node in Normal

[SWS\_UdpNm\_00149] ⌈ Detection of remote sleep indication shall be statically

Operation State finds all other nodes in the cluster are ready to sleep. The node still

configurable with use of the UdpNmRemoteSleepIndEnabled switch (configuration

[SWS\_UdpNm\_00150] ⌈ If no NM PDUs are received in the Normal Operation State for a configurable amount of time determined by the UdpNmRemoteSleepIndTime (configuration parameter), the NM shall notify the Generic Network Management Interface that all other nodes in the cluster are ready to sleep (the so-called 'Remote

[SWS\_UdpNm\_00151] ⌈ If Remote Sleep Indication has been previously detected and if an NM PDU is received in the Normal Operation State or Ready Sleep State again, the NM shall notify the Generic Network Management Interface that some nodes in the cluster are not ready to sleep anymore (the so-called 'Remote Sleep

E\_NOT\_OK, UdpNm shall call the function Nm\_TxTimeoutException. ⌋

If an NM message has been successfully received, the SoAd will call

<span id="page-29-0"></span>(RS\_Nm\_00137)

**7.6.2 NM Message Reception**

UdpNm\_SoAdIfRxIndication.

function parameter to an internal buffer. ⌋()

<span id="page-29-1"></span>(configuration parameter) is TRUE. ⌋()

<span id="page-29-2"></span>**7.7.1 Detection of Remote Sleep Indication (optional)**

in Normal Operation State will still keep the bus awake.

Sleep Indication') by calling Nm\_RemoteSleepIndication. ⌋()

Cancellation') by calling Nm\_RemoteSleepCancellation. ⌋()

**7.7 Additional features**

parameter). ⌋()

30 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00152] ⌈ If Remote Sleep Indication has been previously detected and if Repeat Message State is entered from Normal Operation State or Ready

Sleep Cancellation') by calling Nm\_RemoteSleepCancellation. ⌋()

<span id="page-30-0"></span>shall not be executed and E\_NOT\_OK shall be returned. ⌋()

State. In Ready Sleep State the user data will not be sent.

UdpNm\_SetUserData shall not be available. ⌋()

is not configured for triggered transmission in SoAd

message. ⌋(RS\_Nm\_02503)

[UdpNm\\_SoAdIfTriggerTransmit\)](#page-71-0).

the NM User Data from the referenced NM I-PDU by calling

UdpNm\_SoAdIfTriggerTransmit (see chapter [8.4.3](#page-71-0) 

**7.7.2 User Data (optional)**

data shall guarantee data consistency. ⌋()

Sleep State, the UdpNm shall notify the Generic Network Management Interface that some nodes in the cluster are not ready to sleep anymore (the so-called 'Remote

[SWS\_UdpNm\_00154] ⌈ The NM shall reject a check of Remote Sleep Indication in Bus-Sleep Mode, Prepare Bus-Sleep Mode and Repeat Message State; the service

[SWS\_UdpNm\_00158] ⌈ Support of NM user data shall be statically configurable

[SWS\_UdpNm\_00159] ⌈ When UdpNm\_SetUserData is called, the NM user data for NM packets transmitted next on the bus shall be set; operation of setting the NM user

[SWS\_UdpNm\_00160] ⌈ When UdpNm\_GetUserData is called, the NM user data contained in the payload of the most recently received NM PDU shall be provided;

Note: If NM user data is configured it will be sent for sure in the Repeat Message

[SWS\_UdpNm\_00317] ⌈ If UdpNmComUserDataSupport is enabled and NM-PDU

(SoAdBswModules/SoAdIfTriggerTransmit = FALSE), the UdpNm shall collect

PduR\_UdpNmTriggerTransmit and combine the user data with the further NM bytes each time before it requests the transmission of the corresponding NM

Note: In case of triggered transmission no data is needed at the transmission

request, just the length is needed. The data will be collected within

operation of providing the NM user data shall guarantee data consistency. ⌋()

[SWS\_UdpNm\_00312] ⌈ If UdpNmComUserDataSupport is enabled the API

using the UdpNmUserDataEnabled switch (configuration parameter). ⌋()

31 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00464] ⌈ If UdpNmComUserDataSupport is enabled and if UdpNm is in RepeatMessage state or NormalOperation state and if UdpNm\_Transmit is called, UdpNm shall request an additional transmission of the NM PDU with the

Note: The call of UdpNm\_Transmit request to transmit a NM PDU between the periodic transmissions with the current data (e.g. system bytes, user data and PNC

In Passive Mode the node is only receiving NM messages but not transmitting any

[SWS\_UdpNm\_00161] ⌈ Passive Mode shall be statically configurable with use of the

[SWS\_UdpNm\_00162] ⌈ Passive Mode shall be statically configured consistent for all

UdpNmPassiveModeEnabled switch (configuration parameter). ⌋()

[SWS\_UdpNm\_00163] ⌈ If Passive Mode is used (configuration parameter

(configuration parameter UdpNmRemoteSleepIndEnabled)

(configuration parameter UdpNmNodeDetectionEnabled) ⌋()

[SWS\_UdpNm\_00166] ⌈ All changes of the AUTOSAR UdpNm states shall be notified to the upper layer by calling Nm\_StateChangeNotification if the callback Nm\_StateChangeNotification is enabled (configuration parameter

(configuration parameter UdpNmBusSynchronizationEnabled)

UdpNmPassiveModeEnabled) the following options must not be used:

current data. ⌋(RS\_Nm\_02503)

**7.7.3 Passive Mode (optional)**

instances within one ECU. ⌋()

Bus Synchronization

Node Detection

Remote Sleep Indication

<span id="page-31-1"></span>**7.7.4 State change notification (optional)**

<span id="page-31-2"></span>UdpNmStateChangeIndEnabled is TRUE). ⌋()

**7.7.5 Communication Control (optional)**

<span id="page-31-0"></span>bit vector)

NM messages.

32 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00168] ⌈ Communication Control shall be statically configurable with

use of the UdpNmComControlEnabled switch (configuration parameter). ⌋()

[SWS\_UdpNm\_00170] ⌈ The optional service UdpNm\_DisableCommunication

Note: The NM coordination algorithm cannot work correctly if NM PDU transmission ability is disabled. Therefore it has to be ensured that the ECU is not shutdown as

If UdpNm\_NetworkRelease is called and NM PDU transmission ability has been disabled, ECU will shut down. This ensures that ECU can shut down also in case of race conditions (e.g. diagnostic session left shortly before enabling communication)

[SWS\_UdpNm\_00172] ⌈ The optional service UdpNm\_DisableCommunication

[SWS\_UdpNm\_00173] ⌈ When the Network Management PDU transmission ability is disabled, the UdpNm module shall stop the UdpNm Message Cycle Timer in order to

[SWS\_UdpNm\_00174] ⌈ When the NM PDU transmission ability is disabled, the NM-

[SWS\_UdpNm\_00178] ⌈ When the Network Management PDU transmission ability is

[SWS\_UdpNm\_00179] ⌈ When the NM PDU transmission ability is enabled, the NM-

[SWS\_UdpNm\_00180] ⌈ When the NM PDU transmission ability is enabled, the

UdpNm\_RequestBusSynchronization shall return E\_NOT\_OK if the NM PDU

[SWS\_UdpNm\_00175] ⌈ When the NM PDU transmission ability is disabled, the

enabled, the transmission of NM PDUs shall be started latest within the next NM

shall return E\_NOT\_OK, if the current mode is not Network Mode. ⌋()

detection of Remote Sleep Indication Timer shall be suspended. ⌋()

detection of Remote Sleep Indication Timer shall be resumed. ⌋()

stop the transmission of Network Management PDUs. ⌋()

shall disable the NM PDU transmission ability. ⌋()

long as the NM PDU transmission ability is disabled.

or a wrong usage of communication control.

Timeout Timer shall be stopped. ⌋()

main function. ⌋(RS\_Nm\_02512)

Timeout Timer shall be restarted. ⌋()

transmission ability is disabled. ⌋()

[SWS\_UdpNm\_00181] ⌈ The optional service

33 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-33-0"></span>**7.7.6 NM Coordinator synchronization support (optional)**

the NmCoordinatorSleepReady bit (see [CBV\)](#page-46-0) set to 1

UdpNmCoordinatorSyncSupport is set to TRUE.⌋()

<span id="page-33-1"></span>**7.8 Partial Networking**

<span id="page-33-2"></span>**7.8.1 Rx Handling of NM PDUs**

algorithm is described in the Nm module.

⌋()

⌋()

PDU.⌋()

disabled.⌋()

partial networking.⌋()

When having more than one coordinator connected to the same bus a special bit in

the CBV, the NmCoordinatorSleepReady bit is used to indicate that the main

coordinator requests to start shutdown sequence. The main functionality of the

[SWS\_UdpNm\_00320] ⌈If the UdpNm called NM\_CoordReadyToSleepIndication and is still in Network Mode it shall notify the Nm by calling Nm\_CoordReadyToSleepCancellation on the first reception of a NM message with the NmCoordinatorSleepReady bit (see [CBV\)](#page-46-0) set it to 0

[SWS\_UdpNm\_00364] ⌈If UdpNm has entered Network mode or called Nm\_CoordReadyToSleepCancellation before it shall notify the NM by calling Nm\_CoordReadyToSleepIndication on the first reception of NM message with

[SWS\_UdpNm\_00321] ⌈If UdpNmCoodinatorSyncSupport is set to TRUE and the API UdpNm\_SetSleepReadyBit is called UdpNm shall set the "NM Coordinator Sleep Ready Bit" bit to passed value and trigger a single Network Management

[SWS\_UdpNm\_00322] ⌈The API UdpNm\_SetSleepReadyBit() and the feature "Coordinated Bus Shutdown" shall only be available if

[SWS\_UdpNm\_00328]⌈ If the UdpNmPnEnabled is FALSE, the UdpNm shall perform

the normal Rx Indication handling and the partial networking extensions shall be

[SWS\_UdpNm\_00329] ⌈If UdpNmPnEnabled is TRUE, the PNI bit in the received NM-PDU is 0 and UdpNmAllNmMessagesKeepAwake is TRUE, the UdpNm module

shall perform the normal Rx Indication handling and omitting the extensions for

34 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00462]⌈ If UdpNmPnEnabled is TRUE, the PNI bit in the received

UdpNmPnEnabled is TRUE and the PNI bit in the received NM-PDU is 1, UdpNm module shall process the Partial Networking Information of the NM-PDU as described

<span id="page-34-0"></span>[SWS\_UdpNm\_00486] {DRAFT} ⌈ If UdpNmPnEnabled is set to TRUE, the PNI bit in the received NM-PDU is set to 1 and the PNSR bit is set to 0, UdpNm module shall

network configuration (NmPncBitVectorOffset and NmPncBitVectorLength of

Nm\_PncBitVectorRxIndication was called, then a received NM PDU shall only

- UdpNmAllNmMessagesKeepAwake is required to enable a gateway to stay

- As consequence of SWS\_UdpNm\_00487, a NM PDU is not considered for further processing if not all messages shall keep the ECU awake or no

extract the PNC bit vector from the received NM-PDU according to the partial

the corresponding NM-channel) and forward the PNC bit vector by calling Nm\_PncBitVectorRxIndication⌋ (RS\_Nm\_02546, RS\_Nm\_02519,

<span id="page-34-1"></span>[SWS\_UdpNm\_00487] {DRAFT} ⌈If UdpNmPnEnabled is set to TRUE and

the output value of RelevantPncRequestDetectedPtr is set to TRUE

be considered for further processing under the following conditions: UdpNmAllNmMessagesKeepAwake is set to TRUE OR

[SWS\_UdpNm\_00331] {OBSOLETE replaced by [SWS\\_UdpNm\\_00486](#page-34-0) } ⌈If

shall ignore the received NM-PDU. ⌋()

in chapter [7.8.3](#page-39-0) to [7.8.6.](#page-42-0)⌋()

⌋( RS\_Nm\_02546, RS\_Nm\_02527)

awake on any kind of NM-PDU.

- UdpNmPduCbvPosition = 0 - UdpNmPduNidPosition = 1 - NmPncBitVectorOffset = 4 - NmPncBitVectorLength = 4

relevant PN information was detected.

- Calculated length of user data range = 2

Byte 2 and Byte 3 of the NM PDU contain user data and Byte 4 to Byte 7 of the NM PDU contain the PNC bit vector:

RS\_Nm\_02547)

**Note:**

**Example:**

NM-PDU is 0 and UdpNmAllNmMessagesKeepAwake is FALSE, the UdpNm module

35 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Byte 0 Byte 1 Byte 2 Byte 3 Byte 4 Byte 5 Byte 6 Byte 7

0x40 0x00 0xFF 0xFF 0x12 0x8E 0x80 0x01 **Figure 7-1 Example NM PDU containing PN information**

CBV NID User Data PNC bit vector

For this example four NmPnFilterMaskBytes shall be defined. The values of the PN

- NmPnFilterMaskByteIndex = 0 with NmPnFilterMaskByteValue = 0x01 - NmPnFilterMaskByteIndex = 1 with NmPnFilterMaskByteValue = 0x97 - NmPnFilterMaskByteIndex = 2 with NmPnFilterMaskByteValue = 0x00 - NmPnFilterMaskByteIndex = 3 with NmPnFilterMaskByteValue = 0x00

(NmPncBitVectorOffset). The PNC bit vector length is derived form the Nm

(NmPnFilterMaskByteIndex and NmPnFilterMaskByteValue) located and

[SWS\_UdpNm\_00473] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled is TRUE, the PNI bit in the received NM-PDU is 1, the PNSR bit in the received NM-

report the runtime error UDPNM\_E\_INVALID\_PN\_SYNC\_SHUTDOWN\_REQUEST

request a transmission of a NM-PDU with the current PN information lastet in

<span id="page-35-1"></span>[SWS\_UdpNm\_00488] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled is TRUE, the PNI bit in the received NM-PDU is set to 1 and the PNSR bit is set to 1, UdpNm module shall extract the PNC bit vector from the received NM-PDU according to the partial network configuration (NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-channel) and forward the PNC bit vector by calling Nm\_ForwardSynchronizedPncShutdown. ⌋( RS\_Nm\_02541 )

**Note:** PNSR Bit set to 1 is only possible if a synchronized PNC shutdown is requested. A synchronized PNC shutdown should be handled across the PN topology. Therefore, it is assumed that either all coordinators have the synchronized PNC shutdown enabled or all coordinators have the synchronized PNC shutdown disabled. A mixture of both would lead to an unsynchronized PNC shutdown, which

UdpNmComMNetworkHandleRef where this NM-PDU was received is actively coordinated (ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_ACTIVE), then the UdpNm module shall ignore the received NM-PDU. Additionally, the UdpNm

the next main function call of the affected UdpNm-Channel, If

UdpNmPnSyncShutdownErrorReactionEnabled is set to TRUE

filter mask are used according to the partial network design e.g:

PDU is 1 and the corresponding ComMChannel configured via

used in the Nm module.

to the Default Error Tracer

module shall:

has to be avoided.

<span id="page-35-0"></span>**7.8.2 Tx Handling of NM PDUs**

the value of the transmitted PNI bit in the CBV to 1.⌋()

⌋()

**Note:** The offset for the PNC bit vector is derived from the Nm module

module per NM-channel (NmPncBitVectorLength). The PN filter mask

36 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00332]⌈If UdpNmPnEnabled is TRUE the UdpNm module shall set

**Note:** The usage of the CBV is mandatory in case Partial Networking is used.

the value of the transmitted PNI bit in the CBV always to 0.⌋()

the data in the user data range of the NM-PDU.

request for a synchronized PNC shutdown ⌋( RS\_Nm\_02545 )

[CBV](#page-46-0) to 1) is done asynchronously in the context of the corresponding

NM-PDU is not configured for a triggered transmission in the SoAd

this message additionally the following data beneath the normal data:

Set the PNSR bit in the [CBV](#page-46-0) to 1

shutdown to 1 and all other bits to 0. ⌋( RS\_Nm\_02540, RS\_Nm\_02542, RS\_Nm\_02545 )

⌋( RS\_Nm\_02546, RS\_Nm\_02519, RS\_Nm\_02547 )

is set to TRUE and the UdpNm module is indicated via

configured for triggered transmission in SoAd

corresponding NM-channel

UdpNm\_Mainfunction.

[SWS\_UdpNm\_00333] ⌈If UdpNmPnEnabled is FALSE the UdpNm module shall set

<span id="page-36-1"></span>[SWS\_UdpNm\_00489] {DRAFT} ⌈ If UdpNmPnEnabled is TRUE, NM-PDU is not

(SoAdBswModules/SoAdIfTriggerTransmit set to FALSE), no requests for synchronized PNC shutdown are pending and a NM-PDU has to be transmitted, the

- Call Nm\_PncBitVectorTxIndication(<NM-channel>, <buffer to store the unfiltered PNC bit vector of aggregated internal PNC requests>) to indicate the

- Copy the received PNC bit vector for internal PNC requests to the NM-PDU by considering NmPncBitVectorOffset and NmPncBitVectorLength of the

UdpNmComUserDataSupport is enabled or from internal storage) and copy

[SWS\_UdpNm\_00474] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled

UdpNm\_RequestSynchronizedPncShutdown, the UdpNm module shall store the

given PNC (pncId) per given UdpNm-Channel (nmChannelHandle) as pending

**Note:** The aggregation of all PNCs which are requested for a synchronized PNC shutdown and the transmission as PN shutdown message (set the PNSR bit in the

<span id="page-36-0"></span>[SWS\_UdpNm\_00475] { OBSOLETE replaced by [SWS\\_UdpNm\\_00490](#page-37-0) } ⌈ If UdpNmSynchronizedPncShutdownEnabled is set to TRUE, requests for synchronized PNC shutdown are pending and no transmission confirmation (indicated via UdpNm\_TxConfirmation) of a previous call is pending, then the UdpNm module shall request in the next main function call of the corresponding NMchannel a transmission of a NM message by calling SoAd\_IfTransmit. In case the

UdpNm module shall perform the following actions in the given order:

transmission request and to retrieve internal PNC requests.

- If user data is enabled, fetch the available data (either from Com if

- Trigger transmission of the NM-PDU by calling SoAd\_IfTransmit

37 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

 Overwrite the PN information in the user data (after NM User Data has been fetched, if UdpNmComUserDataSupport is enabled) by setting bits that corresponds to PNC IDs stored as pending request for a synchronized PNC

(SoAdBswModules/SoAdIfTriggerTransmit = FALSE), UdpNm shall set for

<span id="page-37-0"></span>[SWS\_UdpNm\_00490] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled

(SoAdBswModules/SoAdIfTriggerTransmit = FALSE), UdpNm shall set for

Write the PNC bit vector with respect to NmPncBitVectorOffset and

**Note:** The UdpNm modul has to aggregate all PNCs which were indicated for a synchronized PNC shutdown and transfer the pncId's to a byte array (PNC bit vector). Each bit (PNC bit) of the PNC bit vector represent a particular PNC. The byteIndex and bitindex within the PNC bit vector of PNC bit shall be determined as

UdpNmPnShutdownMessageRetransmissionDuration is configured and

UdpNmPnShutdownMessageRetransmissionDuration on all affected NM-

is called with result E\_OK, the UdpNm shall consider those PNC IDs stored as

UdpNmPnShutdownMessageRetransmissionDuration is configured, then UdpNm shall cancel the retransmission timer for PN shutdown messages of the

**Note:** UdpNm has to ensure that new request for a synchronized PNC shutdown (indicated via UdpNm\_RequestSynchronizedPncShutdown) are not lost, during

[SWS\\_UdpNm\\_00475\)](#page-36-0) for the first time, then the corresponding retransmission timer

[SWS\_UdpNm\_00476] {DRAFT} ⌈If UdpNmSynchronizedPncShutdownEnabled is set to TRUE, the UdpNm module has requested a transmission of a NM-PDU as PN shutdown message (see [SWS\\_UdpNm\\_00490\)](#page-37-0) and UdpNm\_TxConfirmation

pending request for a synchronized PNC shutdown of the corresponding NM-channel

UdpNmComUserDataSupport is enabled or from internal storage) and copy

NmPncBitVectorLength of the corresponding NM-channel by setting bits that corresponds to PNC IDs stored as pending request for a synchronized

is set to TRUE, requests for synchronized PNC shutdown are pending and no transmission confirmation (indicated via UdpNm\_TxConfirmation) of a previous call is pending, then the UdpNm module shall request in the next main function call a transmission of a NM-PDU as PN shutdown message by calling SoAd\_IfTransmit.

In case the NM-PDU is not configured for triggered transmission in SoAd

If user data is enabled, fetch the available data (either from Com if

this message additionally the following data beneath the normal data:

the data in the user data range of the NM-PDU

byteIndex = (PncId div 8) - NmPncBitVectorOffset

transmission of a PN shutdown message is requested (refer to

as completed and remove them from storage. Additionally, if

an on going transmission of a PN shutdown NM frame.

for PN shutdown messages shall be started with

affected NM-channel.⌋( RS\_Nm\_02545 )

PNC shutdown to 1 and all other bits to 0 ⌋( RS\_Nm\_02540, RS\_Nm\_02542, RS\_Nm\_02545 )

Set the PNSR bit in the CBV to 1

bitIndex = (PncId mod 8)

[SWS\_UdpNm\_00481]⌈ If

follows:

channels.⌋()

38 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00477] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled

configured, the UdpNm module has requested a transmission due to synchronized PNC shutdown (see [SWS\\_UdpNm\\_00475\)](#page-36-0), UdpNm\_SoAdIfTxConfirmation is called with result E\_NOT\_OK or or the transmissions request for this PN shutdown message was not accepted (SoAd\_IfTransmit returned E\_NOT\_OK), then the

synchronized PNC shutdown and perform a retransmission in the next main function.

transmission of the PN shutdown message was not confirmed by the lower layer (either with E\_NOT\_OK or UdpNm\_SoAdIfTxConfirmation was not called).The retry transmission requests should cover error cases, were the lower layer cannot transmit the Nm messages. In the worst case this collide with a post poned NM message transmitted with UdpNmMsgCycleTime (see [SWS\\_UdpNm\\_00472\)](#page-28-0). But in any case, if the capability to transmitted NM messages is not re-covered within the PN reset time (EIRA), the PNCs will shutdown not synchronized, which might lead to timeout errors on application

 The dependency to a pending transmission confirmation indicated by the lower layer, should support reliable communication, e.g. ensure PN shutdown message was transmitted on the network or avoid transmissions of outdated

PN shutdown messages, if for example queueing in the lower layer is

[SWS\_UdpNm\_00482]⌈ If UdpNmSynchronizedPncShutdownEnabled is set to

synchronized PNC shutdown, then the UdpNm shall remove those PNC IDs from

from the corresponding ComPdu (see [UdpNmTxUserDataPduRef\)](#page-106-1) ⌋()

[SWS\_UdpNm\_00483]⌈ If UdpNmSynchronizedPncShutdownEnabled is set to TRUE, UdpNmPnShutdownMessageRetransmissionDuration is not configured,

the UdpNm module has requested a transmission due to synchronized PNC shutdown (see [SWS\\_UdpNm\\_00475\)](#page-36-0), UdpNm\_TxConfirmation is called with result E\_NOT\_OK or the transmissions request for this PN shutdown message was not accepted (SoAdIf\_Transmit returned E\_NOT\_OK), then the UdpNm shall

UdpNm shall check on reception of an NM-message, if externally requested

 UdpNm shall check up front to each transmission of an PN shutdown message if internal PNC requests are available by deriving the internal PNC requests

TRUE and the UdpNm module has stored PNC IDs as pending request for a

storage which are either externally or internally requested again:

the corresponding NM-channel and report the runtime error

 UdpNm has to perform a retry transmission handling for PN shutdown messages in the context of the corresponding main function calls, if

is set to TRUE, UdpNmPnShutdownMessageRetransmissionDuration is

UdpNm module shall keep those PNC IDs stored as pending request for a

⌋( RS\_Nm\_02545 )

level.

configured.

PNCs are received

**Note:**

39 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

remove the PNC IDs stored as pending request for a synchronized PNC shutdown of

UDPNM\_E\_TRANSMISSION\_OF\_PN\_SHUTDOWN\_MESSAGE\_FAILED to DET. ⌋()

[SWS\_UdpNm\_00484]⌈ If UdpNmSynchronizedPncShutdownEnabled is set to

UDPNM\_E\_TRANSMISSION\_OF\_PN\_SHUTDOWN\_MESSAGE\_FAILED to DET.⌋()

IRA from NmIf every time an NM\_PDU is transmitted. NmIf provides the IRA

unfiltered PNC bit vector of aggregated internal PNC requests>) (see

ECUC\_UdpNm\_00098) expires, then UdpNm shall remove the pending request for a synchronized PNC shutdown of the corresponding NM-channel from the storage and

All internal PNC requests are maintained by ComM. ComM forwards the aggregated internal PNC requests per channel as PNC bit vector to NmIf. This PNC bit vector carries the so-called "Internal Request Array". The UdpNm has to retrieve the latest

information to UdpNm and updates the PNC reset timer (each time a relevant PNC

**Note:** For all configured NM-channel where UdpNmPnEnabled is set to TRUE, the UdpNm will call Nm\_PncBitVectorTxIndication(<NM-channel>, <buffer to store the

[SWS\\_UdpNm\\_00489](#page-36-1) and [SWS\\_UdpNm\\_00493\)](#page-71-1) to indicate the transmission and to retrieve the current internal PNC requests as PNC bit vector with respect to the configured NmPncBitVectorLength. The UdpNm will copy received internal PNC

[SWS\_UdpNm\_00335] {OBSOLETE} ⌈The range (in bytes) that contains the PN

UdpNmPnInfoOffset (in bytes) starting from byte 0 and UdpNmPnInfoLength (in

[SWS\_UdpNm\_00336] {OBSOLETE} ⌈Every bit of the PN Info Range represents one Partial Network. If the bit is set to 1 the Partial Network is requested. If the bit is set to

[SWS\_UdpNm\_00337] {OBSOLETE} ⌈By means of the configuration parameter

Each bit of UdpNmPnFilterMasskByte has the following meaning:

is not kept awake if this bit is set in a received NM-PDU.

request information (PN Info Range) in the received NM-PDU is defined by

Only Byte 3 and Byte 4 of the NM message contains PN request information

TRUE and a retransmission timer for a PN shutdown message (see

<span id="page-39-0"></span>**7.8.3 Handling of Internal Requested Partial Network Clusters**

is transmitted, the PNC reset timer is re-started).

requests to the PNC bit vector bytes of the NM-PDU.

<span id="page-39-1"></span>**7.8.4 NM PDU Filter Algorithm (OBSOLETE)**

bytes). This range is called PN Info Range.⌋()

- UdpNmPnInfoOffset = 3 - UdpNmPnInfoLength = 2

0 there is no request for this PN.⌋()

ECU and which not.

**Example**:

report the runtime error

40 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

0 The PN request is irrelevant for the ECU. The communication stack of the ECU

UdpNmPnFilterMaskByte the UdpNm is able to detect which PN is relevant for the

1 The PN request is relevant for the ECU. The communication stack of the ECU

[SWS\_UdpNm\_00338] {OBSOLETE} ⌈ Each PN filter mask byte shall be mapped

(bitwise AND)to the corresponding byte in the PN info range of the NM message. ⌋()

[SWS\_UdpNm\_00339] {OBSOLETE replaced by [SWS\\_UdpNm\\_00487](#page-34-1) } ⌈If at least one bit within the PN Info Range of the received NM-PDU matches with a bit in the

[SWS\_UdpNm\_00460] {OBSOLETE replaced by [SWS\\_UdpNm\\_00487](#page-34-1) } ⌈ If no

[SWS\_UdpNm\_00461] {OBSOLETE replaced by [SWS\\_UdpNm\\_00487](#page-34-1) } ⌈ If no

UdpNmAllNmMessagesKeepAwake is TRUE the PDU shall not be dropped from

**Note**: This feature is used by every ECU that has to switch I-PDU-Groups because of the activity of partial networks. (e.g. to prevent false timeouts) I-PDU-Groups shall be

The logic for switching the IPDU-Groups is implemented by ComM. The UdpNm only provides the information if a PN is requested or not. The COM module is used to

To switch the I-PDU-Groups synchronously on all direct connected ECUs, UdpNm shall provide the information of a request change to the upper layer at (almost) the same time on every ECU. This is why the reset timer is restarted on every received

The aggregated state of the internal/external requested PNs is called External

switched on if the corresponding PN is requested internally or externally. I-PDU-Groups shall not be switched off until all internal and external requests for the

<span id="page-40-0"></span>**7.8.5 Aggregation of Internal and External Requested Partial Networks**

UdpNmAllNmMessagesKeepAwake is FALSE the PDU shall be dropped from further

is kept awake if this bit is set in a received NM-PDU.⌋()

NM filter mask the PN request information is relevant for the ECU⌋()

relevant PN is requested in the received NM-PDU and

relevant PN is requested in the received NM-PDU and

further Rx Indication handling. ⌋()

corresponding PN are released.

transfer the data to the upper layers.

and every sent NM message (see below).

Internal Requests Aggregated (EIRA).

**(OBSOLETE)**

processing. ⌋()

41 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-40-1"></span>[SWS\_UdpNm\_00344] {OBSOLETE} ⌈If UdpNmPnEiraCalcEnabled is TRUE, the

UdpNm shall provide the possibility to store external and internal requested PNs

combined over all relevant channels (all UdpNm Channels where UdpNmPnEnabled

And the requested PNs are set to 1 within the [configured PN filter mask] then

And the requested PNs are set to 1 within the [configured PN filter mask] then

UdpNm shall store the request information (value 1) for these PNs.⌋()

[SWS\_UdpNm\_00345] {OBSOLETE} ⌈If UdpNmPnEiraCalcEnabled is TRUE,the

**Note**: This means, only one timer is required to handle one PN on multiple connected physical channels. For example: only 8 EIRA reset timers are required to handle the

This is possible because the switch of PN PDU-Groups is done global for the ECU

[SWS\_UdpNm\_00349] {OBSOLETE} ⌈If UdpNmPnEiraCalcEnabled is TRUE and a PN is requested by message reception or sending (see [SWS\\_UdpNM\\_00347](#page-41-0) and [SWS\\_UdpNm\\_00348\)](#page-41-1) the monitoring for this PN shall be restarted with respect to

UdpNm module shall provide a possibility to monitor each PN, if this PN is still externally or internally requested on at least one of the relevant channels.⌋()

requests of a Gateway with 6 physical channels and 8 partial networks.

**Note**: UdpNmPnResetTime shall be configured to a value greater than

**Note**: UdpNmPnResetTime shall be configured to a value smaller than

UdpNmMsgCycleTime. If UdpNmPnResetTime is configured to a value smaller

UdpNmMsgCycleTime and only one ECU requests the PN, the request state toggles in the EIRA because request state is rested before the requesting ECU is

UdpNm shall store the request information (value 1) for these PNs ⌋()

is TRUE). At initialization the values of all PNs shall be set to 0 (not requested) ⌋()

<span id="page-41-0"></span>[SWS\_UdpNm\_00347] {OBSOLETE} ⌈If

<span id="page-41-1"></span>[SWS\_UdpNm\_00348] {OBSOLETE} ⌈If

and not dependent of the physical channel.

UdpNmPnResetTime.⌋()

to Prepare Bus Sleep.

able to send the next NM message.

than

a NM-PDU is received

UdpNmPnEiraCalcEnabled is TRUE

UdpNmPnEiraCalcEnabled is TRUE

NM-PDU is being requested to send by UdpNM

PNs are requested within this message (bits are set to 1)

PNs are requested within this message(bits are set to 1)

42 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

UdpNmTimeoutTime to avoid that the timer could elapse after NM already changed

<span id="page-42-1"></span>[SWS\_UdpNm\_00351] {OBSOLETE} ⌈If UdpNmPnEiraCalcEnabled is TRUE and a PN is not requested again within UdpNmPnResetTime the corresponding stored

[SWS\_UdpNm\_00352] {OBSOLETE} ⌈If UdpNmPnEiraCalcEnabled is TRUE and

[SWS\\_UdpNm\\_00347,](#page-41-0) [SWS\\_UdpNm\\_00348](#page-41-1) and [SWS\\_UdpNm\\_00351\)](#page-42-1) UdpNm shall inform upper layers by calling PduR\_UdpNmRxIndication() for the

configured EIRA PDU (i.e changed EIRA information shall be passed to COM). ⌋()

**Note:** If a PN shutdown message is received (PNSR is set to 1), no special handling

COMM\_PNC\_READY\_SLEEP. Only the ERA PDU is handled in a different way (see

<span id="page-42-4"></span>[SWS\_UdpNm\_00372] {OBSOLETE} ⌈If UdpNmPnEiraCalcEnabled is TRUE and UdpNmPnEraCalcEnabled is TRUE, the PN status information shall be stored

<span id="page-42-0"></span>**7.8.6 Aggregation of External Requested Partial Networks (OBSOLETE)**

In case of a sub gateway the requests bit must not be mirrored back to the

**Note**: This feature is used by the Gateways to collect only the external PN requests. The external PN requests are mirrored back to the requesting bus and provided to

requesting physical channel in order to avoid static waking between central- and sub

The UdpNm module provides the information if the PN is externally requested or not. The COM module is used for data transmission to the upper layer.The aggregated state of the external requested PNs is called "External Requests Aggregated" (ERA).

<span id="page-42-2"></span>[SWS\_UdpNm\_00355] {OBSOLETE} ⌈If UdpNmPnEraCalcEnabled is TRUE, the UdpNM shall provide the possibility to store external requested PNs on each relevant

channel. At initialization the values of all PNs shall be set to 0 (not requested) ⌋()

the stored value for a PN is set to requested or back to not requested (see

is needed, because the according PNC state machines need to stay in

separately for both, the EIRA and ERA information (compare to

[SWS\\_UdpNM\\_00344](#page-40-1) and [SWS\\_UdpNM\\_00355\)](#page-42-2).⌋()

other (required) physical channels of a central gateway.

gateways. This logic shall be implemented by the ComM.

<span id="page-42-3"></span>[SWS\_UdpNm\_00357] {OBSOLETE} ⌈If

a NM-PDU is received

PNSR bit is 0

UdpNmPnEraCalcEnabled is TRUE

value for this PN shall be set to 0 (not requested) ⌋()

[SWS\\_UdpNm\\_00478\)](#page-44-1)

43 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

PNs are requested within this message (bits are set to 1)

and the requested PNs are set to 1 within the [configured PN filter mask] then

UdpNm shall store the request information (value 1) for these PNs⌋()

topology, therefore it is assumed that either all coordinators have the synchronized PNC shutdown enabled or all coordinators have the synchronized PNC shutdown disabled. A mixture of both would lead to an unsynchronized PNC shutdown, which

[SWS\_UdpNm\_00358] {OBSOLETE} ⌈ If UdpNmPnEraCalcEnabled is TRUE, the UdpNm module shall provide a possibility to monitor each relevant channel and for

**Note**: This means, a separate timer is required to handle one PN on multiple physical

For example: 48 ERA reset timers are required to handle the requests of a gateway with 6 physical channels and 8 partial networks. It is not possible to combine the reset timer like EIRA timers, because the external request mustn't be mirrored back to the requesting bus by a sub gateway. Thus it is required to detect the physical

<span id="page-43-1"></span>[SWS\_UdpNm\_00359] {OBSOLETE} ⌈If UdpNmPnEraCalcEnabled is TRUE and a PN is requested by message reception ( see [SWS\\_UdpNM\\_00357\)](#page-42-3) the monitoring

UdpNmMsgCycleTime. If UdpNmPnResetTime is configured to a value smaller than UdpNmMsgCycleTime and only one ECU requests the PN, the request state toggles in the ERA because request state is rested before the requesting ECU is able to

UdpNmTimeoutTime to avoid that the timer could elapse after NM already changed

<span id="page-43-0"></span>[SWS\_UdpNm\_00360] {OBSOLETE} ⌈If UdpNmPnEraCalcEnabled is TRUE and PN is not requested again within UdpNmPnResetTime then the corresponding stored

[SWS\_UdpNm\_00361] {OBSOLETE} ⌈If UdpNmPnEraCalcEnabled is TRUE and

the stored value for a PN changes to requested or back to not requested (see [SWS\\_UdpNm\\_00357](#page-42-3) and [SWS\\_UdpNm\\_00360\)](#page-43-0), the UdpNm module shall inform the upper layers by calling PduR\_UdpNmRxIndication()for the configured ERA

PDU (i.e. changed ERA information shall be passed to the COM module).⌋()

for this PN shall be restarted with respect to the UdpNmPnResetTime.⌋()

**Note**: UdpNmPnResetTime shall be configured to a value greater than

**Note**: UdpNmPnResetTime shall be configured to a value smaller than

value for this PN shall be set to not requested (value 0)⌋()

**Note:** PNSR Bit set to 1 is only possible if a synchronized PNC shutdown is requested. A synchronized PNC shutdown should be handled across the PN

has to be avoided.

channels.

send the next NM-PDU.

to Prepare Bus Sleep.

each PN if this PN is still externally requested.⌋()

channel that is the source of the request bit.

44 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Note**: In case both UdpNmPnEiraCalcEnabled and UdpNmPnEraCalcEnabled are

<span id="page-44-1"></span>[SWS\_UdpNm\_00478] {OBSOLETE replaced by [SWS\\_UdpNm\\_00488](#page-35-1) } ⌈ If UdpNmSynchronizedPncShutdownEnabled is TRUE and the PNSR bit of the received NM PDU is set to 1, then the UdpNm module shall set the bits in the ERA PDU to 0 of the corresponding bits which are set to 1 in the received PN info range,

 call PduR\_UdpNmRxIndication() for the configured ERA PDU call Nm\_ForwardSynchronizedPncShutdown() with the configured

NetworkHandle (UdpNmComMNetworkHandleRef) ⌋( RS\_Nm\_02541 )

**Note:** The PN information of a received PN shutdown message shall be used to release the PNCs for a synchronized shutdown and pass this ERA information to the

ComM module by writing the corresponding ERA PDU. The synchronized PNC shutdown has to be handled as fast as possible, therefore the Nm module is

**7.8.7 Spontaneous Transmission of NM-PDUs via UdpNm\_NetworkRequest**

UdpNmPnHandleMultipleNetworkRequests is set to TRUE and UdpNm is in Ready Sleep State, Normal Operation State or Repeat Message State, UdpNm shall

Note: If UdpNmPnHandleMultipleNetworkRequests is set to TRUE the UdpNm

[SWS\_UdpNm\_00362]⌈ If UdpNm\_NetworkRequest is called,

Note: The PNC Control Module (e.g. ComM) is responsible to call

change to or restart the Repeat Message State⌋() .

feature 'Immediate Transmission' is mandatory.

UdpNm\_NetworkRequest if the PNC bits change.

stop the according monitoring for these externally requested PNs (see [SWS\\_UdpNm\\_00359](#page-43-1) ) and inform the upper layers in the given order:

set to TRUE, the PN status information is handled as specified in

[SWS\\_UdpNm\\_00372.](#page-42-4)

<span id="page-44-0"></span>informed immediately.

45 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-45-0"></span>**7.9 Payload (PDU) Structure** 

system bytes and the PNC bit vector:

The figure below shows an example for n bytes PDU length where the source node identifier is located in the first byte, the control bit vector in the second byte, user data

*Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0*

**Figure 2: NM packet payload (NM PDU) default format.**

The length of the Network Management PDU (NM PDU) is defined by the PduLength parameter in the "global" ECUC module ([EcuC003\_Conf], see Ecu Configuration

configurable by means of UDPNM\_PDU\_NID\_POSITION to Byte 0, Byte 1, or off. ⌋()

[SWS\_UdpNm\_00075] ⌈ The location of the control Bit vector shall be configurable

channel. The location of the PNC bit vector is placed after the system bytes (control bit vector and source node identifier) and within the PduLenght of the NM-PDU.

[SWS\_UdpNm\_00491] {DRAFT} ⌈ The remaining bytes not assigned to Nm System

**Note:** According to [23] (TPS\_SYST\_03069, TPS\_SYST\_03070, TPS\_SYST\_03071, TPS\_SYST\_03072) the use and location of user data is configurable. If user data are used, the user data are placed within the PduLenght of the NM-PDU and do not overlap with the range of system bytes or PNC bit vector. If partial network

functionaliy is enabled (UdpNmPnEnabled is set to TRUE) and user data are used, the user data range is exclusively located either between the system bytes and the PNC bit vector or between the PNC bit vector and the end of the NM-PDU. The length of user data range shall be calculated according the following restrictions:

[SWS\_UdpNm\_00074] ⌈ The location of the source node identifier shall be

by means of UDPNM\_PDU\_CBV\_POSITION to Byte 0, Byte 1, or off. ⌋()

**Note:** The location of the PNC bit vector is configurable by means of

Bytes or PNC bit vector shall be available for User Data. ⌋()

NmPncBitVectorOffset and NmPncBitVectorLength of the corresponding NM-

is used and partial network is enabled. User data range is located between the

*Byte 0* Source Node Identifier (default) *Byte 1* Control Bit Vector (default)

*Byte 2* User data 0 *Byte 3* User data 1 *Byte 4* … *Byte i+2* User data i *Byte i+3* PNC bit vector - byte 0 *Byte i+4* PNC bit vector - byte 1

*…* …

**Note:** 

specification).

*Byte n* PNC bit vector - byte j

46 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

If the user data range resides between the system bytes and the PNC bit

of the PNC bit vector offset and the length of the system bytes.

PNC bit vector (defined by PNC bit offset + PNC bit vector length) If partial network functionaliy is disabled (UdpNmPnEnabled is set to FALSE) and user data are used, the user data range is determined by the difference of NM-PDU

[SWS\_UdpNm\_00076] {DRAFT} ⌈ The length of an NM packet shall not exceed the

*Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0*

Res

PN Shutdown Request Bit

Repeat Message Request

NM Coordinator Sleep Ready

**Figure 3: Control Bit Vector.**

0: NM message does not contain synchronized Partial Network shutdown

0: Start of synchronized shutdown is not requested by main coordinator 1: Start of synchronized shutdown is requested by main coordinator

0: Node has not woken up the network (passive wakeup) 1: Node has woken up the network (active Wakeup)

1: NM message does contain synchronized Partial Network shutdown request

MTU(Maximum Transmission Unit)of the underlying physical transport layer. ⌋()

The figure below describes the format of the Control Bit Vector:

Active Wakeup Bit

**Note:** Bit 1 and 2 were used in R3.2 as NM Coordinator ID (Low Bit)

<span id="page-46-0"></span>[SWS\_UdpNm\_00045] {DRAFT} ⌈ The Control Bit Vector shall consist of:

length and the length of the system bytes.

Partial Network Learning Bit

Bit 0: Repeat Message Request Bit 0: Repeat Message State not requested 1: Repeat Message State requested

Bit 1: PN Shutdown Request Bit (PNSR)

Bit 5 Partial Network Learning Bit (PNL)

Bit 6 Partial Network Information Bit (PNI)

0: PNC learning is not requested 1: PNC learning is requested

**CBV** Res PNI

request

for at least one PNC

Bit 4 Active Wakeup Bit

Bit 3 :NM Coordinator Sleep Bit

Bit

vector, then the length of the user data range is determined by the difference

difference of the NM-PDU length and the position/index of the last byte of the

 If the user data range resides between the PNC bit vector and the end of the NM-PDU, then the length of the user data range is determined by the

47 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

0: NM message contains no Partial Network request information 1: NM message contains Partial Network request information

Note: The Control Bit Vector is initialized with 0x00 during initialization (also refer to

[SWS\_UdpNm\_00013] ⌈ The source node identifier shall be set with the configuration

[SWS\_UdpNm\_00366]⌈ If the UdpNm performs a state change from BusSleep state

parameter UDPNM\_NODE\_ID unless UDPNM\_PDU\_NID\_POSITION is set to off. ⌋()

0 : Disabled / Reserved for future usage ⌋(RS\_Nm\_02540)

Bit 2,7 are reserved for future extensions

or PrepareBusSleep state to NetworkMode due to a call to

**7.10 Functional requirements on UdpNm API**

<span id="page-47-1"></span>TRUE, otherwise to FALSE. ⌋(RS\_Nm\_00153)

UdpNmCarWakeUpBitPosition.⌋()

UdpNm\_NetworkRequest() (i.e. due to an active wakeup) and

UdpNmActiveWakeupBitEnabled is TRUE, the UdpNm shall set the

[SWS\_UdpNm\_00367]⌈ If the UdpNm module leaves the NetworkMode and UdpNmActiveWakeupBitEnabled is TRUE, the UdpNm module shall clear the

[SWS\_UdpNm\_00014] {DRAFT}⌈If UdpNmRepeatMsgIndEnabled is set to TRUE and the Repeat Message Request bit set to 1 is received UdpNm module shall call the callback function Nm\_RepeatMessageIndication. In case the Partial Network Learning Bit is also received and UdpNmDynamicPncToChannelMappingEnabled is set to TRUE the parameter pnLearningBitSet in this function call shall be set to

[SWS\_UdpNm\_00373]⌈ The position of the Car Wakeup bit in the NM-PDU is defined by the configuration parameters UdpNmCarWakeUpBytePosition and

[SWS\_UdpNm\_00374]⌈ If the Car Wakeup bit within any received NM-PDU is 1,

[SWS\\_UdpNm\\_00085\)](#page-25-2).

ActiveWakeupBit in the CBV. ⌋()

<span id="page-47-0"></span>ActiveWakeupBit in the CBV.⌋()

**7.11 Car Wakeup** 

48 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

UdpNmCarWakeUpRxEnabled is TRUE, and UdpNmCarWakeUpFilterEnabled is

FALSE UdpNm shall call Nm\_CarWakeUpIndication and perform the standard Rx

UdpNmUserDataEnabled or UdpNmNodeIdEnabled is set to TRUE, UdpNm shall return the PDU data of the PDU that causes the call of Nm\_CarWakeUpIndication.

Note: This is required to enable ECU to identify detail about the sender of the Car

[SWS\_UdpNm\_00376]⌈ If UdpNmCarWakeUpFilterEnabled is TRUE, the Car

Wakeup bit within any received NM-PDU is 1, UdpNmCarWakeUpRxEnabled is

Nm\_CarWakeUpIndication and perform the standard Rx Indication handling⌋()

Note: The Car Wakeup filter is necessary to realize sub gateways that only consider

This section describes how the UdpNm module has to manage the error classes that

**Development errors:** these errors should be detected and fixed during the development phase. In most cases, these errors are software errors. The detection errors that should only occur during development can be switched

**Production errors:** these errors are hardware errors and software exceptions

off for production code (by static configuration, namely preprocessor

that cannot be avoided and are expected to occur in the production (i.e. series) code. This kind of error is commonly known as a run-time error.

[SWS\_UdpNm\_00223] ⌈ On errors and exceptions, the UdpNm module shall not

The general requirements document of AUTOSAR [\[2\]](#page-8-4) specifies that all basic software modules must distinguish (according to the product life cycle) two error

TRUE and the Node ID in the received NM-PDU is equal to

UdpNmCarWakeUpFilterNodeId the UdpNm module shall call

<span id="page-48-0"></span>the Car Wakeup of the central Gateway to avoid wrong wakeups

may occur during the life cycle of this basic software.

[SWS\_UdpNm\_00375]⌈ If UdpNm\_GetPduData is called in the context of Nm\_CarWakeUpIndication and if UdpNmNodeDetectionEnabled or

indication handling.⌋()

Wakeup request

**7.12 Error Classification**

switches).

modify its current module state. ⌋()

⌋()

types:

49 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

CHANNEL 0x02

PDUID 0x03

POINTER 0x12

UDPNM\_E\_NETWORK\_

UDPNM\_E\_INVALID\_PN\_ SYNC\_SHUTDOWN\_

UDPNM\_E\_TRANSMISSION\_ OF\_PN\_SHUTDOWN\_ MESSAGE\_FAILED

REQUEST

TIMEOUT 0x11

<span id="page-49-0"></span>**7.12.1 Development Errors**

**[SWS\_UdpNm\_00018]**⌈

⌋()

applicable. ⌋()

Operation state)

ComM PNC Gateway. **Tags:** atp.Status=draft

of re-transmission.

⌋()

<span id="page-49-1"></span>**7.12.2 Run Time Errors**

**[SWS\_UdpNm\_00465]**⌈

NM-Timeout timer has expired outside Ready Sleep State (either in Repeat Message state or in Normal

A NM message with PN Shutdown Request Bit was received on a channel that is actively coordinated by the

Retransmission timer for a PN shutdown message has expired, because a PN shutdown message could not be transmitted on the network within the configured duration

50 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00466] ⌈ When the NM-Timeout Timer expires in the Repeat

UDPNM\_E\_NETWORK\_TIMEOUT to the Default Error Tracer. ⌋(RS\_Nm\_00137)

Message State, the UdpNm module shall report the runtime error

*Type of error Related error code Error* 

API service used without module initialization UDPNM\_E\_UNINIT 0x01

set doesn't exist UDPNM\_E\_INIT\_FAILED 0x04

[SWS\_UdpNm\_00189] ⌈ Development errors shall not be returned by API functions; in case of a development error, the respective API function will return E\_NOT\_OK, if

*Type of error Related error code Error* 

API service called with wrong channel handle UDPNM\_E\_INVALID\_

API service called with wrong PDU ID. UDPNM\_E\_INVALID\_

Null pointer has been passed as an argument UDPNM\_E\_PARAM\_

UdpNm initialization has failed, e.g. selected configuration

AUTOSAR CP R21-11

*value*

*value*

0x20

0x21

[SWS\_UdpNm\_00467] ⌈ When the NM-Timeout Timer expires in the Normal

UDPNM\_E\_NETWORK\_TIMEOUT to the Default Error Tracer. ⌋(RS\_Nm\_00137)

For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral.*

<span id="page-50-6"></span>Wakeup notification is defined in detail in the ECU State Manager specification [\[11\].](#page-8-5)

statically configurable with use of the UdpNmBusSynchronizationEnabled switch

Note: Since the shutdown of UdpNm can be done at any time, the call of the API

[SWS\_UdpNm\_00185] ⌈ Support of bus synchronization on demand shall be

Operation State, the UdpNm module shall report runtime error

<span id="page-50-0"></span>**7.12.3 Transient Faults**

<span id="page-50-1"></span>There are no transient faults.

There are no production errors.

<span id="page-50-4"></span>**7.14 Application notes**

<span id="page-50-5"></span>**7.14.1 Wakeup notification**

(configuration parameter). ⌋()

**7.15 Version check**

<span id="page-50-2"></span>**7.12.5 Extended Production Errors**

<span id="page-50-3"></span>There are no extended production errors.

**7.13 Scheduling of the main function**

**7.14.2 Coordination of coupled networks**

<span id="page-50-7"></span>Nm\_SynchronizationPoint is not supported.

**7.12.4 Production Errors**

51 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

<span id="page-51-0"></span>**7.16 Parameter check**

⌋()

reported. ⌋()

[SWS\_UdpNm\_00196] ⌈ If detection of development errors is enabled by

parameters shall be performed for each UDP NM API service call.⌋()

UDPNM\_DEV\_ERROR\_DETECT (configuration parameter), validity checks for all input

[SWS\_UdpNm\_00197] ⌈ Parameter type checking shall be performed at compile time; if types do not match, the compilation process shall be stopped and respective compilation warnings or errors shall be returned as far as supported by the compiler.

[SWS\_UdpNm\_00198] ⌈ Parameter value check (for parameters of the constant

[SWS\_UdpNm\_00199] ⌈ Parameter value check (for parameters of the variable value) shall be performed at execution time; if the value is invalid, execution of a service shall be denied and the respective development error shall be reported. ⌋()

configuration process shall be stopped and the respective configuration error shall be

value) shall be performed at configuration time; if the value is invalid, the

52 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00244] ⌈ The UdpNm module shall reject the execution of a service

AUTOSAR UdpNm API consists of services, which are UDP specific and can be called whenever they are required; each service apart from UdpNm\_Init refers to

[SWS\_UdpNm\_00190] ⌈ Production errors shall not be returned by API functions; in

case of a production error, the respective API function will return E\_NOT\_OK, if

[SWS\_UdpNm\_00192] ⌈ When NM API service with an invalid network handle is called, the called function shall not be executed, but instead of that it shall report UDPNM\_E\_INVALID\_CHANNEL to the Default Error Tracer (if development error detection is enabled) otherwise it shall return E\_NOT\_OK to the calling function⌋()

Note: The network handle is invalid if it is different from allowed configured values.

the calling function if applicable. If development error detection is enabled

(UdpNmDevErrorDetect is set to TRUE) the corresponding error UDPNM\_E\_PARAM\_POINTER shall be reported to DET. ⌋()

report UDPNM\_E\_INVALID\_PDUID to the Default Error Tracer. ⌋()

<span id="page-52-1"></span>Note: NULL Pointer checking is specified within BSW General [\[21\].](#page-9-2)

error shall be reported at generation time. ⌋()

The following types of Std\_Types.h are imported:

**8.1 Imported Types**

boolean uint8 uint16

[SWS\_UdpNm\_00492] {DRAFT} ⌈ When a Null pointer has been passed to a UdpNm service, the called function shall not be executed and it shall return E\_NOT\_OK to

[SWS\_UdpNm\_00463] ⌈ When UdpNm Callback Notifications with an invalid Pdu ID are called, the called function shall not be executed and E\_NOT\_OK shall be returned if possible. If Development Error Detection is enabled then additionally UdpNm shall

UdpNm User Data length does not match with the length of the referenced I-PDU an

[SWS\_UdpNm\_00314] ⌈ If UdpNmComUserDataSupport is enabled and the

called with an invalid parameter and shall inform the DET. ⌋()

<span id="page-52-0"></span>**8 API specification**

one NM channel only.

applicable. ⌋()

53 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Module Header File Imported Type*

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PNCHandleType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

NmStack\_types.h Nm\_ModeType

NmStack\_types.h Nm\_StateType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

uint32

ComStack\_Types

**8.2 Type Definitions**

<span id="page-53-1"></span>**8.2.1 UdpNm\_ConfigType**

its sub containers.

**[SWS\_UdpNm\_00308]**⌈

*Kind* Structure

*Elements*

*Available* 

⌋()

*Description* --

*via* UdpNm.h

*Name* UdpNm\_ConfigType

implementation specific

*Type* --

**[]**⌈

Nm

Std

<span id="page-53-0"></span>⌋()

54 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

This type shall contain the parameters of the container UdpNm\_GlobalConfig and

Config and its sub containers.

*Comment* This type shall contain the parameters of the container UdpNm\_Global

<span id="page-54-0"></span>**8.2.2 UdpNm\_PduPositionType**

*Name* UdpNm\_PduPositionType

UDPNM\_PDU\_BYTE\_0 0x00 Byte 0 is used

UDPNM\_PDU\_BYTE\_1 0x01 Byte 1 is used

*Description* Used to define the position of the control bit vector within the NM PACKET.

const UdpNm\_ConfigType\* UdpNmConfigPtr

*(in)* UdpNmConfigPtr Pointer to a selected configuration structure

UDPNM\_PDU\_OFF 0xFF Node Identification is not used

**[SWS\_UdpNm\_00304]**⌈

*Kind* Enumeration

*Available via* UdpNm.h

<span id="page-54-2"></span>**8.3.1 UdpNm\_Init**

**[SWS\_UdpNm\_00208]**⌈ *Service Name* UdpNm\_Init

**8.3 Function definitions**

)

void UdpNm\_Init (

*Range*

<span id="page-54-1"></span>⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*[hex]* 0x01

*(inout)* None

*(out)* None

*Return value* None

*Available via* UdpNm.h

stack.

Configuration: Mandatory

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

55 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Initialize the complete UdpNm module, i.e. all channels which are activated at configuration time are initialized. A UDP socket shall be set up with the TCP/IP

Caveats: This function has to be called after initialization of the TCP/IP stack.

[SWS\_UdpNm\_00210] ⌈ If an error has to be indicated to the DET the value 0x00

Std\_ReturnType UdpNm\_PassiveStartUp ( NetworkHandleType nmChannelHandle

<span id="page-55-0"></span>*Rationale: the value 0 x 00 is not error value but instance ID*

*Reentrancy* Reentrant (but not for the same NM-Channel)

*(in)* nmChannelHandle Identification of the NM-channel

Caveats: UdpNm is initialized correctly.

*Syntax* Std\_ReturnType UdpNm\_NetworkRequest (

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*[hex]* 0x0e

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*Available via* UdpNm.h

**[SWS\_UdpNm\_00213]**⌈

<span id="page-55-1"></span>**8.3.3 UdpNm\_NetworkRequest** 

*Service Name* UdpNm\_NetworkRequest

shall be used as the instance id. ⌋()

**8.3.2 UdpNm\_PassiveStartUp**

)

*Sync/Async* Asynchronous

*Service Name* UdpNm\_PassiveStartUp

**[SWS\_UdpNm\_00211]**⌈

56 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00147] ⌈If UdpNm\_PassiveStartUp is called in the Network Mode,

the UdpNm module shall not execute this service and shall return E\_NOT\_OK.⌋()

E\_OK: No error

Passive startup of the AUTOSAR UdpNm. It triggers the transition from Bus-Sleep Mode or Prepare Bus Sleep Mode to the Network Mode in Repeat Message State.

failed

E\_NOT\_OK: Passive startup of network management has

E\_NOT\_OK: Requesting of network has failed

E\_NOT\_OK: Releasing of network has failed

Request the network, since ECU needs to communicate on the bus. Network

Configuration: Optional (Only available if UdpNmPassiveModeEnabled == false)

NetworkHandleType nmChannelHandle

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

*Parameters (in)* nmChannelHandle Identification of the NM-channel

state shall be changed to 'requested' Caveats: UdpNm is initialized correctly.

Std\_ReturnType UdpNm\_NetworkRelease ( NetworkHandleType nmChannelHandle

)

*Sync/Async* Asynchronous

*Service ID [hex]* 0x02

*(inout)* None

*(out)* None

*Available via* UdpNm.h

**[SWS\_UdpNm\_00214]**⌈

*Service ID [hex]* 0x03

*(inout)* None

*(out)* None

<span id="page-56-0"></span>**8.3.4 UdpNm\_NetworkRelease**

*Service Name* UdpNm\_NetworkRelease

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

*Parameters (in)* nmChannelHandle Identification of the NM-channel

)

*Sync/Async* Asynchronous

*Parameters* 

*Parameters* 

*Description*

⌋()

*Syntax*

*Parameters* 

*Parameters* 

57 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Description* Release the network, since ECU doesn't have to communicate on the bus.

Network state shall be changed to 'released'. Caveats: UdpNm is initialized correctly.

Std\_ReturnType UdpNm\_DisableCommunication (

NetworkHandleType nmChannelHandle

Handle Identification of the NM-channel

E\_OK: No error

Disable the NM PDU transmission ability due to a ISO14229 Communication

Configuration: Optional (Only available if UdpNmComControlEnabled == true)

failed

Caveats: UdpNm is initialized correctly.

[SWS\_UdpNm\_00307] ⌈ If the module operates in passive mode

<span id="page-57-1"></span>shall have no effects and shall directly return E\_NOT\_OK. ⌋()

**8.3.6 UdpNm\_EnableCommunication**

*Service Name* UdpNm\_EnableCommunication

E\_NOT\_OK: Disabling of NM PDU transmission ability has

*Available via* UdpNm.h

**[SWS\_UdpNm\_00215]**⌈

*Service ID [hex]* 0x0c

*Sync/Async* Asynchronous

*Parameters (in)* nmChannel

*Return value* Std\_ReturnType

*Available via* UdpNm.h

**[SWS\_UdpNm\_00216]**⌈

⌋(RS\_Nm\_02512)

*(inout)* None

*Parameters (out)* None

<span id="page-57-0"></span>**8.3.5 UdpNm\_DisableCommunication**

)

*Service Name* UdpNm\_DisableCommunication

*Reentrancy* Reentrant (but not for the same NM-Channel)

Control (0x28) service

⌋()

*Syntax*

*Parameters* 

*Description*

Configuration: Optional (Only available if UdpNmPassiveModeEnabled == false)

58 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

(UdpNmPassiveModeEnabled) the service UdpNm\_DisableCommunication

E\_NOT\_OK: Enabling of NM PDU transmission ability has

Std\_ReturnType UdpNm\_EnableCommunication (

E\_OK: No error

[SWS\_UdpNm\_00176] ⌈ The optional service UdpNm\_EnableCommunication shall

[SWS\_UdpNm\_00177] ⌈ The optional service UdpNm\_EnableCommunication shall

return E\_NOT\_OK if the NM PDU transmission ability is already enabled when the

[SWS\_UdpNm\_00305] ⌈ The service UdpNm\_EnableCommunication shall return

UdpNm\_EnableCommunication shall have no effects and shall directly return

enable the NM PDU transmission ability if the NM PDU transmission ability is

Enable the NM PDU transmission ability due to a ISO14229 Communication

Configuration: Optional (Only available if UdpNmComControlEnabled == true).

failed

Caveats: UdpNm is initialized correctly.

NetworkHandleType nmChannelHandle

*Reentrancy* Reentrant (but not for the same NM-Channel)

Control (0x28) service

E\_NOT\_OK, if the current mode is not Network Mode. ⌋()

(UdpNmPassiveModeEnabled is TRUE) the service

[SWS\_UdpNm\_00306] ⌈ If the module operates in passive mode

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Syntax*

*Parameters* 

*Description*

)

*Service ID [hex]* 0x0d

*(inout)* None

*Parameters (out)* None

*Return value* Std\_ReturnType

*Available via* UdpNm.h

⌋(RS\_Nm\_02512)

service is called. ⌋()

<span id="page-58-0"></span>E\_NOT\_OK. ⌋()

**8.3.7 UdpNm\_SetUserData**

*Service Name* UdpNm\_SetUserData

**[SWS\_UdpNm\_00217]**⌈

disabled. ⌋()

*Sync/Async* Asynchronous

59 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Std\_ReturnType UdpNm\_SetUserData ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

E\_OK: No error

nmUserDataPtr Pointer where the user data for the next transmitted NM message shall be copied from.

E\_NOT\_OK: Setting of user data has failed

Set user data for all NM messages transmitted on the bus after this function has

Configuration: Optional (Only available if UdpNmUserDataEnabled==true and

const uint8\* nmUserDataPtr

*Syntax*

)

nmChannel

*Service ID [hex]* 0x04

*Parameters (in)*

*Parameters* 

*Parameters* 

*Description*

<span id="page-59-0"></span>⌋()

*Syntax*

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* UdpNm.h

**8.3.8 UdpNm\_GetUserData** 

*Service Name* UdpNm\_GetUserData

)

**[SWS\_UdpNm\_00218]**⌈

*Service ID [hex]* 0x05

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)* nmChannel

*(inout)* None

Type

returned without error.

Caveats: UdpNm is initialized correctly.

UdpNmPassiveModeEnabled==false).

Std\_ReturnType UdpNm\_GetUserData ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

uint8\* nmUserDataPtr

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

60 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Pointer where user data out of the most recently received NM

Pointer where the source node identifier from the most recently

E\_NOT\_OK: Getting of the node identifier out of the most recently received NM PDU has failed or is not configured for this network

message shall be copied to.

Get user data from the most recently received NM message.

E\_NOT\_OK: Getting of user data has failed

Configuration: Optional (Only available if UdpNmUserDataEnabled == true).

E\_OK: No error

Std\_ReturnType UdpNm\_GetNodeIdentifier ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

E\_OK: No error

handle.

PDU if UdpNmNodeIdEnabled is set to TRUE. ⌋()

*Description* Get node identifier from the most recently received NM PDU. Caveats: UdpNm is initialized correctly.

Caveats: UdpNm is initialized correctly.

*Parameters* 

*Description*

nmUserData

Ptr

Type

**8.3.9 UdpNm\_GetNodeIdentifier**

)

*Service Name* UdpNm\_GetNodeIdentifier

nmChannel

nmNodeId

Ptr

Type

*Return value* Std\_Return-

*Available via* UdpNm.h

uint8\* nmNodeIdPtr

*Return value* Std\_Return-

*Available via* UdpNm.h

**[SWS\_UdpNm\_00219]**⌈

*(out)*

<span id="page-60-0"></span>⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

*(out)*

⌋()

*[hex]* 0x06

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

61 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00132] ⌈ The service call UdpNm\_GetNodeIdentifier shall

provide the node identifier out of the most recently received Network Management

received NM PDU shall be copied to.

<span id="page-61-0"></span>**8.3.10 UdpNm\_GetLocalNodeIdentifier**

*Service Name* UdpNm\_GetLocalNodeIdentifier

)

uint8\* nmNodeIdPtr

Std\_ReturnType UdpNm\_GetLocalNodeIdentifier (

*(out)* nmNodeIdPtr Pointer where node identifier of the local node shall be copied to.

[SWS\_UdpNm\_00133] ⌈ The service call UdpNm\_GetLocalNodeIdentifier shall

E\_NOT\_OK: Getting of the node identifier of the local node has

failed or is not configured for this network handle.

NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

E\_OK: No error

*Description* Get node identifier configured for the local node.

Caveats: UdpNm is initialized correctly.

provide the node identifier configured for the local host node if

**[SWS\_UdpNm\_00220]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

⌋()

*Syntax*

*Service ID* 

*[hex]* 0x07

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* nmChannel

*Return value* Std\_Return-

*Available via* UdpNm.h

**[SWS\_UdpNm\_00221]**⌈

*[hex]* 0x08

)

*Sync/Async* Asynchronous

Type

<span id="page-61-1"></span>UdpNmNodeIdEnabled is set to TRUE. ⌋()

**8.3.11 UdpNm\_RepeatMessageRequest**

*Service Name* UdpNm\_RepeatMessageRequest

*Reentrancy* Reentrant (but not for the same NM-Channel)

*(inout)* None

62 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Std\_ReturnType UdpNm\_RepeatMessageRequest (

NetworkHandleType nmChannelHandle

E\_NOT\_OK: Setting of Repeat Message Request Bit has failed or

is not configured for this network handle.

*Parameters (in)* nmChannel

*(inout)* None

*(out)* None

*Return value* Std\_Return-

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

Type

*(inout)* None

Type

*Parameters* 

*Parameters* 

⌋()

*Syntax*

*Parameters* 

*Parameters* 

Handle Identification of the NM-channel

E\_OK: No error

after this function has returned without error.

<span id="page-62-0"></span>module shall not execute the service and return E\_NOT\_OK. ⌋()

uint8\* nmPduDataPtr

Std\_ReturnType UdpNm\_GetPduData ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

E\_OK: No error

*Description* Get the whole PDU data out of the most recently received NM message.

*(out)* nmPduDataPtr Pointer where NM PDU shall be copied to.

Caveats: UdpNm is initialized correctly.

*Description* Set Repeat Message Request Bit for all NM messages transmitted on the bus

[SWS\_UdpNm\_00137] ⌈ If the service UdpNm\_RepeatMessageRequest is called in Repeat Message State, Prepare Bus-Sleep Mode or Bus-Sleep Mode, the UdpNm

63 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

configured for this network handle.

E\_NOT\_OK: Getting of NM PDU Data has failed or is not

*Available via* UdpNm.h

**8.3.13 UdpNm\_GetState** 

**[SWS\_UdpNm\_00310]**⌈

*Service ID [hex]* 0x0b

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* nmChannel

*(inout)* None

*Available via* UdpNm.h

**[SWS\_UdpNm\_00224]**⌈

**8.3.14 UdpNm\_GetVersionInfo**

*Service Name* UdpNm\_GetState

)

*Return value* Std\_ReturnType E\_OK: No error

⌋()

*Syntax*

*Parameters* 

*Parameters (out)*

*Description*

<span id="page-63-1"></span>⌋()

64 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Returns the state and the mode of the network management.

[SWS\_UdpNm\_00138] ⌈ The service call UdpNm\_GetPduData shall provide whole payload (Source Node ID, Control Bit Vector and User Data) of the most recently received Network Management PDU if UdpNmNodeDetectionEnabled or

<span id="page-63-0"></span>UdpNmUserDataEnabled or UdpNmNodeIdEnabled is set to TRUE. ⌋()

Std\_ReturnType UdpNm\_GetState ( NetworkHandleType nmChannelHandle,

Handle Identification of the NM-channel

copied to.

copied to.

Caveats: UdpNm is initialized correctly.

Configuration: Mandatory

nmStatePtr Pointer where state of the network management shall be

nmModePtr Pointer where the mode of the network management shall be

E\_NOT\_OK: Getting of NM state has failed

 Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

*Service Name* UdpNm\_GetVersionInfo

)

*Service ID [hex]* 0x09

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

**[SWS\_UdpNm\_00226]**⌈

*[hex]* 0x14

*(inout)* None

*(out)* None

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Available via* UdpNm.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

void UdpNm\_GetVersionInfo (

*Description* This service returns the version information of this module.

<span id="page-64-0"></span>versioninfo is a NULL pointer and return without any action. ⌋()

**8.3.15 UdpNm\_RequestBusSynchronization**

*Service Name* UdpNm\_RequestBusSynchronization

*Return value* Std\_ReturnType E\_OK: No error

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

[SWS\_UdpNm\_00318] ⌈ If DET is enabled for the UdpNm module, the function

UdpNm\_GetVersionInfo shall raise UDPNM\_E\_PARAM\_POINTER, if the argument

Std\_ReturnType UdpNm\_RequestBusSynchronization (

NetworkHandleType nmChannelHandle

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Syntax*

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

65 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

E\_NOT\_OK: Requesting of bus synchronization has failed

*Description*

⌋()

*Available via* UdpNm.h

**[SWS\_UdpNm\_00227]**⌈

*Service ID [hex]* 0x11

*(inout)* None

*Sync/Async* Synchronous

*Parameters (out)* NmRemoteSleep

*Return value* Std\_ReturnType

*Available via* UdpNm.h

IndPtr

true)

*Syntax*

*Parameters* 

*Description*

<span id="page-65-0"></span>the service and shall return E\_NOT\_OK. ⌋()

)

**8.3.16 UdpNm\_CheckRemoteSleepIndication** 

*Service Name* UdpNm\_CheckRemoteSleepIndication

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Parameters (in)* nmChannelHandle Identification of the NM-channel

Request bus synchronization.

Caveats: UdpNm is initialized correctly.

shall trigger transmission of a single Network Management PDU if

UdpNmPassiveModeEnabled (configuration parameter) is FALSE. ⌋()

Configuration: Optional (only available if UdpNmBusSynchronization

Enabled==true and UdpNmPassiveModeEnabled==false).

[SWS\_UdpNm\_00130] ⌈ The service call UdpNm\_RequestBusSynchronization

Rationale: This service is typically used for supporting the NM gateway extensions.

[SWS\_UdpNm\_00187] ⌈ If UdpNm\_RequestBusSynchronization is called in

Bus-Sleep Mode and Prepare Bus-Sleep Mode the UdpNm module shall not execute

Std\_ReturnType UdpNm\_CheckRemoteSleepIndication (

Pointer where check result of remote sleep indication shall

E\_NOT\_OK: Checking of remote sleep indication bits has

NetworkHandleType nmChannelHandle,

boolean\* NmRemoteSleepIndPtr

66 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

be copied to.

failed

Check if remote sleep indication takes place or not.

Caveats: UdpNm is initialized correctly.

E\_OK: No error

Configuration: Optional (only available if UdpNmRemoteSleepIndEnabled ==

[SWS\_UdpNm\_00153] ⌈ The service call UdpNm\_CheckRemoteSleepIndication shall provide the information about current status of Remote Sleep Indication (i.e.

> Std\_ReturnType UdpNm\_SetSleepReadyBit ( NetworkHandleType nmChannelHandle,

> Handle Identification of the NM-channel

nmSleepReadyBit Value written to ReadySleep Bit in CBV

E\_OK: No error

failed

*Description* Set the NM Coordinator Sleep Ready bit in the Control Bit Vector

Std\_ReturnType UdpNm\_Transmit (

const PduInfoType\* PduInfoPtr

PduIdType TxPduId,

E\_NOT\_OK: Writing of remote sleep indication bit has

boolean nmSleepReadyBit

⌋()

*Syntax*

<span id="page-66-0"></span>already detected or not). ⌋()

**[SWS\_UdpNm\_00324]**⌈

*Service ID [hex]* 0x16

*(inout)* None

*Parameters (out)* None

*Return value* Std\_ReturnType

*Available via* UdpNm.h

**8.3.18 UdpNm\_Transmit**

**[SWS\_UdpNm\_00313]**⌈

*Service ID [hex]* 0x49

*Service Name* UdpNm\_Transmit

)

*Parameters (in)*

*Parameters* 

<span id="page-66-1"></span>⌋()

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.3.17 UdpNm\_SetSleepReadyBit**

*Service Name* UdpNm\_SetSleepReadyBit

)

nmChannel

67 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Sync/Async* Synchronous

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* UdpNm.h

<span id="page-67-0"></span>(RS\_Nm\_02503)

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x4a

Type

**8.3.19 UdpNm\_PnLearningRequest**

*Name* UdpNm\_PnLearningRequest (draft)

*Reentrancy* Reentrant (but not for the same NM-channel)

**[SWS\_UdpNm\_91004]**{DRAFT} ⌈

)

*Sync/Async* Asynchronous

nmChannel

*Return value* Std\_ReturnType E\_OK: No error

*Description* Requests transmission of a PDU.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

TxPduId Identifier of the PDU to be transmitted

[SWS\_UdpNm\_00315] ⌈ If UdpNmComUserDataSupport or UdpNmPnEnabled is

enabled the UdpNm implementation shall provide an API UdpNm\_Transmit. ⌋

Std\_ReturnType UdpNm\_PnLearningRequest ( NetworkHandleType nmChannelHandle

Handle Identification of the NM-channel

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted.

E\_NOT\_OK: Transmit request has not been accepted.

68 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

E\_NOT\_OK: PN Learning Requesthas failed or is not

configured for this network handle.

Std\_ReturnType UdpNm\_RequestSynchronizedPncShutdown (

pncId Identifier of the PNC which is requested for a synchronized

shutdown across the PN topology

E\_OK: Request has been accepted.

Requests transmission of a NM-PDU with PNSR bit set to 1 (PN shutdown

E\_NOT\_OK: Request has not been accepted.

Identifier of the NM-Channel where the given PNC (pncId) is

*Reentrancy* Reentrant for different nmChannelHandle. Non reentrant for the same nmChannel

[SWS\_UdpNm\_00471]⌈ If the function UdpNm\_PnLearningRequest is called in "Prepare Bus-Sleep Mode" or "Bus Sleep Mode" no functionality shall be executed

NetworkHandleType nmChannelHandle,

assigned to.

Set Repeat Message Request Bit and Partial Network Learning Bit for NM messages transmitted next on the bus. This will force all nodes on the bus to enter the PNC Learning Phase. This is needed for the optional Dynamic PNC-to-channel-mapping

*Description*

⌋()

*Syntax*

*Available via* UdpNm.h

feature.

and E\_NOT\_OK shall be returned.⌋()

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

⌋(RS\_Nm\_02545)

Type

message)

**Tags:** atp.Status=draft

*Sync/Async* Synchronous

**Tags:** atp.Status=draft

<span id="page-68-0"></span>**8.3.20 UdpNm\_RequestSynchronizedPncShutdown**

*Service Name* UdpNm\_RequestSynchronizedPncShutdown (draft)

PNCHandleType pncId

69 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00479] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled

is set to TRUE the UdpNm implementation shall provide an API

<span id="page-69-0"></span>**8.4 Call-back notifications**

)

**[SWS\_UdpNm\_00228]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

*Available via* UdpNm.h

and is implemented by the UdpNm module.

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

context.

*Sync/Async* Synchronous

*Syntax*

<span id="page-69-1"></span>**8.4.1 UdpNm\_SoAdIfTxConfirmation**

*Service Name* UdpNm\_SoAdIfTxConfirmation

 PduIdType TxPduId, Std\_ReturnType result

UdpNm\_RequestSynchronizedPncShutdown. ⌋( RS\_Nm\_02503)

void UdpNm\_SoAdIfTxConfirmation (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

Note: The callback function UdpNm\_SoAdIfTxConfirmation is called by the SoAd

Note: The callback function UdpNm\_SoAdIfTxConfirmation is either called on interrupt level (interrupt mode) or on task level (Polling Mode) with respect to the

The value passed to UdpNm via the API parameter TxPduId shall refer to the NM channel handle, i.e. a mapping from PduId to NM channel handle is not necessary.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

70 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00316] ⌈ If UdpNmComUserDataSupport is enabled the UdpNm

confirmation function UdpNm\_SoAdIfTxConfirmation called by the SoAd and with

shall call PduR\_UdpNmTxConfirmation within the message transmission

void UdpNm\_SoAdIfRxIndication (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

Id ID of the received PDU.

PDU.

PduIdType RxPduId,

<span id="page-70-0"></span>result passed by SoAd ⌋()

**[SWS\_UdpNm\_00231]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

of the SoAd.

necessary.

*(inout)* None

*(out)* None

*Return value* None

*Available via* UdpNm.h

*(in)*

⌋()

*[hex]* 0x42

*Sync/Async* Synchronous

**8.4.2 UdpNm\_SoAdIfRxIndication**

*Service Name* UdpNm\_SoAdIfRxIndication

)

RxPdu

Pdu InfoPtr

71 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Description* Indication of a received PDU from a lower layer communication interface module.

The callback function UdpNm\_SoAdIfRxIndication called by the SoAd and

implemented by the UdpNm module. It is called in case of a receive indication event

The value passed to UdpNm via the API parameter udpNmRxPduId shall refer to the UdpNm channel handle, i.e. a mapping from PduId to UdpNm channel handle is not

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

<span id="page-71-0"></span>**8.4.3 UdpNm\_SoAdIfTriggerTransmit**

*Name* UdpNm\_SoAdIfTriggerTransmit

 PduIdType TxPduId, PduInfoType\* PduInfoPtr

Std\_ReturnType UdpNm\_SoAdIfTriggerTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

copied bytes.

NOT\_OK without changing PduInfoPtr.

combine the user data with the further NM bytes within the call of

UdpNm\_SoAdIfTriggerTransmit. ⌋(RS\_Nm\_02503)

synchronized PNC shutdown are pending or

UdpNm\_TriggerTransmit:

**[SWS\_UdpNm\_91001]**⌈

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

Std\_- Return-Type

*(out)* None

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

⌋()

*Available via* UdpNm.h

*[hex]* 0x41

72 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

UdpNmSynchronizedPncShutdownEnabled is set to TRUE and no requests for

UdpNmSynchronizedPncShutdownEnabled is set to FALSE, then the UdpNm module shall perform the following actions in the given order within the call of

[SWS\_UdpNm\_00377] { OBSOLETE replaced by [SWS\\_UdpNm\\_00495](#page-72-0) } ⌈ If

<span id="page-71-1"></span>[SWS\_UdpNm\_00493] {DRAFT} ⌈ If UdpNmPnEnabled is TRUE, and either

from the referenced NM I-PDU by calling PduR\_UdpNmTriggerTransmit and

UdpNmComUserDataSupport is enabled the UdpNm shall collect the NM User Data

- Call Nm\_PncBitVectorTxIndication(<NM-channel>, <buffer to store the unfiltered PNC bit vector of aggregated internal PNC requests>) to indicate the

- Copy the received PNC bit vector for internal PNC requests to the NM-PDU by considering NmPncBitVectorOffset and NmPncBitVectorLength of the

UdpNmComUserDataSupport is enabled or from internal storage) and copy

 Overwrite the PN information in the user data (after NM User Data has been fetched, if UdpNmComUserDataSupport is enabled) by setting bits that correspond to PNC IDs stored as pending request for a synchronized PNC

<span id="page-72-1"></span>[SWS\_UdpNm\_00494] {DRAFT} ⌈ If UdpNmSynchronizedPncShutdownEnabled is set to TRUE and requests for synchronized PNC shutdown are pending, then the UdpNm module shall set for this message additionally the following data beneath the

UdpNmComUserDataSupport is enabled or from internal storage) and copy

NmPncBitVectorLength of the corresponding NM-channel by setting bits that corresponds to PNC IDs stored as pending request for a synchronized

- If user data is enabled, fetch the available data (either from Com if

PNC shutdown to 1 and all other bits to 0 ⌋(RS\_Nm\_02545)

- Write the PNC bit vector with respect to NmPncBitVectorOffset and

**Note:** The UdpNm modul has to aggregate all PNCs which were indicated for a synchronized PNC shutdown and transfer the pncId's to a byte array (PN C vit vector). Each bit (PNC bit) of the PN C vit vector represent a particular PNC. The byteIndex and bitindex within the PN Info range of PNC bit shall be determined as

<span id="page-72-0"></span>[SWS\_UdpNm\_00495] ⌈ If UdpNm\_SoAdIfTriggerTransmit is called and

UdpNmComUserDataSupport is enabled, UdpNm shall collect the NM User Data from the referenced NM I-PDU by calling PduR\_UdpNmTriggerTransmit and copy

transmission request and to retrieve internal PNC requests

the data in the user data range of the NM-PDU.

⌋(RS\_Nm\_02546, RS\_Nm\_02519, RS\_Nm\_02547)

- If user data is enabled, fetch the available data (either from Com if

[SWS\_UdpNm\_00480] { OBSOLETE replaced by [SWS\\_UdpNm\\_00494](#page-72-1) } ⌈ If UdpNmSynchronizedPncShutdownEnabled is set to TRUE and requests for synchronized PNC shutdown are pending, then the UdpNm module shall set for this message additionally the following data beneath the normal data within the call of

shutdown to 1 and all other bits to 0.⌋( RS\_Nm\_02545 )

normal data within the call of UdpNm\_TriggerTransmit:

the data in the user data range of the NM-PDU

byteIndex = (PncId div 8) - NmPncBitVectorOffset

the data to the user data range of the NM-PDU. ⌋( RS\_Nm\_02503)

corresponding NM-channel

Set the PNSR bit in the [CBV](#page-46-0) to 1

- Set the PNSR bit in the CBV to 1

bitIndex = (PncId mod 8)

UdpNm\_TriggerTransmit:

follows:

73 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_00378] ⌈ The function UdpNm\_SoAdIfTriggerTransmit shall

Note: The function UdpNm\_SoAdIfTriggerTransmit might be called by the SoAd

Main function of the UdpNm which processes the algorithm describes in that

UdpNm\_MainFunction\_0() represents the UdpNm instance for the UDP channel 0 UdpNm\_MainFunction\_1() represents the UdpNm instance for the UDP channel 1

copy the NM PDU data of the according NM PDU requested by TxPduId. ⌋()

void UdpNm\_MainFunction<Instance\_Id> (

<span id="page-73-3"></span>In this chapter all interfaces required from other modules are listed.

*File Description*

Mode.

<span id="page-73-0"></span>in an interrupt context.

**[SWS\_UdpNm\_00234]**⌈

*Service* 

*Syntax*

*Service ID* 

*Description*

the module.

Det\_Report-

Nm\_BusSleep-

<span id="page-73-2"></span>⌋()

*[hex]* 0x13

*Available via* SchM\_UdpNm.h

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**[SWS\_UdpNm\_91007]**⌈

*API Function Header* 

**8.5 Scheduled Functions**

 void )

<span id="page-73-1"></span>**8.5.1 UdpNm\_MainFunction\_<Instance Id>**

*Name* UdpNm\_MainFunction<Instance\_Id>

document. E.g.:

74 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Nm\_Network- Nm.h Notification that the network management has entered Network Mode.

This chapter defines all interfaces which are required to fulfill the core functionality of

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

Mode Nm.h Notification that the network management has entered Bus-Sleep

this callout shall be called.

Notification that a NM-message has been received in the Bus-Sleep Mode, what indicates that some nodes in the network have already

entered the Network Mode.

Sleep Mode.

Transmit SoAd.h Requests transmission of a PDU.

BusSleepMode Nm.h Notification that the network management has entered Prepare Bus-

Mode

Nm\_Network-

Nm\_Prepare-

SoAd\_If-

⌋()

StartIndication Nm.h

75 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-75-0"></span>**8.6.2 Optional Interfaces**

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

Nm.h

Nm\_Forward-SynchronizedPnc-

Shutdown

Nm\_PduRx-

Nm\_PncBit-VectorRx-Indication (draft)

Nm\_PncBit-VectorTx-Indication (draft)

Nm\_Remote-

Nm\_Remote-

Nm\_Repeat-Message-Indication

SleepCancellation Nm.h

ToSleep-Cancellation

76 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Nm\_State- Nm.h Notification that the state of the lower layer <BusNm> has changed.

SleepIndication Nm.h Notification that the network management has detected that all other

This chapter defines all interfaces which are required to fulfill an optional functionality

Indication Nm.h This function is called by a <Bus>Nm to indicate reception of a CWU

the Control Bit Vector is set back to 0.

ToSleepIndication Nm.h Sets an indication, when the NM Coordinator Sleep Ready bit in the

Control Bit Vector is set

Indication Nm.h Notification that a NM message has been received.

NM-PDU.

Mode.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Nm.h Cancels an indication, when the NM Coordinator Sleep Ready bit in

Notification that the network management has received a PN

shutdown message on a particular NM-channel. This is used to grant a nearly synchronized PNC shutdown across the entire PN topology.

Indication that a bus specific network management has received a NM message on a particular NM-channel that contain a PNC bit vector. This is used to aggregate the external PNC requests. The function evaluate if a relevant PNC request (PNC bit set to '1') is available in the given PNC bit vector. If a relevant PNC request is available (PNC bit passes the PNC bit vector filter), then the RelevantPncRequestDetectedPtr refers to a boolean with value set to TRUE. Otherwise refer to booelan with value set to FALSE. RelevantPncRequestDetectedPtr is evaluated by the callee <Bus>Nm module to qualify the further processing of the received

Function called by <Bus>Nms to request the aggregated internal

Notification that the network management has detected that not all other nodes on the network are longer ready to enter Bus-Sleep

Service to indicate that an NM message with set Repeat Message Re- quest Bit has been received. This is needed for node detection

PNC requests for transmission within the Nm message.

nodes on the network are ready to enter Bus-Sleep Mode.

and the Dynamic PNC-to-channel-mapping feature.

Change-Notification

Indication

Nm\_TxTimeout-

PduR\_UdpNmRx-

PduR\_UdpNm-TriggerTransmit

PduR\_UdpNmTx-Confirmation

<span id="page-76-1"></span>Not applicable

Not applicable

<span id="page-76-0"></span>⌋()

PduR\_ Udp Nm.h

PduR\_ Udp Nm.h

PduR\_ Udp Nm.h

**8.6.3 Configurable interfaces**

**8.7 Service Interfaces**

77 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Exception Nm.h Service to indicate that an attempt to send an NM message failed.

NOT\_OK without changing PduInfoPtr.

interface module.

Indication of a received PDU from a lower layer communication

The lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by Pdu InfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

<span id="page-77-0"></span>**8.8 UML State chart diagram**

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

The following figure shows an UML state diagram with respect to the API

specification. Mode change related transitions are denoted in green, error handling related transitions in red and optional node detection related transitions in blue.

Network Mode

/Start NM-Timeout Timer; Start Repeat Message Timer; Nm\_NetworkMode();

Network Mode

Wait Bus Sleep Timer has expired /Nm\_BusSleepMode()

UdpNm\_NetworkRequest();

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

78 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Figure 4: State chart diagram.**

AUTOSAR CP R21-11

Prepare Bus-Sleep Mode

NM-Timeout Timer has expired /Start Wait Bus-Sleep Timer; Nm\_PrepareBusSleepMode();

Message Timeout Timer

<span id="page-78-0"></span>**9 Sequence diagrams and Transition Tables**

«module» UdpNm: UdpNm Message Cycle Timer

UdpNm\_SoAdIfTxConfirmation(PduIdType, Std\_ReturnType) UdpNm\_SoAdIfTxConfirmation()

SoAd\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

SoAdIf\_Transmit()

StartTimer(UdpNmMsgCycleTime)

TimerExpired()

StartTimer(UdpNmTimeoutTime)

**Figure 5: Sequence diagram – PDU transmission.**

*Call direction Action/Decision Description*

SoAd->UdpNm UdpNm\_SoAdIfRxIndication()

<span id="page-78-1"></span>**9.1 UdpNmTransmission**

loop repeated for every transmission

<span id="page-78-2"></span>**9.2 UdpNm Reception**

«module» Nm: Nm

79 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

AUTOSAR CP R21-11

«module» SoAd: SoAd

Message Timeout Timer

Message Cycle Timer

StartTimer(UdpNmTimeoutTime)

UdpNm\_SoAdIfRxIndication()

**Figure 6: Sequence diagram – PDU reception.**

UdpNm\_SoAdIfRxIndication(PduIdType, PduInfoType\*)

«Module» :UdpNm

loop repeated for every transmission

80 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

AUTOSAR CP R21-11

«Module» :SoAd

<span id="page-80-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

respective instances of the UdpNm.

comprehensiveness.

<span id="page-80-2"></span>*SWS\_BSWGeneral.*

UdpNm.

specific.

specific.

the module. ⌋()

UdpNm\_ConfigType. ⌋()

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-80-1) describes fundamentals. It also specifies a template (table) to be use for the parameter specification. Chapter

Chapter [10.2](#page-80-2) specifies the structure (containers) and the parameters of module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation

The configuration parameters are divided into parameters used to enable features, parameters affecting all instances of the UdpNm and parameters affecting the

[SWS\_UdpNm\_00026] ⌈ All configuration items shall be located outside the kernel of

[SWS\_UdpNm\_00202] ⌈ The container UdpNm\_ChannelConfig specifies

[SWS\_UdpNm\_00203] ⌈ Runtime configurable parameters listed in container

UdpNm\_ChannelConfig shall be configurable for each NM-cluster separately. ⌋()

configuration parameter that shall be located in a data structure of type

[10.1](#page-80-1) is intended to remain in the specification document to ensure

<span id="page-80-1"></span>Chapter [10.3](#page-110-0) specifies published information of module UdpNm.

**10.2 Containers and configuration parameters**

81 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

UDP NM configured from the CanTrcv Module perspective.

<span id="page-81-0"></span>**10.2.1 UdpNm**

*Included Containers* 

*Module Name UdpNm Module Description* -- *Post-Build Variant Support* true

<span id="page-81-1"></span>**10.2.2 UdpNmGlobalConfig**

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

82 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Description* Pre-processor switch for enabling the Communication Control support.

dependency: calculationFormula = If (UdpNmPassiveModeEnabled ==

False) then Equal(NmComControlEnabled) else Equal(False)

dependency: If UdpNmPassiveModeEnabled == True OR

bit vector and no space is left for user data, then UdpNmComUserDataSupport shall be set to False .

if all bytes of the NM PDU are used for NM System Bytes and for the PNC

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

*Link time* -- *Post-build time* --

*Description* Enables/disables the coordinator synchronization support.

*Link time* -- *Post-build time* --

UdpNmPassiveModeEnabled is set to TRUE.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Description* Switches the development error detection and notification on or off.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* UdpNmDynamicPncToChannelMappingSupport

*Link time* -- *Post-build time* --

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

83 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Description* Precompile time switch to enable the dynamic PNC-to-channel-mapping

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic PNC-to-channel-mapping is enabled

handling.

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

*Scope / Dependency* scope: ECU

84 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

This parameter shall be derived from NmPduRxIndicationEnabled.

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Name* UdpNmPnResetTime *Parent Container* UdpNmGlobalConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_UdpNm\_00011 :** 

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*Name* UdpNmPduRxIndicationEnabled

*Description* Pre-processor switch for enabling the PDU Rx Indication.

*Link time* -- *Post-build time* --

*Description* Specifies if UdpNm calculates the PN request information for internal and

false: PN request are not calculated

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

UdpNm Channel

atp.Status=obsolete

*SWS Item* **ECUC\_UdpNm\_00065 : (Obsolete)** 

**Tags:**

external requests. (EIRA) true: PN request are calculated

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmPnEnabled == true for at least one

for the reset of PN requests in the EIRA and in the ERA. The value shall be the same for every channel. Thus it is a global config parameter.

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_UdpNm\_00066 : (Obsolete)** 

**Tags:**

atp.Status=obsolete

*Name* UdpNmPnEiraCalcEnabled *Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

85 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Multiplicity Configuration Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies the runtime of the reset timer in seconds. This reset time is valid

*Class Link time* X VARIANT-LINK-TIME *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

UdpNm Channel.

*Name* UdpNmPnShutdownMessageRetransmissionDuration

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

TRUE

**Tags:**

*SWS Item* **ECUC\_UdpNm\_00096 :** 

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00005 :** 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_UdpNm\_00098 :** 

*Parent Container* UdpNmGlobalConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Post-build time* --

*Description* Specifies the duration in seconds of retransmission phase of a PN

integral of UdpNmMainFunctionPeriod.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

UdpNmPnResetTime

*Name* UdpNmPnSyncShutdownErrorReactionEnabled

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

channel.

*Link time* -- *Post-build time* --

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmPnEnabled == true for at least one

shutdown message. A retransmission shall be performed per affected NM channel, as long as the PN shutdown message could not be successfully sent and the retransmission timer is running. The value shall be a multiple

dependency: \* Only valid if UdpNmSynchronizedPncShutdownEnabled ==

received a PN shutdown message on a NM-channel which refer to a ComM channel that is actively coordinated by a PNC gateway.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

\* UdpNmPnShutdownMessageRetransmissionDuration ≤

*Description* Pre-processor switch for enabling reaction, if a top-level PNC coordinator

86 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

dependency: This parameter shall only be set to TRUE if

UdpNmSynchronizedPncShutdownEnabled is set to TRUE on at least one

*Name* UdpNmRemoteSleepIndEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Pre-processor switch for enabling user data support.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Pre-processor switch for enabling remote sleep indication support.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

=Equal(NmUserDataEnabled).

*Description* Pre-processor switch for enabling version info API support.

*Description* Pre-processor switch for enabling the UDP NM state change notification.

This feature is required for gateway nodes only.

It must not be defined if UdpNmPassiveModeEnabled==true. This parameter shall be derived from NmRemoteSleepIndEnabled.

This parameter shall be derived from NmStateChangeIndEnabled.

This parameter shall be derived from NmUserDataEnabled.

according the following formular: calculationFormula

dependency: UdpNmUserDataEnabled shall be set to FALSE, if all bytes of the NM PDU are used for NM System Bytes and for the PNC bit vector and no space is left for user data. Otherwise the parameter shall be set

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00012 :** 

*Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00004 :**  *Name* UdpNmUserDataEnabled *Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00003 :**  *Name* UdpNmVersionInfoApi *Parent Container* UdpNmGlobalConfig

*Type* EcucBooleanParamDef

*Name* UdpNmStateChangeIndEnabled

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

87 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_UdpNm\_00062 : (Obsolete)** 

**Tags:**

atp.Status=obsolete

*Name* UdpNmPnEiraRxNSduRef *Parent Container* UdpNmGlobalConfig

*Type* Reference to [ Pdu ]

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Link time* -- *Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Reference to a Pdu in the COM-Stack. Only one SduRef is required for

UdpNm because the EIRA is the aggregation over all Ethernet Channels.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

88 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

dependency: only available if UdpNmPnEnabled == true for at least one

*Scope / Dependency* scope: local

UdpNmPnInfo 0..1

*Included Containers* 

UdpNm Channel

UdpNmChannelConfig 1..\* This container contains the channel-specific configuration

atp.Status=obsolete

**Tags:**

parameters of the UdpNm.

PN information configuration

*Container Name Multiplicity Scope / Dependency* 

89 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

UdpNmVersionInfoApi: EcucBooleanParamDef defaultValue = false

UdpNmRemoteSleepIndEnabled: EcucBooleanParamDef

UdpNmImmediateRestartEnabled: EcucBooleanParamDef

UdpNmPduRxIndicationEnabled: EcucBooleanParamDef

UdpNmComControlEnabled: EcucBooleanParamDef

UdpNmComUserDataSupport: EcucBooleanParamDef

UdpNmDynamicPncToChannelMappingSupport: EcucBooleanParamDef

UdpNm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

UdpNmGlobalConfig:

EcucParamConfContainerDef UdpNmDevErrorDetect:

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EcucBooleanParamDef defaultValue = false

UdpNmUserDataEnabled: EcucBooleanParamDef

UdpNmBusSynchronizationEnabled: EcucBooleanParamDef

UdpNmPassiveModeEnabled: EcucBooleanParamDef

UdpNmStateChangeIndEnabled: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

UdpNmNumberOfChannels: EcucIntegerParamDef

UdpNmCoordinatorSyncSupport: EcucBooleanParamDef

UdpNmPnSyncShutdownErrorReactionEnabled: EcucBooleanParamDef

UdpNmPnShutdownMessageRetransmissionDuration: EcucFloatParamDef

min = 1 max = 255

90 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Figure 9: Diagram: UdpNmGlobalConfig**

min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-90-0"></span>**10.2.3 UdpNmChannelConfig**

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

*SWS Item* **ECUC\_UdpNm\_00089 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*Name* UdpNmAllNmMessagesKeepAwake

*Description* Specifies if UdpNm drops irrelevant NM PDUs.

*Multiplicity Configuration* 

*Post-Build Variant* 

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

91 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

dependency: (DRAFT) only valid if NmPnEiraCalcEnabled == true or

(OBSOLETE): only available if UdpNmPnEnabled == true

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmCarWakeUpRxEnabled == TRUE UdpNmCarWakeupBytePosition ≥ number of enabled system bytes (CBV,

source node identifier UdpNmCarWakeUpFilterNodeId is considered as

dependency: only available if UdpNmCarWakeUpRxEnabled == TRUE

NmPnEraCalcEnabled == true

*Description* Specifies the Bit position of the CWU within the NM PDU.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies the Byte position of the CWU within the NM PDU.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_UdpNm\_00086 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucIntegerParamDef

*Name* UdpNmCarWakeUpBytePosition

NID)

*Name* UdpNmCarWakeUpFilterEnabled

CWU request.

*SWS Item* **ECUC\_UdpNm\_00077 :** 

*Parent Container* UdpNmChannelConfig

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_UdpNm\_00087 :**  *Name* UdpNmCarWakeUpBitPosition

*Parent Container* UdpNmChannelConfig

*Type* EcucIntegerParamDef

92 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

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

*Description* Source node identifier for CWU filtering. If CWU filtering is supported, only

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00076 :**  *Name* UdpNmCarWakeUpRxEnabled

PDUs.

*Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00095 :** 

*Parent Container* UdpNmChannelConfig

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_UdpNm\_00078 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucIntegerParamDef

*Name* UdpNmCarWakeUpFilterNodeId

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Type* EcucBooleanParamDef

93 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Description* Channel-specific parameter to enable the dynamic PNC-to-channel-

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

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic PNC-to-channel-mapping is enabled

*Link time* X VARIANT-LINK-TIME

UdpNmDynamicPncToChannelMappingSupport is TRUE

UdpNmImmediateNmTransmissions NM PDU transmissions.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

the value is zero no immediate NM PDUs are transmitted. The cycle time of immeditate NM PDUs is defined by UdpNmImmediateNmCycleTime.

mapping feature.

atp.Status=draft

**Tags:**

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00079 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Name* UdpNmImmediateNmCycleTime

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-93-0"></span>*SWS Item* **ECUC\_UdpNm\_00075 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucIntegerParamDef

*Name* UdpNmImmediateNmTransmissions

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

94 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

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

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00032 :**  *Name* UdpNmMainFunctionPeriod *Parent Container* UdpNmChannelConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_UdpNm\_00029 :**  *Name* UdpNmMsgCycleOffset *Parent Container* UdpNmChannelConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_UdpNm\_00028 :**  *Name* UdpNmMsgCycleTime *Parent Container* UdpNmChannelConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*SWS Item* **ECUC\_UdpNm\_00090 :** 

*Scope / Dependency* scope: ECU

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

95 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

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

96 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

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

97 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

false: Partial networking Range not supported

true: Partial networking supported

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies if UdpNm calculates the PN request information for external

false: PN request are not calculated true: PN request are calculated.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmPnEnabled == true

true: UdpNm\_NetworkRequest triggers a change from NO to RM.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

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

*SWS Item* **ECUC\_UdpNm\_00063 :** 

*Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*Name* UdpNmPnHandleMultipleNetworkRequests

*Description* false: UdpNm\_NetworkRequest is ignored in NO.

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_UdpNm\_00060 : (Obsolete)** 

**Tags:**

requests. (ERA)

atp.Status=obsolete

*Name* UdpNmPnEraCalcEnabled *Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Type* EcucBooleanParamDef

98 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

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

99 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Description* Enable/disable the notification that a RepeatMessageRequest bit has been

*Link time* X VARIANT-LINK-TIME

dependency: UdpNmRepeatMsgIndEnabled = FALSE if

<span id="page-99-0"></span>UdpNmDynamicPncToChannelMappingEnabled == TRUE.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: UdpNmRetryFirstMessageRequest = false if

*Link time* X VARIANT-LINK-TIME

UdpNmWaitBusSleepTime. If this parameter is enabled Prepare Bus-Sleep Mode can only be left if ECU is powered off or any restart reason

UdpNmPassiveModeEnabled == TRUE or (UdpNmNodeDetectionEnabled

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

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_UdpNm\_00093 :**  *Name* UdpNmStayInPbsEnabled *Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_UdpNm\_00097 :** 

applies.

*Name* UdpNmSynchronizedPncShutdownEnabled

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

100 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

synchronized PNC shutdown across a PN topology. This is only used for ECUs in the role of a top-level PNC coordinator or intermediate PNC coordinator. Thus, the PNC gateway functionality is enabled and therefore

*Parent Container* UdpNmChannelConfig

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Type* EcucFloatParamDef *Range* [0.002 .. 65.535]

*SWS Item* **ECUC\_UdpNm\_00021 :**  *Name* UdpNmWaitBusSleepTime

*Scope / Dependency* scope: ECU

*Post-Build Variant* 

*Class* 

*Description* Specifies if UdpNm handle PN shutdown messages to support a

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

and UdpNmPnEraCalcEnabled == TRUE. )

It shall be equal for all nodes in the cluster. It shall be greater than UdpNmMsgCycleTime.

before transition into the Bus-Sleep Mode is initiated.

packets that can be tolerated by the coordination algorithm.

*Link time* X VARIANT-LINK-TIME

FALSE: synchronized PNC shutdown is disabled

TRUE: synchronized PNC shutdown is enabled

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: ( OBSOLETE: Only available if UdpNmPnEnabled == TRUE

Only available if UdpNmPnEnabled == TRUE and NmPnEraCalcEnabled

It denotes the time in [s] how long the NM shall stay in the Network Mode

before transition into Prepare Bus-Sleep Mode shall take place.

Typically, it should be equal to: x \* UdpNmMsgCycleTime, where n denotes the number of NM PACKET cycle times in the Ready Sleep State

The value of n decremented by one determines the amount of lost NM

ERA calculation is used.

**Tags:**

DRAFT:

== TRUE.

*SWS Item* **ECUC\_UdpNm\_00020 :**  *Name* UdpNmTimeoutTime *Parent Container* UdpNmChannelConfig

*Description* Network Timeout for NM packets.

atp.Status=draft

101 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

It denotes the time in [s] how long the NM shall stay in the Prepare Bus-Sleep Mode before transition into Bus-Sleep Mode shall take place.

dependency: In case UdpNmStayInPbsEnabled is disabled this parameter

It shall be equal for all nodes in the cluster.

*Description* This reference points to the unique channel defined by the ComMChannel

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

UdpNmRxPdu 1..\* This container describes the UdpNm RX PDU's.

*Description* Reference to a Pdu in the COM-Stack. The SduRef is required for every

shall be mandatory.

ComMChannelId.

*Type* Symbolic name reference to [ ComMChannel ]

*SWS Item* **ECUC\_UdpNm\_00073 : (Obsolete)** 

**Tags:**

*Container Name Multiplicity Scope / Dependency* 

atp.Status=obsolete

*Name* UdpNmPnEraRxNSduRef *Parent Container* UdpNmChannelConfig

*Type* Reference to [ Pdu ]

It shall be long enough to empty all Tx-buffer empty.

*Link time* X VARIANT-LINK-TIME

and provides access to the unique channel index value in

*Link time* X VARIANT-LINK-TIME

UdpNm Channel, because ERA is reported per channel.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmPnEnabled == true

*Parent Container* UdpNmChannelConfig

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*SWS Item* **ECUC\_UdpNm\_00018 :** 

*Parent Container* UdpNmChannelConfig

*Name* UdpNmComMNetworkHandleRef

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*Description* Timeout for bus calm down phase.

102 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

Preprocessor switch for enabling the Tx path of Com User

Use case: Setting of NMUserData via SWC.

UdpNmTxPdu 0..1 This container describes the UdpNm TX PDU's.

Data.

UdpNmUserDataTxPdu 0..1

103 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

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

+literal +literal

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

+parameter

+reference

defaultValue = False UdpNmImmediateNmTransmissions: EcucIntegerParamDef min = 0 max = 255

+reference

+parameter

+parameter

+parameter

UdpNmTxUserDataPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 UdpNmTxUserDataPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

+destination

+destination

+destination

UdpNmCarWakeUpBytePosition: EcucIntegerParamDef min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

> UdpNmCarWakeUpFilterEnabled: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

> > +parameter

+parameter

UdpNmAllNmMessagesKeepAwake: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

UdpNmSynchronizedPncShutdownEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

max = 65.535 UdpNmMsgCycleOffset: EcucFloatParamDef

+parameter

+parameter

upperMultiplicity = 1 UdpNmMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF

+parameter

UdpNmTimeoutTime: EcucFloatParamDef min = 0.002

> min = 0.0 max = 65.535

UdpNmPduNidPosition: EcucEnumerationParamDef

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

UdpNmPduCbvPosition: EcucEnumerationParamDef

UdpNmImmediateNmCycleTime: EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = 65.535 UdpNmNodeId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0

UdpNmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

UdpNmUserDataTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

+parameter

+subContainer

+subContainer

UdpNmActiveWakeupBitEnabled: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmRetryFirstMessageRequest: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

UdpNmCarWakeUpBitPosition: EcucIntegerParamDef min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1 UdpNmCarWakeUpRxEnabled: EcucBooleanParamDef defaultValue = false

> UdpNmCarWakeUpFilterNodeId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

UdpNmNodeDetectionEnabled: EcucBooleanParamDef UdpNmNodeIdEnabled: EcucBooleanParamDef UdpNmRepeatMsgIndEnabled: EcucBooleanParamDef

104 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

UdpNmDynamicPncToChannelMappingEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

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

<span id="page-104-0"></span>**10.2.4 UdpNmRxPdu**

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

105 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-105-0"></span>**10.2.5 UdpNmTxPdu**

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

106 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-106-0"></span>**10.2.6 UdpNmUserDataTxPdu**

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

<span id="page-106-1"></span>*Link time* -- *Post-build time* --

*Description* Reference to the NM User Data I-PDU in the global PDU collection.

*Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

Use case: Setting of NMUserData via SWC.

107 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

<span id="page-107-0"></span>**10.2.7 UdpNmPnInfo**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

*Range* 1 .. 63 *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

UdpNmPnFilterMaskByte 1..63

*Range* 1 .. 63 *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* UdpNmPnInfoOffset *Parent Container* UdpNmPnInfo

*Type* EcucIntegerParamDef

*Description* 

*Container Name* UdpNmPnInfo *Parent Container* UdpNmGlobalConfig

*Name* UdpNmPnInfoLength *Parent Container* UdpNmPnInfo

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_UdpNm\_00067 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_UdpNm\_00069 : (Obsolete)** 

**Tags:**

PN information configuration

*Description* Specifies the length of the PN request information in the NM message.

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmPnEnabled == true for at least one

PN information configuration

atp.Status=obsolete

dependency: only available if UdpNmPnEnabled == true for at least one

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Specifies the offset of the PN request information in the NM message.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

atp.Status=obsolete

atp.Status=obsolete

UdpNm Channel.

atp.Status=obsolete

UdpNm Channel.

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_UdpNm\_00068 : (Obsolete)** 

**Tags:**

108 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

**Tags:**

OBSOLETE

min = 1 max = 63 defaultValue = 1 UdpNmPnInfoLength: EcucIntegerParamDef min = 1 max = 63 defaultValue = 1 UdpNmPnFilterMaskByte: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 63

UdpNmPnEiraCalcEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

> UdpNmPnEraCalcEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmPnEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

**Figure 12: Diagram: UdpNmPNConfig**

+destination

+destination

+parameter

+parameter

+subContainer

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

UdpNmPnInfoOffset: EcucIntegerParamDef

UdpNmPnEraRxNSduRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmPnEiraRxNSduRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

UdpNmPnResetTime: EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

UdpNmPnInfo: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

UdpNmPnHandleMultipleNetworkRequests: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+reference

+subContainer

UdpNmGlobalConfig: EcucParamConfContainerDef

UdpNmChannelConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

109 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

AUTOSAR CP R21-11

UdpNmPnFilterMaskByteIndex: EcucIntegerParamDef min = 0 max = 62

+parameter

+parameter

UdpNmPnFilterMaskByteValue: EcucIntegerParamDef min = 0 max = 255 defaultValue = 0

<span id="page-109-0"></span>**10.2.8 UdpNmPnFilterMaskByte**

*Parent Container* UdpNmPnInfo

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Range* 0 .. 255 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 62 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Container Name* UdpNmPnFilterMaskByte

*Type* EcucIntegerParamDef

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_UdpNm\_00070 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_UdpNm\_00071 : (Obsolete)**  *Name* UdpNmPnFilterMaskByteIndex *Parent Container* UdpNmPnFilterMaskByte

> byte array. **Tags:**

*SWS Item* **ECUC\_UdpNm\_00072 : (Obsolete)**  *Name* UdpNmPnFilterMaskByteValue *Parent Container* UdpNmPnFilterMaskByte

*Description* Parameter to configure the filter mask byte. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

PN information configuration

*Description* Index of the filter mask byte. Specifies the position within the filter mask

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: only available if UdpNmPnEnabled == true for at least one UdpNm Channel; UdpNmPnFilterMaskByteIndex < UdpNmPnInfoLength

dependency: only available if UdpNmPnEnabled == true for at least one UdpNm Channel. UdpNmPnFilterMaskByteIndex < UdpNmPnInfoLength

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

110 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

<span id="page-110-0"></span>**10.3 Published parameters**

111 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement

[SWS\_UdpNm\_NA\_00999] ⌈ This specification item references requirements that are

RS\_Nm\_00046, RS\_Nm\_00050, RS\_Nm\_00052, RS\_Nm\_02509, RS\_Nm\_00153,

RS\_Nm\_00054, RS\_Nm\_00142, RS\_Nm\_00144, RS\_Nm\_00154)

not applicable to this specification. ⌋ (SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00336, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00160, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00335, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00377, SRS\_BSW\_00306, SRS\_BSW\_00309, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, RS\_Nm\_00151,

<span id="page-111-0"></span>**11 Not applicable requirements**

112 of 112 Document ID 414: AUTOSAR\_SWS\_UDPNetworkManagement