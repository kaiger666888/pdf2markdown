ComTxModeTimePeriodFactor

CanSM\_TransceiverModeIndication

 Communication mode notification to ComM after initialization clarified Clean-up in CANSM\_BSM regarding REPEAT\_MAX / No Never-Give-Up

Pretended Networking removed

Added GetPduMode-Interface to list.

REPEAT\_MAX / No Never-Give-Up

CANSM\_E\_MODE\_REQUEST\_TIM

 Fixed Change\_Baudrate-Statemachine for NoCom

Inconsistent behavior due to

Changed Document Status from

Reclassification of some errors

EOUT to Runtime Error

ComTxModeTimePeriod

replaced with

Note added for

Strategy

Editorial changes

Strategy fixed

Editorial changes

Moved

Final to published

()

1 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Document Change History**

**Document Title** Specification of CAN State

Manager

**Date Release Changed by Change Description**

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

**Document Identification No** 253

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

ECU passive mode clarified and

Development Error Tracer replaced

Bus-off recovery time dependencies

 Optional interface to check and to change baudrate removed

Interface handling to CanIf module

Interface handling to ComM module

Add WakeupValidation to avoid race

Adapt Bus Off Recovery and NM

Mileading timing row removed in

Removed chapter(s) on change

state synchronization

CanSM\_MainFunction

Dependency to DCM module

 Introduction of random delays Re-Request of ComMode

with Default Error Tracer

specified more precisely

API for ECU passive mode

 Baudrate change without reinitialisation, if possible

Provide DeInit-API

Editorial changes

activation

improved

improved

conditions

removed

Editorial changes

documentation

fixed

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

Support Pretended Networking

 Changed concept to setup baudrate Initialization Sequence between

Do not send WUF as First Message

CanSm\_TxTimeoutExeption in case

deinitialisation according to AR3.x

New API and handling to change the

recovery and related production

 Comprehensive revision of all state machine diagrams and SWS-ID-

 Changed classification of production errors and development errors Solve conflicts of SWS-ID items with the conformance test specification

Configurable Bus-Off revovery with

 Control of PDU channel modes completely shifted from CanIf to

CAN TX confirmation instead of time

baudrate of a CAN network Changed handling for bus-off

Added new handling to support

mode handling

of BusOff

behaviour

error report

based recovery

CanSM module

items

ComM and CanSM

partial networking

Changed handling for bus

on the Bus after BusOff

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

3 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

changes (PDU group control shifted

(consideration of CAN Transceiver

 Solution of Document Improvement issues reported by TO (e. g. split up

requirements, textual requirements instead of only a state diagram)

VMM/AMM Concept related

 Asynchronous handling of CAN network mode transitions

and CAN controller mode

of non atomic software

Legal disclaimer revised

Legal disclaimer revised

Initial Release

to BswM)

notifications)

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

4 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

5 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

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

7.2.18 [Effect: E\\_SILENT\\_TO\\_FULL\\_COM......................................................31](#page-30-1) 7.2.19 [Sub state machine CANSM\\_BSM\\_WUVALIDATION...........................32](#page-31-0) 7.2.20 [Sub state machine: CANSM\\_BSM\\_S\\_PRE\\_NOCOM](#page-34-0) .........................35 7.2.21 [Sub state machine: CANSM\\_BSM\\_S\\_SILENTCOM\\_BOR..................47](#page-46-0) 7.2.22 [Sub state machine: CANSM\\_BSM\\_S\\_PRE\\_FULLCOM](#page-48-0) ......................49 7.2.23 [Sub state machine CANSM\\_BSM\\_S\\_FULLCOM.................................53](#page-52-0) 7.2.24 [Sub state machine: CANSM\\_BSM\\_S\\_CHANGE\\_BAUDRATE............61](#page-60-0) 7.3 Error classification [........................................................................................65](#page-64-0) 7.3.1 [Development Errors...............................................................................65](#page-64-1) 7.3.2 Runtime Errors [......................................................................................65](#page-64-2) 7.3.3 [Transient Faults.....................................................................................65](#page-64-3) 7.3.4 [Production Errors...................................................................................66](#page-65-0) 7.3.5 Extended Production Errors [..................................................................66](#page-65-1) 7.4 [ECU online active / passive mode................................................................66](#page-65-2) 7.5 Non-functional design rules [..........................................................................67](#page-66-0)

8 [API specification...................................................................................................68](#page-67-0)

8.1 Imported types [..............................................................................................68](#page-67-1) 8.2 [Type definitions.............................................................................................68](#page-67-2) 8.2.1 CanSM\_ConfigType [..............................................................................68](#page-67-3) 8.2.2 CanSM\_BswMCurrentStateType [..........................................................69](#page-68-0) 8.3 [Function definitions.......................................................................................70](#page-69-0) 8.3.1 [CanSM\\_Init............................................................................................70](#page-69-1) 8.3.2 CanSM\_DeInit [.......................................................................................70](#page-69-2) 8.3.3 CanSM\_RequestComMode [..................................................................71](#page-70-0) 8.3.4 [CanSM\\_GetCurrentComMode..............................................................72](#page-71-0) 8.3.5 CanSM\_StartWakeupSource [................................................................74](#page-73-0) 8.3.6 CanSM\_StopWakeupSource [................................................................75](#page-74-0) 8.3.7 Optional [.................................................................................................77](#page-76-0) 8.3.8 Call-back notifications [...........................................................................81](#page-80-0) 8.3.9 [CanSM\\_ControllerBusOff......................................................................81](#page-80-1) 8.3.10 CanSM\_ControllerModeIndication [........................................................82](#page-81-0) 8.3.11 [CanSM\\_TransceiverModeIndication.....................................................83](#page-82-0) 8.3.12 CanSM\_TxTimeoutException [...............................................................84](#page-83-0) 8.3.13 [CanSM\\_ClearTrcvWufFlagIndication....................................................84](#page-83-1) 8.3.14 [CanSM\\_CheckTransceiverWakeFlagIndication](#page-84-0) ...................................85 8.3.15 CanSM\_ConfirmPnAvailability [..............................................................86](#page-85-0) 8.4 Scheduled functions [.....................................................................................87](#page-86-0) 8.4.1 [CanSM\\_MainFunction...........................................................................87](#page-86-1) 8.5 Expected Interfaces [......................................................................................88](#page-87-0) 8.5.1 [Mandatory Interfaces.............................................................................88](#page-87-1) 8.5.2 Optional Interfaces [................................................................................89](#page-88-0) 8.5.3 Configurable Interfaces [.........................................................................89](#page-88-1)

7 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

10 Configuration specification [...............................................................................93](#page-92-0)

10.1 [How to read this chapter...............................................................................93](#page-92-1) 10.2 [Containers and configuration parameters](#page-92-2) ....................................................93

9 Sequence diagrams [.............................................................................................91](#page-90-0)

9.1 [Sequence diagram CanSm\\_StartCanController](#page-90-1) ..........................................91 9.2 [Sequence diagram CanSm\\_StopCanController](#page-91-0) ..........................................92

10.2.1 [CanSM...................................................................................................93](#page-92-3) 10.2.2 CanSMConfiguration [.............................................................................94](#page-93-0) 10.2.3 [CanSMGeneral......................................................................................95](#page-94-0) 10.2.4 CanSMManagerNetwork [.....................................................................100](#page-99-0) 10.2.5 [CanSMController.................................................................................105](#page-104-0) 10.2.6 CanSMDemEventParameterRefs [.......................................................105](#page-104-1) 10.3 [Published Information.................................................................................107](#page-106-0)

11 [CanSM unspecific / not applicable requirements...........................................108](#page-107-0)

8 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

CAN State Manager

9 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-8-0"></span>**1 Introduction and functional overview**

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

AUTOSAR CP R22-11

CAN NM

Generic NM Interface / NM GW

10 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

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

11 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-10-0"></span>**3 Related documentation**

[1] List of Basic Software Modules

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Specification of ECU Configuration

[5] Specification of Standard Types

[7] Requirements on CAN AUTOSAR\_SRS\_CAN.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

[8] Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement.pdf

<span id="page-10-4"></span>[9] Specification of CAN Transceiver Driver

AUTOSAR\_SWS\_COMManager.pdf

<span id="page-10-2"></span>[11] Specification of ECU State Manager

AUTOSAR\_SWS\_CANTransceiverDriver.pdf

<span id="page-10-3"></span>[10] Specification of Communication Manager

[6] Specification of Communication Stack Types

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-10-5"></span>[3] General Requirements on Basic Software Modules

AUTOSAR\_TR\_BSWModuleList.pdf

<span id="page-10-1"></span>**3.1 Input documents** 

12 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

AUTOSAR provides a General Specification on Basic Software modules [\[21\]](#page-11-2) (SWS

AUTOSAR\_SWS\_ECUStateManager.pdf

<span id="page-11-4"></span>[13] Specification of CAN Interface AUTOSAR\_SWS\_CANInterface.pdf

<span id="page-11-3"></span>[14] Specification of BSW Scheduler AUTOSAR\_SWS\_BSW\_Scheduler.pdf

[15] Specification of Default Error Tracer

[17] Vehicle and Application Mode Management Concept (internal)

<span id="page-11-7"></span>[19] Specification of CAN Network Management, AUTOSAR\_SWS\_Can\_NM.pdf

<span id="page-11-6"></span>[18] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager.pdf

[20] Specification of Diagnostic Communication Manager

<span id="page-11-2"></span>[21] General Specification of Basic Software Modules

BSW General), which is also valid for CAN State Manager.

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-11-0"></span>**3.2 Related standards and norms**

<span id="page-11-1"></span>**3.3 Related specification**

None

AUTOSAR\_SWS\_DiagnosticCommunicationManager.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[16] Debugging Concept (internal)

<span id="page-11-5"></span>[12] Specification of Diagnostics Event Manager

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

13 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

Thus, the specification SWS BSW General shall be considered as additional and

required specification for CAN State Manager.

14 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-13-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

The CanSM module can be used for CAN communication only. Its task is to operate with the CanIf module to control one or multiple underlying CAN Controllers and CAN

The CAN State Manager module can be used for all domain applications whenever

Transceiver Drivers. Other protocols than CAN (i.e. LIN or FlexRay) are not

<span id="page-13-1"></span>**4.1 Limitations**

the CAN protocol is used.

<span id="page-13-2"></span>supported.

«module» Dem

Dem\_SetEventStatus

«mandatory»

«realize»

15 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-14-0"></span>**5 Dependencies to other modules**

the CanSM module requires from other modules.

«module» EcuM

CanSM\_EcuMWakeUpValidation

«mandatory»

«realize»

CanSM\_Cbk

«optional»

<span id="page-14-1"></span>**5.1 ECU State Manager (EcuM)**

**5.2 BSW Scheduler (SchM)**

specification of this module).

«realize»

ComM\_BusSM\_ModeIndication

«mandatory»

«realize»

CanSM\_ComM

«realize»

«module» CanIf

CanIf\_CanSm

«realize»

<span id="page-14-2"></span>module).

«mandatory»

«module» ComM

CanSM\_Init

«realize»

The next sections give a brief description of configuration information and services

«module» BswM

«realize»

«mandatory»

CanSM BswM\_CanSM\_CurrentState

CanSM\_TxTimeoutException

«optional»

«realize»

«module» SchM

> «module» CanSM

«realize»

«use»

«mandatory»

«module» CanNm

**Figure 5-1: Module dependencies of the CanSM module**

module for the CAN wakeup validation (refer to [\[11\]](#page-10-2) for a detailed specification of this

The BSW Scheduler module calls the main function of the CanSM module, which is necessary for the cyclic processes of the CanSM module (refer to [\[14\]](#page-11-3) for a detailed

The EcuM module initializes the CanSM module and interacts with the CanSM

CanNm\_ConfirmPnAvailability

«realize»

AUTOSAR CP R22-11

«module» Det

Det\_ReportError

«optional»

«realize»

16 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral*

<span id="page-15-0"></span>**5.3 Communication Manager (ComM)**

[\[10\]](#page-10-3) for a detailed specification of this module).

[\[13\]](#page-11-4) for a detailed specification of this module).

**5.5 Diagnostic Event Manager (DEM)**

<span id="page-15-3"></span>to [\[12\]](#page-11-5) for a detailed specification of this module).

<span id="page-15-4"></span>[\[18\]](#page-11-6) for a detailed specification of this module).

**5.8 Default Error Tracer (DET)**

**5.9 File structure**

<span id="page-15-7"></span>**5.9.1 Code file structure**

**5.7 CAN Network Management (CanNm)**

**5.6 Basic Software Mode Manager (BswM)**

<span id="page-15-1"></span>the ComM module.

**5.4 CAN Interface (CanIf)**

The ComM module uses the API of the CanSM module to request communication modes of CAN networks, which are identified with unique network handles (refer to

The CanSM module notifies the current communication mode of its CAN networks to

The CanSM module uses the API of the CanIf module to control the operating modes of the CAN controllers and CAN transceivers assigned to the CAN networks (refer to

The CanSM module reports bus specific production errors to the DEM module (refer

The CanSM need to notify bus specific mode changes to the BswM module (refer to

The CanSM module needs to notify the partial network availability to the CanNm module and shall handle notified CanNm timeout exceptions in case of partial

The CanSM module reports development and runtime errors to the DET module. Development Errors are only reported if development error handling is switched on

<span id="page-15-6"></span>by configuration (refer to [15] for a detailed specification of this module).

<span id="page-15-5"></span>networking (ref. to [\[19\]](#page-11-7) for a detailed specification of this module).

<span id="page-15-2"></span>The CanIf module notifies the CanSM module about peripheral events.

17 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-16-0"></span>**5.9.2 Header file structure**

<span id="page-16-1"></span>**5.9.3 Version check**

CanSM\_Init.⌋(SRS\_BSW\_00447)

**[SWS\_CanSM\_00008]** ⌈The header file CanSM.h shall export CanSM module

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

specific types and the APIs CanSM\_GetVersionInfo and

SWS\_CanSM\_00024, SWS\_CanSM\_00374

SWS\_CanSM\_00064, SWS\_CanSM\_00189, SWS\_CanSM\_00190, SWS\_CanSM\_00235

SWS\_CanSM\_00064, SWS\_CanSM\_00189, SWS\_CanSM\_00190, SWS\_CanSM\_00235

SWS\_CanSM\_00023, SWS\_CanSM\_00597

SWS\_CanSM\_00023, SWS\_CanSM\_00184

SWS\_CanSM\_00023

SWS\_CanSM\_91001

SWS\_CanSM\_00654

SWS\_CanSM\_00023

SWS\_CanSM\_00660

SWS\_CanSM\_00023

SWS\_CanSM\_00023

18 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-17-0"></span>**6 Requirements traceability**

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

SWS\_CanSM\_00498, SWS\_CanSM\_00522,

SWS\_CanSM\_00065, SWS\_CanSM\_00167

SWS\_CanSM\_00065, SWS\_CanSM\_00167

SWS\_CanSM\_00023, SWS\_CanSM\_00597

SWS\_CanSM\_00062, SWS\_CanSM\_00065, SWS\_CanSM\_00167, SWS\_CanSM\_00182, SWS\_CanSM\_00183, SWS\_CanSM\_00186, SWS\_CanSM\_00187, SWS\_CanSM\_00188, SWS\_CanSM\_00266, SWS\_CanSM\_00278, SWS\_CanSM\_00282, SWS\_CanSM\_00284, SWS\_CanSM\_00360, SWS\_CanSM\_00369, SWS\_CanSM\_00370, SWS\_CanSM\_00371, SWS\_CanSM\_00372, SWS\_CanSM\_00385, SWS\_CanSM\_00399, SWS\_CanSM\_00410, SWS\_CanSM\_00422, SWS\_CanSM\_00423, SWS\_CanSM\_00425, SWS\_CanSM\_00426, SWS\_CanSM\_00427, SWS\_CanSM\_00428, SWS\_CanSM\_00429, SWS\_CanSM\_00430, SWS\_CanSM\_00431, SWS\_CanSM\_00432, SWS\_CanSM\_00433, SWS\_CanSM\_00434, SWS\_CanSM\_00436, SWS\_CanSM\_00437, SWS\_CanSM\_00438, SWS\_CanSM\_00439, SWS\_CanSM\_00440, SWS\_CanSM\_00441, SWS\_CanSM\_00442, SWS\_CanSM\_00443, SWS\_CanSM\_00444, SWS\_CanSM\_00445, SWS\_CanSM\_00446, SWS\_CanSM\_00447, SWS\_CanSM\_00448, SWS\_CanSM\_00449,

SWS\_CanSM\_00023

SWS\_CanSM\_00605

SWS\_CanSM\_00008

SWS\_CanSM\_00664

19 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

BSW module is called

out the version information of a dedicated module implementation

provide a function to read

pointer to a configuration structure as single

status information is done

description template shall provide means to model the defined trigger conditions of schedulable

be defined in a structure

structure of BSW Modules Implementing Autosar Service

production errors

shall offer a network abstract API to upper

processing functions shall not be allowed to enter a wait state

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00424 BSW module main

SRS\_BSW\_00425 The BSW module

parameter

objects

SRS\_BSW\_00438 Configuration data shall

SRS\_BSW\_00447 Standardizing Include file

SRS\_BSW\_00466 Classification of extended

SRS\_Can\_01142 The CAN State Manager

layer

within the Dem

SWS\_CanSM\_00450, SWS\_CanSM\_00451, SWS\_CanSM\_00452, SWS\_CanSM\_00453, SWS\_CanSM\_00454, SWS\_CanSM\_00455, SWS\_CanSM\_00456, SWS\_CanSM\_00457, SWS\_CanSM\_00458, SWS\_CanSM\_00459, SWS\_CanSM\_00460, SWS\_CanSM\_00461, SWS\_CanSM\_00462, SWS\_CanSM\_00464, SWS\_CanSM\_00465, SWS\_CanSM\_00466, SWS\_CanSM\_00467, SWS\_CanSM\_00468, SWS\_CanSM\_00469, SWS\_CanSM\_00470, SWS\_CanSM\_00471, SWS\_CanSM\_00472, SWS\_CanSM\_00473, SWS\_CanSM\_00474, SWS\_CanSM\_00475, SWS\_CanSM\_00476, SWS\_CanSM\_00477, SWS\_CanSM\_00478, SWS\_CanSM\_00479, SWS\_CanSM\_00483, SWS\_CanSM\_00484, SWS\_CanSM\_00485, SWS\_CanSM\_00486, SWS\_CanSM\_00487, SWS\_CanSM\_00488, SWS\_CanSM\_00489, SWS\_CanSM\_00490, SWS\_CanSM\_00491, SWS\_CanSM\_00492, SWS\_CanSM\_00493, SWS\_CanSM\_00494, SWS\_CanSM\_00496, SWS\_CanSM\_00497, SWS\_CanSM\_00499, SWS\_CanSM\_00500, SWS\_CanSM\_00502, SWS\_CanSM\_00503, SWS\_CanSM\_00504, SWS\_CanSM\_00505, SWS\_CanSM\_00506, SWS\_CanSM\_00507, SWS\_CanSM\_00508, SWS\_CanSM\_00509, SWS\_CanSM\_00510, SWS\_CanSM\_00511, SWS\_CanSM\_00512, SWS\_CanSM\_00514, SWS\_CanSM\_00515, SWS\_CanSM\_00517, SWS\_CanSM\_00518, SWS\_CanSM\_00521, SWS\_CanSM\_00524, SWS\_CanSM\_00525, SWS\_CanSM\_00526, SWS\_CanSM\_00527, SWS\_CanSM\_00528, SWS\_CanSM\_00529, SWS\_CanSM\_00530, SWS\_CanSM\_00531, SWS\_CanSM\_00532, SWS\_CanSM\_00533, SWS\_CanSM\_00534, SWS\_CanSM\_00535, SWS\_CanSM\_00538, SWS\_CanSM\_00540, SWS\_CanSM\_00541, SWS\_CanSM\_00542, SWS\_CanSM\_00543, SWS\_CanSM\_00550, SWS\_CanSM\_00555, SWS\_CanSM\_00556, SWS\_CanSM\_00557, SWS\_CanSM\_00558, SWS\_CanSM\_00561, SWS\_CanSM\_00569, SWS\_CanSM\_00576, SWS\_CanSM\_00577, SWS\_CanSM\_00578, SWS\_CanSM\_00579, SWS\_CanSM\_00580, SWS\_CanSM\_00581, SWS\_CanSM\_00582, SWS\_CanSM\_00584, SWS\_CanSM\_00600, SWS\_CanSM\_00602, SWS\_CanSM\_00603, SWS\_CanSM\_00604, SWS\_CanSM\_00607, SWS\_CanSM\_00608, SWS\_CanSM\_00623, SWS\_CanSM\_00624, SWS\_CanSM\_00625, SWS\_CanSM\_00626, SWS\_CanSM\_00627, SWS\_CanSM\_00628, SWS\_CanSM\_00629, SWS\_CanSM\_00630, SWS\_CanSM\_00631, SWS\_CanSM\_00632, SWS\_CanSM\_00633, SWS\_CanSM\_00634, SWS\_CanSM\_00635, SWS\_CanSM\_00636, SWS\_CanSM\_00639, SWS\_CanSM\_00641, SWS\_CanSM\_00642, SWS\_CanSM\_00651, SWS\_CanSM\_00653

20 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

AUTOSAR CP R22

-11

SWS\_CanSM\_00600, SWS\_CanSM\_00602, SWS\_CanSM\_00603, SWS\_CanSM\_00604, SWS\_CanSM\_00606, SWS\_CanSM\_00637

SWS\_CanSM\_00062, SWS\_CanSM\_00065, SWS\_CanSM\_00167, SWS\_CanSM\_00182, SWS\_CanSM\_00183, SWS\_CanSM\_00369, SWS\_CanSM\_00370, SWS\_CanSM\_00396, SWS\_CanSM\_00397, SWS\_CanSM\_00398, SWS\_CanSM\_00399, SWS\_CanSM\_00400, SWS\_CanSM\_00401, SWS\_CanSM\_00410, SWS\_CanSM\_00411, SWS\_CanSM\_00412, SWS\_CanSM\_00413, SWS\_CanSM\_00414, SWS\_CanSM\_00415, SWS\_CanSM\_00416, SWS\_CanSM\_00417, SWS\_CanSM\_00418, SWS\_CanSM\_00419, SWS\_CanSM\_00420, SWS\_CanSM\_00421, SWS\_CanSM\_00423, SWS\_CanSM\_00425, SWS\_CanSM\_00426, SWS\_CanSM\_00427, SWS\_CanSM\_00428, SWS\_CanSM\_00429, SWS\_CanSM\_00430, SWS\_CanSM\_00431, SWS\_CanSM\_00432, SWS\_CanSM\_00433, SWS\_CanSM\_00434, SWS\_CanSM\_00436, SWS\_CanSM\_00437, SWS\_CanSM\_00438, SWS\_CanSM\_00439, SWS\_CanSM\_00440, SWS\_CanSM\_00441, SWS\_CanSM\_00442, SWS\_CanSM\_00443, SWS\_CanSM\_00444, SWS\_CanSM\_00445, SWS\_CanSM\_00446, SWS\_CanSM\_00447, SWS\_CanSM\_00448, SWS\_CanSM\_00449, SWS\_CanSM\_00450, SWS\_CanSM\_00451, SWS\_CanSM\_00452, SWS\_CanSM\_00453, SWS\_CanSM\_00454, SWS\_CanSM\_00455, SWS\_CanSM\_00456, SWS\_CanSM\_00457, SWS\_CanSM\_00458, SWS\_CanSM\_00459, SWS\_CanSM\_00460, SWS\_CanSM\_00461, SWS\_CanSM\_00462, SWS\_CanSM\_00464, SWS\_CanSM\_00465, SWS\_CanSM\_00466, SWS\_CanSM\_00467, SWS\_CanSM\_00468, SWS\_CanSM\_00469, SWS\_CanSM\_00470, SWS\_CanSM\_00471, SWS\_CanSM\_00472, SWS\_CanSM\_00473, SWS\_CanSM\_00474, SWS\_CanSM\_00475, SWS\_CanSM\_00476, SWS\_CanSM\_00477, SWS\_CanSM\_00478, SWS\_CanSM\_00479, SWS\_CanSM\_00483, SWS\_CanSM\_00484, SWS\_CanSM\_00485, SWS\_CanSM\_00486, SWS\_CanSM\_00487, SWS\_CanSM\_00488, SWS\_CanSM\_00489, SWS\_CanSM\_00490, SWS\_CanSM\_00491, SWS\_CanSM\_00492, SWS\_CanSM\_00493, SWS\_CanSM\_00494, SWS\_CanSM\_00496, SWS\_CanSM\_00497, SWS\_CanSM\_00499, SWS\_CanSM\_00500, SWS\_CanSM\_00507, SWS\_CanSM\_00508, SWS\_CanSM\_00509, SWS\_CanSM\_00510, SWS\_CanSM\_00511, SWS\_CanSM\_00512, SWS\_CanSM\_00514, SWS\_CanSM\_00515, SWS\_CanSM\_00517, SWS\_CanSM\_00518, SWS\_CanSM\_00521, SWS\_CanSM\_00524, SWS\_CanSM\_00525, SWS\_CanSM\_00526, SWS\_CanSM\_00527, SWS\_CanSM\_00528, SWS\_CanSM\_00529,

21 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

SRS\_Can\_01144 The CAN State Manager

SRS\_Can\_01145 The CAN State Manager

shall implement an interface for initialization.

CAN Devices

shall control the assigned

SWS\_CanSM\_00531, SWS\_CanSM\_00532, SWS\_CanSM\_00533, SWS\_CanSM\_00534, SWS\_CanSM\_00535, SWS\_CanSM\_00538, SWS\_CanSM\_00540, SWS\_CanSM\_00541, SWS\_CanSM\_00542, SWS\_CanSM\_00543, SWS\_CanSM\_00546, SWS\_CanSM\_00550, SWS\_CanSM\_00555, SWS\_CanSM\_00556, SWS\_CanSM\_00557, SWS\_CanSM\_00558, SWS\_CanSM\_00560, SWS\_CanSM\_00576, SWS\_CanSM\_00577, SWS\_CanSM\_00578, SWS\_CanSM\_00579, SWS\_CanSM\_00580, SWS\_CanSM\_00581, SWS\_CanSM\_00582, SWS\_CanSM\_00584, SWS\_CanSM\_00600, SWS\_CanSM\_00602, SWS\_CanSM\_00603, SWS\_CanSM\_00604, SWS\_CanSM\_00607, SWS\_CanSM\_00608, SWS\_CanSM\_00609, SWS\_CanSM\_00610, SWS\_CanSM\_00611, SWS\_CanSM\_00612, SWS\_CanSM\_00613, SWS\_CanSM\_00616, SWS\_CanSM\_00617, SWS\_CanSM\_00618, SWS\_CanSM\_00619, SWS\_CanSM\_00620, SWS\_CanSM\_00621, SWS\_CanSM\_00622, SWS\_CanSM\_00623, SWS\_CanSM\_00624, SWS\_CanSM\_00625, SWS\_CanSM\_00626, SWS\_CanSM\_00627, SWS\_CanSM\_00628, SWS\_CanSM\_00629, SWS\_CanSM\_00630, SWS\_CanSM\_00631, SWS\_CanSM\_00632, SWS\_CanSM\_00633, SWS\_CanSM\_00634, SWS\_CanSM\_00636, SWS\_CanSM\_00638, SWS\_CanSM\_00639, SWS\_CanSM\_00641, SWS\_CanSM\_00642, SWS\_CanSM\_00651, SWS\_CanSM\_00653

SWS\_CanSM\_00600, SWS\_CanSM\_00602, SWS\_CanSM\_00603, SWS\_CanSM\_00604, SWS\_CanSM\_00606, SWS\_CanSM\_00637

SWS\_CanSM\_00435, SWS\_CanSM\_00516, SWS\_CanSM\_00539, SWS\_CanSM\_00644, SWS\_CanSM\_00645, SWS\_CanSM\_00646, SWS\_CanSM\_00647, SWS\_CanSM\_00649, SWS\_CanSM\_00650, SWS\_CanSM\_00656

SWS\_CanSM\_00063

SWS\_CanSM\_00598

22 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

SRS\_Can\_01164 - SWS\_CanSM\_00658, SWS\_CanSM\_91001

SRS\_Can\_01146 The CAN State Manager

SRS\_Can\_01158 The CAN stack shall

SRS\_ModeMgm\_09084 The Communication

SRS\_ModeMgm\_09251 PNC communication

shall contain a CAN BusOff recovery

provide a TX offline active mode for ECU

CAN Controller

passive mode

algorithm for each used

Manager shall provide an

state shall be forwarded

API which allows application to query the current communication

mode

to the BswM

23 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-22-0"></span>**7 Functional specification**

the mode requests from the ComM module.

ComM and the BswM (ref. to chapter [7.2](#page-25-0) for details).

BSW architecture.

Note:

This chapter specifies the different functions of the CanSM module in the AUTOSAR

communication modes from the networks. It knows by its configuration, which handle is assigned to what kind of network. In case of CAN, it uses the CanSM module.

The CanSM module is responsible for the control flow abstraction of CAN networks:

It changes the communication modes of the configured CAN networks depending on

Therefore the CanSM module uses the API of the CanIf module. The CanIf module is responsible for the control flow abstraction of the configured CAN Controllers and CAN Transceivers (the data flow abstraction of the CanIf module is not relevant for the CanSM module). Any change of the CAN Controller modes and CAN Transceiver modes will be notified by the CanIf module to the CanSM module. Depending on this notifications and state of the CAN network state machine, which the CanSM module shall implement for each configured CAN network, the CanSM module notifies the

CanSM module will not notify ComM about its communication mode after

initialization, unless a communication mode has explicitly been requested by ComM.

An ECU can have different communication networks. Each network has to be

identified with an unique network handle. The ComM module requests

T\_SILENT\_COM\_MODE\_REQUEST /E\_FULL\_TO\_SILENT\_COM

CANSM\_BSM\_S\_SILENTCOM

T\_NO\_COM\_MODE\_REQUEST /E\_PRE\_NOCOM

T\_FULL\_COM\_MODE\_REQUEST /E\_SILENT\_TO\_FULL\_COM

CANSM\_BSM\_S\_NOT\_INITIALIZED

CanSM\_Init

CANSM\_BSM\_S\_PRE\_NOCOM

24 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-23-1"></span>**Figure 7-1 : CANSM\_BSM, state machine diagram for one CAN network**

CANSM\_BSM\_S\_FULLCOM

CANSM\_BSM\_S\_CHANGE\_BAUDRATE

CANSM\_BSM\_S\_SILENTCOM\_BOR

T\_NO\_COM\_MODE\_REQUEST /E\_PRE\_NO\_COM

T\_BUS\_OFF

ExitPoint

FULL\_OR\_SILENT\_COM

[G\_FULL\_COM\_MODE\_REQUESTED] /E\_BR\_END\_FULL\_COM

[G\_SILENT\_COM\_MODE\_REQUESTED] /E\_BR\_END\_SILENT\_COM

ExitPoint NO\_COM

/E\_PRE\_NOCOM

/E\_NOCOM

CanSM\_DeInit

T\_NO\_COM\_MODE\_REQUEST /E\_PRE\_NOCOM

ExitPoint CHANGE\_BR

<span id="page-23-0"></span>**7.1 General requirements**

CANSM\_BSM\_S\_PRE\_FULLCOM

CANSM\_BSM\_WUVALIDATION

T\_FULL\_COM\_MODE\_REQUEST

T\_FULL\_COM\_MODE\_REQUEST

ExitPoint To FULLCOM

/E\_FULL\_COM

CANSM\_BSM\_S\_NOCOM

T\_START\_WAKEUP\_SOURCE

T\_START\_WAKEUP\_SOURCE

T\_STOP\_WAKEUP\_SOURCE

AUTOSAR CP R22-11

PowerOff

PowerOn

25 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-24-0"></span>**[SWS\_CanSM\_00266]** ⌈The CanSM module shall store the current network mode for

**[SWS\_CanSM\_00284]** ⌈The internally stored network modes of the CanSM module can have the values COMM\_NO\_COMMUNICATION, COMM\_SILENT\_COMMUNICATION,

[SWS\_CanSM\_00428] ⌈All effects of the CanSM state machine CANSM\_BSM (ref. to [Figure 7-1\)](#page-23-1) shall be operated in the context of the CanSM main function (ref. to

**[SWS\_CanSM\_00278]** ⌈If the CanSM state machine CANSM\_BSM (ref. to [Figure 7-1\)](#page-23-1)

requests from the ComM module (ref. to SWS\_CanSM\_00062).⌋(SRS\_Can\_01142)

CanIf\_ClearTrcvWufFlag or CanIf\_CheckTrcvWakeFlag more often than CanSMModeRequestRepetitionMax (ref. to [ECUC\\_CanSM\\_00335\)](#page-93-1) without getting

CanSM\_CheckTransceiverWakeFlagIndication, CanSM shall call the function

<span id="page-24-1"></span>**[SWS\_CanSM\_00422]** ⌈If the CanIf module notifies PN availability for a configured

module shall call the API CanNm\_ConfirmPnAvailability (ref. to chapter [8.5.1\)](#page-87-1)

[ECUC\\_CanSM\\_00137\)](#page-103-0) is configured for a CAN Network, then the CanSM module shall bypass all specified CanIf\_SetTrcvMode (e. g. [SWS\\_CanSM\\_00446\)](#page-37-0) calls for the CAN Network and proceed in the different state transitions as if it has got the

[CanSM\\_ConfirmPnAvailability](#page-85-0) (ref. to SWS\_CanSM\_00419), then the CanSM

with the related CAN network as channel to confirm the PN availability to the

is in the state CANSM\_BSM\_S\_NOT\_INITIALIZED, it shall deny network mode

**[SWS\_CanSM\_00385]** ⌈If CanSM has repeated one of the CanIf API calls

the return value E\_OK or without getting the corresponding mode indication

each configured CAN network internally (ref. to to

COMM\_FULL\_COMMUNICATION.⌋(SRS\_Can\_01142)

SWS\_CanSM\_00065).⌋(SRS\_Can\_01142, SRS\_Can\_01145)

CanIf\_SetControllerMode, CanIf\_SetTrcvMode,

callbacks CanSM\_ControllerModeIndication,

Det\_ReportRuntimeError with ErrorId parameter

CANSM\_E\_MODE\_REQUEST\_TIMEOUT.⌋(SRS\_Can\_01142)

CAN Transceiver to the CanSM module with the callback function

**[SWS\_CanSM\_00560]** ⌈If no CanSMTransceiverId (ref. to

supposed CanSM\_TransceiverModeIndication already (e. g.

CanSM\_TransceiverModeIndication, CanSM\_ClearTrcvWufFlagIndication or

CanNm module.⌋(SRS\_Can\_01142)

[SWS\\_CanSM\\_00448\)](#page-38-0).⌋(SRS\_Can\_01145)

[ECUC\\_CanSM\\_00126\)](#page-99-1).⌋(SRS\_Can\_01142)

26 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

CanSM\_DeInit, this shall trigger the CanSM state machines (ref. to Figure 7-1) for all

<span id="page-25-4"></span>[**SWS\_CanSM\_00635**]⌈ The CanSM module shall store for each configured CAN

network (ref. to [ECUC\\_CanSM\\_00126\)](#page-99-1) the latest communication mode request,

CanSM\_RequestComMode (ref. to SWS\_CANSM\_00062, [SWS\\_CANSM\\_00182\)](#page-71-1) and

use it as trigger for the state machine of the related CAN network (ref. to [Figure 7-1\)](#page-23-1),

<span id="page-25-5"></span>[**SWS\_CanSM\_00638**]⌈The CanSM module shall store after every successful CAN

controller mode change (ref. to SWS\_CANSM\_00396) or bus-off conditioned change

to CAN\_CS\_STOPPED (ref. to SWS\_CANSM\_00064), the changed mode internally for

The diagram (ref. to [Figure 7-1\)](#page-23-1) specifies the behavioral state machine of the CanSM

module, which shall be implemented for each configured CAN network (ref. to

**[SWS\_CanSM\_00424]** ⌈After PowerOn the CanSM state machines (ref. to [Figure](#page-23-1) 

<span id="page-25-6"></span>**[SWS\_CanSM\_00423]** ⌈If the CanSM module is requested with the function

[SWS\_CanSM\_00658]⌈ If the CanSM module is requested with the function

configured CAN Networks (ref. to ECUC\_CanSM\_00126) with the trigger

CanSM\_Init (ref. to chapter [8.3.1\)](#page-69-1), this shall trigger the CanSM state machines (ref. to [Figure 7-1\)](#page-23-1) for all configured CAN Networks (ref. to [ECUC\\_CanSM\\_00126\)](#page-99-1) with

which has been accepted by returning E\_OK in the API request

<span id="page-25-0"></span>each CAN controller.⌋(SRS\_Can\_01145)

<span id="page-25-1"></span>[ECUC\\_CanSM\\_00126\)](#page-99-1)

**7.2.1 Trigger: PowerOn**

**7.2.2 Trigger: CanSM\_Init**

**7.2.3 Trigger: CanSM\_DeInit**

CanSM\_DeInit.⌋(SRS\_Can\_01164)

**7.2 State machine for each CAN network**

<span id="page-25-2"></span>[7-1\)](#page-23-1) shall be in the state CANSM\_BSM\_NOT\_INITIALIZED.⌋

<span id="page-25-3"></span>the trigger CanSM\_Init.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

[SWS\\_CanSM\\_00427,](#page-27-4) [SWS\\_CanSM\\_00429,](#page-27-5) [SWS\\_CanSM\\_00499,](#page-26-4) [SWS\\_CanSM\\_00542,](#page-63-0) [SWS\\_CanSM\\_00543,](#page-63-1) [SWS\\_CANSM\\_00425,](#page-26-5) [SWS\\_CANSM\\_00426,](#page-27-6) SWS\_CANSM\_00554).⌋(SRS\_Can\_01142)

27 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

Note: Caller of the CanSM\_DeInit function has to ensure all CAN networks are in the

<span id="page-26-6"></span>[**SWS\_CanSM\_00607**]⌈If the API request CanSM\_StartWakeUpSource (ref. to

<span id="page-26-7"></span>[**SWS\_CanSM\_00608**]⌈ If the API request CanSM\_StopWakeUpSource (ref. to

<span id="page-26-5"></span>**[SWS\_CanSM\_00425]** ⌈The API request CanSM\_RequestComMode (ref. to

<span id="page-26-4"></span>**[SWS\_CanSM\_00499]** ⌈The API request CanSM\_RequestComMode (ref. to

T\_SILENT\_COM\_MODE\_REQUEST, which corresponds to the function parameter network and the configuration parameter CANSM\_NETWORK\_HANDLE (ref. to

Rationale: Regular use case for the transition of the CanNm Network mode to the

T\_FULL\_COM\_MODE\_REQUEST, if the function parameter network matches the

SWS\_CanSM\_00610) returns E\_OK (ref. t[oSWS\\_CanSM\\_00622\)](#page-75-0), it shall trigger the

state machine (ref. to [Figure 7-1\)](#page-23-1) with T\_START\_WAKEUP\_SOURCE.⌋

state machine (ref. to [Figure 7-1\)](#page-23-1) with T\_STOP\_WAKEUP\_SOURCE.⌋

[SWS\\_CanSM\\_00635\)](#page-25-4) with the parameter ComM\_Mode equal to COMM\_FULL\_COMMUNICATION shall trigger the state machine with

configuration parameter CANSM\_NETWORK\_HANDLE (ref. to

**7.2.7 Trigger: T\_SILENT\_COM\_MODE\_REQUEST**

CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-1\)](#page-23-1) with

CanNm Prepare Bus-Sleep mode.

<span id="page-26-3"></span>[ECUC\\_CanSM\\_00161\)](#page-102-0).⌋(SRS\_Can\_01142, SRS\_Can\_01145)

[SWS\\_CanSM\\_00635\)](#page-25-4) with the parameter ComM\_Mode equal to

[ECUC\\_CanSM\\_00161\)](#page-102-0).⌋(SRS\_Can\_01145, SRS\_Can\_01142)

COMM\_SILENT\_COMMUNICATION shall trigger the sub state machine

SWS\_CanSM\_00609) returns E\_OK (ref. to [SWS\\_CanSM\\_00616\)](#page-74-1), it shall trigger the

<span id="page-26-0"></span>sate CANSM\_NO\_COMMUNICATION

<span id="page-26-1"></span>(SRS\_Can\_01142, SRS\_Can\_01145)

<span id="page-26-2"></span>(SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.4 Trigger: T\_START\_WAKEUP\_SOURCE**

**7.2.5 Trigger: T\_STOP\_WAKEUP\_SOURCE**

**7.2.6 Trigger: T\_FULL\_COM\_MODE\_REQUEST**

28 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-27-5"></span>**[SWS\_CanSM\_00429]** ⌈The guarding condition G\_SILENT\_COM\_MODE\_REQUESTED

of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall evaluate, if the latest accepted communication mode request with CanSM\_RequestComMode (ref. to [SWS\\_CanSM\\_00635\)](#page-25-4) for the respective network handle of the state machine has

COMM\_SILENT\_COMMUNICATION.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

<span id="page-27-0"></span>**7.2.8 Trigger: T\_NO\_COM\_MODE\_REQUEST**

<span id="page-27-1"></span>**7.2.9 Trigger: T\_BUS\_OFF**

<span id="page-27-6"></span>**[SWS\_CanSM\_00426]** ⌈The API request CanSM\_RequestComMode (ref. to

T\_NO\_COM\_MODE\_REQUEST, if the function parameter network matches the

*Remark: Depending on the ComM configuration, the ComM module will request COMM\_SILENT\_COMMUNICATION first and then COMM\_NO\_COMMUNICATION or*

[**SWS\_CanSM\_00606**]⌈ The callback function CanSM\_ControllerBusOff (ref. to SWS\_CanSM\_00064) shall trigger the state machine CANSM\_BSM (ref. to [Figure](#page-23-1)  [7-1\)](#page-23-1) for the CAN network with T\_BUS\_OFF, if one of its configured CAN controllers

<span id="page-27-4"></span>**[SWS\_CanSM\_00427]** ⌈The guarding condition G\_FULL\_COM\_MODE\_REQUESTED of

the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall evaluate, if the latest accepted communication mode request with CanSM\_RequestComMode (ref. to [SWS\\_CanSM\\_00635\)](#page-25-4) for the respective network handle of the state machine has

matches to the function parameter ControllerId of the callback function

CanSM\_ControllerBusOff.⌋(SRS\_Can\_01144, SRS\_Can\_01146)

<span id="page-27-2"></span>**7.2.10 Guarding condition: G\_FULL\_COM\_MODE\_REQUESTED**

<span id="page-27-3"></span>COMM\_FULL\_COMMUNICATION.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.11 Guarding condition: G\_SILENT\_COM\_MODE\_REQUESTED**

been with the parameter ComM\_Mode equal to

been with the parameter ComM\_Mode equal to

[SWS\\_CanSM\\_00635\)](#page-25-4) with the parameter ComM\_Mode equal to COMM\_NO\_COMMUNICATION shall trigger the state machine with

configuration parameter CANSM\_NETWORK\_HANDLE (ref. to

[ECUC\\_CanSM\\_00161\)](#page-102-0).⌋(SRS\_Can\_01142, SRS\_Can\_01145)

*COMM\_NO\_COMMUNICATION directly (ComMNmVariant=LIGHT)".*

29 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-28-0"></span>**7.2.12 Effect: E\_PRE\_NOCOM**

**7.2.13 Effect: E\_NOCOM**

<span id="page-28-2"></span>(SRS\_Can\_01142, SRS\_Can\_01145)

CANIF\_ONLINE.⌋(SRS\_Can\_01158)

**7.2.14 Effect: E\_FULL\_COM**

shall call at 1

call at 1

**[SWS\_CanSM\_00431]** ⌈The effect E\_PRE\_NOCOM of the CanSM\_BSM state

<span id="page-28-1"></span>CANSM\_BSWM\_NO\_COMMUNICATION.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

(ref. to [Figure 7-1\)](#page-23-1) shall change the internally stored network mode (ref. to

COMM\_NO\_COMMUNICATION. ⌋(SRS\_Can\_01142, SRS\_Can\_01145)

parameters Channel := CanSMComMNetworkHandleRef (ref. to

CanIf\_SetPduMode with the parameters ControllerId :=

CanIf\_SetPduMode with the parameters ControllerId :=

CANIF\_TX\_OFFLINE\_ACTIVE.⌋(SRS\_Can\_01158)

[ECUC\\_CanSM\\_00161](#page-102-0)) and ComMode := COMM\_NO\_COMMUNICATION.⌋

BswM\_CanSM\_CurrentState with the parameters Network :=

CanSMComMNetworkHandleRef and CurrentState :=

[SWS\\_CanSM\\_00266](#page-24-0)) of the addressed CAN network to

machine (ref. to [Figure 7-1\)](#page-23-1) shall call for the corresponding CAN network the API

<span id="page-28-5"></span>**[SWS\_CanSM\_00430]** ⌈The effect E\_NOCOM of the CanSM\_BSM state machine

[SWS\_CanSM\_00651]⌈ If a communication mode request for the network is present

already (ref. to [SWS\\_CanSM\\_00635\)](#page-25-4) and the stored communication mode request is

machine (ref. to [Figure 7-1\)](#page-23-1) shall call the API ComM\_BusSM\_ModeIndication with the

COMM\_NO\_COMMUNICATION, then the effect E\_NOCOM of the CanSM\_BSM state

<span id="page-28-3"></span>**[SWS\_CanSM\_00539]** ⌈If ECU passive is FALSE (ref. to [SWS\\_CanSM\\_00646\)](#page-65-3), then the effect E\_FULL\_COM of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1)

CanSMControllerId (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) and PduModeRequest :=

<span id="page-28-4"></span>[**SWS\_CanSM\_00647**] ⌈ If ECU passive is TRUE (ref. to [SWS\\_CanSM\\_00646\)](#page-65-3), then the effect E\_FULL\_COM of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall

st place for each configured CAN controller of the CAN network the API

CanSMControllerId (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) and PduModeRequest :=

st place for each configured CAN controller of the CAN network the API

30 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**[SWS\_CanSM\_00432]** ⌈The effect E\_BR\_END\_FULL\_COM of the CanSM\_BSM state

machine (ref. to [Figure 7-1\)](#page-23-1) shall be the same as E\_FULL\_COM (ref. to chapter

<span id="page-29-2"></span>**[SWS\_CanSM\_00435]** ⌈After considering [SWS\\_CANSM\\_00539](#page-28-3) and

machine (ref. to [Figure 7-1\)](#page-23-1), the CanSM module shall call the API

parameters Channel := CanSMComMNetworkHandleRef (ref. to

⌋(SRS\_Can\_01158)

[SWS\\_CanSM\\_00647](#page-28-4) in context of the effect E\_FULL\_COM of the CanSM\_BSM state

ComM\_BusSM\_ModeIndication for the corresponding CAN network with the

**[SWS\_CanSM\_00540]** ⌈After considering [SWS\\_CANSM\\_00435](#page-29-2) in context of the effect E\_FULL\_COM of the CanSM\_BSM state machine (ref. to Figure 7 1), the

<span id="page-29-0"></span>CANSM\_BSWM\_FULL\_COMMUNICATION.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**[SWS\_CanSM\_00434]** ⌈The effect E\_FULL\_TO\_SILENT\_COM of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall call at 1st place for the corresponding CAN network the API BswM\_CanSM\_CurrentState with the parameters Network :=

CANSM\_BSWM\_SILENT\_COMMUNICATION.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**[SWS\_CanSM\_00541]** ⌈The effect E\_FULL\_TO\_SILENT\_COM of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall call at 2nd place for each configured CAN controller of the CAN network the API CanIf\_SetPduMode with the parameters ControllerId := CanSMControllerId (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) and

PduModeRequest := CANIF\_TX\_OFFLINE⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**[SWS\_CanSM\_00538]** ⌈The effect E\_FULL\_TO\_SILENT\_COM of the CanSM\_BSM

network the API ComM\_BusSM\_ModeIndication with the parameters Channel := CanSMComMNetworkHandleRef (ref. to [ECUC\\_CanSM\\_00161\)](#page-102-0) and ComMode :=

COMM\_SILENT\_COMMUNICATION.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

th place for the corresponding CAN

[ECUC\\_CanSM\\_00161\)](#page-102-0) and ComMode := COMM\_FULL\_COMMUNICATION.

CanSM module shall call the API BswM\_CanSM\_CurrentState for the

corresponding CAN network with the parameters Network := CanSMComMNetworkHandleRef and CurrentState :=

CanSMComMNetworkHandleRef and CurrentState :=

**7.2.15 Effect: E\_FULL\_TO\_SILENT\_COM**

state machine (ref. to [Figure 7-1\)](#page-23-1) shall call at 3

<span id="page-29-1"></span>**7.2.16 Effect: E\_BR\_END\_FULL\_COM**

[7.2.14\)](#page-28-2).⌋(SRS\_Can\_01142, SRS\_Can\_01145)

31 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-30-0"></span>**7.2.17 Effect: E\_BR\_END\_SILENT\_COM**

**7.2.18 Effect: E\_SILENT\_TO\_FULL\_COM**

[7.2.14\)](#page-28-2).⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**[SWS\_CanSM\_00433]** ⌈The effect E\_BR\_END\_SILENT\_COM of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall be the same as E\_FULL\_TO\_SILENT\_COM

**[SWS\_CanSM\_00550]** ⌈The effect E\_SILENT\_TO\_FULL\_COM of the CanSM\_BSM state machine (ref. to [Figure 7-1\)](#page-23-1) shall be the same as E\_FULL\_COM (ref. to chapter

<span id="page-30-1"></span>(ref. to chapter [7.2.15\)](#page-29-0).⌋(SRS\_Can\_01142, SRS\_Can\_01145)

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

<span id="page-31-2"></span>[**SWS\_CanSM\_00623**]⌈ If for the CAN network a CAN Transceiver is configured (ref.

CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-31-1) is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) the API request CanIf\_SetTrcvMode (ref. to chapter

[8.5.1\)](#page-87-1) with TransceiverMode equal to CANTRCV\_TRCVMODE\_NORMAL.⌋

T\_TRCV\_NORMAL\_INDICATED

T\_TRCV\_NORMAL\_TIMEOUT

S\_CC\_STARTED\_WAIT

32 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

[**SWS\_CanSM\_00624**]⌈ The guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-31-1) shall be passed, if

<span id="page-31-0"></span>**7.2.19 Sub state machine CANSM\_BSM\_WUVALIDATION**

S\_TRCV\_NORMAL do / DO\_SET\_TRCV\_MODE\_NORMAL

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED

S\_CC\_STARTED do / DO\_SET\_CC\_MODE\_STARTED

<span id="page-31-1"></span>**7.2.19.1 State operation to do in: S\_TRCV\_NORMAL**

to [ECUC\\_CanSM\\_00137\)](#page-103-0), then as long the sub state machine

**7.2.19.2 Guarding condition G\_TRCV\_NORMAL\_E\_OK**

WAIT\_WUVALIDATION\_LEAVE

(SRS\_Can\_01142, SRS\_Can\_01145)

T\_CC\_STARTED\_INDICATED

T\_CC\_STOPPED\_INDICATED

T\_TRCV\_NORMAL\_INDICATED

stm CANSM\_BSM\_WUVALIDATION

EntryPoint

33 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

the API call of [SWS\\_CanSM\\_00483](#page-48-1) has returned E\_OK.⌋(SRS\_Can\_01142,

CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to SWS\_CanSM\_00399) for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) after the respective request (ref. to [SWS\\_CanSM\\_00623\)](#page-31-2), this shall trigger the sub state machine machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-31-1) of the CAN

network with T\_TRCV\_NORMAL\_INDICATED.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

[**SWS\_CanSM\_00626**]⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

<span id="page-32-1"></span>[**SWS\_CanSM\_00627**]⌈ As long the sub state machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-31-1) is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal

[**SWS\_CanSM\_00628**]⌈ The guarding condition G\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-31-1) shall be passed, if all API

<span id="page-32-2"></span>[**SWS\_CanSM\_00629**]⌈ If the CanSM module has got all mode indications (ref. to SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to stop the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00627\)](#page-32-1), this shall trigger the sub state

machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-31-1) of the CAN network with

[ECUC\\_CanSM\\_00336\)](#page-93-2) for the supposed transceiver normal indication (ref. to [SWS\\_CanSM\\_00625\)](#page-32-0), this condition shall trigger the sub state machine

T\_TRCV\_NORMAL\_TIMEOUT.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to

**7.2.19.6 Guarding condition: G\_CC\_STOPPED\_OK**

**7.2.19.7 Trigger: T\_CC\_STOPPED\_INDICATED**

[SWS\\_CanSM\\_00638\)](#page-25-5) is different.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

calls of [SWS\\_CanSM\\_00627](#page-32-1) have returned E\_OK.⌋(SRS\_Can\_01142,

T\_CC\_STOPPED\_INDICATED.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.19.5 State operation to do in: S\_CC\_STOPPED**

CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-31-1) of the respective network with

<span id="page-32-0"></span>**7.2.19.3 Trigger: T\_TRCV\_NORMAL\_INDICATED** [**SWS\_CanSM\_00625**]⌈ If CanSM module has got the

**7.2.19.4 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

SRS\_Can\_01145)

SRS\_Can\_01145)

34 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**7.2.19.8 Trigger: T\_CC\_STOPPED\_TIMEOUT**

[**SWS\_CanSM\_00630**]⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-93-2) for all supposed controller stopped mode indications (ref.

<span id="page-33-0"></span>[**SWS\_CanSM\_00631**]⌈ As long the sub state machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-31-1) is in the state S\_CC\_STARTED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal

[**SWS\_CanSM\_00632**]⌈ The guarding condition G\_CC\_STARTED\_OK of the sub state machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-31-1) shall be passed, if all API

CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-31-1) of the respective network with

t[oSWS\\_CanSM\\_00629\)](#page-32-2), this condition shall trigger the sub state machine

T\_CC\_STOPPED\_TIMEOUT.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to

**7.2.19.10 Guarding condition: G\_CC\_STARTED\_E\_OK**

**7.2.19.11 Trigger: T\_CC\_STARTED\_INDICATED**

**7.2.19.12 Trigger: T\_CC\_STARTED\_TIMEOUT**

SRS\_Can\_01145)

[SWS\\_CanSM\\_00638\)](#page-25-5) is different.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

calls of [SWS\\_CanSM\\_00631](#page-33-0) have returned E\_OK.⌋(SRS\_Can\_01142,

T\_CC\_STARTED\_INDICATED.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

t[oSWS\\_CanSM\\_00633\)](#page-33-1), this condition shall trigger the sub state machine

T\_CC\_STARTED\_TIMEOUT.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

<span id="page-33-1"></span>[**SWS\_CanSM\_00633**]⌈ If CanSM module has got all mode indications (ref. to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to start the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00631\)](#page-33-0), this shall trigger the sub state

machine CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-31-1) of the CAN network with

[**SWS\_CanSM\_00634**]⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-93-2) for all supposed controller started mode indications (ref.

CANSM\_BSM\_WUVALIDATION (ref. to [Figure 7-2\)](#page-31-1) of the respective network with

**7.2.19.9 State operation to do in: S\_CC\_STARTED**

35 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-34-0"></span>**7.2.20 Sub state machine: CANSM\_BSM\_S\_PRE\_NOCOM**

EntryPoint

[CANSM\_BSM\_G\_PN\_SUPPORTED] [CANSM\_BSM\_G\_PN\_NOT\_SUPPORTED]

ExitPoint

<span id="page-34-1"></span>**7.2.20.1 Guarding condition: CANSM\_BSM\_G\_PN\_NOT\_SUPPORTED**

**[SWS\_CanSM\_00436]** ⌈The guarding condition

all.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

SRS\_Can\_01145)

CANSM\_BSM\_G\_PN\_NOT\_SUPPORTED of the sub state machine

is available via the reference CanSMTransceiverId (ref. to

[ECUC\\_CanSM\\_00137\)](#page-103-0) or if no CanSMTransceiverId is configured at

**7.2.20.2 Guarding condition: CANSM\_BSM\_G\_PN\_SUPPORTED**

and if the configuration parameter CanTrcvPnEnabled (ref. to [\[9\],](#page-10-4) ECUC\_CanTrcv\_00172) is TRUE, which is available via the reference

**Figure 7-3: CANSM\_BSM\_S\_PRE\_NOCOM, sub state machine of CANSM\_BSM**

CANSM\_BSM\_S\_PRE\_NO\_COM (ref. to [Figure 7-3\)](#page-34-1) shall evaluate, if the configuration parameter CanTrcvPnEnabled (ref. to [\[9\],](#page-10-4) ECUC\_CanTrcv\_00172) is FALSE, which

**[SWS\_CanSM\_00437]** ⌈The guarding condition CANSM\_BSM\_G\_PN\_SUPPORTED of

evaluate, if a CanSMTransceiverId (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) is configured

the sub state machine CANSM\_BSM\_S\_PRE\_NO\_COM (ref. to [Figure 7-3\)](#page-34-1) shall

CanSMTransceiverId (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0).⌋(SRS\_Can\_01142,

CANSM\_BSM\_DeinitPnNotSupported CANSM\_BSM\_DeinitPnSupported

stm CANSM\_BSM\_S\_PRE\_NOCOM

<span id="page-35-0"></span>36 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Figure 7-4: CANSM\_BSM\_DeinitPnSupported, sub state machine of CANSM\_BSM\_S\_PRE\_NOCOM**

**7.2.20.3 Sub state machine: CANSM\_BSM\_DeInitPnSupported**

S\_CC\_STOPPED\_WAIT

[G\_CC\_STOPPED\_E\_OK]

T\_CC\_STOPPED\_INDICATED

[G\_TRCV\_NORMAL\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

[G\_CC\_SLEEP\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

[G\_TRCV\_STANDBY\_E\_OK]

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

do / DO\_CHECK\_WFLAG

S\_CHECK\_WUF\_IN\_NOT\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_CC\_STOPPED\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

S\_PN\_CLEAR\_WUF\_WAIT

[G\_PN\_CLEAR\_WUF\_E\_OK]

T\_CLEAR\_WUF\_INDICATED

S\_CC\_STOPPED

S\_TRCV\_STANDBY

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

S\_CC\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

T\_CHECK\_WFLAG\_INDICATED

[G\_CHECK\_WFLAG\_E\_OK]

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

stm CANSM\_BSM\_DeinitPnSupported

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

T\_TRCV\_STANDBY\_INDICATED

do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

ExitPoint

AUTOSAR CP R22-11

Junction

T\_CHECK\_WFLAG\_INDICATED

37 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal

**7.2.20.3.1State operation to do in: S\_PN\_CLEAR\_WUF**

<span id="page-36-0"></span>**[SWS\_CanSM\_00438]** ⌈As long the sub state machine

**7.2.20.3.2Guarding condition: G\_PN\_CLEAR\_WUF\_E\_OK**

passed, if the API call of [SWS\\_CanSM\\_00438](#page-36-0) has returned

E\_OK.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.20.3.3Trigger: T\_CLEAR\_WUF\_INDICATED**

<span id="page-36-1"></span>**[SWS\_CanSM\_00440]** ⌈The callback function

network.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

[ECUC\\_CanSM\\_00336\)](#page-93-2) for the callback function

(ref. to [Figure 7-4\)](#page-35-0) of the respective network with

**7.2.20.3.5State operation to do in: S\_CC\_STOPPED**

<span id="page-36-2"></span>**[SWS\_CanSM\_00441]** ⌈As long the sub state machine

**7.2.20.3.4Trigger: T\_CLEAR\_WUF\_TIMEOUT**

SRS\_Can\_01145)

S\_PN\_CLEAR\_WUF, the CanSM module operate the do action DO\_CLEAR\_TRCV\_WUF and therefore repeat the API request

CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) is in the state

CanIf\_ClrTrcvWufFlag (ref. to chapter [8.5.1\)](#page-87-1) and use the configured Transceiver

**[SWS\_CanSM\_00439]** ⌈The guarding condition G\_PN\_CLEAR\_WUF\_E\_OK of the sub

state machine CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) shall be

CanSM\_ClearTrcvWufFlagIndication (ref. to SWS\_CanSM\_00413) shall

of the CAN network with T\_CLEAR\_WUF\_INDICATED, if the function parameter Transceiver of CanSM\_ClearTrcvWufFlagIndication matches to the

configured CAN Transceiver (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) of the CAN

trigger the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0)

**[SWS\_CanSM\_00443]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

CanSM\_ClearTrcvWufFlagIndication (ref. to [SWS\\_CanSM\\_00440\)](#page-36-1), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported

T\_CLEAR\_WUF\_TIMEOUT.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) is in the state

S\_CC\_STOPPED, the CanSM module shall operate the do action

of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request

(ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) as API function parameter.⌋(SRS\_Can\_01142,

38 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**[SWS\_CanSM\_00447]** ⌈The guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub

state machine CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) shall be

to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to

passed, if all API calls of [SWS\\_CanSM\\_00441](#page-36-2) have returned

**7.2.20.3.6Guarding condition: G\_CC\_STOPPED\_E\_OK**

E\_OK.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.20.3.7Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.20.3.8Trigger: T\_CC\_STOPPED\_TIMEOUT**

**7.2.20.3.9State operation to do in: S\_TRCV\_NORMAL**

<span id="page-37-0"></span>**[SWS\_CanSM\_00446]** ⌈As long the sub state machine

**7.2.20.3.10 Guarding condition: G\_TRCV\_NORMAL\_E\_OK**

passed, if the API call of [SWS\\_CanSM\\_00446](#page-37-0) has returned

E\_OK.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

[SWS\\_CanSM\\_00638\)](#page-25-5) is different.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

<span id="page-37-1"></span>**[SWS\_CanSM\_00442]** ⌈The guarding condition G\_CC\_STOPPED\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) shall be

<span id="page-37-2"></span>**[SWS\_CanSM\_00444]** ⌈If CanSM module has got all mode indications (ref. to

with T\_CC\_STOPPED\_INDICATED.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

[SWS\\_CanSM\\_00444\)](#page-37-2), this condition shall trigger the sub state machine

with T\_CC\_STOPPED\_TIMEOUT.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action

CANTRCV\_TRCVMODE\_NORMAL.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) the API request CanIf\_SetTrcvMode (ref. to chapter [8.5.1\)](#page-87-1) with TransceiverMode equal to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to stop the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00442\)](#page-37-1), this shall trigger the sub state

machine CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) of the CAN network

**[SWS\_CanSM\_00445]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-93-2) for all supposed controller stopped mode indications (ref. to

CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) of the respective network

39 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**7.2.20.3.11 Trigger: T\_TRCV\_NORMAL\_INDICATED**

<span id="page-38-0"></span>**[SWS\_CanSM\_00448]** ⌈If CanSM module has got the

**7.2.20.3.12 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

**7.2.20.3.13 State operation to do in: S\_TRCV\_STANDBY**

<span id="page-38-1"></span>**[SWS\_CanSM\_00450]** ⌈As long the sub state machine

CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to SWS\_CanSM\_00399) for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) after the respective request (ref. to [SWS\\_CanSM\\_00446\)](#page-37-0), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) of the CAN network

**[SWS\_CanSM\_00449]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) of the respective network

DO\_SET\_TRCV\_STANDBY and therefore repeat for the configured CAN Transceiver

CanIf\_SetTrcvMode (ref. to chapter [8.5.1\)](#page-87-1) with TransceiverMode equal to

**[SWS\_CanSM\_00451]** ⌈The guarding condition G\_TRCV\_STANDBY\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) shall be

CANTRCV\_TRCVMODE\_STANDBY mode indication (ref. to SWS\_CanSM\_00399) for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) after the respective request (ref. to [SWS\\_CanSM\\_00450\)](#page-38-1), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) of the CAN network with T\_TRCV\_STANDBY\_INDICATED.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

with T\_TRCV\_NORMAL\_INDICATED.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

[ECUC\\_CanSM\\_00336\)](#page-93-2) for the supposed transceiver normal indication (ref. to [SWS\\_CanSM\\_00448\)](#page-38-0), this condition shall trigger the sub state machine

with T\_TRCV\_NORMAL\_TIMEOUT.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) is in the state S\_TRCV\_STANDBY, the CanSM module shall operate the do action

of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) the API request

**7.2.20.3.14 Guarding condition: G\_TRCV\_STANDBY\_E\_OK**

passed, if the API call of [SWS\\_CanSM\\_00450](#page-38-1) has returned

E\_OK.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.20.3.15 Trigger: T\_TRCV\_STANDBY\_INDICATED**

<span id="page-38-2"></span>**[SWS\_CanSM\_00452]** ⌈If the CanSM module has got the

CANTRCV\_TRCVMODE\_STANDBY.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

40 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**7.2.20.3.16 Trigger: T\_TRCV\_STANDBY\_TIMEOUT**

**7.2.20.3.17 State operation to do in: S\_CC\_SLEEP**

SRS\_Can\_01145)

SRS\_Can\_01145)

SRS\_Can\_01145)

<span id="page-39-0"></span>**[SWS\_CanSM\_00453]** ⌈As long the sub state machine

**7.2.20.3.18 Guarding condition: G\_CC\_SLEEP\_E\_OK**

**7.2.20.3.19 Trigger: T\_CC\_SLEEP\_INDICATED**

**7.2.20.3.20 Trigger: CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT**

**[SWS\_CanSM\_00454]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

[ECUC\\_CanSM\\_00336\)](#page-93-2) for the supposed transceiver standby indication (ref. to

CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) of the respective network

CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) is in the state S\_CC\_SLEEP,

**[SWS\_CanSM\_00455]** ⌈The guarding condition G\_CC\_SLEEP\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) shall be passed, if

the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_SLEEP and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal to CAN\_CS\_SLEEP, if the current CAN

controller mode (ref. to [SWS\\_CanSM\\_00638\)](#page-25-5) is different.⌋(SRS\_Can\_01142,

all API calls of [SWS\\_CanSM\\_00453](#page-39-0) have returned E\_OK.⌋(SRS\_Can\_01142,

<span id="page-39-1"></span>**[SWS\_CanSM\_00456]** ⌈If CanSM module has got all mode indications (ref. to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to set the CAN controllers of the CAN network to sleep mode (ref. to [SWS\\_CanSM\\_00453\)](#page-39-0), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) of the CAN network with T\_CC\_SLEEP\_INDICATED.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**[SWS\_CanSM\_00457]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-93-2) for all supposed controller sleep mode indications (ref. to

CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4Figure 7-4\)](#page-35-0) of the respective

[SWS\\_CanSM\\_00456\)](#page-39-1), this condition shall trigger the sub state machine

network with CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT.⌋(SRS\_Can\_01142,

[SWS\\_CanSM\\_00452\)](#page-38-2), this condition shall trigger the sub state machine

with T\_TRCV\_STANDBY\_TIMEOUT.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

41 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP, the CanSM module operate the do action

CanIf\_CheckTrcvWakeFlag (ref. to chapter [8.5.1\)](#page-87-1) and use the configured CAN

**7.2.20.3.21 State operation to do in: S\_CHECK\_WFLAG\_IN\_CC\_SLEEP**

CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) is in the state

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP, the CanSM module operate the do action

CanIf\_CheckTrcvWakeFlag (ref. to chapter [8.5.1\)](#page-87-1) and use the configured CAN Transceiver of the related Network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) as Transceiver

**[SWS\_CanSM\_00459]** ⌈The guarding condition G\_CHECK\_WFLAG\_E\_OK of the sub

passed, if the API call of [SWS\\_CanSM\\_00458](#page-40-0) or [SWS\\_CanSM\\_00462](#page-40-1) has returned

CanSM\_CheckTransceiverWakeFlagIndication (ref. to SWS\_CanSM\_00416)

**[SWS\_CanSM\_00461]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

[ECUC\\_CanSM\\_00336\)](#page-93-2) for the callback function CanSM\_CheckTransceiver-WakeFlagIndication (ref. to [SWS\\_CanSM\\_00460\)](#page-40-2), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) of the

respective network with T\_CHECK\_WFLAG\_TIMEOUT.⌋(SRS\_Can\_01142,

**7.2.20.3.25 State operation to do in: S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP**

CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) is in the state

shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) of the CAN network with T\_CHECK\_WFLAG\_INDICATED, if the function parameter Transceiver of CanSM\_CheckTransceiverWakeFlagIndication matches to the configured CAN Transceiver (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) of the

state machine CANSM\_BSM\_DeinitPnSupported (ref. to [Figure 7-4\)](#page-35-0) shall be

<span id="page-40-0"></span>**[SWS\_CanSM\_00458]** ⌈As long the sub state machine

parameter.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

E\_OK.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

<span id="page-40-2"></span>**[SWS\_CanSM\_00460]** ⌈The callback function

**7.2.20.3.23 Trigger: T\_CHECK\_WFLAG\_INDICATED**

CAN network.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.20.3.24 Trigger: T\_CHECK\_WFLAG\_TIMEOUT**

<span id="page-40-1"></span>**[SWS\_CanSM\_00462]** ⌈As long the sub state machine

DO\_CHECK\_WFLAG and therefore repeat the API request

SRS\_Can\_01145)

DO\_CHECK\_WFLAG and therefore repeat the API request

**7.2.20.3.22 Guarding condition: G\_CHECK\_WFLAG\_E\_OK**

<span id="page-41-0"></span>42 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Figure 7-5: CANSM\_BSM\_DeinitPnNotSupported, sub state machine of CANSM\_BSM\_S\_PRE\_NOCOM**

Transceiver of the related Network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) as Transceiver

CANSM\_BSM\_DeinitPnNotSupportedProceed

[CANSM\_BSM\_G\_CC\_STOPPED\_E\_OK]

S\_CC\_STOPPED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_CC\_SLEEP\_TIMEOUT

T\_CC\_STOPPED\_INDICATED

S\_CC\_SLEEP\_WAIT

T\_CC\_SLEEP\_INDICATED

S\_TRCV\_NORMAL\_WAIT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_NORMAL\_INDICATED

T\_TRCV\_STANDBY\_INDICATED

S\_TRCV\_STANDBY\_WAIT

CANSM\_BSM\_T\_TRCV\_STANDBY\_TIMOUT

S\_CC\_SLEEP

[G\_CC\_SLEEP\_E\_OK]

S\_TRCV\_NORMAL

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY

[G\_TRCV\_STANDBY\_E\_OK]

**7.2.20.4 Sub state machine: CANSM\_BSM\_DeInitPnNotSupported**

do / DO\_SET\_CC\_MODE\_SLEEP

T\_CC\_SLEEP\_INDICATED

T\_TRCV\_NORMAL\_INDICATED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_NORMAL

do / DO\_SET\_TRCV\_MODE\_STANDBY

T\_TRCV\_STANDBY\_INDICATED

ExitPoint

do / DO\_SET\_CC\_MODE\_STOPPED

parameter.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

stm CANSM\_BSM\_DeinitPnNotSupported

43 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

DO\_SET\_CC\_MODE\_SLEEP and therefore repeat for all configured CAN controllers of

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal

**7.2.20.4.1State operation to do in: S\_CC\_STOPPED**

E\_OK.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.20.4.3Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.20.4.4Trigger: T\_CC\_STOPPED\_TIMEOUT**

**7.2.20.4.5State operation to do in: S\_CC\_SLEEP**

<span id="page-42-2"></span>**[SWS\_CanSM\_00468]** ⌈As long the sub state machine

S\_CC\_SLEEP, the CanSM module shall operate the do action

the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request

<span id="page-42-0"></span>**[SWS\_CanSM\_00464]** ⌈As long the sub state machine

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) is in the state

[SWS\\_CanSM\\_00638\)](#page-25-5) is different.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal

**[SWS\_CanSM\_00465]** ⌈The guarding condition CANSM\_BSM\_G\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0)

<span id="page-42-1"></span>**[SWS\_CanSM\_00466]** ⌈If CanSM module has got all mode indications (ref. to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to stop the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00464\)](#page-42-0), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) of the CAN network with T\_CC\_STOPPED\_INDICATED.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**[SWS\_CanSM\_00467]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-93-2) for all supposed controller stopped mode indications (ref. to

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) of the respective network

[SWS\\_CanSM\\_00466\)](#page-42-1), this condition shall trigger the sub state machine

with T\_CC\_STOPPED\_TIMEOUT.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) is in the state

S\_CC\_STOPPED, the CanSM module shall operate the do action

to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to

**7.2.20.4.2Guarding condition: CANSM\_BSM\_G\_CC\_STOPPED\_OK**

shall be passed, if all API calls of [SWS\\_CanSM\\_00464](#page-42-0) have returned

of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request

44 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**[SWS\_CanSM\_00473]** ⌈The guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) shall be

to CAN\_CS\_SLEEP, if the current CAN controller mode (ref. to [SWS\\_CanSM\\_00638\)](#page-25-5)

**[SWS\_CanSM\_00469]** ⌈The guarding condition G\_CC\_SLEEP\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) shall be

<span id="page-43-0"></span>**[SWS\_CanSM\_00470]** ⌈If CanSM module has got all mode indications (ref. to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to set the CAN controllers of the CAN network to sleep mode (ref. to [SWS\\_CanSM\\_00468\)](#page-42-2), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) of the

CAN network with T\_CC\_SLEEP\_INDICATED.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**[SWS\_CanSM\_00471]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-93-2) for all supposed controller sleep mode indications (ref. to

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) of the respective network

<span id="page-43-1"></span>**[SWS\_CanSM\_00472]** ⌈If for the CAN network a CAN Transceiver is configured (ref.

[SWS\\_CanSM\\_00470\)](#page-43-0), this condition shall trigger the sub state machine

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) is in the state

CANTRCV\_TRCVMODE\_NORMAL.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) the API request CanIf\_SetTrcvMode (ref. to chapter [8.5.1\)](#page-87-1) with TransceiverMode equal to

with T\_CC\_SLEEP\_TIMEOUT.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

to [ECUC\\_CanSM\\_00137\)](#page-103-0), then as long the sub state machine

**7.2.20.4.10 Guarding condition: G\_TRCV\_NORMAL\_E\_OK**

passed, if the API call of [SWS\\_CanSM\\_00472](#page-43-1) has returned

E\_OK.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

S\_TRCV\_NORMAL, the CanSM module shall operate the do action

**7.2.20.4.9State operation to do in: S\_TRCV\_NORMAL**

is different.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.20.4.6Guarding condition: G\_CC\_SLEEP\_E\_OK**

E\_OK.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.20.4.7Trigger: T\_CC\_SLEEP\_INDICATED**

**7.2.20.4.8Trigger: T\_CC\_SLEEP\_TIMEOUT**

passed, if all API calls of [SWS\\_CanSM\\_00468](#page-42-2) have returned

45 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

CANTRCV\_TRCVMODE\_STANDBY mode indication (ref. to SWS\_CanSM\_00399) for

**7.2.20.4.11 Trigger: T\_TRCV\_NORMAL\_INDICATED**

<span id="page-44-0"></span>**[SWS\_CanSM\_00474]** ⌈If CanSM module has got the

**7.2.20.4.12 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

**7.2.20.4.13 State operation to do in: S\_TRCV\_STANDBY**

to [ECUC\\_CanSM\\_00137\)](#page-103-0), then as long the sub state machine

**7.2.20.4.14 Guarding condition: G\_TRCV\_STANDBY\_E\_OK**

be passed, if the API call of [SWS\\_CanSM\\_00476](#page-44-1) has returned

E\_OK.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.20.4.15 Trigger: T\_TRCV\_STANDBY\_INDICATED**

<span id="page-44-2"></span>**[SWS\_CanSM\_00478]** ⌈If CanSM module has got the

S\_TRCV\_STANDBY, the CanSM module shall operate the do action

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) is in the state

CANTRCV\_TRCVMODE\_STANDBY.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

DO\_SET\_TRCV\_MODE\_STANDBY and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) the API request CanIf\_SetTrcvMode (ref. to chapter [8.5.1\)](#page-87-1) with TransceiverMode equal to

**[SWS\_CanSM\_00477]** ⌈The guarding condition G\_TRCV\_STANDBY\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) shall

CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to SWS\_CanSM\_00399) for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) after the respective request (ref. to [SWS\\_CanSM\\_00472\)](#page-43-1), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) of the CAN

network with T\_TRCV\_NORMAL\_INDICATED.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**[SWS\_CanSM\_00556]** ⌈If no CAN Transceiver is configured for the CAN network, then this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported

**[SWS\_CanSM\_00475]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

[ECUC\\_CanSM\\_00336\)](#page-93-2) for the supposed transceiver normal indication (ref. to [SWS\\_CanSM\\_00474\)](#page-44-0), this condition shall trigger the sub state machine

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) of the respective

network with T\_TRCV\_NORMAL\_TIMEOUT.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

<span id="page-44-1"></span>**[SWS\_CanSM\_00476]** ⌈If for the CAN network a CAN Transceiver is configured (ref.

(ref. to [Figure 7-5\)](#page-41-0) of the CAN network in the state S\_TRCV\_NORMAL with T\_TRCV\_NORMAL\_INDICATED.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

46 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) after the respective request (ref. to [SWS\\_CanSM\\_00476\)](#page-44-1), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) of the

**[SWS\_CanSM\_00557]** ⌈If no CAN Transceiver is configured for the CAN network

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) of the CAN network in

**[SWS\_CanSM\_00479]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

[ECUC\\_CanSM\\_00336\)](#page-93-2) for the supposed transceiver standby indication (ref. to

CANSM\_BSM\_DeinitPnNotSupported (ref. to [Figure 7-5\)](#page-41-0) of the respective network with CANSM\_BSM\_T\_TRCV\_STANDBY\_TIMEOUT.⌋(SRS\_Can\_01142,

[SWS\\_CanSM\\_00478\)](#page-44-2), this condition shall trigger the sub state machine

(ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0), then this shall trigger the sub state machine

T\_TRCV\_STANDBY\_INDICATED.⌋(SRS\_Can\_01142, SRS\_Can\_01145)

**7.2.20.4.16 Trigger: CANSM\_BSM\_T\_TRCV\_STANDBY\_TIMEOUT**

CAN network with T\_TRCV\_STANDBY\_INDICATED.⌋(SRS\_Can\_01142,

SRS\_Can\_01145)

SRS\_Can\_01145)

the state S\_TRCV\_STANDBY with

T\_RESTART\_CC\_TIMEOUT

47 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

CANSM\_BSM\_S\_SILENTCOM\_BOR (ref. to [Figure 7-6\)](#page-46-1) is in the state S\_RESTART\_CC, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [SWS\\_CanSM\\_00638\)](#page-25-5) is different.⌋(SRS\_Can\_01142,

<span id="page-46-1"></span>**Figure 7-6: CANSM\_BSM\_S\_SILENTCOM\_BOR, sub state machine of CANSM\_BSM**

CANSM\_BSM\_S\_FULLCOM CANSM\_BSM\_S\_SILENTCOM\_BOR (ref. to [Figure 7-6\)](#page-46-1) shall invocate Dem\_SetEventStatus (ref. to chapter [8.5.1\)](#page-87-1) with the parameters

EventStatus := DEM\_EVENT\_STATUS\_PRE\_FAILED.⌋(SRS\_BSW\_00422)

[**SWS\_CanSM\_00605**]⌈The effect E\_BUS\_OFF of the sub state machine

EventId := CANSM\_E\_BUS\_OFF (ref. to [ECUC\\_CanSM\\_00070\)](#page-105-0) and

<span id="page-46-0"></span>**7.2.21 Sub state machine: CANSM\_BSM\_S\_SILENTCOM\_BOR**

do / DO\_SET\_CC\_MODE\_STARTED

ExitPoint

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

S\_RESTART\_CC

[G\_RESTART\_CC\_E\_OK]

CANSM\_BSM\_S\_RESTART\_CC\_WAIT

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

stm CANSM\_BSM\_S\_SILENTCOM\_BOR

**7.2.21.1 Effect: E\_BUS\_OFF**

**7.2.21.2 State operation: S\_RESTART\_CC**

<span id="page-46-2"></span>[**SWS\_CanSM\_00604**]⌈As long the sub state machine

SRS\_Can\_01145, SRS\_Can\_01144, SRS\_Can\_01146)

/E\_BUS\_OFF

EntryPoint

48 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**7.2.21.3 G\_RESTART\_CC\_E\_OK**

SRS\_Can\_01144, SRS\_Can\_01146)

SRS\_Can\_01144, SRS\_Can\_01146)

controller is already TX OFF, ref. to CanIf SWS).

**7.2.21.6 Effect: E\_TX\_OFF**

**7.2.21.5 T\_RESTART\_CC\_TIMEOUT**

[**SWS\_CanSM\_00603**]⌈ The guarding condition G\_RESTART\_CC\_OK of the sub state machine CANSM\_BSM\_S\_SILENTCOM\_BOR (ref. to [Figure 7-6\)](#page-46-1) shall be passed, if all

API calls of [SWS\\_CanSM\\_00604](#page-46-2) have returned E\_OK.⌋(SRS\_Can\_01142,

<span id="page-47-0"></span>[**SWS\_CanSM\_00600**]⌈If CanSM module has got all mode indications (ref. to

T\_RESTART\_CC\_INDICATED.⌋(SRS\_Can\_01142, SRS\_Can\_01145,

[SWS\\_CanSM\\_00600\)](#page-47-0), this condition shall trigger the sub state machine

T\_RESTART\_CC\_TIMEOUT.⌋(SRS\_Can\_01142, SRS\_Can\_01145,

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to start the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00604\)](#page-46-2), this shall trigger the sub state CANSM\_BSM\_S\_SILENTCOM\_BOR (ref. to [Figure 7-6\)](#page-46-1) of the CAN network with

[**SWS\_CanSM\_00602**]⌈ After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-93-2) for all supposed controller started mode indications (ref. to

CANSM\_BSM\_S\_SILENTCOM\_BOR (ref. to [Figure 7-6\)](#page-46-1) of the respective network with

The effect E\_TX\_OFF shall do nothing (default PDU mode after restart of CAN

SRS\_Can\_01145, SRS\_Can\_01144, SRS\_Can\_01146)

**7.2.21.4 Trigger: T\_RESTART\_CC\_INDICATED**

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_NORMAL\_WAIT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_NORMAL\_INDICATED

S\_CC\_STOPPED\_WAIT

[G\_CC\_STOPPED\_E\_OK]

S\_CC\_STARTED\_WAIT

[G\_CC\_STARTED\_E\_OK]

T\_CC\_STARTED\_INDICATED

T\_CC\_STARTED\_TIMEOUT

ExitPoint T o

FULLCOM

49 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

T\_CC\_STARTED\_INDICATED

**Figure 7-7: CANSM\_BSM\_S\_PRE\_FULLCOM, sub state machine of CANSM\_BSM**

<span id="page-48-1"></span>**[SWS\_CanSM\_00483]** ⌈If for the CAN network a CAN Transceiver is configured (ref.

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-48-2) is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) the API request CanIf\_SetTrcvMode (ref. to chapter

T\_CC\_STOPPED\_INDICATED

T\_CC\_STOPPED\_INDICATED T\_CC\_STOPPED\_TIMEOUT

<span id="page-48-0"></span>**7.2.22 Sub state machine: CANSM\_BSM\_S\_PRE\_FULLCOM**

S\_TRCV\_NORMAL do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED

S\_CC\_STARTED do / DO\_SET\_CC\_MODE\_STARTED

<span id="page-48-2"></span>**7.2.22.1 State operation to do in: S\_TRCV\_NORMAL**

to [ECUC\\_CanSM\\_00137\)](#page-103-0), then as long the sub state machine

CANTRCV\_TRCVMODE\_NORMAL.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

[8.5.1\)](#page-87-1) with TransceiverMode equal to

stm CANSM\_BSM\_S\_PRE\_FULLCOM

EntryPoint

50 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**7.2.22.2 Guarding condition: G\_TRCV\_NORMAL\_E\_OK**

**7.2.22.3 Trigger: T\_TRCV\_NORMAL\_INDICATED**

<span id="page-49-0"></span>**[SWS\_CanSM\_00485]** ⌈If CanSM module has got the

**7.2.22.4 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

SRS\_Can\_01142)

SRS\_Can\_01142)

SRS\_Can\_01142)

**[SWS\_CanSM\_00484]** ⌈The guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-48-2) shall be passed, if

CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to SWS\_CanSM\_00399) for the configured CAN Transceiver of the CAN network (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) after the respective request (ref. to [SWS\\_CanSM\\_00483\)](#page-48-1), this shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-48-2) of the CAN network with

**[SWS\_CanSM\_00558]** ⌈If no CAN Transceiver is configured for the CAN network

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-48-2) of the CAN network in the state

**[SWS\_CanSM\_00486]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to

[ECUC\\_CanSM\\_00336\)](#page-93-2) for the supposed transceiver normal indication (ref. to

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-48-2) of the respective network with

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-48-2) is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [SWS\\_CanSM\\_00638\)](#page-25-5) is different.⌋(SRS\_Can\_01145,

[SWS\\_CanSM\\_00485\)](#page-49-0), this condition shall trigger the sub state machine

T\_TRCV\_NORMAL\_TIMEOUT.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.22.5 State operation to do in: S\_CC\_STOPPED**

<span id="page-49-1"></span>**[SWS\_CanSM\_00487]** ⌈As long the sub state machine

(ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0), then this shall trigger the sub state machine

S\_TRCV\_NORMAL with T\_TRCV\_NORMAL\_INDICATED.⌋(SRS\_Can\_01145,

the API call of [SWS\\_CanSM\\_00483](#page-48-1) has returned E\_OK.⌋(SRS\_Can\_01145,

T\_TRCV\_NORMAL\_INDICATED.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

51 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**[SWS\_CanSM\_00492]** ⌈The guarding condition G\_CC\_STARTED\_OK of the sub

all API calls of [SWS\\_CanSM\\_00491](#page-50-1) have returned E\_OK.⌋(SRS\_Can\_01145,

state machine CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-48-2) shall be passed, if

**7.2.22.6 Guarding condition: G\_CC\_STOPPED\_OK**

**7.2.22.7 Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.22.8 Trigger: T\_CC\_STOPPED\_TIMEOUT**

SRS\_Can\_01142)

SRS\_Can\_01142)

SRS\_Can\_01142)

**[SWS\_CanSM\_00488]** ⌈The guarding condition G\_CC\_STOPPED\_OK of the sub

all API calls of [SWS\\_CanSM\\_00487](#page-49-1) have returned E\_OK.⌋(SRS\_Can\_01145,

<span id="page-50-0"></span>**[SWS\_CanSM\_00489]** ⌈If CanSM module has got all mode indications (ref. to

T\_CC\_STOPPED\_INDICATED.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

[SWS\\_CanSM\\_00489\)](#page-50-0), this condition shall trigger the sub state machine

T\_CC\_STOPPED\_TIMEOUT.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.22.9 State operation to do in: S\_CC\_STARTED**

<span id="page-50-1"></span>**[SWS\_CanSM\_00491]** ⌈As long the sub state machine

**7.2.22.10 Guarding condition: G\_CC\_STARTED\_OK**

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to stop the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00487\)](#page-49-1), this shall trigger the sub state

machine CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-48-2) of the CAN network with

**[SWS\_CanSM\_00490]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-93-2) for all supposed controller stopped mode indications (ref. to

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-48-2) of the respective network with

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-48-2) is in the state S\_CC\_STARTED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [SWS\\_CanSM\\_00638\)](#page-25-5) is different.⌋(SRS\_Can\_01145,

state machine CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-48-2) shall be passed, if

52 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**7.2.22.11 Trigger: T\_CC\_STARTED\_INDICATED**

**7.2.22.12 Trigger: T\_CC\_STARTED\_TIMEOUT**

<span id="page-51-0"></span>**[SWS\_CanSM\_00493]** ⌈If CanSM module has got all mode indications (ref. to

T\_CC\_STARTED\_INDICATED.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

[SWS\\_CanSM\\_00493\)](#page-51-0), this condition shall trigger the sub state machine

T\_CC\_STARTED\_TIMEOUT.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to start the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00491\)](#page-50-1), this shall trigger the sub state

machine CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-48-2) of the CAN network with

**[SWS\_CanSM\_00494]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-93-2) for all supposed controller started mode indications (ref. to

CANSM\_BSM\_S\_PRE\_FULLCOM (ref. to [Figure 7-7\)](#page-48-2) of the respective network with

S\_NO\_BUS\_OFF

[G\_BUS\_OFF\_PASSIVE] /E\_BUS\_OFF\_PASSIVE

T\_BUS\_OFF /E\_BUS\_OFF

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION

T\_TX\_TIMEOUT\_EXCEPTION

53 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-52-0"></span>**7.2.23 Sub state machine CANSM\_BSM\_S\_FULLCOM**

S\_BUS\_OFF\_CHECK

T\_BUS\_OFF /E\_BUS\_OFF

S\_RESTART\_CC

<span id="page-52-1"></span>**7.2.23.1 Guarding condition: G\_BUS\_OFF\_PASSIVE**

CANSM\_BOR\_TX\_CONFIRMATION\_POLLING is disabled (ref. to

[ECUC\\_CanSM\\_00130\)](#page-101-1).⌋(SRS\_Can\_01145, SRS\_Can\_01142)

CANSM\_BOR\_TX\_CONFIRMATION\_POLLING is enabled (ref. to

**Figure 7-8: CANSM\_BSM\_S\_FULLCOM, sub state machine of CANSM\_BSM**

**[SWS\_CanSM\_00496]** ⌈The guarding condition G\_BUS\_OFF\_PASSIVE of the sub

[ECUC\\_CanSM\\_00339\)](#page-101-0) and the time duration since the effect E\_TX\_ON is greater or

**[SWS\_CanSM\_00497]** ⌈The guarding condition G\_BUS\_OFF\_PASSIVE of the sub

[ECUC\\_CanSM\\_00339\)](#page-101-0) and the API CanIf\_GetTxConfirmationState (ref. to chapter [8.5.1\)](#page-87-1) returns CANIF\_TX\_RX\_NOTIFICATION for all configured CAN

state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) shall be passed, if

state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) shall be passed, if

equal the configuration parameter CANSM\_BOR\_TIME\_TX\_ENSURED (ref. to

ExitPoint TxTimeout

stm CANSM\_BSM\_S\_FULLCOM

[G\_TX\_ON] /E\_TX\_ON

S\_TX\_OFF

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

do / DO\_SET\_CC\_MODE\_STARTED

T\_RESTART\_CC\_TIMEOUT

CANSM\_BSM\_S\_RESTART\_CC\_WAIT

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

[G\_RESTART\_CC\_E\_OK]

AUTOSAR CP R22-11

EntryPoint

T\_CHANGE\_BR\_REQUEST /E\_CHANGE\_BR\_BSWM\_MODE

> ExitPoint CHANGE\_BR

54 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

[**SWS\_CanSM\_00653**]⌈If more than one CAN controller belongs to one CAN network and for one of its controllers a bus-off is indicated with CanSM\_ControllerBusOff,

controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2).⌋(SRS\_Can\_01145,

**[SWS\_CanSM\_00498]** ⌈The effect E\_BUS\_OFF\_PASSIVE of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) shall invocate Dem\_SetEventStatus (ref. to chapter [8.5.1\)](#page-87-1) with the parameters EventId := CANSM\_E\_BUS\_OFF (ref. to

<span id="page-53-0"></span>**[SWS\_CanSM\_00507]** ⌈If no condition is present to deny the CanSM\_SetBaudrate

request (ref. to [SWS\\_CANSM\\_00503\)](#page-78-0), this shall trigger the state machine

CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8](#page-52-1)) and respectively the parent state

machine CANSM\_BSM (ref. to [Figure 7-1](#page-23-1)) with T\_CHANGE\_BR\_REQUEST (causes

either a direct baud rate change if possible via CanIf\_SetBaudrate or the start of

the required asynchronous process to do that⌋(SRS\_Can\_01145, SRS\_Can\_01142)

**[SWS\_CanSM\_00528]** ⌈The effect E\_CHANGE\_BR\_BSWM\_MODE of the sub state

parameters Network := CanSMComMNetworkHandleRef and CurrentState

<span id="page-53-1"></span>**[SWS\_CanSM\_00500]** ⌈The callback function CanSM\_ControllerBusOff (ref. to SWS\_CanSM\_00064) shall trigger the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) for the CAN network with T\_BUS\_OFF, if one of its configured CAN controllers matches to the function parameter ControllerId of the callback

function CanSM\_ControllerBusOff.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

then the CanSM shall stop in context of the effect E\_BUS\_OFF the other CAN contoller(s) of the CAN network, too.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

corresponding CAN network the API BswM\_CanSM\_CurrentState with the

:= CANSM\_BSWM\_CHANGE\_BAUDRATE.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) shall call for the

SRS\_Can\_01142)

**7.2.23.2 Effect: E\_BUS\_OFF\_PASSIVE**

[ECUC\\_CanSM\\_00070\)](#page-105-0) and EventStatus :=

DEM\_EVENT\_STATUS\_PASSED.⌋(SRS\_BSW\_00422)

**7.2.23.3 Trigger: T\_CHANGE\_BR\_REQUEST**

**7.2.23.4 Effect: E\_CHANGE\_BR\_BSWM\_MODE**

**7.2.23.5 Trigger: T\_BUS\_OFF**

55 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to start the CAN controllers of

**7.2.23.6 Effect: E\_BUS\_OFF**

[ECUC\\_CanSM\\_00161\)](#page-102-0) and ComMode :=

[ECUC\\_CanSM\\_00070\)](#page-105-0) and EventStatus :=

DEM\_EVENT\_STATUS\_PRE\_FAILED.⌋(SRS\_BSW\_00422)

**7.2.23.7 State operation to do in: S\_RESTART\_CC**

to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to

**7.2.23.8 Guarding condition: G\_RESTART\_CC\_OK**

**7.2.23.9 Trigger: T\_RESTART\_CC\_INDICATED**

SRS\_Can\_01142)

[SWS\\_CanSM\\_00638\)](#page-25-5) is different.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

**[SWS\_CanSM\_00510]** ⌈The guarding condition G\_RESTART\_CC\_OK of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) shall be passed, if all

API calls of [SWS\\_CanSM\\_00509](#page-54-0) have returned E\_OK.⌋(SRS\_Can\_01145,

<span id="page-54-1"></span>**[SWS\_CanSM\_00511]** ⌈If CanSM module has got all mode indications (ref. to

**[SWS\_CanSM\_00508]** ⌈The effect E\_BUS\_OFF of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) shall call at 1st place for the corresponding CAN network the API BswM\_CanSM\_CurrentState with the

**[SWS\_CanSM\_00521]** ⌈The effect E\_BUS\_OFF of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) shall call at 2nd place for the

COMM\_SILENT\_COMMUNICATION.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

**[SWS\_CanSM\_00522]** ⌈The effect E\_BUS\_OFF of the sub state machine

corresponding CAN network the API ComM\_BusSM\_ModeIndication with the

CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) shall invocate Dem\_SetEventStatus (ref. to chapter [8.5.1\)](#page-87-1) with the parameters EventId := CANSM\_E\_BUS\_OFF (ref. to

<span id="page-54-0"></span>**[SWS\_CanSM\_00509]** ⌈As long the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) is in the state S\_RESTART\_CC, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal

:= CANSM\_BSWM\_BUS\_OFF.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

parameters Channel := CanSMComMNetworkHandleRef (ref. to

parameters Network := CanSMComMNetworkHandleRef and CurrentState

56 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

the CAN network (ref. to [SWS\\_CanSM\\_00509\)](#page-54-0), this shall trigger the sub state

**[SWS\_CanSM\_00512]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-93-2) for all supposed controller started mode indications (ref. to

<span id="page-55-0"></span>**[SWS\_CanSM\_00514]** ⌈If CanSMEnableBusOffDelay is FALSE, then guarding condition G\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) shall be passed after a time duration of CanSMBorTimeL1 (ref. to [ECUC\\_CanSM\\_00128\)](#page-100-0) related to the last T\_BUS\_OFF, if the count of bus-off recovery retries with E\_BUS\_OFF without passing the guarding condition G\_BUS\_OFF\_PASSIVE is lower than CanSMBorCounterL1ToL2 (ref. to

<span id="page-55-1"></span>**[SWS\_CanSM\_00515]** ⌈If CanSMEnableBusOffDelay is FALSE, then the guarding

G\_BUS\_OFF\_PASSIVE is greater than or equal to CanSMBorCounterL1ToL2 (ref.

**[SWS\_CanSM\_00636]** ⌈If CanSMEnableBusOffDelay is TRUE, then the guarding conditions of [SWS\\_CANSM\\_00514](#page-55-0) and [SWS\\_CANSM\\_00515](#page-55-1) shall be passed after the specified time duration in each case plus the additional random delay value,

which shall be requested after the bus-off event with the configured call back function

condition G\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) shall be passed after a time duration of CanSMBorTimeL2 (ref. to [ECUC\\_CanSM\\_00129\)](#page-100-1) related to the last T\_BUS\_OFF, if the count of bus-off recovery retries with E\_BUS\_OFF without passing the guarding condition

CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) of the CAN network with T\_RESTART\_CC\_INDICATED.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

[SWS\\_CanSM\\_00511\)](#page-54-1), this condition shall trigger the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) of the respective network with

T\_RESTART\_CC\_TIMEOUT.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

[ECUC\\_CanSM\\_00131\)](#page-99-2).⌋(SRS\_Can\_01145, SRS\_Can\_01142)

to [ECUC\\_CanSM\\_00131\)](#page-99-2).⌋(SRS\_Can\_01145, SRS\_Can\_01142)

<User\_GetBusOffDelay>.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.23.10 Trigger: T\_RESTART\_CC\_TIMEOUT**

**7.2.23.11 Effect: E\_TX\_OFF**

The effect E\_TX\_OFF shall do nothing.

**7.2.23.12 Guarding condition: G\_TX\_ON**

57 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**7.2.23.13 Effect: E\_TX\_ON**

CANIF\_ONLINE.⌋(SRS\_Can\_01158)

**[SWS\_CanSM\_00516]** ⌈If ECU passive is FALSE (ref. to [SWS\\_CanSM\\_00646\)](#page-65-3),

[Figure 7-8\)](#page-52-1) shall call at 1st place for the configured CAN controllers of the CAN

to [ECUC\\_CanSM\\_00141\)](#page-104-2) and PduModeRequest :=

to [ECUC\\_CanSM\\_00141\)](#page-104-2) and PduModeRequest := CANIF\_TX\_OFFLINE\_ACTIVE.⌋(SRS\_Can\_01158)

**7.2.23.14 Trigger: T\_TX\_TIMEOUT\_EXCEPTION**

(SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.23.15 Notes**

to SWS\_CANSM\_00410) shall trigger the sub state machine

then the effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to

network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API function CanIf\_SetPduMode (ref. to chapter [8.5.1\)](#page-87-1) with the parameters ControllerId := CanSMControllerId (ref.

[**SWS\_CanSM\_00648**] If ECU passive is TRUE (ref. to [SWS\\_CanSM\\_00646\)](#page-65-3), then the effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) shall call at 1st place for the configured CAN controllers of the CAN

network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API function CanIf\_SetPduMode (ref. to chapter [8.5.1\)](#page-87-1) with the parameters ControllerId := CanSMControllerId (ref.

parameters Network := CanSMComMNetworkHandleRef and CurrentState := CANSM\_BSWM\_FULL\_COMMUNICATION.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

CanSMComMNetworkHandleRef (ref. to [ECUC\\_CanSM\\_00161\)](#page-102-0) and ComMode :=

[**SWS\_CanSM\_00584**] ⌈The callback function CanSM\_TxTimeoutException (ref.

CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) with T\_TX\_TIMEOUT\_EXCEPTION.⌋

In the state S\_NO\_BUS\_OFF no state operation is required for the CanSM module.

**[SWS\_CanSM\_00517]** ⌈The effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) shall call at 2nd place for the corresponding CAN network the API BswM\_CanSM\_CurrentState with the

**[SWS\_CanSM\_00518]** ⌈The effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM (ref. to [Figure 7-8\)](#page-52-1) shall call at 3rd place the API

ComM\_BusSM\_ModeIndication with the parameters Channel :=

COMM\_FULL\_COMMUNICATION.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

58 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**7.2.23.16 Sub state machine: CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION**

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

[**SWS\_CanSM\_00576**]⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-93-2) for all supposed controller stopped mode indications (ref. to

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-57-0) of the respective network with T\_CC\_STOPPED\_TIMEOUT.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

[**SWS\_CanSM\_00577**] ⌈ The guarding condition G\_CC\_STOPPED\_E\_OK of the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-57-0) shall

[SWS\\_CanSM\\_00579\)](#page-58-0), this condition shall trigger the sub state machine

be passed, if all API calls of [SWS\\_CanSM\\_00578](#page-58-1) have returned E\_OK.⌋

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED()

stm CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION

ExitPoint TxTimeout

(SRS\_Can\_01145, SRS\_Can\_01142)

<span id="page-57-0"></span>**7.2.23.16.1 Trigger: T\_CC\_STOPPED\_TIMEOUT**

**7.2.23.16.2 Guarding condition: G\_CC\_STOPPED\_E\_OK**

T\_CC\_STARTED\_INDICATED

59 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal

**7.2.23.16.3 State operation: DO\_SET\_CC\_MODE\_STOPPED()**

S\_CC\_STOPPED, the CanSM module shall operate the do action

to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to

of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request

[SWS\\_CanSM\\_00638\)](#page-25-5) is different.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

<span id="page-58-0"></span>[**SWS\_CanSM\_00579**] ⌈If CanSM module has got all mode indications (ref. to

[**SWS\_CanSM\_00580**] ⌈If CanSM module has got all mode indications (ref. to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to stop the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00524\)](#page-61-0), this shall trigger the sub state

machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-57-0) of the CAN network with T\_CC\_STOPPED\_INDICATED.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to start the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00582\)](#page-58-2), this shall trigger the sub state

machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-57-0) of the CAN network with T\_CC\_STARTED\_INDICATED.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

[**SWS\_CanSM\_00581**]⌈ The guarding condition G\_CC\_STARTED\_E\_OK of the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-57-0) shall

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-57-0) is in the state

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to [Figure 7-9\)](#page-57-0) is in the state

DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal

<span id="page-58-1"></span>[**SWS\_CanSM\_00578**] ⌈As long the sub state machine

**7.2.23.16.4 Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.23.16.5 Trigger: T\_CC\_STARTED\_INDICATED**

**7.2.23.16.6 Guarding condition: G\_CC\_STARTED\_E\_OK**

E\_OK.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

be passed, if all API calls of [SWS\\_CanSM\\_00582](#page-58-2) have returned

S\_CC\_STARTED, the CanSM module shall operate the do action

of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request

**7.2.23.16.7 State operation: DO\_SET\_CC\_MODE\_STARTED**

<span id="page-58-2"></span>[**SWS\_CanSM\_00582**] ⌈As long the sub state machine

60 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to

**7.2.23.16.8 ExitPoint: TxTimeout**

CANIF\_ONLINE⌋()

**[SWS\_CanSM\_00655]**⌈ If the sub state machine

[SWS\\_CanSM\\_00638\)](#page-25-5) is different.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION (ref. to Figure 7-9) is triggered with

T\_CC\_STARTED\_INDICATED, the API CanIf\_SetPduMode() shall be called with

S\_CC\_STOPPED\_WAIT

T\_CC\_STARTED\_INDICATED

[G\_NO\_COM\_MODE\_NOT\_REQUESTED]

T\_CC\_STOPPED\_INDICATED /E\_CHANGE\_BAUDRATE

ExitPoint

FULL\_OR\_SILENT\_COM

61 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

CanSM\_SetBaudrate ().⌋(SRS\_Can\_01145, SRS\_Can\_01142)

<span id="page-60-1"></span>**Figure 7-10: CANSM\_BSM\_S\_CHANGE\_BAUDRATE, sub state machine of CANSM\_BSM**

**7.2.24.1 State operation to do on entry: DO\_SET\_BAUDRATE\_DIRECT**

<span id="page-60-2"></span>[**SWS\_CanSM\_00639**]⌈The state operation DO\_SET\_BAUDRATE\_DIRECT (ref. to

[Figure 7-10\)](#page-60-1) shall call the API request CanIf\_SetBaudrate (ref. to chapter [8.5.2\)](#page-88-0) for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141](#page-104-2) with the respective ControllerId parameter. It shall use as BaudRateConfigID parameter the respective function parameter BaudRateConfigID from the call

<span id="page-60-0"></span>**7.2.24 Sub state machine: CANSM\_BSM\_S\_CHANGE\_BAUDRATE**

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED /E\_CHANGE\_BAUDRATE

entry / DO\_SET\_BAUDRATE\_DIRECT

do / DO\_SET\_CC\_MODE\_STARTED

T\_CC\_STARTED\_INDICATED [G\_NO\_COM\_MODE\_REQUESTED]

CANSM\_BSM\_S\_CHANGE\_BAUDRATE\_PROCEED

[G\_CC\_STOPPED\_E\_OK] T\_CC\_STOPPED\_TIMEOUT

[G\_SET\_BAUDRATE\_DIRECT\_NOT\_OK]

CANSM\_BSM\_CHANGE\_BR\_SYNC

S\_CC\_STARTED

S\_CC\_STARTED\_WAIT

[G\_CC\_STARTED\_E\_OK]

T\_CC\_STARTED\_INDICATED [G\_NO\_COM\_MODE\_REQUESTED]

T\_CC\_STARTED\_TIMEOUT

T\_CC\_STARTED\_INDICATED [G\_NO\_COM\_MODE\_NOT\_REQUESTED]

stm CANSM\_BSM\_S\_CHANGE\_BAUDRATE

[G\_SET\_BAUDRATE\_DIRECT\_OK G\_NO\_COM\_MODE\_REQUESTED]

> ExitPoint NO\_COM

EntryPoint

AUTOSAR CP R22-11

[G\_SET\_BAUDRATE\_DIRECT\_OK G\_NO\_COM\_MODE\_NOT\_REQUESTED]

62 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**7.2.24.2 Guarding condition: G\_SET\_BAUDRATE\_DIRECT\_OK**

[SWS\_CanSM\_00642]⌈If any of the CanIf\_SetBaudrate (ref. to

[Figure 7-10](#page-60-1)) shall be passed.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-60-1) is in the state

[SWS\\_CanSM\\_00638\)](#page-25-5) is different.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

S\_CC\_STOPPED, the CanSM module shall operate the do action

to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to

**7.2.24.5 Guarding condition: G\_CC\_STOPPED\_OK**

passed, if all API calls of [SWS\\_CanSM\\_00524](#page-61-0) have returned

E\_OK.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.24.6 Trigger: T\_CC\_STOPPED\_INDICATED**

of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request

**7.2.24.4 State operation to do in: S\_CC\_STOPPED**

<span id="page-61-0"></span>**[SWS\_CanSM\_00524]** ⌈As long the sub state machine

shall be passed.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

[**SWS\_CanSM\_00641**]⌈If all CanIf\_SetBaudrate (ref. to [SWS\\_CanSM\\_00639\)](#page-60-2)

**7.2.24.3 Guarding conditions: G\_SET\_BAUDRATE\_DIRECT\_NOT\_OK**

[SWS\\_CanSM\\_00639\)](#page-60-2) requests did return with E\_NOT\_OK, the guarding condition

G\_SET\_BAUDRATE\_NOT\_OK of the state CANSM\_BSM\_CHANGE\_BR\_SYNC (ref. to

DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal

**[SWS\_CanSM\_00525]** ⌈The guarding condition G\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-60-1) shall be

<span id="page-61-1"></span>**[SWS\_CanSM\_00526]** ⌈If CanSM module has got all mode indications (ref. to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to stop the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00524\)](#page-61-0), this shall trigger the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-60-1) of the CAN

network with T\_CC\_STOPPED\_INDICATED.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

requests returned with E\_OK, the guarding condition G\_SET\_BAUDRATE\_DIRECT\_OK

63 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**7.2.24.7 Trigger: T\_CC\_STOPPED\_TIMEOUT**

**7.2.24.8 Effect: E\_CHANGE\_BAUDRATE**

[ECUC\\_CanSM\\_00161\)](#page-102-0) and ComMode :=

()⌋(SRS\_Can\_01145, SRS\_Can\_01142)

**[SWS\_CanSM\_00527]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-93-2) for all supposed controller stopped mode indications (ref. to

CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-60-1) of the respective network

**[SWS\_CanSM\_00529]** ⌈The effect E\_CHANGE\_BAUDRATE of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-60-1) shall call at 1st place for the corresponding CAN network the API ComM\_BusSM\_ModeIndication with the

**[SWS\_CanSM\_00531]** ⌈The effect E\_CHANGE\_BAUDRATE of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-60-1) shall call at 2nd place for all configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request CanIf\_SetBaudrate (ref. to chapter [8.5.2\)](#page-88-0) with the respective ControllerId parameter and shall use as BaudRateConfigID parameter the

[SWS\\_CanSM\\_00526\)](#page-61-1), this condition shall trigger the sub state machine

with T\_CC\_STOPPED\_TIMEOUT.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

parameters Channel := CanSMComMNetworkHandleRef (ref. to

COMM\_NO\_COMMUNICATION.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

remembered BaudRateConfigID from the call CanSM\_SetBaudrate

CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-60-1) is in the state

[SWS\\_CanSM\\_00638\)](#page-25-5) is different.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers

CanIf\_SetControllerMode (ref. to chapter [8.5.1\)](#page-87-1) with ControllerMode equal

**[SWS\_CanSM\_00533]** ⌈The guarding condition G\_CC\_STARTED\_OK of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-60-1) shall be

S\_CC\_STARTED, the CanSM module shall operate the do action

to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to

**7.2.24.10 Guarding condition: G\_CC\_STARTED\_OK**

passed, if all API calls of [SWS\\_CanSM\\_00532](#page-62-0) have returned

E\_OK.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) the API request

**7.2.24.9 State operation to do in: S\_CC\_STARTED**

<span id="page-62-0"></span>**[SWS\_CanSM\_00532]** ⌈As long the sub state machine

64 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**7.2.24.11 Trigger: T\_CC\_STARTED\_INDICATED**

**7.2.24.12 Trigger: T\_CC\_STARTED\_TIMEOUT**

(ref. to [Figure 7-10\)](#page-60-1) shall pass the guarding condition

(ref. to [Figure 7-10\)](#page-60-1) shall pass the guarding condition

ComM\_Mode equal to COMM\_SILENT\_COMMUNICATION or

<span id="page-63-2"></span>**[SWS\_CanSM\_00534]** ⌈If CanSM module has got all mode indications (ref. to

SWS\_CanSM\_00396) for the configured CAN controllers of the CAN network (ref. to [ECUC\\_CanSM\\_00141\)](#page-104-2) after the respective requests to start the CAN controllers of the CAN network (ref. to [SWS\\_CanSM\\_00532\)](#page-62-0), this shall trigger the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-60-1) of the CAN

network with T\_CC\_STARTED\_INDICATED.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

**[SWS\_CanSM\_00535]** ⌈After a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [ECUC\\_CanSM\\_00336\)](#page-93-2) for all supposed controller started mode indications (ref.

CANSM\_BSM\_S\_CHANGE\_BAUDRATE (ref. to [Figure 7-10\)](#page-60-1) of the respective network

<span id="page-63-0"></span>**[SWS\_CanSM\_00542]** ⌈The sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE

G\_NO\_COM\_MODE\_REQUESTED, if the latest accepted communication mode request with CanSM\_RequestComMode (ref. to [SWS\\_CanSM\\_00635\)](#page-25-4) for the respective network handle of the state machine has been with the parameter ComM\_Mode equal

<span id="page-63-1"></span>**[SWS\_CanSM\_00543]** ⌈The sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE

G\_NO\_COM\_MODE\_NOT\_REQUESTED, if the latest accepted communication mode request with CanSM\_RequestComMode (ref. to [SWS\\_CanSM\\_00635\)](#page-25-4) for the respective network handle of the state machine has been with the parameter

t[oSWS\\_CanSM\\_00534\)](#page-63-2), this condition shall trigger the sub state machine

with T\_CC\_STARTED\_TIMEOUT.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.24.13 Guarding condition: G\_NO\_COM\_MODE\_REQUESTED**

to COMM\_NO\_COMMUNICATION.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

<span id="page-63-3"></span>COMM\_FULL\_COMMUNICATION.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

**7.2.24.14 Guarding condition: G\_NO\_COM\_MODE\_NOT\_REQUESTED**

POINTER 0x02

NETWORK\_HANDLE 0x03

CONTROLLER 0x04

TRANSCEIVER 0x05

COM 0x0B

CANSM\_E\_NOT\_IN\_NO\_

CANSM\_E\_MODE\_REQUEST\_ TIMEOUT 0x0A

65 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

*Type of error Related error code Error* 

<span id="page-64-0"></span>**7.3 Error classification**

may occur in BSW modules.

**7.3.1 Development Errors**

**[SWS\_CanSM\_00654]**⌈

<span id="page-64-1"></span>the respective subsections below.

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types, which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error* 

API service used without module initialization CANSM\_E\_UNINIT 0x01

API service called with wrong pointer CANSM\_E\_PARAM\_

API service called with wrong parameter CANSM\_E\_INVALID\_

API service called with wrong parameter CANSM\_E\_PARAM\_

API service called with wrong parameter CANSM\_E\_PARAM\_

DeInit API service called when not all CAN networks are

Mode request for a network failed more often than

in state CANSM\_NO\_COMMUNICATION

<span id="page-64-2"></span>⌋(SRS\_BSW\_00337)

**7.3.2 Runtime Errors**

**[SWS\_CanSM\_00664]**⌈

allowed by configuration

<span id="page-64-3"></span>⌋(SRS\_BSW\_00466)

**7.3.3 Transient Faults**

There are no transient faults.

AUTOSAR CP R22-11

*value*

*value*

66 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

modes of the configured CAN controllers, which are CANIF\_TX\_OFFLINE\_ACTIVE

[**SWS\_CanSM\_00650**]⌈ If CanSM\_SetEcuPassive called with CanSM\_Passive=false;

(ref. to chapter 8: SWS\_CanSM\_00644), then the CanSM shall change all PDU

<span id="page-65-0"></span>**7.3.4 Production Errors**

<span id="page-65-1"></span>There are no production errors.

**7.3.5.1 CANSM\_E\_BUS\_OFF**

[SWS\_CanSM\_00666]⌈

*Detection Criteria:*

*Time Required:*

(SRS\_Can\_01158)

<span id="page-65-2"></span>⌋()

*Secondary Parameters:* None

*Monitor Frequency* Continuous *MIL illumniation:* Assigned by DEM

**7.4 ECU online active / passive mode**

**7.3.5 Extended Production Errors**

*Short Description:* Bus-off detection

*Recommended DTC:* Assigned by DEM

*Error Name:* CANSM\_E\_BUS\_OFF (ref. t[o ECUC\\_CanSM\\_00070\)](#page-105-0)

*Long Description:* The bus-off recovery state machine of a CAN network has detected a

certain amount of sequential bus-offs without successful recovery

(T\_BUS\_OFF/E\_BUS\_OFF),

Pass After successful transmission of a CAN frame

PRE\_FAILED immediately (in error interrupt context), FAILED depending on debounce configuration of DEM

<span id="page-65-3"></span>[**SWS\_CanSM\_00646**]⌈ The CanSM state manager shall store the state of the

CanSM\_Passive=true then the CanSM shall change all PDU modes of the configured

chapter [8.5.1\)](#page-87-1) with the parameters ControllerId := CanSMControllerId (ref.

CANIF\_TX\_OFFLINE\_ACTIVE by calling the API CanIf\_SetPduMode (ref. to

requested ECU passive mode (ref. to chapter 8: SWS\_CanSM\_00644).⌋

[**SWS\_CanSM\_00649**]⌈ When CanSM\_SetEcuPassive is called with

CAN controllers, which are CANIF\_ONLINE at the moment to

to [ECUC\\_CanSM\\_00141\)](#page-104-2) and PduModeRequest := CANIF\_TX\_OFFLINE\_ACTIVE.⌋(SRS\_Can\_01158)

Fail PRE\_FAILED when CanSM\_ControllerBusOff is called

debouncing to be defined by OEM in DEM

(G\_BUS\_OFF\_PASSIVE/E\_BUS\_OFF\_PASSIVE)

67 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

at the moment to CANIF\_ONLINE by calling the API CanIf\_SetPduMode (ref. to chapter [8.5.1\)](#page-87-1) with the parameters ControllerId := CanSMControllerId (ref.

**[SWS\_CanSM\_00656]**⌈ If the CanSM needs informations about the actual PduMode,

the CanSM shall call the API CanIf\_GetPduMode to get the current Pdu Mode of the

The CanSM shall cover the software module design requirements of the SRS

to [ECUC\\_CanSM\\_00141\)](#page-104-2) and PduModeRequest := CANIF\_ONLINE.⌋

(SRS\_Can\_01158)

General [\[3\].](#page-10-5)

<span id="page-66-0"></span>CanIf.⌋( SRS\_Can\_01158)

**7.5 Non-functional design rules**

68 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

*Type* --

*Comment* --

configuration data, which is necessary for initialization.

This type defines a data structure for the post build parameters of the CanSM. At initialization the CanSM gets a pointer to a structure of this type to get access to its

<span id="page-67-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

Can Can\_GeneralTypes.h Can\_ControllerStateType

CanTrcv Can\_GeneralTypes.h CanTrcv\_TrcvModeType

ComM Rte\_ComM\_Type.h ComM\_ModeType

ComStack\_Types ComStack\_Types.h NetworkHandleType

<span id="page-67-3"></span>The following tables contain the type definitions of the CanSM module.

CanIf.h CanIf\_NotifStatusType

CanIf.h CanIf\_PduModeType

Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types.h Std\_ReturnType

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-67-1"></span>**8.1 Imported types**

**[SWS\_CanSM\_00243]**⌈

**8.2 Type definitions**

**8.2.1 CanSM\_ConfigType**

*Name* CanSM\_ConfigType

--

**[SWS\_CanSM\_00597]**⌈

*Kind* Structure

*Available* CanSM.h

*Elements*

*Description*

CanIf

Dem

Std

<span id="page-67-2"></span>⌋()

CANSM\_BSWM\_NO\_COMMUNICATION -- --

CANSM\_BSWM\_SILENT\_COMMUNICATION -- --

CANSM\_BSWM\_FULL\_COMMUNICATION -- --

CANSM\_BSWM\_BUS\_OFF -- --

CANSM\_BSWM\_CHANGE\_BAUDRATE -- --

*Description* Can specific communication modes / states notified to the BswM module

69 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

*via*

*Range*

<span id="page-68-0"></span>⌋(SRS\_BSW\_00400, SRS\_BSW\_00438)

**8.2.2 CanSM\_BswMCurrentStateType**

*Name* CanSM\_BswMCurrentStateType

**[SWS\_CanSM\_00598]**⌈

*Kind* Enumeration

*Available via* CanSM.h

⌋(SRS\_ModeMgm\_09251)

70 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-69-0"></span>**8.3 Function definitions**

**8.3.1 CanSM\_Init**

*Syntax*

**[SWS\_CanSM\_00023]**⌈

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* CanSM.h

**8.3.2 CanSM\_DeInit**

**[SWS\_CanSM\_91001]**⌈

*Syntax*

*Service Name* CanSM\_DeInit

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x14

*Parameters (in)* None

*Parameters (inout)* None

*Service Name* CanSM\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

void CanSM\_Init (

*Description* This service initializes the CanSM module

<span id="page-69-1"></span>The following sections specify the provided API functions of the CanSM module.

const CanSM\_ConfigType\* ConfigPtr

*Parameters (in)* ConfigPtr Pointer to init structure for the post build parameters of the CanSM

<span id="page-69-2"></span>⌋(SRS\_BSW\_00405, SRS\_BSW\_00101, SRS\_BSW\_00406, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00404, SRS\_BSW\_00400, SRS\_BSW\_00438)

void CanSM\_DeInit (

void

)

71 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

*Description* This service shall change the communication mode of a CAN network to the

network Handle of destined communication network for request

E\_NOT\_OK: Service denied

*Parameters (out)* None

*Return value* None

*Available via* CanSM.h

[SWS\_BSW\_00233].

⌋(SRS\_Can\_01164, SRS\_BSW\_00336)

the sate CANSM\_NO\_COMMUNICATION.

<span id="page-70-0"></span>**8.3.3 CanSM\_RequestComMode**

*Service Name* CanSM\_RequestComMode

)

**[SWS\_CanSM\_00062]**⌈

*Service ID [hex]* 0x02

*(inout)* None

*Parameters (out)* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Asynchronous

*Syntax*

*Description* This service de-initializes the CanSM module.

[SWS\_BSW\_00152], [SWS\_BSW\_00072], [SWS\_BSW\_00232],

enabled: The function CanSM\_DeInit shall raise the error

CANSM\_NO\_COMMUNICATION. ⌋(SRS\_BSW\_00369)

*Reentrancy* Reentrant (only for different network handles)

*Return value* Std\_ReturnType E\_OK: Service accepted

requested one.

CANSM\_E\_NOT\_IN\_NO\_COM if not all CAN networks are in state

Note: General behavior and constraints on de-initialization functions are specified by

Caveat: Caller of the CanSM\_DeInit function has to ensure all CAN networks are in

[SWS\_CanSM\_00660]⌈ If development error detection for the CanSM module is

Std\_ReturnType CanSM\_RequestComMode (

ComM\_Mode Requested communication mode

NetworkHandleType network, ComM\_ModeType ComM\_Mode

72 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

*Available via* CanSM.h

⌋(SRS\_Can\_01145, SRS\_Can\_01142)

the configuration of the CanSM module (ref. to

in the configuration of the CanSM module (ref. to

[ECUC\\_CanSM\\_00161\)](#page-102-0).⌋(SRS\_Can\_01145, SRS\_Can\_01142)

[ECUC\\_CanSM\\_00161\)](#page-102-0).⌋(SRS\_Can\_01145, SRS\_Can\_01142)

[SWS\\_CanSM\\_00430\)](#page-28-5).⌋(SRS\_Can\_01145, SRS\_Can\_01142)

[SWS\\_CanSM\\_00635\)](#page-25-4).⌋(SRS\_Can\_01145, SRS\_Can\_01142)

*Syntax* Std\_ReturnType CanSM\_GetCurrentComMode (

function Det\_ReportError with ErrorId parameter

the request.⌋(SRS\_Can\_01145, SRS\_Can\_01142)

Det\_ReportError with ErrorId parameter

CANSM\_E\_UNINIT.⌋(SRS\_BSW\_00406)

<span id="page-71-0"></span>**8.3.4 CanSM\_GetCurrentComMode**

*Service Name* CanSM\_GetCurrentComMode

**[SWS\_CanSM\_00063]**⌈

**[SWS\_CanSM\_00555]** ⌈The CanSM module shall deny the API request

not finished yet after the CanSM\_Init request (ref. to [SWS\\_CanSM\\_00423,](#page-25-6)

**[SWS\_CanSM\_00183]** ⌈The function CanSM\_RequestComMode shall call the

<span id="page-71-1"></span>**[SWS\_CanSM\_00182]** ⌈If the function CanSM\_RequestComMode accepts the request, the request shall be considered by the CanSM state machine (ref. to

**[SWS\_CanSM\_00184]** ⌈If the CanSM module is not initialized, when the function

CanSM\_RequestComMode is called, then this function shall call the function

CANSM\_E\_INVALID\_NETWORK\_HANDLE, if it does not accept the network handle of

Remark: Please refer to [\[10\]](#page-10-3) for a detailed description of the communication modes.

**[SWS\_CanSM\_00369]** ⌈The function CanSM\_RequestComMode shall accept its request, if the NetworkHandle parameter of the request is a handle contained in

**[SWS\_CanSM\_00370]** ⌈The function CanSM\_RequestComMode shall deny its

request, if the NetworkHandle parameter of the request is not a handle contained

CanSM\_RequestComMode, if the initial transition for the requested CAN network is

73 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**[SWS\_CanSM\_00186]** ⌈The function CanSM\_GetCurrentComMode shall put out

NetworkHandleType network, ComM\_ModeType\* ComM\_ModePtr

put out

*Parameters (in)* network Network handle, whose current communication mode shall be

E\_OK: Service accepted E\_NOT\_OK: Service denied

*Description* This service shall put out the current communication mode of a CAN network.

<span id="page-72-0"></span>**[SWS\_CanSM\_00282]** ⌈The CanSM module shall return E\_NOT\_OK for the API

**[SWS\_CanSM\_00371]** ⌈The function CanSM\_GetCurrentComMode shall accept its request, if the NetworkHandle parameter of the request is a handle contained in

**[SWS\_CanSM\_00372]** ⌈The function CanSM\_GetCurrentComMode shall deny its request, if the NetworkHandle parameter of the request is not a handle contained

**[SWS\_CanSM\_00187]** ⌈The function CanSM\_GetCurrentComMode shall call the

CANSM\_E\_INVALID\_NETWORK\_HANDLE, if it does not accept the network handle of

request CanSM\_GetCurrentComMode until the call of the provided API

CanSM\_Init (ref. to SWS\_CANSM\_00023).⌋(SRS\_Can\_01142)

Ptr Pointer, where to put out the current communication mode

)

*Service ID [hex]* 0x03

*(inout)* None

*Parameters (out)* ComM\_Mode

*Return value* Std\_Return-

*Available via* CanSM.h

⌋(SRS\_ModeMgm\_09084)

Type

the configuration of the CanSM module (ref. to [ECUC\\_CanSM\\_00161\)](#page-102-0).⌋(SRS\_Can\_01142)

in the configuration of the CanSM module (ref. to

function Det\_ReportError with ErrorId parameter

the current communication mode for the network handle (ref. to

[ECUC\\_CanSM\\_00161\)](#page-102-0).⌋(SRS\_Can\_01142)

the request.⌋(SRS\_Can\_01142)

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

74 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

*Description* This function shall be called by EcuM when a wakeup source shall be started.

[SWS\_CanSM\_00611]⌈ The API function CanSM\_StartWakeupSource shall return

E\_NOT\_OK, if the CanSM module is not initialized yet with CanSM\_Init (ref. to

[SWS\\_CanSM\\_00266\)](#page-24-0) to the designated pointer of type ComM\_ModeType, if it

[SWS\\_CANSM\\_00282\)](#page-72-0), when the function CanSM\_GetCurrentComMode is called, then this function shall call the function Det\_ReportError with ErrorId parameter

**[SWS\_CanSM\_00360]** ⌈The function CanSM\_GetCurrentComMode shall report the development error CANSM\_E\_PARAM\_POINTER to the DET, if the user of this function

Std\_ReturnType CanSM\_StartWakeupSource (

E\_NOT\_OK: Request denied

**[SWS\_CanSM\_00188]** ⌈If the CanSM module is not initialized (ref. to

hands over a NULL-pointer as ComM\_ModePtr.⌋(SRS\_Can\_01142)

NetworkHandleType network

*Parameters (in)* network Affected CAN network

*Return value* Std\_ReturnType E\_OK: Request accepted

accepts the request.⌋(SRS\_Can\_01142)

CANSM\_E\_UNINIT.⌋(SRS\_Can\_01142)

<span id="page-73-0"></span>**8.3.5 CanSM\_StartWakeupSource**

*Service Name* CanSM\_StartWakeupSource

)

**[SWS\_CanSM\_00609]**⌈

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Parameters (out)* None

*Available via* CanSM.h

SWS\_CANSM\_00023).⌋(SRS\_Can\_01145)

⌋(SRS\_Can\_01145)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

75 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

[**SWS\_CanSM\_00617**]⌈ The function CanSM\_StartWakeupSource shall call the

function Det\_ReportError with ErrorId parameter CANSM\_E\_UNINIT, if the

[**SWS\_CanSM\_00612**]⌈ The function CanSM\_StartWakeupSource shall return

E\_NOT\_OK, if the CanSM module is initialized and the network parameter of the

request is not a handle contained in the configuration of the CanSM module (ref. to

[**SWS\_CanSM\_00613**]⌈ The function CanSM\_StartWakeupSource shall call the

CANSM\_E\_INVALID\_NETWORK\_HANDLE, if the CanSM module is initialized and the

<span id="page-74-1"></span>[**SWS\_CanSM\_00616**]⌈ The function CanSM\_StartWakeupSource shall return

E\_OK and it shall be considered as trigger (ref. to [SWS\\_CanSM\\_00607\)](#page-26-6) for the state

machine of the related network, if the CanSM module is initialized and the requested

handle is valid concerning the CanSM configuration (ref. to [ECUC\\_CanSM\\_00161](#page-102-0)).⌋

Std\_ReturnType CanSM\_StopWakeupSource (

NetworkHandleType network

*Parameters (in)* network Affected CAN network

*Return value* Std\_ReturnType E\_OK: Request accepted

requested handle is invalid concerning the CanSM configuration (ref. to

⌋(SRS\_Can\_01145)

<span id="page-74-0"></span>(SRS\_Can\_01145)

**[SWS\_CanSM\_00610]**⌈

*Service ID [hex]* 0x12

*Parameters (inout)* None

*Parameters (out)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

[ECUC\\_CanSM\\_00161](#page-102-0)).⌋(SRS\_Can\_01145)

[ECUC\\_CanSM\\_00161](#page-102-0)).⌋(SRS\_Can\_01145)

**8.3.6 CanSM\_StopWakeupSource**

*Service Name* CanSM\_StopWakeupSource

)

function Det\_ReportError with ErrorId parameter

CanSM module is not initialized yet with CanSM\_Init (ref. to SWS\_CANSM\_00023).

E\_NOT\_OK: Request denied

*Description* This function shall be called by EcuM when a wakeup source shall be stopped.

[**SWS\_CanSM\_00618**]⌈ The API function CanSM\_StopWakeupSource shall return

E\_NOT\_OK, if the CanSM module is not initialized yet with CanSM\_Init (ref. to

[**SWS\_CanSM\_00619**]⌈ The function CanSM\_StopWakeupSource shall call the

function Det\_ReportError with ErrorId parameter CANSM\_E\_UNINIT, if the

[**SWS\_CanSM\_00620**]⌈ The function CanSM\_StopWakeupSource shall return

E\_NOT\_OK, if the CanSM module is initialized and the network parameter of the

request is not a handle contained in the configuration of the CanSM module (ref. to

[**SWS\_CanSM\_00621**]⌈ The function CanSM\_StopWakeupSource shall call the

CANSM\_E\_INVALID\_NETWORK\_HANDLE, if the CanSM module is initialized and the

<span id="page-75-0"></span>[**SWS\_CanSM\_00622**]⌈ The function CanSM\_StopWakeupSource shall return E\_OK

machine of the related network, if the CanSM module is initialized and the requested

handle is valid concerning the CanSM configuration (ref. to [ECUC\\_CanSM\\_00161](#page-102-0)).⌋

and it shall be considered as trigger (ref. to [SWS\\_CanSM\\_00608\)](#page-26-7) for the state

requested handle is invalid concerning the CanSM configuration (ref. to

CanSM module is not initialized yet with CanSM\_Init (ref. to SWS\_CANSM\_00023).

*Available via* CanSM.h

SWS\_CANSM\_00023).⌋(SRS\_Can\_01145)

[ECUC\\_CanSM\\_00161](#page-102-0)).⌋(SRS\_Can\_01145)

[ECUC\\_CanSM\\_00161](#page-102-0)).⌋(SRS\_Can\_01145)

function Det\_ReportError with ErrorId parameter

⌋(SRS\_Can\_01145)

⌋(SRS\_Can\_01145)

(SRS\_Can\_01145)

76 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

77 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-76-0"></span>**8.3.7 Optional**

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

**8.3.7.1 CanSM\_GetVersionInfo**

)

*Service Name* CanSM\_GetVersionInfo

void CanSM\_GetVersionInfo (

Std\_VersionInfoType\* VersionInfo

*(out)* VersionInfo Pointer to where to store the version information of this module.

*Description* This service puts out the version information of this module (module ID, vendor ID,

vendor specific version numbers related to BSW00407)

**[SWS\_CanSM\_00374]** ⌈The function CanSM\_GetVersionInfo shall report the

Std\_ReturnType CanSM\_SetBaudrate ( NetworkHandleType Network, uint16 BaudRateConfigID

development error CANSM\_E\_PARAM\_POINTER to the DET, if the user of this function hands over a NULL-pointer as VersionInfo.⌋(SRS\_BSW\_00407, SRS\_BSW\_00003)

**[SWS\_CanSM\_00024]**⌈

*[hex]* 0x01

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(in)* None

*(inout)* None

*Return value* None

*Available via* CanSM.h

**8.3.7.2 CanSM\_SetBaudrate**

*Name* CanSM\_SetBaudrate

)

*Sync/Async* Synchronous

**[SWS\_CanSM\_00561]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x0d

⌋(SRS\_BSW\_00407, SRS\_BSW\_00003)

78 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

*Reentrancy* Reentrant for different Networks. Non reentrant for the same Network.

change

started

baud rate modifications the controllers might have to reset.

**[SWS\_CanSM\_00569]** ⌈The CanSM module shall provide the API function CanSM\_SetBaudrate, if the CANSM\_SET\_BAUDRATE\_API parameter (ref. to [ECUC\\_CanSM\\_00343\)](#page-97-0) is configured with the value TRUE. ⌋(SRS\_Can\_01142)

**[SWS\_CanSM\_00570]** The CanSM module shall not provide the API function CanSM\_SetBaudrate, if the CANSM\_SET\_BAUDRATE\_API parameter (ref. to [ECUC\\_CanSM\\_00343\)](#page-97-0) is configured with the value FALSE. ⌋(SRS\_Can\_01142)

<span id="page-77-0"></span>**[SWS\_CanSM\_00502]** ⌈The CanSM module shall deny the CanSM\_SetBaudrate API request, if the NetworkHandle parameter does not match to the configured

Network handles of the CanSM module (ref. to [ECUC\\_CanSM\\_00161\)](#page-102-0).⌋(SRS\_Can\_01142)

BaudRateConfigID)

Network Handle of the addressed CAN network for the baud rate

BaudRateConfigID references a baud rate configuration by ID (see CanController

E\_NOT\_OK: Service request not accepted

This service shall start an asynchronous process to change the baud rate for the configured CAN controllers of a certain CAN network. Depending on necessary

E\_OK: Service request accepted, setting of (new) baud rate

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*Available via* CanSM.h

⌋(SRS\_Can\_01142)

*(in)*

79 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

set all CanSM channels back to non-passive

TRUE: set all CanSM channels to passive, i.e. receive only FALSE:

**[SWS\_CanSM\_00504]** ⌈The function CanSM\_SetBaudrate shall call the function

CANSM\_E\_INVALID\_NETWORK\_HANDLE (ref. to chapter [7.3\)](#page-63-3), if it does not accept

<span id="page-78-1"></span>**[SWS\_CanSM\_00505]** ⌈The function CanSM\_SetBaudrate shall deny its request, if

<span id="page-78-2"></span>**[SWS\_CanSM\_00530]** ⌈The CanSM module shall deny the CanSM\_SetBaudrate

**[SWS\_CanSM\_00506]** ⌈If the function CanSM\_SetBaudrate is called and the

Det\_ReportError with ErrorId parameter CANSM\_E\_UNINIT (ref. to chapter

<span id="page-78-0"></span>**[SWS\_CanSM\_00503]** ⌈IIf no condition is present to deny the CanSM\_SetBaudrate

[SWS\\_CANSM\\_00530,](#page-78-2) then the CanSM module shall return E\_OK and operate the

Det\_ReportError with ErrorId parameter

the network handle of the request.⌋(SRS\_Can\_01142)

COMM\_FULL\_COMMUNICATION.⌋(SRS\_Can\_01142)

[7.3\)](#page-63-3).⌋(SRS\_Can\_01142)

the requested CAN network is not in the communication mode

API request, if the CanSM module is not initialized.⌋(SRS\_Can\_01142)

CanSM module is not initialized, then this function shall call the function

request according to [SWS\\_CANSM\\_00502](#page-77-0) and [SWS\\_CANSM\\_00505,](#page-78-1)

Std\_ReturnType CanSM\_SetEcuPassive (

process for the requested baud rate change as specified with

boolean CanSM\_Passive

[SWS\\_CANSM\\_00507.](#page-53-0)⌋(SRS\_Can\_01142)

**8.3.7.3 CanSM\_SetEcuPassive**

*Service Name* CanSM\_SetEcuPassive

)

**[SWS\_CanSM\_00644]**⌈

*[hex]* 0x13

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Passive

*Return value* Std\_Return- E\_OK: Request accepted

*Parameters (in)* CanSM\_

*(inout)* None

*(out)* None

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

80 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

Type E\_NOT\_OK: Request not accepted

[**SWS\_CanSM\_00645**]⌈The CanSM module shall provide the API function

mode.

*Available via* CanSM.h

⌋(SRS\_Can\_01158)

*Description* This function can be used to set all CanSM channels of the ECU to a receive only

CanSM\_SetEcuPassive, if the CanSMTxOfflineActiveSupport parameter (ref.

to [ECUC\\_CanSM\\_00349\)](#page-98-0) is configured with the value TRUE.⌋(SRS\_Can\_01158)

81 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-80-0"></span>**8.3.8 Call-back notifications**

**8.3.9 CanSM\_ControllerBusOff**

*Service Name* CanSM\_ControllerBusOff

)

**[SWS\_CanSM\_00064]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

SRS\_BSW\_00333)

*Available via* CanSM\_CanIf.h

⌋(SRS\_BSW\_00359, SRS\_BSW\_00333)

*[hex]* 0x04

*Sync/Async* Synchronous

<span id="page-80-1"></span>This is a list of functions provided for other modules.

void CanSM\_ControllerBusOff (

handling for the impacted CAN network.

parameter CANSM\_E\_PARAM\_CONTROLLER.⌋(SRS\_BSW\_00359,

CanSM\_ControllerBusOff is called, then the function

*(in)* ControllerId CAN controller, which detected a bus-off event

**[SWS\_CanSM\_00189]** ⌈If the function CanSM\_ControllerBusOff gets a

Controller, which is not configured as CanSMControllerId in the configuration of the CanSM module, it shall call the function Det\_ReportError with ErrorId

**[SWS\_CanSM\_00190]** ⌈If the CanSM module is not initialized, when the function

ErrorId parameter CANSM\_E\_UNINIT.⌋(SRS\_BSW\_00359, SRS\_BSW\_00333)

CanSM\_ControllerBusOff shall call the function Det\_ReportError with

This callback function notifies the CanSM about a bus-off event on a certain CAN controller, which needs to be considered with the specified bus-off recovery

uint8 ControllerId

*Reentrancy* Reentrant (only for different CanControllers)

82 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**[SWS\_CanSM\_00398]** ⌈If the CanSM module is not initialized, when the function

**[SWS\_CanSM\_00397]** ⌈If the function CanSM\_ControllerModeIndication gets

configuration of the CanSM module, it shall call the function Det\_ReportError with

a ControllerId, which is not configured as CanSMControllerId in the

ErrorId parameter CANSM\_E\_PARAM\_CONTROLLER.⌋(SRS\_Can\_01145)

CanSM\_ControllerModeIndication is called, then the function

**[SWS\_CanSM\_00235]** ⌈If the CanSM module is initialized and the input parameter

CanSMControllerId, this bus-off event shall be considered by the CAN Network

Controller is one of the CAN controllers configured with the parameter

1.) The call context is either on interrupt level (interrupt mode) or on task level

void CanSM\_ControllerModeIndication (

Can\_ControllerStateType ControllerMode

ControllerId CAN controller, whose mode has changed

ControllerMode Notified CAN controller mode

*Description* This callback shall notify the CanSM module about a CAN controller mode

state machine (ref. to [SWS\\_CanSM\\_00500\)](#page-53-1).⌋(SRS\_BSW\_00359,

<span id="page-81-0"></span>2.) Reentrancy is necessary for multiple CAN controller usage.

uint8 ControllerId,

*Reentrancy* Reentrant (only for different CAN controllers)

**8.3.10 CanSM\_ControllerModeIndication**

)

change.

*Service Name* CanSM\_ControllerModeIndication

SRS\_BSW\_00333) Additional remarks:

**[SWS\_CanSM\_00396]**⌈

*Service ID [hex]* 0x07

*(inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_Can\_01145)

*Available via* CanSM\_CanIf.h

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

(polling mode).

*Syntax*

83 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

CanSM\_TransceiverModeIndication shall call the function Det\_ReportError

CanSM\_ControllerModeIndication shall call the function Det\_ReportError

void CanSM\_TransceiverModeIndication (

CanTrcv\_TrcvModeType TransceiverMode

TransceiverMode Notified CAN transceiver mode

*Description* This callback shall notify the CanSM module about a CAN transceiver mode

Note: CANTRCV\_TRCVMODE\_SLEEP state can be requested to CanTrcv module only

**[SWS\_CanSM\_00400]** ⌈If the function CanSM\_TransceiverModeIndication gets a TransceiverId, which is not configured as CanSMTransceiverId in the configuration of the CanSM module, it shall call the function Det\_ReportError with

**[SWS\_CanSM\_00401]** ⌈If the CanSM module is not initialized, when the function

ErrorId parameter CANSM\_E\_PARAM\_TRANSCEIVER.⌋(SRS\_Can\_01145)

CanSM\_TransceiverModeIndication is called, then the function

with ErrorId parameter CANSM\_E\_UNINIT.⌋(SRS\_Can\_01145)

CANTRCV\_TRCVMODE\_SLEEP, CanSM module should ignore this request.

TransceiverId CAN transceiver, whose mode has changed

<span id="page-82-0"></span>with ErrorId parameter CANSM\_E\_UNINIT.⌋(SRS\_Can\_01145)

uint8 TransceiverId,

**8.3.11 CanSM\_TransceiverModeIndication**

)

*Service Name* CanSM\_TransceiverModeIndication

*Reentrancy* Reentrant for different CAN Transceivers

change.

by integration code and not by CanSM module. Hence when CanSM\_TransceiverModeIndication() is invoked for

*Available via* CanSM\_CanIf.h

⌋(SRS\_Can\_01145, SRS\_Can\_01142)

**[SWS\_CanSM\_00399]**⌈

*Service ID [hex]* 0x09

*(inout)* None

*Parameters (out)* None

*Return value* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

84 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

This function shall notify the CanSM module, that the CanNm has detected for the affected partial CAN network a tx timeout exception, which shall be recovered within

the respective network state machine of the CanSM module.

**[SWS\_CanSM\_00411]** ⌈The function CanSM\_TxTimeoutException shall report

CANSM\_E\_UNINIT to the DET, if the CanSM is not initialized yet.⌋(SRS\_Can\_01145)

**[SWS\_CanSM\_00412]** ⌈If the function CanSM\_TxTimeoutException is referenced with a Channel, which is not configured as CanSMNetworkHandle in the CanSM

configuration, it shall report CANSM\_E\_INVALID\_NETWORK\_HANDLE to the

<span id="page-83-1"></span>Remarks: Reentrancy is necessary for different Channels.

*Syntax* void CanSM\_ClearTrcvWufFlagIndication ( uint8 Transceiver

**8.3.13 CanSM\_ClearTrcvWufFlagIndication**

*Service Name* CanSM\_ClearTrcvWufFlagIndication

<span id="page-83-0"></span>**8.3.12 CanSM\_TxTimeoutException**

*Name* CanSM\_TxTimeoutException

void CanSM\_TxTimeoutException ( NetworkHandleType Channel

*(in)* Channel Affected CAN network

**[SWS\_CanSM\_00410]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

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

*Available via* CanSM\_CanIf.h

DET.⌋(SRS\_Can\_01145)

**[SWS\_CanSM\_00413]**⌈

⌋(SRS\_Can\_01142, SRS\_Can\_01145)

*[hex]* 0x0b

85 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

)

*Reentrancy* Reentrant for different CAN Transceivers

*Parameters (in)* Transceiver Requested Transceiver

for the notified CAN Transceiver.

<span id="page-84-0"></span>**8.3.14 CanSM\_CheckTransceiverWakeFlagIndication**

*Service Name* CanSM\_CheckTransceiverWakeFlagIndication

uint8 Transceiver

*Reentrancy* Reentrant for different CAN Transceivers

*Parameters (in)* Transceiver Requested Transceiver

*Description* This callback function shall indicate the CanIf\_ClearTrcvWufFlag API process end

**[SWS\_CanSM\_00414]** ⌈The function CanSM\_ClearTrcvWufFlagIndication

**[SWS\_CanSM\_00415]** ⌈If the function CanSM\_ClearTrcvWufFlagIndication gets a TransceiverId, which is not configured (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) in the configuration of the CanSM module, it shall call the function Det\_ReportError

with ErrorId parameter CANSM\_E\_PARAM\_TRANSCEIVER.⌋(SRS\_Can\_01145)

void CanSM\_CheckTransceiverWakeFlagIndication (

shall report CANSM\_E\_UNINIT to the DET, if the CanSM is not initialized

*Service ID [hex]* 0x08

*(inout)* None

*(out)* None

*Return value* None

⌋(SRS\_Can\_01145)

yet.⌋(SRS\_Can\_01145)

**[SWS\_CanSM\_00416]**⌈

*Service ID [hex]* 0x0a

*(inout)* None

*Sync/Async* Synchronous

)

*Syntax*

*Parameters* 

*Available via* CanSM\_CanIf.h

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

86 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

*Description* This callback function indicates the CanIf\_CheckTrcvWakeFlag API process end

CanSM\_CheckTransceiverWakeFlagIndication gets a TransceiverId, which is not configured (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) in the configuration of the

CanSM module, it shall call the function Det\_ReportError with ErrorId

void CanSM\_ConfirmPnAvailability (

*Parameters (in)* TransceiverId CAN transceiver, which was checked for PN availability

*Description* This callback function indicates that the transceiver is running in PN

communication mode.

for the notified CAN Transceiver.

CanSM\_CheckTransceiverWakeFlagIndication shall report CANSM\_E\_UNINIT to the DET, if the CanSM module is not initialized

<span id="page-85-0"></span>parameter CANSM\_E\_PARAM\_TRANSCEIVER.⌋(SRS\_Can\_01145)

uint8 TransceiverId

*Parameters* 

*(out)* None

*Return value* None

⌋(SRS\_Can\_01145)

yet.⌋(SRS\_Can\_01145)

**[SWS\_CanSM\_00419]**⌈

*Service ID [hex]* 0x06

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* CanSM\_CanIf.h

*Syntax*

*Parameters* 

*Available via* CanSM\_CanIf.h

**[SWS\_CanSM\_00417]** ⌈The function

**[SWS\_CanSM\_00418]** ⌈If the function

**8.3.15 CanSM\_ConfirmPnAvailability**

)

*Service Name* CanSM\_ConfirmPnAvailability

87 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

⌋(SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_Can\_01145, SRS\_Can\_01142)

shall implement for each configured CAN Network.⌋(SRS\_BSW\_00424,

**[SWS\_CanSM\_00167]** ⌈The main function of the CanSM module shall operate the effects of the CanSM state machine (ref. to chapter [7.2\)](#page-25-0), which the CanSM module

**[SWS\_CanSM\_00546]** ⌈The function CanSM\_ConfirmPnAvailability shall

The function CanSM\_ConfirmPnAvailability shall report CANSM\_E\_UNINIT to

If the function CanSM\_ConfirmPnAvailability gets a TransceiverId, which is not configured (ref. to [ECUC\\_CanSM\\_00137\)](#page-103-0) in the configuration of the CanSM module, it shall call the function Det\_ReportError with ErrorId parameter

For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral.*

void CanSM\_MainFunction (

void

)

*Description* Scheduled function of the CanSM

SRS\_BSW\_00425, SRS\_Can\_01145, SRS\_Can\_01142)

notify the CanNm module (ref. to [SWS\\_CanSM\\_00422\)](#page-24-1), if it is called with a

the DET, if the CanSM module is not initialized yet.⌋(SRS\_Can\_01145)

configured Transceiver as input parameter (ref. to

CANSM\_E\_PARAM\_TRANSCEIVER.⌋(SRS\_Can\_01145)

*Service Name* CanSM\_MainFunction

[ECUC\\_CanSM\\_00137\)](#page-103-0).⌋(SRS\_Can\_01145)

⌋(SRS\_Can\_01145)

**[SWS\_CanSM\_00420]** ⌈

**[SWS\_CanSM\_00421]** ⌈

<span id="page-86-0"></span>**8.4 Scheduled functions**

<span id="page-86-1"></span>**8.4.1 CanSM\_MainFunction**

*Service ID [hex]* 0x05

*Available via* SchM\_CanSM.h

**[SWS\_CanSM\_00065]**⌈

*Syntax*

88 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

<span id="page-87-0"></span>**8.5 Expected Interfaces**

**8.5.1 Mandatory Interfaces**

*API Function Header* 

the module.**[]**⌈

BswM\_CanSM\_- CurrentState

CanIf\_Check-

CanIf\_Clear-

CanIf\_GetPdu-

CanIf\_GetTx-Confirmation-

CanIf\_Set-

CanIf\_SetPdu-

CanIf\_SetTrcv-

ComM\_BusSM-

Dem\_SetEvent-

Det\_Report-

⌋()

CanNm\_- ConfirmPn-Availability

Mode CanIf.h

\_ModeIndication ComM.h

Status Dem.h

Can Nm.h

State

<span id="page-87-1"></span>In this chapter all interfaces required from other modules are listed.

CAN transceiver.

CAN transceiver.

*File Description*

BswM\_

This chapter defines all interfaces, which are required to fulfill the core functionality of

CanSM.h Function called by CanSM to indicate its current state.

TrcvWakeFlag CanIf.h Requests the CanIf module to check the Wake flag of the designated

TrcvWufFlag CanIf.h Requests the CanIf module to clear the WUF flag of the designated

Mode CanIf.h This service reports the current mode of a requested PDU channel.

ControllerMode CanIf.h This service calls the corresponding CAN Driver service for changing

Mode CanIf.h This service sets the requested mode at the L-PDUs of a predefined

of the CAN controller mode.

means of the RTE and BswM.

== STANDARD\_REPORTING)

this callout shall be called.

logical PDU channel.

service.

TRUE.

CanIf.h This service reports, if any TX confirmation has been done for the whole CAN controller since the last CAN controller start.

This service changes the operation mode of the tansceiver

TransceiverId, via calling the corresponding CAN Transceiver Driver

Enables the PN filter functionality on the indicated NM channel. Availability: The API is only available if CanNmGlobalPnSupport is

Indication of the actual bus mode by the corresponding Bus State Manager. ComM shall propagate the indicated state to the users with

information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/DemConfigSet/DemEventParameter/DemEventReportingType}

Called by SW-Cs or BSW modules to report monitor status

89 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

a BusOff occurred.

Number of CanSM base cycles to wait additionally to L1/L2 after

In this chapter all interfaces are listed where the target functions could be configured.

The target function is usually a callback function. The names of these kind of

void <User\_GetBusOffDelay> ( NetworkHandleType network, uint8\* delayCyclesPtr

*Parameters (in)* network CAN network where a BusOff occurred.

**8.5.1.1 Remark: Usage of CanIf\_SetPduMode**

<span id="page-88-0"></span>set by CanSM.

*API Function*

<span id="page-88-1"></span>⌋()

*Syntax*

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

CanIf\_Set-

Det\_Report-

Baudrate CanIf.h

**8.5.2 Optional Interfaces**

functionality of the module.**[]**⌈

*Header* 

**8.5.3 Configurable Interfaces**

**8.5.3.1 <User\_GetBusOffDelay>**

)

*Reentrancy* Reentrant for different networks

delayCycles

Ptr

*Sync/Async* Synchronous

*Service Name* <User\_GetBusOffDelay>

**[SWS\_CanSM\_00637]**⌈

*File Description*

have to reset.

Error Det.h Service to report development errors.

interfaces is not fixed because they are configurable.

Although the CanIf module provides more requestable PDU modes, the CanSM module only uses the parameters CANIF\_ONLINE, CANIF\_TX\_OFFLINE\_ACTIVE

The CANIF\_OFFLINE mode is assumed automatically by CanIf and needs not to be

This service shall set the baud rate configuration of the CAN controller. Depending on necessary baud rate modifications the controller might

and CANIF\_TX\_OFFLINE for the call of the API CanIf\_SetPduMode.

This chapter defines all interfaces, which are required to fulfill an optional

90 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

*Description* This callout function returns the number of CanSM base cycles to wait additionally

to L1/L2 after a BusOff occurred.

*Return value* None

*Available via* configurable

⌋(SRS\_Can\_01144, SRS\_Can\_01146)

91 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Figure 9-1: Sequence diagram CanSm\_StartCanController**

<span id="page-90-0"></span>**9 Sequence diagrams**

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

<span id="page-90-1"></span>Remark: For the special use case of CAN network deinitialization with partial network support please refer to chapter 9 of [\[9\]](#page-10-4) (Specification of CAN Transceiver Driver).

> «module» CanIf

[7-1-](#page-23-1) [Figure 7-10\)](#page-60-1). Therefore the CanSM SWS provides only some exemplary sequences for the use case to start and to stop the CAN controller(s) of a CAN

**9.1 Sequence diagram CanSm\_StartCanController**

AUTOSAR CP R22-11

Limitations: This sequence diagram shows the main aspects of the interaction between the CanSM and the CanIf to start the CAN controllers of a CAN Network. The error handling for the case, that the CanIf API returns E\_NOT\_OK or the CanSM detects a CanIf indication timeout are not

considered here.

considered here.

«module» CanIf

92 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Figure 9-2: Sequence diagram CanSm\_StopCanController**

<span id="page-91-0"></span>**9.2 Sequence diagram CanSm\_StopCanController**

«module» CanSM

[CAN controller mode change performed synchronously]

loop CanSm\_StopCanControllerLoop1

[Do for every configured CAN controller of the CAN network]

[Do for every configured CAN controller of the CAN network]

[Wait for CAN\_CS\_STOPPED indication for all CAN controllers of the CAN network]

:E\_OK

CanSM\_ControllerModeIndication(ControllerId, ControllerMode:=CAN\_CS\_STOPPED)

CanIf\_SetControllerMode(Std\_ReturnType, uint8, Can\_ControllerStateType)

:E\_OK

CanSM\_ControllerModeIndication(ControllerId, ControllerMode:=CAN\_CS\_STOPPED)

CanIf\_SetControllerMode(return, ControllerId, ControllerMode:=CAN\_CS\_STOPPED)

[CAN controller mode change performed asynchronously]

loop CanSm\_StopCanControllerLoop2

loop CanSm\_StopCanControllerLoop3

alt CanSm\_StopCanControllerVariants

AUTOSAR CP R22-11

Limitations: This sequence diagram shows the main aspects of the interaction between the CanSM and the CanIf to stop the CAN controllers of a CAN Network. The error handling for the case, that the CanIf API returns E\_NOT\_OK or the CanSM detects a CanIf indication timeout are not

93 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

CanSMGeneral 1 Container for general pre-compile parameters of the CanSM module

<span id="page-92-0"></span>**10 Configuration specification**

**10.1How to read this chapter**

comprehension.

<span id="page-92-2"></span>*SWS\_BSWGeneral.*

**10.2.1 CanSM**

**Post-Build Variant** 

**Supported Config** 

**Included Containers**

Configuration <sup>1</sup>

**Variants**

**Container** 

CanSM-

CanSM.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters of the CanSM

<span id="page-92-3"></span>module. The detailed meanings of the parameters describe chapter [7](#page-22-0) and chapter [8.](#page-67-0)

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

This container contains the global parameters of the CanSM and

sub containers, which are for the CAN network specific

containers. In order to support the specification Chapter 10.1 describes

<span id="page-92-1"></span>Chapter 10.3 specifies published information of the module CanSM.

**10.2Containers and configuration parameters**

**Description** Configuration of the CanSM module

COMPILE

configuration.

**SWS Item** [ECUC\_CanSM\_00351]

**Name Multiplicity Scope / Dependency**

**Module Name** CanSM

**Support** true

94 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Description** Specifies in which time duration the CanSM module shall repeat mode change requests by using the API of the CanIf module.

**Description** This container contains the global parameters of the CanSM and sub containers,

Specifies the maximal amount of mode request repetitions without a respective mode indication from the CanIf module until the CanSM module reports a Development Error to the Det and tries to go back to no communication.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

<span id="page-93-2"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-93-1"></span>which are for the CAN network specific configuration.

<span id="page-93-0"></span>**10.2.2 CanSMConfiguration**

**SWS Item** [ECUC\_CanSM\_00123]

**SWS Item** [ECUC\_CanSM\_00335]

**Parent Container** CanSMConfiguration

**Type** EcucIntegerParamDef

**Parameter Name** CanSMModeRequestRepetitionMax

**Name** CanSMConfiguration

**Container** CanSM

**Configuration Parameters**

**Container** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_CanSM\_00336]

**Parent Container** CanSMConfiguration

**Type** EcucFloatParamDef

**Parameter Name** CanSMModeRequestRepetitionTime

**Range** 0 .. 255

**Parent** 

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

Network 1..\* This container contains the CAN network specific parameters of each CAN network

**Description** Container for general pre-compile parameters of the CanSM module

**Post-build time** X VARIANT-POST-BUILD

95 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

**Range** [0 .. 65.535]

**Dependency** scope: local

<span id="page-94-0"></span>**10.2.3 CanSMGeneral**

**Parent Container** CanSM

**Configuration Parameters**

**Multiplicity** 1

**Default value** false

**Description**

**Container Name** CanSMGeneral

**SWS Item** [ECUC\_CanSM\_00314]

**SWS Item** [ECUC\_CanSM\_00133]

**Parameter Name** CanSMDevErrorDetect

**Type** EcucBooleanParamDef

**Parent Container** CanSMGeneral

**Container Name Multiplicity Scope / Dependency**

**Default value** --

**Post-Build Variant Value** true

**Value Configuration** 

**Included Containers**

CanSMManager-

**Class**

**Scope /** 

**Pre-compile time** X All Variants

This parameter configures the name of the <User\_GetBusOffDelay> callout function, which is used by CanSM to acquire an additional L1/L2 delay time. This function is only called for channels where CanSMEnableBusOffDelay is

**Link time** --

**Post-build time** --

96 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Description** This parameter configures the header file containing the prototype of the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanSM\_00347]

**Parent Container** CanSMGeneral

**Description**

**Regular** 

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_CanSM\_00348]

**Parent Container** CanSMGeneral

**Parameter Name** CanSMGetBusOffDelayHeader

**Parameter Name** CanSMGetBusOffDelayFunction

enabled.

**Type** EcucFunctionNameDef

**Value Configuration Class**

97 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

<User\_GetBusOffDelay> callout function.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This parameter defines the cycle time of the function CanSM\_Main

Function in seconds

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Multiplicity** false

**Value** false

**Scope / Dependency** scope: local

**Parent Container** CanSMGeneral

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanSM\_00344]

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** ]0 .. INF[

**SWS Item** [ECUC\_CanSM\_00312]

**Parameter Name** CanSMMainFunctionTimePeriod

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Type** EcucStringParamDef

98 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Link time** --

**Pre-compile time** X All Variants

**Parameter Name** CanSMPncSupport

**Type** EcucBooleanParamDef

**Description** Enables or disables support of partial networking. False: Partial

Networking is disabled True: Partial Networking is enabled

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter shall be available only if ComMPncSupport

The support of the Can\_SetBaudrate API is optional. If this parameter is set to true the Can\_SetBaudrate API shall be supported. Otherwise the API is

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

not supported.

**SWS Item** [ECUC\_CanSM\_00343]

**Parameter Name** CanSMSetBaudrateApi

**Type** EcucBooleanParamDef

**Parent Container** CanSMGeneral

**Multiplicity** 0..1

**Default value** false

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Multiplicity** 

<span id="page-97-0"></span>is enabled in ComM

**Parent Container** CanSMGeneral

**Multiplicity** 0..1

**Default value** false

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Description**

**Multiplicity** 

**Class**

99 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Post-build time** --

**Link time** --

<span id="page-98-0"></span>**Post-build time** --

**Description** Determines whether the ECU passive feature is supported by CanSM.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

dependency: CanIfTxOfflineActiveSupport

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Activate/Deactivate the version information API (CanSM\_GetVersion

true: version information API activated false: version information API

True: Enabled False: Disabled

**Pre-compile time** X All Variants

**Value Configuration** 

**Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** --

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanSM\_00311]

**Parameter Name** CanSMVersionInfoApi

Info).

deactivated

**Parent Container** CanSMGeneral

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Description**

**Multiplicity** 1

**SWS Item** [ECUC\_CanSM\_00349]

**Type** EcucBooleanParamDef

**Parent Container** CanSMGeneral

**Parameter Name** CanSMTxOfflineActiveSupport

**Class**

**Scope /** 

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** This container contains the CAN network specific parameters of each CAN

**Description** This threshold defines the count of bus-offs until the bus-off recovery switches

from level 1 (short recovery time) to level 2 (long recovery time).

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

100 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Type** EcucBooleanParamDef

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-99-0"></span>**10.2.4 CanSMManagerNetwork**

<span id="page-99-1"></span>**SWS Item** [ECUC\_CanSM\_00126]

**Container Name** CanSMManagerNetwork

<span id="page-99-2"></span>network

**SWS Item** [ECUC\_CanSM\_00131]

**Parameter Name** CanSMBorCounterL1ToL2

**Parent Container** CanSMManagerNetwork

**Type** EcucIntegerParamDef

**Container** CanSMConfiguration

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Configuration** 

**Value** 

**Range** 0 .. 255

**Value Configuration** 

**No Included Containers**

**Class**

**Parent** 

101 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** This time parameter defines in seconds the duration of the bus-off recovery

time in level 2 (long recovery time).

**Class Post-build time** X VARIANT-POST-BUILD

<span id="page-100-0"></span>time in level 1 (short recovery time).

**Description** This time parameter defines in seconds the duration of the bus-off recovery

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

<span id="page-100-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Scope /** 

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value** true

**Post-Build Variant** 

**Value Configuration** 

**Multiplicity** 1

**Default value** --

**Value** true

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Class**

**SWS Item** [ECUC\_CanSM\_00128]

**Parent Container** CanSMManagerNetwork

**Parameter Name** CanSMBorTimeL1

**Type** EcucFloatParamDef

**Range** [0 .. 65.535]

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanSM\_00129]

**Parent Container** CanSMManagerNetwork

**Parameter Name** CanSMBorTimeL2

**Type** EcucFloatParamDef

**Range** [0 .. 65.535]

This parameter defines in seconds the duration of the bus-off event check. This check assesses, if the recovery has been successful after the recovery reenables the transmit path. If a new bus-off occurs during this time period, the CanSM assesses this bus-off as sequential bus-off without successful recovery. Because a bus-off only can be detected, when PDUs are transmitted, the time has to be great enough to ensure that PDUs are transmitted again (e. g. time period of the fastest cyclic transmitted PDU of the COM module, ComTxModeTimePeriod).

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-101-0"></span>dependency: CANSM\_BOR\_TX\_CONFIRMATION\_POLLING disabled

This parameter shall configure, if the CanSM polls the CanIf\_GetTxConfirmation State API to decide the bus-off state to be recovered instead of using the Can

102 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Value Pre-compile time** X All Variants

SMBorTimeTxEnsured parameter for this decision.

**Scope / Dependency** scope: local

**Parameter** 

**Description**

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Post-Build** 

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Parent** 

<span id="page-101-1"></span>**SWS Item** [ECUC\_CanSM\_00130]

**Name** CanSMBorTimeTxEnsured

**Container** CanSMManagerNetwork

**Type** EcucFloatParamDef

scope: local

**Parameter Name** CanSMBorTxConfirmationPolling

**SWS Item** [ECUC\_CanSM\_00339]

**Parent Container** CanSMManagerNetwork

**Type** EcucBooleanParamDef

**Range** [0 .. 65.535]

103 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Description** Unique handle to identify one certain CAN network. Reference to one of the

network handles configured for the ComM.

**Value Configuration Pre-compile time** X VARIANT-PRE-COMPILE

**Configuration** 

**Dependency** scope: local

**Multiplicity** 0..1

**Default value** false

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Multiplicity** 1

**Value** true

**Post-Build Variant** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanSM\_00161]

**Parent Container** CanSMManagerNetwork

**Parameter Name** CanSMComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Post-Build Variant** 

**Class**

**SWS Item** [ECUC\_CanSM\_00346]

**Parameter Name** CanSMEnableBusOffDelay

**Parent Container** CanSMManagerNetwork

**Type** EcucBooleanParamDef

**Link time** --

**Post-build time** --

for this network.

**Description** This parameter defines if the <User\_GetBusOffDelay> shall be called

**Link time** --

**Post-build time** --

**Link time** --

<span id="page-102-0"></span>**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Class**

**Scope /** 

104 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

specific error references.

Controller 1..\* This container contains the controller IDs assigned to a CAN network.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

**Class Link time** X VARIANT-LINK-TIME

**Description** ID of the CAN transceiver assigned to the configured network handle.

<span id="page-103-0"></span>dependency: ComM

**Type** Symbolic name reference to CanIfTrcvCfg

dependency: CanIf

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** true

**Value** true

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Included Containers**

**Container** 

CanSM-

CanSMDem-Event-Parameter-Refs

**Scope / Dependency** scope: local

0..1

**Name Multiplicity Scope / Dependency**

**Multiplicity** 

**Class**

**SWS Item** [ECUC\_CanSM\_00137]

**Parent Container** CanSMManagerNetwork

**Parameter Name** CanSMTransceiverId

**Post-build time** X VARIANT-POST-BUILD

Reference to one of the transceivers managed by the CanIf module.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

105 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

<span id="page-104-0"></span>**10.2.5 CanSMController**

**Container Name** CanSMController

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**No Included Containers**

**Class**

**Scope / Dependency**

**Container** 

**Description**

**Parent** 

**SWS Item** [ECUC\_CanSM\_00338]

**Parent Container** CanSMManagerNetwork

<span id="page-104-2"></span>**SWS Item** [ECUC\_CanSM\_00141]

**Type** Symbolic name reference to CanIfCtrlCfg

scope: local dependency: CanIf

<span id="page-104-1"></span>**10.2.6 CanSMDemEventParameterRefs**

**SWS Item** [ECUC\_CanSM\_00127]

**Container** CanSMManagerNetwork

**Name** CanSMDemEventParameterRefs

**Parameter Name** CanSMControllerId

**Parent Container** CanSMController

**Description** This container contains the controller IDs assigned to a CAN network.

**Description** Unique handle to identify one certain CAN controller. Reference to one of the CAN controllers managed by the CanIf module.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

106 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

**Description** Reference to configured DEM event to report bus off errors for this

vendor-specific error references.

**Parent Container** CanSMDemEventParameterRefs

<span id="page-105-0"></span>CAN network.

**Type** Symbolic name reference to DemEventParameter

dependency: Dem

**Parameter Name** CANSM\_E\_MODE\_REQUEST\_TIMEOUT

CAN network.

**Type** Symbolic name reference to DemEventParameter

**Parent Container** CanSMDemEventParameterRefs

**Description** Reference to configured DEM event to report bus off errors for this

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**SWS Item** [ECUC\_CanSM\_00070]

**Parameter Name** CANSM\_E\_BUS\_OFF

**Configuration Parameters**

**Multiplicity** 0..1

**Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Post-Build Variant** 

**Class**

**SWS Item** [ECUC\_CanSM\_00352]

**Post-Build Variant** 

**Class**

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-106-0"></span>**10.3Published Information**

dependency: Dem

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*

107 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

108 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

<span id="page-107-0"></span>**11 CanSM unspecific / not applicable requirements**

**[SWS\_CanSM\_00652]** ⌈ The following requirements are not applicable to this

BSW modules and not only especially to the CanSM module or they are not applicable at all.⌋ (SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00395, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00347, SRS\_BSW\_00314, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00377, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00360, SRS\_BSW\_00341, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00004, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00158, SRS\_BSW\_00159, SRS\_BSW\_00160, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00172, SRS\_BSW\_00300, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00323, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00328,, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00339, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00346, SRS\_BSW\_00348, SRS\_BSW\_00350, SRS\_BSW\_00357, SRS\_BSW\_00360, SRS\_BSW\_00369, SRS\_BSW\_00371, SRS\_BSW\_00373, SRS\_BSW\_00374, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00402, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00438, SRS\_BSW\_00441, SRS\_BSW\_00442, SRS\_BSW\_00448, SRS\_BSW\_00449, SRS\_BSW\_00450, SRS\_BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_00453, , SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00457, SRS\_BSW\_00458, SRS\_BSW\_00459, SRS\_BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_BSW\_00465, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_Can\_01001, SRS\_Can\_01002, SRS\_Can\_01003, SRS\_Can\_01004, SRS\_Can\_01005, SRS\_Can\_01006, SRS\_Can\_01007, SRS\_Can\_01008, SRS\_Can\_01009, SRS\_Can\_01011, SRS\_Can\_01013, SRS\_Can\_01014, SRS\_Can\_01015, SRS\_Can\_01016, SRS\_Can\_01018, SRS\_Can\_01020, SRS\_Can\_01021, SRS\_Can\_01022, SRS\_Can\_01023, SRS\_Can\_01027, SRS\_Can\_01028, SRS\_Can\_01029, SRS\_Can\_01032, SRS\_Can\_01033, SRS\_Can\_01034, SRS\_Can\_01035, SRS\_Can\_01036, SRS\_Can\_01037, SRS\_Can\_01038, SRS\_Can\_01039, SRS\_Can\_01041, SRS\_Can\_01042, SRS\_Can\_01043, SRS\_Can\_01045, SRS\_Can\_01049, SRS\_Can\_01051, SRS\_Can\_01053, SRS\_Can\_01054, SRS\_Can\_01055, SRS\_Can\_01058, SRS\_Can\_01059, SRS\_Can\_01060, SRS\_Can\_01061, SRS\_Can\_01062, SRS\_Can\_01065, SRS\_Can\_01066, SRS\_Can\_01068, SRS\_Can\_01069, SRS\_Can\_01071, SRS\_Can\_01073, SRS\_Can\_01074, SRS\_Can\_01075,

specification, because they are either general BSW requirements, which apply to all

109 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

SRS\_Can\_01076, SRS\_Can\_01078, SRS\_Can\_01079, SRS\_Can\_01081, SRS\_Can\_01082, SRS\_Can\_01086, SRS\_Can\_01090, SRS\_Can\_01091, SRS\_Can\_01092, SRS\_Can\_01095, SRS\_Can\_01096, SRS\_Can\_01097, SRS\_Can\_01098, SRS\_Can\_01099, SRS\_Can\_01100, SRS\_Can\_01101, SRS\_Can\_01103, SRS\_Can\_01107, SRS\_Can\_01108, SRS\_Can\_01109, SRS\_Can\_01110, SRS\_Can\_01111, SRS\_Can\_01112, SRS\_Can\_01114, SRS\_Can\_01115, SRS\_Can\_01116, SRS\_Can\_01117, SRS\_Can\_01121, SRS\_Can\_01122, SRS\_Can\_01125, SRS\_Can\_01126, SRS\_Can\_01129, SRS\_Can\_01130, SRS\_Can\_01131, SRS\_Can\_01132, SRS\_Can\_01134, SRS\_Can\_01135, SRS\_Can\_01136, SRS\_Can\_01138, SRS\_Can\_01139, SRS\_Can\_01140, SRS\_Can\_01141, SRS\_Can\_01143, SRS\_Can\_01147, SRS\_Can\_01148, SRS\_Can\_01149, SRS\_Can\_01150, SRS\_Can\_01151, SRS\_Can\_01153, SRS\_Can\_01154, SRS\_Can\_01155, SRS\_Can\_01156, SRS\_Can\_01157, SRS\_Can\_01159, SRS\_Can\_01160, SRS\_Can\_01161,

SRS\_Can\_01162, SRS\_Can\_01163, SRS\_ModeMgm\_00049,

SRS\_ModeMgm\_09001, SRS\_ModeMgm\_09009, SRS\_ModeMgm\_09017, SRS\_ModeMgm\_09028, SRS\_ModeMgm\_09071, SRS\_ModeMgm\_09072, SRS\_ModeMgm\_09078, SRS\_ModeMgm\_09080, SRS\_ModeMgm\_09081, SRS\_ModeMgm\_09083, SRS\_ModeMgm\_09084, SRS\_ModeMgm\_09085, SRS\_ModeMgm\_09087, SRS\_ModeMgm\_09089, SRS\_ModeMgm\_09090, SRS\_ModeMgm\_09097, SRS\_ModeMgm\_09098, SRS\_ModeMgm\_09100, SRS\_ModeMgm\_09101, SRS\_ModeMgm\_09102, SRS\_ModeMgm\_09104, SRS\_ModeMgm\_09106, SRS\_ModeMgm\_09107, SRS\_ModeMgm\_09109, SRS\_ModeMgm\_09110, SRS\_ModeMgm\_09112, SRS\_ModeMgm\_09113, SRS\_ModeMgm\_09114, SRS\_ModeMgm\_09115, SRS\_ModeMgm\_09116, SRS\_ModeMgm\_09118, SRS\_ModeMgm\_09119, SRS\_ModeMgm\_09120, SRS\_ModeMgm\_09122, SRS\_ModeMgm\_09125, SRS\_ModeMgm\_09126, SRS\_ModeMgm\_09127, SRS\_ModeMgm\_09128, SRS\_ModeMgm\_09132, SRS\_ModeMgm\_09133, SRS\_ModeMgm\_09136, SRS\_ModeMgm\_09141, SRS\_ModeMgm\_09143, SRS\_ModeMgm\_09145, SRS\_ModeMgm\_09146, SRS\_ModeMgm\_09147, SRS\_ModeMgm\_09149, SRS\_ModeMgm\_09155, SRS\_ModeMgm\_09156, SRS\_ModeMgm\_09157, SRS\_ModeMgm\_09158, SRS\_ModeMgm\_09159, SRS\_ModeMgm\_09160, SRS\_ModeMgm\_09161, SRS\_ModeMgm\_09162, SRS\_ModeMgm\_09163, SRS\_ModeMgm\_09164, SRS\_ModeMgm\_09165, SRS\_ModeMgm\_09166, SRS\_ModeMgm\_09168, SRS\_ModeMgm\_09169, SRS\_ModeMgm\_09172, SRS\_ModeMgm\_09173, SRS\_ModeMgm\_09174, SRS\_ModeMgm\_09175, SRS\_ModeMgm\_09176, SRS\_ModeMgm\_09177, SRS\_ModeMgm\_09178, SRS\_ModeMgm\_09179, SRS\_ModeMgm\_09180, SRS\_ModeMgm\_09182, SRS\_ModeMgm\_09183, SRS\_ModeMgm\_09184, SRS\_ModeMgm\_09185, SRS\_ModeMgm\_09186, SRS\_ModeMgm\_09187, SRS\_ModeMgm\_09188, SRS\_ModeMgm\_09189, SRS\_ModeMgm\_09190, SRS\_ModeMgm\_09194, SRS\_ModeMgm\_09199, SRS\_ModeMgm\_09207, SRS\_ModeMgm\_09220, SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222, SRS\_ModeMgm\_09223, SRS\_ModeMgm\_09225, SRS\_ModeMgm\_09226, SRS\_ModeMgm\_09228, SRS\_ModeMgm\_09229, SRS\_ModeMgm\_09230, SRS\_ModeMgm\_09231, SRS\_ModeMgm\_09232, SRS\_ModeMgm\_09233, SRS\_ModeMgm\_09234, SRS\_ModeMgm\_09235, SRS\_ModeMgm\_09236, SRS\_ModeMgm\_09237, SRS\_ModeMgm\_09238, SRS\_ModeMgm\_09239, SRS\_ModeMgm\_09240, SRS\_ModeMgm\_09241, SRS\_ModeMgm\_09242, SRS\_ModeMgm\_09243, SRS\_ModeMgm\_09244,

110 of 110 Document ID 253: AUTOSAR\_SWS\_CANStateManager

SRS\_ModeMgm\_09245, SRS\_ModeMgm\_09246, SRS\_ModeMgm\_09247, SRS\_ModeMgm\_09248, SRS\_ModeMgm\_09249, SRS\_ModeMgm\_09250, SRS\_ModeMgm\_09251, SRS\_ModeMgm\_09252, SRS\_ModeMgm\_09253, SRS\_ModeMgm\_09254, SRS\_ModeMgm\_09255, SRS\_ModeMgm\_09256, SRS\_ModeMgm\_09270, SRS\_ModeMgm\_09271, SRS\_ModeMgm\_09272, SRS\_ModeMgm\_09274, SRS\_ModeMgm\_09275, SRS\_ModeMgm\_09276,

SRS\_ModeMgm\_09277)