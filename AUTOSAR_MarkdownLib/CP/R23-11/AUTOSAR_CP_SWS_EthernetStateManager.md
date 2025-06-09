• Add new Paramter EthSMTcpIpUsed to enable/disable interaction with a TcpIp

• Removed unnecessary requirements:

module for the EthSm Network

• Update state machine behaviour

• Update state machine behaviour in 'ETHSM\_STATE\_ONLINE' and 'ETHSM\_STATE\_WAIT\_OFFLINE'

[SWS\_EthSM\_00008], [SWS\_EthSM\_00010], [SWS\_EthSM\_00013]

• Removal of obsolete items

[\[SWS\\_EthSM\\_00216\]](#page-21-0), [\[SWS\\_EthSM\\_00217\]](#page-22-0), [\[SWS\\_EthSM\\_00220\]](#page-22-1), [\[ECUC\\_EthSM\\_00110\]](#page-45-0)

• Set items to valid:

• Editorial changes

• Reworked the statemachine specification of EthSM

• Added handling for request of

'COMM\_FULL\_COMMUNICATION \_WITH\_WAKEUP\_REQUEST'

• Cleaned up the document structure

**Document Title** Specification of Ethernet State Manager

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

**Document Identification No** 415

• Changed Document Status from Final to

• Remove Set and Get Transceiver mode

• Correct EthSM\_TcpIpModeIndication

• Remove Get current internal mode

• Harmonize Sequence diagrams,

• Harmonize main function period with the

Network State Machine and Functional

• Debugging support marked as obsolete

• Adaptations related to renaming of DET,

• Report to DET if TcpIp state is not

• Error Handling: tables for Runtime Errors and Transient Faults added

• Additional callback functions added

• Existing behavior of functions changes

• Non mutually exclusive transitions from

• Change from Synchronous to

• Corrective action after timeout

ETHSM\_STATE\_ONLINE

Asynchronous API

• Editorial changes

• Editorial changes

5

2 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

• Error classification has been fixed

• No content changes

• Editorial changes

• Editorial changes

functionality

other modules

Description

accepted

• Default error is removed

callback return value

published

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

• Optimization of full com request

• Asynchronous behavior of several

• Several clarifications and corrections

• New State Machine (new sub states and

• Removed chapter(s) on change

new state conditions, new APIs)

• General Update (corrections and

• Update Chapter 10 (Parameter

SW modul version information

• Added Production Error if Transceiver

• Correction of the naming convention of

• Correction of chapter 10 - configuration parameter 'EthSMNetworkIndex'

• Remove InstanceID from GetVersionId

• Adding a self loop with 'No initialization'

• Additional callback function: Call of SoAd\_BusSM\_ModeIndication realized after the successful initialization of the

EthTrcv and the EthController.

• Non functional changes:

in the state diagramm

• Initial Release

3 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

interfaces

• Editorial changes

documentation

• Update chapter 10

Link is down

formulations)

adjustment)

structure

• Functional changes:

• Standardization of internal state names

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2013-10-31 4.1.2

2013-03-15 4.1.1

2011-12-22 4.0.3

2010-09-30 3.1.5

2010-02-02 3.1.4

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-13-0) 14

[7.1 Translation of network communication mode requests](#page-13-1) . . . . . . . . . . . 14 [7.2 Output of current network communication modes](#page-13-2) . . . . . . . . . . . . . 14 [7.3 Control of peripherals](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3.1 Ethernet Interface Controllers](#page-13-4) . . . . . . . . . . . . . . . . . . 14 [7.4 Multiple networks](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.5 Background and Rationale](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.6 Network mode state machine](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.6.1 Initial transition](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.6.2 Behaviour in sub-state ETHSM\\_STATE\\_OFFLINE](#page-19-0) . . . . . . . 20 [7.6.2.1 Transition from sub-state OFFLINE to WAIT\\_TRCVLINK2](#page-19-1)0 [7.6.3 Behavior in sub-state ETHSM\\_STATE\\_WAIT\\_TRCVLINK](#page-19-2) . . . 20 [7.6.3.1 Transition from sub-state WAIT\\_TRCVLINK to](#page-19-3)

[7.6.3.2 Transition from sub-state WAIT\\_TRCVLINK to](#page-20-0)

[7.6.4 Behaviour in sub-state ETHSM\\_STATE\\_WAIT\\_ONLINE](#page-20-1) . . . . 21 [7.6.4.1 Transition from sub-state WAIT\\_ONLINE to WAIT\\_](#page-20-2)

5 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

[7.6.4.2 Transition from sub-state WAIT\\_ONLINE to OFFLINE](#page-20-3) 21 [7.6.4.3 Transition from sub-state WAIT\\_ONLINE and ONLINE](#page-21-1) 22 [7.6.5 Behaviour in sub-state ETHSM\\_STATE\\_ONLINE](#page-21-2) . . . . . . . . 22 [7.6.5.1 Transition from sub-state ONLINE to WAIT\\_ONLINE](#page-21-3) . 22 [7.6.5.2 Transition from sub-state ONLINE to WAIT\\_OFFLINE](#page-21-4) 22 [7.6.5.3 Transition from sub-state ONLINE to ONHOLD](#page-22-2) . . . . 23

[WAIT\\_OFFLINE](#page-19-3) . . . . . . . . . . . . . . . . . . . . . 20

[WAIT\\_ONLINE](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21

[TRCVLINK](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . 21

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code file structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Version Check](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[3.1 Input documents](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2 Related standards and norms](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.3 Related specification](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[7.6.6 Behaviour in sub-state ETHSM\\_STATE\\_WAIT\\_OFFLINE](#page-22-3) . . . 23 [7.6.6.1 Transition from sub-state WAIT\\_OFFLINE to OFFLINE](#page-23-0) 24 [7.6.6.2 Transistion from sub-state WAIT\\_OFFLINE to ONLINE](#page-23-1) 24 [7.6.7 Behaviour in sub-state ETHSM\\_STATE\\_ONHOLD](#page-23-2) . . . . . . . 24 [7.6.7.1 Transistion from ONHOLD to ONLINE](#page-23-3) . . . . . . . . . 24 [7.6.7.2 Transition from sub-state ONHOLD to WAIT\\_TRCVLINK2](#page-24-0)5 [7.6.7.3 Transition from sub-state ONHOLD to OFFLINE](#page-24-1) . . . . 25 [7.6.8 Information about state transitions](#page-25-0) . . . . . . . . . . . . . . . . 26 [7.7 Commercial Off The Shelf stack usage](#page-25-1) . . . . . . . . . . . . . . . . . . . 26 [7.8 Error classification](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8.1 Development Errors](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8.2 Runtime Errors](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8.3 Transient Faults](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8.4 Production Errors](#page-26-4) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8.5 Extended Production Errors](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28

[8 API specification](#page-28-0) 29

[9 Sequence diagrams](#page-38-0) 39

[10 Configuration specification](#page-41-0) 42

6 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

[10.1 How to read this chapter](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2 Containers and configuration parameters](#page-41-2) . . . . . . . . . . . . . . . . . . 42 [10.2.1 Configuration Tool](#page-41-3) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2.2 EthSM](#page-41-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2.3 EthSMGeneral](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.2.4 EthSMNetwork](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.2.5 EthSMDemEventParameterRefs](#page-46-0) . . . . . . . . . . . . . . . . . 47 [10.3 Published Information](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[8.1 Imported types](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2 Type definitions](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.1 EthSM\\_NetworkModeStateType](#page-28-3) . . . . . . . . . . . . . . . . . 29 [8.3 Function definitions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.1 EthSM\\_Init](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.2 EthSM\\_GetVersionInfo](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.3 EthSM\\_RequestComMode](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31 [8.3.4 EthSM\\_GetCurrentComMode](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [8.4 Callback notifications](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.4.1 EthSM\\_CtrlModeIndication](#page-32-1) . . . . . . . . . . . . . . . . . . . . 33 [8.4.2 EthSM\\_TrcvLinkStateChg](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [8.4.3 EthSM\\_TcpIpModeIndication](#page-33-1) . . . . . . . . . . . . . . . . . . . 34 [8.4.4 EthSM\\_SleepIndication](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . 35 [8.5 Scheduled functions](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.5.1 EthSM\\_MainFunction](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . 36 [8.6 Expected interfaces](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.1 Mandatory Interfaces](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.2 Optional Interfaces](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . 38

[A Not applicable requirements](#page-48-0) 49

7 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

<span id="page-7-0"></span>**1 Introduction and functional overview**

Basic Software module Ethernet State Manager.

straction.

on an Ethernet cluster.c*()*

appropriate driver module.c*()*

This specification specifies the functionality, API and the configuration of the AUTOSAR

In the AUTOSAR Layered Software Architecture, the Ethernet State Manager belongs to the ECU Abstraction Layer, or more precisely, to the Communication Hardware Ab-

**[SWS\_EthSM\_00001]** dThe Ethernet State Manager shall provide an abstract interface to the AUTOSAR Communication Manager to startup or shutdown the communication

**[SWS\_EthSM\_00002]** dThe Ethernet State Manager does not directly access the Ethernet hardware (Ethernet Communication Controller and Ethernet Transceiver), but by means of the Ethernet Interface. The Ethernet Interface redirects the request to the

Figure [1.1](#page-7-1) is an example of an Autosar architecture including an Ethernet network.

<span id="page-7-1"></span>**Figure 1.1: Example of an Autosar architecture including an Ethernet network**

8 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

The main task of the Ethernet State Manager can be summarized as follows:

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

API Application Program Interface

BswM Basic Software Mode Manager ComM Communication Manager DEM Diagnostic Event Manager DET Default Error Tracer EcuM ECU State Manager Eth Ethernet Controller EthTrcv Ethernet Transceiver EthSM Ethernet State Manager EthIf Ethernet Interface SchM BSW Scheduler SoAd Socket Adapter

OA TC10 Open Alliance TC10 specification (see [\[1\]](#page-9-4))

9 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

Abbreviation / Acronym: Description:

BSW Basic Software

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-4"></span>[1] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

AUTOSAR provides a General Specification on Basic Software modules *SWS BSW*

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

<span id="page-9-5"></span>[2] General Specification of Basic Software Modules

*General*, [\[2\]](#page-9-5), which is also valid for Ethernet State Manager.

quired specification for the Ethernet State Manager.

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-9-2"></span>**3.2 Related standards and norms**

<span id="page-9-3"></span>**3.3 Related specification**

<span id="page-9-1"></span>**3.1 Input documents**

<span id="page-10-0"></span>**4 Constraints and assumptions**

TC10 specification (see [\[1\]](#page-9-4)) is supported)

alize other communication protocols (e.g. IEEE 1722).

<span id="page-10-2"></span>**4.2 Applicability to car domains**

The EthSM can be used for Ethernet communication only. Its dedication is to operate with the EthIf to control one or multiple underlying Ethernet Controllers and Ethernet Transceiver Drivers. Other protocols than Ethernet (i.e. CAN, LIN or FlexRay) are not

• Wake on LAN. (Please note, wake-up and sleep on dataline according to the OA

The actual EthSM requires an IP-based communication stack. To get FULL\_COMMU-NICATION it is necessary to get an active IP communication. In further specifications, an alternative "low level" state machine will be introduced. This state machine only works on driver/transceiver level (without IP communication). This is necessary to re-

The Ethernet State Manager can be used for all domain applications always when the Ethernet protocol is used. The Ethernet BSW Stack can be used wherever high data

11 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

The following items are not supported by the current version of this specification:

<span id="page-10-1"></span>**4.1 Limitations**

supported.

rates are required.

<span id="page-11-0"></span>**5 Dependencies to other modules**

**ECU State Manager** The EcuM initializes the EthSM.

works.

state.

Tracer.

is reached.

<span id="page-11-1"></span>**5.1 File structure**

Remark:

configuration.

<span id="page-11-3"></span>**5.1.2 Version Check**

<span id="page-11-2"></span>**5.1.1 Code file structure**

**AUTOSAR BSW Scheduler** The BSW Scheduler calls the main functions of the Eth

**AUTOSAR Communication Manager** The ComM requests network communication modes and is notified by the EthSM when a communication mode is reached.

**AUTOSAR Ethernet Interface** The EthSM uses the API of the EthIf to initialize the

**AUTOSAR Default Error Tracer** In order to be able to report development errors, the

**AUTOSAR Diagnostic Event Manager** In order to be able to report production errors

**AUTOSAR Bsw Manager** The BswM is notified by the EthSM when an internal state

**AUTOSAR TcpIp** TcpIp is called to request the TCPIP state (e.g. Online, Offline, On Hold, ...). TcpIP uses the API of the EthSM to provide the TCPIP state.

For details refer to the chapter 5.1.6 "Code File Structure" in SWS\_BSWGeneral [\[2\]](#page-9-5).

Actually the module EthSM doesn't provide link time configuration and post-build time

12 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral [\[2\]](#page-9-5).

Ethernet Communication Hardware and to control the operating modes of the Ethernet Controllers and Ethernet Transceivers assigned to the Ethernet Net-

The Ethernet Interface uses the API of the EthSM to provide the transceiver link

Ethernet State Manager has to have access to the error hook of the Default Error

the Ethernet State Manager has to have access to the Diagnostic Event Manager.

SM, which are necessary for the cyclic processes of the EthSM.

[\[SWS\\_EthSM\\_00046\]](#page-29-3) [\[SWS\\_EthSM\\_00060\]](#page-32-2)

[\[SWS\\_EthSM\\_00054\]](#page-31-1) [\[SWS\\_EthSM\\_00060\]](#page-32-2) [\[SWS\\_EthSM\\_00115\]](#page-33-2) [\[SWS\\_EthSM\\_00120\]](#page-34-1)

[\[SWS\\_EthSM\\_00206\]](#page-19-4) [\[SWS\\_EthSM\\_00207\]](#page-20-4)

[\[SWS\\_EthSM\\_00213\]](#page-35-2) [\[SWS\\_EthSM\\_00214\]](#page-35-3) [\[SWS\\_EthSM\\_00215\]](#page-35-4) [\[SWS\\_EthSM\\_91004\]](#page-34-2)

[\[SWS\\_EthSM\\_00043\]](#page-29-4)

[\[SWS\\_EthSM\\_00081\]](#page-41-5)

[\[SWS\\_EthSM\\_00060\]](#page-32-2)

[\[SWS\\_EthSM\\_00043\]](#page-29-4)

[\[SWS\\_EthSM\\_00060\]](#page-32-2)

[\[SWS\\_EthSM\\_00043\]](#page-29-4)

[\[SWS\\_EthSM\\_00046\]](#page-29-3)

[\[SWS\\_EthSM\\_00043\]](#page-29-4)

[\[SWS\\_EthSM\\_00081\]](#page-41-5)

[\[SWS\\_EthSM\\_00081\]](#page-41-5)

[\[SWS\\_EthSM\\_00212\]](#page-23-4)

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-7"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-12-3"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-12-12"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-12-10"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-12-4"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-12-9"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

identification

<span id="page-12-2"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-12-8"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-12-6"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-5"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

a wait state

<span id="page-12-13"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-12-14"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-12-1"></span>**[SRS\_Eth\_00158]** The Ethernet state manager shall

<span id="page-12-11"></span>**[SRS\_Eth\_00159]** The Ethernet state manager shall

implementation

configuration

The following tables reference the requirements specified in [\[2\]](#page-9-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

version and identification information

Software shall support a tool based

Module file shall provide version numbers in the header file

implemented by AUTOSAR Basic Software Modules shall be void

provide a readable module vendor

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

configuration structure as single

template shall provide means to model the defined trigger conditions

of schedulable objects

functions shall not be allowed to enter

trigger requested modes for Ethernet hardware with wake-up capability even if the requested mode has already been reached.

forward sleep requests indicated by the maintained Ethernet hardware that act as communication slaves to the responsible upper layer.

**Table 6.1: RequirementsTracing**

13 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

<span id="page-13-0"></span>**7 Functional specification**

call to control the assigned Ethernet peripherals.c*()*

to the ComM by the two following kind of interfaces:

ComM of a change in communication modes.c*()*

<span id="page-13-3"></span>**7.3 Control of peripherals**

ernet network (handle).

<span id="page-13-4"></span>**7.3.1 Ethernet Interface Controllers**

this in detail.

section 7.6).c*()*

An ECU can have different communication networks. Each network has to be identified with a unique network handle. The ComM requests communication modes from the networks. It knows by its configuration, which handle is assigned to what kind of network. In case of Ethernet, it uses the Ethernet state manager, which is responsible for the control flow abstraction of Ethernet networks. The following sections describe

**[SWS\_EthSM\_00014]** dThe EthSM shall provide to the ComM an API, which can be

**[SWS\_EthSM\_00015]** dDepending on the parameters handed over by this API, the Eth SM shall execute a state transition of the related network mode state machine (refer to

**[SWS\_EthSM\_00016]** dThis transition shall translate the request into a respective API

**[SWS\_EthSM\_00224]**{DRAFT} dWhen EthSM transceiver link state gets called [EthSM\\_TrcvLinkStateChg](#page-33-3) and the config parameter [EthSMDataLinkInfoApi](#page-43-1) is

The current communication mode of a network can be different from the requested mode. The EthSM has to provide the information on the current communication mode

**[SWS\_EthSM\_00017]** dThe EthSM shall provide an API, which can be polled by the

**[SWS\_EthSM\_00018]** dThe EthSM shall use a call-back notification of ComM to notify

One Ethernet Interface Controllers and one ComM channel belong to one certain Eth-

14 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

set to TRUE, then EthSM shall call ChrgM\_DataLinkIndication.c*()*

<span id="page-13-2"></span>**7.2 Output of current network communication modes**

ComM to get the current communication mode of an Ethernet network.c*()*

<span id="page-13-1"></span>**7.1 Translation of network communication mode requests**

used by the ComM to request communication modes of Ethernet networks.c*()*

**[SWS\_EthSM\_00022]** dDepending on the network mode state machine, the EthSM shall control the Ethernet Interface Controller modes of each Ethernet network.c*()*

**[SWS\_EthSM\_00023]** dThe EthSM shall use the API of the EthIf to control the operat-

The Ethernet State Manager shall be able to handle separate networks. This concerns separate physical networks (see also chapter [7.3\)](#page-13-3) and also separate VLAN's on the

In both cases, the separation is done by separate handles per physical or virtual network. VLANs appear on higher layers (ComM) as separate networks. E.g.: If there is one physical Ethernet Interface Controller and two VLANs assigned to it, two ComM

The application is responsible to recognize if the Ethernet network is needed or not.

One possible use case could be the usage of the Ethernet network in a tester connec-

For example, the detection could takes place over a separate hardware pin of the ECU. In this case, the activation of the hardware pin and therefore the activation of the Ethernet network can only realized through the offboard-diagnostic tester. Reasons for

The Ethernet network is requested by the application to wake-up or shutdown. The applicaction either need to communicate or do not need to communicate on the Ethernet network. Therefore, the EthSM statemashine has to provide the corresponding main states ETHSM\_FULL\_COMMUNICATION and ETHSM\_NO\_COMMUNICATION,

15 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

• The tester deactivate via the separate hardware pin the network

but no other states, e.g. ETHSM\_SILENT\_COMMUNICATION.

ing modes of the assigned Ethernet Interface Controllers.c*()*

<span id="page-14-0"></span>**7.4 Multiple networks**

<span id="page-14-1"></span>**7.5 Background and Rationale**

Use Case: Use Ethernet in a tester connection

the deactivation of the Ethernet network could be:

• The application deactivate the network

• The application recognize a timeout

• The link status of the network failed

tion (see description below).

same physical network.

channels exists.

Explanation:

Note:

<span id="page-15-0"></span>**7.6 Network mode state machine**

STATE\_WAIT\_ONLINE.c*()*

on requested communication modes:

Controller.

SM\_TrcvLinkStateChg

SM\_TrcvLinkStateChg

OFFLINE.c*()*

dle one network mode state machine (EthSM statemachine).c*()*

**[SWS\_EthSM\_00024]** dThe EthSM shall implement for each configured network han-

**[SWS\_EthSM\_00203]** dThe EthSM statemachine shall consist of 2 main states:

**[SWS\_EthSM\_00204]** dThe ETHSM\_FULL\_COMMUNICATION shall have 3 substates: ETHSM\_STATE\_OFFLINE, ETHSM\_STATE\_WAIT\_TRCVLINK and ETHSM\_

**[SWS\_EthSM\_00205]** dThe ETHSM\_NO\_COMMUNICATION shall have 3 sub-states: ETHSM\_STATE\_ONLINE, ETHSM\_STATE\_ONHOLD and ETHSM\_STATE\_WAIT\_

The following points give an overview, on how the EthSM statemachine generally reacts

1. If communication mode COMM\_FULL\_COMMUNICATION is requested for a certain Ethernet network and the corresponding EthSM statemachine is in state ETHSM\_NO\_COMMUNICATION, then at least the following preconditions have

• Request ETH\_MODE\_ACTIVE for the corresponding Ethernet Interface

• The corresponding Ethernet hardware has indicated ETHTRCV\_LINK\_ STATE\_ACTIVE (active link state, thus, Ethernet cable is connected) via Eth

• The corresponding TcpIpCtrl has indicated TCPIP\_STATE\_ONLINE (IP

• Request ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST for the corre-

• The corresponding Ethernet hardware has indicated ETHTRCV\_LINK\_ STATE\_ACTIVE (active link state, thus, Ethernet cable is connected) via Eth

<span id="page-15-1"></span>• The corresponding TcpIpCtrl has indicated TCPIP\_STATE\_ONLINE (IP

communication is available) via EthSM\_TcpIpModeIndication

16 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

2. If communication mode COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_ REQUEST is requested for a certain Ethernet network, EthSMWakeupSleepOn DatalineEnabled is set to TRUE and the corresponding EthSM statemachine is in state ETHSM\_NO\_COMMUNICATION, then at least the following preconditions

communication is available) via EthSM\_TcpIpModeIndication

have to be fulfilled to transit to ETHSM\_FULL\_COMMUNICATION:

sponding Ethernet Interface Controller.

to be fulfilled to transit to ETHSM\_FULL\_COMMUNICATION:

ETHSM\_FULL\_COMMUNICATION and ETHSM\_NO\_COMMUNICATION.c*()*

3. If ComM request COMM\_SILENT\_COMMUNICATION and the corresponding EthSM state machine is in state ETHSM\_FULL\_COMMUNICATION, then the fol-

• EthSM state machine transit to ETHSM\_STATE\_WAIT\_OFFLINE

4. If the ComM requests COMM\_NO\_COMMUNICATION and the corresponding EthSM state machine is in state ETHSM\_STATE\_WAIT\_OFFLINE, then the following preconditions have to be fulfilled to transist to ETHSM\_NO\_COMMUNI-

• The corresponding TcpIpCtrl has indicated TCPIP\_STATE\_OFFLINE

<span id="page-16-0"></span>5. If communication mode COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_ REQUEST is requested for a certain Ethernet network, EthSMWakeupSleepOn DatalineEnabled is set to TRUE and the corresponding EthSM statemachine is in state ETHSM\_FULL\_COMMUNICATION, then the EthSM request ETH\_MODE\_ ACTIVE\_WITH\_WAKEUP\_REQUEST for the corresponding Ethernet Interface Controller, even though the current state is ETHSM\_FULL\_COMMUNICATION

The call of silent communication in point [3](#page-15-1) will disable the transmission path of the corresponding Ethernet Interface Controller, if the forwarding of the request is configured

The re-trigger of the Ethernet Interface Controller described in point [5](#page-16-0) in the previous section is used to request the lower layer to trigger a wake-up on the network. This could be used for example for Ethernet hardware which is compliant with OA TC10

The internal states are shown in Figure [7.1.](#page-17-0) Details are described in the following sub chapters. An overview of the internal states are described in [\[SWS\\_EthSM\\_00041\]](#page-28-4).

17 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

• EthSM request ETH\_MODE\_ACTIVE\_TX\_OFFLINE for the corresponding Ethernet Interface Controller, if forwarding of silent communication is en-

• EthSM request ETH\_MODE\_DOWN for the corresponding Ethernet Inter-

lowing actions will be performed:

CATION:

face Controller

(see [\[ECUC\\_EthSM\\_00110\]](#page-45-0))

([\[1\]](#page-9-4))

abled (see [\[ECUC\\_EthSM\\_00110\]](#page-45-0))

EthSM\_Init()

Initial

ETHSM\_NO\_COMMUNICATION

ETHSM\_STATE\_WAIT\_TRCVLINK ETHSM\_STATE\_OFFLINE

BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_TRCVLINK)

EthSM\_RequestComMode(COMM\_FULL\_COMMUNICATION) /EthIf\_SetControllerMode(ETH\_MODE\_ACTIVE)

EthSM\_RequestComMode(COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST) /EthIf\_SetControllerMode(ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_TRCVLINK)

> EthSM\_RequestComMode(COMM\_NO\_COMMUNICATION) /EthIf\_SetControllerMode(ETH\_MODE\_DOWN) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_OFFLINE)

> > EthSM\_RequestComMode(COMM\_NO\_COMMUNICATION) /TcpIp\_RequestComMode(TCPIP\_STATE\_OFFLINE) EthIf\_SetControllerMode(ETH\_MODE\_DOWN) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_OFFLINE)

ETHSM\_FULL\_COMMUNICATION

EthSM\_TcpIpModeIndication(TCPIP\_STATE\_OFFLINE) /BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_TRCVLINK) ComM\_BusSM\_ModeIndication(COMM\_NO\_COMMUNICATION)

!" # "\$#!%&'"(

EthSM\_RequestComMode(NO\_COMMUNICATION) /BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_OFFLINE) TcpIp\_RequestComMode(TCPIP\_STATE\_OFFLINE)

EthSM\_TcpIpModelIndication(TCPIP\_STATE\_ONLINE) /BswM\_EthSM\_CurrentState(ETHSM\_STATE\_ONLINE)

EthSM\_RequestComMode(COMM\_SILENT\_COMMUNICATION) /BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_OFFLINE) (optional) EthIf\_SetControllerMode(ETH\_MODE\_ACTIVE\_TX\_OFFLINE)

**Figure 7.1: Network mode state machine of the EthSM**

Table [7.1](#page-18-1) shows the expected state of the EthSM sub state, the state of the affected Ethernet hardware and the IP assignment, according to the requested communication

18 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

<span id="page-17-0"></span>,, "

"\$+!" .# "\$#!%&'"(

EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_DOWN) /TcpIp\_RequestComMode(TCPIP\_STATE\_ONHOLD) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_ONHOLD)

EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_ACTIVE) /TcpIp\_RequestComMode(TCPIP\_STATE\_ONLINE) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_ONLINE)

ETHSM\_STATE\_ONHOLD

- 

 - ---

 --- "-\* \*---

 /

ETHSM\_STATE\_WAIT\_OFFLINE

EthSM\_TcpIpModeIndication(TCPIP\_STATE\_OFFLINE) /EthIf\_SetControllerMode(ETH\_MODE\_DOWN) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_OFFLINE) ComM\_BusSM\_ModeIndication(COMM\_NO\_COMMUNICATION)

EthSM\_RequestComMode(COMM\_NO\_COMMUNICATION) /TcpIp\_RequestComMode(TCPIP\_STATE\_OFFLINE) EthIf\_SetControllerMode(ETH\_MODE\_DOWN) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_OFFLINE) ComM\_BusSM\_ModeIndication(COMM\_NO\_COMMUNICATION)

a

EthSM\_RequestComMode(COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST) /EthIf\_SetControllerMode(ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST) TcpIp\_RequestComMode(TCPIP\_STATE\_ONLINE) EthSM\_RequestComMode(COMM\_FULL\_COMMUNICATION) /EthIf\_SetControllerMode(ETH\_MODE\_ACTIVE) TcpIp\_RequestComMode(TCPIP\_STATE\_ONLINE)

!" (

"& &"!" (

b

ETHSM\_STATE\_WAIT\_ONLINE

a

EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_DOWN) /TcpIp\_RequestComMode(TCPIP\_STATE\_OFFLINE) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_TRCVLINK)

EthSM\_TcpIpModeIndication(TCPIP\_STATE\_OFFLINE) /BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_ONLINE) ComM\_BusSM\_ModeIndication(COMM\_NO\_COMMUNICATION)

a

EthSM\_TcpIpModeIndication(TCPIP\_STATE\_ONLINE) /BswM\_EthSM\_CurrentState(ETHSM\_STATE\_ONLINE) ComM\_BusSM\_ModeIndication(COMM\_FULL\_COMMUNICATION)

EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_ACTIVE) /TcpIp\_RequestComMode(TCPIP\_STATE\_ONLINE) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_ONLINE)

ETHSM\_STATE\_ONLINE

 

a

\*--\* + -

 --

- 

 - ---

 --- -

 #)-

Transceiver link state

ACTIVE ACTIVE ONLINE

ACTIVE ACTIVE ONLINE

mode of the ComM. Please note, requested mode (either ACTIVE or ACTIVE\_TX\_

**Table 7.1: EthSM sub states and the excepted states of the according Ethernet hardware**

The following preconditions have to be fulfilled to transit to ETHSM\_FULL\_COMMUNI-

The first step is set the Ethernet controller to ETH\_MODE\_ACTIVE. After this is done, the Ethernet State Manager is in the sub state ETHSM\_STATE\_WAIT\_TRCVLINK. In this sub state the state manager has to wait for the monitored link state information of the Ethernet transceiver. After the link state is set to ETHTRCV\_MODE\_ACTIVE, the Ethernet State Manager transit to sub state ETHSM\_STATE\_WAIT\_ONLINE. In this sub state the Ethernet state manager has to wait for the monitored TcpIp stateinformation of the TcpIp module. After the TcpIp module indicate TCPIP\_STATE\_ONLINE (= IP communication is available), the Ethernet State Manager transit to main state

<span id="page-18-2"></span>**[SWS\_EthSM\_00025]** dAfter the initialization of the EthSM the state machine shall

19 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

ETHSM\_ FULL\_COMMUNICATION and sub state ETHSM\_STATE\_ONLINE.

Transceiver state

DOWN DOWN DOWN OFFLINE

ACTIVE ACTIVE DOWN OFFLINE

ACTIVE ACTIVE ACTIVE OFFLINE

ACTIVE ACTIVE ACTIVE ONLINE

ACTIVE ACTIVE DOWN ONLINE

OFFLINE) is configurable (see [\[ECUC\\_EthSM\\_00110\]](#page-45-0))

state

ACTIVE or ACTIVE\_ TX\_OFFLINE \*)

ACTIVE or ACTIVE\_ TX\_OFFLINE \*)

• Ethernet Interface Controller and transceiver are active

EthSM sub state Controller

<span id="page-18-1"></span>Requested Com M Mode

No Com ETHSM\_STATE\_

No Com ETHSM\_STATE\_

No Com ETHSM\_STATE\_

Full Com ETHSM\_STATE\_

Full Com ETHSM\_STATE\_

Silent Com ETHSM\_STATE\_

No Com ETHSM\_STATE\_

**and the IP assignment. \*)**

<span id="page-18-0"></span>**7.6.1 Initial transition**

CATION:

OFFLINE

WAIT\_ONLINE

WAIT\_OFFLINE

WAIT\_OFFLINE

• The transceiver link state is active

• An active IP communication is available

have a transition to ETHSM\_STATE\_OFFLINE.c*()*

WAIT\_ TRCVLINK

ONLINE

ONHOLD

AUTOSAR CP R23-11

TcpIpCtrl state

Note: The initialization of the EthSM causes no further transactions in other modules.

**[SWS\_EthSM\_00026]** dIn the state ETHSM\_STATE\_OFFLINE the state machine shall have a transition to ETHSM\_STATE\_WAIT\_TRCVLINK, if ComM requests COMM\_ FULL\_COMMUNICATION or COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_

**[SWS\_EthSM\_00088]** dThe transition from ETHSM\_STATE\_OFFLINE to ETHSM\_ STATE\_WAIT\_TRCVLINK shall set the controller mode according to the requested

• If ComM requested COMM\_FULL\_COMMUNICATION, then the controller mode of the corresponding EthIfCtrl shall be requested with ETH\_MODE\_ACTIVE

• If ComM requested COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_RE-QUEST, then the controller mode of corresponding EthIfCtrl shall be requested

<span id="page-19-4"></span>**[SWS\_EthSM\_00206]** dIf EthSMWakeupSleepOnDatalineEnabled is set to TRUE and the EthSM statmachine is in state ETHSM\_STATE\_WAIT\_TRCVLINK, and Com M request now COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST, then EthSM shall request the corresponding EthIfCtrl with ETH\_MODE\_ACTIVE\_WITH\_

**[SWS\_EthSM\_00127]** dIn the state ETHSM\_STATE\_WAIT\_TRCVLINK the state machine shall have a transition to ETHSM\_STATE\_OFFLINE, if the ComM requests

**[SWS\_EthSM\_00128]** dThe transition from ETHSM\_STATE\_WAIT\_TRCVLINK to ETHSM\_STATE\_OFFLINE shall set the controller mode to ETH\_MODE\_DOWN.c*()*

20 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

So no separate sequence diagram is needed.

<span id="page-19-0"></span>**7.6.2 Behaviour in sub-state ETHSM\_STATE\_OFFLINE**

REQUEST for the corresponding network handle.c*()*

ComM communication mode:

WAKEUP\_REQUEST.c*[\(SRS\\_Eth\\_00158\)](#page-12-1)*

c*()*

<span id="page-19-1"></span>**7.6.2.1 Transition from sub-state OFFLINE to WAIT\_TRCVLINK**

Note: The transition is shown as sequence diagram in Figure [9.2.](#page-39-0)

with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST

<span id="page-19-2"></span>**7.6.3 Behavior in sub-state ETHSM\_STATE\_WAIT\_TRCVLINK**

<span id="page-19-3"></span>**7.6.3.1 Transition from sub-state WAIT\_TRCVLINK to WAIT\_OFFLINE**

COMM\_NO\_COMMUNICATION for the corresponding network handle.c*()*

<span id="page-20-0"></span>**7.6.3.2 Transition from sub-state WAIT\_TRCVLINK to WAIT\_ONLINE**

Note: The transition is shown as sequence diagram in Figure [9.2.](#page-39-0)

<span id="page-20-1"></span>**7.6.4 Behaviour in sub-state ETHSM\_STATE\_WAIT\_ONLINE**

<span id="page-20-2"></span>**7.6.4.1 Transition from sub-state WAIT\_ONLINE to WAIT\_TRCVLINK**

<span id="page-20-3"></span>**7.6.4.2 Transition from sub-state WAIT\_ONLINE to OFFLINE**

NO\_COMMUNICATION for the corresponding network handle.c*()*

*()*

from the TcpIp module.c*()*

QUEST.c*[\(SRS\\_Eth\\_00158\)](#page-12-1)*

FLINE from the TcpIp module.c*()*

from the TcpIp module.c*()*

**[SWS\_EthSM\_00132]** dIn the state ETHSM\_STATE\_WAIT\_TRCVLINK the state machine shall have a transition to ETHSM\_STATE\_WAIT\_ONLINE, if the Ethernet Interface reports ETHTRCV\_LINK\_STATE\_ACTIVE for the corresponding network handle.c

**[SWS\_EthSM\_00133]** dThe transition from ETHSM\_STATE\_WAIT\_TRCVLINK to ETHSM\_STATE\_WAIT\_ONLINE shall request the TcpIp state TCPIP\_STATE\_ONLINE

<span id="page-20-4"></span>**[SWS\_EthSM\_00207]** dIf EthSMWakeupSleepOnDatalineEnabled is set to TRUE and EthSM is in state ETHSM\_STATE\_WAIT\_ONLINE and ComM requests now COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST, then EthSM shall request the corresponding EthIfCtrl with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_RE-

**[SWS\_EthSM\_00136]** dIn the state ETHSM\_STATE\_WAIT\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_WAIT\_TRCVLINK, if the Ethernet interface reports ETHTRCV\_LINK\_STATE\_DOWN for the corresponding network handle.c*()*

**[SWS\_EthSM\_00137]** dThe transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_WAIT\_TRCVLINK shall request the TcpIp state TCPIP\_STATE\_OF-

**[SWS\_EthSM\_00140]** dIn the state ETHSM\_STATE\_WAIT\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_OFFLINE, if the ComM requests COMM\_

**[SWS\_EthSM\_00141]** dThe transition from ETHSM\_STATE\_WAIT\_ONLINE to

**[SWS\_EthSM\_00143]** dThe transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_OFFLINE shall request the TcpIp state TCPIP\_STATE\_OFFLINE

21 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

ETHSM\_STATE\_OFFLINE sets the controller mode to ETH\_MODE\_DOWN.c*()*

<span id="page-21-1"></span>**7.6.4.3 Transition from sub-state WAIT\_ONLINE and ONLINE**

Note: The transition is shown as sequence diagram in Figure [9.2.](#page-39-0)

<span id="page-21-2"></span>**7.6.5 Behaviour in sub-state ETHSM\_STATE\_ONLINE**

<span id="page-21-3"></span>**7.6.5.1 Transition from sub-state ONLINE to WAIT\_ONLINE**

<span id="page-21-4"></span>**7.6.5.2 Transition from sub-state ONLINE to WAIT\_OFFLINE**

NICATION.c*()*

dle.c*()*

CATION.c*()*

network handle.c*()*

WITH\_WAKEUP\_REQUEST.c*()*

**[SWS\_EthSM\_00146]** dIf EthSMTcpIpUsed is TRUE, in the state ETHSM\_STATE\_ WAIT\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_ONLINE, if the TcpIp modul reports TCPIP\_STATE\_ONLINE for the corresponding network handle. If EthSMTcpIpUsed is FALSE, in the state ETHSM\_STATE\_WAIT\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_ONLINE unconditionally.c*()*

**[SWS\_EthSM\_00150]** dAfter the successful transition from ETHSM\_STATE\_WAIT\_ ONLINE to ETHSM\_STATE\_ONLINE the Ethernet State Manager shall set the main state to ETHSM\_FULL\_COMMUNICATION and call the callback function ComM\_Bus SM\_ModeIndication of the ComM with communication mode COMM\_FULL\_COMMU-

**[SWS\_EthSM\_00208]** dIf the EthSM statemachine is in state ETHSM\_STATE\_ON-LINE, EthSMWakeupSleepOnDatalineEnabled is set to TRUE and ComM request COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST, then the controller mode of the corresponding EthIfCtrl shall be requested with ETH\_MODE\_ACTIVE\_

**[SWS\_EthSM\_00151]** dIf EthSMTcpIpUsed is TRUE, in the state ETHSM\_STATE\_ON-LINE the state machine shall have a transition to ETHSM\_STATE\_WAIT\_ONLINE, if the TcpIp modul reports TCPIP\_STATE\_OFFLINE for the corresponding network han-

**[SWS\_EthSM\_00154]** dAfter the successful transition from ETHSM\_STATE\_ONLINE to ETHSM\_STATE\_WAIT\_ONLINE the Ethernet State Manager shall set the main state to ETHSM\_NO\_COMMUNICATION and call the callback function ComM\_Bus SM\_ModeIndication of the ComM with communication mode COMM\_NO\_COMMUNI-

<span id="page-21-0"></span>**[SWS\_EthSM\_00216]** dIn the state ETHSM\_STATE\_ONLINE the state machine shall do a transition to ETHSM\_STATE\_WAIT\_OFFLINE, if the ComM requests COMM\_ SILENT\_COMMUNICATION or COMM\_NO\_COMMUNICATION for the corresponding

22 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

Note: The transition is shown as sequence diagram in Figure [9.2.](#page-39-0)

<span id="page-22-2"></span>**7.6.5.3 Transition from sub-state ONLINE to ONHOLD**

tionEnabled is set to TRUE.c*()*

with TCPIP\_STATE\_OFFLINE.c*()*

Ip module.c*()*

ONLINE to

ETHSM\_STATE\_ONHOLD.c*()*

<span id="page-22-0"></span>**[SWS\_EthSM\_00217]** dDuring the transition between ETHSM\_STATE\_ONLINE and ETHSM\_STATE\_WAIT\_OFFLINE triggered by [EthSM\\_RequestComMode](#page-30-1) with COMM\_SILENT\_COMMUNICATION, the API EthIf\_SetControllerMode shall be called with ETH\_MODE\_ACTIVE\_TX\_OFFLINE, if EthSMForwardSilentCommunica-

<span id="page-22-1"></span>**[SWS\_EthSM\_00220]** dDuring the transition between ETHSM\_STATE\_ONLINE and ETHSM\_STATE\_WAIT\_OFFLINE triggered by [EthSM\\_RequestComMode](#page-30-1) with COMM\_NO\_COMMUNICATION, the API TcpIp\_RequestComMode shall be called

**[SWS\_EthSM\_00166]** dIn the state ETHSM\_STATE\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_ONHOLD, if the Ethernet Interface reports

**[SWS\_EthSM\_00167]** dThe transition from ETHSM\_STATE\_ONLINE to ETHSM\_ STATE\_ONHOLD shall request the TcpIp state TCPIP\_STATE\_ONHOLD from the Tcp

**[SWS\_EthSM\_00188]** dIf the optional configuration parameter ETHSM\_E\_LINK\_ DOWN exists, ETHSM\_E\_LINK\_DOWN with EventStatus DEM\_EVENT\_STATUS\_ FAILED shall be reported to the DEM module when switching from ETHSM\_STATE\_

**[SWS\_EthSM\_00218]** dIn the state ETHSM\_STATE\_WAIT\_OFFLINE, if ComM requests COMM\_NO\_COMMUNICATION for the corresponding network handle, EthSM

**[SWS\_EthSM\_00221]** dIn the state ETHSM\_STATE\_WAIT\_OFFLINE, if ComM requests COMM\_NO\_COMMUNICATION for the corresponding network handle, EthSM shall set the controller mode to ETH\_MODE\_ACTIVE and call the API TcpIp\_Re-

**[SWS\_EthSM\_00222]** dIn the state ETHSM\_STATE\_WAIT\_OFFLINE, if ComM requests COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST for the corresponding network handle, EthSM shall set the controller mode to ETH\_MODE\_AC-

23 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

shall call the API TcpIp\_RequestComMode with TCPIP\_STATE\_OFFLINE.c*()*

ETHTRCV\_LINK\_STATE\_DOWN for the corresponding network handle.c*()*

Note: The transition is shown as sequence diagram in Figure [9.3.](#page-40-0)

<span id="page-22-3"></span>**7.6.6 Behaviour in sub-state ETHSM\_STATE\_WAIT\_OFFLINE**

questComMode with TCPIP\_STATE\_ONLINEc*()*

TIVE\_WITH\_WAKEUP\_REQUEST and call the API TcpIp\_RequestComMode with

**[SWS\_EthSM\_00160]** dIf EthSMTcpIpUsed is TRUE, in the state ETHSM\_STATE\_ WAIT\_OFFLINE the state machine shall have a transition to ETHSM\_STATE\_OF-FLINE, if the TcpIp modul reports TCPIP\_STATE\_OFFLINE for the corresponding network handle. If EthSMTcpIpUsed is FALSE, in the state ETHSM\_STATE\_WAIT\_OF-FLINE the state machine shall have a transition to ETHSM\_STATE\_OFFLINE uncon-

**[SWS\_EthSM\_00161]** dThe transition from ETHSM\_STATE\_WAIT\_OFFLINE to ETHSM\_STATE\_OFFLINE shall set the controller mode to ETH\_MODE\_DOWN.c*()*

**[SWS\_EthSM\_00165]** dAfter the successful transition from ETHSM\_STATE\_WAIT\_ OFFLINE to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall set the main state to ETHSM\_NO\_COMMUNICATION and call the callback function ComM\_Bus SM\_ModeIndication of the ComM with communication mode COMM\_NO\_COMMUNI-

**[SWS\_EthSM\_00223]** dIn the state ETHSM\_STATE\_WAIT\_OFFLINE the state machine shall have a transition to ETHSM\_STATE\_ONLINE, if the TcpIp module reports

<span id="page-23-4"></span>**[SWS\_EthSM\_00212]** dIf the EthSM statmachine is in state ETHSM\_STATE\_ON-HOLD, EthSMWakeupSleepOnDatalineEnabled is set to TRUE and ComM request COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST, then the controller mode of the corresponding EthIfCtrl shall be requested with ETH\_MODE\_ACTIVE\_

**[SWS\_EthSM\_00170]** dIn the state ETHSM\_STATE\_ONHOLD the state machine shall have a transition to ETHSM\_STATE\_ONLINE, if the Ethernet interface reports

24 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

ETHTRCV\_LINK\_STATE\_ACTIVE for the corresponding network handle.c*()*

<span id="page-23-0"></span>**7.6.6.1 Transition from sub-state WAIT\_OFFLINE to OFFLINE**

<span id="page-23-1"></span>**7.6.6.2 Transistion from sub-state WAIT\_OFFLINE to ONLINE**

TCPIP\_STATE\_ONLINE for the corresponding network handlec*()*

<span id="page-23-2"></span>**7.6.7 Behaviour in sub-state ETHSM\_STATE\_ONHOLD**

WITH\_WAKEUP\_REQUEST.c*[\(SRS\\_Eth\\_00158\)](#page-12-1)*

<span id="page-23-3"></span>**7.6.7.1 Transistion from ONHOLD to ONLINE**

TCPIP\_STATE\_ONLINEc*()*

ditionally.c*()*

CATION.c*()*

**[SWS\_EthSM\_00171]** dThe transition from ETHSM\_STATE\_ONHOLD to ETHSM\_ STATE\_ONLINE shall request the TcpIp state TCPIP\_STATE\_ONLINE from the Tcp

**[SWS\_EthSM\_00196]** dIf the optional configuration parameter ETHSM\_E\_LINK\_ DOWN exists, ETHSM\_E\_LINK\_DOWN with EventStatus DEM\_EVENT\_STATUS\_ PASSED shall be reported to the DEM module when switching from ETHSM\_STATE\_

**[SWS\_EthSM\_00174]** dIf EthSMTcpIpUsed is TRUE, in the state ETHSM\_STATE\_ON-HOLD the state machine shall have a transition to ETHSM\_STATE\_WAIT\_TRCVLINK, if the TcpIp modul reports TCPIP\_STATE\_OFFLINE for the corresponding network handle. If EthSMTcpIpUsed is FALSE, in the state ETHSM\_STATE\_ONHOLD the state machine shall have a transition to ETHSM\_STATE\_WAIT\_TRCVLINK unconditionally.c

**[SWS\_EthSM\_00177]** dAfter the successful transition from ETHSM\_STATE\_ONHOLD to E ETHSM\_STATE\_WAIT\_TRCVLINK the Ethernet State Manager shall set the main state to ETHSM\_NO\_COMMUNICATION and call the callback function ComM\_Bus SM\_ModeIndication of the ComM with communication mode COMM\_NO\_COMMUNI-

**[SWS\_EthSM\_00178]** dIn the state ETHSM\_STATE\_ONHOLD the state machine shall have a transition to ETHSM\_STATE\_OFFLINE, if the ComM requests COMM\_NO\_

**[SWS\_EthSM\_00179]** dThe transition from ETHSM\_STATE\_ONHOLD to ETHSM\_

**[SWS\_EthSM\_00181]** dThe transition from ETHSM\_STATE\_ONHOLD to ETHSM\_ STATE\_OFFLINE shall request the TcpIp state TCPIP\_STATE\_OFFLINE from the Tcp

**[SWS\_EthSM\_00184]** dAfter the successful transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall set the main state to ETHSM\_NO\_COMMUNICATION and call the callback function ComM\_BusSM\_Mode Indication of the ComM with communication mode COMM\_NO\_COMMUNICATION.c*()*

25 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

STATE\_OFFLINE shall set the controller mode to ETH\_MODE\_DOWN.c*()*

<span id="page-24-0"></span>**7.6.7.2 Transition from sub-state ONHOLD to WAIT\_TRCVLINK**

Note: The transition is shown as sequence diagram in Figure [9.3.](#page-40-0)

<span id="page-24-1"></span>**7.6.7.3 Transition from sub-state ONHOLD to OFFLINE**

COMMUNICATION for the corresponding network handle.c*()*

Ip module.c*()*

ONHOLD to

*()*

CATION.c*()*

Ip module.c*()*

ETHSM\_STATE\_ONLINE.c*()*

<span id="page-25-0"></span>**7.6.8 Information about state transitions**

shall not be reported towards the BswM.c*()*

ComM are specified explicitely within the sub-states.

<span id="page-25-1"></span>**7.7 Commercial Off The Shelf stack usage**

Controller and Ethernet transceiver (Variant 2 in Figure [7.2\)](#page-25-2).

see chapter [10](#page-41-0) configuration specification

[\[SWS\\_EthSM\\_00041\]](#page-28-4))

**[SWS\_EthSM\_00083]** dEvertime the EthSM statemachine enters a sub-state, the Eth SM shall report the entered sub-state towards the BswM by calling BswM\_EthSM\_CurrentState(<entered sub-state>) (e.g. when entering sub-state ETHSM\_STATE\_ON-LINE, EthSM shall call BswM\_EthSM\_CurrentState(ETHSM\_STATE\_ONLINE). The transistion to ETHSM\_STATE\_OFFLINE after initialization (see [\[SWS\\_EthSM\\_00025\]](#page-18-2))

Note: The BswM need the information about the EthSM internal states (see

Note: The ComM needs the information about the communication states, e.g. COMM\_ FULL\_COMMUNICATION or COMM\_NO\_COMMUNICATION. The calls towards the

A commercial off the shelf stack (COTS) shall be useable. The commercial stack is useable without adaptation (Variant 1 in Figure [7.2\)](#page-25-2). However, the Ethernet State Manager is not able to control the Ethernet Interface Controller and Ethernet transceiver in this case. The commercial stack may be adapted for usage with the Ethernet Interface. In this case, the Ethernet State Manager is able to control both Ethernet Interface

<span id="page-25-2"></span>**Figure 7.2: BSW stack architecture variants**

**[SWS\_EthSM\_00078]** dIt is possible to set the Ethernet State Manager in a dummy mode. In this mode, the Ethernet State Manager doesn't support the API to the Ethernet interface. The API to the ComM is available but the functionality is deactivated. The function calls from the ComM will be answered with the return value E\_OK.c*()* Note:

26 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

**[SWS\_EthSM\_00200] Definiton of development errors in module EthSM** d

<span id="page-26-8"></span><span id="page-26-7"></span><span id="page-26-6"></span><span id="page-26-5"></span>*Type of error Related error code Error value* Invalid communication mode requested ETHSM\_E\_INVALID\_NETWORK\_MODE 0x01 EthSM module was not initialized ETHSM\_E\_UNINIT 0x02 Invalid pointer in parameter list ETHSM\_E\_PARAM\_POINTER 0x03 Invalid parameter in parameter list ETHSM\_E\_INVALID\_NETWORK\_HANDLE 0x04 Invalid TcpIp state ETHSM\_E\_INVALID\_TCP\_IP\_MODE 0x05 Invalid parameter in parameter list ETHSM\_E\_PARAM\_CONTROLLER 0x07

Long Description: It shall be reported when the transceiver switches to "down" while communication

5

27 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

has already been established and is requested because of communication request

<span id="page-26-0"></span>**7.8 Error classification**

the respective subsections below.

<span id="page-26-1"></span>**7.8.1 Development Errors**

<span id="page-26-2"></span>**7.8.2 Runtime Errors**

There are no runtime rrrors

<span id="page-26-3"></span>**7.8.3 Transient Faults**

There are no transient faults.

<span id="page-26-4"></span>**7.8.4 Production Errors**

**[SWS\_EthSM\_00202]** dc*()*

Recommended DTC: N/A

Error Name: ETHSM\_E\_LINK\_DOWN Short Description: Link down detection

BSW modules.

c*()*

LINK\_STATE\_DOWN)

STATE\_ACTIVE)

4

PASS: Configuration dependent

28 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

Detection Criteria:

Secondary Parameters: None

Monitor Frequency Continuous MIL illumniation: N/A

<span id="page-27-0"></span>**7.8.5 Extended Production Errors**

There are no extended production errors.

Time Required: PRE\_FAIL: Immediately

FAIL During transition from ETHSM\_

PASS During transition from ETHSM\_

AUTOSAR CP R23-11

STATE\_ONLINE to ETHSM\_STATE\_ ONHOLD, which is triggered by Eth SM\_TrcvLinkStateChg(ETHTRCV\_

STATE\_ONHOLD to ETHSM\_STATE\_ ONLINE, which is triggered by EthSM\_ TrcvLinkStateChg(ETHTRCV\_LINK\_

<span id="page-28-0"></span>**8 API specification**

**[SWS\_EthSM\_91001] Definition of imported datatypes of module EthSM** d

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-28-4"></span>**[SWS\_EthSM\_00041] Definition of datatype EthSM\_NetworkModeStateType** d

ETHSM\_STATE\_OFFLINE – EthSM is initialized in this state. (TcpIp state

ETHSM\_STATE\_ONLINE – IP communication is available ComM state

ETHSM\_STATE\_ONHOLD – EthSM lost active transceiver link state, TcpIP

is OFFLINE)

– ComM requests COMM\_FULL\_

ONLINE)

– Transceiver link state is ACTIVE EthSM waits

state is still ONLINE)

– ComM requests COMM\_SILENT\_

COMMUNICATION in this state. Controller will be set to ACTIVE. EthSM waits for transceiver link state (ACTIVE).

COMM\_FULL\_COMMUNICATION is reached

for IP communication (TcpIP state is

COMMUNICATION (TcpIp state is still ONLINE) and if configured (see ECUC\_Eth SM\_00110), to disable transmission of Ethernet frames. Afterwards ComM requests COMM\_NO\_COMMUNICATION in this state. (TcpIp state is requested with OFFLINE)

*Module Header File Imported Type* ComM Rte\_ComM\_Type.h ComM\_ModeType ComStack\_Types ComStack\_Types.h NetworkHandleType Dem Rte\_Dem\_Type.h Dem\_EventIdType

Eth Eth\_GeneralTypes.h Eth\_ModeType EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType Std Std\_Types.h Std\_ReturnType

TcpIp TcpIp.h TcpIp\_StateType

<span id="page-28-1"></span>**8.1 Imported types**

<span id="page-28-2"></span>**8.2 Type definitions**

*Kind* Enumeration

*Available via* EthSM.h

<span id="page-28-3"></span>**8.2.1 EthSM\_NetworkModeStateType**

*Name* EthSM\_NetworkModeStateType

TRCVLINK

ONLINE

OFFLINE

ETHSM\_STATE\_WAIT\_

ETHSM\_STATE\_WAIT\_

ETHSM\_STATE\_WAIT\_

*Description* This type shall define the states of the network mode state machine.

29 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

c*()*

*Range*

c*()*

Note:

<span id="page-29-1"></span>**8.3.1 EthSM\_Init**

*Service Name* EthSM\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x07

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSM.h

<span id="page-29-2"></span>**8.3.2 EthSM\_GetVersionInfo**

*Service ID [hex]* 0x02

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* EthSM\_GetVersionInfo

*Syntax* void EthSM\_GetVersionInfo (

)

*Syntax* void EthSM\_Init (

void )

*Description* This function initialize the EthSM.

<span id="page-29-0"></span>**8.3 Function definitions**

This is a list of functions provided for upper layer modules.

<span id="page-29-4"></span>**[SWS\_EthSM\_00043] Definition of API function EthSM\_Init** d

Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the asynchronous/synchronous behaviour.

c*[\(SRS\\_BSW\\_00405,](#page-12-2) [SRS\\_BSW\\_00101,](#page-12-3) [SRS\\_BSW\\_00358,](#page-12-4) [SRS\\_BSW\\_00414\)](#page-12-5)*

<span id="page-29-3"></span>**[SWS\_EthSM\_00046] Definition of API function EthSM\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

5

30 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

4

**[SWS\_EthSM\_00050] Definition of API function EthSM\_RequestComMode** d

*Parameters (in)* NetworkHandle Handle of destinated communication network for request ComM\_Mode Requested communication mode

*Description* Handles the communication mode and sets the Ethernet network active or passive.

c*()* Remark: The function reentrancy is limited to different network handles. Reen-

**[SWS\_EthSM\_00051]** dThe function [EthSM\\_RequestComMode](#page-30-1) checks the network handle of the request. It only accepts the request, if the network handle of the request is a handle contained in the EthSM configuration (configuration parameter Eth

If it is not contained in the configuration, the function denies the request. In this case

**[SWS\_EthSM\_00052]** dThe function [EthSM\\_RequestComMode](#page-30-1) shall report [ETHSM\\_-](#page-26-5) [E\\_INVALID\\_NETWORK\\_HANDLE](#page-26-5) to the DET, if it does not accept the network handle

**[SWS\_EthSM\_00095]** dThe function [EthSM\\_RequestComMode](#page-30-1) shall report [ETHSM\\_-](#page-26-6) [E\\_INVALID\\_NETWORK\\_MODE](#page-26-6) to the DET, if it does not accept the ComM\_Mode of the

**[SWS\_EthSM\_00053]** dIf the function [EthSM\\_RequestComMode](#page-30-1) accepts the function call, it shall store the communication mode for the network handle and the correspond-

31 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

E\_NOT\_OK: Service denied

<span id="page-30-1"></span>NetworkHandleType NetworkHandle,

ComM\_ModeType ComM\_Mode

*Parameters (out)* versioninfo Pointer where to put out the version information.

*Description* This service puts out the version information of this module.

*Return value* None

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSM.h

the return value is set to E\_NOT\_OK.c*()*

of the request.c*()*

request.c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Available via* EthSM.h

c*[\(SRS\\_BSW\\_00407,](#page-12-6) [SRS\\_BSW\\_00003\)](#page-12-7)*

*Service Name* EthSM\_RequestComMode

)

*Syntax* Std\_ReturnType EthSM\_RequestComMode (

*Return value* Std\_ReturnType E\_OK: Service accepted

trancy for the same network is not to be regarded here.

SMNetworkHandle). In this case the return value is set to E\_OK.

<span id="page-30-0"></span>**8.3.3 EthSM\_RequestComMode**

ing network mode switch of the state machine shall be initiated in the next main function

<span id="page-31-1"></span>**[SWS\_EthSM\_00054]** dThe function [EthSM\\_RequestComMode](#page-30-1) shall report [ETHSM\\_-](#page-26-7)

**[SWS\_EthSM\_00055] Definition of API function EthSM\_GetCurrentComMode** d

*Parameters (in)* NetworkHandle Network handle whose current communication mode shall be put out

**[SWS\_EthSM\_00057]** dThe function [EthSM\\_GetCurrentComMode](#page-31-2) checks the network handle of the service request. It only accepts the service, if the network handle of the request is a handle contained in the EthSM configuration (configuration parameter

If it is not contained in the configuration, the function denies the request. In this case

**[SWS\_EthSM\_00058]** dThe function [EthSM\\_GetCurrentComMode](#page-31-2) shall report [ETHSM\\_E\\_INVALID\\_NETWORK\\_HANDLE](#page-26-5) to the DET, if it does not accept the network

**[SWS\_EthSM\_00059]** dThe function [EthSM\\_GetCurrentComMode](#page-31-2) puts out the current communication mode for the network handle to the designated pointer of type Com

Remark: Because the Ethernet hardware needs a certain time to proceed with the request and there is currently no notification mechanism specified, the real hardware mode and the mode notified by the EthSM might be different until the hardware is

32 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

E\_NOT\_OK: Service denied

*Parameters (out)* ComM\_ModePtr Pointer where to put out the current communication mode

*Description* This service shall put out the current communication mode of a Ethernet network.

EthSMNetworkHandle). In this case the return value is set to E\_OK.

[E\\_UNINIT](#page-26-7) to the DET, if the EthSM is not initialized yet.c*[\(SRS\\_BSW\\_00406\)](#page-12-8)*

<span id="page-31-2"></span>NetworkHandleType NetworkHandle, ComM\_ModeType\* ComM\_ModePtr

cycle latest.c*()*

<span id="page-31-0"></span>**8.3.4 EthSM\_GetCurrentComMode**

*Service Name* EthSM\_GetCurrentComMode

)

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* EthSM.h

handle of the request.c*()*

the return value is set to E\_NOT\_OK.c*()*

M\_ModeType, if it accepts the request.c*()*

c*()*

ready.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSM\_GetCurrentComMode (

*Return value* Std\_ReturnType E\_OK: Service accepted

<span id="page-32-2"></span>**[SWS\_EthSM\_00060]** dThe function [EthSM\\_GetCurrentComMode](#page-31-2) shall report [ETHSM\\_E\\_UNINIT](#page-26-7) to the DET, if the EthSM is not initialized yet.c*[\(SRS\\_BSW\\_00406,](#page-12-8)*

**[SWS\_EthSM\_00190] Definition of callback function EthSM\_CtrlModeIndication**

*Parameters (in)* CtrlIdx Ethernet Interface Controller whose mode has changed

CtrlMode Notified Ethernet Interface Controller mode

by EthIf\_SetControllerMode call. Can directly be called within the trigger functions.

*Description* Called when mode has been read out. Either triggered by previous EthIf\_GetControllerMode or

**[SWS\_EthSM\_00191]** dIf the function [EthSM\\_CtrlModeIndication](#page-32-3) gets a CtrlIdx, which is not configured in the configuration of the EthSM module, it shall call the function Det\_ReportError with ErrorId parameter ETHSM\_E\_PARAM\_CONTROLLER.c

**[SWS\_EthSM\_00192]** dIf the EthSM module is not initialized, when the function [EthSM\\_CtrlModeIndication](#page-32-3) is called, then the function [EthSM\\_CtrlModeIndi](#page-32-3)[cation](#page-32-3) shall call the function Det\_ReportError with ErrorId parameter ETHSM\_E\_

33 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

*[SRS\\_BSW\\_00374,](#page-12-9) [SRS\\_BSW\\_00003,](#page-12-7) [SRS\\_BSW\\_00318\)](#page-12-10)*

<span id="page-32-0"></span>**8.4 Callback notifications**

<span id="page-32-1"></span>**8.4.1 EthSM\_CtrlModeIndication**

*Service Name* EthSM\_CtrlModeIndication

)

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSM.h

*Sync/Async* Synchronous

*Syntax* void EthSM\_CtrlModeIndication (

<span id="page-32-3"></span>uint8 CtrlIdx, Eth\_ModeType CtrlMode

*Reentrancy* Reentrant (only for different Ethernet controllers)

d

c*()*

*()*

UNINIT.c*()*

<span id="page-33-0"></span>**8.4.2 EthSM\_TrcvLinkStateChg**

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSM.h

next main function cycle latest.c*()*

<span id="page-33-1"></span>**8.4.3 EthSM\_TcpIpModeIndication**

*Service Name* EthSM\_TcpIpModeIndication

)

*Service ID [hex]* 0x08

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthSM\_TcpIpModeIndication (

<span id="page-33-4"></span>uint8 CtrlIdx,

TcpIp\_StateType TcpIpState

*Parameters (in)*

function call.c*()*

c*()*

**tion** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthSM\_TrcvLinkStateChg

)

*Syntax* void EthSM\_TrcvLinkStateChg (

<span id="page-33-3"></span>uint8 CtrlIdx,

**[SWS\_EthSM\_00109] Definition of callback function EthSM\_TrcvLinkStateChg** d

EthTrcv\_LinkStateType TransceiverLinkState

Interface

*Description* This service is called by the Ethernet Interface to report a transceiver link state change.

**[SWS\_EthSM\_00112]** dThe function [EthSM\\_TrcvLinkStateChg](#page-33-3) shall report ETHSM\_E\_PARAM\_CONTROLLER to the DET, if it does not accept the CtrlIdx of the

**[SWS\_EthSM\_00114]** dIf the function [EthSM\\_TrcvLinkStateChg](#page-33-3) does not report a DET error, it shall store the transceiver link state for the affected network handle and the corresponding network mode switch of the state machine shall be initiated in the

<span id="page-33-2"></span>**[SWS\_EthSM\_00115]** dThe function [EthSM\\_TrcvLinkStateChg](#page-33-3) shall report ETHSM\_E\_UNINIT to the DET, if the EthSM is not initialized yet.c*[\(SRS\\_BSW\\_00406\)](#page-12-8)*

**[SWS\_EthSM\_00110] Definition of callback function EthSM\_TcpIpModeIndica-**

5

34 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

TransceiverLinkState Actual transceiver link state of the specific network handle

4

*Description* This service is called by the TcpIp to report the actual TcpIp state (e.g. online, offline).

**[SWS\_EthSM\_00116]** dIf the function [EthSM\\_TcpIpModeIndication](#page-33-4) gets a Ctrl Idx, which is not configured in the configuration of the EthSM module, it shall call the function Det\_ReportError with ErrorId parameter ETHSM\_E\_PARAM\_CON-

**[SWS\_EthSM\_00118]** dIf development error detection is enabled, the parameter Tcp

In case it is outside of the allowed range, the function [EthSM\\_TcpIpModeIndica](#page-33-4)[tion](#page-33-4) shall ignore the state indication and report development error [ETHSM\\_E\\_IN-](#page-26-8)

**[SWS\_EthSM\_00119]** dIf the function [EthSM\\_TcpIpModeIndication](#page-33-4) accepts the function call, it shall store the TcpIp state for the affected network handle and the corresponding network mode switch of the state machine shall be initiated in the next

<span id="page-34-1"></span>**[SWS\_EthSM\_00120]** dThe function [EthSM\\_TcpIpModeIndication](#page-33-4) shall report [ETHSM\\_E\\_UNINIT](#page-26-7) to the DET, if the EthSM is not initialized yet.c*[\(SRS\\_BSW\\_00406\)](#page-12-8)*

<span id="page-34-2"></span>**[SWS\_EthSM\_91004]**{DRAFT} **Definition of API function EthSM\_SleepIndication**

*Parameters (in)* Ctrl\_Idx Ethernet Interface Controller where the corresponding EthTrcv

5

35 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

detect a sleep indication on the network.Sleep.

IpState shall be checked for being in the allowed range.

*Parameters (in)*

TROLLER.c*()*

c*()*

d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSM\_TcpIp.h

[VALID\\_TCP\\_IP\\_MODE](#page-26-8) to the DET.c*()*

main function cycle latest.c*()*

<span id="page-34-0"></span>**8.4.4 EthSM\_SleepIndication**

*Service ID [hex]* 0xa

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* EthSM\_SleepIndication (draft) *Syntax* void EthSM\_SleepIndication (

)

<span id="page-34-3"></span>uint8 Ctrl\_Idx

CtrlIdx EthIf controller index to identify the communication network where the TcpIp state is changed

TcpIpState Actual TcpIp state of the specific network handle

4

*Description* This API is called by the EthIf and indicate that a sleep indication was detected on the network.

<span id="page-35-2"></span>**[SWS\_EthSM\_00213] DRAFT** dIf the function [EthSM\\_SleepIndication](#page-34-3) gets a Ctrl Idx, which is not configured in the configuration of the EthSM module, it shall call the function Det\_ReportError with ErrorId parameter ETHSM\_E\_PARAM\_CON-TROLLER, if development error reporting is enabled (see EthSMDevErrorDetect).c

<span id="page-35-3"></span>**[SWS\_EthSM\_00214] DRAFT** dIf the EthSM module is not initialized, when the function [EthSM\\_SleepIndication](#page-34-3) is called, then the function [EthSM\\_SleepIndica](#page-34-3)[tion](#page-34-3) shall call the function Det\_ReportError with ErrorId parameter ETHSM\_E\_ UNINIT, if development error reporting is enabled (see EthSMDevErrorDetect).c*[\(SRS\\_-](#page-12-11)*

<span id="page-35-4"></span>**[SWS\_EthSM\_00215] DRAFT** dIf [EthSM\\_SleepIndication](#page-34-3) is called, EthSM shall forward this call to ComM by calling ComM\_BusSM\_BusSleepMode with the corre-

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-35-5"></span>5

36 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

**[SWS\_EthSM\_00035] Definition of API function EthSM\_MainFunction** d

**Tags:** atp.Status=draft

sponding communication channel.c*[\(SRS\\_Eth\\_00159\)](#page-12-11)*

<span id="page-35-0"></span>**8.5 Scheduled functions**

<span id="page-35-1"></span>**8.5.1 EthSM\_MainFunction**

*Service ID [hex]* 0x01

*Parameters (in)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthSM\_MainFunction

*Syntax* void EthSM\_MainFunction ( void )

This API is only called if the ECU is acting as a passive communication slave on the

corresponding communication channel (the referenced EthTrcv of the affected EthIfTransceiver has set EthTrcvActAsSlavePassiveEnabled to TRUE). This could be used e.g. for Ethernet hardware which is compliant to the OA TC10. In this case the Ethernet hardware detect an Sleep.Indication which was triggered by a Sleep.Request of the connected link partner.

*Return value* None

*Available via* EthSM.h

c*[\(SRS\\_Eth\\_00159\)](#page-12-11)*

*[\(SRS\\_Eth\\_00159\)](#page-12-11)*

*[Eth\\_00159\)](#page-12-11)*

4

**[SWS\_EthSM\_00093]** dThe function [EthSM\\_MainFunction](#page-35-5) shall be called cyclically with a fixed cycle time. The cycle time could be defined via the configuration parameter

**[SWS\_EthSM\_00197]** dThe main function of the EthSM module shall operate the effects of the EthSM state machine, which the EthSM module shall implement for each

**[SWS\_EthSM\_00198]** dThe EthSM shall monitor the requested and current state of the Ethernet Interface Controller. If the EthSM detects a mismatch, it shall bring the hardware back to the corresponding state. (i.e. FullCOM requires the state ETH\_

This chapter defines all interfaces which are required to fulfill the core functionality of

**[SWS\_EthSM\_91002] Definition of mandatory interfaces in module EthSM** d

BswM\_EthSM\_CurrentState BswM\_EthSM.h Function called by EthSM to indicate its current

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

5

37 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

ComM\_BusSM\_ModeIndication ComM.h Indication of the actual bus mode by the

EthIf\_SetControllerMode EthIf.h Enables / disables the indexed controller

state.

corresponding Bus State Manager. ComM shall propagate the indicated state to the users with

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

means of the RTE and BswM.

*Description* Cyclic Main Function which is called from the Scheduler.

MODE\_ACTIVE; NoCom requires ETH\_MODE\_DOWN)c*()*

*API Function Header File Description*

In this chapter all interfaces required from other modules are listed.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

configured network.c*()*

<span id="page-36-0"></span>**8.6 Expected interfaces**

<span id="page-36-1"></span>**8.6.1 Mandatory Interfaces**

the module.

c*()*

*Available via* EthSM\_SchM.h

ETHSM\_MAIN\_FUNCTION\_PERIOD.c*()*

change the TcpIp state of the communication network identified by EthIf controller index.

about the state of the data link connection.

that the actual bus mode is Bus-Sleep.

Only applicable for ComM channels with ComMNm Variant set to SLAVE\_ACTIVE or SLAVE\_PASSIVE. E.g. LIN slaves (ComMNMVariant = SLAVE\_ ACTIVE) or Ethernet channels with OA TC10 compliant Ethernet hardware which act as passive communication slave (ComMNMVariant = SLAVE\_ PASSIVE and EthTrcvActAsSlavePassiveEnabled

**Tags:** atp.Status=draft

set to TRUE)

4

TcpIp\_RequestComMode TcpIp.h By this API service the TCP/IP stack is requested to

This chapter defines all interfaces which are required to fulfill an optional functionality

ChrgM\_DataLinkIndication (draft) ChrgM.h This API is called by the EthSM to inform the ChrgM

ComM\_BusSM\_BusSleepMode ComM.h Notification of the corresponding Bus State Manager

38 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

**[SWS\_EthSM\_91003] Definition of optional interfaces in module EthSM** d

Det\_ReportError Det.h Service to report development errors. EthIf\_GetControllerMode EthIf.h Obtains the state of the indexed controller

*API Function Header File Description*

*API Function Header File Description*

c*()*

c*()*

<span id="page-37-0"></span>**8.6.2 Optional Interfaces**

of the module.

EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

EthIf\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

«module» EthSM

EthSM\_TrcvLinkStateChg(NetworkHandle, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_ACTIVE)

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode := COMM\_FULL\_COMMUNICATION)

<span id="page-38-0"></span>**9 Sequence diagrams**

 - - - 

«module» BswM

«module» ComM

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_TRCVLINK)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_ONLINE)

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_FULL\_COMMUNICATION)

**Figure 9.1: Network mode state machine - transition from no to full communication**

39 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

«module» TcpIp

-

-

!

"

EthSM\_TcpIpModeIndication(CtrlIdx, TcpIpState := TCPIP\_STATE\_ONLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_ONLINE)

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_ONLINE)

"

AUTOSAR CP R23-11

«module» EthIf

«module» EthSM

[EthSM ForwardSilentCommunicationEnabled == TRUE]

«module» TcpIp

-

-

 - - - 

«module» BswM

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_OFFLINE)

EthSM\_TcpIpModeIndication(CtrlIdx, TcpIpState := TCPIP\_STATE\_OFFLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_OFFLINE)

«module» ComM

alt

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

<span id="page-39-0"></span>**Figure 9.2: Network mode state machine - transition from full to no communication**

40 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_OFFLINE)

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode := COMM\_SILENT\_COMMUNICATION)

> EthSM\_RequestComMode(NetworkHandle, ComM\_Mode := COMM\_NO\_COMMUNICATION)

AUTOSAR CP R23-11

EthIf\_SetControllerMode(CtrlIdx, CtrlMode = ETH\_MODE\_ACTIVE\_TX\_OFFLINE)

EthIf\_SetControllerMode(CtrlIdx, CtrlMode = ETH\_MODE\_DOWN)

EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

«module» EthIf

«module» EthSM

EthSM\_TrcvLinkStateChg(NetworkHandle, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_DOWN)

EthSM\_TrcvLinkStateChg(NetworkHandle, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_ACTIVE)

«module» TcpIp

-

-

alt

«module» BswM

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_ONLINE]

 - - - 

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_WAIT\_TRCVLINK]

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_OFFLINE]

«module» ComM

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_ONHOLD)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_ONLINE)

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_ONHOLD)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_TRCVLINK)

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_OFFLINE)

<span id="page-40-0"></span>ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

**Figure 9.3: Network mode state machine - sub state ONHOLD**

41 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_OFFLINE)

EthSM\_TcpIpModeIndication(CtrlIdx, TcpIpState := TCPIP\_STATE\_OFFLINE)

TcpIp\_RequestComMode(return, CtrlIdx, State := TCPIP\_STATE\_ONLINE)

AUTOSAR CP R23-11

!"

##

EthIf\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode :=COMM\_NO\_COMMUNICATION)

EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

«module» EthIf

<span id="page-41-0"></span>**10 Configuration specification**

SWS\_EthernetStateManager.

SWS\_EthernetStateManager.

<span id="page-41-3"></span>**10.2.1 Configuration Tool**

*[00425\)](#page-12-14)*

<span id="page-41-4"></span>**10.2.2 EthSM**

SWS\_BSWGeneral.

<span id="page-41-1"></span>**10.1 How to read this chapter**

<span id="page-41-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-13-0) and Chapter [8.](#page-28-0)

**SWS Item [ECUC\_EthSM\_00108]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Description** Configuration of the Ethernet State Manager

<span id="page-41-6"></span>**Module Name** EthSM

**Post-Build Variant Support** false

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-41-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-41-2) specifies the structure (containers) and the parameters of the module

Chapter [10.3](#page-47-0) specifies published information of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-41-5"></span>**[SWS\_EthSM\_00081]** dA configuration tool will create a configuration structure that is understood by the EthSM.c*[\(SRS\\_BSW\\_00159,](#page-12-12) [SRS\\_BSW\\_00424,](#page-12-13) [SRS\\_BSW\\_-](#page-12-14)*

42 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

intend to leave Chapter [10.1](#page-41-1) in the specification to guarantee comprehension.

parameters of each Ethernet network. It also contains the reference to combination of controller and transceiver assigned

+parameter

ComMChannel: EcucParamConfContainerDef

> DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

ETHSM\_E\_LINK\_DOWN: EcucReferenceDef

DemEventId: EcucIntegerParamDef max = 65535 min = 1

symbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 256

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

+parameter

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

**Included Containers**

EthSM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSMNetwork: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

**Container Name Multiplicity Scope / Dependency**

EthSMGeneral: EcucParamConfContainerDef

[EthSMGeneral](#page-43-2) 1 This container contains the global parameter of the Ethernet

[EthSMNetwork](#page-44-1) 1..\* This container contains the Ethernet network-specific

EthSMComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

EthSMDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSMWakeupSleepOnDatalineEnabled: EcucBooleanParamDef defaultValue = false

EthSMForwardSilentCommunicationEnabled: EcucBooleanParamDef

**Figure 10.1**

43 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

defaultValue = false

EthSMTcpIpUsed: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+reference

+reference

+container

+parameter

+parameter

+subContainer

EthSMEthIfControllerRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

State Manager.

+parameter

+parameter

+parameter

+parameter

to an Ethernet network.

EthSMDevErrorDetect: EcucBooleanParamDef defaultValue = false

EthSMMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF

EthSMDummyMode: EcucBooleanParamDef

EthSMVersionInfoApi: EcucBooleanParamDef defaultValue = false

+destination

+destination

+reference

AUTOSAR CP R23-11

EthIfCtrlIdx: EcucIntegerParamDef

EthSMDataLinkInfoApi: EcucBooleanParamDef defaultValue = false

min = 0 max = 255 withAuto = true symbolicNameValue = true

<span id="page-43-0"></span>**10.2.3 EthSMGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSM\_00063]**

**SWS Item [ECUC\_EthSM\_00113] Parameter Name** EthSMDataLinkInfoApi **Parent Container** [EthSMGeneral](#page-43-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSM\_00065] Parameter Name** EthSMDevErrorDetect **Parent Container** [EthSMGeneral](#page-43-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSM\_00079] Parameter Name** EthSMDummyMode **Parent Container** [EthSMGeneral](#page-43-2)

**Type** EcucBooleanParamDef

E\_OK.

**Value Configuration Class Pre-compile time** X All Variants

**Description** This container contains the global parameter of the Ethernet State Manager.

**Link time** –

**Post-build time** –

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Disables the API to the EthIf. The API to the ComM is available but the functionality is

5

44 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

deactivated. The function calls from the ComM will be answered with the return value

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

<span id="page-43-1"></span>**Pre-compile time** X All Variants

**Description** Enables and disables the API: ChrgM\_DataLinkIndication() **Tags:** atp.Status=draft

<span id="page-43-2"></span>**Container Name** EthSMGeneral **Parent Container** [EthSM](#page-41-6)

4

**Link time** – **Post-build time** –

**Description** Specifies the period in seconds that the MainFunction has to be triggered with.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This container contains the Ethernet network-specific parameters of each Ethernet

45 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

assigned to an Ethernet network.

<span id="page-44-1"></span>network. It also contains the reference to combination of controller and transceiver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parent Container** [EthSMGeneral](#page-43-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-44-0"></span>**10.2.4 EthSMNetwork**

**Configuration Parameters**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSM\_00092] Parameter Name** EthSMVersionInfoApi **Parent Container** [EthSMGeneral](#page-43-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSM\_00067]**

**Container Name** EthSMNetwork **Parent Container** [EthSM](#page-41-6)

**Description** Enables and disables the version info API.

**SWS Item [ECUC\_EthSM\_00066] Parameter Name** EthSMMainFunctionPeriod

**SWS Item [ECUC\_EthSM\_00110]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSM\_00112] Parameter Name** EthSMTcpIpUsed **Parent Container** [EthSMNetwork](#page-44-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSM\_00109]**

**Type** EcucBooleanParamDef

**Parameter Name** EthSMWakeupSleepOnDatalineEnabled

SMNetwork

**Parent Container** [EthSMNetwork](#page-44-1)

**Multiplicity** 1

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSMNetwork](#page-44-1)

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthSMForwardSilentCommunicationEnabled

**Description** Specifies if a request COMM\_SILENT\_COMMUNICATION shall be forwarded to the

reception handling of Ethernet frames is performed.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

trigger a wake-up on the Ethernet network, e.g. trigger a wake-up on dataline if OA

COMMUNICATION\_WITH\_WAKEUP\_REQUEST, then EthSM call the corresponding EthIfController everytime with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST to

If the parameter is set to TRUE and EthSM in called with COMM\_FULL\_

**Link time** –

**Post-build time** –

**Description** Specifies if the interaction with a TcpIp module is enabled or disabled for the Eth

**Link time** –

**Post-build time** –

**Description** Specifies if an active communication request shall be forwarded to the lower layer to

TC10 compliant Ethernet hardware is used.

trigger an wake-up request in the lower layer.

**Link time** –

5

46 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

**Value Configuration Class Pre-compile time** X All Variants

If the parameter is set to TRUE and EthSM in called with COMM\_SILENT\_ COMMUNICATION, then EthSM call the corresponding EthIfController with ETH\_ MODE\_ACTIVE\_TX\_OFFLINE to reject any transmission request. Therefore, only

If the parameter is set to FALSE and EthSM in called with COMM\_SILENT\_ COMMUNICATION, then EthSM will NOT forward the call to EthIf. Therefore, transmission AND reception handling of Ethernet frames is performed.

<span id="page-45-0"></span>corresponding EthIfController.

4

**Post-build time** –

**Description** Unique handle to identify one certain Ethernet network. Reference to one of the network handles configured for the ComM.

**Link time** –

**Post-build time** –

**Description** Reference to EthIfCtrl container where a ETH controller and transceiver (optional)

**Link time** –

**Post-build time** –

[EthSMDemEventParameterRefs](#page-46-1) 0..1 Container for the references to DemEventParameter elements

<span id="page-46-1"></span>5

47 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

combination is configured.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

**Scope / Dependency** scope: local

**Parent Container** [EthSMNetwork](#page-44-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSMNetwork](#page-44-1)

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-46-0"></span>**10.2.5 EthSMDemEventParameterRefs**

**SWS Item [ECUC\_EthSM\_00106]**

**Parent Container** [EthSMNetwork](#page-44-1)

**Container Name** EthSMDemEventParameterRefs

**SWS Item [ECUC\_EthSM\_00105] Parameter Name** EthSMEthIfControllerRef

**SWS Item [ECUC\_EthSM\_00068]**

**Parameter Name** EthSMComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Type** Symbolic name reference to EthIfController

**Container Name Multiplicity Scope / Dependency**

4 **Description** Container for the references to DemEventParameter elements which shall be invoked

vendor-specific error references.

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to configured DEM event to report bus off errors for this Eth network.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

48 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-47-0"></span>**10.3 Published Information**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_EthSM\_00107] Parameter Name** ETHSM\_E\_LINK\_DOWN **Parent Container** [EthSMDemEventParameterRefs](#page-46-1)

using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

<span id="page-48-0"></span>**A Not applicable requirements**

*BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334)*

**[SWS\_EthSM\_NA\_00999]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00170, SRS\_BSW\_00395, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00438, SRS\_- BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_- BSW\_00423, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_- BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_- BSW\_00369, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_- BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00343, SRS\_- BSW\_00160, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00373, SRS\_- BSW\_00314, SRS\_BSW\_00353, SRS\_BSW\_00328, SRS\_BSW\_00377, SRS\_- BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00359, SRS\_- BSW\_00360, SRS\_BSW\_00331, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_-*

49 of 49 Document ID 415: AUTOSAR\_CP\_SWS\_EthernetStateManager