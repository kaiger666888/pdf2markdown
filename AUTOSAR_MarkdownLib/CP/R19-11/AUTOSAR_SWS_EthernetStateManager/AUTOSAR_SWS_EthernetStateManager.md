1 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Ethernet State

Manager

No content changes

Final to published

Default error is removed

mode functionality

callback return value

Functional Description

obsolete

accepted

DET,

the other modules

Editorial changes

Editorial changes

Correct

Changed Document Status from

Error classification has been fixed

Remove Set and Get Transceiver

EthSM\_TcpIpModeIndication

Harmonize main function period with

Remove Get current internal mode

 Harmonize Sequence diagrams, Network State Machine and

Debugging support marked as

Report to DET if TcpIp state is not

Adaptations related to renaming of

 Error Handling: tables for Runtime Errors and Transient Faults added

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 415

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Change from Synchronous to

Existing behavior of functions

Corrective action after timeout

 Optimization of full com request Standardization of internal state

Asynchronous behavior of several

Removed chapter(s) on change

 New State Machine (new sub states and new state conditions, new APIs)

General Update (corrections and

Update Chapter 10 (Parameter

Several clarifications and

 Non mutually exclusive transitions from ETHSM\_STATE\_ONLINE

Additional callback functions added

Asynchronous API

changes

Editorial changes

Editorial changes

names

interfaces

corrections Editorial changes

documentation

Update chapter 10

formulations)

adjustment)

 Added Production Error if Transceiver Link is down

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

 Correction of the naming convention of SW modul version information

 Additional callback function: Call of SoAd\_BusSM\_ModeIndication realized after the successful

initialization of the EthTrcv and the

initialization" in the state diagramm

Functional changes:

EthController.

Initial Release

 Non functional changes: Adding a self loop with "No

 Correction of chapter 10 configuration parameter "EthSMNetworkIndex" Remove InstanceID from GetVersionId structure

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

3 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

work.

4 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Table of Contents**

5 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

8 [API specification................................................................................................](#page-37-0) 38

1 Introduction and functional overview [...................................................................](#page-6-0) 7

2 Acronyms and abbreviations [...............................................................................](#page-7-0) 8

3 [Related documentation........................................................................................](#page-8-0) 9

4 Constraints and assumptions [............................................................................](#page-10-0) 11

5 [Dependencies to other modules........................................................................](#page-11-0) 12

6 Requirements traceability [..................................................................................](#page-13-0) 14

7 Functional specification [.....................................................................................](#page-17-0) 18

7.1 [Translation of network communication mode requests................................](#page-17-1) 18 7.2 [Output of current network communication modes](#page-17-2) ....................................... 18 7.3 Control of peripherals [..................................................................................](#page-17-3) 18 7.3.1 Ethernet Interface Controllers [...............................................................](#page-17-4) 18 7.4 [Multiple networks.........................................................................................](#page-18-0) 19 7.5 Background and Rationale [..........................................................................](#page-18-1) 19 7.6 Network mode state machine [......................................................................](#page-19-0) 20 7.6.1 [Initial transition......................................................................................](#page-21-0) 22 7.6.2 [Transition between substate WAIT\\_TRCVLINK and OFFLINE.............](#page-21-1) 22 7.6.3 [Transition between substate WAIT\\_TRCVLINK and WAIT\\_ONLINE](#page-22-0) ... 23 7.6.4 [Transition from substate WAIT\\_ONLINE to OFFLINE](#page-23-0) .......................... 24 7.6.5 [Transition between substate WAIT\\_ONLINE and ONLINE...................](#page-23-1) 24 7.6.6 [Transition from substate ONLINE to WAIT\\_OFFLINE](#page-24-0) .......................... 25 7.6.7 [Transition from substate WAIT\\_OFFLINE to OFFLINE](#page-25-0) ........................ 26 7.6.8 [Transition between substate ONLINE and ONHOLD............................](#page-27-0) 28 7.6.9 [Transition from substate ONHOLD to WAIT\\_TRCVLINK......................](#page-29-0) 30 7.6.10 [Transition from substate ONHOLD to OFFLINE................................](#page-31-0) 32 7.6.11 [Information about state transitions.....................................................](#page-33-0) 34 7.7 Error notification [..........................................................................................](#page-34-0) 35 7.8 Error classification [.......................................................................................](#page-34-1) 35 7.8.1 Development Errors [..............................................................................](#page-34-2) 35 7.8.2 [Runtime Errors......................................................................................](#page-35-0) 36 7.8.3 Transcient Faults [..................................................................................](#page-35-1) 36 7.8.4 Production Errors [..................................................................................](#page-35-2) 36 7.8.5 [Extended Production Errors..................................................................](#page-35-3) 36 7.9 [Commercial Off The Shelf stack usage](#page-36-0) ....................................................... 37

5.1 [File structure................................................................................................](#page-11-1) 12 5.1.1 [Code file structure.................................................................................](#page-11-2) 12 5.1.2 [Version Check.......................................................................................](#page-12-0) 13

4.1 Limitations [...................................................................................................](#page-10-1) 11 4.2 Applicability to car domains [.........................................................................](#page-10-2) 11

3.1 [Input documents............................................................................................](#page-8-1) 9 3.2 Related specification [...................................................................................](#page-9-0) 10

<span id="page-6-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module Ethernet State Manager.

Hardware Abstraction.

[SWS\_EthSM\_00001]

[SWS\_EthSM\_00002]

driver module.⌋ ()

cluster. ⌋ ()

This specification specifies the functionality, API and the configuration of the

In the AUTOSAR Layered Software Architecture, the Ethernet State Manager belongs to the ECU Abstraction Layer, or more precisely, to the Communication

⌈ The Ethernet State Manager shall provide an abstract interface to the AUTOSAR Communication Manager to startup or shutdown the communication on an Ethernet

⌈ The Ethernet State Manager does not directly access the Ethernet hardware (Ethernet Communication Controller and Ethernet Transceiver), but by means of the Ethernet Interface. The Ethernet Interface redirects the request to the appropriate

The main task of the Ethernet State Manager can be summarized as follows:

This is an example of an Autosar architecture including an Ethernet network.

7 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

**Figure 1-1: Example of an Autosar architecture including an Ethernet network**

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

API Application Program Interface

BswM Basic Software Mode Manager ComM Communication Manager DEM Diagnostic Event Manager

BSW Basic Software

DET Default Error Tracer EcuM ECU State Manager Eth Ethernet Controller EthTrcv Ethernet Transceiver EthSM Ethernet State Manager EthIf Ethernet Interface SchM BSW Scheduler SoAd Socket Adapter

*Abbreviation /* 

*Acronym:*

8 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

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

9 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

[16] Specification of Basic Software Mode Manager

<span id="page-9-1"></span>[17] General Specification of Basic Software Modules

BSW General), which is also valid for Ethernet State Manager.

required specification for Ethernet State Manager.

AUTOSAR\_SWS\_SocketAdapter.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[18] Specification of TcpIp module

<span id="page-9-0"></span>AUTOSAR\_SWS\_TcpIp.pdf

**3.2 Related specification**

10 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[17\]](#page-9-1) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-10-0"></span>**4 Constraints and assumptions**

The EthSM can be used for Ethernet communication only. Its dedication is to operate with the EthIf to control one or multiple underlying Ethernet Controllers and Ethernet Transceiver Drivers. Other protocols than Ethernet (i.e. CAN, LIN or FlexRay) are not

The actual EthSM requires an IP-based communication stack. To get FULL\_COMMUNICATION it is necessary to get an active IP communication. In further specifications, an alternative "low level" state machine will be introduced. This state machine only works on driver/transceiver level (without IP communication). This

The Ethernet State Manager can be used for all domain applications always when the Ethernet protocol is used. The Ethernet BSW Stack can be used wherever high

The following items are not supported by the current version of this specification.

<span id="page-10-2"></span>is necessary to realize other communication protocols (e.g. IEEE 1722).

<span id="page-10-1"></span>**4.1 Limitations**

Wake on LAN

data rates are required.

**4.2 Applicability to car domains**

supported.

11 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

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

[SWS\_EthSM\_00008] ⌈

Remark:

<span id="page-11-2"></span>**5.1.1 Code file structure**

**AUTOSAR Diagnostic Event Manager** 

have access to the Diagnostic Event Manager.

state.

the cyclic processes of the EthSM.

**AUTOSAR Communication Manager**

when a communication mode is reached.

12 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

Actually the module EthSM doesn´t provide link time configuration and post-build

The EthSM needs to report development errors if development errors are enabled by

The EthSM implementation (EthSM.c) references the API of the EthIf. Therefore, it

configuration. Therefore, it includes the header file Det.h.⌋ ()

<span id="page-12-0"></span>The EthSM module shall include the ComM\_Bus\_SM.h header file. ⌋()

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

[SWS\_EthSM\_00010] ⌈

[SWS\_EthSM\_00013] ⌈

**5.1.2 Version Check**

includes the header file EthIf.h.⌋ ()

13 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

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

interfaces

configuration

software layers

Basis-SW

the C file

keyword

routine

SRS\_BSW\_00003 All software modules shall provide version and identification information

SRS\_BSW\_00005 Modules of the µC Abstraction Layer (MCAL)

SRS\_BSW\_00010 The memory consumption of all Basic SW

SRS\_BSW\_00101 The Basic Software Module shall be able to

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic SW

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00168 SW components shall be tested by a

SRS\_BSW\_00170 The AUTOSAR SW Components shall

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall not

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00314 All internal driver modules shall separate the

SRS\_BSW\_00318 Each AUTOSAR Basic Software Module file

compiler and platform independent

separate initialization function

**Requirement Description Satisfied by**

may not have hard coded horizontal

Modules shall be documented for a defined configuration for all supported platforms.

initialize variables and hardware in a

Software shall support a tool based

module shall be readable for human beings

a microcontroller abstraction layer which provides a standardized interface to higher

routines shall be done by the Operating

function defined in a common API in the

provide information about their dependency from faults, signal qualities, driver demands

define global data in their header files, but in

indicate all global data with read-only purposes by explicitly assigning the const

interrupt frame definition from the service

shall provide version numbers in the header

System, complex drivers or modules

14 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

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

SWS\_EthSM\_00999

SWS\_EthSM\_00043

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

file

or not

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic

SRS\_BSW\_00325 The runtime of interrupt service routines and

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules shall avoid the duplication of code

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00333 For each callback function it shall be

SRS\_BSW\_00334 All Basic Software Modules shall provide an

SRS\_BSW\_00341 Module documentation shall contains all needed informations

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time

SRS\_BSW\_00347 A Naming seperation of different instances of BSW drivers shall be in place

SRS\_BSW\_00353 All integer type definitions of target and

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

other than void if possible

SRS\_BSW\_00360 AUTOSAR Basic Software Modules callback

SRS\_BSW\_00361 All mappings of not standardized keywords

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00371 The passing of function pointers as API

Basic Software Modules

SRS\_BSW\_00373 The main processing function of each

and keyword header

via the API

Modules shall be void

organized in a single type header

configuration

preferably in physical time unit

separate error and status information

XML file that contains the meta data

according specific rules

shall be kept short

Software Modules shall be enumerated

functions that are running in interrupt context

specified if it is called from interrupt context

SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_EthSM\_00999

configuration of Basic SW modules shall be

compiler specific scope shall be placed and

implemented by AUTOSAR Basic Software

callback functions shall avoid return types

of compiler specific scope shall be placed and organized in a compiler specific type

not return specific development error codes

parameter is forbidden for all AUTOSAR

AUTOSAR Basic Software Module shall be

functions are allowed to have parameters

15 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

SWS\_EthSM\_00060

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

named according the defined convention

shall list all configuration parameter

object code basis in the stage after

separate segment and shall be loaded after

sets of parameters after code has been

module is initialized shall be initialized with value 0 before any APIs of the BSW module

to read out the version information of a

configuration structure as single parameter

report error events only after the DEM is fully

shall be describable with the means of the

provide means to model the defined trigger

of data which is shared between BSW

shall not be allowed to enter a wait state

readable module vendor identification

SRS\_BSW\_00374 All Basic Software Modules shall provide a

SRS\_BSW\_00375 Basic Software Modules shall report wake-

SRS\_BSW\_00377 A Basic Software Module can return a module specific types

SRS\_BSW\_00395 The Basic Software Module specifications

SRS\_BSW\_00398 The link-time configuration is achieved on

SRS\_BSW\_00399 Parameter-sets shall be located in a

SRS\_BSW\_00400 Parameter shall be selected from multiple

SRS\_BSW\_00404 BSW Modules shall support post-build

SRS\_BSW\_00405 BSW Modules shall support multiple

SRS\_BSW\_00406 A static status variable denoting if a BSW

SRS\_BSW\_00407 Each BSW module shall provide a function

SRS\_BSW\_00413 An index-based accessing of the instances of BSW modules shall be done

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00416 The sequence of modules to be initialized shall be configurable

SRS\_BSW\_00417 Software which is not part of the SW-C shall

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces

SRS\_BSW\_00424 BSW module main processing functions

SRS\_BSW\_00425 The BSW module description template shall

SRS\_BSW\_00426 BSW Modules shall ensure data consistency

conditions of schedulable objects

operational.

SW-C Template

dedicated module implementation

loaded and started

configuration sets

configuration

is called

compiling and before linking

up reasons

dependencies

the code

16 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

SWS\_EthSM\_00999

modules

template

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only allowed

SRS\_BSW\_00437 Memory mapping shall provide the possibility

initialized during startup

SRS\_BSW\_00438 Configuration data shall be defined in a

write/transmit data path

BSW Scheduler

structure

a specific order or sequence

documented in the BSW module description

processing function(s) has to be executed in

SRS\_BSW\_00429 Access to OS is restricted SWS\_EthSM\_00999

processing functions for read/receive and

to be called from task bodies provided by the

to define RAM segments which are not to be

17 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>sections describe this in detail.

[SWS\_EthSM\_00014] ⌈

[SWS\_EthSM\_00015]⌈

[SWS\_EthSM\_00016]⌈

[SWS\_EthSM\_00017]⌈

[SWS\_EthSM\_00018]⌈

(handle).

<span id="page-17-3"></span>communication modes.⌋ ()

**7.3 Control of peripherals** 

<span id="page-17-4"></span>**7.3.1 Ethernet Interface Controllers** 

<span id="page-17-2"></span>assigned Ethernet peripherals.⌋ ()

An ECU can have different communication networks. Each network has to be identified with a unique network handle. The ComM requests communication modes from the networks. It knows by its configuration, which handle is assigned to what kind of network. In case of Ethernet, it uses the Ethernet state manager, which is responsible for the control flow abstraction of Ethernet networks. The following

The EthSM shall provide to the ComM an API, which can be used by the ComM to

Depending on the parameters handed over by this API, the EthSM shall execute a state transition of the related network mode state machine (refer to section 7.6). ⌋ ()

This transition shall translate the request into a respective API call to control the

The current communication mode of a network can be different from the requested mode. The EthSM has to provide the information on the current communication mode

The EthSM shall provide an API, which can be polled by the ComM to get the current

The EthSM shall use a call-back notification of ComM to notify ComM of a change in

**7.2 Output of current network communication modes** 

to the ComM by the two following kind of interfaces:

communication mode of an Ethernet network. ⌋ ()

**7.1 Translation of network communication mode requests** 

request communication modes of Ethernet networks.⌋ ()

18 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

One or more Ethernet Interface Controllers belong to a certain Ethernet network

Depending on the network mode state machine, the EthSM shall control the Ethernet

The EthSM shall use the API of the EthIf to control the operating modes of the

The Ethernet State Manager shall be able to handle separate networks. This concerns separate physical networks (see also chapter [7.3\)](#page-17-3) and also separate

In both cases, the separation is done by separate handles per physical or virtual network. VLANs appear on higher layers (ComM) as separate networks. E.g.: If there is one physical Ethernet Interface Controller and two VLANs assigned to it, two

The application is responsible to recognize if the Ethernet network is needed or not.

One possible use case could be the usage of the Ethernet network in a tester

For example, the detection could takes place over a separate hardware pin of the ECU. In this case, the activation of the hardware pin and therefore the activation of the Ethernet network can only realized through the offboard-diagnostic tester.

The ComM calls the EthSM to request a certain communication mode. The Ethernet network only needs the communication modes FULL\_COMMUNICATION and

If FULL\_COMMUNICATION is requested the Ethernet Interface Controller is set to the state ACTIVE. To reach FULL\_COMMUNICATION it is also necessary to get an ACTIVE link state (Ethernet cable is connected) and an ONLINE TcpIP state (IP communication is available). The link state will be detected by the Ethernet

Interface Controller modes of each Ethernet network. ⌋ ()

<span id="page-18-0"></span>assigned Ethernet Interface Controllers.⌋ ()

VLAN´s on the same physical network.

**7.5 Background and Rationale**

connection (see description below).

Use Case: Use Ethernet in a tester connection

 The application deactivate the network The application recognize a timeout The link status of the network failed

Reasons for the deactivation of the Ethernet network could be: The tester deactivate via the separate hardware pin the network

[SWS\_EthSM\_00022]⌈

[SWS\_EthSM\_00023]⌈

**7.4 Multiple networks**

<span id="page-18-1"></span>ComM channels exists.

[SWS\_EthSM\_00038] ⌈

[SWS\_EthSM\_00085] ⌈

NO\_COMMUNICATION. ⌋ ()

Explanation:

19 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

Transceiver module and will be communicated by the Ethernet Interface. The TcpIP

If the ComM request NO\_COMMUNICATION the Ethernet Interface Controller is set

For the de-initialization no separate interface is necessary, the de-initialization is

The Ethernet network has to be wake up by the application and it´s either on (FULL\_COMMUNICATION) or off (NO\_COMMUNICATION). So there is no need for

The EthSM shall implement for each configured network handle one network mode state machine. The internal states are described in the Fig. 7-1

state will be detected and communicated by the TcpIp module.⌋ ()

[SWS\_EthSM\_00086]⌈

to the state DOWN.⌋ ()

<span id="page-19-1"></span>[SWS\_EthSM\_00087]⌈

[SWS\_EthSM\_00024]⌈

[\[SWS\\_EthSM\\_00041\].](#page-37-4)⌋ ()

automatically realized in the EthIf.

It is also necessary to set the TcpIp state to OFFLINE.

<span id="page-19-0"></span>other states e.g. like SILENT\_COMMUNICATION.⌋ ()

**7.6 Network mode state machine**

Remark:

20 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

COMM\_NO\_COMMUNICATION

ETHSM\_STATE\_OFFLINE ETHSM\_STATE\_WAIT\_TRCVLINK

EthSM\_RequestComMode(COMM\_FULL\_COMMUNICATION) /EthIf\_SetControllerMode(ETH\_MODE\_ACTIVE) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_TRCVLINK)

EthSM\_RequestComMode(COMM\_NO\_COMMUNICATION) /EthIf\_SetControllerMode(ETH\_MODE\_DOWN) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_OFFLINE)

COMM\_FULL\_COMMUNICATION

EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_DOWN) /TcpIp\_RequestComMode(TCPIP\_STATE\_ONHOLD) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_ONHOLD)

**Figure 7-1: Network mode state machine of the EthSM**

EthSM\_RequestComMode(COMM\_NO\_COMMUNICATION) /TcpIp\_RequestComMode(TCPIP\_STATE\_OFFLINE) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_OFFLINE)

EthSM\_TcpIpModeIndication(TCPIP\_STATE\_OFFLINE) /BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_TRCVLINK) ComM\_BusSM\_ModeIndication(COMM\_NO\_COMMUNICATION)

EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_ACTIVE) /TcpIp\_RequestComMode(TCPIP\_STATE\_ONLINE) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_ONLINE)

EthSM\_TcpIpModeIndication(TCPIP\_STATE\_ONLINE) /BswM\_EthSM\_CurrentState(ETHSM\_STATE\_ONLINE) ComM\_BusSM\_ModeIndication(COMM\_FULL\_COMMUNICATION)

EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_ACTIVE) /TcpIp\_RequestComMode(TCPIP\_STATE\_ONLINE) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_ONLINE)

ETHSM\_STATE\_ONHOLD

EthSM\_RequestComMode(COMM\_NO\_COMMUNICATION) /TcpIp\_RequestComMode(TCPIP\_STATE\_OFFLINE) EthIf\_SetControllerMode(ETH\_MODE\_DOWN) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_OFFLINE)

> EthSM\_RequestComMode(COMM\_NO\_COMMUNICATION) /TcpIp\_RequestComMode(TCPIP\_STATE\_OFFLINE) EthIf\_SetControllerMode(ETH\_MODE\_DOWN) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_OFFLINE) ComM\_BusSM\_ModeIndication(COMM\_NO\_COMMUNICATION)

ETHSM\_STATE\_WAIT\_ONLINE

EthSM\_TcpIpModeIndication(TCPIP\_STATE\_OFFLINE) /BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_ONLINE) ComM\_BusSM\_ModeIndication(COMM\_NO\_COMMUNICATION)

EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_DOWN) /TcpIp\_RequestComMode(TCPIP\_STATE\_OFFLINE) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_WAIT\_TRCVLINK)

ETHSM\_STATE\_ONLINE

21 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

AUTOSAR CP R19-11

Initial

EthSM\_Init()

ETHSM\_STATE\_WAIT\_OFFLINE

EthSM\_TcpIpModeIndication(TCPIP\_STATE\_OFFLINE) /EthIf\_SetControllerMode(ETH\_MODE\_DOWN) BswM\_EthSM\_CurrentState(ETHSM\_STATE\_OFFLINE) ComM\_BusSM\_ModeIndication(COMM\_NO\_COMMUNICATION)

ETHSM\_STATE\_WAIT\_TRCVLINK ETHSM\_STATE\_WAIT\_ONLINE

ETHSM\_STATE\_WAIT\_OFFLINE

ETHSM\_STATE\_ONHOLD

The Ethernet State Manager network mode state machine includes six sub states:

**State Controller Mode Transceiver Mode Transceiver Link TcpIP Address ComM Mode** ETHSM\_STATE\_OFFLINE DOWN DOWN DOWN OFFLINE No Communication ETHSM\_STATE\_WAIT\_TRCVLINK ACTIVE ACTIVE DOWN OFFLINE No Communication ETHSM\_STATE\_WAIT\_ONLINE ACTIVE ACTIVE ACTIVE OFFLINE No Communication ETHSM\_STATE\_ONLINE ACTIVE ACTIVE ACTIVE ONLINE Full Communication ETHSM\_STATE\_ONHOLD ACTIVE ACTIVE DOWN ONLINE Full Communication ETHSM\_STATE\_WAIT\_OFFLINE ACTIVE ACTIVE ACTIVE ONLINE Full Communication

To reach COMM\_FULL\_COMMUNICATION following conditions are necessary:

The first step is set the controller to ACTIVE. After this is done, the Ethernet State

In this sub state the state manager has to wait for the monitored link state information of the transceiver. After the link state is set to ACTIVE, the Ethernet State Manager is

In this sub state the state manager has to wait for the monitored TcpIp state information of the TcpIp module. After the TcpIP state is set to ACTIVE (= IP communication is available), the Ethernet State Manager is in the sub state

After the initialization of the EthSM the state machine shall have a transition to

The initialization of the EthSM causes no further transactions in other modules. So no

**7.6.2 Transition between substate WAIT\_TRCVLINK and OFFLINE**

NO\_COMMUNICATION ETHSM\_STATE\_OFFLINE

FULL\_COMMUNICATION ETHSM\_STATE\_ONLINE

The table below shows the detailed conditions of the sub states:

- Ethernet Interface Controller and transceiver are active

Manager is in the sub state ETHSM\_STATE\_WAIT\_TRCVLINK.

- The transceiver link state is active

- An active IP communication is available

in the sub state ETHSM\_STATE\_WAIT\_ONLINE.

<span id="page-21-0"></span>Now FULL\_COMMUNICATION is reached.

<span id="page-21-1"></span>separate sequence diagram is needed.⌋ ()

ETHSM\_STATE\_ONLINE.

**7.6.1 Initial transition** 

[SWS\_EthSM\_00025] ⌈

[SWS\_EthSM\_00026] ⌈

ETHSM\_STATE\_OFFLINE.

22 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

In the state ETHSM\_STATE\_OFFLINE the state machine shall have a transition to ETHSM\_STATE\_WAIT\_TRCVLINK, if the ComM requests COMM\_FULL\_COMMUNICATION for the corresponding network handle. In this

transition the EthSM shall interact like specified in the sequence diagram [Figure 9-1.](#page-48-1)

The transition from ETHSM\_STATE\_OFFLINE to ETHSM\_STATE\_WAIT\_TRCVLINK set the controller mode to ETH\_MODE\_ACTIVE.

After the successful transition from ETHSM\_STATE\_OFFLINE to ETHSM\_STATE\_WAIT\_TRCVLINK the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal

In the state ETHSM\_STATE\_WAIT\_TRCVLINK the state machine shall have a transition to ETHSM\_STATE\_OFFLINE, if the ComM requests

The transition from ETHSM\_STATE\_WAIT\_TRCVLINK to ETHSM\_STATE\_OFFLINE sets the controller mode to ETH\_MODE\_DOWN. ⌋ ()

After the successful transition from ETHSM\_STATE\_WAIT\_TRCVLINK to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

In the state ETHSM\_STATE\_WAIT\_TRCVLINK the state machine shall have a transition to ETHSM\_STATE\_WAIT\_ONLINE, if the Ethernet Interface reports ETHTRCV\_LINK\_STATE\_ACTIVE for the corresponding network handle. In this transition the EthSM shall interact like specified in the sequence diagram [Figure 9-1.](#page-48-1)

The transition from ETHSM\_STATE\_WAIT\_TRCVLINK to ETHSM\_STATE\_WAIT\_ONLINE shall request the TcpIp state

**7.6.3 Transition between substate WAIT\_TRCVLINK and WAIT\_ONLINE**

COMM\_NO\_COMMUNICATION for the corresponding network handle.⌋ ()

⌋ ()

⌋ ()

[SWS\_EthSM\_00088] ⌈

[SWS\_EthSM\_00097]⌈

[SWS\_EthSM\_00127] ⌈

[SWS\_EthSM\_00128] ⌈

[SWS\_EthSM\_00130]⌈

[SWS\_EthSM\_00132] ⌈

[SWS\_EthSM\_00133] ⌈

[SWS\_EthSM\_00134]⌈

TCPIP\_STATE\_ONLINE from the TcpIp module.⌋ ()

⌋ ()

<span id="page-22-0"></span>ETHSM\_STATE\_OFFLINE.⌋ ()

state ETHSM\_STATE\_WAIT\_TRCVLINK.⌋ ()

23 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

After the successful transition from ETHSM\_STATE\_WAIT\_TRCVLINK to ETHSM\_STATE\_WAIT\_ONLINE the Ethernet State Manager shall call the callback

function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

In the state ETHSM\_STATE\_WAIT\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_WAIT\_TRCVLINK, if the Ethernet interface reports

The transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_WAIT\_TRCVLINK shall request the TcpIp state

After the successful transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_WAIT\_TRCVLINK the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal

In the state ETHSM\_STATE\_WAIT\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_OFFLINE, if the ComM requests

The transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_OFFLINE

The transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_OFFLINE shall request the TcpIp state TCPIP\_STATE\_OFFLINE from the TcpIp module.⌋()

After the successful transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

COMM\_NO\_COMMUNICATION for the corresponding network handle.⌋ ()

ETHTRCV\_LINK\_STATE\_DOWN for the corresponding network handle.⌋ ()

ETHSM\_STATE\_WAIT\_ONLINE.⌋ ()

TCPIP\_STATE\_OFFLINE from the TcpIp module.⌋ ()

<span id="page-23-0"></span>**7.6.4 Transition from substate WAIT\_ONLINE to OFFLINE**

sets the controller mode to ETH\_MODE\_DOWN. ⌋ ()

state ETHSM\_STATE\_WAIT\_TRCVLINK.⌋ ()

[SWS\_EthSM\_00136] ⌈

[SWS\_EthSM\_00137] ⌈

[SWS\_EthSM\_00138]⌈

[SWS\_EthSM\_00140] ⌈

[SWS\_EthSM\_00141] ⌈

[SWS\_EthSM\_00143] ⌈

[SWS\_EthSM\_00144]⌈

[SWS\_EthSM\_00146] ⌈

<span id="page-23-1"></span>ETHSM\_STATE\_OFFLINE.⌋ ()

24 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

In the state ETHSM\_STATE\_WAIT\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_ONLINE, if the TcpIp modul reports

**7.6.5 Transition between substate WAIT\_ONLINE and ONLINE**

TCPIP\_STATE\_ONLINE for the corresponding network handle. In this transition the

After the successful transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_ONLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

After the successful transition from ETHSM\_STATE\_WAIT\_ONLINE to ETHSM\_STATE\_ONLINE the Ethernet State Manager shall call the callback function ComM\_BusSM\_ModeIndication of the ComM and transmit the communication mode

In the state ETHSM\_STATE\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_WAIT\_ONLINE, if the TcpIp modul reports

After the successful transition from ETHSM\_STATE\_ONLINE to ETHSM\_STATE\_WAIT\_ONLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

After the successful transition from ETHSM\_STATE\_ONLINE to ETHSM\_STATE\_WAIT\_ONLINE the Ethernet State Manager shall call the callback function ComM\_BusSM\_ModeIndication of the ComM and transmit the

In the state ETHSM\_STATE\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_WAIT\_OFFLINE, if the ComM requests COMM\_NO\_COMMUNICATION for the corresponding network handle. In this transition the EthSM shall interact like specified in the sequence diagram

TCPIP\_STATE\_OFFLINE for the corresponding network handle.⌋ ()

<span id="page-24-0"></span>communication mode (COMM\_NO\_COMMUNICATION). ⌋()

**7.6.6 Transition from substate ONLINE to WAIT\_OFFLINE**

EthSM shall interact like specified in the sequence diagram [Figure 9-1.](#page-48-1)⌋ ()

[SWS\_EthSM\_00148]⌈

[SWS\_EthSM\_00150]⌈

[SWS\_EthSM\_00151] ⌈

[SWS\_EthSM\_00152] ⌈

[SWS\_EthSM\_00154] ⌈

[SWS\_EthSM\_00155] ⌈

ETHSM\_STATE\_ONLINE.⌋ ()

(COMM\_FULL\_COMMUNICATION).⌋()

ETHSM\_STATE\_WAIT\_ONLINE.⌋ ()

25 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

«module» EthSM

«module» TcpIp

> **EthSM Initial State: EthSM\_STATE\_ONLINE**

ETHSM\_STATE\_OFFLINE

[Figure 9-2.](#page-49-0)⌋ ()

[SWS\_EthSM\_00157] ⌈

[SWS\_EthSM\_00158]⌈

[SWS\_EthSM\_00160] ⌈

ETHSM\_STATE\_WAIT\_OFFLINE.⌋ ()

«module» BswM

«module» ComM

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_OFFLINE)

ETHSM\_STATE\_WAIT\_OFFLINE)

[EthSM\\_TcpIpModeIndication\(CtrlIdx, TcpIpState := TCPIP\\_STATE\\_OFFLINE\)](#page-49-0)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_OFFLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState :=

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode := COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

After entering the state ETHSM\_STATE\_WAIT\_OFFLINE, the API

After the successful transition from ETHSM\_STATE\_ONLINE to ETHSM\_STATE\_WAIT\_OFFLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

TcpIp\_RequestComMode shall be called with TCPIP\_STATE\_OFFLINE. ⌋()

<span id="page-25-0"></span>**7.6.7 Transition from substate WAIT\_OFFLINE to OFFLINE**

26 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

In the state ETHSM\_STATE\_WAIT\_OFFLINE the state machine shall have a transition to ETHSM\_STATE\_OFFLINE, if the TcpIp modul reports TCPIP\_STATE\_OFFLINE for the corresponding network handle. In this transition the EthSM shall interact like specified in the sequence diagram

AUTOSAR CP R19-11

ETHSM\_STATE\_WAIT\_OFFLINE

EthIf\_SetControllerMode(CtrlIdx, CtrlMode = ETH\_MODE\_DOWN)

> EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

«module» EthSM

«module» TcpIp

> **EthSM Initial State: EthSM\_STATE\_ONLINE**

ETHSM\_STATE\_OFFLINE

[Figure 9-2.](#page-49-0)⌋ ()

[SWS\_EthSM\_00161] ⌈

[SWS\_EthSM\_00163] ⌈

[SWS\_EthSM\_00165] ⌈

ETHSM\_STATE\_OFFLINE.⌋ ()

«module» BswM

«module» ComM

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_OFFLINE)

ETHSM\_STATE\_WAIT\_OFFLINE)

[EthSM\\_TcpIpModeIndication\(CtrlIdx, TcpIpState := TCPIP\\_STATE\\_OFFLINE\)](#page-49-0)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_OFFLINE)

sets the controller mode to ETH\_MODE\_DOWN. ⌋ ()

communication mode (COMM\_NO\_COMMUNICATION). ⌋()

BswM\_EthSM\_CurrentState(Network, CurrentState :=

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode := COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

The transition from ETHSM\_STATE\_WAIT\_OFFLINE to ETHSM\_STATE\_OFFLINE

After the successful transition from ETHSM\_STATE\_WAIT\_OFFLINE to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

After the successful transition from ETHSM\_STATE\_WAIT\_OFFLINE to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall call the callback function ComM\_BusSM\_ModeIndication of the ComM and transmit the

27 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

AUTOSAR CP R19-11

ETHSM\_STATE\_WAIT\_OFFLINE

EthIf\_SetControllerMode(CtrlIdx, CtrlMode = ETH\_MODE\_DOWN)

> EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

<span id="page-27-0"></span>**7.6.8 Transition between substate ONLINE and ONHOLD**

In the state ETHSM\_STATE\_ONLINE the state machine shall have a transition to ETHSM\_STATE\_ONHOLD, if the Ethernet Interface reports ETHTRCV\_LINK\_STATE\_DOWN for the corresponding network handle. In this transition the EthSM shall interact like specified in the sequence diagram

[SWS\_EthSM\_00166] ⌈

28 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

ETHSM\_STATE\_ONHOLD

ETHSM\_STATE\_OFFLINE

EthIf\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

ETHSM\_STATE\_WAIT\_TRCVLINK

«module» EthSM

EthSM\_TrcvLinkStateChg(NetworkHandle, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_DOWN)

EthSM\_TrcvLinkStateChg(NetworkHandle, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_ACTIVE)

«module» TcpIp

alt

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_ONLINE]

ETHSM\_STATE\_ONHOLD

**EthSM Initial State: EthSM\_STATE\_ONLINE**

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_WAIT\_TRCVLINK]

ETHSM\_STATE\_ONLINE

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_OFFLINE]

[Figure 9-3.](#page-50-0)⌋ ()

[SWS\_EthSM\_00167] ⌈

ETHSM\_STATE\_ONHOLD

«module» BswM

«module» ComM

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_ONHOLD)

BswM\_EthSM\_CurrentState(Network, CurrentState :=

TcpIp\_RequestComMode(return, CtrlIdx, State := TCPIP\_STATE\_ONLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState :=

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_TRCVLINK)

ETHSM\_STATE\_ONHOLD)

ETHSM\_STATE\_ONLINE)

[EthSM\\_TcpIpModeIndication\(CtrlIdx, TcpIpState := TCPIP\\_STATE\\_OFFLINE\)](#page-50-0)

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_OFFLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_OFFLINE)

ETHSM\_STATE\_ONHOLD

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode :=COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

29 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

The transition from ETHSM\_STATE\_ONLINE to ETHSM\_STATE\_ONHOLD shall

request the TcpIp state TCPIP\_STATE\_ONHOLD from the TcpIp module.⌋ ()

AUTOSAR CP R19-11

After the successful transition from ETHSM\_STATE\_ONLINE to ETHSM\_STATE\_ONHOLD the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

In the state ETHSM\_STATE\_ONHOLD the state machine shall have a transition to ETHSM\_STATE\_ONLINE, if the Ethernet interface reports

The transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_ONLINE shall

After the successful transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_ONLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

If the optional configuration parameter ETHSM\_E\_LINK\_DOWN exists, ETHSM\_E\_LINK\_DOWN with EventStatus DEM\_EVENT\_STATUS\_FAILED shall be

If the optional configuration parameter ETHSM\_E\_LINK\_DOWN exists, ETHSM\_E\_LINK\_DOWN with EventStatus DEM\_EVENT\_STATUS\_PASSED shall be reported to the DEM module when switching from ETHSM\_STATE\_ONHOLD to

In the state ETHSM\_STATE\_ONHOLD the state machine shall have a transition to ETHSM\_STATE\_WAIT\_TRCVLINK, if the TcpIp modul reports TCPIP\_STATE\_OFFLINE for the corresponding network handle. In this transition the EthSM shall interact like specified in the sequence diagram

reported to the DEM module when switching from ETHSM\_STATE\_ONLINE to

**7.6.9 Transition from substate ONHOLD to WAIT\_TRCVLINK**

ETHTRCV\_LINK\_STATE\_ACTIVE for the corresponding network handle.⌋ ()

request the TcpIp state TCPIP\_STATE\_ONLINE from the TcpIp module.⌋ ()

[SWS\_EthSM\_00168]⌈

[SWS\_EthSM\_00170] ⌈

[SWS\_EthSM\_00171] ⌈

[SWS\_EthSM\_00172]⌈

[SWS\_EthSM\_00188]⌈

[SWS\_EthSM\_00196]⌈

[SWS\_EthSM\_00174] ⌈

ETHSM\_STATE\_ONLINE.⌋ ()

ETHSM\_STATE\_ONHOLD.⌋ ()

<span id="page-29-0"></span>ETHSM\_STATE\_ONLINE.⌋ ()

ETHSM\_STATE\_ONHOLD.⌋ ()

30 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

ETHSM\_STATE\_ONHOLD

ETHSM\_STATE\_OFFLINE

EthIf\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

ETHSM\_STATE\_WAIT\_TRCVLINK

«module» EthSM

EthSM\_TrcvLinkStateChg(NetworkHandle, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_DOWN)

EthSM\_TrcvLinkStateChg(NetworkHandle, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_ACTIVE)

«module» TcpIp

alt

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_ONLINE]

ETHSM\_STATE\_ONHOLD

**EthSM Initial State: EthSM\_STATE\_ONLINE**

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_WAIT\_TRCVLINK]

ETHSM\_STATE\_ONLINE

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_OFFLINE]

[Figure 9-3.](#page-50-0)⌋ ()

[SWS\_EthSM\_00175] ⌈

ETHSM\_STATE\_ONHOLD

«module» BswM

«module» ComM

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_ONHOLD)

BswM\_EthSM\_CurrentState(Network, CurrentState :=

TcpIp\_RequestComMode(return, CtrlIdx, State := TCPIP\_STATE\_ONLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState :=

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_TRCVLINK)

ETHSM\_STATE\_ONHOLD)

ETHSM\_STATE\_ONLINE)

[EthSM\\_TcpIpModeIndication\(CtrlIdx, TcpIpState := TCPIP\\_STATE\\_OFFLINE\)](#page-50-0)

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_OFFLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_OFFLINE)

ETHSM\_STATE\_ONHOLD

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode :=COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

31 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

After the successful transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_WAIT\_TRCVLINK the Ethernet State Manager shall call the

AUTOSAR CP R19-11

callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal

After the successful transition from ETHSM\_STATE\_ONHOLD to E ETHSM\_STATE\_WAIT\_TRCVLINK the Ethernet State Manager shall call the callback function ComM\_BusSM\_ModeIndication of the ComM and transmit the

In the state ETHSM\_STATE\_ONHOLD the state machine shall have a transition to ETHSM\_STATE\_OFFLINE, if the ComM requests COMM\_NO\_COMMUNICATION for the corresponding network handle. In this transition the EthSM shall interact like specified in the sequence diagram

state ETHSM\_STATE\_WAIT\_TRCVLINK.⌋ ()

<span id="page-31-0"></span>communication mode (COMM\_NO\_COMMUNICATION). ⌋ ()

**7.6.10 Transition from substate ONHOLD to OFFLINE**

[SWS\_EthSM\_00177] ⌈

[SWS\_EthSM\_00178] ⌈

32 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

ETHSM\_STATE\_ONHOLD

ETHSM\_STATE\_OFFLINE

EthIf\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

ETHSM\_STATE\_WAIT\_TRCVLINK

«module» EthSM

EthSM\_TrcvLinkStateChg(NetworkHandle, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_DOWN)

EthSM\_TrcvLinkStateChg(NetworkHandle, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_ACTIVE)

«module» TcpIp

alt

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_ONLINE]

ETHSM\_STATE\_ONHOLD

**EthSM Initial State: EthSM\_STATE\_ONLINE**

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_WAIT\_TRCVLINK]

ETHSM\_STATE\_ONLINE

[ETHSM\_STATE\_ONHOLD -> ETHSM\_STATE\_OFFLINE]

[Figure 9-3.](#page-50-0)⌋ ()

[SWS\_EthSM\_00179] ⌈

ETHSM\_STATE\_ONHOLD

«module» BswM

«module» ComM

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_ONHOLD)

BswM\_EthSM\_CurrentState(Network, CurrentState :=

TcpIp\_RequestComMode(return, CtrlIdx, State := TCPIP\_STATE\_ONLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState :=

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_TRCVLINK)

ETHSM\_STATE\_ONHOLD)

ETHSM\_STATE\_ONLINE)

[EthSM\\_TcpIpModeIndication\(CtrlIdx, TcpIpState := TCPIP\\_STATE\\_OFFLINE\)](#page-50-0)

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_OFFLINE)

the controller mode to ETH\_MODE\_DOWN. ⌋ ()

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_OFFLINE)

ETHSM\_STATE\_ONHOLD

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode :=COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

33 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

The transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_OFFLINE sets

AUTOSAR CP R19-11

The transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_OFFLINE shall

After the successful transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall call the callback function BswM\_EthSM\_CurrentState of the BswM and transmit the internal state

After the successful transition from ETHSM\_STATE\_ONHOLD to ETHSM\_STATE\_OFFLINE the Ethernet State Manager shall call the callback function ComM\_BusSM\_ModeIndication of the ComM and transmit the

After the state machine has finished a state transition, the Ethernet State Manager has to inform the ComM and the BswM about the actual state of the Ethernet State Manager (see [Figure 9-1](#page-48-1) and

<span id="page-33-0"></span>communication mode (COMM\_NO\_COMMUNICATION). ⌋ ()

**7.6.11 Information about state transitions**

request the TcpIp state TCPIP\_STATE\_OFFLINE from the TcpIp module.⌋ ()

[SWS\_EthSM\_00181]⌈

[SWS\_EthSM\_00182]⌈

[SWS\_EthSM\_00184]⌈

[SWS\_EthSM\_00083] ⌈

ETHSM\_STATE\_OFFLINE.⌋ ()

34 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

«module» EthSM

«module» TcpIp

> **EthSM Initial State: EthSM\_STATE\_ONLINE**

ETHSM\_STATE\_OFFLINE

[\[SWS\\_EthSM\\_00041\].](#page-37-4)⌋ ()

<span id="page-34-0"></span>**7.7 Error notification**

<span id="page-34-1"></span>Errors" in *SWS\_BSWGeneral.*

**7.8 Error classification**

<span id="page-34-2"></span>**7.8.1 Development Errors**

[SWS\_EthSM\_00200]⌈

[Figure 9-2\)](#page-49-0).

«module» BswM

«module» ComM

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_OFFLINE)

ETHSM\_STATE\_WAIT\_OFFLINE)

[EthSM\\_TcpIpModeIndication\(CtrlIdx, TcpIpState := TCPIP\\_STATE\\_OFFLINE\)](#page-49-0)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_OFFLINE)

COMM\_FULL\_COMMUNICATION or COMM\_NO\_COMMUNICATION.

BswM\_EthSM\_CurrentState(Network, CurrentState :=

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode := COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

The ComM needs the information about the communication states, e.g.

The BswM needs the information about the EthSM internal states, see

For details refer to the chapters 7.2.1 "Error classification" & 7.2.2 "Development

35 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

AUTOSAR CP R19-11

ETHSM\_STATE\_WAIT\_OFFLINE

EthIf\_SetControllerMode(CtrlIdx, CtrlMode = ETH\_MODE\_DOWN)

> EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

*Type or error Related error code Value [hex]*

Invalid pointer in parameter list ETHSM\_E\_PARAM\_POINTER 0x03

Invalid TcpIp state ETHSM\_E\_INVALID\_TCP\_IP\_MODE 0x05

*Long Description:* It shall be reported when the transceiver switches to "down" while

of communication request

WN)

VE)

PASS: Configuration dependent

ETHSM\_E\_INVALID\_NETWORK\_MODE 0x01

ETHSM\_E\_UNINIT 0x02

ETHSM\_E\_INVALID\_NETWORK\_HANDLE 0x04

ETHSM\_E\_PARAM\_CONTROLLER 0x07

communication has already been established and is requested because

FAIL During transition from ETHSM\_STATE\_ONLINE to

PASS During transition from ETHSM\_STATE\_ONHOLD to

ETHSM\_STATE\_ONHOLD, which is triggered by EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_DO

ETHSM\_STATE\_ONLINE, which is triggered by EthSM\_TrcvLinkStateChg(ETHTRCV\_LINK\_STATE\_ACTI

36 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

<span id="page-35-0"></span>⌋ ()

list

list

requested

initialized

⌋ ()

**7.8.2 Runtime Errors**

<span id="page-35-1"></span>There are no Runtime Errors

Invalid communication mode

EthSM module was not

Invalid parameter in parameter

Invalid parameter in parameter

<span id="page-35-2"></span>There are no transient faults.

**7.8.3 Transcient Faults**

**7.8.4 Production Errors**

*Recommended DTC:* N/A

*Secondary Parameters:* None

*MIL illumniation:* N/A

*Monitor Frequency* Continuous

*Detection Criteria:*

*Error Name:* ETHSM\_E\_LINK\_DOWN *Short Description:* Link down detection

<span id="page-35-3"></span>**7.8.5 Extended Production Errors**

There are no extended production errors.

*Time Required:* PRE\_FAIL: Immediately

[SWS\_EthSM\_00202]⌈

<span id="page-36-0"></span>**7.9 Commercial Off The Shelf stack usage**

**Variant 1 Variant 2**

**Socket Adapter**

**COTS Stack**

**COTS Driver**

<span id="page-36-1"></span>[SWS\_EthSM\_00078]⌈

the return value E\_OK.⌋ ()

A commercial off the shelf stack (COTS) shall be useable. The commercial stack is useable without adaptation (Variant 1 in [Figure 7-2\)](#page-36-1). However, the Ethernet State Manager is not able to control the Ethernet Interface Controller and Ethernet transceiver in this case. The commercial stack may be adapted for usage with the Ethernet Interface. In this case, the Ethernet State Manager is able to control both

**Socket Adapter**

**Adapted COTS Stack**

> **Ethernet Interface**

**Ethernet Driver**

Ethernet Interface Controller and Ethernet transceiver (Variant 2 in [Figure 7-2\)](#page-36-1).

37 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

**Figure 7-2: BSW stack architecture variants**

Ethernet physical medium

It is possible to set the Ethernet State Manager in a dummy mode (see chapter [10](#page-51-0) configuration specification). In this mode, the Ethernet State Manager doesn't support the API to the Ethernet interface. The API to the ComM is available but the functionality is deactivated. The function calls from the ComM will be answered with

AUTOSAR CP R19-11

**Non-AUTOSAR component**

**AUTOSAR component**

<span id="page-37-0"></span>**8 API specification**

*Module Header File Imported Type*

ComM Rte\_ComM\_Type.h ComM\_ModeType

ComStack\_Types ComStack\_Types.h NetworkHandleType

TcpIp TcpIp.h TcpIp\_StateType

OFFLINE -- EthSM is initialized in this state.

Rte\_Dem\_Type.h Dem\_EventIdType

Eth\_GeneralTypes.h Eth\_ModeType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

ComM requests COMM\_FULL\_COMMUNICATION in this state. Controller will be set to ACTIVE. EthSM waits for

IP communication is available ComM state COMM\_FULL\_

EthSM lost active transceiver link state, TcpIP state is still

Transceiver link state is ACTIVE EthSM waits for IP

Rte\_Dem\_Type.h Dem\_EventStatusType

Eth\_GeneralTypes.h EthTrcv\_LinkStateType

<span id="page-37-1"></span>**8.1 Imported types**

**[SWS\_EthSM\_91001]**⌈

Dem

Std

<span id="page-37-2"></span>⌋()

*Range*

Eth\_GeneralTypes

**8.2 Type definitions**

<span id="page-37-4"></span>**[SWS\_EthSM\_00041]**⌈

*Kind* Enumeration

<span id="page-37-3"></span>**8.2.1 EthSM\_NetworkModeStateType**

*Name* EthSM\_NetworkModeStateType

ETHSM\_STATE\_

ETHSM\_STATE\_ WAIT\_TRCVLINK --

ETHSM\_STATE\_ WAIT\_ONLINE --

ETHSM\_STATE\_ ONLINE --

ETHSM\_STATE\_ ONHOLD --

38 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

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

39 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

40 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

Std\_VersionInfoType\* versioninfo

<span id="page-39-2"></span>⌋(SRS\_BSW\_00405, SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

void EthSM\_GetVersionInfo (

<span id="page-39-0"></span>**8.3 Function definitions**

<span id="page-39-1"></span>asynchronous/synchronous behaviour.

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

<span id="page-40-0"></span>⌋(SRS\_BSW\_00407, SRS\_BSW\_00003)

*Service Name* EthSM\_RequestComMode

)

**8.3.3 EthSM\_RequestComMode**

**[SWS\_EthSM\_00050]**⌈

*Service ID [hex]* 0x05

*(inout)* None

*Parameters (out)* None

*Available via* EthSM.h

[SWS\_EthSM\_00051] ⌈

the return value is set to E\_OK.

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

41 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

Remark: The function reentrancy is limited to different network handles. Reentrancy for

The function EthSM\_RequestComMode checks the network handle of the request. It only accepts the request, if the network handle of the request is a handle contained in the EthSM configuration (configuration parameter EthSMNetworkHandle). In this case

If it is not contained in the configuration, the function denies the request. In this case the

The function EthSM\_RequestComMode shall report ETHSM\_E\_INVALID\_NETWORK\_HANDLE to the DET, if it does not accept the network

The function EthSM\_RequestComMode shall report ETHSM\_E\_INVALID\_NETWORK\_MODE to the DET, if it does not accept the ComM\_Mode

If the function EthSM\_RequestComMode accepts the function call, it shall store the communication mode for the network handle and the corresponding network mode switch of the state machine shall be initiated in the next main function cycle latest.⌋ ()

The function EthSM\_RequestComMode shall report ETHSM\_E\_UNINIT to the DET, if

The function EthSM\_RequestComMode shall accept SilentCom request from ComM and will return E\_OK. No error shall be reported to ComM in this case, though SilentCom

> Std\_ReturnType EthSM\_GetCurrentComMode ( NetworkHandleType NetworkHandle, ComM\_ModeType\* ComM\_ModePtr

return value is set to E\_NOT\_OK.⌋ ()

[SWS\_EthSM\_00052] ⌈

handle of the request.⌋ ()

[SWS\_EthSM\_00095] ⌈

[SWS\_EthSM\_00053] ⌈

[SWS\_EthSM\_00054] ⌈

[SWS\_EthSM\_00199]⌈

**[SWS\_EthSM\_00055]**⌈

*Service ID [hex]* 0x04

*(inout)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (out)* ComM\_Mode

*Syntax*

*Parameters* 

the EthSM is not initialized yet.⌋ (SRS\_BSW\_00406)

<span id="page-41-0"></span>is not available according to [SWS\\_EthSM\\_00087](#page-19-1)⌋ ()

**8.3.4 EthSM\_GetCurrentComMode**

)

*Service Name* EthSM\_GetCurrentComMode

of the request.⌋ ()

42 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

Ptr Pointer where to put out the current communication mode

*Parameters (in)* NetworkHandle Network handle whose current communication mode shall be

put out

*Return value* Std\_Return-

*Available via* EthSM.h

[SWS\_EthSM\_00057] ⌈

[SWS\_EthSM\_00058] ⌈

handle of the request.⌋ ()

[SWS\_EthSM\_00059] ⌈

[SWS\_EthSM\_00060] ⌈

**[SWS\_EthSM\_00190]**⌈

*Syntax*

<span id="page-42-0"></span>SRS\_BSW\_00003, SRS\_BSW\_00318)

<span id="page-42-1"></span>**8.4 Call-back notifications**

**8.4.1 EthSM\_CtrlModeIndication**

)

*Service Name* EthSM\_CtrlModeIndication

uint8 CtrlIdx,

the request.⌋ ()

⌋()

Type

network.

In this case the return value is set to E\_OK.

return value is set to E\_NOT\_OK.⌋ ()

E\_OK: Service accepted E\_NOT\_OK: Service denied

The function EthSM\_GetCurrentComMode checks the network handle of the service request. It only accepts the service, if the network handle of the request is a handle contained in the EthSM configuration (configuration parameter EthSMNetworkHandle).

If it is not contained in the configuration, the function denies the request. In this case the

The function EthSM\_GetCurrentComMode shall report ETHSM\_E\_INVALID\_NETWORK\_HANDLE to the DET, if it does not accept the network

The function EthSM\_GetCurrentComMode puts out the current communication mode for the network handle to the designated pointer of type ComM\_ModeType, if it accepts

Remark: Because the Ethernet hardware needs a certain time to proceed with the request and there is currently no notification mechanism specified, the real hardware mode and the mode notified by the EthSM might be different until the hardware is ready.

The function EthSM\_GetCurrentComMode shall report ETHSM\_E\_UNINIT to the DET, if the EthSM is not initialized yet. ⌋ (SRS\_BSW\_00406, SRS\_BSW\_00374,

*Description* This service shall put out the current communication mode of a Ethernet

43 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

void EthSM\_CtrlModeIndication (

Eth\_ModeType CtrlMode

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

**[SWS\_EthSM\_00109]**⌈

*Service ID [hex]* 0x06

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*(in)*

*[hex]* 0x09

*Sync/Async* Synchronous

*Reentrancy* Reentrant (only for different Ethernet controllers)

trigger functions.

<span id="page-43-0"></span>ErrorId parameter ETHSM\_E\_UNINIT.⌋ ()

**8.4.2 EthSM\_TrcvLinkStateChg**

*Service Name* EthSM\_TrcvLinkStateChg

)

CtrlIdx Ethernet Interface Controller whose mode has changed

Called when mode has been read out. Either triggered by previous EthIf\_Get

If the function EthSM\_CtrlModeIndication gets a CtrlIdx, which is not configured in the configuration of the EthSM module, it shall call the function Det\_ReportError with ErrorId parameter ETHSM\_E\_PARAM\_CONTROLLER.⌋ ()

If the EthSM module is not initialized, when the function EthSM\_CtrlModeIndication is called, then the function EthSM\_CtrlModeIndication shall call the function Det\_ReportError with

ControllerMode or by EthIf\_SetControllerMode call. Can directly be called within the

CtrlMode Notified Ethernet Interface Controller mode

44 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the

EthTrcv\_LinkStateType TransceiverLinkState

void EthSM\_TrcvLinkStateChg (

uint8 CtrlIdx,

Ethernet Interface

*Description* This service is called by the Ethernet Interface to report a transceiver link state

The function EthSM\_TrcvLinkStateChg shall report ETHSM\_E\_PARAM\_CONTROLLER to the DET, if it does not accept the CtrlIdx of the

If the function EthSM\_TrcvLinkStateChg does not report a DET error, it shall store the transceiver link state for the affected network handle and the corresponding network mode switch of the state machine shall be initiated in the next main function cycle latest.

The function EthSM\_TrcvLinkStateChg shall report ETHSM\_E\_UNINIT to the DET,

void EthSM\_TcpIpModeIndication (

TcpIp state is changed

TcpIp\_StateType TcpIpState

State Actual transceiver link state of the specific network handle

TransceiverLink

change.

<span id="page-44-0"></span>if the EthSM is not initialized yet.⌋ (SRS\_BSW\_00406)

uint8 CtrlIdx,

**8.4.3 EthSM\_TcpIpModeIndication**

)

TcpIp

*Service Name* EthSM\_TcpIpModeIndication

*Parameters* 

⌋()

⌋ ()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* EthSM.h

[SWS\_EthSM\_00112] ⌈

[SWS\_EthSM\_00114] ⌈

[SWS\_EthSM\_00115] ⌈

**[SWS\_EthSM\_00110]**⌈

*Service ID [hex]* 0x08

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

function call.⌋ ()

45 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

State Actual TcpIp state of the specific network handle

CtrlIdx EthIf controller index to identify the communication network where the

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* None

[SWS\_EthSM\_00116] ⌈

[SWS\_EthSM\_00118] ⌈

[SWS\_EthSM\_00119] ⌈

[SWS\_EthSM\_00120] ⌈

<span id="page-45-1"></span>reentrant.

<span id="page-45-0"></span>**8.5 Scheduled functions**

**8.5.1 EthSM\_MainFunction**

*Service Name* EthSM\_MainFunction

*Syntax* void EthSM\_MainFunction ( void

**[SWS\_EthSM\_00035]**⌈

being in the allowed range.

offline).

ErrorId parameter ETHSM\_E\_PARAM\_CONTROLLER.⌋ ()

ETHSM\_E\_INVALID\_TCP\_IP\_MODE to the DET.⌋ ()

DET, if the EthSM is not initialized yet.⌋ (SRS\_BSW\_00406)

*Available via* EthSM\_TcpIp.h

46 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

*Description* This service is called by the TcpIp to report the actual TcpIp state (e.g. online,

If the function EthSM\_TcpIpModeIndication gets a CtrlIdx, which is not configured in the configuration of the EthSM module, it shall call the function Det\_ReportError with

If development error detection is enabled, the parameter TcpIpState shall be checked for

In case it is outside of the allowed range, the function EthSM\_TcpIpModeIndication shall ignore the state indication and report development error

If the function EthSM\_TcpIpModeIndication accepts the function call, it shall store the TcpIp state for the affected network handle and the corresponding network mode switch of the state machine shall be initiated in the next main function cycle latest.⌋ ()

The function EthSM\_TcpIpModeIndication shall report ETHSM\_E\_UNINIT to the

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

)

*Description* Cyclic Main Function which is called from the Scheduler.

The function EthSM\_MainFunction shall be called cyclically with a fixed cycle time. The cycle time could be defined via the configuration parameter

The main function of the EthSM module shall operate the effects of the EthSM state machine, which the EthSM module shall implement for each configured network. ⌋()

The EthSM shall monitor the requested and current state of the Ethernet Interface Controller. If the EthSM detects a mismatch, it shall bring the hardware back to the corresponding state. (i.e. FullCOM requires the state ETH\_MODE\_ACTIVE; NoCom

<span id="page-46-1"></span>In this chapter all interfaces required from other modules are listed.

*File Description*

BswM\_

*Service ID [hex]* 0x01

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

[SWS\_EthSM\_00093] ⌈

[SWS\_EthSM\_00197] ⌈

[SWS\_EthSM\_00198] ⌈

<span id="page-46-0"></span>requires ETH\_MODE\_DOWN) ⌋()

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**[SWS\_EthSM\_91002]**⌈

*API Function Header* 

the module.

BswM\_EthSM\_- CurrentState

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available via* EthSM\_SchM.h

ETHSM\_MAIN\_FUNCTION\_PERIOD. ⌋ ()

47 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

EthSM.h Function called by EthSM to indicate its current state.

This chapter defines all interfaces which are required to fulfill the core functionality of

Indication of the actual bus mode by the corresponding Bus State Manager. ComM shall propagate the indicated state to the users

information to the Dem. BSW modules calling Dem\_SetEventStatus

By this API service the TCP/IP stack is requested to change the Tcp Ip state of the communication network identified by EthIf controller

Called by SW-Cs or BSW modules to report monitor status

with means of the RTE and BswM.

can safely ignore the return value.

This chapter defines all interfaces which are required to fulfill an optional functionality

Det\_ReportError Det.h Service to report development errors.

EthIf\_GetControllerMode EthIf.h Obtains the state of the indexed controller

ControllerMode EthIf.h Enables / disables the indexed controller

index.

*API Function Header File Description*

ComM\_BusSM\_-

Dem\_SetEvent-

TcpIp\_Request-

of the module.

EthIf\_Set-

<span id="page-47-0"></span>⌋()

⌋()

ModeIndication ComM.h

Status Dem.h

ComMode TcpIp.h

**8.6.2 Optional Interfaces**

**[SWS\_EthSM\_91003]**⌈

48 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

EthIf\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

> EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_ACTIVE)

EthSM\_TrcvLinkStateChg(NetworkHandle,

TransceiverLinkState := ETHTRCV\_LINK\_STATE\_ACTIVE)

«module» EthSM

<span id="page-48-0"></span>**9 Sequence diagrams**

**EthSM Initial State: EthSM\_STATE\_OFFLINE**

ETHSM\_STATE\_WAIT\_TRCVLINK

ETHSM\_STATE\_WAIT\_ONLINE

ETHSM\_STATE\_ONLINE

«module» BswM

«module» ComM

BswM\_EthSM\_CurrentState(Network, CurrentState : = ETHSM\_STATE\_WAIT\_TRCVLINK)

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_ONLINE)

EthSM\_TcpIpModeIndication(CtrlIdx, TcpIpState := TCPIP\_STATE\_ONLINE)

> BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_ONLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_ONLINE)

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode := COMM\_FULL\_COMMUNICATION)

«module» TcpIp

49 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_FULL\_COMMUNICATION)

<span id="page-48-1"></span>**Figure 9-1: Network mode state machine – transition from no to full communication**

AUTOSAR CP R19-11

«module» EthSM

<span id="page-49-0"></span>«module» TcpIp

> **EthSM Initial State: EthSM\_STATE\_ONLINE**

ETHSM\_STATE\_OFFLINE

«module» BswM

«module» ComM

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_OFFLINE)

ETHSM\_STATE\_WAIT\_OFFLINE)

EthSM\_TcpIpModeIndication(CtrlIdx, TcpIpState := TCPIP\_STATE\_OFFLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_OFFLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState :=

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode := COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

**Figure 9-2: Network mode state machine – transition from full to no communication**

50 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

AUTOSAR CP R19-11

ETHSM\_STATE\_WAIT\_OFFLINE

EthIf\_SetControllerMode(CtrlIdx, CtrlMode = ETH\_MODE\_DOWN)

> EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

ETHSM\_STATE\_ONHOLD

ETHSM\_STATE\_OFFLINE

EthIf\_SetControllerMode(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

EthSM\_CtrlModeIndication(CtrlIdx, CtrlMode := ETH\_MODE\_DOWN)

ETHSM\_STATE\_WAIT\_TRCVLINK

«module» EthSM

EthSM\_TrcvLinkStateChg(NetworkHandle, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_DOWN)

EthSM\_TrcvLinkStateChg(NetworkHandle, TransceiverLinkState := ETHTRCV\_LINK\_STATE\_ACTIVE)

<span id="page-50-0"></span>«module» TcpIp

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

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_ONHOLD)

BswM\_EthSM\_CurrentState(Network, CurrentState :=

TcpIp\_RequestComMode(return, CtrlIdx, State := TCPIP\_STATE\_ONLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState :=

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_WAIT\_TRCVLINK)

ETHSM\_STATE\_ONHOLD)

ETHSM\_STATE\_ONLINE)

EthSM\_TcpIpModeIndication(CtrlIdx, TcpIpState := TCPIP\_STATE\_OFFLINE)

TcpIp\_RequestComMode(CtrlIdx, State := TCPIP\_STATE\_OFFLINE)

BswM\_EthSM\_CurrentState(Network, CurrentState := ETHSM\_STATE\_OFFLINE)

ETHSM\_STATE\_ONHOLD

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

EthSM\_RequestComMode(NetworkHandle, ComM\_Mode :=COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(Channel, ComMode := COMM\_NO\_COMMUNICATION)

51 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

**Figure 9-3: Network mode state machine – sub state ONHOLD**

AUTOSAR CP R19-11

<span id="page-51-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

comprehension.

*SWS\_BSWGeneral.*

**10.2.1 Configuration Tool**

*Module Name EthSM*

*Post-Build Variant Support* false

EthSMNetwork 1..\*

[SWS\_EthSM\_00081]⌈

**10.2.2 EthSM**

*Included Containers* 

EthSM.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

A configuration tool will create a configuration structure that is understood by the

<span id="page-51-1"></span>Chapter 10.3 specifies published information of the module EthSM.

<span id="page-51-2"></span>**10.2Containers and configuration parameters**

*SWS Item* **ECUC\_EthSM\_00108 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

<span id="page-51-3"></span>meanings of the parameters describe Chapters [7](#page-17-0) and Chapter [8.](#page-37-0)

<span id="page-51-4"></span>EthSM.⌋ (SRS\_BSW\_00159, SRS\_BSW\_00424, SRS\_BSW\_00425)

*Module Description* Configuration of the Ethernet State Manager

52 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

EthSMGeneral 1 This container contains the global parameter of the Ethernet State Manager.

assigned to an Ethernet network.

This container contains the Ethernet network-specific parameters of each Ethernet network. It also contains the reference to combination of controller and transceiver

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

*SWS Item* **ECUC\_EthSM\_00063 :** 

*SWS Item* **ECUC\_EthSM\_00065 :**  *Name* EthSMDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSM\_00079 :** 

Manager.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* EthSMGeneral

*Parent Container* EthSMGeneral

*Parent Container* EthSM

+container

<span id="page-52-0"></span>**10.2.3 EthSMGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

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

53 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

AUTOSAR CP R19-11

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

<span id="page-53-0"></span>**10.2.4 EthSMNetwork**

*Configuration Parameters* 

*Description* 

*Default value* false *Post-Build Variant Value* false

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

*Parent Container* EthSM

*Description* Disables the API to the EthIf. The API to the ComM is available but the

*Description* Specifies the period in seconds that the MainFunction has to be triggered

answered with the return value E\_OK.

*Link time* -- *Post-build time* --

functionality is deactivated. The function calls from the ComM will be

54 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

This container contains the Ethernet network-specific parameters of each

Ethernet network. It also contains the reference to combination of controller and transceiver assigned to an Ethernet network.

*SWS Item* **ECUC\_EthSM\_00068 :** 

*Parent Container* EthSMNetwork

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

s

*Description* 

*Configuration Parameters* 

EthSMDemEventParameterRef

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-54-0"></span>**10.2.5 EthSMDemEventParameterRefs**

*Parent Container* EthSMNetwork

*SWS Item* **ECUC\_EthSM\_00106 :** 

*SWS Item* **ECUC\_EthSM\_00107 :**  *Name* ETHSM\_E\_LINK\_DOWN

*Parent Container* EthSMDemEventParameterRefs

*Container Name* EthSMDemEventParameterRefs

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthSMNetwork

*SWS Item* **ECUC\_EthSM\_00105 :**  *Name* EthSMEthIfControllerRef

*Name* EthSMComMNetworkHandleRef

*Type* Symbolic name reference to [ ComMChannel ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ EthIfController ]

*Value Configuration Class Pre-compile time* X All Variants

0..1

specific error references.

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Description* Reference to EthIfCtrl container where a ETH controller and

*Link time* -- *Post-build time* --

transceiver (optional) combination is configured.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can

be extended by vendor-specific error references.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error occurs. The EventId is taken from the referenced

*Description* Unique handle to identify one certain Ethernet network. Reference to one of the network handles configured for the ComM.

55 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

*Description* Reference to configured DEM event to report bus off errors for this Eth

network.

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

*Pre-compile time* X All Variants

*Multiplicity* 0..1

*Scope / Dependency* scope: local

**10.3Published Information**

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

<span id="page-55-0"></span>*No Included Containers* 

*Class* 

56 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -

<span id="page-56-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00334)

**[SWS\_EthSM\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00170, SRS\_BSW\_00395, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00438, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00369, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00343, SRS\_BSW\_00160, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00373, SRS\_BSW\_00314, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00328, SRS\_BSW\_00377, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00331, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341,

57 of 57 Document ID 415: AUTOSAR\_SWS\_EthernetStateManager - AUTOSAR confidential -