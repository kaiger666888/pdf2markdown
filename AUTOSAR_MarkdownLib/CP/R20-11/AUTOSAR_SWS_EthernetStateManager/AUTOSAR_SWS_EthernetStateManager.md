Reworked the statemachine specification of EthSM

Added handling for request of

Changed Document Status from

Error classification has been fixed

Remove Set and Get Transceiver

EthSM\_TcpIpModeIndication

Harmonize main function period with

Remove Get current internal mode

No content changes

Final to published

Default error is removed

mode functionality

callback return value

the other modules

Editorial changes

Editorial changes

Correct

"COMM\_FULL\_COMMUNICATION \_WITH\_WAKEUP\_REQUEST" Cleaned up the document structure

1 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

**Document Change History**

**Document Title** Specification of Ethernet State

Manager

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

**Document Identification No** 415

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

 Harmonize Sequence diagrams, Network State Machine and

Debugging support marked as

Report to DET if TcpIp state is not

Adaptations related to renaming of

 Error Handling: tables for Runtime Errors and Transient Faults added

Additional callback functions added

Change from Synchronous to

Existing behavior of functions

Corrective action after timeout

 Optimization of full com request Standardization of internal state

Asynchronous behavior of several

Removed chapter(s) on change

 New State Machine (new sub states and new state conditions, new APIs)

General Update (corrections and

Several clarifications and

 Non mutually exclusive transitions from ETHSM\_STATE\_ONLINE

Asynchronous API

Functional Description

obsolete

accepted

DET,

changes

Editorial changes

Editorial changes

names

interfaces

corrections Editorial changes

documentation

Update chapter 10

formulations)

 Added Production Error if Transceiver Link is down

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

Update Chapter 10 (Parameter

 Correction of the naming convention of SW modul version information

 Additional callback function: Call of SoAd\_BusSM\_ModeIndication realized after the successful

initialization of the EthTrcv and the

initialization" in the state diagramm

adjustment)

Functional changes:

EthController.

Initial Release

 Non functional changes: Adding a self loop with "No

 Correction of chapter 10 configuration parameter "EthSMNetworkIndex" Remove InstanceID from GetVersionId structure

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

3 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

**Disclaimer**

in writing from the publisher.

work.

4 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

<span id="page-6-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module Ethernet State Manager.

Hardware Abstraction.

[SWS\_EthSM\_00001]

[SWS\_EthSM\_00002]

driver module.⌋()

cluster. ⌋()

This specification specifies the functionality, API and the configuration of the

In the AUTOSAR Layered Software Architecture, the Ethernet State Manager belongs to the ECU Abstraction Layer, or more precisely, to the Communication

⌈The Ethernet State Manager shall provide an abstract interface to the AUTOSAR Communication Manager to startup or shutdown the communication on an Ethernet

⌈ The Ethernet State Manager does not directly access the Ethernet hardware (Ethernet Communication Controller and Ethernet Transceiver), but by means of the Ethernet Interface. The Ethernet Interface redirects the request to the appropriate

This is an example of an Autosar architecture including an Ethernet network.

The main task of the Ethernet State Manager can be summarized as follows:

7 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

**Figure 1-1: Example of an Autosar architecture including an Ethernet network**

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

API Application Program Interface

BswM Basic Software Mode Manager ComM Communication Manager DEM Diagnostic Event Manager

OA TC10 Open Alliance TC10 specification (see [\[19\]\)](#page-9-2)

BSW Basic Software

DET Default Error Tracer EcuM ECU State Manager Eth Ethernet Controller EthTrcv Ethernet Transceiver EthSM Ethernet State Manager EthIf Ethernet Interface SchM BSW Scheduler SoAd Socket Adapter

*Abbreviation /* 

*Acronym:*

8 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-1"></span>**3.1 Input documents** 

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Specification of AUTOSAR COM

[5] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_ComManager.pdf

[8] Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement.pdf

[6] Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes.pdf

[7] Specification of Communication Manager

[9] Basic Software Module Description Template

[10] Specification of the Ethernet Interface AUTOSAR\_SWS\_EthernetInterface.pdf

[11] Requirements on Ethernet in AUTOSAR

[13] Specification of Diagnostic Event Manager [AUTOSAR\\_SWS\\_D](https://svn2.autosar.org/repos2/22_Releases/31_Release3.1/01_Standard/AUTOSAR_SWS_DEM.pdf)iagnosticEventManager.pdf

[15] Specification of Basic Software Mode Manager

[14] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_BSWModeManager.pdf

AUTOSAR\_SRS\_Ethernet.pdf

[12] Specification of Standard Types [AUTOSAR\\_SWS\\_StandardTypes](https://svn2.autosar.org/repos2/22_Releases/31_Release3.1/01_Standard/AUTOSAR_SWS_StandardTypes.pdf)

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_SWS\_COM.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] AUTOSAR General Requirements on Basic Software Modules

9 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

[16] Specification of Basic Software Mode Manager

<span id="page-9-3"></span>[17] General Specification of Basic Software Modules

AUTOSAR\_SWS\_SocketAdapter.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[18] Specification of TcpIp module

<span id="page-9-0"></span>AUTOSAR\_SWS\_TcpIp.pdf

**3.2 Standard and norms**

**3.3 Related specification**

10 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

<span id="page-9-2"></span>[19] OPEN ALIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017),

AUTOSAR provides a General Specification on Basic Software modules [\[17\]](#page-9-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-9-1"></span><http://www.opensig.org/Automotive-Ethernet-Specifications/>

BSW General), which is also valid for Ethernet State Manager.

required specification for Ethernet State Manager.

<span id="page-10-0"></span>**4 Constraints and assumptions**

The EthSM can be used for Ethernet communication only. Its dedication is to operate with the EthIf to control one or multiple underlying Ethernet Controllers and Ethernet Transceiver Drivers. Other protocols than Ethernet (i.e. CAN, LIN or FlexRay) are not

Wake on LAN. (Please note, wake-up and sleep on dataline according to the

The actual EthSM requires an IP-based communication stack. To get FULL\_COMMUNICATION it is necessary to get an active IP communication. In further specifications, an alternative "low level" state machine will be introduced. This state machine only works on driver/transceiver level (without IP communication). This

The Ethernet State Manager can be used for all domain applications always when the Ethernet protocol is used. The Ethernet BSW Stack can be used wherever high

The following items are not supported by the current version of this specification:

<span id="page-10-2"></span>is necessary to realize other communication protocols (e.g. IEEE 1722).

OA TC10 specification (see [\[19\]\)](#page-9-2) is supported)

**4.2 Applicability to car domains**

data rates are required.

<span id="page-10-1"></span>**4.1 Limitations**

supported.

11 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

<span id="page-11-0"></span>**5 Dependencies to other modules**

Ethernet Transceivers assigned to the Ethernet Networks.

have access to the error hook of the Default Error Tracer.

The BswM is notified by the EthSM when an internal state is reached.

<span id="page-11-1"></span>TcpIP uses the API of the EthSM to provide the TCPIP state.

TcpIp is called to request the TCPIP state (e.g. Online, Offline, On Hold, …).

For details refer to the chapter 5.1.6 "Code File Structure" in SWS\_BSWGeneral.

The BSW Scheduler calls the main functions of the EthSM, which are necessary for

The ComM requests network communication modes and is notified by the EthSM

The EthSM uses the API of the EthIf to initialize the Ethernet Communication Hardware and to control the operating modes of the Ethernet Controllers and

The Ethernet Interface uses the API of the EthSM to provide the transceiver link

In order to be able to report development errors, the Ethernet State Manager has to

In order to be able to report production errors the Ethernet State Manager has to

**AUTOSAR BSW Scheduler** 

**AUTOSAR Ethernet Interface**

**AUTOSAR Default Error Tracer** 

The EcuM initializes the EthSM.

**AUTOSAR Bsw Manager**

**ECU State Manager** 

**AUTOSAR TcpIp**

**5.1 File structure**

time configuration.

Remark:

<span id="page-11-2"></span>**5.1.1 Code file structure**

**AUTOSAR Diagnostic Event Manager** 

have access to the Diagnostic Event Manager.

state.

the cyclic processes of the EthSM.

**AUTOSAR Communication Manager**

when a communication mode is reached.

12 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

Actually the module EthSM doesn´t provide link time configuration and post-build

The EthSM needs to report development errors if development errors are enabled by

The EthSM implementation (EthSM.c) references the API of the EthIf. Therefore, it

configuration. Therefore, it includes the header file Det.h.⌋()

<span id="page-12-0"></span>The EthSM module shall include the ComM\_Bus\_SM.h header file. ⌋()

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

[SWS\_EthSM\_00008] ⌈

[SWS\_EthSM\_00010] ⌈

[SWS\_EthSM\_00013] ⌈

**5.1.2 Version Check**

includes the header file EthIf.h.⌋()

13 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

SWS\_EthSM\_00046, SWS\_EthSM\_00060

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00043

SWS\_EthSM\_00081

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00060

<span id="page-13-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall provide version and identification information

SRS\_BSW\_00005 Modules of the µC Abstraction Layer (MCAL)

SRS\_BSW\_00010 The memory consumption of all Basic SW

SRS\_BSW\_00101 The Basic Software Module shall be able to

SRS\_BSW\_00159 All modules of the AUTOSAR Basic Software

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic SW

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide a

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00168 SW components shall be tested by a function

SRS\_BSW\_00170 The AUTOSAR SW Components shall provide

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall not

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00314 All internal driver modules shall separate the

SRS\_BSW\_00318 Each AUTOSAR Basic Software Module file

the C file

keyword

routine

file

System, complex drivers or modules

defined in a common API in the Basis-SW

faults, signal qualities, driver demands

compiler and platform independent

initialization function

software layers

**Requirement Description Satisfied by**

may not have hard coded horizontal interfaces

Modules shall be documented for a defined configuration for all supported platforms.

initialize variables and hardware in a separate

shall support a tool based configuration

module shall be readable for human beings

microcontroller abstraction layer which provides a standardized interface to higher

routines shall be done by the Operating

information about their dependency from

define global data in their header files, but in

indicate all global data with read-only purposes by explicitly assigning the const

interrupt frame definition from the service

shall provide version numbers in the header

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic SWS\_EthSM\_00999

14 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00043

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00060

Software Modules shall be enumerated

functions that are running in interrupt context

according specific rules SRS\_BSW\_00325 The runtime of interrupt service routines and

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules shall avoid the duplication of code

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00333 For each callback function it shall be specified

SRS\_BSW\_00334 All Basic Software Modules shall provide an

SRS\_BSW\_00341 Module documentation shall contains all needed informations

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time

SRS\_BSW\_00347 A Naming seperation of different instances of BSW drivers shall be in place

SRS\_BSW\_00353 All integer type definitions of target and

SRS\_BSW\_00358 The return type of init() functions implemented

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

other than void if possible

SRS\_BSW\_00360 AUTOSAR Basic Software Modules callback

SRS\_BSW\_00361 All mappings of not standardized keywords of

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00371 The passing of function pointers as API

SRS\_BSW\_00373 The main processing function of each

SRS\_BSW\_00374 All Basic Software Modules shall provide a

readable module vendor identification

keyword header

Software Modules

via the API

organized in a single type header

configuration

be void

preferably in physical time unit

separate error and status information

XML file that contains the meta data

if it is called from interrupt context or not

SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_EthSM\_00999

configuration of Basic SW modules shall be

compiler specific scope shall be placed and

by AUTOSAR Basic Software Modules shall

callback functions shall avoid return types

compiler specific scope shall be placed and organized in a compiler specific type and

not return specific development error codes

parameter is forbidden for all AUTOSAR Basic

AUTOSAR Basic Software Module shall be named according the defined convention

functions are allowed to have parameters

shall be kept short

15 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00043

SWS\_EthSM\_00054, SWS\_EthSM\_00060, SWS\_EthSM\_00115, SWS\_EthSM\_00120

SWS\_EthSM\_00046

SWS\_EthSM\_00999

SWS\_EthSM\_00043

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00081

SWS\_EthSM\_00081

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SRS\_BSW\_00375 Basic Software Modules shall report wake-up

SRS\_BSW\_00377 A Basic Software Module can return a module

SRS\_BSW\_00395 The Basic Software Module specifications

SRS\_BSW\_00398 The link-time configuration is achieved on

SRS\_BSW\_00399 Parameter-sets shall be located in a separate

SRS\_BSW\_00400 Parameter shall be selected from multiple sets

SRS\_BSW\_00404 BSW Modules shall support post-build

SRS\_BSW\_00405 BSW Modules shall support multiple

SRS\_BSW\_00406 A static status variable denoting if a BSW

SRS\_BSW\_00407 Each BSW module shall provide a function to

SRS\_BSW\_00413 An index-based accessing of the instances of BSW modules shall be done

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00416 The sequence of modules to be initialized shall be configurable

SRS\_BSW\_00417 Software which is not part of the SW-C shall

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces shall

SRS\_BSW\_00424 BSW module main processing functions shall

SRS\_BSW\_00425 The BSW module description template shall

SRS\_BSW\_00426 BSW Modules shall ensure data consistency

SRS\_BSW\_00427 ISR functions shall be defined and

not be allowed to enter a wait state

conditions of schedulable objects

operational.

Template

modules

template

dedicated module implementation

shall list all configuration parameter

object code basis in the stage after compiling

of parameters after code has been loaded and

module is initialized shall be initialized with value 0 before any APIs of the BSW module is

read out the version information of a

configuration structure as single parameter

report error events only after the DEM is fully

be describable with the means of the SW-C

provide means to model the defined trigger

of data which is shared between BSW

documented in the BSW module description

segment and shall be loaded after the code

reasons

specific types

dependencies

started

called

configuration

configuration sets

and before linking

16 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00206, SWS\_EthSM\_00207, SWS\_EthSM\_00208, SWS\_EthSM\_00212

SWS\_EthSM\_00213, SWS\_EthSM\_00214, SWS\_EthSM\_00215, SWS\_EthSM\_91004

SRS\_BSW\_00428 A BSW module shall state if its main

specific order or sequence

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only allowed to

SRS\_BSW\_00437 Memory mapping shall provide the possibility

SRS\_BSW\_00438 Configuration data shall be defined in a

SRS\_Eth\_00158 The Ethernet state manager shall trigger

SRS\_Eth\_00159 The Ethernet state manager shall forward

mode has already been reached.

slaves to the responsible upper layer.

initialized during startup

write/transmit data path

BSW Scheduler

structure

processing function(s) has to be executed in a

SRS\_BSW\_00429 Access to OS is restricted SWS\_EthSM\_00999

processing functions for read/receive and

be called from task bodies provided by the

to define RAM segments which are not to be

requested modes for Ethernet hardware with wake-up capability even if the requested

sleep requests indicated by the maintained Ethernet hardware that act as communication

17 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>sections describe this in detail.

[SWS\_EthSM\_00014] ⌈

[SWS\_EthSM\_00015]⌈

[SWS\_EthSM\_00016]⌈

[SWS\_EthSM\_00017]⌈

[SWS\_EthSM\_00018]⌈

communication modes.⌋()

<span id="page-17-2"></span>assigned Ethernet peripherals.⌋()

An ECU can have different communication networks. Each network has to be identified with a unique network handle. The ComM requests communication modes from the networks. It knows by its configuration, which handle is assigned to what kind of network. In case of Ethernet, it uses the Ethernet state manager, which is responsible for the control flow abstraction of Ethernet networks. The following

The EthSM shall provide to the ComM an API, which can be used by the ComM to

Depending on the parameters handed over by this API, the EthSM shall execute a state transition of the related network mode state machine (refer to section 7.6). ⌋()

This transition shall translate the request into a respective API call to control the

The current communication mode of a network can be different from the requested mode. The EthSM has to provide the information on the current communication mode

The EthSM shall provide an API, which can be polled by the ComM to get the current

The EthSM shall use a call-back notification of ComM to notify ComM of a change in

**7.2 Output of current network communication modes** 

to the ComM by the two following kind of interfaces:

communication mode of an Ethernet network. ⌋()

**7.1 Translation of network communication mode requests** 

request communication modes of Ethernet networks.⌋()

18 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

<span id="page-18-0"></span>**7.3 Control of peripherals** 

Ethernet network (handle).

[SWS\_EthSM\_00022]⌈

[SWS\_EthSM\_00023]⌈

**7.4 Multiple networks**

<span id="page-18-3"></span>ComM channels exists.

Explanation:

<span id="page-18-4"></span>Note:

<span id="page-18-1"></span>**7.3.1 Ethernet Interface Controllers** 

<span id="page-18-2"></span>assigned Ethernet Interface Controllers.⌋()

VLAN´s on the same physical network.

**7.5 Background and Rationale**

connection (see description below).

Use Case: Use Ethernet in a tester connection

 The application deactivate the network The application recognize a timeout The link status of the network failed

Reasons for the deactivation of the Ethernet network could be: The tester deactivate via the separate hardware pin the network

Interface Controller modes of each Ethernet network. ⌋()

19 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

One Ethernet Interface Controllers and one ComM channel belong to one certain

Depending on the network mode state machine, the EthSM shall control the Ethernet

The EthSM shall use the API of the EthIf to control the operating modes of the

The Ethernet State Manager shall be able to handle separate networks. This concerns separate physical networks (see also chapter [7.3\)](#page-18-0) and also separate

In both cases, the separation is done by separate handles per physical or virtual network. VLANs appear on higher layers (ComM) as separate networks. E.g.: If there is one physical Ethernet Interface Controller and two VLANs assigned to it, two

The application is responsible to recognize if the Ethernet network is needed or not.

One possible use case could be the usage of the Ethernet network in a tester

For example, the detection could takes place over a separate hardware pin of the ECU. In this case, the activation of the hardware pin and therefore the activation of the Ethernet network can only realized through the offboard-diagnostic tester.

The Ethernet network is requested by the application to wake-up or shutdown. The applicaction either need to communicate or do not need to communicate on the Ethernet network. Therefore, the EthSM statemashine has to provide the corresponding main states ETHSM\_FULL\_COMMUNICATION and ETHSM\_NO\_COMMUNICATION, but no other states, e.g.

If FULL\_COMMUNICATION is requested the Ethernet Interface Controller is set to the state ACTIVE. To reach FULL\_COMMUNICATION it is also necessary to get an ACTIVE link state (Ethernet cable is connected) and an ONLINE TcpIP state (IP communication is available). The link state will be detected by the Ethernet Transceiver module and will be communicated by the Ethernet Interface. The TcpIP

If the ComM request NO\_COMMUNICATION the Ethernet Interface Controller is set

The Ethernet network has to be wake up by the application and it´s either on (FULL\_COMMUNICATION) or off (NO\_COMMUNICATION). So there is no need for

The EthSM shall implement for each configured network handle one network mode

The EthSM statemachine shall consist of 2 main states:

The ETHSM\_FULL\_COMMUNICATION shall have 3 sub-states: ETHSM\_STATE\_OFFLINE, ETHSM\_STATE\_WAIT\_TRCVLINK and

The ETHSM\_NO\_COMMUNICATION shall have 3 sub-states: ETHSM\_STATE\_ONLINE, ETHSM\_STATE\_ONHOLD and

ETHSM\_FULL\_COMMUNICATION and ETHSM\_NO\_COMMUNICATION.⌋()

state will be detected and communicated by the TcpIp module.⌋()

ETHSM\_SILENT\_COMMUNICATION.

[SWS\_EthSM\_00085] OBSOLETE ⌈

[SWS\_EthSM\_00086] OBSOLETE ⌈

[SWS\_EthSM\_00087] OBSOLETE ⌈

**7.6 Network mode state machine**

<span id="page-19-1"></span>state machine (EthSM statemachine).⌋()

[SWS\_EthSM\_00203] DRAFT ⌈

[SWS\_EthSM\_00204] DRAFT ⌈

[SWS\_EthSM\_00205] DRAFT ⌈

[SWS\_EthSM\_00038] ⌈

ETHSM\_STATE\_WAIT\_ONLINE.⌋()

ETHSM\_STATE\_WAIT\_OFFLINE.⌋()

<span id="page-19-0"></span>other states e.g. like SILENT\_COMMUNICATION.⌋()

to the state DOWN.⌋()

[SWS\_EthSM\_00024]⌈

20 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

If ComM calls the EthSM to request a certain communication mode for a certain Ethernet network, the EthSM shall map the requested communication mode to the

- If communication mode COMM\_FULL\_COMMUNICATION or COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST is requested, then the EthSM shall request internally the state ETHSM\_FULL\_COMMUNICATION for the corresponding EthSM

- If communication mode COMM\_NO\_COMMUNICATION is requested, then EthSM shall request internally the state ETHSM\_NO\_COMMUNICATION for

The following points give an overview, on how the EthSM statemachine generally

cable is connected) via EthSM\_TrcvLinkStateChg

to be fulfilled to transit to ETHSM\_FULL\_COMMUNICATION:

cable is connected) via EthSM\_TrcvLinkStateChg

corresponding Ethernet Interface Controller.

1. If communication mode COMM\_FULL\_COMMUNICATION is requested for a certain Ethernet network and the corresponding EthSM statemachine is in state ETHSM\_NO\_COMMUNICATION, then at least the following preconditions has to be fulfilled to transit to

o Request ETH\_MODE\_ACTIVE for the corresponding Ethernet Interface

o The corresponding Ethernet hardware has indicated ETHTRCV\_LINK\_STATE\_ACTIVE (active link state, thus, Ethernet

o The corresponding TcpIpCtrl has indicated TCPIP\_STATE\_ONLINE (IP

o Request ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST for the

o The corresponding Ethernet hardware has indicated ETHTRCV\_LINK\_STATE\_ACTIVE (active link state, thus, Ethernet

o The corresponding TcpIpCtrl has indicated TCPIP\_STATE\_ONLINE (IP

o The corresponding TcpIpCtrl has indicated TCPIP\_STATE\_OFFLINE ⌋()

communication is available) via EthSM\_TcpIpModeIndication 3. If the ComM request COMM\_NO\_COMMUNICATION and the corresponding EthSM state machine is in state ETHSM\_FULL\_COMMUNICATION, then the following preconditions shall be fulfilled to transist to

o EthSM shall request ETH\_MODE\_DOWN for the corresponding

<span id="page-20-0"></span>4. If communication mode COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST is requested

communication is available) via EthSM\_TcpIpModeIndication 2. If communication mode COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST is requested for a certain Ethernet network, EthSMWakeupSleepOnDatalineEnabled is set to TRUE and the corresponding EthSM statemachine is in state ETHSM\_NO\_COMMUNICATION, then at least the following preconditions has

corresponding EthSM state machine main state:

the corresponding EthSM statemachine

react on requested communication modes:

Controller.

ETHSM\_FULL\_COMMUNICATION:

ETHSM\_NO\_COMMUNICATION:

Ethernet Interface Controller

statemachine

⌋()

21 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

for a certain Ethernet network, EthSMWakeupSleepOnDatalineEnabled is set to TRUE and the corresponding EthSM statemachine is in state ETHSM\_FULL\_COMMUNICATION, then the EthSM shall request ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST for the corresponding Ethernet Interface Controller, even though the current state is

The re-trigger of the Ethernet Interface Controller described in point [4.](#page-20-0) in the section above is used to request the lower layer to trigger a wake-up on the network. This could be used for example for Ethernet hardware which is compliant with OA TC10

The internal states are shown in [Figure 7-1.](#page-21-0) Details are described in the following sub chapters. An overview of the internal states are described in [\[SWS\\_EthSM\\_00041\].](#page-34-4)

ETHSM\_NO\_COMMUNICATION

ETHSM\_STATE\_WAIT\_TRCVLINK ETHSM\_STATE\_OFFLINE

EthSM\_RequestComMode(COMM\_FULL\_COMMUNICATION) /EthIf\_SetControllerMode(ETH\_MODE\_ACTIVE) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_TRCVLINK)

EthSM\_RequestComMode(COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST) /EthIf\_SetControllerMode(ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_TRCVLINK)

> EthSM\_RequestComMode(COMM\_NO\_COMMUNICATION) /EthIf\_SetControllerMode(ETH\_MODE\_DOWN) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_OFFLINE)

> > ETHSM\_FULL\_COMMUNICATION

EthSM\_TcpIpModeIndication(TCPIP\_STATE\_OFFLINE) /BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_TRCVLINK) ComM\_BusSM\_ModeIndication(COMM\_NO\_COMMUNICATION)

> EthSM\_RequestComMode(COMM\_NO\_COMMUNICATION) /TcpIp\_RequestComMode(TCPIP\_STATE\_OFFLINE) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_OFFLINE)

/EthIf\_SetControllerMode(ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_ONLINE)

EthSM\_RequestComMode(COMM\_FULL\_COMMUNICATION) /BswM\_EthSM\_CurrentState(ETHSM\_STATE\_ONLINE)

ETHSM\_STATE\_ONHOLD

EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_DOWN) /TcpIp\_RequestComMode(TCPIP\_STATE\_ONHOLD) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_ONHOLD)

EthSM\_RequestComMode(COMM\_NO\_COMMUNICATION) /TcpIp\_RequestComMode(TCPIP\_STATE\_OFFLINE) EthIf\_SetControllerMode(ETH\_MODE\_DOWN) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_OFFLINE)

> EthSM\_RequestComMode(COMM\_NO\_COMMUNICATION) /TcpIp\_RequestComMode(TCPIP\_STATE\_OFFLINE) EthIf\_SetControllerMode(ETH\_MODE\_DOWN) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_OFFLINE) ComM\_BusSM\_ModeIndication(COMM\_NO\_COMMUNICATION)

> > a

ETHSM\_FULL\_COMMUNICATION

ETHSM\_STATE\_WAIT\_ONLINE

ETHSM\_STATE\_ONLINE

EthSM\_TcpIpModeIndication(TCPIP\_STATE\_ONLINE) /BswM\_EthSM\_CurrentState(ETHSM\_STATE\_ONLINE) ComM\_BusSM\_ModeIndication(COMM\_FULL\_COMMUNICATION)

EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_ACTIVE) /TcpIp\_RequestComMode(TCPIP\_STATE\_ONLINE) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_ONLINE)

<sup>a</sup> EthSM\_RequestComMode(COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST)

EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_ACTIVE) /TcpIp\_RequestComMode(TCPIP\_STATE\_ONLINE) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_ONLINE)

- trigger: EthSM\_RequestComMode(COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST)

<span id="page-21-0"></span>- effect: EthIf\_SetControllerMode(ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST)

self transition a:

- guard: EthSMWakeupSleepOnDataLine == TRUE

EthSM\_TcpIpModeIndication(TCPIP\_STATE\_OFFLINE) /BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_ONLINE) ComM\_BusSM\_ModeIndication(COMM\_NO\_COMMUNICATION)

a

EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_DOWN) /TcpIp\_RequestComMode(TCPIP\_STATE\_OFFLINE) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_TRCVLINK)

a

(see [19])

22 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

**Figure 7-1: Network mode state machine of the EthSM**

AUTOSAR CP R20-11

Initial

EthSM\_Init()

ETHSM\_STATE\_WAIT\_OFFLINE

EthSM\_TcpIpModeIndication(TCPIP\_STATE\_OFFLINE) /EthIf\_SetControllerMode(ETH\_MODE\_DOWN) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_OFFLINE) ComM\_BusSM\_ModeIndication(COMM\_NO\_COMMUNICATION)

[Table 1](#page-22-1) shows the expected state of the EthSM sub state, the state of the affected Ethernet hardware and the IP assignment, according to the requested

> **Controller state**

No Com ETHSM\_STATE\_OFFLINE DOWN DOWN DOWN OFFLINE

No Com ETHSM\_STATE\_WAIT\_TRCVLINK ACTIVE ACTIVE DOWN OFFLINE

No Com ETHSM\_STATE\_WAIT\_ONLINE ACTIVE ACTIVE ACTIVE OFFLINE

Full Com ETHSM\_STATE\_ONLINE ACTIVE ACTIVE ACTIVE ONLINE

Full Com ETHSM\_STATE\_ONHOLD ACTIVE ACTIVE DOWN ONLINE

Full Com ETHSM\_STATE\_WAIT\_OFFLINE ACTIVE ACTIVE ACTIVE ONLINE

<span id="page-22-1"></span>**Table 1 EthSM sub states and the excepted states of the according Ethernet hardware and the** 

The following preconditions have to be fulfilled to transit to

The first step is set the Ethernet controller to ETH\_MODE\_ACTIVE. After this is done, the Ethernet State Manager is in the sub state ETHSM\_STATE\_WAIT\_TRCVLINK. In this sub state the state manager has to wait for the monitored link state information of the Ethernet transceiver. After the link state is set to ETHTRCV\_MODE\_ACTIVE, the Ethernet State Manager transit to sub state ETHSM\_STATE\_WAIT\_ONLINE. In this sub state the Ethernet state manager has to wait for the monitored TcpIp stateinformation of the TcpIp module. After the TcpIp module indicate TCPIP\_STATE\_ONLINE (= IP communication is available), the Ethernet State Manager transit to main state ETHSM\_ FULL\_COMMUNICATION

Ethernet Interface Controller and transceiver are active

**Transceiver state**

communication mode of the ComM.

ETHSM\_FULL\_COMMUNICATION:

The transceiver link state is active

<span id="page-22-0"></span>and sub state ETHSM\_STATE\_ONLINE.

**7.6.1 Initial transition** 

<span id="page-22-2"></span>[SWS\_EthSM\_00025] ⌈

An active IP communication is available

**Mode EthSM sub state**

**Requested ComM**

**IP assignment**

23 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

AUTOSAR CP R20-11

**Transceiver link state**

**TcpIpCtrl state**

After the initialization of the EthSM the state machine shall have a transition to

Note: The initialization of the EthSM causes no further transactions in other modules.

In the state ETHSM\_STATE\_OFFLINE the state machine shall have a transition to ETHSM\_STATE\_WAIT\_TRCVLINK, if ComM requests COMM\_FULL\_COMMUNICATION or COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST for the

The transition from ETHSM\_STATE\_OFFLINE to ETHSM\_STATE\_WAIT\_TRCVLINK shall set the controller mode according to the

- If ComM requested COMM\_FULL\_COMMUNICATION, then the controller mode of the corresponding EthIfCtrl shall be requested with

- If ComM requested COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST, then the controller mode of corresponding EthIfCtrl shall be requested with

ETHSM\_STATE\_OFFLINE.⌋()

[SWS\_EthSM\_00026] ⌈

[SWS\_EthSM\_00088] ⌈

⌋()

corresponding network handle.⌋()

requested ComM communication mode:

ETH\_MODE\_ACTIVE

[SWS\_EthSM\_00097] OBSOLETE ⌈

[SWS\_EthSM\_00206] DRAFT ⌈

state ETHSM\_STATE\_WAIT\_TRCVLINK.⌋()

<span id="page-23-0"></span>So no separate sequence diagram is needed.

**7.6.2 Behaviour in sub-state ETHSM\_STATE\_OFFLINE**

**7.6.2.1 Transition from sub-state OFFLINE to WAIT\_TRCVLINK**

Note: The transition is shown as sequence diagram in [Figure 9-1.](#page-47-1)

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST

<span id="page-23-1"></span>**7.6.3 Behavior in sub-state ETHSM\_STATE\_WAIT\_TRCVLINK**

24 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.⌋(SRS\_Eth\_00158)

After the successful transition from ETHSM\_STATE\_OFFLINE to ETHSM\_STATE\_WAIT\_TRCVLINK the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal

If EthSMWakeupSleepOnDatalineEnabled is set to TRUE and the EthSM statmachine is in state ETHSM\_STATE\_WAIT\_TRCVLINK, and ComM request now COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST, then EthSM shall request the corresponding EthIfCtrl with

**7.6.3.1 Transition from sub-state WAIT\_TRCVLINK to WAIT\_OFFLINE**

COMM\_NO\_COMMUNICATION for the corresponding network handle.⌋()

**7.6.3.2 Transition from sub-state WAIT\_TRCVLINK to WAIT\_ONLINE**

ETHTRCV\_LINK\_STATE\_ACTIVE for the corresponding network handle.⌋()

Note: The transition is shown as sequence diagram in [Figure 9-1.](#page-47-1)

<span id="page-24-0"></span>**7.6.4 Behaviour in sub-state ETHSM\_STATE\_WAIT\_ONLINE**

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.⌋(SRS\_Eth\_00158)

**7.6.4.1 Transition from sub-state WAIT\_ONLINE to WAIT\_TRCVLINK**

TCPIP\_STATE\_ONLINE from the TcpIp module.⌋()

In the state ETHSM\_STATE\_WAIT\_TRCVLINK the state machine shall have a transition to ETHSM\_STATE\_OFFLINE, if the ComM requests

The transition from ETHSM\_STATE\_WAIT\_TRCVLINK to ETHSM\_STATE\_OFFLINE shall set the controller mode to ETH\_MODE\_DOWN. ⌋()

After the successful transition from ETHSM\_STATE\_WAIT\_TRCVLINK to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

In the state ETHSM\_STATE\_WAIT\_TRCVLINK the state machine shall have a transition to ETHSM\_STATE\_WAIT\_ONLINE, if the Ethernet Interface reports

The transition from ETHSM\_STATE\_WAIT\_TRCVLINK to ETHSM\_STATE\_WAIT\_ONLINE shall request the TcpIp state

If EthSMWakeupSleepOnDatalineEnabled is set to TRUE and EthSM is in state ETHSM\_STATE\_WAIT\_ONLINE and ComM requests now COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST, then EthSM shall request the corresponding EthIfCtrl with

[SWS\_EthSM\_00127] ⌈

[SWS\_EthSM\_00128] ⌈

[SWS\_EthSM\_00130] OBSOLETE ⌈

ETHSM\_STATE\_OFFLINE.⌋()

[SWS\_EthSM\_00132] ⌈

[SWS\_EthSM\_00133] ⌈

[SWS\_EthSM\_00207] DRAFT ⌈

[SWS\_EthSM\_00134] OBSOLETE ⌈

25 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

After the successful transition from ETHSM\_STATE\_WAIT\_TRCVLINK to ETHSM\_STATE\_WAIT\_ONLINE the Ethernet State Manager shall call the callback

function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

In the state ETHSM\_STATE\_WAIT\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_WAIT\_TRCVLINK, if the Ethernet interface reports

The transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_WAIT\_TRCVLINK shall request the TcpIp state

After the successful transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_WAIT\_TRCVLINK the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal

In the state ETHSM\_STATE\_WAIT\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_OFFLINE, if the ComM requests

The transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_OFFLINE

The transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_OFFLINE shall request the TcpIp state TCPIP\_STATE\_OFFLINE from the TcpIp module.⌋()

After the successful transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

ETHTRCV\_LINK\_STATE\_DOWN for the corresponding network handle.⌋()

ETHSM\_STATE\_WAIT\_ONLINE.⌋()

[SWS\_EthSM\_00138] OBSOLETE ⌈

state ETHSM\_STATE\_WAIT\_TRCVLINK.⌋()

sets the controller mode to ETH\_MODE\_DOWN. ⌋()

TCPIP\_STATE\_OFFLINE from the TcpIp module.⌋()

**7.6.4.2 Transition from sub-state WAIT\_ONLINE to OFFLINE**

**7.6.4.3 Transition from sub-state WAIT\_ONLINE and ONLINE**

TCPIP\_STATE\_ONLINE for the corresponding network handle.⌋()

COMM\_NO\_COMMUNICATION for the corresponding network handle.⌋()

[SWS\_EthSM\_00136] ⌈

[SWS\_EthSM\_00137] ⌈

[SWS\_EthSM\_00140] ⌈

[SWS\_EthSM\_00141] ⌈

[SWS\_EthSM\_00143] ⌈

[SWS\_EthSM\_00144] OBSOLETE ⌈

ETHSM\_STATE\_OFFLINE.⌋()

[SWS\_EthSM\_00146] ⌈

26 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

In the state ETHSM\_STATE\_WAIT\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_ONLINE, if the TcpIp modul reports

Note: The transition is shown as sequence diagram in [Figure 9-1.](#page-47-1)

After the successful transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_ONLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

After the successful transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_ONLINE the Ethernet State Manager shall set the main state to ETHSM\_FULL\_COMMUNICATION and call the callback function ComM\_BusSM\_ModeIndication of the ComM with communication mode

⌈If the EthSM statmachine is in state ETHSM\_STATE\_ONLINE, EthSMWakeupSleepOnDatalineEnabled is set to TRUE and ComM request COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST, then the controller mode of the corresponding EthIfCtrl shall be requested with

In the state ETHSM\_STATE\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_WAIT\_ONLINE, if the TcpIp modul reports

After the successful transition from ETHSM\_STATE\_ONLINE to ETHSM\_STATE\_WAIT\_ONLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

After the successful transition from ETHSM\_STATE\_ONLINE to ETHSM\_STATE\_WAIT\_ONLINE the Ethernet State Manager shall set the main state to ETHSM\_NO\_COMMUNICATION and call the callback function ComM\_BusSM\_ModeIndication of the ComM with communication mode

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.⌋(SRS\_Eth\_00158)

**7.6.5.1 Transition from sub-state ONLINE to WAIT\_ONLINE**

TCPIP\_STATE\_OFFLINE for the corresponding network handle.⌋()

**7.6.5.2 Transition from sub-state ONLINE to WAIT\_OFFLINE**

[SWS\_EthSM\_00148] OBSOLETE ⌈

COMM\_FULL\_COMMUNICATION.⌋()

[SWS\_EthSM\_00208] DRAFT ⌈

[SWS\_EthSM\_00151] ⌈

[SWS\_EthSM\_00154] ⌈

[SWS\_EthSM\_00155] ⌈

[SWS\_EthSM\_00152] OBSOLETE ⌈

ETHSM\_STATE\_WAIT\_ONLINE.⌋()

COMM\_NO\_COMMUNICATION.⌋()

<span id="page-26-0"></span>**7.6.5 Behaviour in sub-state ETHSM\_STATE\_ONLINE**

ETHSM\_STATE\_ONLINE.⌋()

[SWS\_EthSM\_00150]⌈

27 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

In the state ETHSM\_STATE\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_WAIT\_OFFLINE, if the ComM requests

After entering the state ETHSM\_STATE\_WAIT\_OFFLINE, the API

After the successful transition from ETHSM\_STATE\_ONLINE to ETHSM\_STATE\_WAIT\_OFFLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

In the state ETHSM\_STATE\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_ONHOLD, if the Ethernet Interface reports

The transition from ETHSM\_STATE\_ONLINE to ETHSM\_STATE\_ONHOLD shall

If the optional configuration parameter ETHSM\_E\_LINK\_DOWN exists, ETHSM\_E\_LINK\_DOWN with EventStatus DEM\_EVENT\_STATUS\_FAILED shall be

ETHTRCV\_LINK\_STATE\_DOWN for the corresponding network handle. ⌋()

request the TcpIp state TCPIP\_STATE\_ONHOLD from the TcpIp module.⌋()

reported to the DEM module when switching from ETHSM\_STATE\_ONLINE to

Note: The transition is shown as sequence diagram in [Figure 9-3.](#page-49-0)

**7.6.6 Behaviour in sub-state ETHSM\_WAIT\_OFFLINE**

shall set the controller mode to ETH\_MODE\_DOWN.⌋()

**7.6.6.1 Transition from sub-state WAIT\_OFFLINE to OFFLINE**

TCPIP\_STATE\_OFFLINE for the corresponding network handle.⌋()

COMM\_NO\_COMMUNICATION for the corresponding network handle.⌋()

TcpIp\_RequestComMode shall be called with TCPIP\_STATE\_OFFLINE. ⌋()

Note: The transition is shown as sequence diagram in [Figure 9-2.](#page-48-0)

**7.6.5.3 Transition from sub-state ONLINE to ONHOLD**

[SWS\_EthSM\_00157] ⌈

[SWS\_EthSM\_00166] ⌈

[SWS\_EthSM\_00167] ⌈

[SWS\_EthSM\_00188]⌈

[SWS\_EthSM\_00160] ⌈

[SWS\_EthSM\_00161] ⌈

<span id="page-27-0"></span>ETHSM\_STATE\_ONHOLD.⌋()

[SWS\_EthSM\_00158] OBSOLETE ⌈

ETHSM\_STATE\_WAIT\_OFFLINE.⌋()

28 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

The transition from ETHSM\_STATE\_WAIT\_OFFLINE to ETHSM\_STATE\_OFFLINE

In the state ETHSM\_STATE\_WAIT\_OFFLINE the state machine shall have a transition to ETHSM\_STATE\_OFFLINE, if the TcpIp modul reports

29 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

After the successful transition from ETHSM\_STATE\_WAIT\_OFFLINE to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

After the successful transition from ETHSM\_STATE\_WAIT\_OFFLINE to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall set the main state to ETHSM\_NO\_COMMUNICATION and call the callback function ComM\_BusSM\_ModeIndication of the ComM with communication mode

After the successful transition from ETHSM\_STATE\_ONLINE to ETHSM\_STATE\_ONHOLD the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

In the state ETHSM\_STATE\_WAIT\_OFFLINE the state machine shall have a transition to ETHSM\_STATE\_ONLINE, if ComM requests COMM\_FULL\_COMMUNICATION or COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST for the

The transition from ETHSM\_STATE\_WAIT\_OFFLINE to ETHSM\_STATE\_ONLINE shall set the controller mode to ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, if ComM requested the EthSM statemachine with

The transition from ETHSM\_STATE\_WAIT\_OFFLINE to ETHSM\_STATE\_WAIT\_ONLINE shall request the TcpIp state

**7.6.6.2 Transistion from sub-state WAIT\_OFFLINE to ONLINE**

Note: The transition is shown as sequence diagram in [Figure 9-2.](#page-48-0)

COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST.⌋()

<span id="page-28-0"></span>TCPIP\_STATE\_ONLINE from the TcpIp module.⌋()

**7.6.7 Behaviour in sub-state ETHSM\_STATE\_ONHOLD**

[SWS\_EthSM\_00163] OBSLETE ⌈

ETHSM\_STATE\_OFFLINE.⌋()

COMM\_NO\_COMMUNICATION.⌋()

[SWS\_EthSM\_00168] OBSOLETE ⌈

ETHSM\_STATE\_ONHOLD.⌋()

[SWS\_EthSM\_00209] DRAFT ⌈

corresponding network handle.⌋()

[SWS\_EthSM\_00210] DRAFT ⌈

[SWS\_EthSM\_00211] DRAFT ⌈

[SWS\_EthSM\_00212] DRAFT ⌈

[SWS\_EthSM\_00165] ⌈

If the EthSM statmachine is in state ETHSM\_STATE\_ONHOLD, EthSMWakeupSleepOnDatalineEnabled is set to TRUE and ComM request COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST, then the controller mode of the corresponding EthIfCtrl shall be requested with

In the state ETHSM\_STATE\_ONHOLD the state machine shall have a transition to ETHSM\_STATE\_ONLINE, if the Ethernet interface reports

The transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_ONLINE shall

After the successful transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_ONLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

If the optional configuration parameter ETHSM\_E\_LINK\_DOWN exists, ETHSM\_E\_LINK\_DOWN with EventStatus DEM\_EVENT\_STATUS\_PASSED shall be reported to the DEM module when switching from ETHSM\_STATE\_ONHOLD to

In the state ETHSM\_STATE\_ONHOLD the state machine shall have a transition to ETHSM\_STATE\_WAIT\_TRCVLINK, if the TcpIp modul reports

After the successful transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_WAIT\_TRCVLINK the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal

**7.6.7.2 Transition from sub-state ONHOLD to WAIT\_TRCVLINK**

TCPIP\_STATE\_OFFLINE for the corresponding network handle.⌋()

Note: The transition is shown as sequence diagram in [Figure 9-3.](#page-49-0)

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.⌋(SRS\_Eth\_00158)

ETHTRCV\_LINK\_STATE\_ACTIVE for the corresponding network handle.⌋()

request the TcpIp state TCPIP\_STATE\_ONLINE from the TcpIp module.⌋()

**7.6.7.1 Transistion from ONHOLD to ONLINE**

[SWS\_EthSM\_00170] ⌈

[SWS\_EthSM\_00171] ⌈

[SWS\_EthSM\_00172] OBSOLETE ⌈

ETHSM\_STATE\_ONLINE.⌋()

ETHSM\_STATE\_ONLINE.⌋()

[SWS\_EthSM\_00175] OBSOLETE ⌈

state ETHSM\_STATE\_WAIT\_TRCVLINK.⌋()

[SWS\_EthSM\_00196]⌈

[SWS\_EthSM\_00174] ⌈

[SWS\_EthSM\_00177] ⌈

30 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

After the successful transition from ETHSM\_STATE\_ONHOLD to E ETHSM\_STATE\_WAIT\_TRCVLINK the Ethernet State Manager shall set the main

state to ETHSM\_NO\_COMMUNICATION and call the callback function ComM\_BusSM\_ModeIndication of the ComM with communication mode

In the state ETHSM\_STATE\_ONHOLD the state machine shall have a transition to ETHSM\_STATE\_OFFLINE, if the ComM requests COMM\_NO\_COMMUNICATION

The transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_OFFLINE shall

The transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_OFFLINE shall

After the successful transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

After the successful transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall set the main state to ETHSM\_NO\_COMMUNICATION and call the callback function ComM\_BusSM\_ModeIndication of the ComM with communication mode

Evertime the EthSM statemachine enters a sub-state, the EthSM shall report the entered sub-state towards the BswM by calling BswM\_EthSM\_CurrentState(<entered sub-state>) (e.g. when entering sub-state ETHSM\_STATE\_ONLINE, EthSM shall call BswM\_EthSM\_CurrentState(ETHSM\_STATE\_ONLINE). The transistion to ETHSM\_STATE\_OFFLINE after initialization (see [\[SWS\\_EthSM\\_00025\]](#page-22-2)) shall not be

request the TcpIp state TCPIP\_STATE\_OFFLINE from the TcpIp module.⌋()

COMM\_NO\_COMMUNICATION.⌋()

for the corresponding network handle.⌋()

[SWS\_EthSM\_00182] OBSOLETE ⌈

<span id="page-30-0"></span>COMM\_NO\_COMMUNICATION.⌋()

**7.6.8 Information about state transitions**

ETHSM\_STATE\_OFFLINE.⌋()

[SWS\_EthSM\_00184]⌈

[SWS\_EthSM\_00083] ⌈

[\[SWS\\_EthSM\\_00041\]\)](#page-34-4)

reported towards the BswM.⌋()

set the controller mode to ETH\_MODE\_DOWN. ⌋()

[SWS\_EthSM\_00178] ⌈

[SWS\_EthSM\_00179] ⌈

[SWS\_EthSM\_00181]⌈

**7.6.7.3 Transition from sub-state ONHOLD to OFFLINE**

31 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

Note: The BswM need the information about the EthSM internal states (see

Note: The ComM needs the information about the communication states, e.g. COMM\_FULL\_COMMUNICATION or COMM\_NO\_COMMUNICATION. The calls

A commercial off the shelf stack (COTS) shall be useable. The commercial stack is useable without adaptation (Variant 1 in [Figure 7-2\)](#page-31-2). However, the Ethernet State Manager is not able to control the Ethernet Interface Controller and Ethernet transceiver in this case. The commercial stack may be adapted for usage with the Ethernet Interface. In this case, the Ethernet State Manager is able to control both

**Socket Adapter**

**Adapted COTS Stack**

> **Ethernet Interface**

**Ethernet Driver**

Ethernet Interface Controller and Ethernet transceiver (Variant 2 in [Figure 7-2\)](#page-31-2).

<span id="page-31-0"></span>towards the ComM are specified explicitely within the sub-states.

**7.7 Commercial Off The Shelf stack usage**

**Variant 1 Variant 2**

**Socket Adapter**

**COTS Stack**

**COTS Driver**

<span id="page-31-2"></span>[SWS\_EthSM\_00078]⌈

<span id="page-31-1"></span>the return value E\_OK.⌋()

**7.8 Error classification**

may occur in BSW modules.

32 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

**Figure 7-2: BSW stack architecture variants**

Ethernet physical medium

It is possible to set the Ethernet State Manager in a dummy mode (see chapter [10](#page-50-0) configuration specification). In this mode, the Ethernet State Manager doesn't support the API to the Ethernet interface. The API to the ComM is available but the functionality is deactivated. The function calls from the ComM will be answered with

AUTOSAR CP R20-11

**Non-AUTOSAR component**

**AUTOSAR component**

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value*

Invalid communication mode requested ETHSM\_E\_INVALID\_NETWORK\_MODE 0x01

EthSM module was not initialized ETHSM\_E\_UNINIT 0x02

Invalid pointer in parameter list ETHSM\_E\_PARAM\_POINTER 0x03

Invalid parameter in parameter list ETHSM\_E\_INVALID\_NETWORK\_HANDLE 0x04

Invalid TcpIp state ETHSM\_E\_INVALID\_TCP\_IP\_MODE 0x05

Invalid parameter in parameter list ETHSM\_E\_PARAM\_CONTROLLER 0x07

<span id="page-32-0"></span>the respective subsections below.

**7.8.1 Development Errors**

**[SWS\_EthSM\_00200]**⌈

**7.8.2 Runtime Errors**

**7.8.3 Transient Faults**

<span id="page-32-2"></span>There are no runtime rrrors

<span id="page-32-3"></span>There are no transient faults.

**7.8.4 Production Errors**

*Error Name:* ETHSM\_E\_LINK\_DOWN *Short Description:* Link down detection

*Time Required:* PRE\_FAIL: Immediately

[SWS\_EthSM\_00202]⌈

*Recommended DTC:* N/A

*Secondary Parameters:* None

*MIL illumniation:* N/A

*Monitor Frequency* Continuous

*Detection Criteria:*

<span id="page-32-1"></span>⌋()

33 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

*Long Description:* It shall be reported when the transceiver switches to "down" while

of communication request

WN)

VE)

PASS: Configuration dependent

communication has already been established and is requested because

FAIL During transition from ETHSM\_STATE\_ONLINE to

PASS During transition from ETHSM\_STATE\_ONHOLD to

ETHSM\_STATE\_ONHOLD, which is triggered by EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_DO

ETHSM\_STATE\_ONLINE, which is triggered by EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_ACTI

⌋()

<span id="page-33-0"></span>**7.8.5 Extended Production Errors**

There are no extended production errors.

34 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

<span id="page-34-0"></span>**8 API specification**

*Module Header File Imported Type*

Eth Eth\_GeneralTypes.h Eth\_ModeType

TcpIp TcpIp.h TcpIp\_StateType

OFFLINE -- EthSM is initialized in this state.

EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType

ComM Rte\_ComM\_Type.h ComM\_ModeType

ComStack\_Types ComStack\_Types.h NetworkHandleType

Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

ComM requests COMM\_FULL\_COMMUNICATION in this state. Controller will be set to ACTIVE. EthSM waits for

IP communication is available ComM state COMM\_FULL\_

EthSM lost active transceiver link state, TcpIP state is still

Transceiver link state is ACTIVE EthSM waits for IP

Rte\_Dem\_Type.h Dem\_EventStatusType

<span id="page-34-1"></span>**8.1 Imported types**

**[SWS\_EthSM\_91001]**⌈

**8.2 Type definitions**

<span id="page-34-4"></span>**[SWS\_EthSM\_00041]**⌈

*Kind* Enumeration

<span id="page-34-3"></span>**8.2.1 EthSM\_NetworkModeStateType**

*Name* EthSM\_NetworkModeStateType

ETHSM\_STATE\_

ETHSM\_STATE\_ WAIT\_TRCVLINK --

ETHSM\_STATE\_ WAIT\_ONLINE --

ETHSM\_STATE\_ ONLINE --

ETHSM\_STATE\_ ONHOLD --

Dem

Std

<span id="page-34-2"></span>⌋()

*Range*

35 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

ONLINE)

transceiver link state (ACTIVE).

COMMUNICATION is reached

communication (TcpIP state = ONLINE)

ComM requests COMM\_NO\_COMMUNICATION in this

ETHSM\_STATE\_ WAIT\_OFFLINE --

*Available* 

⌋()

*via* EthSM.h

state.

*Description* This type shall define the states of the network mode state machine.

36 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

37 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

Std\_VersionInfoType\* versioninfo

<span id="page-36-2"></span>⌋(SRS\_BSW\_00405, SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

void EthSM\_GetVersionInfo (

<span id="page-36-0"></span>**8.3 Function definitions**

<span id="page-36-1"></span>asynchronous/synchronous behaviour.

*Service Name* EthSM\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x07

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* EthSM.h

*Service Name* EthSM\_GetVersionInfo

)

**8.3.2 EthSM\_GetVersionInfo**

**[SWS\_EthSM\_00046]**⌈

*Service ID [hex]* 0x02

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

Note:

*Syntax*

**8.3.1 EthSM\_Init**

**[SWS\_EthSM\_00043]**⌈

This is a list of functions provided for upper layer modules.

Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the

void EthSM\_Init (

void

)

*Description* This function initialize the EthSM.

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* EthSM.h

<span id="page-37-0"></span>⌋(SRS\_BSW\_00407, SRS\_BSW\_00003)

*Service Name* EthSM\_RequestComMode

)

**8.3.3 EthSM\_RequestComMode**

**[SWS\_EthSM\_00050]**⌈

*Service ID [hex]* 0x05

*(inout)* None

*Parameters (out)* None

*Available via* EthSM.h

[SWS\_EthSM\_00051] ⌈

*Parameters (in)*

*Parameters* 

⌋()

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters (out)* versioninfo Pointer where to put out the version information.

Std\_ReturnType EthSM\_RequestComMode ( NetworkHandleType NetworkHandle,

ComM\_Mode Requested communication mode

*Description* Handles the communication mode and sets the Ethernet network active or

NetworkHandle Handle of destinated communication network for request

E\_NOT\_OK: Service denied

ComM\_ModeType ComM\_Mode

*Return value* Std\_ReturnType E\_OK: Service accepted

passive.

the same network is not to be regarded here.

*Description* This service puts out the version information of this module.

38 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

The function EthSM\_RequestComMode checks the network handle of the request. It only accepts the request, if the network handle of the request is a handle contained in

Remark: The function reentrancy is limited to different network handles. Reentrancy for

the EthSM configuration (configuration parameter EthSMNetworkHandle). In this case

If it is not contained in the configuration, the function denies the request. In this case the

The function EthSM\_RequestComMode shall report ETHSM\_E\_INVALID\_NETWORK\_HANDLE to the DET, if it does not accept the network

The function EthSM\_RequestComMode shall report ETHSM\_E\_INVALID\_NETWORK\_MODE to the DET, if it does not accept the ComM\_Mode

If the function EthSM\_RequestComMode accepts the function call, it shall store the communication mode for the network handle and the corresponding network mode

The function EthSM\_RequestComMode shall report ETHSM\_E\_UNINIT to the DET, if

The function EthSM\_RequestComMode shall accept SilentCom request from ComM and will return E\_OK. No error shall be reported to ComM in this case, though SilentCom

> Std\_ReturnType EthSM\_GetCurrentComMode ( NetworkHandleType NetworkHandle, ComM\_ModeType\* ComM\_ModePtr

<span id="page-38-0"></span>is not available according to [SWS\\_EthSM\\_00203](#page-19-1) and [SWS\\_EthSM\\_00038](#page-18-4)⌋()

switch of the state machine shall be initiated in the next main function cycle latest.⌋()

the return value is set to E\_OK.

[SWS\_EthSM\_00052] ⌈

handle of the request.⌋()

[SWS\_EthSM\_00095] ⌈

[SWS\_EthSM\_00053] ⌈

[SWS\_EthSM\_00054] ⌈

[SWS\_EthSM\_00199]⌈

**[SWS\_EthSM\_00055]**⌈

*Service ID [hex]* 0x04

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

the EthSM is not initialized yet.⌋(SRS\_BSW\_00406)

**8.3.4 EthSM\_GetCurrentComMode**

)

*Service Name* EthSM\_GetCurrentComMode

of the request.⌋()

return value is set to E\_NOT\_OK.⌋()

39 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

*Parameters (in)* NetworkHandle Network handle whose current communication mode shall be

put out

Ptr Pointer where to put out the current communication mode

E\_OK: Service accepted E\_NOT\_OK: Service denied

The function EthSM\_GetCurrentComMode checks the network handle of the service request. It only accepts the service, if the network handle of the request is a handle contained in the EthSM configuration (configuration parameter EthSMNetworkHandle).

If it is not contained in the configuration, the function denies the request. In this case the

The function EthSM\_GetCurrentComMode shall report ETHSM\_E\_INVALID\_NETWORK\_HANDLE to the DET, if it does not accept the network

The function EthSM\_GetCurrentComMode puts out the current communication mode for the network handle to the designated pointer of type ComM\_ModeType, if it accepts

Remark: Because the Ethernet hardware needs a certain time to proceed with the request and there is currently no notification mechanism specified, the real hardware mode and the mode notified by the EthSM might be different until the hardware is ready.

The function EthSM\_GetCurrentComMode shall report ETHSM\_E\_UNINIT to the DET, if the EthSM is not initialized yet. ⌋ (SRS\_BSW\_00406, SRS\_BSW\_00374,

*Description* This service shall put out the current communication mode of a Ethernet

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* ComM\_Mode

*Return value* Std\_Return-

*Available via* EthSM.h

[SWS\_EthSM\_00057] ⌈

[SWS\_EthSM\_00058] ⌈

handle of the request.⌋()

[SWS\_EthSM\_00059] ⌈

[SWS\_EthSM\_00060] ⌈

SRS\_BSW\_00003, SRS\_BSW\_00318)

the request.⌋()

Type

network.

In this case the return value is set to E\_OK.

return value is set to E\_NOT\_OK.⌋()

40 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

<span id="page-40-0"></span>**8.4 Call-back notifications**

<span id="page-40-1"></span>**8.4.1 EthSM\_CtrlModeIndication**

)

*Service Name* EthSM\_CtrlModeIndication

uint8 CtrlIdx,

void EthSM\_CtrlModeIndication (

CtrlIdx Ethernet Interface Controller whose mode has changed

Called when mode has been read out. Either triggered by previous EthIf\_Get

ControllerMode or by EthIf\_SetControllerMode call. Can directly be called within the

CtrlMode Notified Ethernet Interface Controller mode

Eth\_ModeType CtrlMode

*Reentrancy* Reentrant (only for different Ethernet controllers)

trigger functions.

ErrorId parameter ETHSM\_E\_UNINIT.⌋()

**[SWS\_EthSM\_00190]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthSM.h

[SWS\_EthSM\_00191]⌈

[SWS\_EthSM\_00192]⌈

*(in)*

*[hex]* 0x09

*Sync/Async* Synchronous

41 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

If the function EthSM\_CtrlModeIndication gets a CtrlIdx, which is not configured in the configuration of the EthSM module, it shall call the function Det\_ReportError with ErrorId parameter ETHSM\_E\_PARAM\_CONTROLLER.⌋()

If the EthSM module is not initialized, when the function EthSM\_CtrlModeIndication is called, then the function EthSM\_CtrlModeIndication shall call the function Det\_ReportError with

<span id="page-41-0"></span>**8.4.2 EthSM\_TrcvLinkStateChg**

*Service Name* EthSM\_TrcvLinkStateChg

)

void EthSM\_TrcvLinkStateChg (

EthTrcv\_LinkStateType TransceiverLinkState

Ethernet Interface

*Description* This service is called by the Ethernet Interface to report a transceiver link state

The function EthSM\_TrcvLinkStateChg shall report ETHSM\_E\_PARAM\_CONTROLLER to the DET, if it does not accept the CtrlIdx of the

If the function EthSM\_TrcvLinkStateChg does not report a DET error, it shall store the transceiver link state for the affected network handle and the corresponding network mode switch of the state machine shall be initiated in the next main function cycle latest.⌋

CtrlIdx Index of the Ethernet controller within the context of the

State Actual transceiver link state of the specific network handle

uint8 CtrlIdx,

TransceiverLink

change.

if the EthSM is not initialized yet.⌋(SRS\_BSW\_00406)

**[SWS\_EthSM\_00109]**⌈

*Service ID [hex]* 0x06

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* EthSM.h

[SWS\_EthSM\_00112] ⌈

[SWS\_EthSM\_00114] ⌈

[SWS\_EthSM\_00115] ⌈

function call.⌋()

*Parameters (in)*

*Parameters* 

⌋()

()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

42 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

The function EthSM\_TrcvLinkStateChg shall report ETHSM\_E\_UNINIT to the DET,

<span id="page-42-0"></span>**8.4.3 EthSM\_TcpIpModeIndication**

)

TcpIp

offline).

ErrorId parameter ETHSM\_E\_PARAM\_CONTROLLER.⌋ ()

ETHSM\_E\_INVALID\_TCP\_IP\_MODE to the DET.⌋()

*Available via* EthSM\_TcpIp.h

*Service Name* EthSM\_TcpIpModeIndication

uint8 CtrlIdx,

void EthSM\_TcpIpModeIndication (

TcpIp state is changed

State Actual TcpIp state of the specific network handle

*Description* This service is called by the TcpIp to report the actual TcpIp state (e.g. online,

If the function EthSM\_TcpIpModeIndication gets a CtrlIdx, which is not configured in the configuration of the EthSM module, it shall call the function Det\_ReportError with

If development error detection is enabled, the parameter TcpIpState shall be checked for

In case it is outside of the allowed range, the function EthSM\_TcpIpModeIndication shall ignore the state indication and report development error

CtrlIdx EthIf controller index to identify the communication network where the

TcpIp\_StateType TcpIpState

**[SWS\_EthSM\_00110]**⌈

*Service ID [hex]* 0x08

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* None

[SWS\_EthSM\_00116] ⌈

[SWS\_EthSM\_00118] ⌈

[SWS\_EthSM\_00119] ⌈

being in the allowed range.

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

43 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

switch of the state machine shall be initiated in the next main function cycle latest.⌋()

If the function EthSM\_TcpIpModeIndication accepts the function call, it shall store the TcpIp state for the affected network handle and the corresponding network mode

44 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

If the function EthSM\_SleepIndication gets a CtrlIdx, which is not configured in the configuration of the EthSM module, it shall call the function Det\_ReportError with ErrorId parameter ETHSM\_E\_PARAM\_CONTROLLER, if development error

The function EthSM\_TcpIpModeIndication shall report ETHSM\_E\_UNINIT to the

*(in)* Ctrl\_Idx Ethernet Interface Controller where the corresponding EthTrcv detect a sleep indication on the network.Sleep.

> This API is called by the EthIf and indicate that a sleep indication was detected on the network. This API is only called if the ECU is acting as a passive communication slave on the corresponding communication channel (the referenced EthTrcv of the affected EthIfTransceiver has set EthTrcvActAsSlavePassiveEnabled to TRUE). This could be used e.g. for Ethernet hardware which is compliant to the OA TC10. In this case the Ethernet hardware detect an Sleep.Indication which was triggered by a

<span id="page-43-0"></span>DET, if the EthSM is not initialized yet.⌋(SRS\_BSW\_00406)

void EthSM\_SleepIndication (

Sleep.Request of the connected link partner.

**Tags:**atp.Status=draft

reporting is enabled (see EthSMDevErrorDetect).

[SWS\_EthSM\_00120] ⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthSM.h

[SWS\_EthSM\_00213] DRAFT ⌈

[SWS\_EthSM\_00214] DRAFT ⌈

⌋(SRS\_Eth\_00159)

⌋(SRS\_Eth\_00159)

*[hex]* 0xa

**8.4.4 EthSM\_SleepIndication**

**[SWS\_EthSM\_91004]**{DRAFT} ⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Name* EthSM\_SleepIndication (draft)

uint8 Ctrl\_Idx

If the EthSM module is not initialized, when the function EthSM\_SleepIndication is called, then the function EthSM\_SleepIndication shall call the function Det\_ReportError with ErrorId parameter ETHSM\_E\_UNINIT, if development error

If EthSM\_SleepIndication is called, EthSM shall forward this call to ComM by calling ComM\_BusSM\_BusSleepMode with the corresponding communication

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

void EthSM\_MainFunction (

*Description* Cyclic Main Function which is called from the Scheduler.

reporting is enabled (see EthSMDevErrorDetect).⌋(SRS\_Eth\_00159)

[SWS\_EthSM\_00215] DRAFT ⌈

<span id="page-44-0"></span>**8.5 Scheduled functions**

**8.5.1 EthSM\_MainFunction**

*Service ID [hex]* 0x01

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

[SWS\_EthSM\_00093] ⌈

[SWS\_EthSM\_00197] ⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* EthSM\_SchM.h

ETHSM\_MAIN\_FUNCTION\_PERIOD. ⌋()

*Service Name* EthSM\_MainFunction

void

)

**[SWS\_EthSM\_00035]**⌈

<span id="page-44-1"></span>reentrant.

*Syntax*

⌋()

channel.⌋(SRS\_Eth\_00159)

45 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

The function EthSM\_MainFunction shall be called cyclically with a fixed cycle time. The cycle time could be defined via the configuration parameter

The main function of the EthSM module shall operate the effects of the EthSM state machine, which the EthSM module shall implement for each configured network. ⌋()

The EthSM shall monitor the requested and current state of the Ethernet Interface Controller. If the EthSM detects a mismatch, it shall bring the hardware back to the corresponding state. (i.e. FullCOM requires the state ETH\_MODE\_ACTIVE; NoCom

This chapter defines all interfaces which are required to fulfill the core functionality of

EthSM.h Function called by EthSM to indicate its current state.

means of the RTE and BswM.

STANDARD\_REPORTING)

EthIf.h Enables / disables the indexed controller

Indication of the actual bus mode by the corresponding Bus State Manager. ComM shall propagate the indicated state to the users with

TcpIp.h By this API service the TCP/IP stack is requested to change the TcpIp

state of the communication network identified by EthIf controller index.

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEventReportingType} ==

<span id="page-45-1"></span>In this chapter all interfaces required from other modules are listed.

*File Description*

[SWS\_EthSM\_00198] ⌈

requires ETH\_MODE\_DOWN) ⌋()

<span id="page-45-0"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

BswM\_

ComM.h

**[SWS\_EthSM\_91002]**⌈

*API Function Header* 

the module.

BswM\_EthS-M\_Current-State

ComM\_BusS-M\_Mode-Indication

Dem\_Set-

EthIf\_Set-Controller-Mode

TcpIp\_- RequestCom-

Mode

<span id="page-45-2"></span>⌋()

EventStatus Dem.h

**8.6.2 Optional Interfaces**

**[SWS\_EthSM\_91003]**⌈

of the module.

46 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

This chapter defines all interfaces which are required to fulfill an optional functionality

Notification of the corresponding Bus State Manager that the actual bus

Only applicable for ComM channels with ComMNmVariant set to

E.g. LIN slaves (ComMNMVariant = SLAVE\_ACTIVE) or Ethernet channels with OA TC10 compliant Ethernet hardware which act as passive communication slave (ComMNMVariant = SLAVE\_PASSIVE

and EthTrcvActAsSlavePassiveEnabled set to TRUE)

*API Function Header* 

ComM\_BusS-M\_BusSleep-

Det\_Report-

EthIf\_Get-

⌋()

Mode

*File Description*

Error Det.h Service to report development errors.

ControllerMode EthIf.h Obtains the state of the indexed controller

mode is Bus-Sleep.

SLAVE\_ACTIVE or SLAVE\_PASSIVE.

ComM.h

47 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

EthIf\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

> EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

EthSM\_TrcvLinkStateChg(NetworkHandle,

TransceiverLinkState := ETHTRCV\_LINK\_STATE\_ACTIVE)

«module» EthSM

<span id="page-47-0"></span>**9 Sequence diagrams**

**EthSM Initial State: EthSM\_STATE\_OFFLINE**

ETHSM\_STATE\_WAIT\_TRCVLINK

ETHSM\_STATE\_WAIT\_ONLINE

ETHSM\_STATE\_ONLINE

«module» BswM

«module» ComM

> EthSM\_RequestComMode(NetworkHandle, ComM\_Mode := COMM\_FULL\_COMMUNICATION)

BswM\_EthSM\_CurrentState(Network, CurrentState : = ETHSM\_STATE\_WAIT\_TRCVLINK)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_ONLINE)

EthSM\_TcpIpModeIndication(CtrlIdx, TcpIpState := TCPIP\_STATE\_ONLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_ONLINE)

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_ONLINE)

«module» TcpIp

48 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_FULL\_COMMUNICATION)

<span id="page-47-1"></span>**Figure 9-1: Network mode state machine – transition from no to full communication**

AUTOSAR CP R20-11

«module» EthIf

ETHSM\_STATE\_WAIT\_OFFLINE

EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

EthIf\_SetControllerMode(CtrlIdx, CtrlMode = ETH\_MODE\_DOWN)

«module» EthSM

«module» TcpIp

> **EthSM Initial State: EthSM\_STATE\_ONLINE**

ETHSM\_STATE\_OFFLINE

«module» BswM

«module» ComM

> EthSM\_RequestComMode(NetworkHandle, ComM\_Mode := COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

<span id="page-48-0"></span>**Figure 9-2: Network mode state machine – transition from full to no communication**

BswM\_EthSM\_CurrentState(Network, CurrentState :=

ETHSM\_STATE\_WAIT\_OFFLINE)

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_OFFLINE)

EthSM\_TcpIpModeIndication(CtrlIdx, TcpIpState := TCPIP\_STATE\_OFFLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_OFFLINE)

49 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

AUTOSAR CP R20-11

«module» EthIf

ETHSM\_STATE\_ONHOLD

EthSM\_TrcvLinkStateChg(NetworkHandle, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_ACTIVE)

EthSM\_TrcvLinkStateChg(NetworkHandle, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_DOWN)

ETHSM\_STATE\_WAIT\_TRCVLINK

ETHSM\_STATE\_OFFLINE

EthIf\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

«module» EthSM

«module» TcpIp

alt

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_ONLINE]

ETHSM\_STATE\_ONHOLD

**EthSM Initial State: EthSM\_STATE\_ONLINE**

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_WAIT\_TRCVLINK]

ETHSM\_STATE\_ONLINE

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_OFFLINE]

ETHSM\_STATE\_ONHOLD

«module» BswM

«module» ComM

ETHSM\_STATE\_ONHOLD

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode :=COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

BswM\_EthSM\_CurrentState(Network, CurrentState :=

TcpIp\_RequestComMode(return, CtrlIdx, State := TCPIP\_STATE\_ONLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_TRCVLINK)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_OFFLINE)

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_OFFLINE)

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_ONHOLD)

BswM\_EthSM\_CurrentState(Network, CurrentState :=

ETHSM\_STATE\_ONLINE)

EthSM\_TcpIpModeIndication(CtrlIdx, TcpIpState := TCPIP\_STATE\_OFFLINE)

ETHSM\_STATE\_ONHOLD)

50 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

<span id="page-49-0"></span>**Figure 9-3: Network mode state machine – sub state ONHOLD**

AUTOSAR CP R20-11

«module» EthIf

<span id="page-50-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

comprehension.

*SWS\_BSWGeneral.*

**10.2.1 Configuration Tool**

[SWS\_EthSM\_00081]⌈

**10.2.2 EthSM**

*Included Containers* 

*Module Name EthSM*

*Post-Build Variant Support* false

EthSMNetwork 1..\*

*SWS Item* **ECUC\_EthSM\_00108 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

EthSM.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

A configuration tool will create a configuration structure that is understood by the

<span id="page-50-1"></span>Chapter 10.3 specifies published information of the module EthSM.

<span id="page-50-2"></span>**10.2Containers and configuration parameters**

<span id="page-50-3"></span>meanings of the parameters describe Chapters [7](#page-17-0) and Chapter [8.](#page-34-0)

<span id="page-50-4"></span>EthSM.⌋(SRS\_BSW\_00159, SRS\_BSW\_00424, SRS\_BSW\_00425)

*Module Description* Configuration of the Ethernet State Manager

51 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

assigned to an Ethernet network.

EthSMGeneral 1 This container contains the global parameter of the Ethernet State Manager.

> This container contains the Ethernet network-specific parameters of each Ethernet network. It also contains the reference to combination of controller and transceiver

ComMChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 *(from ComM)*

EthIfController : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from EthIf)*

+reference +destination +parameter

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

DemEventParameter : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1 *(from Dem)*

ETHSM\_E\_LINK\_DOWN : EcucSymbolicNameReferenceDef

EthSM :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSMGeneral : EcucParamConfContainerDef

EthSMNetwork : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

<span id="page-51-0"></span>**10.2.3 EthSMGeneral**

*Parent Container* EthSM

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthSM\_00063 :** 

*SWS Item* **ECUC\_EthSM\_00065 :**  *Name* EthSMDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSM\_00079 :** 

Manager.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* EthSMGeneral

*Parent Container* EthSMGeneral

+container

EthSMDevErrorDetect : EcucBooleanParamDef defaultValue = false EthSMMainFunctionPeriod : EcucFloatParamDef min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

EthSMDummyMode : EcucBooleanParamDef

EthSMVersionInfoApi : EcucBooleanParamDef defaultValue = false

EthSMComMNetworkHandleRef : EcucSymbolicNameReferenceDef

+reference +destination

EthSMEthIfControllerRef : EcucSymbolicNameReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

EthSMDemEventParameterRefs : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

*Description* This container contains the global parameter of the Ethernet State

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

+subContainer

52 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

AUTOSAR CP R20-11

EthIfCtrlIdx : EcucIntegerParamDef min = 0 max = 255 symbolicNameValue = true *(from EthIf)*

> DemEventId : EcucIntegerParamDef max = 65535 min = 1 symbolicNameValue = true *(from Dem)*

+parameter

*Name* EthSMDummyMode *Parent Container* EthSMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSM\_00066 :**  *Name* EthSMMainFunctionPeriod

with.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables and disables the version info API.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Default value* false *Post-Build Variant Value* false

<span id="page-52-0"></span>**10.2.4 EthSMNetwork**

*Parent Container* EthSM

*Configuration Parameters* 

*Scope / Dependency* scope: local

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* EthSMGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthSM\_00092 :**  *Name* EthSMVersionInfoApi *Parent Container* EthSMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSM\_00067 :** 

*Container Name* EthSMNetwork

*Description* Disables the API to the EthIf. The API to the ComM is available but the

*Description* Specifies the period in seconds that the MainFunction has to be triggered

answered with the return value E\_OK.

*Link time* -- *Post-build time* --

functionality is deactivated. The function calls from the ComM will be

53 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

This container contains the Ethernet network-specific parameters of each

Ethernet network. It also contains the reference to combination of controller and transceiver assigned to an Ethernet network.

*SWS Item* **ECUC\_EthSM\_00109 :** 

*Parent Container* EthSMNetwork

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

s

EthSMDemEventParameterRef

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthSMNetwork

*SWS Item* **ECUC\_EthSM\_00105 :**  *Name* EthSMEthIfControllerRef

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthSMNetwork

*Name* EthSMWakeupSleepOnDatalineEnabled

**Tags:**

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSM\_00068 :** 

*Name* EthSMComMNetworkHandleRef

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ ComMChannel ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ EthIfController ]

*Value Configuration Class Pre-compile time* X All Variants

0..1

*Container Name Multiplicity Scope / Dependency* 

*Description* Specifies if an active communication request shall be forwarded to the

request in the lower layer.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to EthIfCtrl container where a ETH controller and

*Link time* -- *Post-build time* --

transceiver (optional) combination is configured.

*Description* Unique handle to identify one certain Ethernet network. Reference to one of the network handles configured for the ComM.

lower layer to trigger a wake-up on the Ethernet network, e.g. trigger a wake-up on dataline if OA TC10 compliant Ethernet hardware is used.

COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST, then

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST to trigger an wake-up

If the parameter is set to TRUE and EthSM in called with

EthSM call the corresponding EthIfController everytime with

54 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The

standardized errors are provided in this container and can

be extended by vendor-specific error references.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error occurs. The EventId is taken from the referenced

<span id="page-54-0"></span>**10.2.5 EthSMDemEventParameterRefs**

*Container Name* EthSMDemEventParameterRefs

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to configured DEM event to report bus off errors for this Eth

*Pre-compile time* X All Variants

*SWS Item* **ECUC\_EthSM\_00106 :** 

*SWS Item* **ECUC\_EthSM\_00107 :**  *Name* ETHSM\_E\_LINK\_DOWN

*Parent Container* EthSMDemEventParameterRefs

network.

*Parent Container* EthSMNetwork

*Description* 

*Class* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Scope / Dependency* scope: local

**10.3Published Information**

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

<span id="page-54-1"></span>*No Included Containers* 

55 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

<span id="page-55-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00334)

**[SWS\_EthSM\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00170, SRS\_BSW\_00395, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00438, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00369, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00343, SRS\_BSW\_00160, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00373, SRS\_BSW\_00314, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00328, SRS\_BSW\_00377, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00331, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341,

56 of 56 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager