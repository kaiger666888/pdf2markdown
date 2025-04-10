Reclassification of some errors

EOUT to Runtime Error

with Default Error Tracer

specified more precisely

API for ECU passive mode

 Baudrate change without reinitialisation, if possible

ECU passive mode clarified and

Development Error Tracer replaced

Bus-off recovery time dependencies

 Optional interface to check and to change baudrate removed

Interface handling to CanIf module

Interface handling to ComM module

CANSM\_E\_MODE\_REQUEST\_TIM

Editorial changes

Provide DeInit-API

Editorial changes

activation

improved

improved

Moved

fixed

1 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of CAN State

Manager

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 253

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

 Introduction of random delays Re-Request of ComMode

conditions

removed

Editorial changes

documentation

mode handling

of BusOff

behaviour

error report

items

ComM and CanSM

partial networking

Changed handling for bus

on the Bus after BusOff

Add WakeupValidation to avoid race

Adapt Bus Off Recovery and NM

Mileading timing row removed in

Removed chapter(s) on change

Support Pretended Networking

 Changed concept to setup baudrate Initialization Sequence between

Do not send WUF as First Message

CanSm\_TxTimeoutExeption in case

deinitialisation according to AR3.x

New API and handling to change the

recovery and related production

 Comprehensive revision of all state machine diagrams and SWS-ID-

 Changed classification of production errors and development errors Solve conflicts of SWS-ID items with the conformance test specification

baudrate of a CAN network Changed handling for bus-off

Added new handling to support

state synchronization

CanSM\_MainFunction

Dependency to DCM module

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

Configurable Bus-Off revovery with

 Control of PDU channel modes completely shifted from CanIf to

VMM/AMM Concept related

 Asynchronous handling of CAN network mode transitions

and CAN controller mode

of non atomic software

Legal disclaimer revised

Legal disclaimer revised

Initial Release

based recovery

CanSM module

to BswM)

notifications)

CAN TX confirmation instead of time

changes (PDU group control shifted

(consideration of CAN Transceiver

 Solution of Document Improvement issues reported by TO (e. g. split up

requirements, textual requirements instead of only a state diagram)

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

3 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

4 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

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

7.2.18 [Effect: E\\_BR\\_END\\_SILENT\\_COM](#page-29-1) ..................................................... 30 7.2.19 [Effect: E\\_SILENT\\_TO\\_FULL\\_COM....................................................](#page-29-2) 30 7.2.20 [Sub state machine CANSM\\_BSM\\_WUVALIDATION..........................](#page-30-0) 31 7.2.21 [Sub state machine: CANSM\\_BSM\\_S\\_PRE\\_NOCOM](#page-33-0) ........................ 34 7.2.22 [Sub state machine: CANSM\\_BSM\\_S\\_SILENTCOM\\_BOR.................](#page-93-0) 94 7.2.23 [Sub state machine: CANSM\\_BSM\\_S\\_PRE\\_FULLCOM](#page-95-0) ..................... 96 7.2.24 [Sub state machine CANSM\\_BSM\\_S\\_FULLCOM](#page-98-0) ............................... 99 7.2.25 [Sub state machine: CANSM\\_BSM\\_S\\_CHANGE\\_BAUDRATE.........](#page-106-0) 107 7.3 [Error classification....................................................................................](#page-109-0) 110 7.3.1 Development Errors [..........................................................................](#page-110-0) 111 7.3.2 [Runtime Errors..................................................................................](#page-110-1) 111 7.3.3 Transient Faults [................................................................................](#page-111-0) 112 7.3.4 Production Errors [..............................................................................](#page-111-1) 112 7.3.5 Extended Production Errors [..............................................................](#page-111-2) 112 7.4 Pretended Networking function [................................................................](#page-111-3) 112 7.4.1 Activation [..........................................................................................](#page-111-4) 112 7.4.2 Deactivation [......................................................................................](#page-112-0) 113 7.5 [ECU online active / passive mode............................................................](#page-112-1) 113 7.6 [Error detection..........................................................................................](#page-112-2) 113 7.7 Error notification [.......................................................................................](#page-112-3) 113 7.8 [Non-functional design rules......................................................................](#page-113-0) 114

8 [API specification..............................................................................................](#page-114-0) 115

8.1 [Imported types..........................................................................................](#page-114-1) 115 8.2 Type definitions [........................................................................................](#page-115-0) 116 8.2.1 [CanSM\\_StateType............................................................................](#page-115-1) 116 8.2.2 [CanSM\\_ConfigType..........................................................................](#page-115-2) 116 8.2.3 CanSM\_BswMCurrentStateType [......................................................](#page-115-3) 116 8.3 Function definitions [..................................................................................](#page-116-0) 117 8.3.1 CanSM\_Init [.......................................................................................](#page-116-1) 117 8.3.2 [CanSM\\_DeInit...................................................................................](#page-116-2) 117 8.3.3 CanSM\_RequestComMode [..............................................................](#page-117-0) 118 8.3.4 [CanSM\\_GetCurrentComMode..........................................................](#page-118-0) 119 8.3.5 CanSM\_StartWakeupSource [............................................................](#page-119-0) 120 8.3.6 CanSM\_StopWakeupSource [............................................................](#page-120-0) 121 8.3.7 [Optional.............................................................................................](#page-122-0) 123 8.3.8 Call-back notifications [.......................................................................](#page-125-0) 126 8.3.9 [CanSM\\_ControllerBusOff..................................................................](#page-125-1) 126 8.3.10 [CanSM\\_ControllerModeIndication](#page-126-0) .................................................... 127 8.3.11 [CanSM\\_TransceiverModeIndication](#page-126-1) ................................................. 127 8.3.12 [CanSM\\_TxTimeoutException............................................................](#page-127-0) 128 8.3.13 [CanSM\\_ClearTrcvWufFlagIndication](#page-127-1) ................................................ 128 8.3.14 [CanSM\\_CheckTransceiverWakeFlagIndication................................](#page-128-0) 129 8.3.15 CanSM\_ConfirmPnAvailability [..........................................................](#page-129-0) 130 8.3.16 [CanSM\\_CurrentIcomConfiguration](#page-129-1) ................................................... 130 8.4 [Scheduled functions.................................................................................](#page-130-0) 131 8.4.1 [CanSM\\_MainFunction.......................................................................](#page-130-1) 131 8.5 [Expected Interfaces..................................................................................](#page-130-2) 131 8.5.1 Mandatory Interfaces [........................................................................](#page-130-3) 131 8.5.2 Optional Interfaces [............................................................................](#page-131-0) 132

6 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

8.5.3 Configurable Interfaces [.....................................................................](#page-132-0) 133

9 Sequence diagrams [........................................................................................](#page-133-0) 134

10 [Configuration specification...........................................................................](#page-135-0) 136

11 [CanSM unspecific / not applicable requirements](#page-145-0) ......................................... 146

10.1 How to read this chapter [..........................................................................](#page-135-1) 136 10.2 [Containers and configuration parameters](#page-135-2) ................................................ 136 10.2.1 CanSM [..............................................................................................](#page-135-3) 136 10.2.2 [CanSMConfiguration.........................................................................](#page-135-4) 136 10.2.3 CanSMGeneral [.................................................................................](#page-136-0) 137 10.2.4 [CanSMManagerNetwork...................................................................](#page-140-0) 141 10.2.5 [CanSMController...............................................................................](#page-142-0) 143 10.2.6 CanSMDemEventParameterRefs [.....................................................](#page-143-0) 144 10.3 [Published Information...............................................................................](#page-144-0) 145

9.1 [Sequence diagram CanSm\\_StartCanController.......................................](#page-133-1) 134 9.2 [Sequence diagram CanSm\\_StopCanController.......................................](#page-134-0) 135

7 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CAN State Manager

8 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module CAN State Manager.

Abstraction Layer and the System Service Layer.

System Services EcuM Dem ComM

This specification describes the functionality, API and the configuration for the

The AUTOSAR BSW stack specifies for each communication bus a bus specific state manager. This module shall implement the control flow for the respective bus. Like shown in the figure below, the CAN State Manager (CanSM) is a member of the Communication Service Layer. It interacts with the Communication Hardware

> AUTOSAR COM

IPDU multiplexer

> CAN Transceiver Driver

**Figure 1-1: Layered Software Architecture from CanSM point of view**

Communication Services

DCM Diagnostic Com. Manager

CAN Transport Protocol

Communication Hardware Abstraction

CAN Interface

Driver for ext. CAN ASIC

PDU Router

AUTOSAR CP Release 4.4.0

CAN NM

Generic NM Interface / NM GW

9 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

**Description:**

API Application Program Interface

CAN Controller Area Network

CanSM CAN State Manager ComM Communication Manager DEM Diagnostic Event Manager

DET Default Error Tracer EcuM ECU State Manager PDU Protocol Data Unit

SchM BSW Scheduler

SWC Software Component

BswM Basic Software Mode Manager

BSW Basic Software

CanIf CAN Interface

RX Receive TX Transmit

**Abbreviation / Acronym:**

10 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-9-0"></span>**3 Related documentation**

[1] List of Basic Software Modules

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Specification of ECU Configuration

[5] Specification of Standard Types

[7] Requirements on CAN AUTOSAR\_SRS\_CAN.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

[8] Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement.pdf

<span id="page-9-4"></span>[9] Specification of CAN Transceiver Driver

<span id="page-9-2"></span>[11] Specification of ECU State Manager

AUTOSAR\_SWS\_COMManager.pdf

AUTOSAR\_SWS\_CANTransceiverDriver.pdf

<span id="page-9-3"></span>[10] Specification of Communication Manager

[6] Specification of Communication Stack Types

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-9-5"></span>[3] General Requirements on Basic Software Modules

AUTOSAR\_TR\_BSWModuleList.pdf

<span id="page-9-1"></span>**3.1 Input documents** 

11 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[21\]](#page-10-2) (SWS

AUTOSAR\_SWS\_ECUStateManager.pdf

<span id="page-10-4"></span>[13] Specification of CAN Interface AUTOSAR\_SWS\_CANInterface.pdf

<span id="page-10-3"></span>[14] Specification of BSW Scheduler AUTOSAR\_SWS\_BSW\_Scheduler.pdf

[15] Specification of Default Error Tracer

[17] Vehicle and Application Mode Management Concept (internal)

<span id="page-10-7"></span>[19] Specification of CAN Network Management, AUTOSAR\_SWS\_Can\_NM.pdf

<span id="page-10-6"></span>[18] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager.pdf

[20] Specification of Diagnostic Communication Manager

<span id="page-10-2"></span>[21] General Specification of Basic Software Modules

BSW General), which is also valid for CAN State Manager.

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-10-0"></span>**3.2 Related standards and norms**

<span id="page-10-1"></span>**3.3 Related specification**

None

AUTOSAR\_SWS\_DiagnosticCommunicationManager.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[16] Debugging Concept (internal)

<span id="page-10-5"></span>[12] Specification of Diagnostics Event Manager

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

12 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

Thus, the specification SWS BSW General shall be considered as additional and

required specification for CAN State Manager.

13 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-12-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

The CanSM module can be used for CAN communication only. Its task is to operate with the CanIf module to control one ore multiple underlying CAN Controllers and CAN Transceiver Drivers. Other protocols than CAN (i.e. LIN or FlexRay) are not

The CAN State Manager module can be used for all domain applications whenever

<span id="page-12-1"></span>**4.1 Limitations**

the CAN protocol is used.

<span id="page-12-2"></span>supported.

«module» Dem

Dem\_SetEventStatus

«realize»

«mandatory»

«realize» «optional»

«mandatory»

«realize» «use» «realize»

14 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-13-0"></span>**5 Dependencies to other modules**

the CanSM module requires from other modules.

«module» EcuM

«mandatory»

«realize»

CanSM\_Init

«optional»

«realize»

CanSM\_Cbk

«realize»

CanSM\_ComM

«realize»

«module» CanIf

<span id="page-13-1"></span>**5.1 ECU State Manager (EcuM)**

**5.2 BSW Scheduler (SchM)**

specification of this module).

«optional»

«configurable»

ComM\_BusSM

«realize»

«mandatory»

CanIf\_CanSm

«mandatory»

«realize»

<span id="page-13-2"></span>module).

«module» ComM

The next sections give a brief description of configuration information and services

«module» BswM

CanSM BswM\_CanSM\_CurrentState

«mandatory»

«realize»

CanSM\_TxTimeoutException

«realize»

«optional»

«module» SchM

BswM\_CanSM\_CurrentIcomConfiguration CanSM\_EcuMWakeUpValidation

«module» CanSM

«mandatory»

«module» CanNm

**Figure 5-1: Module dependencies of the CanSM module**

module for the CAN wakeup validation (refer to [\[11\]](#page-9-2) for a detailed specification of this

The BSW Scheduler module calls the main function of the CanSM module, which is necessary for the cyclic processes of the CanSM module (refer to [\[14\]](#page-10-3) for a detailed

The EcuM module initializes the CanSM module and interacts with the CanSM

CanNm\_ConfirmPnAvailability

«realize»

AUTOSAR CP Release 4.4.0

«module» Det

Det\_ReportError

15 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral*

<span id="page-14-0"></span>**5.3 Communication Manager (ComM)**

[\[10\]](#page-9-3) for a detailed specification of this module).

[\[13\]](#page-10-4) for a detailed specification of this module).

**5.5 Diagnostic Event Manager (DEM)**

<span id="page-14-3"></span>to [\[12\]](#page-10-5) for a detailed specification of this module).

<span id="page-14-4"></span>[\[18\]](#page-10-6) for a detailed specification of this module).

**5.8 Default Error Tracer (DET)**

**5.9 File structure**

<span id="page-14-7"></span>**5.9.1 Code file structure**

**5.7 CAN Network Management (CanNm)**

**5.6 Basic Software Mode Manager (BswM)**

<span id="page-14-1"></span>the ComM module.

**5.4 CAN Interface (CanIf)**

The ComM module uses the API of the CanSM module to request communication modes of CAN networks, which are identified with unique network handles (refer to

The CanSM module notifies the current communication mode of its CAN networks to

The CanSM module uses the API of the CanIf module to control the operating modes of the CAN controllers and CAN transceivers assigned to the CAN networks (refer to

The CanSM module reports bus specific production errors to the DEM module (refer

The CanSM need to notify bus specific mode changes to the BswM module (refer to

The CanSM module needs to notify the partial network availability to the CanNm module and shall handle notified CanNm timeout exceptions in case of partial

The CanSM module reports development and runtime errors to the DET module. Development Errors are only reported if development error handling is switched on

<span id="page-14-6"></span>by configuration (refer to [15] for a detailed specification of this module).

<span id="page-14-5"></span>networking (ref. to [\[19\]](#page-10-7) for a detailed specification of this module).

<span id="page-14-2"></span>The CanIf module notifies the CanSM module about peripheral events.

16 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-15-0"></span>**5.9.2 Header file structure**

**5.9.3 Version check**

<span id="page-15-1"></span>CanSM\_Init.⌋ (SRS\_BSW\_00447)

**[SWS\_CanSM\_00008]** ⌈ The header file CanSM.h shall export CanSM module

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

specific types and the APIs CanSM\_GetVersionInfo and

SWS\_CanSM\_00024, SWS\_CanSM\_00374

SWS\_CanSM\_00023, SWS\_CanSM\_00596

SWS\_CanSM\_00064, SWS\_CanSM\_00189, SWS\_CanSM\_00190, SWS\_CanSM\_00235

SWS\_CanSM\_00023, SWS\_CanSM\_00596

SWS\_CanSM\_00064, SWS\_CanSM\_00189, SWS\_CanSM\_00190, SWS\_CanSM\_00235

SWS\_CanSM\_00023, SWS\_CanSM\_00597

SWS\_CanSM\_00023, SWS\_CanSM\_00596

SWS\_CanSM\_00023, SWS\_CanSM\_00596

SWS\_CanSM\_00023, SWS\_CanSM\_00184,

SWS\_CanSM\_91001

SWS\_CanSM\_00654

SWS\_CanSM\_00660

SWS\_CanSM\_00596

17 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-16-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules

SRS\_BSW\_00101 The Basic Software

SRS\_BSW\_00333 For each callback

not

SRS\_BSW\_00336 Basic SW module shall

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00359 All AUTOSAR Basic

SRS\_BSW\_00369 All AUTOSAR Basic

SRS\_BSW\_00400 Parameter shall be

SRS\_BSW\_00404 BSW Modules shall

SRS\_BSW\_00405 BSW Modules shall

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00337 Classification of

**Requirement Description Satisfied by**

shall provide version and identification information

Module shall be able to initialize variables and hardware in a separate initialization function

function it shall be specified if it is called from interrupt context or

be able to shutdown

development errors

AUTOSAR Basic Software Modules shall

Software Modules callback functions shall avoid return types other than void if possible

Software Modules shall not return specific development error codes

selected from multiple sets of parameters after code has been loaded

support post-build configuration

support multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the

be void

via the API

and started

functions implemented by

SWS\_CanSM\_00024, SWS\_CanSM\_00374

SWS\_CanSM\_00023, SWS\_CanSM\_00596

SWS\_CanSM\_00498, SWS\_CanSM\_00522,

SWS\_CanSM\_00065, SWS\_CanSM\_00167

SWS\_CanSM\_00065, SWS\_CanSM\_00167

SWS\_CanSM\_00023, SWS\_CanSM\_00597

SWS\_CanSM\_00062, SWS\_CanSM\_00065, SWS\_CanSM\_00167, SWS\_CanSM\_00182, SWS\_CanSM\_00183, SWS\_CanSM\_00186, SWS\_CanSM\_00187, SWS\_CanSM\_00188, SWS\_CanSM\_00266, SWS\_CanSM\_00278, SWS\_CanSM\_00282, SWS\_CanSM\_00284, SWS\_CanSM\_00360, SWS\_CanSM\_00369, SWS\_CanSM\_00370, SWS\_CanSM\_00371, SWS\_CanSM\_00372, SWS\_CanSM\_00385, SWS\_CanSM\_00399, SWS\_CanSM\_00410, SWS\_CanSM\_00422, SWS\_CanSM\_00423, SWS\_CanSM\_00425, SWS\_CanSM\_00426, SWS\_CanSM\_00427, SWS\_CanSM\_00428, SWS\_CanSM\_00429, SWS\_CanSM\_00430, SWS\_CanSM\_00431, SWS\_CanSM\_00432, SWS\_CanSM\_00433, SWS\_CanSM\_00434, SWS\_CanSM\_00436, SWS\_CanSM\_00437, SWS\_CanSM\_00438, SWS\_CanSM\_00439, SWS\_CanSM\_00440, SWS\_CanSM\_00441, SWS\_CanSM\_00442, SWS\_CanSM\_00443, SWS\_CanSM\_00444, SWS\_CanSM\_00445, SWS\_CanSM\_00446, SWS\_CanSM\_00447,

SWS\_CanSM\_00605

SWS\_CanSM\_00008

SWS\_CanSM\_00664

18 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

BSW module is called

out the version information of a dedicated module implementation

provide a function to read

pointer to a configuration structure as single

status information is done within the DEM

processing functions shall not be allowed to enter a wait state

description template shall provide means to model the defined trigger conditions of schedulable

be defined in a structure

structure of BSW Modules Implementing

Autosar Service

extended production

shall offer a network abstract API to upper

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00424 BSW module main

SRS\_BSW\_00425 The BSW module

parameter

objects

errors

layer

SRS\_Can\_01142 The CAN State Manager

SRS\_BSW\_00438 Configuration data shall

SRS\_BSW\_00447 Standardizing Include file

SRS\_BSW\_00466 Classification of

SWS\_CanSM\_00448, SWS\_CanSM\_00449, SWS\_CanSM\_00450, SWS\_CanSM\_00451, SWS\_CanSM\_00452, SWS\_CanSM\_00453, SWS\_CanSM\_00454, SWS\_CanSM\_00455, SWS\_CanSM\_00456, SWS\_CanSM\_00457, SWS\_CanSM\_00458, SWS\_CanSM\_00459, SWS\_CanSM\_00460, SWS\_CanSM\_00461, SWS\_CanSM\_00462, SWS\_CanSM\_00463, SWS\_CanSM\_00464, SWS\_CanSM\_00465, SWS\_CanSM\_00466, SWS\_CanSM\_00467, SWS\_CanSM\_00468, SWS\_CanSM\_00469, SWS\_CanSM\_00470, SWS\_CanSM\_00471, SWS\_CanSM\_00472, SWS\_CanSM\_00473, SWS\_CanSM\_00474, SWS\_CanSM\_00475, SWS\_CanSM\_00476, SWS\_CanSM\_00477, SWS\_CanSM\_00478, SWS\_CanSM\_00479, SWS\_CanSM\_00480, SWS\_CanSM\_00483, SWS\_CanSM\_00484, SWS\_CanSM\_00485, SWS\_CanSM\_00486, SWS\_CanSM\_00487, SWS\_CanSM\_00488, SWS\_CanSM\_00489, SWS\_CanSM\_00490, SWS\_CanSM\_00491, SWS\_CanSM\_00492, SWS\_CanSM\_00493, SWS\_CanSM\_00494, SWS\_CanSM\_00495, SWS\_CanSM\_00496, SWS\_CanSM\_00497, SWS\_CanSM\_00499, SWS\_CanSM\_00500, SWS\_CanSM\_00502, SWS\_CanSM\_00503, SWS\_CanSM\_00504, SWS\_CanSM\_00505, SWS\_CanSM\_00506, SWS\_CanSM\_00507, SWS\_CanSM\_00508, SWS\_CanSM\_00509, SWS\_CanSM\_00510, SWS\_CanSM\_00511, SWS\_CanSM\_00512, SWS\_CanSM\_00514, SWS\_CanSM\_00515, SWS\_CanSM\_00517, SWS\_CanSM\_00518, SWS\_CanSM\_00521, SWS\_CanSM\_00523, SWS\_CanSM\_00524, SWS\_CanSM\_00525, SWS\_CanSM\_00526, SWS\_CanSM\_00527, SWS\_CanSM\_00528, SWS\_CanSM\_00529, SWS\_CanSM\_00530, SWS\_CanSM\_00531, SWS\_CanSM\_00532, SWS\_CanSM\_00533, SWS\_CanSM\_00534, SWS\_CanSM\_00535, SWS\_CanSM\_00536, SWS\_CanSM\_00538, SWS\_CanSM\_00540, SWS\_CanSM\_00541, SWS\_CanSM\_00542, SWS\_CanSM\_00543, SWS\_CanSM\_00550, SWS\_CanSM\_00555, SWS\_CanSM\_00556, SWS\_CanSM\_00557, SWS\_CanSM\_00558, SWS\_CanSM\_00561, SWS\_CanSM\_00569, SWS\_CANSM\_00575, SWS\_CanSM\_00576, SWS\_CanSM\_00577, SWS\_CanSM\_00578, SWS\_CanSM\_00579, SWS\_CanSM\_00580, SWS\_CanSM\_00581, SWS\_CanSM\_00582, SWS\_CanSM\_00584, SWS\_CanSM\_00586, SWS\_CanSM\_00587, SWS\_CanSM\_00588, SWS\_CanSM\_00589, SWS\_CanSM\_00590, SWS\_CanSM\_00591, SWS\_CanSM\_00593, SWS\_CanSM\_00594, SWS\_CanSM\_00595, SWS\_CanSM\_00599, SWS\_CanSM\_00600, SWS\_CanSM\_00602, SWS\_CanSM\_00603, SWS\_CanSM\_00604, SWS\_CanSM\_00607, SWS\_CanSM\_00608, SWS\_CanSM\_00623, SWS\_CanSM\_00624, SWS\_CanSM\_00625,

19 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

SWS\_CanSM\_00626, SWS\_CanSM\_00627, SWS\_CanSM\_00628, SWS\_CanSM\_00629, SWS\_CanSM\_00630, SWS\_CanSM\_00631, SWS\_CanSM\_00632, SWS\_CanSM\_00633, SWS\_CanSM\_00634, SWS\_CanSM\_00635, SWS\_CanSM\_00636, SWS\_CanSM\_00639, SWS\_CanSM\_00641, SWS\_CanSM\_00642, SWS\_CanSM\_00651, SWS\_CanSM\_00653

SWS\_CanSM\_00600, SWS\_CanSM\_00602, SWS\_CanSM\_00603, SWS\_CanSM\_00604, SWS\_CanSM\_00606, SWS\_CanSM\_00637

SWS\_CanSM\_00062, SWS\_CanSM\_00065, SWS\_CanSM\_00167, SWS\_CanSM\_00182, SWS\_CanSM\_00183, SWS\_CanSM\_00369, SWS\_CanSM\_00370, SWS\_CanSM\_00396, SWS\_CanSM\_00397, SWS\_CanSM\_00398, SWS\_CanSM\_00399, SWS\_CanSM\_00400, SWS\_CanSM\_00401, SWS\_CanSM\_00410, SWS\_CanSM\_00411, SWS\_CanSM\_00412, SWS\_CanSM\_00413, SWS\_CanSM\_00414, SWS\_CanSM\_00415, SWS\_CanSM\_00416, SWS\_CanSM\_00417, SWS\_CanSM\_00418, SWS\_CanSM\_00419, SWS\_CanSM\_00420, SWS\_CanSM\_00421, SWS\_CanSM\_00423, SWS\_CanSM\_00425, SWS\_CanSM\_00426, SWS\_CanSM\_00427, SWS\_CanSM\_00428, SWS\_CanSM\_00429, SWS\_CanSM\_00430, SWS\_CanSM\_00431, SWS\_CanSM\_00432, SWS\_CanSM\_00433, SWS\_CanSM\_00434, SWS\_CanSM\_00436, SWS\_CanSM\_00437, SWS\_CanSM\_00438, SWS\_CanSM\_00439, SWS\_CanSM\_00440, SWS\_CanSM\_00441, SWS\_CanSM\_00442, SWS\_CanSM\_00443, SWS\_CanSM\_00444, SWS\_CanSM\_00445, SWS\_CanSM\_00446, SWS\_CanSM\_00447, SWS\_CanSM\_00448, SWS\_CanSM\_00449, SWS\_CanSM\_00450, SWS\_CanSM\_00451, SWS\_CanSM\_00452, SWS\_CanSM\_00453, SWS\_CanSM\_00454, SWS\_CanSM\_00455, SWS\_CanSM\_00456, SWS\_CanSM\_00457, SWS\_CanSM\_00458, SWS\_CanSM\_00459, SWS\_CanSM\_00460, SWS\_CanSM\_00461, SWS\_CanSM\_00462, SWS\_CanSM\_00463, SWS\_CanSM\_00464, SWS\_CanSM\_00465, SWS\_CanSM\_00466, SWS\_CanSM\_00467, SWS\_CanSM\_00468, SWS\_CanSM\_00469, SWS\_CanSM\_00470, SWS\_CanSM\_00471, SWS\_CanSM\_00472, SWS\_CanSM\_00473, SWS\_CanSM\_00474, SWS\_CanSM\_00475, SWS\_CanSM\_00476, SWS\_CanSM\_00477, SWS\_CanSM\_00478, SWS\_CanSM\_00479, SWS\_CanSM\_00480, SWS\_CanSM\_00483, SWS\_CanSM\_00484, SWS\_CanSM\_00485, SWS\_CanSM\_00486, SWS\_CanSM\_00487, SWS\_CanSM\_00488, SWS\_CanSM\_00489, SWS\_CanSM\_00490, SWS\_CanSM\_00491, SWS\_CanSM\_00492, SWS\_CanSM\_00493, SWS\_CanSM\_00494, SWS\_CanSM\_00495,

20 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

SRS\_Can\_01144 The CAN State Manager

SRS\_Can\_01145 The CAN State Manager

shall support a configurable BusOff recovery time

CAN Devices

shall control the assigned

SWS\_CanSM\_00496, SWS\_CanSM\_00497, SWS\_CanSM\_00499, SWS\_CanSM\_00500, SWS\_CanSM\_00507, SWS\_CanSM\_00508, SWS\_CanSM\_00509, SWS\_CanSM\_00510, SWS\_CanSM\_00511, SWS\_CanSM\_00512, SWS\_CanSM\_00514, SWS\_CanSM\_00515, SWS\_CanSM\_00517, SWS\_CanSM\_00518, SWS\_CanSM\_00521, SWS\_CanSM\_00523, SWS\_CanSM\_00524, SWS\_CanSM\_00525, SWS\_CanSM\_00526, SWS\_CanSM\_00527, SWS\_CanSM\_00528, SWS\_CanSM\_00529, SWS\_CanSM\_00531, SWS\_CanSM\_00532, SWS\_CanSM\_00533, SWS\_CanSM\_00534, SWS\_CanSM\_00535, SWS\_CanSM\_00536, SWS\_CanSM\_00538, SWS\_CanSM\_00540, SWS\_CanSM\_00541, SWS\_CanSM\_00542, SWS\_CanSM\_00543, SWS\_CanSM\_00546, SWS\_CanSM\_00550, SWS\_CanSM\_00555, SWS\_CanSM\_00556, SWS\_CanSM\_00557, SWS\_CanSM\_00558, SWS\_CanSM\_00560, SWS\_CANSM\_00575, SWS\_CanSM\_00576, SWS\_CanSM\_00577, SWS\_CanSM\_00578, SWS\_CanSM\_00579, SWS\_CanSM\_00580, SWS\_CanSM\_00581, SWS\_CanSM\_00582, SWS\_CanSM\_00584, SWS\_CanSM\_00588, SWS\_CanSM\_00589, SWS\_CanSM\_00590, SWS\_CanSM\_00591, SWS\_CanSM\_00600, SWS\_CanSM\_00602, SWS\_CanSM\_00603, SWS\_CanSM\_00604, SWS\_CanSM\_00607, SWS\_CanSM\_00608, SWS\_CanSM\_00609, SWS\_CanSM\_00610, SWS\_CanSM\_00611, SWS\_CanSM\_00612, SWS\_CanSM\_00613, SWS\_CanSM\_00616, SWS\_CanSM\_00617, SWS\_CanSM\_00618, SWS\_CanSM\_00619, SWS\_CanSM\_00620, SWS\_CanSM\_00621, SWS\_CanSM\_00622, SWS\_CanSM\_00623, SWS\_CanSM\_00624, SWS\_CanSM\_00625, SWS\_CanSM\_00626, SWS\_CanSM\_00627, SWS\_CanSM\_00628, SWS\_CanSM\_00629, SWS\_CanSM\_00630, SWS\_CanSM\_00631, SWS\_CanSM\_00632, SWS\_CanSM\_00633, SWS\_CanSM\_00634, SWS\_CanSM\_00636, SWS\_CanSM\_00638, SWS\_CanSM\_00639, SWS\_CanSM\_00641, SWS\_CanSM\_00642, SWS\_CanSM\_00651, SWS\_CanSM\_00653

SWS\_CanSM\_00600, SWS\_CanSM\_00602, SWS\_CanSM\_00603, SWS\_CanSM\_00604, SWS\_CanSM\_00606, SWS\_CanSM\_00637

SWS\_CanSM\_00435, SWS\_CanSM\_00516, SWS\_CanSM\_00539, SWS\_CanSM\_00644, SWS\_CanSM\_00645, SWS\_CanSM\_00646, SWS\_CanSM\_00647, SWS\_CanSM\_00649, SWS\_CanSM\_00650, SWS\_CanSM\_00656

21 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

SWS\_CanSM\_00063

SRS\_Can\_01164 - SWS\_CanSM\_00658, SWS\_CanSM\_91001

SRS\_Can\_01146 The CAN State Manager

SRS\_Can\_01158 The CAN stack shall

SRS\_ModeMgm\_09084 The Communication

shall contain a CAN BusOff recovery

provide a TX offline active mode for ECU

CAN Controller

passive mode

algorithm for each used

Manager shall provide an

SWS\_CanSM\_00598

22 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

API which allows application to query the current communication

state shall be forwarded

mode

to the BswM

SRS\_ModeMgm\_09251 PNC communication

23 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-22-0"></span>**7 Functional specification**

the mode requests from the ComM module.

ComM and the BswM (ref. to chapter [7.2](#page-25-0) for details).

BSW architecture.

This chapter specifies the different functions of the CanSM module in the AUTOSAR

communication modes from the networks. It knows by its configuration, which handle

The CanSM module is responsible for the control flow abstraction of CAN networks:

It changes the communication modes of the configured CAN networks depending on

Therefore the CanSM module uses the API of the CanIf module. The CanIf module is responsible for the control flow abstraction of the configured CAN Controllers and CAN Transceivers (the data flow abstraction of the CanIf module is not relevant for the CanSM module). Any change of the CAN Controller modes and CAN Transceiver modes will be notified by the CanIf module to the CanSM module. Depending on this notifications and state of the CAN network state machine, which the CanSM module shall implement for each configured CAN network, the CanSM module notifies the

An ECU can have different communication networks. Each network has to be

is assigned to what kind of network. In case of CAN, it uses the CanSM module.

identified with an unique network handle. The ComM module requests

T\_SILENT\_COM\_MODE\_REQUEST /E\_FULL\_TO\_SILENT\_COM

24 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CanSM\_DeInit

/E\_NOCOM

<span id="page-23-1"></span>**Figure 7-1 : CANSM\_BSM, state machine diagram for one CAN network**

CANSM\_BSM\_S\_FULLCOM

CANSM\_BSM\_S\_CHANGE\_BAUDRATE

CANSM\_BSM\_S\_SILENTCOM\_BOR

T\_NO\_COM\_MODE\_REQUEST, T\_REPEAT\_MAX /E\_PRE\_NO\_COM

T\_BUS\_OFF

ExitPoint

FULL\_OR\_SILENT\_COM

[G\_SILENT\_COM\_MODE\_REQUESTED] /E\_BR\_END\_SILENT\_COM

[G\_FULL\_COM\_MODE\_REQUESTED] /E\_BR\_END\_FULL\_COM

ExitPoint CHANGE\_BR

<span id="page-23-0"></span>**7.1 General requirements**

CANSM\_BSM\_S\_PRE\_FULLCOM

CANSM\_BSM\_WUVALIDATION

T\_FULL\_COM\_MODE\_REQUEST

T\_FULL\_COM\_MODE\_REQUEST

T\_STOP\_WAKEUP\_SOURCE

ExitPoint To FULLCOM

/E\_FULL\_COM

ExitPoint REPEAT\_MAX

> ExitPoint NO\_COM

/E\_PRE\_NOCOM

T\_NO\_COM\_MODE\_REQUEST, T\_REPEAT\_MAX /E\_PRE\_NOCOM

CANSM\_BSM\_S\_NOCOM

T\_START\_WAKEUP\_SOURCE

T\_START\_WAKEUP\_SOURCE

AUTOSAR CP Release 4.4.0

CANSM\_BSM\_S\_SILENTCOM

T\_FULL\_COM\_MODE\_REQUEST /E\_SILENT\_TO\_FULL\_COM

CANSM\_BSM\_S\_NOT\_INITIALIZED

CanSM\_Init

CANSM\_BSM\_S\_PRE\_NOCOM

PowerOff

PowerOn

T\_NO\_COM\_MODE\_REQUEST /E\_PRE\_NOCOM

25 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-24-2"></span>[**SWS\_CanSM\_00638**]⌈ The CanSM module shall store after every successful CAN controller mode change (ref. to SWS\_CANSM\_00396) or bus-off conditioned change

<span id="page-24-1"></span>**[SWS\_CanSM\_00266]** ⌈ The CanSM module shall store the current network mode

**[SWS\_CanSM\_00284]** ⌈ The internally stored network modes of the CanSM module can have the values COMM\_NO\_COMMUNICATION, COMM\_SILENT\_COMMUNICATION,

**[SWS\_CanSM\_00428]** ⌈ All effects of the CanSM state machine CANSM\_BSM (ref. to **[Figure 7-1](#page-23-1)**) shall be operated in the context of the CanSM main function (ref. to

**[SWS\_CanSM\_00278]** ⌈ If the CanSM state machine CANSM\_BSM (ref. to [Figure 7-1\)](#page-23-1)

is in the state CANSM\_BSM\_S\_NOT\_INITIALIZED, it shall deny network mode requests from the ComM module (ref. to SWS\_CanSM\_00062).⌋ (SRS\_Can\_01142)

**[SWS\_CanSM\_00385]** ⌈ If the CanSM module state machine was triggered with

[SWS\\_CanSM\\_00495,](#page-98-1) [SWS\\_CanSM\\_00523,](#page-27-5) [SWS\\_CanSM\\_00536\)](#page-109-1), the CanSM module shall call the function Dem\_SetEventStatus with the parameter EventId

<span id="page-24-3"></span>**[SWS\_CanSM\_00422]** ⌈ If the CanIf module notifies PN availability for a configured

module shall call the API CanNm\_ConfirmPnAvailability (ref. to chapter [8.5.1\)](#page-130-3)

[ECUC\\_CanSM\\_00137\)](#page-142-1) is configured for a CAN Network, then the CanSM module shall bypass all specified CanIf\_SetTrcvMode (e. g. [SWS\\_CanSM\\_00446\)](#page-52-0) calls for the CAN Network and proceed in the different state transitions as if it has got the

<span id="page-24-0"></span>[**SWS\_CanSM\_00635**]⌈ The CanSM module shall store for each configured CAN network (ref. to [ECUC\\_CanSM\\_00126\)](#page-140-1) the latest communication mode request,

CanSM\_RequestComMode (ref. to SWS\_CANSM\_00062, [SWS\\_CANSM\\_00182\)](#page-118-1) and use it as trigger for the state machine of the related CAN network (ref. to [Figure](#page-23-1) 

[7-1\)](#page-23-1), [SWS\\_CanSM\\_00427,](#page-27-6) [SWS\\_CanSM\\_00429,](#page-27-7) [SWS\\_CanSM\\_00499,](#page-26-4) [SWS\\_CanSM\\_00542,](#page-109-2) [SWS\\_CanSM\\_00543,](#page-109-3) [SWS\\_CANSM\\_00425,](#page-26-5) [SWS\\_CANSM\\_00426,](#page-26-6) SWS\_CANSM\_00554).⌋ (SRS\_Can\_01142)

[CanSM\\_ConfirmPnAvailability](#page-129-0) (ref. to SWS\_CanSM\_00419), then the CanSM

with the related CAN network as channel to confirm the PN availability to the

T\_REPEAT\_MAX (ref. to [SWS\\_CanSM\\_00463,](#page-86-0) [SWS\\_CanSM\\_00480,](#page-93-1)

EventId := CANSM\_E\_MODE\_REQUEST\_TIMEOUT (ref. to chapter

CAN Transceiver to the CanSM module with the callback function

**[SWS\_CanSM\_00560]** ⌈ If no CanSMTransceiverId (ref. to

supposed CanSM\_TransceiverModeIndication already (e. g.

which has been accepted by returning E\_OK in the API request

for each configured CAN network internally (ref. to to

COMM\_FULL\_COMMUNICATION.⌋ (SRS\_Can\_01142)

SWS\_CanSM\_00065).⌋(SRS\_Can\_01142, SRS\_Can\_01145)

[ECUC\\_CanSM\\_00126\)](#page-140-1).⌋ (SRS\_Can\_01142)

[7.3\)](#page-109-0).⌋ (SRS\_Can\_01142)

CanNm module.⌋ (SRS\_Can\_01142)

[SWS\\_CanSM\\_00448\)](#page-56-0).⌋ (SRS\_Can\_01145)

to CAN\_CS\_STOPPED (ref. to SWS\_CANSM\_00064), the changed mode internally for

The diagram (ref. to [Figure 7-1\)](#page-23-1) specifies the behavioral state machine of the CanSM

**[SWS\_CanSM\_00424]** ⌈ After PowerOn the CanSM state machines (ref. to [Figure](#page-23-1) 

<span id="page-25-6"></span>**[SWS\_CanSM\_00423]** ⌈ If the CanSM module is requested with the function

[SWS\_CanSM\_00658]⌈ If the CanSM module is requested with the function

configured CAN Networks (ref. to ECUC\_CanSM\_00126) with the trigger

CanSM\_Init (ref. to chapter [8.3.1\)](#page-116-1), this shall trigger the CanSM state machines (ref. to [Figure 7-1\)](#page-23-1) for all configured CAN Networks (ref. to [ECUC\\_CanSM\\_00126\)](#page-140-1) with

CanSM\_DeInit, this shall trigger the CanSM state machines (ref. to Figure 7-1) for all

Note: Caller of the CanSM\_DeInit function has to ensure all CAN networks are in the

<span id="page-25-7"></span>[**SWS\_CanSM\_00607**]⌈ If the API request CanSM\_StartWakeUpSource (ref. to SWS\_CanSM\_00609) returns E\_OK (ref. to [SWS\\_CanSM\\_00616\)](#page-120-1), it shall trigger the

<span id="page-25-8"></span>[**SWS\_CanSM\_00608**]⌈ If the API request CanSM\_StopWakeUpSource (ref. to SWS\_CanSM\_00610) returns E\_OK (ref. t[oSWS\\_CanSM\\_00622\)](#page-121-0), it shall trigger the

state machine (ref. to [Figure 7-1\)](#page-23-1) with T\_START\_WAKEUP\_SOURCE.⌋

state machine (ref. to [Figure 7-1\)](#page-23-1) with T\_STOP\_WAKEUP\_SOURCE.⌋

module, which shall be implemented for each configured CAN network (ref. to

<span id="page-25-0"></span>each CAN controller.⌋ (SRS\_Can\_01145)

<span id="page-25-1"></span>[ECUC\\_CanSM\\_00126\)](#page-140-1)

**7.2.1 Trigger: PowerOn**

**7.2.2 Trigger: CanSM\_Init**

**7.2.3 Trigger: CanSM\_DeInit**

CanSM\_DeInit.⌋ (SRS\_Can\_01164)

<span id="page-25-4"></span>sate CANSM\_NO\_COMMUNICATION

<span id="page-25-5"></span>(SRS\_Can\_01142, SRS\_Can\_01145)

(SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.4 Trigger: T\_START\_WAKEUP\_SOURCE**

**7.2.5 Trigger: T\_STOP\_WAKEUP\_SOURCE**

**7.2 State machine for each CAN network**

<span id="page-25-2"></span>[7-1\)](#page-23-1) shall be in the state CANSM\_BSM\_NOT\_INITIALIZED.⌋

<span id="page-25-3"></span>the trigger CanSM\_Init.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

26 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

27 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[**SWS\_CanSM\_00606**]⌈ The callback function CanSM\_ControllerBusOff (ref. to SWS\_CanSM\_00064) shall trigger the state machine CANSM\_BSM (ref. to [Figure](#page-23-1)  [7-1\)](#page-23-1) for the CAN network with T\_BUS\_OFF, if one of its configured CAN controllers

matches to the function parameter ControllerId of the callback function CanSM\_ControllerBusOff.⌋ (SRS\_Can\_01144, SRS\_Can\_01146)

<span id="page-26-0"></span>**7.2.6 Trigger: T\_FULL\_COM\_MODE\_REQUEST**

<span id="page-26-5"></span>**[SWS\_CanSM\_00425]** ⌈ The API request CanSM\_RequestComMode (ref. to

<span id="page-26-4"></span>**[SWS\_CanSM\_00499]** ⌈ The API request CanSM\_RequestComMode (ref. to

T\_SILENT\_COM\_MODE\_REQUEST, which corresponds to the function parameter network and the configuration parameter CANSM\_NETWORK\_HANDLE (ref. to

Rationale: Regular use case for the transition of the CanNm Network mode to the

<span id="page-26-6"></span>**[SWS\_CanSM\_00426]** ⌈ The API request CanSM\_RequestComMode (ref. to

T\_NO\_COM\_MODE\_REQUEST, if the function parameter network matches the

*Remark: Depending on the ComM configuration, the ComM module will request COMM\_SILENT\_COMMUNICATION first and then COMM\_NO\_COMMUNICATION or*

T\_FULL\_COM\_MODE\_REQUEST, if the function parameter network matches the

[SWS\\_CanSM\\_00635\)](#page-24-0) with the parameter ComM\_Mode equal to COMM\_FULL\_COMMUNICATION shall trigger the state machine with

[SWS\\_CanSM\\_00635\)](#page-24-0) with the parameter ComM\_Mode equal to

[ECUC\\_CanSM\\_00161\)](#page-141-0).⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

[SWS\\_CanSM\\_00635\)](#page-24-0) with the parameter ComM\_Mode equal to COMM\_NO\_COMMUNICATION shall trigger the state machine with

*COMM\_NO\_COMMUNICATION directly (ComMNmVariant=LIGHT)".*

configuration parameter CANSM\_NETWORK\_HANDLE (ref. to [ECUC\\_CanSM\\_00161\)](#page-141-0).⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

COMM\_SILENT\_COMMUNICATION shall trigger the sub state machine

configuration parameter CANSM\_NETWORK\_HANDLE (ref. to [ECUC\\_CanSM\\_00161\)](#page-141-0).⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

<span id="page-26-1"></span>**7.2.7 Trigger: T\_SILENT\_COM\_MODE\_REQUEST**

CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-1\)](#page-23-1) with

**7.2.8 Trigger: T\_NO\_COM\_MODE\_REQUEST**

<span id="page-26-2"></span>CanNm Prepare Bus-Sleep mode.

<span id="page-26-3"></span>**7.2.9 Trigger: T\_BUS\_OFF**

28 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[**SWS\_CanSM\_00651**]⌈ If a communication mode request for the network is present already (ref. to [SWS\\_CanSM\\_00635\)](#page-24-0) and the stored communication mode request is COMM\_NO\_COMMUNICATION, then the effect E\_NOCOM of the CanSM\_BSM state

<span id="page-27-8"></span>**[SWS\_CanSM\_00430]** ⌈ The effect E\_NOCOM of the CanSM\_BSM state machine

<span id="page-27-0"></span>**7.2.10 Trigger: T\_REPEAT\_MAX**

SRS\_Can\_01145)

<span id="page-27-5"></span>**[SWS\_CanSM\_00523]** ⌈ If the state machine CANSM\_BSM (ref. to [Figure 7-1\)](#page-23-1) has repeated in one of it's sub state machines the CanIf API to start the CAN controller(s) of the CAN network (e. g. : ref. to [SWS\\_CanSM\\_00509\)](#page-100-0) more often than configured (ref. to [ECUC\\_CanSM\\_00335\)](#page-135-5) without getting the return value E\_OK and without getting the supposed mode indication (e. g. : ref. to [SWS\\_CanSM\\_00511\)](#page-100-1), this shall trigger the state machine CANSM\_BSM with T\_REPEAT\_MAX.⌋ (SRS\_Can\_01142,

<span id="page-27-6"></span>**[SWS\_CanSM\_00427]** ⌈ The guarding condition G\_FULL\_COM\_MODE\_REQUESTED of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall evaluate, if the latest accepted communication mode request with CanSM\_RequestComMode (ref. to [SWS\\_CanSM\\_00635\)](#page-24-0) for the respective network handle of the state machine has

<span id="page-27-1"></span>**7.2.11 Guarding condition: G\_FULL\_COM\_MODE\_REQUESTED**

<span id="page-27-2"></span>COMM\_FULL\_COMMUNICATION.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.12 Guarding condition: G\_SILENT\_COM\_MODE\_REQUESTED**

G\_SILENT\_COM\_MODE\_REQUESTED of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall evaluate, if the latest accepted communication mode request with CanSM\_RequestComMode (ref. to [SWS\\_CanSM\\_00635\)](#page-24-0) for the respective network

handle of the state machine has been with the parameter ComM\_Mode equal to COMM\_SILENT\_COMMUNICATION.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**[SWS\_CanSM\_00431]** ⌈ The effect E\_PRE\_NOCOM of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall call for the corresponding CAN network the API

<span id="page-27-4"></span>CANSM\_BSWM\_NO\_COMMUNICATION.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

(ref. to [Figure 7-1\)](#page-23-1) shall change the internally stored network mode (ref. to

COMM\_NO\_COMMUNICATION. ⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

BswM\_CanSM\_CurrentState with the parameters Network :=

CanSMComMNetworkHandleRef and CurrentState :=

[SWS\\_CanSM\\_00266\)](#page-24-1) of the addressed CAN network to

been with the parameter ComM\_Mode equal to

<span id="page-27-7"></span>**[SWS\_CanSM\_00429]** ⌈ The guarding condition

<span id="page-27-3"></span>**7.2.13 Effect: E\_PRE\_NOCOM**

**7.2.14 Effect: E\_NOCOM**

29 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**[SWS\_CanSM\_00541]** ⌈ The effect E\_FULL\_TO\_SILENT\_COM of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall call at 2nd place for each configured CAN

**[SWS\_CanSM\_00434]** ⌈ The effect E\_FULL\_TO\_SILENT\_COM of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall call at 1st place for the corresponding CAN network the API BswM\_CanSM\_CurrentState with the parameters Network :=

CANSM\_BSWM\_SILENT\_COMMUNICATION.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

machine (ref. to [Figure 7-1\)](#page-23-1) shall call the API ComM\_BusSM\_ModeIndication with

<span id="page-28-2"></span>**[SWS\_CanSM\_00539]** ⌈ If ECU passive is FALSE (ref. to [SWS\\_CanSM\\_00646\)](#page-112-4), then the effect E\_FULL\_COM of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1)

CanSMControllerId (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) and PduModeRequest :=

<span id="page-28-3"></span>[**SWS\_CanSM\_00647**] ⌈ If ECU passive is TRUE (ref. to [SWS\\_CanSM\\_00646\)](#page-112-4), then the effect E\_FULL\_COM of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1)

CanSMControllerId (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) and PduModeRequest :=

[SWS\\_CanSM\\_00647](#page-28-3) in context of the effect E\_FULL\_COM of the CanSM\_BSM state

ComM\_BusSM\_ModeIndication for the corresponding CAN network with the

**[SWS\_CanSM\_00540]** ⌈ After considering [SWS\\_CANSM\\_00435](#page-28-4) in context of the effect E\_FULL\_COM of the CanSM\_BSM state machine (ref. to Figure 7 1), the

<span id="page-28-1"></span>CANSM\_BSWM\_FULL\_COMMUNICATION.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

[ECUC\\_CanSM\\_00161\)](#page-141-0) and ComMode := COMM\_FULL\_COMMUNICATION.

CanSM module shall call the API BswM\_CanSM\_CurrentState for the

corresponding CAN network with the parameters Network := CanSMComMNetworkHandleRef and CurrentState :=

CanSMComMNetworkHandleRef and CurrentState :=

**7.2.16 Effect: E\_FULL\_TO\_SILENT\_COM**

st place for each configured CAN controller of the CAN network the API

st place for each configured CAN controller of the CAN network the API

the parameters Channel := CanSMComMNetworkHandleRef (ref. to [ECUC\\_CanSM\\_00161\)](#page-141-0) and ComMode := COMM\_NO\_COMMUNICATION.⌋

CanIf\_SetPduMode with the parameters ControllerId :=

CanIf\_SetPduMode with the parameters ControllerId :=

<span id="page-28-4"></span>**[SWS\_CanSM\_00435]** ⌈ After considering [SWS\\_CANSM\\_00539](#page-28-2) and

machine (ref. to [Figure 7-1\)](#page-23-1), the CanSM module shall call the API

parameters Channel := CanSMComMNetworkHandleRef (ref. to

CANIF\_TX\_OFFLINE\_ACTIVE.⌋ (SRS\_Can\_01158)

<span id="page-28-0"></span>(SRS\_Can\_01142, SRS\_Can\_01145)

CANIF\_ONLINE.⌋ (SRS\_Can\_01158)

**7.2.15 Effect: E\_FULL\_COM**

shall call at 1

shall call at 1

⌋ (SRS\_Can\_01158)

th place for the corresponding CAN

30 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

controller of the CAN network the API CanIf\_SetPduMode with the parameters ControllerId := CanSMControllerId (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) and PduModeRequest := CANIF\_TX\_OFFLINE⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**[SWS\_CanSM\_00538]** ⌈ The effect E\_FULL\_TO\_SILENT\_COM of the CanSM\_BSM

network the API ComM\_BusSM\_ModeIndication with the parameters Channel := CanSMComMNetworkHandleRef (ref. to [ECUC\\_CanSM\\_00161\)](#page-141-0) and ComMode :=

**[SWS\_CanSM\_00432]** ⌈ The effect E\_BR\_END\_FULL\_COM of the CanSM\_BSM state

**[SWS\_CanSM\_00433]** ⌈ The effect E\_BR\_END\_SILENT\_COM of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall be the same as E\_FULL\_TO\_SILENT\_COM

**[SWS\_CanSM\_00550]** ⌈ The effect E\_SILENT\_TO\_FULL\_COM of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall be the same as E\_FULL\_COM (ref. to chapter

machine (ref. to [Figure 7-1\)](#page-23-1) shall be the same as E\_FULL\_COM (ref. to chapter

COMM\_SILENT\_COMMUNICATION.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

state machine (ref. to [Figure 7-1\)](#page-23-1) shall call at 3

<span id="page-29-1"></span>[7.2.15\)](#page-28-0).⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

<span id="page-29-2"></span>(ref. to chapter [7.2.16\)](#page-28-1).⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.18 Effect: E\_BR\_END\_SILENT\_COM**

**7.2.19 Effect: E\_SILENT\_TO\_FULL\_COM**

[7.2.15\)](#page-28-0).⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

<span id="page-29-0"></span>**7.2.17 Effect: E\_BR\_END\_FULL\_COM**

S\_TRCV\_NORMAL\_WAIT

[G\_TRCV\_NORMAL\_E\_OK]

S\_CC\_STOPPED\_WAIT

[G\_CC\_STOPPED\_E\_OK]

[G\_CC\_STARTED\_E\_OK]

T\_CC\_STOPPED\_INDICATED

T\_CC\_STOPPED\_TIMEOUT

T\_CC\_STARTED\_TIMEOUT

T\_CC\_STARTED\_INDICATED

**Figure 7-2: CANSM\_BSM\_WUVALIDATION, sub state machine of CANSM\_BSM**

<span id="page-30-2"></span>[**SWS\_CanSM\_00623**]⌈ If for the CAN network a CAN Transceiver is configured

CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-30-1) is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) the API request CanIf\_SetTrcvMode (ref. to chapter

T\_TRCV\_NORMAL\_INDICATED

T\_TRCV\_NORMAL\_TIMEOUT

S\_CC\_STARTED\_WAIT

31 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[**SWS\_CanSM\_00624**]⌈ The guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-30-1) shall be passed, if

the API call of [SWS\\_CanSM\\_00483](#page-95-1) has returned E\_OK.⌋ (SRS\_Can\_01142,

<span id="page-30-0"></span>**7.2.20 Sub state machine CANSM\_BSM\_WUVALIDATION**

S\_TRCV\_NORMAL do / DO\_SET\_TRCV\_MODE\_NORMAL

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED

S\_CC\_STARTED do / DO\_SET\_CC\_MODE\_STARTED

<span id="page-30-1"></span>**7.2.20.1 State operation to do in: S\_TRCV\_NORMAL**

(ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1), then as long the sub state machine

**7.2.20.2 Guarding condition G\_TRCV\_NORMAL\_E\_OK**

[8.5.1\)](#page-130-3) with TransceiverMode equal to CANTRCV\_TRCVMODE\_NORMAL.⌋

WAIT\_WUVALIDATION\_LEAVE

(SRS\_Can\_01142, SRS\_Can\_01145)

SRS\_Can\_01145)

T\_CC\_STARTED\_INDICATED

T\_CC\_STOPPED\_INDICATED

T\_TRCV\_NORMAL\_INDICATED

stm CANSM\_BSM\_WUVALIDATION

EntryPoint

32 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-31-0"></span>**7.2.20.3 Trigger: T\_TRCV\_NORMAL\_INDICATED** [**SWS\_CanSM\_00625**]⌈ If CanSM module has got the

**7.2.20.4 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

<span id="page-31-1"></span>**7.2.20.5 State operation to do in: S\_CC\_STOPPED** [**SWS\_CanSM\_00627**]⌈ As long the sub state machine

**7.2.20.6 Guarding condition: G\_CC\_STOPPED\_OK**

**7.2.20.7 Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.20.8 Trigger: T\_CC\_STOPPED\_TIMEOUT**

SRS\_Can\_01145)

SRS\_Can\_01145)

CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to SWS\_CanSM\_00399) for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) after the respective request (ref. to [SWS\\_CanSM\\_00623\)](#page-30-2), this shall trigger the sub state machine machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-30-1) of the CAN

network with T\_TRCV\_NORMAL\_INDICATED.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

[**SWS\_CanSM\_00626**]⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-30-1) is in the state S\_CC\_STOPPED, the

CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [SWS\\_CanSM\\_00638\)](#page-24-2) is different.⌋ (SRS\_Can\_01142,

[**SWS\_CanSM\_00628**]⌈ The guarding condition G\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-30-1) shall be passed, if all API calls of [SWS\\_CanSM\\_00627](#page-31-1) have returned E\_OK.⌋ (SRS\_Can\_01142,

<span id="page-31-2"></span>[**SWS\_CanSM\_00629**]⌈ If the CanSM module has got all mode indications (ref. to SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to stop the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00627\)](#page-31-1), this shall trigger the sub state

machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-30-1) of the CAN network with

[**SWS\_CanSM\_00630**]⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-136-1) for all supposed controller stopped mode indications (ref.

T\_CC\_STOPPED\_INDICATED.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

t[oSWS\\_CanSM\\_00629\)](#page-31-2), this condition shall trigger the sub state machine

T\_CC\_STOPPED\_TIMEOUT.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-30-1) of the respective network with

[ECUC\\_CanSM\\_00336\)](#page-136-1) for the supposed transceiver normal indication (ref. to [SWS\\_CanSM\\_00625\)](#page-31-0), this condition shall trigger the sub state machine

T\_TRCV\_NORMAL\_TIMEOUT.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-30-1) of the respective network with

33 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-32-0"></span>**7.2.20.9 State operation to do in: S\_CC\_STARTED** [**SWS\_CanSM\_00631**]⌈ As long the sub state machine

**7.2.20.10 Guarding condition: G\_CC\_STARTED\_E\_OK**

**7.2.20.11 Trigger: T\_CC\_STARTED\_INDICATED**

**7.2.20.12 Trigger: T\_CC\_STARTED\_TIMEOUT**

SRS\_Can\_01145)

SRS\_Can\_01145)

CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-30-1) is in the state S\_CC\_STARTED, the

CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [SWS\\_CanSM\\_00638\)](#page-24-2) is different.⌋ (SRS\_Can\_01142,

[**SWS\_CanSM\_00632**]⌈ The guarding condition G\_CC\_STARTED\_OK of the sub state machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-30-1) shall be passed, if all API calls of [SWS\\_CanSM\\_00631](#page-32-0) have returned E\_OK.⌋ (SRS\_Can\_01142,

<span id="page-32-1"></span>[**SWS\_CanSM\_00633**]⌈ If CanSM module has got all mode indications (ref. to

T\_CC\_STARTED\_INDICATED.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

t[oSWS\\_CanSM\\_00633\)](#page-32-1), this condition shall trigger the sub state machine

T\_CC\_STARTED\_TIMEOUT.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-30-1) of the respective network with

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to start the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00631\)](#page-32-0), this shall trigger the sub state

machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-30-1) of the CAN network with

[**SWS\_CanSM\_00634**]⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-136-1) for all supposed controller started mode indications (ref.

34 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-33-0"></span>**7.2.21 Sub state machine: CANSM\_BSM\_S\_PRE\_NOCOM**

EntryPoint

[CANSM\_BSM\_G\_PN\_SUPPORTED] [CANSM\_BSM\_G\_PN\_NOT\_SUPPORTED]

ExitPoint

<span id="page-33-1"></span>**7.2.21.1 Guarding condition: CANSM\_BSM\_G\_PN\_NOT\_SUPPORTED**

**[SWS\_CanSM\_00436]** ⌈ The guarding condition

all.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

SRS\_Can\_01145)

CANSM\_BSM\_G\_PN\_NOT\_SUPPORTED of the sub state machine

is available via the reference CanSMTransceiverId (ref. to

[ECUC\\_CanSM\\_00137\)](#page-142-1) or if no CanSMTransceiverId is configured at

**7.2.21.2 Guarding condition: CANSM\_BSM\_G\_PN\_SUPPORTED**

and if the configuration parameter CanTrcvPnEnabled (ref. to [\[9\],](#page-9-4) ECUC\_CanTrcv\_00172) is TRUE, which is available via the reference

the sub state machine CANSM\_BSM\_S\_PRE\_NO\_COM (ref. to [Figure 7-3\)](#page-33-1) shall

CanSMTransceiverId (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1).⌋ (SRS\_Can\_01142,

**Figure 7-3: CANSM\_BSM\_S\_PRE\_NOCOM, sub state machine of CANSM\_BSM**

CANSM\_BSM\_S\_PRE\_NO\_COM (ref. to [Figure 7-3\)](#page-33-1) shall evaluate, if the configuration parameter CanTrcvPnEnabled (ref. to [\[9\],](#page-9-4) ECUC\_CanTrcv\_00172) is FALSE, which

**[SWS\_CanSM\_00437]** ⌈ The guarding condition CANSM\_BSM\_G\_PN\_SUPPORTED of

evaluate, if a CanSMTransceiverId (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) is configured

CANSM\_BSM\_DeinitPnNotSupported CANSM\_BSM\_DeinitPnSupported

stm CANSM\_BSM\_S\_PRE\_NOCOM

35 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3 Sub state machine: CANSM\_BSM\_DeInitPnSupported**

36 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**Figure 7-4: CANSM\_BSM\_DeinitPnSupported, sub state machine of CANSM\_BSM\_S\_PRE\_NOCOM**

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

<span id="page-35-0"></span>stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

S\_CHECK\_WUF\_IN\_NOT\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

37 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.1State operation to do in: S\_PN\_CLEAR\_WUF**

CANSM\_BSM\_DeinitPnSupported (ref. to

<span id="page-36-0"></span>**[SWS\_CanSM\_00438]** ⌈ As long the sub state machine

38 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CanIf\_ClrTrcvWufFlag (ref. to chapter [8.5.1\)](#page-130-3) and use the configured Transceiver

[Figure 7-4\)](#page-35-0) is in the state S\_PN\_CLEAR\_WUF, the CanSM module operate the do

action DO\_CLEAR\_TRCV\_WUF and therefore repeat the API request

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

39 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

(ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) as API function parameter.⌋ (SRS\_Can\_01142,

**[SWS\_CanSM\_00439]** ⌈ The guarding condition G\_PN\_CLEAR\_WUF\_E\_OK of the sub

**7.2.21.3.2Guarding condition: G\_PN\_CLEAR\_WUF\_E\_OK**

state machine CANSM\_BSM\_DeinitPnSupported (ref. to

SRS\_Can\_01145)

40 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[Figure 7-4\)](#page-35-0) shall be passed, if the API call of [SWS\\_CanSM\\_00438](#page-36-0) has returned

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

E\_OK.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

41 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.3Trigger: T\_CLEAR\_WUF\_INDICATED**

<span id="page-40-0"></span>**[SWS\_CanSM\_00440]** ⌈ The callback function

CanSM\_ClearTrcvWufFlagIndication (ref. to SWS\_CanSM\_00413) shall

trigger the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to

42 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

parameter Transceiver of CanSM\_ClearTrcvWufFlagIndication matches to

[Figure 7-4\)](#page-35-0) of the CAN network with T\_CLEAR\_WUF\_INDICATED, if the function

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

43 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

the configured CAN Transceiver (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) of the CAN

**[SWS\_CanSM\_00443]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

CanSM\_ClearTrcvWufFlagIndication (ref. to [SWS\\_CanSM\\_00440\)](#page-40-0), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported

network.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

[ECUC\\_CanSM\\_00336\)](#page-136-1) for the callback function

**7.2.21.3.4Trigger: T\_CLEAR\_WUF\_TIMEOUT**

(ref. to

44 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

[Figure 7-4\)](#page-35-0) of the respective network with

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

T\_CLEAR\_WUF\_TIMEOUT.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

45 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.5State operation to do in: S\_CC\_STOPPED**

CANSM\_BSM\_DeinitPnSupported (ref. to

<span id="page-44-0"></span>**[SWS\_CanSM\_00441]** ⌈ As long the sub state machine

46 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[Figure 7-4\)](#page-35-0) is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

47 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal

<span id="page-46-0"></span>**[SWS\_CanSM\_00442]** ⌈ The guarding condition G\_CC\_STOPPED\_E\_OK of the sub

to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to

**7.2.21.3.6Guarding condition: G\_CC\_STOPPED\_E\_OK**

state machine CANSM\_BSM\_DeinitPnSupported (ref. to

[SWS\\_CanSM\\_00638\)](#page-24-2) is different.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

48 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[Figure 7-4\)](#page-35-0) shall be passed, if all API calls of [SWS\\_CanSM\\_00441](#page-44-0) have returned

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

E\_OK.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

49 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.7Trigger: T\_CC\_STOPPED\_INDICATED**

machine CANSM\_BSM\_DeinitPnSupported (ref. to

<span id="page-48-0"></span>**[SWS\_CanSM\_00444]** ⌈ If CanSM module has got all mode indications (ref. to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to stop the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00442\)](#page-46-0), this shall trigger the sub state

50 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

T\_CC\_STOPPED\_INDICATED.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

[Figure 7-4\)](#page-35-0) of the CAN network with

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

51 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.8Trigger: T\_CC\_STOPPED\_TIMEOUT**

CANSM\_BSM\_DeinitPnSupported (ref. to

**[SWS\_CanSM\_00445]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-136-1) for all supposed controller stopped mode indications (ref. to

[SWS\\_CanSM\\_00444\)](#page-48-0), this condition shall trigger the sub state machine

52 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

[Figure 7-4\)](#page-35-0) of the respective network with

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

T\_CC\_STOPPED\_TIMEOUT.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

53 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.9State operation to do in: S\_TRCV\_NORMAL**

CANSM\_BSM\_DeinitPnSupported (ref. to

<span id="page-52-0"></span>**[SWS\_CanSM\_00446]** ⌈ As long the sub state machine

54 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[Figure 7-4\)](#page-35-0) is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) the API request

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

55 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CanIf\_SetTrcvMode (ref. to chapter [8.5.1\)](#page-130-3) with TransceiverMode equal to

**[SWS\_CanSM\_00447]** ⌈ The guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub

CANTRCV\_TRCVMODE\_NORMAL.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.21.3.10 Guarding condition: G\_TRCV\_NORMAL\_E\_OK**

state machine CANSM\_BSM\_DeinitPnSupported (ref. to

56 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[Figure 7-4\)](#page-35-0) shall be passed, if the API call of [SWS\\_CanSM\\_00446](#page-52-0) has returned

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

E\_OK.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

57 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.11 Trigger: T\_TRCV\_NORMAL\_INDICATED**

<span id="page-56-0"></span>**[SWS\_CanSM\_00448]** ⌈ If CanSM module has got the

machine CANSM\_BSM\_DeinitPnSupported (ref. to

CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to SWS\_CanSM\_00399) for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) after the respective request (ref. to [SWS\\_CanSM\\_00446\)](#page-52-0), this shall trigger the sub state

58 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

T\_TRCV\_NORMAL\_INDICATED.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

[Figure 7-4\)](#page-35-0) of the CAN network with

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

59 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.12 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

CANSM\_BSM\_DeinitPnSupported (ref. to

**[SWS\_CanSM\_00449]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

[ECUC\\_CanSM\\_00336\)](#page-136-1) for the supposed transceiver normal indication (ref. to [SWS\\_CanSM\\_00448\)](#page-56-0), this condition shall trigger the sub state machine

60 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

[Figure 7-4\)](#page-35-0) of the respective network with

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

T\_TRCV\_NORMAL\_TIMEOUT.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

61 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.13 State operation to do in: S\_TRCV\_STANDBY**

<span id="page-60-0"></span>**[SWS\_CanSM\_00450]** ⌈ As long the sub state machine

CANSM\_BSM\_DeinitPnSupported (ref. to

62 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[Figure 7-4\)](#page-35-0) is in the state S\_TRCV\_STANDBY, the CanSM module shall operate the do action DO\_SET\_TRCV\_STANDBY and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) the API request

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

63 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CanIf\_SetTrcvMode (ref. to chapter [8.5.1\)](#page-130-3) with TransceiverMode equal to

**[SWS\_CanSM\_00451]** ⌈ The guarding condition G\_TRCV\_STANDBY\_E\_OK of the

CANTRCV\_TRCVMODE\_STANDBY.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.21.3.14 Guarding condition: G\_TRCV\_STANDBY\_E\_OK**

sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to

64 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[Figure 7-4\)](#page-35-0) shall be passed, if the API call of [SWS\\_CanSM\\_00450](#page-60-0) has returned

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

E\_OK.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

65 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.15 Trigger: T\_TRCV\_STANDBY\_INDICATED**

<span id="page-64-0"></span>**[SWS\_CanSM\_00452]** ⌈ If the CanSM module has got the

state machine CANSM\_BSM\_DeinitPnSupported (ref. to

CANTRCV\_TRCVMODE\_STANDBY mode indication (ref. to SWS\_CanSM\_00399) for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) after the respective request (ref. to [SWS\\_CanSM\\_00450\)](#page-60-0), this shall trigger the sub

66 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

T\_TRCV\_STANDBY\_INDICATED.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

[Figure 7-4\)](#page-35-0) of the CAN network with

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

67 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.16 Trigger: T\_TRCV\_STANDBY\_TIMEOUT**

CANSM\_BSM\_DeinitPnSupported (ref. to

**[SWS\_CanSM\_00454]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

[ECUC\\_CanSM\\_00336\)](#page-136-1) for the supposed transceiver standby indication (ref. to

[SWS\\_CanSM\\_00452\)](#page-64-0), this condition shall trigger the sub state machine

68 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

T\_TRCV\_STANDBY\_TIMEOUT.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

[Figure 7-4\)](#page-35-0) of the respective network with

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

69 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.17 State operation to do in: S\_CC\_SLEEP**

CANSM\_BSM\_DeinitPnSupported (ref. to

<span id="page-68-0"></span>**[SWS\_CanSM\_00453]** ⌈ As long the sub state machine

70 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[Figure 7-4\)](#page-35-0) is in the state S\_CC\_SLEEP, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_SLEEP and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

71 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal to CAN\_CS\_SLEEP, if the current CAN controller mode (ref. to [SWS\\_CanSM\\_00638\)](#page-24-2)

**[SWS\_CanSM\_00455]** ⌈ The guarding condition G\_CC\_SLEEP\_E\_OK of the sub

is different.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.21.3.18 Guarding condition: G\_CC\_SLEEP\_E\_OK**

state machine CANSM\_BSM\_DeinitPnSupported (ref. to

72 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[Figure 7-4\)](#page-35-0) shall be passed, if all API calls of [SWS\\_CanSM\\_00453](#page-68-0) have returned

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

E\_OK.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

73 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.19 Trigger: T\_CC\_SLEEP\_INDICATED**

state machine CANSM\_BSM\_DeinitPnSupported (ref. to

<span id="page-72-0"></span>**[SWS\_CanSM\_00456]** ⌈ If CanSM module has got all mode indications (ref. to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to set the CAN controllers of the CAN network to sleep mode (ref. to [SWS\\_CanSM\\_00453\)](#page-68-0), this shall trigger the sub

74 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[Figure 7-4\)](#page-35-0) of the CAN network with T\_CC\_SLEEP\_INDICATED.⌋ (SRS\_Can\_01142,

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

SRS\_Can\_01145)

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

75 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.20 Trigger: CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT**

CANSM\_BSM\_DeinitPnSupported (ref. to

**[SWS\_CanSM\_00457]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-136-1) for all supposed controller sleep mode indications (ref. to

[SWS\\_CanSM\\_00456\)](#page-72-0), this condition shall trigger the sub state machine

76 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

[Figure 7-4\)](#page-35-0) of the respective network with

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

77 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.21 State operation to do in: S\_CHECK\_WFLAG\_IN\_CC\_SLEEP**

<span id="page-76-0"></span>**[SWS\_CanSM\_00458]** ⌈ As long the sub state machine

CANSM\_BSM\_DeinitPnSupported (ref. to

78 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[Figure 7-4\)](#page-35-0) is in the state S\_CHECK\_WFLAG\_IN\_CC\_SLEEP, the CanSM module operate the do action DO\_CHECK\_WFLAG and therefore repeat the API request CanIf\_CheckTrcvWakeFlag (ref. to chapter [8.5.1\)](#page-130-3) and use the configured CAN

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

79 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

Transceiver of the related Network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) as Transceiver

**[SWS\_CanSM\_00459]** ⌈ The guarding condition G\_CHECK\_WFLAG\_E\_OK of the sub

parameter.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.21.3.22 Guarding condition: G\_CHECK\_WFLAG\_E\_OK**

state machine CANSM\_BSM\_DeinitPnSupported (ref. to

80 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[SWS\\_CanSM\\_00462](#page-84-0) has returned E\_OK.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[Figure 7-4\)](#page-35-0) shall be passed, if the API call of [SWS\\_CanSM\\_00458](#page-76-0) or

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

81 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.23 Trigger: T\_CHECK\_WFLAG\_INDICATED**

CanSM\_CheckTransceiverWakeFlagIndication (ref. to SWS\_CanSM\_00416)

shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to

<span id="page-80-0"></span>**[SWS\_CanSM\_00460]** ⌈ The callback function

82 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[Figure 7-4\)](#page-35-0) of the CAN network with T\_CHECK\_WFLAG\_INDICATED, if the function parameter Transceiver of CanSM\_CheckTransceiverWakeFlagIndication

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

83 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

matches to the configured CAN Transceiver (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) of the

**[SWS\_CanSM\_00461]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

[ECUC\\_CanSM\\_00336\)](#page-136-1) for the callback function CanSM\_CheckTransceiver-WakeFlagIndication (ref. to [SWS\\_CanSM\\_00460\)](#page-80-0), this condition shall trigger

the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to

CAN network.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.21.3.24 Trigger: T\_CHECK\_WFLAG\_TIMEOUT**

84 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

[Figure 7-4\)](#page-35-0) of the respective network with

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

T\_CHECK\_WFLAG\_TIMEOUT.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

85 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.21.3.25 State operation to do in: S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP**

<span id="page-84-0"></span>**[SWS\_CanSM\_00462]** ⌈ As long the sub state machine

CANSM\_BSM\_DeinitPnSupported (ref. to

86 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[Figure 7-4\)](#page-35-0) is in the state S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP, the CanSM module operate the do action DO\_CHECK\_WFLAG and therefore repeat the API request CanIf\_CheckTrcvWakeFlag (ref. to chapter [8.5.1\)](#page-130-3) and use the configured

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

87 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CAN Transceiver of the related Network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) as

Transceiver parameter.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.21.3.26 Trigger: T\_REPEAT\_MAX**

<span id="page-86-0"></span>**[SWS\_CanSM\_00463]** ⌈ If the sub state machine

CANSM\_BSM\_DeinitPnSupported (ref. to

88 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[SWS\\_CanSM\\_00453,](#page-68-0) [SWS\\_CanSM\\_00458,](#page-76-0) [SWS\\_CanSM\\_00462\)](#page-84-0) more often than

[Figure 7-4\)](#page-35-0) has repeated any of the CanIf API calls (ref. to [SWS\\_CanSM\\_00438,](#page-36-0)

[SWS\\_CanSM\\_00441,](#page-44-0) [SWS\\_CanSM\\_00446,](#page-52-0) [SWS\\_CanSM\\_00450,](#page-60-0)

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_STANDBY\_INDICATED [G\_TRCV\_STANDBY\_E\_OK]

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CHECK\_WFLAG\_TIMEOUT

T\_CC\_SLEEP\_INDICATED

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_CHECK\_WFLAG\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

do / DO\_CHECK\_WFLAG

[S\\_CHECK\\_WUF\\_IN\\_NOT\\_CC\\_SLEEP\\_WAIT](#page-35-0)

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

ExitPoint

AUTOSAR CP Release 4.4.0

EntryPoint

Junction

T\_REPEAT\_MAX

T\_CHECK\_WFLAG\_INDICATED

89 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

configured (ref. to [ECUC\\_CanSM\\_00335\)](#page-135-5) without getting the return value E\_OK and without getting the supposed mode indication callbacks (ref. to [SWS\\_CanSM\\_00444,](#page-48-0)

CANSM\_BSM\_DeinitPnSupported with T\_REPEAT\_MAX.⌋ (SRS\_Can\_01142,

[SWS\\_CanSM\\_00448,](#page-56-0) [SWS\\_CanSM\\_00452,](#page-64-0) [SWS\\_CanSM\\_00456,](#page-72-0)

[SWS\\_CanSM\\_00460\)](#page-80-0), this shall trigger the sub state machine

SRS\_Can\_01145)

90 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) is in the state

**Figure 7-5: CANSM\_BSM\_DeinitPnNotSupported, sub state machine of CANSM\_BSM\_S\_PRE\_NOCOM**

T\_TRCV\_STANDBY\_INDICATED

**7.2.21.4 Sub state machine: CANSM\_BSM\_DeInitPnNotSupported**

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_SET\_TRCV\_MODE\_NORMAL

do / DO\_SET\_TRCV\_MODE\_STANDBY

ExitPoint

<span id="page-89-0"></span>**7.2.21.4.1State operation to do in: S\_CC\_STOPPED**

<span id="page-89-1"></span>**[SWS\_CanSM\_00464]** ⌈ As long the sub state machine

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

T\_CC\_SLEEP\_INDICATED

T\_TRCV\_NORMAL\_INDICATED

CANSM\_BSM\_DeinitPnNotSupportedProceed

[CANSM\_BSM\_G\_CC\_STOPPED\_E\_OK]

S\_CC\_STOPPED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_CC\_STOPPED\_INDICATED

S\_CC\_SLEEP\_WAIT

T\_CC\_SLEEP\_INDICATED

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL\_WAIT

T\_TRCV\_NORMAL\_TIMEOUT

T\_CC\_SLEEP\_TIMEOUT

S\_TRCV\_STANDBY\_WAIT

CANSM\_BSM\_T\_TRCV\_STANDBY\_TIMOUT

S\_CC\_SLEEP

[G\_CC\_SLEEP\_E\_OK]

S\_TRCV\_NORMAL

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY

[G\_TRCV\_STANDBY\_E\_OK]

stm CANSM\_BSM\_DeinitPnNotSupported

EntryPoint

T\_REPEAT\_MAX

91 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

S\_CC\_STOPPED, the CanSM module shall operate the do action

to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to

**7.2.21.4.2Guarding condition: CANSM\_BSM\_G\_CC\_STOPPED\_OK**

E\_OK.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.21.4.3Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.21.4.4Trigger: T\_CC\_STOPPED\_TIMEOUT**

**7.2.21.4.5State operation to do in: S\_CC\_SLEEP**

is different.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.21.4.6Guarding condition: G\_CC\_SLEEP\_E\_OK**

E\_OK.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

<span id="page-90-1"></span>**[SWS\_CanSM\_00468]** ⌈ As long the sub state machine

S\_CC\_SLEEP, the CanSM module shall operate the do action

passed, if all API calls of [SWS\\_CanSM\\_00468](#page-90-1) have returned

the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request

shall be passed, if all API calls of [SWS\\_CanSM\\_00464](#page-89-1) have returned

of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request

[SWS\\_CanSM\\_00638\)](#page-24-2) is different.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal

**[SWS\_CanSM\_00465]** ⌈ The guarding condition CANSM\_BSM\_G\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0)

<span id="page-90-0"></span>**[SWS\_CanSM\_00466]** ⌈ If CanSM module has got all mode indications (ref. to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to stop the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00464\)](#page-89-1), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) of the CAN network with T\_CC\_STOPPED\_INDICATED.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**[SWS\_CanSM\_00467]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-136-1) for all supposed controller stopped mode indications (ref. to

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) of the respective network

DO\_SET\_CC\_MODE\_SLEEP and therefore repeat for all configured CAN controllers of

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal to CAN\_CS\_SLEEP, if the current CAN controller mode (ref. to [SWS\\_CanSM\\_00638\)](#page-24-2)

**[SWS\_CanSM\_00469]** ⌈ The guarding condition G\_CC\_SLEEP\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) shall be

[SWS\\_CanSM\\_00466\)](#page-90-0), this condition shall trigger the sub state machine

with T\_CC\_STOPPED\_TIMEOUT.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) is in the state

92 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**[SWS\_CanSM\_00556]** ⌈ If no CAN Transceiver is configured for the CAN network, then this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported

(ref. to [Figure 7-5\)](#page-89-0) of the CAN network in the state S\_TRCV\_NORMAL with T\_TRCV\_NORMAL\_INDICATED.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.21.4.7Trigger: T\_CC\_SLEEP\_INDICATED**

**7.2.21.4.8Trigger: T\_CC\_SLEEP\_TIMEOUT**

**7.2.21.4.9State operation to do in: S\_TRCV\_NORMAL**

SRS\_Can\_01145)

<span id="page-91-0"></span>**[SWS\_CanSM\_00470]** ⌈ If CanSM module has got all mode indications (ref. to

CAN network with T\_CC\_SLEEP\_INDICATED.⌋ (SRS\_Can\_01142,

[SWS\\_CanSM\\_00470\)](#page-91-0), this condition shall trigger the sub state machine

with T\_CC\_SLEEP\_TIMEOUT.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

(ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1), then as long the sub state machine

S\_TRCV\_NORMAL, the CanSM module shall operate the do action

**7.2.21.4.10 Guarding condition: G\_TRCV\_NORMAL\_E\_OK**

passed, if the API call of [SWS\\_CanSM\\_00472](#page-91-1) has returned

E\_OK.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.21.4.11 Trigger: T\_TRCV\_NORMAL\_INDICATED**

<span id="page-91-2"></span>**[SWS\_CanSM\_00474]** ⌈ If CanSM module has got the

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) is in the state

CANTRCV\_TRCVMODE\_NORMAL.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) the API request CanIf\_SetTrcvMode (ref. to chapter [8.5.1\)](#page-130-3) with TransceiverMode equal to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to set the CAN controllers of the CAN network to sleep mode (ref. to [SWS\\_CanSM\\_00468\)](#page-90-1), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) of the

**[SWS\_CanSM\_00471]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-136-1) for all supposed controller sleep mode indications (ref. to

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) of the respective network

<span id="page-91-1"></span>**[SWS\_CanSM\_00472]** ⌈ If for the CAN network a CAN Transceiver is configured

**[SWS\_CanSM\_00473]** ⌈ The guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) shall be

CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to SWS\_CanSM\_00399) for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) after the respective request (ref. to [SWS\\_CanSM\\_00472\)](#page-91-1), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) of the CAN network with T\_TRCV\_NORMAL\_INDICATED.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

93 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**[SWS\_CanSM\_00479]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

[ECUC\\_CanSM\\_00336\)](#page-136-1) for the supposed transceiver standby indication (ref. to

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) of the respective

[SWS\\_CanSM\\_00478\)](#page-92-1), this condition shall trigger the sub state machine

**7.2.21.4.12 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

**7.2.21.4.13 State operation to do in: S\_TRCV\_STANDBY**

(ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1), then as long the sub state machine

S\_TRCV\_STANDBY, the CanSM module shall operate the do action

**7.2.21.4.14 Guarding condition: G\_TRCV\_STANDBY\_E\_OK**

be passed, if the API call of [SWS\\_CanSM\\_00476](#page-92-0) has returned

E\_OK.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

SRS\_Can\_01145)

the state S\_TRCV\_STANDBY with

**7.2.21.4.15 Trigger: T\_TRCV\_STANDBY\_INDICATED**

<span id="page-92-1"></span>**[SWS\_CanSM\_00478]** ⌈ If CanSM module has got the

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) is in the state

CANTRCV\_TRCVMODE\_STANDBY.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

DO\_SET\_TRCV\_MODE\_STANDBY and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) the API request CanIf\_SetTrcvMode (ref. to chapter [8.5.1\)](#page-130-3) with TransceiverMode equal to

**[SWS\_CanSM\_00477]** ⌈ The guarding condition G\_TRCV\_STANDBY\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) shall

CANTRCV\_TRCVMODE\_STANDBY mode indication (ref. to SWS\_CanSM\_00399) for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) after the respective request (ref. to [SWS\\_CanSM\\_00476\)](#page-92-0), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) of the

**[SWS\_CanSM\_00557]** ⌈ If no CAN Transceiver is configured for the CAN network

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) of the CAN network in

CAN network with T\_TRCV\_STANDBY\_INDICATED.⌋ (SRS\_Can\_01142,

(ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1), then this shall trigger the sub state machine

T\_TRCV\_STANDBY\_INDICATED.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.21.4.16 Trigger: CANSM\_BSM\_T\_TRCV\_STANDBY\_TIMEOUT**

**[SWS\_CanSM\_00475]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

[ECUC\\_CanSM\\_00336\)](#page-136-1) for the supposed transceiver normal indication (ref. to [SWS\\_CanSM\\_00474\)](#page-91-2), this condition shall trigger the sub state machine

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) of the respective network with T\_TRCV\_NORMAL\_TIMEOUT.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

<span id="page-92-0"></span>**[SWS\_CanSM\_00476]** ⌈ If for the CAN network a CAN Transceiver is configured

94 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CANSM\_BSM\_S\_FULLCOM CANSM\_BSM\_S\_SILENTCOM\_BOR (ref. to [Figure 7-6\)](#page-93-2) shall invocate Dem\_SetEventStatus (ref. to chapter [8.5.1\)](#page-130-3) with the parameters

<span id="page-93-2"></span>**Figure 7-6: CANSM\_BSM\_S\_SILENTCOM\_BOR, sub state machine of CANSM\_BSM**

[**SWS\_CanSM\_00605**]⌈ The effect E\_BUS\_OFF of the sub state machine

network with CANSM\_BSM\_T\_TRCV\_STANDBY\_TIMEOUT.⌋ (SRS\_Can\_01142,

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-89-0) has repeated any of the

[SWS\\_CanSM\\_00470,](#page-91-0) [SWS\\_CanSM\\_00474,](#page-91-2) [SWS\\_CanSM\\_00478\)](#page-92-1), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported with T\_REPEAT\_MAX

S\_RESTART\_CC

[G\_RESTART\_CC\_E\_OK]

CANSM\_BSM\_S\_RESTART\_CC\_WAIT

T\_RESTART\_CC\_TIMEOUT

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

[SWS\\_CanSM\\_00472,](#page-91-1) [SWS\\_CanSM\\_00476\)](#page-92-0) more often than configured (ref. to [ECUC\\_CanSM\\_00335\)](#page-135-5) without getting the return value E\_OK and without getting the

CanIf API calls (ref. to [SWS\\_CanSM\\_00464,](#page-89-1) [SWS\\_CanSM\\_00468,](#page-90-1)

supposed mode indication callbacks (ref. to [SWS\\_CanSM\\_00466,](#page-90-0)

**7.2.22 Sub state machine: CANSM\_BSM\_S\_SILENTCOM\_BOR**

do / DO\_SET\_CC\_MODE\_STARTED

ExitPoint

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

SRS\_Can\_01145)

**7.2.21.4.17 Trigger: T\_REPEAT\_MAX**

<span id="page-93-0"></span>.⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

stm CANSM\_BSM\_S\_SILENTCOM\_BOR

**7.2.22.1 Effect: E\_BUS\_OFF**

/E\_BUS\_OFF

EntryPoint

<span id="page-93-1"></span>**[SWS\_CanSM\_00480]** ⌈ If the sub state machine

95 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

EventId := CANSM\_E\_BUS\_OFF (ref. to [ECUC\\_CanSM\\_00070\)](#page-143-1) and

**7.2.22.2 State operation: S\_RESTART\_CC**

<span id="page-94-0"></span>[**SWS\_CanSM\_00604**]⌈ As long the sub state machine

SRS\_Can\_01145, SRS\_Can\_01144, SRS\_Can\_01146)

SRS\_Can\_01145, SRS\_Can\_01144, SRS\_Can\_01146)

**7.2.22.4 Trigger: T\_RESTART\_CC\_INDICATED**

**7.2.22.3 G\_RESTART\_CC\_E\_OK**

SRS\_Can\_01144, SRS\_Can\_01146)

SRS\_Can\_01144, SRS\_Can\_01146)

controller is already TX OFF, ref. to CanIf SWS).

**7.2.22.6 Effect: E\_TX\_OFF**

**7.2.22.5 T\_RESTART\_CC\_TIMEOUT**

EventStatus := DEM\_EVENT\_STATUS\_PRE\_FAILED.⌋ (SRS\_BSW\_00422)

CANSM\_BSM\_S\_SILENTCOM\_BOR (ref. to [Figure 7-6\)](#page-93-2) is in the state S\_RESTART\_CC, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [SWS\\_CanSM\\_00638\)](#page-24-2) is different.⌋ (SRS\_Can\_01142,

[**SWS\_CanSM\_00603**]⌈ The guarding condition G\_RESTART\_CC\_OK of the sub state machine CANSM\_BSM\_S\_SILENTCOM\_BOR (ref. to [Figure 7-6\)](#page-93-2) shall be passed, if all API calls of [SWS\\_CanSM\\_00604](#page-94-0) have returned E\_OK.⌋ (SRS\_Can\_01142,

<span id="page-94-1"></span>[**SWS\_CanSM\_00600**]⌈ If CanSM module has got all mode indications (ref. to

T\_RESTART\_CC\_INDICATED.⌋ (SRS\_Can\_01142, SRS\_Can\_01145,

[SWS\\_CanSM\\_00600\)](#page-94-1), this condition shall trigger the sub state machine

T\_RESTART\_CC\_TIMEOUT.⌋ (SRS\_Can\_01142, SRS\_Can\_01145,

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to start the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00604\)](#page-94-0), this shall trigger the sub state CANSM\_BSM\_S\_SILENTCOM\_BOR (ref. to [Figure 7-6\)](#page-93-2) of the CAN network with

[**SWS\_CanSM\_00602**]⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-136-1) for all supposed controller started mode indications (ref. to

CANSM\_BSM\_S\_SILENTCOM\_BOR (ref. to [Figure 7-6\)](#page-93-2) of the respective network with

The effect E\_TX\_OFF shall do nothing (default PDU mode after restart of CAN

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_NORMAL\_WAIT

T\_TRCV\_NORMAL\_TIMEOUT

S\_CC\_STOPPED\_WAIT

[G\_CC\_STOPPED\_E\_OK]

S\_CC\_STARTED\_WAIT

T\_CC\_STARTED\_INDICATED

T\_CC\_STARTED\_TIMEOUT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_NORMAL\_INDICATED

ExitPoint T o FULLCOM

96 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**[SWS\_CanSM\_00484]** ⌈ The guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-95-2) shall be passed, if

<span id="page-95-0"></span>**7.2.23 Sub state machine: CANSM\_BSM\_S\_PRE\_FULLCOM**

S\_TRCV\_NORMAL do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

T\_CC\_STOPPED\_INDICATED

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED

S\_CC\_STARTED do / DO\_SET\_CC\_MODE\_STARTED

<span id="page-95-2"></span>**7.2.23.1 State operation to do in: S\_TRCV\_NORMAL**

[8.5.1\)](#page-130-3) with TransceiverMode equal to

(ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1), then as long the sub state machine

CANTRCV\_TRCVMODE\_NORMAL.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.23.2 Guarding condition: G\_TRCV\_NORMAL\_E\_OK**

T\_REPEAT\_MAX [G\_CC\_STARTED\_E\_OK]

T\_CC\_STARTED\_INDICATED

**Figure 7-7: CANSM\_BSM\_S\_PRE\_FULLCOM, sub state machine of CANSM\_BSM**

<span id="page-95-1"></span>**[SWS\_CanSM\_00483]** ⌈ If for the CAN network a CAN Transceiver is configured

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-95-2) is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) the API request CanIf\_SetTrcvMode (ref. to chapter

T\_CC\_STOPPED\_INDICATED

stm CANSM\_BSM\_S\_PRE\_FULLCOM

T\_REPEAT\_MAX

T\_REPEAT\_MAX

EntryPoint

ExitPoint REPEAT\_MAX

97 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to stop the CAN controllers of

the API call of [SWS\\_CanSM\\_00483](#page-95-1) has returned E\_OK.⌋ (SRS\_Can\_01145,

T\_TRCV\_NORMAL\_INDICATED.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to SWS\_CanSM\_00399) for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) after the respective request (ref. to [SWS\\_CanSM\\_00483\)](#page-95-1), this shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-95-2) of the CAN network with

**[SWS\_CanSM\_00558]** ⌈ If no CAN Transceiver is configured for the CAN network

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-95-2) of the CAN network in the state

**[SWS\_CanSM\_00486]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

[ECUC\\_CanSM\\_00336\)](#page-136-1) for the supposed transceiver normal indication (ref. to

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-95-2) of the respective network with

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-95-2) is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [SWS\\_CanSM\\_00638\)](#page-24-2) is different.⌋ (SRS\_Can\_01145,

**[SWS\_CanSM\_00488]** ⌈ The guarding condition G\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-95-2) shall be passed, if

all API calls of [SWS\\_CanSM\\_00487](#page-96-1) have returned E\_OK.⌋ (SRS\_Can\_01145,

<span id="page-96-2"></span>**[SWS\_CanSM\_00489]** ⌈ If CanSM module has got all mode indications (ref. to

[SWS\\_CanSM\\_00485\)](#page-96-0), this condition shall trigger the sub state machine

T\_TRCV\_NORMAL\_TIMEOUT.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

(ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1), then this shall trigger the sub state machine

S\_TRCV\_NORMAL with T\_TRCV\_NORMAL\_INDICATED.⌋ (SRS\_Can\_01145,

**7.2.23.3 Trigger: T\_TRCV\_NORMAL\_INDICATED**

<span id="page-96-0"></span>**[SWS\_CanSM\_00485]** ⌈ If CanSM module has got the

**7.2.23.4 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

**7.2.23.5 State operation to do in: S\_CC\_STOPPED**

<span id="page-96-1"></span>**[SWS\_CanSM\_00487]** ⌈ As long the sub state machine

**7.2.23.6 Guarding condition: G\_CC\_STOPPED\_OK**

**7.2.23.7 Trigger: T\_CC\_STOPPED\_INDICATED**

SRS\_Can\_01142)

SRS\_Can\_01142)

SRS\_Can\_01142)

SRS\_Can\_01142)

98 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

the CAN network (ref. to [SWS\\_CanSM\\_00487\)](#page-96-1), this shall trigger the sub state

T\_CC\_STOPPED\_INDICATED.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

[SWS\\_CanSM\\_00489\)](#page-96-2), this condition shall trigger the sub state machine

T\_CC\_STOPPED\_TIMEOUT.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.23.9 State operation to do in: S\_CC\_STARTED**

<span id="page-97-0"></span>**[SWS\_CanSM\_00491]** ⌈ As long the sub state machine

**7.2.23.10 Guarding condition: G\_CC\_STARTED\_OK**

**7.2.23.11 Trigger: T\_CC\_STARTED\_INDICATED**

**7.2.23.12 Trigger: T\_CC\_STARTED\_TIMEOUT**

SRS\_Can\_01142)

SRS\_Can\_01142)

**7.2.23.8 Trigger: T\_CC\_STOPPED\_TIMEOUT**

machine CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-95-2) of the CAN network with

**[SWS\_CanSM\_00490]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-136-1) for all supposed controller stopped mode indications (ref. to

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-95-2) of the respective network with

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-95-2) is in the state S\_CC\_STARTED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [SWS\\_CanSM\\_00638\)](#page-24-2) is different.⌋ (SRS\_Can\_01145,

**[SWS\_CanSM\_00492]** ⌈ The guarding condition G\_CC\_STARTED\_OK of the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-95-2) shall be passed, if

all API calls of [SWS\\_CanSM\\_00491](#page-97-0) have returned E\_OK.⌋ (SRS\_Can\_01145,

<span id="page-97-1"></span>**[SWS\_CanSM\_00493]** ⌈ If CanSM module has got all mode indications (ref. to

T\_CC\_STARTED\_INDICATED.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

[SWS\\_CanSM\\_00493\)](#page-97-1), this condition shall trigger the sub state machine

T\_CC\_STARTED\_TIMEOUT.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to start the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00491\)](#page-97-0), this shall trigger the sub state

machine CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-95-2) of the CAN network with

**[SWS\_CanSM\_00494]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-136-1) for all supposed controller started mode indications (ref. to

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-95-2) of the respective network with

S\_NO\_BUS\_OFF

[G\_BUS\_OFF\_PASSIVE] /E\_BUS\_OFF\_PASSIVE

T\_BUS\_OFF /E\_BUS\_OFF

99 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[ECUC\\_CanSM\\_00339\)](#page-141-1) and the time duration since the effect E\_TX\_ON is greater or

**Figure 7-8: CANSM\_BSM\_S\_FULLCOM, sub state machine of CANSM\_BSM**

**[SWS\_CanSM\_00496]** ⌈ The guarding condition G\_BUS\_OFF\_PASSIVE of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) shall be passed, if

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION

T\_TX\_TIMEOUT\_EXCEPTION

S\_RESTART\_CC

<span id="page-98-2"></span>**7.2.24.1 Guarding condition: G\_BUS\_OFF\_PASSIVE**

CANSM\_BOR\_TX\_CONFIRMATION\_POLLING is disabled (ref. to

ExitPoint TxTimeout

**7.2.23.13 Trigger: T\_REPEAT\_MAX**

<span id="page-98-0"></span>SRS\_Can\_01142)

stm CANSM\_BSM\_S\_FULLCOM

[G\_TX\_ON] /E\_TX\_ON

S\_TX\_OFF

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

do / DO\_SET\_CC\_MODE\_STARTED

T\_RESTART\_CC\_TIMEOUT

CANSM\_BSM\_S\_RESTART\_CC\_WAIT

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

[G\_RESTART\_CC\_E\_OK]

<span id="page-98-1"></span>**[SWS\_CanSM\_00495]** ⌈ If the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM

CANSM\_BSM\_S\_PRE\_FULLCOM with T\_REPEAT\_MAX.⌋ (SRS\_Can\_01145,

[SWS\\_CanSM\\_00483,](#page-95-1) [SWS\\_CanSM\\_00487,](#page-96-1) [SWS\\_CanSM\\_00491\)](#page-97-0) more often than configured (ref. to [ECUC\\_CanSM\\_00335\)](#page-135-5) without getting the return value E\_OK and without getting the supposed mode indication callbacks (ref. to [SWS\\_CanSM\\_00485,](#page-96-0) [SWS\\_CanSM\\_00489,](#page-96-2) [SWS\\_CanSM\\_00493\)](#page-97-1), this shall trigger the sub state machine

(ref. to [Figure 7-7\)](#page-95-2) has repeated any of the CanIf API calls (ref. to

**7.2.24 Sub state machine CANSM\_BSM\_S\_FULLCOM**

S\_BUS\_OFF\_CHECK

T\_BUS\_OFF /E\_BUS\_OFF

AUTOSAR CP Release 4.4.0

EntryPoint

T\_CHANGE\_BR\_REQUEST /E\_CHANGE\_BR\_BSWM\_MODE

> ExitPoint CHANGE\_BR

100 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[**SWS\_CanSM\_00653**]⌈ If more than one CAN controller belongs to one CAN

CanSM\_ControllerBusOff, then the CanSM shall stop in context of the effect

network and for one of its controllers a bus-off is indicated with

equal the configuration parameter CANSM\_BOR\_TIME\_TX\_ENSURED (ref. to

**[SWS\_CanSM\_00497]** ⌈ The guarding condition G\_BUS\_OFF\_PASSIVE of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) shall be passed, if

[ECUC\\_CanSM\\_00339\)](#page-141-1) and the API CanIf\_GetTxConfirmationState (ref. to chapter [8.5.1\)](#page-130-3) returns CANIF\_TX\_RX\_NOTIFICATION for all configured CAN

controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2).⌋ (SRS\_Can\_01145,

**[SWS\_CanSM\_00498]** ⌈ The effect E\_BUS\_OFF\_PASSIVE of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) shall invocate Dem\_SetEventStatus (ref. to chapter [8.5.1\)](#page-130-3) with the parameters EventId := CANSM\_E\_BUS\_OFF (ref. to

CanSM\_SetBaudrate request (ref. to [SWS\\_CANSM\\_00503\)](#page-123-0), this shall trigger the state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) and respectively the

T\_CHANGE\_BR\_REQUEST (causes either a direct baud rate change if possible via CanIf\_SetBaudrate or the start of the required asynchronous process to do

**[SWS\_CanSM\_00528]** ⌈ The effect E\_CHANGE\_BR\_BSWM\_MODE of the sub state

parameters Network := CanSMComMNetworkHandleRef and CurrentState := CANSM\_BSWM\_CHANGE\_BAUDRATE.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

<span id="page-99-1"></span>**[SWS\_CanSM\_00500]** ⌈ The callback function CanSM\_ControllerBusOff (ref. to SWS\_CanSM\_00064) shall trigger the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) for the CAN network with T\_BUS\_OFF, if one of its configured CAN controllers matches to the function parameter ControllerId of the callback function CanSM\_ControllerBusOff.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) shall call for the

corresponding CAN network the API BswM\_CanSM\_CurrentState with the

[ECUC\\_CanSM\\_00130\)](#page-140-2).⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

CANSM\_BOR\_TX\_CONFIRMATION\_POLLING is enabled (ref. to

**7.2.24.2 Effect: E\_BUS\_OFF\_PASSIVE**

[ECUC\\_CanSM\\_00070\)](#page-143-1) and EventStatus := DEM\_EVENT\_STATUS\_PASSED.⌋ (SRS\_BSW\_00422)

**7.2.24.3 Trigger: T\_CHANGE\_BR\_REQUEST**

that⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.24.5 Trigger: T\_BUS\_OFF**

<span id="page-99-0"></span>**[SWS\_CanSM\_00507]** ⌈ If no condition is present to deny the

parent state machine CANSM\_BSM (ref. to [Figure 7-1\)](#page-23-1) with

**7.2.24.4 Effect: E\_CHANGE\_BR\_BSWM\_MODE**

SRS\_Can\_01142)

101 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to start the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00509\)](#page-100-0), this shall trigger the sub state

E\_BUS\_OFF the other CAN contoller(s) of the CAN network, too.⌋

**[SWS\_CanSM\_00508]** ⌈ The effect E\_BUS\_OFF of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) shall call at 1st place for the corresponding CAN network the API BswM\_CanSM\_CurrentState with the

**[SWS\_CanSM\_00521]** ⌈ The effect E\_BUS\_OFF of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) shall call at 2nd place for the

COMM\_SILENT\_COMMUNICATION.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

**[SWS\_CanSM\_00522]** ⌈ The effect E\_BUS\_OFF of the sub state machine

corresponding CAN network the API ComM\_BusSM\_ModeIndication with the

CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) shall invocate Dem\_SetEventStatus (ref. to chapter [8.5.1\)](#page-130-3) with the parameters EventId := CANSM\_E\_BUS\_OFF (ref. to

<span id="page-100-0"></span>**[SWS\_CanSM\_00509]** ⌈ As long the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) is in the state S\_RESTART\_CC, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal

:= CANSM\_BSWM\_BUS\_OFF.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

parameters Channel := CanSMComMNetworkHandleRef (ref. to

parameters Network := CanSMComMNetworkHandleRef and CurrentState

(SRS\_Can\_01145, SRS\_Can\_01142)

[ECUC\\_CanSM\\_00161\)](#page-141-0) and ComMode :=

[ECUC\\_CanSM\\_00070\)](#page-143-1) and EventStatus :=

DEM\_EVENT\_STATUS\_PRE\_FAILED.⌋ (SRS\_BSW\_00422)

**7.2.24.7 State operation to do in: S\_RESTART\_CC**

to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to

**7.2.24.8 Guarding condition: G\_RESTART\_CC\_OK**

**7.2.24.9 Trigger: T\_RESTART\_CC\_INDICATED**

SRS\_Can\_01142)

[SWS\\_CanSM\\_00638\)](#page-24-2) is different.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

**[SWS\_CanSM\_00510]** ⌈ The guarding condition G\_RESTART\_CC\_OK of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) shall be passed, if all

API calls of [SWS\\_CanSM\\_00509](#page-100-0) have returned E\_OK.⌋ (SRS\_Can\_01145,

<span id="page-100-1"></span>**[SWS\_CanSM\_00511]** ⌈ If CanSM module has got all mode indications (ref. to

**7.2.24.6 Effect: E\_BUS\_OFF**

102 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API function CanIf\_SetPduMode (ref. to chapter [8.5.1\)](#page-130-3) with the parameters ControllerId := CanSMControllerId (ref.

CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) of the CAN network with T\_RESTART\_CC\_INDICATED.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

[SWS\\_CanSM\\_00511\)](#page-100-1), this condition shall trigger the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) of the respective network with

T\_RESTART\_CC\_TIMEOUT.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

[ECUC\\_CanSM\\_00131\)](#page-140-4).⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

to [ECUC\\_CanSM\\_00131\)](#page-140-4).⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

<User\_GetBusOffDelay>.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

**[SWS\_CanSM\_00512]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-136-1) for all supposed controller started mode indications (ref. to

<span id="page-101-0"></span>**[SWS\_CanSM\_00514]** ⌈ If CanSMEnableBusOffDelay is FALSE, then guarding condition G\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) shall be passed after a time duration of CanSMBorTimeL1 (ref. to [ECUC\\_CanSM\\_00128\)](#page-140-3) related to the last T\_BUS\_OFF, if the count of bus-off recovery retries with E\_BUS\_OFF without passing the guarding condition G\_BUS\_OFF\_PASSIVE is lower than CanSMBorCounterL1ToL2 (ref. to

<span id="page-101-1"></span>**[SWS\_CanSM\_00515]** ⌈ If CanSMEnableBusOffDelay is FALSE, then the

[ECUC\\_CanSM\\_00129\)](#page-140-5) related to the last T\_BUS\_OFF, if the count of bus-off recovery retries with E\_BUS\_OFF without passing the guarding condition

guarding condition G\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) shall be passed after a time duration of CanSMBorTimeL2 (ref. to

G\_BUS\_OFF\_PASSIVE is greater than or equal to CanSMBorCounterL1ToL2 (ref.

**[SWS\_CanSM\_00636]** ⌈ If CanSMEnableBusOffDelay is TRUE, then the guarding conditions of [SWS\\_CANSM\\_00514](#page-101-0) and [SWS\\_CANSM\\_00515](#page-101-1) shall be passed after the specified time duration in each case plus the additional random delay value,

which shall be requested after the bus-off event with the configured call back function

**[SWS\_CanSM\_00516]** ⌈ If ECU passive is FALSE (ref. to [SWS\\_CanSM\\_00646\)](#page-112-4), then the effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to

[Figure 7-8\)](#page-98-2) shall call at 1st place for the configured CAN controllers of the CAN

**7.2.24.10 Trigger: T\_RESTART\_CC\_TIMEOUT**

**7.2.24.11 Effect: E\_TX\_OFF**

**7.2.24.13 Effect: E\_TX\_ON**

The effect E\_TX\_OFF shall do nothing.

**7.2.24.12 Guarding condition: G\_TX\_ON**

103 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

to [ECUC\\_CanSM\\_00141\)](#page-142-2) and PduModeRequest :=

to [ECUC\\_CanSM\\_00141\)](#page-142-2) and PduModeRequest := CANIF\_TX\_OFFLINE\_ACTIVE.⌋ (SRS\_Can\_01158)

**7.2.24.14 Trigger: T\_TX\_TIMEOUT\_EXCEPTION**

(SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.24.15 Notes**

to SWS\_CANSM\_00410) shall trigger the sub state machine

[**SWS\_CanSM\_00648**] If ECU passive is TRUE (ref. to [SWS\\_CanSM\\_00646\)](#page-112-4), then the effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) shall call at 1st place for the configured CAN controllers of the CAN

network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API function CanIf\_SetPduMode (ref. to chapter [8.5.1\)](#page-130-3) with the parameters ControllerId := CanSMControllerId (ref.

parameters Network := CanSMComMNetworkHandleRef and CurrentState := CANSM\_BSWM\_FULL\_COMMUNICATION.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

CanSMComMNetworkHandleRef (ref. to [ECUC\\_CanSM\\_00161\)](#page-141-0) and ComMode :=

[**SWS\_CanSM\_00584**] ⌈ The callback function CanSM\_TxTimeoutException (ref.

CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) with T\_TX\_TIMEOUT\_EXCEPTION.⌋

In the state S\_NO\_BUS\_OFF no state operation is required for the CanSM module.

**[SWS\_CanSM\_00517]** ⌈ The effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) shall call at 2nd place for the corresponding CAN network the API BswM\_CanSM\_CurrentState with the

**[SWS\_CanSM\_00518]** ⌈ The effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-98-2) shall call at 3rd place the API

ComM\_BusSM\_ModeIndication with the parameters Channel :=

COMM\_FULL\_COMMUNICATION.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

CANIF\_ONLINE.⌋ (SRS\_Can\_01158)

104 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[**SWS\_CanSM\_00577**] ⌈ The guarding condition G\_CC\_STOPPED\_E\_OK of the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-103-0) shall

**7.2.24.16 Sub state machine: CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION**

S\_CC\_STARTED

T\_CC\_STARTED\_TIMEOUT

[G\_CC\_STOPPED\_E\_OK]

T\_CC\_STOPPED\_TIMEOUT

EntryPoint S\_TX\_TIMEOUT\_EXCEPTION\_PROCEED

do / DO\_SET\_CC\_MODE\_STARTED()

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STARTED\_E\_OK]

S\_CC\_STARTED\_WAIT

T\_CC\_STARTED\_INDICATED

**Figure 7-9: CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION, sub state machine of CANSM\_BSM\_S\_FULLCOM**

[**SWS\_CanSM\_00576**]⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-136-1) for all supposed controller stopped mode indications (ref. to

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-103-0) of the respective network with T\_CC\_STOPPED\_TIMEOUT.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

[SWS\\_CanSM\\_00579\)](#page-104-0), this condition shall trigger the sub state machine

be passed, if all API calls of [SWS\\_CanSM\\_00578](#page-104-1) have returned E\_OK.⌋

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED()

stm CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION

ExitPoint TxTimeout

(SRS\_Can\_01145, SRS\_Can\_01142)

<span id="page-103-0"></span>**7.2.24.16.1 Trigger: T\_CC\_STOPPED\_TIMEOUT**

**7.2.24.16.2 Guarding condition: G\_CC\_STOPPED\_E\_OK**

T\_CC\_STARTED\_INDICATED

AUTOSAR CP Release 4.4.0

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

105 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal

**7.2.24.16.3 State operation: DO\_SET\_CC\_MODE\_STOPPED()**

S\_CC\_STOPPED, the CanSM module shall operate the do action

to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to

of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request

[SWS\\_CanSM\\_00638\)](#page-24-2) is different.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

<span id="page-104-0"></span>[**SWS\_CanSM\_00579**] ⌈ If CanSM module has got all mode indications (ref. to

[**SWS\_CanSM\_00580**] ⌈ If CanSM module has got all mode indications (ref. to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to start the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00582\)](#page-104-2), this shall trigger the sub state

machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-103-0) of the CAN network with T\_CC\_STARTED\_INDICATED.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

[**SWS\_CanSM\_00581**]⌈ The guarding condition G\_CC\_STARTED\_E\_OK of the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-103-0) shall

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-103-0) is in the state

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to stop the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00524\)](#page-107-0), this shall trigger the sub state

machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-103-0) of the CAN network with T\_CC\_STOPPED\_INDICATED.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-103-0) is in the state

DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal

<span id="page-104-1"></span>[**SWS\_CanSM\_00578**] ⌈ As long the sub state machine

**7.2.24.16.4 Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.24.16.5 Trigger: T\_CC\_STARTED\_INDICATED**

**7.2.24.16.6 Guarding condition: G\_CC\_STARTED\_E\_OK**

E\_OK.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

be passed, if all API calls of [SWS\\_CanSM\\_00582](#page-104-2) have returned

S\_CC\_STARTED, the CanSM module shall operate the do action

to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to

of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request

[SWS\\_CanSM\\_00638\)](#page-24-2) is different.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.24.16.7 State operation: DO\_SET\_CC\_MODE\_STARTED**

<span id="page-104-2"></span>[**SWS\_CanSM\_00582**] ⌈ As long the sub state machine

106 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.24.16.8 Trigger: T\_REPEAT\_MAX**

(SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.24.16.9 ExitPoint: TxTimeout**

[**SWS\_CANSM\_00575**] ⌈ If the sub state machine

indication, this shall trigger the sub state machine

**[SWS\_CanSM\_00655]**⌈ If the sub state machine

CANIF\_ONLINE unless T\_REPEAT\_MAX occurred.⌋ ()

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION with T\_REPEAT\_MAX.⌋

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-103-0) has repeated the CanIf API to restart the CAN controllers(s) of the CAN network more often than configured (ref. to [ECUC\\_CanSM\\_00335\)](#page-135-5) without getting the supposed mode

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to Figure 7-9) is triggered with T\_CC\_STARTED\_INDICATED, the API CanIf\_SetPduMode() shall be called with

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED /E\_CHANGE\_BAUDRATE

ExitPoint

FULL\_OR\_SILENT\_COM

107 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-106-1"></span>**Figure 7-10: CANSM\_BSM\_S\_CHANGE\_BAUDRATE, sub state machine of CANSM\_BSM**

**7.2.25.1 State operation to do on entry: DO\_SET\_BAUDRATE\_DIRECT**

CanSM\_SetBaudrate ().⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

<span id="page-106-2"></span>[**SWS\_CanSM\_00639**]⌈ The state operation DO\_SET\_BAUDRATE\_DIRECT (ref. to [Figure 7-10\)](#page-106-1) shall call the API request CanIf\_SetBaudrate (ref. to chapter [8.5.2\)](#page-131-0) for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141](#page-142-2) with the respective ControllerId parameter. It shall use as BaudRateConfigID parameter the respective function parameter BaudRateConfigID from the call

<span id="page-106-0"></span>**7.2.25 Sub state machine: CANSM\_BSM\_S\_CHANGE\_BAUDRATE**

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED /E\_CHANGE\_BAUDRATE

entry / DO\_SET\_BAUDRATE\_DIRECT

[G\_SET\_BAUDRATE\_DIRECT\_NOT\_OK]

do / DO\_SET\_CC\_MODE\_STARTED

T\_CC\_STARTED\_INDICATED [G\_NO\_COM\_MODE\_REQUESTED]

S\_CC\_STARTED\_WAIT

CANSM\_BSM\_S\_CHANGE\_BAUDRATE\_PROCEED

[G\_CC\_STOPPED\_E\_OK]

T\_CC\_STOPPED\_TIMEOUT

CANSM\_BSM\_CHANGE\_BR\_SYNC

S\_CC\_STARTED

T\_CC\_STARTED\_TIMEOUT

[G\_CC\_STARTED\_E\_OK] T\_CC\_STARTED\_INDICATED

T\_CC\_STARTED\_INDICATED [G\_NO\_COM\_MODE\_NOT\_REQUESTED]

stm CANSM\_BSM\_S\_CHANGE\_BAUDRATE

ExitPoint NO\_COM

T\_REPEAT\_MAX

EntryPoint

AUTOSAR CP Release 4.4.0

[G\_SET\_BAUDRATE\_DIRECT\_OK]

108 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**7.2.25.2 Guarding condition: G\_SET\_BAUDRATE\_DIRECT\_OK**

[**SWS\_CanSM\_00642**]⌈ If any of the CanIf\_SetBaudrate (ref. to

[Figure 7-10\)](#page-106-1) shall be passed.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-106-1) is in the state

[SWS\\_CanSM\\_00638\)](#page-24-2) is different.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

S\_CC\_STOPPED, the CanSM module shall operate the do action

to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to

**7.2.25.5 Guarding condition: G\_CC\_STOPPED\_OK**

passed, if all API calls of [SWS\\_CanSM\\_00524](#page-107-0) have returned

E\_OK.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.25.6 Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.25.7 Trigger: T\_CC\_STOPPED\_TIMEOUT**

of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request

shall be passed.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.25.4 State operation to do in: S\_CC\_STOPPED**

<span id="page-107-0"></span>**[SWS\_CanSM\_00524]** ⌈ As long the sub state machine

[**SWS\_CanSM\_00641**]⌈ If all CanIf\_SetBaudrate (ref. to [SWS\\_CanSM\\_00639\)](#page-106-2) requests returned with E\_OK, the guarding condition G\_SET\_BAUDRATE\_DIRECT\_OK

**7.2.25.3 Guarding conditions: G\_SET\_BAUDRATE\_DIRECT\_NOT\_OK**

[SWS\\_CanSM\\_00639\)](#page-106-2) requests did return with E\_NOT\_OK, the guarding condition G\_SET\_BAUDRATE\_NOT\_OK of the state CANSM\_BSM\_CHANGE\_BR\_SYNC (ref. to

DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal

**[SWS\_CanSM\_00525]** ⌈ The guarding condition G\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-106-1) shall be

<span id="page-107-1"></span>**[SWS\_CanSM\_00526]** ⌈ If CanSM module has got all mode indications (ref. to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to stop the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00524\)](#page-107-0), this shall trigger the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-106-1) of the CAN network with T\_CC\_STOPPED\_INDICATED.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

**[SWS\_CanSM\_00527]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-136-1) for all supposed controller stopped mode indications (ref. to

CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-106-1) of the respective network

[SWS\\_CanSM\\_00526\)](#page-107-1), this condition shall trigger the sub state machine

with T\_CC\_STOPPED\_TIMEOUT.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

109 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**[SWS\_CanSM\_00535]** ⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-136-1) for all supposed controller started mode indications (ref.

**7.2.25.8 Effect: E\_CHANGE\_BAUDRATE**

[ECUC\\_CanSM\\_00161\)](#page-141-0) and ComMode :=

()⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

**[SWS\_CanSM\_00529]** ⌈ The effect E\_CHANGE\_BAUDRATE of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-106-1) shall call at 1st place for the corresponding CAN network the API ComM\_BusSM\_ModeIndication with the

**[SWS\_CanSM\_00531]** ⌈ The effect E\_CHANGE\_BAUDRATE of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-106-1) shall call at 2nd place for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request CanIf\_SetBaudrate (ref. to chapter [8.5.2\)](#page-131-0) with the respective ControllerId parameter and shall use as BaudRateConfigID parameter the

DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-130-3) with ControllerMode equal

**[SWS\_CanSM\_00533]** ⌈ The guarding condition G\_CC\_STARTED\_OK of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-106-1) shall be

<span id="page-108-1"></span>**[SWS\_CanSM\_00534]** ⌈ If CanSM module has got all mode indications (ref. to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) after the respective requests to start the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00532\)](#page-108-0), this shall trigger the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-106-1) of the CAN network with T\_CC\_STARTED\_INDICATED.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

parameters Channel := CanSMComMNetworkHandleRef (ref. to

COMM\_NO\_COMMUNICATION.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

remembered BaudRateConfigID from the call CanSM\_SetBaudrate

CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-106-1) is in the state

[SWS\\_CanSM\\_00638\)](#page-24-2) is different.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

S\_CC\_STARTED, the CanSM module shall operate the do action

to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to

**7.2.25.10 Guarding condition: G\_CC\_STARTED\_OK**

passed, if all API calls of [SWS\\_CanSM\\_00532](#page-108-0) have returned

E\_OK.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.25.11 Trigger: T\_CC\_STARTED\_INDICATED**

**7.2.25.12 Trigger: T\_CC\_STARTED\_TIMEOUT**

of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) the API request

**7.2.25.9 State operation to do in: S\_CC\_STARTED**

<span id="page-108-0"></span>**[SWS\_CanSM\_00532]** ⌈ As long the sub state machine

110 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

Based on this foundation, the following section specifies particular errors arranged in

t[oSWS\\_CanSM\\_00534\)](#page-108-1), this condition shall trigger the sub state machine

with T\_CC\_STARTED\_TIMEOUT.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-106-1) has repeated the

**7.2.25.14 Guarding condition: G\_NO\_COM\_MODE\_REQUESTED**

referenced CanIf APIs (ref. to [SWS\\_CanSM\\_00524,](#page-107-0) [SWS\\_CanSM\\_00532\)](#page-108-0) for the CAN controllers of the corresponding CAN network more often than configured (ref. to [ECUC\\_CanSM\\_00335\)](#page-135-5) without getting the return value E\_OK and without getting the supposed mode indications (ref. to [SWS\\_CanSM\\_00526,](#page-107-1) [SWS\\_CanSM\\_00534\)](#page-108-1), this shall trigger the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE with

CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-106-1) shall pass the guarding condition G\_NO\_COM\_MODE\_REQUESTED, if the latest accepted communication mode

request with CanSM\_RequestComMode (ref. to [SWS\\_CanSM\\_00635\)](#page-24-0) for the respective network handle of the state machine has been with the parameter ComM\_Mode equal to COMM\_NO\_COMMUNICATION.⌋ (SRS\_Can\_01145,

**7.2.25.15 Guarding condition: G\_NO\_COM\_MODE\_NOT\_REQUESTED**

respective network handle of the state machine has been with the parameter

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types, which

<span id="page-109-0"></span>COMM\_FULL\_COMMUNICATION.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-106-1) shall pass the guarding condition G\_NO\_COM\_MODE\_NOT\_REQUESTED, if the latest accepted communication mode request with CanSM\_RequestComMode (ref. to [SWS\\_CanSM\\_00635\)](#page-24-0) for the

**7.2.25.13 Trigger: T\_REPEAT\_MAX**

<span id="page-109-1"></span>**[SWS\_CanSM\_00536]** ⌈ If the sub state machine

T\_REPEAT\_MAX.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

<span id="page-109-2"></span>**[SWS\_CanSM\_00542]** ⌈ The sub state machine

<span id="page-109-3"></span>**[SWS\_CanSM\_00543]** ⌈ The sub state machine

ComM\_Mode equal to COMM\_SILENT\_COMMUNICATION or

SRS\_Can\_01142)

**7.3 Error classification**

may occur in BSW modules.

the respective subsections below.

CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-106-1) of the respective network

111 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CanSMMainFunctionTimePeriod.

Depending on CanSMModeRequestRepetitionMax and

<span id="page-110-0"></span>**7.3.1 Development Errors**

[**SWS\_CanSM\_00654**]⌈

API service used without module initialization

API service called with

API service called with wrong parameter

API service called with wrong parameter

API service called with wrong parameter

DeInit API service called when not all CAN networks are in state CANSM\_NO\_COMMUNI

<span id="page-110-1"></span>⌋ (SRS\_BSW\_00337)

**7.3.2 Runtime Errors**

[SWS\_CanSM\_00664]⌈

*Detection Criteria:*

*Time Required:*

*Secondary Parameters:* None

*Monitor Frequency* Continuous

**7.3.2.1 CANSM\_E\_MODE\_REQUEST\_TIMEOUT**

*Recommended DTC:* Assigned by DEM

*Error Name:* CANSM\_E\_MODE\_REQUEST\_TIMEOUT

configuration

*Short Description:* Mode request for a network failed more often than allowed by

CanIf\_CheckTrcvWakeFlag() ->

*Long Description:* The CAN State Manager was not able to change the mode of a CAN

CanSM\_CheckTransceiverWakeFlagIndication()

wrong pointer

CATION

This chapter shall list all Development Errors that can be detected within this

*Type or error Relevance Related error code Value* 

Development CANSM\_E\_UNINIT 0x01

Development CANSM\_E\_PARAM\_POINTER 0x02

Development CANSM\_E\_INVALID\_NETWORK\_HANDLE 0x03

Development CANSM\_E\_PARAM\_CONTROLLER 0x04

Development CANSM\_E\_PARAM\_TRANSCEIVER 0x05

Development CANSM\_E\_NOT\_IN\_NO\_COM 0x0B

network after CanSMModeRequestRepetitionMax retries. It monitors the

following CanIf services and the corresponding indications: CanIf\_SetControllerMode() -> CanSM\_ControllerModeIndication() CanIf\_SetTrcvMode() -> CanSM\_TransceiverModeIndication()

CanIf\_ClrTrcvWufFlag() -> CanSM\_ClearTrcvWufFlagIndication()

Fail When the CAN State Manager executed any of the CanIf

shall report the extended production error

Pass When CAN State Manager receives any of the indications

services listed above without receiving the corresponding indication for CanSMModeRequestRepetitionMax times, it

CANSM\_E\_MODE\_REQUEST\_TIMEOUT with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM.

listed above, it shall report the extended production error CANSM\_E\_MODE\_REQUEST\_TIMEOUT with event status DEM\_EVENT\_STATUS\_PREPASSED to DEM.

software module. For each error, a value shall be defined.

AUTOSAR CP Release 4.4.0

*[hex]*

112 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[**SWS\_CanSM\_00588**]⌈ To activate Pretended Networking the CanSM module shall

[**SWS\_CanSM\_00589**]⌈ The CanSM shall inform the BswM about the activation status by calling BswM\_CanSM\_CurrentIcomConfiguration.⌋ (SRS\_Can\_01145,

request an ICOM configuration by calling CanIf\_SetIcomConfiguration.⌋

*MIL illumniation:* Assigned by DEM

<span id="page-111-2"></span>**7.3.5 Extended Production Errors**

*Short Description:* Bus-off detection

*Recommended DTC:* Assigned by DEM

*Error Name:* CANSM\_E\_BUS\_OFF (ref. to [ECUC\\_CanSM\\_00070\)](#page-143-1)

*Long Description:* The bus-off recovery state machine of a CAN network has detected a

certain amount of sequential bus-offs without successful recovery

(T\_BUS\_OFF/E\_BUS\_OFF),

Pass After successful transmission of a CAN frame

PRE\_FAILED immediately (in error interrupt context), FAILED depending on debounce configuration of DEM

Fail PRE\_FAILED when CanSM\_ControllerBusOff is called

debouncing to be defined by OEM in DEM

(G\_BUS\_OFF\_PASSIVE/E\_BUS\_OFF\_PASSIVE)

**7.3.5.1 CANSM\_E\_BUS\_OFF**

[SWS\_CanSM\_00666]⌈

*Detection Criteria:*

*Time Required:*

<span id="page-111-4"></span>**7.4.1 Activation**

SRS\_Can\_01142)

<span id="page-111-3"></span>⌋ ()

*Secondary Parameters:* None

*Monitor Frequency* Continuous *MIL illumniation:* Assigned by DEM

**7.4 Pretended Networking function**

(SRS\_Can\_01145, SRS\_Can\_01142)

<span id="page-111-0"></span>⌋ (SRS\_BSW\_00466)

**7.3.3 Transient Faults**

<span id="page-111-1"></span>There are no transient faults

**7.3.4 Production Errors**

113 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-112-0"></span>**7.4.2 Deactivation**

<span id="page-112-1"></span>SRS\_Can\_01142)

(SRS\_Can\_01158)

[**SWS\_CanSM\_00590**]⌈ The CanSM shall call the provided API

**7.5 ECU online active / passive mode**

the ICOM configuration to 0.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

CanIf\_SetIcomConfiguration to deactivate the Pretended Networking and to set back

[**SWS\_CanSM\_00591**]⌈ The CanSM shall inform BswM about the deactivation status by calling BswM\_CanSM\_CurrentIcomConfiguration.⌋ (SRS\_Can\_01145,

<span id="page-112-4"></span>[**SWS\_CanSM\_00646**]⌈ The CanSM state manager shall store the state of the

CanSM\_Passive=true; (ref. to chapter 8: SWS\_CanSM\_00644), then the CanSM

CANIF\_ONLINE at the moment to CANIF\_TX\_OFFLINE\_ACTIVE by calling the API CanIf\_SetPduMode (ref. to chapter [8.5.1\)](#page-130-3) with the parameters ControllerId := CanSMControllerId (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) and PduModeRequest :=

CanSM\_Passive=false; (ref. to chapter 8: SWS\_CanSM\_00644), then the CanSM

CANIF\_TX\_OFFLINE\_ACTIVE at the moment to CANIF\_ONLINE by calling the API CanIf\_SetPduMode (ref. to chapter [8.5.1\)](#page-130-3) with the parameters ControllerId := CanSMControllerId (ref. to [ECUC\\_CanSM\\_00141\)](#page-142-2) and PduModeRequest :=

requested ECU passive mode (ref. to chapter 8: SWS\_CanSM\_00644).⌋

shall change all PDU modes of the configured CAN controllers, which are

shall change all PDU modes of the configured CAN controllers, which are

**[SWS\_CanSM\_00656]**⌈ If the CanSM needs informations about the actual

For details refer to the chapter 7.3 "Error Detection" in *SWS\_BSWGeneral.*

For details refer to the chapter 7.4 "Error notification" in *SWS\_BSWGeneral.*

PduMode, the CanSM shall call the API CanIf\_GetPduMode to get the current Pdu

[**SWS\_CanSM\_00649**]⌈ If CanSM\_SetEcuPassive called with

[**SWS\_CanSM\_00650**]⌈ If CanSM\_SetEcuPassive called with

CANIF\_TX\_OFFLINE\_ACTIVE.⌋ (SRS\_Can\_01158)

CANIF\_ONLINE.⌋ (SRS\_Can\_01158)

<span id="page-112-2"></span>Mode of the CanIf.⌋ ( SRS\_Can\_01158)

**7.6 Error detection**

<span id="page-112-3"></span>**7.7 Error notification**

114 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-113-0"></span>**7.8 Non-functional design rules**

General [\[3\].](#page-9-5)

The CanSM shall cover the software module design requirements of the SRS

115 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-114-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

CanIf CanIf.h CanIf\_NotifStatusType

Can\_GeneralTypes Can\_GeneralTypes.h CanTrcv\_TrcvModeType

ComM Rte\_ComM\_Type.h ComM\_ModeType ComStack\_Types ComStackTypes.h IcomConfigIdType

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types StandardTypes.h Std\_ReturnType

CanIf.h CanIf\_PduModeType

Can\_GeneralTypes.h Can\_ControllerStateType

ComStackTypes.h IcomSwitch\_ErrorType ComStackTypes.h NetworkHandleType

Rte\_Dem\_Type.h Dem\_EventStatusType

StandardTypes.h Std\_VersionInfoType

*Module Header File Imported Type*

<span id="page-114-1"></span>**8.1 Imported types**

**[SWS\_CanSM\_00243]** ⌈

⌋ ()

116 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-115-0"></span>**8.2 Type definitions**

**8.2.1 CanSM\_StateType**

**[SWS\_CanSM\_00596]** ⌈

*Available via:* CanSM.h

**8.2.2 CanSM\_ConfigType**

*Type:* Structure

*Available via:* CanSM.h

**[SWS\_CanSM\_00598]** ⌈

*Type:* Enumeration

*Available via:* CanSM.h ⌋ (SRS\_ModeMgm\_09251)

**[SWS\_CanSM\_00597]** ⌈

*Name:* CanSM\_StateType *Type:* Enumeration

<span id="page-115-2"></span>SRS\_BSW\_00414, SRS\_BSW\_00404)

*Name:* CanSM\_ConfigType

*Range:* -- --

<span id="page-115-3"></span>⌋ (SRS\_BSW\_00400, SRS\_BSW\_00438)

**8.2.3 CanSM\_BswMCurrentStateType**

*Name:* CanSM\_BswMCurrentStateType

<span id="page-115-1"></span>The following tables contain the type definitions of the CanSM module.

*Range:* CANSM\_INITED -- --

*Description:* Defines the values of the internal states of the CanSM module

CANSM\_UNINITED -- --

⌋ (SRS\_BSW\_00405, SRS\_BSW\_00101, SRS\_BSW\_00406, SRS\_BSW\_00358,

*Description:* This type defines a data structure for the post build parameters of the CanSM. At

CANSM\_BSWM\_SILENT\_COMMUNICATION -- -- CANSM\_BSWM\_FULL\_COMMUNICATION -- -- CANSM\_BSWM\_BUS\_OFF -- -- CANSM\_BSWM\_CHANGE\_BAUDRATE -- --

its configuration data, which is necessary for initialization.

*Range:* CANSM\_BSWM\_NO\_COMMUNICATION -- --

*Description:* Can specific communication modes / states notified to the BswM module

initialization the CanSM gets a pointer to a structure of this type to get access to

117 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

Caveat: Caller of the CanSM\_DeInit function has to ensure all CAN networks are in

Note: General behavior and constraints on de-initialization functions are specified by

<span id="page-116-0"></span>**8.3 Function definitions**

**8.3.1 CanSM\_Init**

**[SWS\_CanSM\_00023]** ⌈ *Service name:* CanSM\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

<span id="page-116-2"></span>**8.3.2 CanSM\_DeInit**

**[SWS\_CanSM\_91001]** ⌈

*Service ID[hex]:* 0x14

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

[SWS\_BSW\_00233].

*Available via:* CanSM.h

*Parameters (inout):*

*Service name:* CanSM\_DeInit

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void CanSM\_DeInit(

None

⌋ (SRS\_Can\_01164, SRS\_BSW\_00336)

the sate CANSM\_NO\_COMMUNICATION.

)

void

*Description:* This service de-initializes the CanSM module.

[SWS\_BSW\_00152], [SWS\_BSW\_00072], [SWS\_BSW\_00232],

*Available via:* CanSM.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void CanSM\_Init(

)

None

*Description:* This service initializes the CanSM module

<span id="page-116-1"></span>The following sections specify the provided API functions of the CanSM module.

const CanSM\_ConfigType\* ConfigPtr

*Parameters (in):* ConfigPtr Pointer to init structure for the post build parameters of the CanSM

⌋ (SRS\_BSW\_00405, SRS\_BSW\_00101, SRS\_BSW\_00406, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00404, SRS\_BSW\_00400, SRS\_BSW\_00438)

118 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[SWS\_CanSM\_00660]⌈ If development error detection for the CanSM module is

enabled: The function CanSM\_DeInit shall raise the error

CANSM\_NO\_COMMUNICATION. ⌋ (SRS\_BSW\_00369)

*Syntax:* Std\_ReturnType CanSM\_RequestComMode(

*Reentrancy:* Reentrant (only for different network handles)

*Return value:* Std\_ReturnType E\_OK: Service accepted

requested one.

the configuration of the CanSM module (ref. to

in the configuration of the CanSM module (ref. to

[ECUC\\_CanSM\\_00161\)](#page-141-0).⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

[ECUC\\_CanSM\\_00161\)](#page-141-0).⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

[SWS\\_CanSM\\_00430\)](#page-27-8).⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

function Det\_ReportError with ErrorId parameter

**[SWS\_CanSM\_00555]** ⌈ The CanSM module shall deny the API request

not finished yet after the CanSM\_Init request (ref. to [SWS\\_CanSM\\_00423,](#page-25-6)

**[SWS\_CanSM\_00183]** ⌈ The function CanSM\_RequestComMode shall call the

NetworkHandleType network, ComM\_ModeType ComM\_Mode

*Parameters (in):* network Handle of destined communication network for request ComM\_Mode Requested communication mode

*Description:* This service shall change the communication mode of a CAN network to the

Remark: Please refer to [\[10\]](#page-9-3) for a detailed description of the communication modes.

**[SWS\_CanSM\_00369]** ⌈ The function CanSM\_RequestComMode shall accept its request, if the NetworkHandle parameter of the request is a handle contained in

**[SWS\_CanSM\_00370]** ⌈ The function CanSM\_RequestComMode shall deny its request, if the NetworkHandle parameter of the request is not a handle contained

CanSM\_RequestComMode, if the initial transition for the requested CAN network is

E\_NOT\_OK: Service denied

<span id="page-117-0"></span>**8.3.3 CanSM\_RequestComMode**

)

None

⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

*Sync/Async:* Asynchronous

*Service name:* CanSM\_RequestComMode

**[SWS\_CanSM\_00062]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None

*Available via:* CanSM.h

*Parameters (inout):*

CANSM\_E\_NOT\_IN\_NO\_COM if not all CAN networks are in state

119 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**[SWS\_CanSM\_00187]** ⌈ The function CanSM\_GetCurrentComMode shall call the

CANSM\_E\_INVALID\_NETWORK\_HANDLE, if it does not accept the network handle of

<span id="page-118-1"></span>**[SWS\_CanSM\_00182]** ⌈ If the function CanSM\_RequestComMode accepts the request, the request shall be considered by the CanSM state machine (ref. to

**[SWS\_CanSM\_00184]** ⌈ If the CanSM module is not initialized, when the function

CanSM\_RequestComMode is called, then this function shall call the function

NetworkHandleType network, ComM\_ModeType\* ComM\_ModePtr

*Parameters (in):* network Network handle, whose current communication mode shall be put

E\_NOT\_OK: Service denied *Description:* This service shall put out the current communication mode of a CAN network.

*Parameters (out):* ComM\_ModePtr Pointer, where to put out the current communication mode

<span id="page-118-2"></span>**[SWS\_CanSM\_00282]** ⌈ The CanSM module shall return E\_NOT\_OK for the API

**[SWS\_CanSM\_00371]** ⌈ The function CanSM\_GetCurrentComMode shall accept its request, if the NetworkHandle parameter of the request is a handle contained in

**[SWS\_CanSM\_00372]** ⌈ The function CanSM\_GetCurrentComMode shall deny its request, if the NetworkHandle parameter of the request is not a handle contained

request CanSM\_GetCurrentComMode until the call of the provided API

CanSM\_Init (ref. to SWS\_CANSM\_00023).⌋ (SRS\_Can\_01142)

the request.⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

Det\_ReportError with ErrorId parameter

<span id="page-118-0"></span>CANSM\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

*Service name:* CanSM\_GetCurrentComMode

**8.3.4 CanSM\_GetCurrentComMode**

)

None

*Return value:* Std\_ReturnType E\_OK: Service accepted

the configuration of the CanSM module (ref. to [ECUC\\_CanSM\\_00161\)](#page-141-0).⌋ (SRS\_Can\_01142)

in the configuration of the CanSM module (ref. to [ECUC\\_CanSM\\_00161\)](#page-141-0).⌋ (SRS\_Can\_01142)

function Det\_ReportError with ErrorId parameter

**[SWS\_CanSM\_00063]** ⌈

*Service ID[hex]:* 0x03

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* CanSM.h ⌋ (SRS\_ModeMgm\_09084)

[SWS\\_CanSM\\_00635\)](#page-24-0).⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

*Syntax:* Std\_ReturnType CanSM\_GetCurrentComMode(

out

120 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[**SWS\_CanSM\_00612**]⌈ The function CanSM\_StartWakeupSource shall return E\_NOT\_OK, if the CanSM module is initialized and the network parameter of the

E\_NOT\_OK: Request denied

CANSM\_E\_INVALID\_NETWORK\_HANDLE, if it does not accept the network handle of

**[SWS\_CanSM\_00186]** ⌈ The function CanSM\_GetCurrentComMode shall put out

[SWS\\_CANSM\\_00282\)](#page-118-2), when the function CanSM\_GetCurrentComMode is called, then this function shall call the function Det\_ReportError with ErrorId parameter

**[SWS\_CanSM\_00360]** ⌈ The function CanSM\_GetCurrentComMode shall report the development error CANSM\_E\_PARAM\_POINTER to the DET, if the user of this function hands over a NULL-pointer as ComM\_ModePtr.⌋ (SRS\_Can\_01142)

[SWS\\_CanSM\\_00266\)](#page-24-1) to the designated pointer of type ComM\_ModeType, if it

**[SWS\_CanSM\_00188]** ⌈ If the CanSM module is not initialized (ref. to

the current communication mode for the network handle (ref. to

*Syntax:* Std\_ReturnType CanSM\_StartWakeupSource(

*Parameters (in):* network Affected CAN network

*Return value:* Std\_ReturnType E\_OK: Request accepted

*Description:* This function shall be called by EcuM when a wakeup source shall be started.

[**SWS\_CanSM\_00611**]⌈ The API function CanSM\_StartWakeupSource shall

return E\_NOT\_OK, if the CanSM module is not initialized yet with CanSM\_Init (ref. to

[**SWS\_CanSM\_00617**]⌈ The function CanSM\_StartWakeupSource shall call the function Det\_ReportError with ErrorId parameter CANSM\_E\_UNINIT, if the CanSM module is not initialized yet with CanSM\_Init (ref. to SWS\_CANSM\_00023).

NetworkHandleType network

the request.⌋ (SRS\_Can\_01142)

accepts the request.⌋ (SRS\_Can\_01142)

CANSM\_E\_UNINIT.⌋ (SRS\_Can\_01142)

<span id="page-119-0"></span>**8.3.5 CanSM\_StartWakeupSource**

)

None

SWS\_CANSM\_00023).⌋ (SRS\_Can\_01145)

*Service name:* CanSM\_StartWakeupSource

**[SWS\_CanSM\_00609]** ⌈

*Service ID[hex]:* 0x11

*Parameters (out):* None

*Available via:* CanSM.h

⌋ (SRS\_Can\_01145)

⌋ (SRS\_Can\_01145)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

121 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

request is not a handle contained in the configuration of the CanSM module (ref. to

[**SWS\_CanSM\_00613**]⌈ The function CanSM\_StartWakeupSource shall call the

CANSM\_E\_INVALID\_NETWORK\_HANDLE, if the CanSM module is initialized and the

<span id="page-120-1"></span>[**SWS\_CanSM\_00616**]⌈ The function CanSM\_StartWakeupSource shall return E\_OK and it shall be considered as trigger (ref. to [SWS\\_CanSM\\_00607\)](#page-25-7) for the state machine of the related network, if the CanSM module is initialized and the requested handle is valid concerning the CanSM configuration (ref. to [ECUC\\_CanSM\\_00161\)](#page-141-0).

requested handle is invalid concerning the CanSM configuration (ref. to

[ECUC\\_CanSM\\_00161\)](#page-141-0).⌋ (SRS\_Can\_01145)

[ECUC\\_CanSM\\_00161\)](#page-141-0).⌋ (SRS\_Can\_01145)

**8.3.6 CanSM\_StopWakeupSource**

)

None

SWS\_CANSM\_00023).⌋ (SRS\_Can\_01145)

[ECUC\\_CanSM\\_00161\)](#page-141-0).⌋ (SRS\_Can\_01145)

*Service name:* CanSM\_StopWakeupSource

*Syntax:* Std\_ReturnType CanSM\_StopWakeupSource(

*Parameters (in):* network Affected CAN network

*Return value:* Std\_ReturnType E\_OK: Request accepted

*Description:* This function shall be called by EcuM when a wakeup source shall be stopped.

[**SWS\_CanSM\_00618**]⌈ The API function CanSM\_StopWakeupSource shall return

E\_NOT\_OK, if the CanSM module is not initialized yet with CanSM\_Init (ref. to

[**SWS\_CanSM\_00619**]⌈ The function CanSM\_StopWakeupSource shall call the function Det\_ReportError with ErrorId parameter CANSM\_E\_UNINIT, if the CanSM module is not initialized yet with CanSM\_Init (ref. to SWS\_CANSM\_00023).

[**SWS\_CanSM\_00620**]⌈ The function CanSM\_StopWakeupSource shall return E\_NOT\_OK, if the CanSM module is initialized and the network parameter of the request is not a handle contained in the configuration of the CanSM module (ref. to

E\_NOT\_OK: Request denied

NetworkHandleType network

<span id="page-120-0"></span>⌋ (SRS\_Can\_01145)

**[SWS\_CanSM\_00610]** ⌈

*Service ID[hex]:* 0x12

*Parameters (out):* None

*Available via:* CanSM.h

⌋ (SRS\_Can\_01145)

⌋ (SRS\_Can\_01145)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

function Det\_ReportError with ErrorId parameter

122 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

[**SWS\_CanSM\_00621**]⌈ The function CanSM\_StopWakeupSource shall call the

CANSM\_E\_INVALID\_NETWORK\_HANDLE, if the CanSM module is initialized and the

<span id="page-121-0"></span>[**SWS\_CanSM\_00622**]⌈ The function CanSM\_StopWakeupSource shall return E\_OK and it shall be considered as trigger (ref. to [SWS\\_CanSM\\_00608\)](#page-25-8) for the state machine of the related network, if the CanSM module is initialized and the requested handle is valid concerning the CanSM configuration (ref. to [ECUC\\_CanSM\\_00161\)](#page-141-0).

requested handle is invalid concerning the CanSM configuration (ref. to

function Det\_ReportError with ErrorId parameter

[ECUC\\_CanSM\\_00161\)](#page-141-0).⌋ (SRS\_Can\_01145)

⌋ (SRS\_Can\_01145)

123 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-122-0"></span>**8.3.7 Optional**

**8.3.7.1 CanSM\_GetVersionInfo**

*Service name:* CanSM\_GetVersionInfo

)

None

⌋ (SRS\_BSW\_00407, SRS\_BSW\_00003)

*Syntax:* void CanSM\_GetVersionInfo(

Std\_VersionInfoType\* VersionInfo

*Parameters (out):* VersionInfo Pointer to where to store the version information of this module.

**[SWS\_CanSM\_00374]** ⌈ The function CanSM\_GetVersionInfo shall report the development error CANSM\_E\_PARAM\_POINTER to the DET, if the user of this function hands over a NULL-pointer as VersionInfo.⌋ (SRS\_BSW\_00407, SRS\_BSW\_00003)

> NetworkHandleType Network, uint16 BaudRateConfigID

*Reentrancy:* Reentrant for different Networks. Non reentrant for the same Network.

change

rate started

*Description:* This service shall start an asynchronous process to change the baud rate for the

baud rate modifications the controllers might have to reset.

Network Handle of the addressed CAN network for the baud rate

CanControllerBaudRateConfigID)

Std\_ReturnType E\_OK: Service request accepted, setting of (new) baud

configured CAN controllers of a certain CAN network. Depending on necessary

E\_NOT\_OK: Service request not accepted

BaudRateConfigID references a baud rate configuration by ID (see

*Description:* This service puts out the version information of this module (module ID, vendor ID, vendor specific version numbers related to BSW00407)

**[SWS\_CanSM\_00024]** ⌈

*Service ID[hex]:* 0x01

*Return value:* None

*Available via:* CanSM.h

**8.3.7.2 CanSM\_SetBaudrate**

*Service name:* CanSM\_SetBaudrate

)

None

*Syntax:* Std\_ReturnType CanSM\_SetBaudrate(

**[SWS\_CanSM\_00561]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (out):* None

*Available via:* CanSM.h

⌋ (SRS\_Can\_01142)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

124 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**[SWS\_CanSM\_00569]** ⌈ The CanSM module shall provide the API function CanSM\_SetBaudrate, if the CANSM\_SET\_BAUDRATE\_API parameter (ref. to [ECUC\\_CanSM\\_00343\)](#page-138-0) is configured with the value TRUE. ⌋ (SRS\_Can\_01142)

**[SWS\_CanSM\_00570]** The CanSM module shall not provide the API function CanSM\_SetBaudrate, if the CANSM\_SET\_BAUDRATE\_API parameter (ref. to [ECUC\\_CanSM\\_00343\)](#page-138-0) is configured with the value FALSE. ⌋ (SRS\_Can\_01142)

Network handles of the CanSM module (ref. to [ECUC\\_CanSM\\_00161\)](#page-141-0).⌋ (SRS\_Can\_01142)

Det\_ReportError with ErrorId parameter

[7.3\)](#page-109-0).⌋ (SRS\_Can\_01142)

**[SWS\_CanSM\_00586]** ⌈

*Service ID[hex]:* 0x0f

*Parameters* None

the network handle of the request.⌋ (SRS\_Can\_01142)

COMM\_FULL\_COMMUNICATION.⌋ (SRS\_Can\_01142)

if the requested CAN network is not in the communication mode

API request, if the CanSM module is not initialized.⌋ (SRS\_Can\_01142)

CanSM module is not initialized, then this function shall call the function

request according to [SWS\\_CANSM\\_00502](#page-123-1) and [SWS\\_CANSM\\_00505,](#page-123-2)

process for the requested baud rate change as specified with

*Syntax:* Std\_ReturnType CanSM\_SetIcomConfiguration(

*Reentrancy:* Reentrant only for different network handles

NetworkHandleType Network,

ConfigurationId Requested Configuration

IcomConfigIdType ConfigurationId

*Parameters (in):* Network Handle of destined communication network for request

[SWS\\_CANSM\\_00507.](#page-99-0)⌋ (SRS\_Can\_01142)

*Service name:* CanSM\_SetIcomConfiguration

**8.3.7.3 CanSM\_SetIcomConfiguration**

)

*Sync/Async:* Asynchronous

<span id="page-123-1"></span>**[SWS\_CanSM\_00502]** ⌈ The CanSM module shall deny the CanSM\_SetBaudrate API request, if the NetworkHandle parameter does not match to the configured

**[SWS\_CanSM\_00504]** ⌈ The function CanSM\_SetBaudrate shall call the function

CANSM\_E\_INVALID\_NETWORK\_HANDLE (ref. to chapter [7.3\)](#page-109-0), if it does not accept

<span id="page-123-2"></span>**[SWS\_CanSM\_00505]** ⌈ The function CanSM\_SetBaudrate shall deny its request,

<span id="page-123-3"></span>**[SWS\_CanSM\_00530]** ⌈ The CanSM module shall deny the CanSM\_SetBaudrate

**[SWS\_CanSM\_00506]** ⌈ If the function CanSM\_SetBaudrate is called and the

Det\_ReportError with ErrorId parameter CANSM\_E\_UNINIT (ref. to chapter

<span id="page-123-0"></span>**[SWS\_CanSM\_00503]** ⌈ IIf no condition is present to deny the CanSM\_SetBaudrate

[SWS\\_CANSM\\_00530,](#page-123-3) then the CanSM module shall return E\_OK and operate the

125 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CanSM\_SetEcuPassive, if the CanSMTxOfflineActiveSupport parameter (ref. to [ECUC\\_CanSM\\_00349\)](#page-139-0) is configured with the value TRUE.⌋ (SRS\_Can\_01158)

*(inout):*

*Parameters (out):* None

*Available via:* CanSM.h

**8.3.7.4 CanSM\_SetEcuPassive**

*Service name:* CanSM\_SetEcuPassive

)

None

**[SWS\_CanSM\_00644]** ⌈

*Service ID[hex]:* 0x13

*Parameters (out):* None

*Available via:* CanSM.h

⌋ (SRS\_Can\_01158)

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ (SRS\_Can\_01142)

*Return value:* Std\_ReturnType E\_OK: Request accepted

return value of the requested CanIf API.⌋ (SRS\_Can\_01142)

*Syntax:* Std\_ReturnType CanSM\_SetEcuPassive(

*Return value:* Std\_ReturnType E\_OK: Request accepted

boolean CanSM\_Passive

only

[**SWS\_CanSM\_00645**]⌈ The CanSM module shall provide the API function

*Description:* This function can be used to set all CanSM channels of the ECU to a receive only

requested one.

E\_NOT\_OK: Request denied

*Description:* This service shall change the Icom Configuration of a CAN network to the

CanSM\_SetIcomConfiguration, if the CANSM\_ICOM\_SUPPORT parameter (ref. to

[**SWS\_CanSM\_00599**]⌈ The CanSM module shall provide the API function

[ECUC\\_CanSM\\_00345\)](#page-137-0) is configured with the value TRUE.⌋ (SRS\_Can\_01142)

[**SWS\_CanSM\_00593**]⌈ If the requested Network is configured for the CanSM module, the API CanSM\_SetIcomConfiguration shall request an ICOM configuration for a given channel in order to activate or deactivate Pretended

Networking (ref. to chapter [7.4\)](#page-111-3) and return E\_OK or E\_NOT\_OK depending on the

[**SWS\_CanSM\_00594**]⌈ If the requested Network is not configured for the CanSM module, the API CanSM\_SetIcomConfiguration shall return E\_NOT\_OK and notify the DET error CANSM\_E\_INVALID\_NETWORK\_HANDLE.⌋ (SRS\_Can\_01142)

CanSM\_Passive TRUE: set all CanSM channels to passive, i.e. receive

E\_NOT\_OK: Request not accepted

mode. This mode will be kept either until it is set back, or the ECU is reset.

FALSE: set all CanSM channels back to non-passive

126 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-125-0"></span>**8.3.8 Call-back notifications**

**8.3.9 CanSM\_ControllerBusOff**

*Service name:* CanSM\_ControllerBusOff

None

⌋ (SRS\_BSW\_00359, SRS\_BSW\_00333)

)

**[SWS\_CanSM\_00064]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None *Return value:* None

SRS\_BSW\_00333)

SRS\_BSW\_00333) Additional remarks:

(polling mode).

*Parameters (inout):*

*Sync/Async:* Synchronous

*Available via:* CanSM\_CanIf.h

<span id="page-125-1"></span>This is a list of functions provided for other modules.

*Syntax:* void CanSM\_ControllerBusOff(

*Reentrancy:* Reentrant (only for different CanControllers)

uint8 ControllerId

*Parameters (in):* ControllerId CAN controller, which detected a bus-off event

handling for the impacted CAN network.

parameter CANSM\_E\_PARAM\_CONTROLLER.⌋ (SRS\_BSW\_00359,

CanSM\_ControllerBusOff is called, then the function

**[SWS\_CanSM\_00189]** ⌈ If the function CanSM\_ControllerBusOff gets a

*Description:* This callback function notifies the CanSM about a bus-off event on a certain CAN

Controller, which is not configured as CanSMControllerId in the configuration of the CanSM module, it shall call the function Det\_ReportError with ErrorId

**[SWS\_CanSM\_00190]** ⌈ If the CanSM module is not initialized, when the function

**[SWS\_CanSM\_00235]** ⌈ If the CanSM module is initialized and the input parameter

CanSMControllerId, this bus-off event shall be considered by the CAN Network

CanSM\_ControllerBusOff shall call the function Det\_ReportError with ErrorId parameter CANSM\_E\_UNINIT.⌋ (SRS\_BSW\_00359, SRS\_BSW\_00333)

Controller is one of the CAN controllers configured with the parameter

1.) The call context is either on interrupt level (interrupt mode) or on task level

state machine (ref. to [SWS\\_CanSM\\_00500\)](#page-99-1).⌋ (SRS\_BSW\_00359,

2.) Reentrancy is necessary for multiple CAN controller usage.

controller, which needs to be considered with the specified bus-off recovery

127 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

*Description:* This callback shall notify the CanSM module about a CAN transceiver mode

<span id="page-126-0"></span>**8.3.10 CanSM\_ControllerModeIndication**

)

None

change.

**8.3.11 CanSM\_TransceiverModeIndication**

)

None

change.

⌋ (SRS\_Can\_01145, SRS\_Can\_01142)

*Available via:* CanSM\_CanIf.h

*Service name:* CanSM\_TransceiverModeIndication

*Reentrancy:* Reentrant for different CAN Transceivers

*Available via:* CanSM\_CanIf.h

*Service name:* CanSM\_ControllerModeIndication

*Syntax:* void CanSM\_ControllerModeIndication(

*Reentrancy:* Reentrant (only for different CAN controllers)

uint8 ControllerId,

*Parameters (in):* ControllerId CAN controller, whose mode has changed ControllerMode Notified CAN controller mode

*Description:* This callback shall notify the CanSM module about a CAN controller mode

a ControllerId, which is not configured as CanSMControllerId in the

ErrorId parameter CANSM\_E\_PARAM\_CONTROLLER.⌋ (SRS\_Can\_01145)

CanSM\_ControllerModeIndication is called, then the function

<span id="page-126-1"></span>with ErrorId parameter CANSM\_E\_UNINIT.⌋ (SRS\_Can\_01145)

*Syntax:* void CanSM\_TransceiverModeIndication(

uint8 TransceiverId,

*Parameters (in):* TransceiverId CAN transceiver, whose mode has changed TransceiverMode Notified CAN transceiver mode

**[SWS\_CanSM\_00397]** ⌈ If the function CanSM\_ControllerModeIndication gets

configuration of the CanSM module, it shall call the function Det\_ReportError with

**[SWS\_CanSM\_00398]** ⌈ If the CanSM module is not initialized, when the function

CanSM\_ControllerModeIndication shall call the function Det\_ReportError

CanTrcv\_TrcvModeType TransceiverMode

Can\_ControllerStateType ControllerMode

**[SWS\_CanSM\_00396]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Can\_01145)

**[SWS\_CanSM\_00399]** ⌈

*Service ID[hex]:* 0x09

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous

*Parameters (inout):*

*Sync/Async:* Synchronous

128 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**[SWS\_CanSM\_00400]** ⌈ If the function CanSM\_TransceiverModeIndication gets a TransceiverId, which is not configured as CanSMTransceiverId in the configuration of the CanSM module, it shall call the function Det\_ReportError with

**[SWS\_CanSM\_00401]** ⌈ If the CanSM module is not initialized, when the function

CanSM\_TransceiverModeIndication shall call the function Det\_ReportError

*Description:* This function shall notify the CanSM module, that the CanNm has detected for the

**[SWS\_CanSM\_00411]** ⌈ The function CanSM\_TxTimeoutException shall report

referenced with a Channel, which is not configured as CanSMNetworkHandle in the CanSM configuration, it shall report CANSM\_E\_INVALID\_NETWORK\_HANDLE to

**[SWS\_CanSM\_00412]** ⌈ If the function CanSM\_TxTimeoutException is

within the respective network state machine of the CanSM module.

affected partial CAN network a tx timeout exception, which shall be recovered

ErrorId parameter CANSM\_E\_PARAM\_TRANSCEIVER.⌋ (SRS\_Can\_01145)

CanSM\_TransceiverModeIndication is called, then the function

NetworkHandleType Channel

<span id="page-127-0"></span>with ErrorId parameter CANSM\_E\_UNINIT.⌋ (SRS\_Can\_01145)

**8.3.12 CanSM\_TxTimeoutException**

)

None

*Service name:* CanSM\_TxTimeoutException

*Syntax:* void CanSM\_TxTimeoutException(

*Parameters (in):* Channel Affected CAN network

CANSM\_E\_UNINIT to the DET, if the CanSM is not initialized

<span id="page-127-1"></span>Remarks: Reentrancy is necessary for different Channels.

*Syntax:* void CanSM\_ClearTrcvWufFlagIndication( uint8 Transceiver

**8.3.13 CanSM\_ClearTrcvWufFlagIndication**

)

*Service name:* CanSM\_ClearTrcvWufFlagIndication

**[SWS\_CanSM\_00410]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None *Return value:* None

yet.⌋ (SRS\_Can\_01145)

the DET.⌋ (SRS\_Can\_01145)

**[SWS\_CanSM\_00413]** ⌈

*Service ID[hex]:* 0x08

*Sync/Async:* Synchronous

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* CanSM\_CanIf.h

⌋ (SRS\_Can\_01142, SRS\_Can\_01145)

129 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CanSM\_CheckTransceiverWakeFlagIndication gets a TransceiverId, which is not configured (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) in the configuration of the

CanSM module, it shall call the function Det\_ReportError with ErrorId

*Description:* This callback function indicates the CanIf\_CheckTrcvWakeFlag API process end

*Reentrancy:* Reentrant for different CAN Transceivers

None

*Available via:* CanSM\_CanIf.h

*Parameters (inout):*

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Can\_01145)

yet.⌋ (SRS\_Can\_01145)

**[SWS\_CanSM\_00416]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Can\_01145)

yet.⌋ (SRS\_Can\_01145)

*Parameters (inout):*

*Sync/Async:* Synchronous

*Available via:* CanSM\_CanIf.h

**[SWS\_CanSM\_00417]** ⌈ The function

**[SWS\_CanSM\_00418]** ⌈ If the function

)

None

*Parameters (in):* Transceiver Requested Transceiver

for the notified CAN Transceiver.

<span id="page-128-0"></span>**8.3.14 CanSM\_CheckTransceiverWakeFlagIndication**

*Service name:* CanSM\_CheckTransceiverWakeFlagIndication

*Reentrancy:* Reentrant for different CAN Transceivers

*Syntax:* void CanSM\_CheckTransceiverWakeFlagIndication(

uint8 Transceiver

*Parameters (in):* Transceiver Requested Transceiver

for the notified CAN Transceiver.

CanSM\_CheckTransceiverWakeFlagIndication shall report CANSM\_E\_UNINIT to the DET, if the CanSM module is not initialized

parameter CANSM\_E\_PARAM\_TRANSCEIVER.⌋ (SRS\_Can\_01145)

*Description:* This callback function shall indicate the CanIf\_ClearTrcvWufFlag API process end

**[SWS\_CanSM\_00414]** ⌈ The function CanSM\_ClearTrcvWufFlagIndication

**[SWS\_CanSM\_00415]** ⌈ If the function CanSM\_ClearTrcvWufFlagIndication gets a TransceiverId, which is not configured (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) in the configuration of the CanSM module, it shall call the function Det\_ReportError with ErrorId parameter CANSM\_E\_PARAM\_TRANSCEIVER.⌋ (SRS\_Can\_01145)

shall report CANSM\_E\_UNINIT to the DET, if the CanSM is not initialized

130 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

ControllerId CAN Controller Id, whose configuration has changed.

ICOM\_SWITCH\_E\_FAILED: Switch to requested Configuration

IcomConfigIdType ConfigurationId,

IcomSwitch\_ErrorType Error

ConfigurationId Changed Configuration Id

Error ICOM\_SWITCH\_E\_OK: No Error

failed. Severe Error.

<span id="page-129-0"></span>**8.3.15 CanSM\_ConfirmPnAvailability**

)

None

*Service name:* CanSM\_ConfirmPnAvailability

*Syntax:* void CanSM\_ConfirmPnAvailability(

communication mode.

configured Transceiver as input parameter (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1).⌋ (SRS\_Can\_01145)

CANSM\_E\_PARAM\_TRANSCEIVER.⌋ (SRS\_Can\_01145)

*Syntax:* void CanSM\_CurrentIcomConfiguration(

*Reentrancy:* Reentrant only for different network handles

uint8 ControllerId,

<span id="page-129-1"></span>**8.3.16 CanSM\_CurrentIcomConfiguration**

)

*Service name:* CanSM\_CurrentIcomConfiguration

uint8 TransceiverId

*Parameters (in):* TransceiverId CAN transceiver, which was checked for PN availability

*Description:* This callback function indicates that the transceiver is running in PN

notify the CanNm module (ref. to [SWS\\_CanSM\\_00422\)](#page-24-3), if it is called with a

the DET, if the CanSM module is not initialized yet.⌋ (SRS\_Can\_01145)

**[SWS\_CanSM\_00546]** ⌈ The function CanSM\_ConfirmPnAvailability shall

The function CanSM\_ConfirmPnAvailability shall report CANSM\_E\_UNINIT to

If the function CanSM\_ConfirmPnAvailability gets a TransceiverId, which is not configured (ref. to [ECUC\\_CanSM\\_00137\)](#page-142-1) in the configuration of the CanSM module, it shall call the function Det\_ReportError with ErrorId parameter

**[SWS\_CanSM\_00419]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Can\_01145)

**[SWS\_CanSM\_00420]** ⌈

**[SWS\_CanSM\_00421]** ⌈

**[SWS\_CanSM\_00587]** ⌈

*Service ID[hex]:* 0x10

*Parameters (in):*

*Sync/Async:* Synchronous

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* CanSM\_CanIf.h

131 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

BswM\_CanSM\_CurrentIcomConfiguration BswM\_CanSM.h Function to inform BswM about the switch

of Icom Configuration.

This chapter defines all interfaces, which are required to fulfill the core functionality of

*Parameters (inout):*

*Parameters (out):* None *Return value:* None

*Available via:* CanSM.h

⌋ (SRS\_Can\_01142)

<span id="page-130-0"></span>(SRS\_Can\_01142)

**8.4 Scheduled functions**

<span id="page-130-1"></span>**8.4.1 CanSM\_MainFunction**

*Service name:* CanSM\_MainFunction

)

*Available via:* SchM\_CanSM.h

**8.5 Expected Interfaces**

**8.5.1 Mandatory Interfaces**

the module.

*Syntax:* void CanSM\_MainFunction( void

*Description:* Scheduled function of the CanSM

<span id="page-130-2"></span>SRS\_BSW\_00425, SRS\_Can\_01145, SRS\_Can\_01142)

**[SWS\_CanSM\_00065]** ⌈

*Service ID[hex]:* 0x05

None

network.

*Description:* This service shall inform about the change of the Icom Configuration of a CAN

[ECUC\\_CanSM\\_00345\)](#page-137-0) is configured with the value TRUE, then the callback function BSWM\_CanSM\_CurrentIcomConfiguration shall notify the BswM about the status of activation or deactivation of Pretended Networking (ref. to chapter [7.4\)](#page-111-3) for the CAN Network, which contains the notified ControllerId in its configuration. It shall

transfer the ConfigurationId and Error parameter to the BswM therefore.⌋

For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral.*

⌋ (SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_Can\_01145, SRS\_Can\_01142) **[SWS\_CanSM\_00167]** ⌈ The main function of the CanSM module shall operate the effects of the CanSM state machine (ref. to chapter [7.2\)](#page-25-0), which the CanSM module

shall implement for each configured CAN Network.⌋ (SRS\_BSW\_00424,

<span id="page-130-3"></span>In this chapter all interfaces required from other modules are listed.

*API function Header File Description*

[**SWS\_CanSM\_00595**]⌈ If the CANSM\_ICOM\_SUPPORT parameter (ref. to

Wake flag of the designated CAN

WUF flag of the designated CAN

has been done for the whole CAN controller since the last CAN controller

Driver service for changing of the CAN

the L-PDUs of a predefined logical PDU

of the tansceiver TransceiverId, via calling the corresponding CAN Transceiver Driver

Availability: The API is only available if CanNmGlobalPnSupport is TRUE.

corresponding Bus State Manager. ComM shall propagate the indicated state to the users with means of the RTE and BswM.

report monitor status information to the

Dem\_SetEventStatus can safely ignore the

has been configured then this callout shall

Dem. BSW modules calling

return value.

be called.

132 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

CanIf\_SetBaudrate CanIf.h This service shall set the baud rate configuration of the CAN

BswM\_CanSM\_CurrentState BswM\_CanSM.h Function called by CanSM to indicate its

CanIf\_CheckTrcvWakeFlag CanIf.h Requests the CanIf module to check the

CanIf\_ClearTrcvWufFlag CanIf.h Requests the CanIf module to clear the

CanIf\_GetTxConfirmationState CanIf.h This service reports, if any TX confirmation

CanIf\_SetControllerMode CanIf.h This service calls the corresponding CAN

CanIf\_SetPduMode CanIf.h This service sets the requested mode at

CanIf\_SetTrcvMode CanIf.h This service changes the operation mode

CanNm\_ConfirmPnAvailability CanNm.h Enables the PN filter functionality on the

ComM\_BusSM\_ModeIndication ComM.h Indication of the actual bus mode by the

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to

Although the CanIf module provides more requestable PDU modes, the CanSM module only uses the parameters CANIF\_ONLINE, CANIF\_TX\_OFFLINE\_ACTIVE

The CANIF\_OFFLINE mode is assumed automatically by CanIf and needs not to be

and CANIF\_TX\_OFFLINE for the call of the API CanIf\_SetPduMode.

This chapter defines all interfaces, which are required to fulfill an optional

*Description*

*File*

**8.5.1.1 Remark: Usage of CanIf\_SetPduMode**

<span id="page-131-0"></span>set by CanSM.

**8.5.2 Optional Interfaces**

functionality of the module.

*API function Header* 

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout

current state.

transceiver.

transceiver.

controller mode.

indicated NM channel.

start.

channel.

service.

controller. Depending on necessary baud rate modifications

the controller might have to reset.

controller to the requested one.

CanIf\_SetIcomConfiguration CanIf.h This service shall change the Icom Configuration of a CAN

In this chapter all interfaces are listed where the target functions could be configured.

*Parameters (out):* delayCyclesPtr Number of CanSM base cycles to wait additionally to L1/L2 after

*Description:* This callout function returns the number of CanSM base cycles to wait additionally

a BusOff occurred.

The target function is usually a callback function. The names of these kind of

NetworkHandleType network, uint8\* delayCyclesPtr

*Parameters (in):* network CAN network where a BusOff occurred.

to L1/L2 after a BusOff occurred.

Det\_ReportError Det.h Service to report development errors.

interfaces is not fixed because they are configurable.

*Syntax:* void <User\_GetBusOffDelay>(

*Reentrancy:* Reentrant for different networks

None

⌋ (SRS\_Can\_01144, SRS\_Can\_01146)

<span id="page-132-0"></span>**8.5.3 Configurable Interfaces**

**8.5.3.1 <User\_GetBusOffDelay>**

*Service name:* <User\_GetBusOffDelay>

)

*Sync/Async:* Synchronous

*Return value:* None

*Available via:* configurable

*Parameters (inout):*

**[SWS\_CanSM\_00637]** ⌈

133 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

134 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**Figure 9-1: Sequence diagram CanSm\_StartCanController**

<span id="page-133-0"></span>**9 Sequence diagrams**

«module» CanSM

[CAN controller mode change performed synchronously]

loop CanSm\_StartCanControllerLoop1

[Do for every configured CAN controller of the CAN network]

=CAN\_CS\_STARTED)

[Do for every configured CAN controller of the CAN network]

Can\_ControllerStateType)

[Wait for CAN\_CS\_STARTED indication for all CAN controllers of the CAN network]

CanSM\_ControllerModeIndication(ControllerId, ControllerMode:=CAN\_CS\_STARTED)

:E\_OK

CanIf\_SetControllerMode(Std\_ReturnType, uint8,

:E\_OK

CanSM\_ControllerModeIndication(ControllerId, ControllerMode:=CAN\_CS\_STARTED)

CanIf\_SetControllerMode(return, ControllerId, ControllerMode:

[CAN controller mode change performed asynchronously]

loop CanSm\_StartCanControllerLoop2

loop CanSm\_StartCanControllerLoop3

alt CanSm\_StartCanControllerVariants

network.

All interactions of the CanSM module with the depending modules CanIf, ComM, BswM, Dem and CanNm are specified in the state machine diagrams (ref. to [Figure](#page-23-1) 

<span id="page-133-1"></span>Remark: For the special use case of CAN network deinitialization with partial network support please refer to chapter 9 of [\[9\]](#page-9-4) (Specification of CAN Transceiver Driver).

> «module» CanIf

[7-1-](#page-23-1) [Figure 7-10\)](#page-106-1). Therefore the CanSM SWS provides only some exemplary sequences for the use case to start and to stop the CAN controller(s) of a CAN

**9.1 Sequence diagram CanSm\_StartCanController**

AUTOSAR CP Release 4.4.0

Limitations: This sequence diagram shows the main aspects of the interaction between the CanSM and the CanIf to start the CAN controllers of a CAN Network. The error handling for the case, that the CanIf API returns E\_NOT\_OK or the CanSM detects a CanIf indication timeout are not

considered here.

considered here.

«module» CanIf

135 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

**Figure 9-2: Sequence diagram CanSm\_StopCanController**

<span id="page-134-0"></span>**9.2 Sequence diagram CanSm\_StopCanController**

«module» CanSM

[CAN controller mode change performed synchronously]

loop CanSm\_StopCanControllerLoop1

[Do for every configured CAN controller of the CAN network]

[Do for every configured CAN controller of the CAN network]

[Wait for CAN\_CS\_STOPPED indication for all CAN controllers of the CAN network]

CanSM\_ControllerModeIndication(ControllerId, ControllerMode:=CAN\_CS\_STOPPED)

CanIf\_SetControllerMode(Std\_ReturnType, uint8, Can\_ControllerStateType)

:E\_OK

CanSM\_ControllerModeIndication(ControllerId, ControllerMode:=CAN\_CS\_STOPPED)

:E\_OK

CanIf\_SetControllerMode(return, ControllerId, ControllerMode:=CAN\_CS\_STOPPED)

[CAN controller mode change performed asynchronously]

loop CanSm\_StopCanControllerLoop2

loop CanSm\_StopCanControllerLoop3

alt CanSm\_StopCanControllerVariants

AUTOSAR CP Release 4.4.0

Limitations: This sequence diagram shows the main aspects of the interaction between the CanSM and the CanIf to stop the CAN controllers of a CAN Network. The error handling for the case, that the CanIf API returns E\_NOT\_OK or the CanSM detects a CanIf indication timeout are not

136 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

*Description* This container contains the global parameters of the CanSM and sub

<span id="page-135-5"></span>containers, which are for the CAN network specific configuration.

<span id="page-135-0"></span>**10 Configuration specification**

**10.1How to read this chapter**

comprehension.

<span id="page-135-2"></span>*SWS\_BSWGeneral.*

**10.2.1 CanSM**

*Included Containers* 

CanSM.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters of the CanSM

<span id="page-135-3"></span>module. The detailed meanings of the parameters describe chapter [7](#page-22-0) and chapter [8.](#page-114-0)

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

configuration. CanSMGeneral 1 Container for general pre-compile parameters of the CanSM

module

This container contains the global parameters of the CanSM and sub containers, which are for the CAN network specific

containers. In order to support the specification Chapter 10.1 describes

<span id="page-135-1"></span>Chapter 10.3 specifies published information of the module CanSM.

**10.2Containers and configuration parameters**

*SWS Item* **ECUC\_CanSM\_00351 :** 

*Module Description* Configuration of the CanSM module

*Container Name Multiplicity Scope / Dependency* 

*Module Name CanSM*

*Post-Build Variant Support* true

CanSMConfiguration 1

<span id="page-135-4"></span>**10.2.2 CanSMConfiguration**

*Configuration Parameters* 

*SWS Item* **ECUC\_CanSM\_00123 :**  *Container Name* CanSMConfiguration

*SWS Item* **ECUC\_CanSM\_00335 :** 

respective mode indication from the CanIf module until the CanSM module

reports a Development Error to the Det and tries to go back to no

<span id="page-136-1"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

change requests by using the API of the CanIf module.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

137 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

 true: detection and notification is enabled. false: detection and notification is disabled.

*Name* CanSMModeRequestRepetitionMax

communication.

*Description* Specifies the maximal amount of mode request repetitions without a

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies in which time duration the CanSM module shall repeat mode

CanSMManagerNetwork 1..\* This container contains the CAN network specific parameters of each CAN network

*Description* Container for general pre-compile parameters of the CanSM module

*Description* Switches the development error detection and notification on or off.

*Parent Container* CanSMConfiguration

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanSM\_00336 :** 

*Parent Container* CanSMConfiguration

*Type* EcucFloatParamDef

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

*Name* CanSMModeRequestRepetitionTime

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_CanSM\_00314 :** 

*SWS Item* **ECUC\_CanSM\_00133 :**  *Name* CanSMDevErrorDetect

*Container Name* CanSMGeneral

*Parent Container* CanSMGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

<span id="page-136-0"></span>**10.2.3 CanSMGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

138 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-137-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanSM\_00347 :** 

*Type* EcucFunctionNameDef

*Name* CanSMGetBusOffDelayFunction

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This parameter configures the name of the <User\_GetBusOffDelay>

CanSMEnableBusOffDelay is enabled.

*Pre-compile time* X All Variants

*Description* This parameter configures the header file containing the prototype of the <User\_GetBusOffDelay> callout function.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

callout function, which is used by CanSM to acquire an additional L1/L2

delay time. This function is only called for channels where

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CanSMGeneral

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanSM\_00345 :**  *Name* CanSMIcomSupport

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_CanSM\_00348 :**  *Name* CanSMGetBusOffDelayHeader

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Parent Container* CanSMGeneral

139 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

*Description* The support of the Can\_SetBaudrate API is optional. If this parameter is

*Parent Container* CanSMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanSM\_00312 :** 

*Name* CanSMMainFunctionTimePeriod

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CanSMGeneral

*SWS Item* **ECUC\_CanSM\_00343 :**  *Name* CanSMSetBaudrateApi

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* CanSMGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_CanSM\_00344 :**  *Name* CanSMPncSupport *Parent Container* CanSMGeneral

*Type* EcucBooleanParamDef

*Description* Selects support of Pretended Network features in CanSM.

*Link time* -- *Post-build time* --

CanSM\_MainFunction in seconds

*Link time* -- *Post-build time* --

False: Partial Networking is disabled True: Partial Networking is enabled

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

dependency: This parameter shall be available only if ComMPncSupport is

set to true the Can\_SetBaudrate API shall be supported. Otherwise the

True: Enabled False: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter defines the cycle time of the function

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables or disables support of partial networking.

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-138-0"></span>enabled in ComM

API is not supported.

140 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* CanSMGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanSM\_00311 :**  *Name* CanSMVersionInfoApi *Parent Container* CanSMGeneral

*Type* EcucBooleanParamDef

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_CanSM\_00349 :**  *Name* CanSMTxOfflineActiveSupport

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Type* EcucBooleanParamDef

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-139-0"></span>*Link time* -- *Post-build time* --

*Description* Determines whether the ECU passive feature is supported by CanSM.

*Pre-compile time* X All Variants

dependency: CanIfTxOfflineActiveSupport

*Description* Activate/Deactivate the version information API (CanSM\_GetVersionInfo). true: version information API activated false: version information API deactivated

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

True: Enabled False: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

141 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-140-0"></span>**10.2.4 CanSMManagerNetwork**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanSM\_00126 :**  *Container Name* CanSMManagerNetwork

*SWS Item* **ECUC\_CanSM\_00131 :**  *Name* CanSMBorCounterL1ToL2 *Parent Container* CanSMManagerNetwork

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanSM\_00128 :**  *Name* CanSMBorTimeL1 *Parent Container* CanSMManagerNetwork

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_CanSM\_00129 :**  *Name* CanSMBorTimeL2 *Parent Container* CanSMManagerNetwork

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_CanSM\_00130 :**  *Name* CanSMBorTimeTxEnsured *Parent Container* CanSMManagerNetwork

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

<span id="page-140-4"></span><span id="page-140-1"></span>network

*Description* This container contains the CAN network specific parameters of each CAN

*Description* This threshold defines the count of bus-offs until the bus-off recovery

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This time parameter defines in seconds the duration of the bus-off

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This time parameter defines in seconds the duration of the bus-off

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

recovery time in level 2 (long recovery time).

recovery time in level 1 (short recovery time).

switches from level 1 (short recovery time) to level 2 (long recovery time).

<span id="page-140-3"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-140-5"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-140-2"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This parameter defines in seconds the duration of the bus-off event check.

the COM module / ComTxModeTimePeriodFactor).

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-141-1"></span>dependency: CANSM\_BOR\_TX\_CONFIRMATION\_POLLING disabled

CanIf\_GetTxConfirmationState API to decide the bus-off state to be recovered instead of using the CanSMBorTimeTxEnsured parameter for

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter shall configure, if the CanSM polls the

this decision.

*Value Configuration Class Pre-compile time* X All Variants

this network.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This parameter defines if the <User\_GetBusOffDelay> shall be called for

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-141-0"></span>*Link time* -- *Post-build time* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanSM\_00161 :** 

*Name* CanSMComMNetworkHandleRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_CanSM\_00339 :** 

*Parent Container* CanSMManagerNetwork

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanSM\_00346 :**  *Name* CanSMEnableBusOffDelay *Parent Container* CanSMManagerNetwork

*Type* EcucBooleanParamDef

*Name* CanSMBorTxConfirmationPolling

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

This check assesses, if the recovery has been successful after the recovery reenables the transmit path. If a new bus-off occurs during this time period, the CanSM assesses this bus-off as sequential bus-off without successful recovery. Because a bus-off only can be detected, when PDUs are transmitted, the time has to be great enough to ensure that PDUs are transmitted again (e. g. time period of the fastest cyclic transmitted PDU of

142 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

143 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

*Description* Unique handle to identify one certain CAN controller. Reference to one of

*Description* This container contains the controller IDs assigned to a CAN network.

*Parent Container* CanSMManagerNetwork

*SWS Item* **ECUC\_CanSM\_00137 :**  *Name* CanSMTransceiverId *Parent Container* CanSMManagerNetwork

*Type* Symbolic name reference to [ ComMChannel ]

<span id="page-142-1"></span>dependency: ComM

*Type* Symbolic name reference to [ CanIfTrcvCfg ]

dependency: CanIf

0..1

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Included Containers* 

CanSMDemEventParameterRef

<span id="page-142-0"></span>**10.2.5 CanSMController**

*Configuration Parameters* 

*SWS Item* **ECUC\_CanSM\_00338 :**  *Container Name* CanSMController

<span id="page-142-2"></span>*SWS Item* **ECUC\_CanSM\_00141 :**  *Name* CanSMControllerId *Parent Container* CanSMController

*Class* 

s

*Scope / Dependency* scope: local

*Description* Unique handle to identify one certain CAN network. Reference to one of the network handles configured for the ComM.

*Description* ID of the CAN transceiver assigned to the configured network handle.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

CanSMController 1..\* This container contains the controller IDs assigned to a CAN network.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Reference to one of the transceivers managed by the CanIf module.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can

be extended by vendor-specific error references.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

the CAN controllers managed by the CanIf module.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

error occurs. The EventId is taken from the referenced

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Reference to configured DEM event to report bus off errors for this CAN

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

*Type* Symbolic name reference to [ CanIfCtrlCfg ]

dependency: CanIf

<span id="page-143-1"></span>specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

dependency: Dem

*Type* Symbolic name reference to [ DemEventParameter ]

*Name* CANSM\_E\_MODE\_REQUEST\_TIMEOUT

*Parent Container* CanSMDemEventParameterRefs

network.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true

*Post-Build Variant* 

*SWS Item* **ECUC\_CanSM\_00352 :** 

*Post-Build Variant* 

*Class* 

*Description* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-143-0"></span>**10.2.6 CanSMDemEventParameterRefs**

*SWS Item* **ECUC\_CanSM\_00127 :** 

*SWS Item* **ECUC\_CanSM\_00070 :**  *Name* CANSM\_E\_BUS\_OFF

*Parent Container* CanSMDemEventParameterRefs

network.

*Container Name* CanSMDemEventParameterRefs

144 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

*Description* Reference to configured DEM event to report bus off errors for this CAN

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*

dependency: Dem

145 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

*Multiplicity Configuration* 

*No Included Containers* 

*Scope / Dependency* scope: local

<span id="page-144-0"></span>**10.3Published Information**

*Class* 

146 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

<span id="page-145-0"></span>**11 CanSM unspecific / not applicable requirements**

**[SWS\_CanSM\_00652]** ⌈ The following requirements are not applicable to this specification, because they are either general BSW requirements, which apply to all

BSW modules and not only especially to the CanSM module or they are not applicable at all.⌋ (SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00395, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00347, SRS\_BSW\_00314, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00377, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00360, SRS\_BSW\_00341, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00004, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00158, SRS\_BSW\_00159, SRS\_BSW\_00160, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00172, SRS\_BSW\_00300, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00323, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00328,, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00339, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00346, SRS\_BSW\_00348, SRS\_BSW\_00350, SRS\_BSW\_00357, SRS\_BSW\_00360, SRS\_BSW\_00369, SRS\_BSW\_00371, SRS\_BSW\_00373, SRS\_BSW\_00374, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00402, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00438, SRS\_BSW\_00441, SRS\_BSW\_00442, SRS\_BSW\_00448, SRS\_BSW\_00449, SRS\_BSW\_00450, SRS\_BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_00453, , SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00457, SRS\_BSW\_00458, SRS\_BSW\_00459, SRS\_BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_BSW\_00465, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_Can\_01001, SRS\_Can\_01002, SRS\_Can\_01003, SRS\_Can\_01004, SRS\_Can\_01005, SRS\_Can\_01006, SRS\_Can\_01007, SRS\_Can\_01008, SRS\_Can\_01009, SRS\_Can\_01011, SRS\_Can\_01013, SRS\_Can\_01014, SRS\_Can\_01015, SRS\_Can\_01016, SRS\_Can\_01018, SRS\_Can\_01020, SRS\_Can\_01021, SRS\_Can\_01022, SRS\_Can\_01023, SRS\_Can\_01027, SRS\_Can\_01028, SRS\_Can\_01029, SRS\_Can\_01032, SRS\_Can\_01033, SRS\_Can\_01034, SRS\_Can\_01035, SRS\_Can\_01036, SRS\_Can\_01037, SRS\_Can\_01038, SRS\_Can\_01039, SRS\_Can\_01041, SRS\_Can\_01042, SRS\_Can\_01043, SRS\_Can\_01045, SRS\_Can\_01049, SRS\_Can\_01051, SRS\_Can\_01053, SRS\_Can\_01054, SRS\_Can\_01055, SRS\_Can\_01058, SRS\_Can\_01059, SRS\_Can\_01060, SRS\_Can\_01061, SRS\_Can\_01062, SRS\_Can\_01065, SRS\_Can\_01066, SRS\_Can\_01068, SRS\_Can\_01069, SRS\_Can\_01071, SRS\_Can\_01073, SRS\_Can\_01074, SRS\_Can\_01075, SRS\_Can\_01076, SRS\_Can\_01078, SRS\_Can\_01079, SRS\_Can\_01081,

147 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

SRS\_Can\_01082, SRS\_Can\_01086, SRS\_Can\_01090, SRS\_Can\_01091, SRS\_Can\_01092, SRS\_Can\_01095, SRS\_Can\_01096, SRS\_Can\_01097, SRS\_Can\_01098, SRS\_Can\_01099, SRS\_Can\_01100, SRS\_Can\_01101, SRS\_Can\_01103, SRS\_Can\_01107, SRS\_Can\_01108, SRS\_Can\_01109, SRS\_Can\_01110, SRS\_Can\_01111, SRS\_Can\_01112, SRS\_Can\_01114, SRS\_Can\_01115, SRS\_Can\_01116, SRS\_Can\_01117, SRS\_Can\_01121, SRS\_Can\_01122, SRS\_Can\_01125, SRS\_Can\_01126, SRS\_Can\_01129, SRS\_Can\_01130, SRS\_Can\_01131, SRS\_Can\_01132, SRS\_Can\_01134, SRS\_Can\_01135, SRS\_Can\_01136, SRS\_Can\_01138, SRS\_Can\_01139, SRS\_Can\_01140, SRS\_Can\_01141, SRS\_Can\_01143, SRS\_Can\_01147, SRS\_Can\_01148, SRS\_Can\_01149, SRS\_Can\_01150, SRS\_Can\_01151, SRS\_Can\_01153, SRS\_Can\_01154, SRS\_Can\_01155, SRS\_Can\_01156, SRS\_Can\_01157, SRS\_Can\_01159, SRS\_Can\_01160, SRS\_Can\_01161,

SRS\_Can\_01162, SRS\_Can\_01163, SRS\_ModeMgm\_00049,

SRS\_ModeMgm\_09001, SRS\_ModeMgm\_09009, SRS\_ModeMgm\_09017, SRS\_ModeMgm\_09028, SRS\_ModeMgm\_09071, SRS\_ModeMgm\_09072, SRS\_ModeMgm\_09078, SRS\_ModeMgm\_09080, SRS\_ModeMgm\_09081, SRS\_ModeMgm\_09083, SRS\_ModeMgm\_09084, SRS\_ModeMgm\_09085, SRS\_ModeMgm\_09087, SRS\_ModeMgm\_09089, SRS\_ModeMgm\_09090, SRS\_ModeMgm\_09097, SRS\_ModeMgm\_09098, SRS\_ModeMgm\_09100, SRS\_ModeMgm\_09101, SRS\_ModeMgm\_09102, SRS\_ModeMgm\_09104, SRS\_ModeMgm\_09106, SRS\_ModeMgm\_09107, SRS\_ModeMgm\_09109, SRS\_ModeMgm\_09110, SRS\_ModeMgm\_09112, SRS\_ModeMgm\_09113, SRS\_ModeMgm\_09114, SRS\_ModeMgm\_09115, SRS\_ModeMgm\_09116, SRS\_ModeMgm\_09118, SRS\_ModeMgm\_09119, SRS\_ModeMgm\_09120, SRS\_ModeMgm\_09122, SRS\_ModeMgm\_09125, SRS\_ModeMgm\_09126, SRS\_ModeMgm\_09127, SRS\_ModeMgm\_09128, SRS\_ModeMgm\_09132, SRS\_ModeMgm\_09133, SRS\_ModeMgm\_09136, SRS\_ModeMgm\_09141, SRS\_ModeMgm\_09143, SRS\_ModeMgm\_09145, SRS\_ModeMgm\_09146, SRS\_ModeMgm\_09147, SRS\_ModeMgm\_09149, SRS\_ModeMgm\_09155, SRS\_ModeMgm\_09156, SRS\_ModeMgm\_09157, SRS\_ModeMgm\_09158, SRS\_ModeMgm\_09159, SRS\_ModeMgm\_09160, SRS\_ModeMgm\_09161, SRS\_ModeMgm\_09162, SRS\_ModeMgm\_09163, SRS\_ModeMgm\_09164, SRS\_ModeMgm\_09165, SRS\_ModeMgm\_09166, SRS\_ModeMgm\_09168, SRS\_ModeMgm\_09169, SRS\_ModeMgm\_09172, SRS\_ModeMgm\_09173, SRS\_ModeMgm\_09174, SRS\_ModeMgm\_09175, SRS\_ModeMgm\_09176, SRS\_ModeMgm\_09177, SRS\_ModeMgm\_09178, SRS\_ModeMgm\_09179, SRS\_ModeMgm\_09180, SRS\_ModeMgm\_09182, SRS\_ModeMgm\_09183, SRS\_ModeMgm\_09184, SRS\_ModeMgm\_09185, SRS\_ModeMgm\_09186, SRS\_ModeMgm\_09187, SRS\_ModeMgm\_09188, SRS\_ModeMgm\_09189, SRS\_ModeMgm\_09190, SRS\_ModeMgm\_09194, SRS\_ModeMgm\_09199, SRS\_ModeMgm\_09207, SRS\_ModeMgm\_09220, SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222, SRS\_ModeMgm\_09223, SRS\_ModeMgm\_09225, SRS\_ModeMgm\_09226, SRS\_ModeMgm\_09228, SRS\_ModeMgm\_09229, SRS\_ModeMgm\_09230, SRS\_ModeMgm\_09231, SRS\_ModeMgm\_09232, SRS\_ModeMgm\_09233, SRS\_ModeMgm\_09234, SRS\_ModeMgm\_09235, SRS\_ModeMgm\_09236, SRS\_ModeMgm\_09237, SRS\_ModeMgm\_09238, SRS\_ModeMgm\_09239, SRS\_ModeMgm\_09240, SRS\_ModeMgm\_09241, SRS\_ModeMgm\_09242, SRS\_ModeMgm\_09243, SRS\_ModeMgm\_09244, SRS\_ModeMgm\_09245, SRS\_ModeMgm\_09246, SRS\_ModeMgm\_09247,

148 of 148 Document ID 253: AUTOSAR\_SWS\_CANStateManager - AUTOSAR confidential -

SRS\_ModeMgm\_09248, SRS\_ModeMgm\_09249, SRS\_ModeMgm\_09250, SRS\_ModeMgm\_09251, SRS\_ModeMgm\_09252, SRS\_ModeMgm\_09253, SRS\_ModeMgm\_09254, SRS\_ModeMgm\_09255, SRS\_ModeMgm\_09256, SRS\_ModeMgm\_09270, SRS\_ModeMgm\_09271, SRS\_ModeMgm\_09272, SRS\_ModeMgm\_09274, SRS\_ModeMgm\_09275, SRS\_ModeMgm\_09276,

SRS\_ModeMgm\_09277)