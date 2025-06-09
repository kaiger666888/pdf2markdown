• Support for selective WakeUp via

• Clarification of "Available via:

• Added SWS IDs for "mandatory interfaces" & "optional interfaces

with ComTxModeTimePeriod

• ComTxModeTimePeriodFactor replaced

CanSM\_TransceiverModeIndication()

• Communication mode notification to ComM after initialization clarified

• Clean-up in CANSM\_BSM regarding REPEAT\_MAX / No Never-Give-Up

• Pretended Networking removed

CAN-Controller

Configurable"

• Editorial changes

• Note added for

Strategy

5

1 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

• Editorial changes

**Document Title** Specification of CAN State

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

**Document Identification No** 253

Manager

**Document Change History**

• Fixed Change\_Baudrate-Statemachine

• Added GetPduMode-Interface to list

REPEAT\_MAX / No Never-Give-Up

• Changed Document Status from Final to

CANSM\_E\_MODE\_REQUEST\_TIMEOUT

• ECU passive mode clarified and fixed

• Development Error Tracer replaced with

• Bus-off recovery time dependencies

• Optional interface to check and to change baudrate removed

• API for ECU passive mode activation

• Interface handling to CanIf module

• Interface handling to ComM module

• Baudrate change without reinitialisation,

• Inconsistent behavior due to

• Reclassification of some errors

4

for NoCom

Strategy fixed

• Editorial changes

to Runtime Error

• Provide DeInit-API

• Editorial changes

if possible

improved

improved

5

2 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

Default Error Tracer

specified more precisely

published

• Moved

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-30-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

• Introduction of random delays

• WakeupValidation to avoid race

• Adapt Bus Off Recovery and NM state

• Dependency to DCM module removed

• Mileading timing row removed in

• Removed chapter(s) on change

• Support Pretended Networking mode

• Changed concept to setup baudrate

• Initialization Sequence between ComM

• Do not send WUF as First Message on

• CanSm\_TxTimeoutExeption in case of

• Added new handling to support partial

• Changed handling for bus deinitialisation

• New API and handling to change the

• Changed handling for bus-off recovery and related production error report

• Comprehensive revision of all state machine diagrams and SWS-ID-items

• Changed classification of production errors and development errors

conformance test specification

• Solve conflicts of SWS-ID items with the

according to AR3.x behaviour

baudrate of a CAN network

CanSM\_MainFunction

• Re-Request of ComMode

conditions

synchronization

• Editorial changes

documentation

handling

and CanSM

BusOff

networking

the Bus after BusOff

4

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

5

3 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• Configurable Bus-Off revovery with CAN TX confirmation instead of time based

completely shifted from CanIf to CanSM

• VMM/AMM Concept related changes (PDU group control shifted to BswM)

• Solution of Document Improvement issues reported by TO (e. g. split up of non atomic software requirements, textual requirements instead of only a

• Asynchronous handling of CAN network mode transitions (consideration of CAN Transceiver and CAN controller mode

• Control of PDU channel modes

4

recovery

module

notifications)

state diagram)

• Legal disclaimer revised

• Legal disclaimer revised

Administration

Administration

Administration

Administration • Initial Release

4 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-38-0) 39

6 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[7.1 General requirements](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.2 State machine for each CAN network](#page-41-0) . . . . . . . . . . . . . . . . . . . 42 [7.2.1 Trigger: PowerOn](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.2.2 Trigger: CanSM\\_Init](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . 42 [7.2.3 Trigger: CanSM\\_DeInit](#page-41-3) . . . . . . . . . . . . . . . . . . . . . 42 [7.2.4 Trigger: T\\_START\\_WAKEUP\\_SOURCE](#page-42-0) . . . . . . . . . . . . 43 [7.2.5 Trigger: T\\_STOP\\_WAKEUP\\_SOURCE](#page-42-1) . . . . . . . . . . . . 43 [7.2.6 Trigger: T\\_FULL\\_COM\\_MODE\\_REQUEST](#page-42-2) . . . . . . . . . . 43 [7.2.7 Trigger: T\\_SILENT\\_COM\\_MODE\\_REQUEST](#page-42-3) . . . . . . . . 43 [7.2.8 Trigger: T\\_NO\\_COM\\_MODE\\_REQUEST](#page-42-4) . . . . . . . . . . . 43 [7.2.9 Trigger: T\\_BUS\\_OFF](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44 [7.2.10 Guarding condition: G\\_FULL\\_COM\\_MODE\\_REQUESTED](#page-43-1) . 44 [7.2.11 Guarding condition: G\\_SILENT\\_COM\\_MODE\\_REQUESTED](#page-43-2) 44 [7.2.12 Effect: E\\_PRE\\_NOCOM](#page-43-3) . . . . . . . . . . . . . . . . . . . . 44 [7.2.13 Effect: E\\_NOCOM](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.2.14 Effect: E\\_FULL\\_COM](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . 45

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 ECU State Manager \(EcuM\)](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 BSW Scheduler \(SchM, part of RTE\)](#page-12-2) . . . . . . . . . . . . . . . . . . . 13 [5.3 Communication Manager \(ComM\)](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14 [5.4 CAN Interface \(CanIf\)](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.5 Diagnostic Event Manager \(DEM\)](#page-13-2) . . . . . . . . . . . . . . . . . . . . . 14 [5.6 Basic Software Mode Manager \(BswM\)](#page-13-3) . . . . . . . . . . . . . . . . . . 14 [5.7 CAN Network Management \(CanNm\)](#page-13-4) . . . . . . . . . . . . . . . . . . . 14 [5.8 Default Error Tracer \(DET\)](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.9 File structure](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.9.1 Code file structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.9.2 Header file structure](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . 15 [5.9.3 Version check](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[7.2.15 Effect: E\\_FULL\\_TO\\_SILENT\\_COM](#page-45-0) . . . . . . . . . . . . . . 46 [7.2.16 Effect: E\\_BR\\_END\\_FULL\\_COM](#page-45-1) . . . . . . . . . . . . . . . . 46 [7.2.17 Effect: E\\_BR\\_END\\_SILENT\\_COM](#page-45-2) . . . . . . . . . . . . . . . 46 [7.2.18 Effect: E\\_SILENT\\_TO\\_FULL\\_COM](#page-45-3) . . . . . . . . . . . . . . 46 [7.2.19 Sub state machine CANSM\\_BSM\\_WUVALIDATION](#page-46-0) . . . . . 47 [7.2.20 Sub state machine: CANSM\\_BSM\\_S\\_PRE\\_NOCOM](#page-49-0) . . . . 50 [7.2.21 Sub state machine: CANSM\\_BSM\\_S\\_SILENTCOM\\_BOR](#page-61-0) . 62 [7.2.22 Sub state machine: CANSM\\_BSM\\_S\\_PRE\\_FULLCOM](#page-63-0) . . . 64 [7.2.23 Sub state machine CANSM\\_BSM\\_S\\_FULLCOM](#page-67-0) . . . . . . . 68 [7.2.24 Sub state machine: CANSM\\_BSM\\_S\\_CHANGE\\_BAUDRATE](#page-74-0) 75 [7.3 Error Classification](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.3.1 Development Errors](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . 79 [7.3.2 Runtime Errors](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.3.3 Transient Faults](#page-78-3) . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.3.4 Production Errors](#page-78-4) . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.3.5 Extended Production Errors](#page-79-0) . . . . . . . . . . . . . . . . . . . 80 [7.4 ECU online active / passive mode](#page-79-1) . . . . . . . . . . . . . . . . . . . . . 80 [7.5 Non-functional design rules](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . 81

[8 API specification](#page-81-0) 82

7 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[8.1 Imported types](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.2 Type definitions](#page-81-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.2.1 CanSM\\_ConfigType](#page-81-3) . . . . . . . . . . . . . . . . . . . . . . . 82 [8.2.2 CanSM\\_BswMCurrentStateType](#page-82-0) . . . . . . . . . . . . . . . . 83 [8.3 Function definitions](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.3.1 CanSM\\_Init](#page-82-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.3.2 CanSM\\_DeInit](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.3.3 CanSM\\_RequestComMode](#page-83-1) . . . . . . . . . . . . . . . . . . . 84 [8.3.4 CanSM\\_GetCurrentComMode](#page-84-0) . . . . . . . . . . . . . . . . . 85 [8.3.5 CanSM\\_StartWakeupSource](#page-86-0) . . . . . . . . . . . . . . . . . . 87 [8.3.6 CanSM\\_StopWakeupSource](#page-87-0) . . . . . . . . . . . . . . . . . . 88 [8.3.7 Optional](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.4 Call-back notifications](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [8.4.1 CanSM\\_ControllerBusOff](#page-90-1) . . . . . . . . . . . . . . . . . . . . 91 [8.4.2 CanSM\\_ControllerModeIndication](#page-91-0) . . . . . . . . . . . . . . . 92 [8.4.3 CanSM\\_TransceiverModeIndication](#page-92-0) . . . . . . . . . . . . . . 93 [8.4.4 CanSM\\_TxTimeoutException](#page-93-0) . . . . . . . . . . . . . . . . . . 94 [8.4.5 CanSM\\_ClearTrcvWufFlagIndication](#page-94-0) . . . . . . . . . . . . . . 95 [8.4.6 CanSM\\_CheckTransceiverWakeFlagIndication](#page-94-1) . . . . . . . . 95 [8.4.7 CanSM\\_ConfirmPnAvailability](#page-95-0) . . . . . . . . . . . . . . . . . 96 [8.4.8 CanSM\\_ConfirmCtrlPnAvailability](#page-96-0) . . . . . . . . . . . . . . . 97 [8.5 Scheduled functions](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.5.1 CanSM\\_MainFunction](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . 98 [8.6 Expected interfaces](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.6.1 Mandatory Interfaces](#page-97-2) . . . . . . . . . . . . . . . . . . . . . . 98 [8.6.2 Optional Interfaces](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . 99

[8.6.3 Configurable Interfaces](#page-99-0) . . . . . . . . . . . . . . . . . . . . . 100

[9 Sequence diagrams](#page-100-0) 101

[10 Configuration specification](#page-102-0) 103

[A Not applicable requirements](#page-112-0) 113

8 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[9.1 Sequence diagram CanSm\\_StartCanController](#page-100-1) . . . . . . . . . . . . . 101 [9.2 Sequence diagram CanSm\\_StopCanController](#page-101-0) . . . . . . . . . . . . . 102

[10.1 How to read this chapter](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [10.2 Containers and configuration parameters](#page-102-2) . . . . . . . . . . . . . . . . . 103 [10.2.1 CanSM](#page-102-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [10.2.2 CanSMConfiguration](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . 104 [10.2.3 CanSMGeneral](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.2.4 CanSMManagerNetwork](#page-107-0) . . . . . . . . . . . . . . . . . . . . 108 [10.2.5 CanSMDemEventParameterRefs](#page-110-0) . . . . . . . . . . . . . . . 111 [10.3 Published Information](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 112

<span id="page-8-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module CAN State Manager.

Layer and the System Service Layer.

This specification describes the functionality, API and the configuration for the

The AUTOSAR BSW stack specifies for each communication bus a bus specific state manager. This module shall implement the control flow for the respective bus. Like shown in the figure below, the CAN State Manager (CanSM) is a member of the Communication Service Layer. It interacts with the Communication Hardware Abstraction

**Figure 1.1: Layered Software Architecture from CanSM point of view**

9 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

BSW Basic Software

CanIf CAN Interface CanSM CAN State Manager ComM Communication Manager DEM Diagnostic Event Manager DET Default Error Tracer EcuM ECU State Manager PDU Protocol Data Unit

RX Receive TX Transmit SchM BSW Scheduler SWC Software Component

API Application Program Interface

BswM Basic Software Mode Manager

CAN Controller Area Network

The glossary below includes acronyms and abbreviations relevant to the CAN State

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

10 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

Manager module that are not included in the [\[1,](#page-10-3) AUTOSAR Glossary].

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-10-5"></span>[3] Specification of ECU State Manager

<span id="page-10-6"></span>[4] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-10-8"></span>[6] Specification of CAN Interface

<span id="page-10-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-10-7"></span>[5] Specification of Communication Manager AUTOSAR\_CP\_SWS\_COMManager

AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-10-9"></span>[7] Specification of Diagnostic Event Manager

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

AUTOSAR\_CP\_SWS\_CANNetworkManagement

<span id="page-10-10"></span>[8] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-10-11"></span>[9] Specification of CAN Network Management

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-10-14"></span>[12] General Requirements on Basic Software Modules

General], which is also valid for CAN State Manager.

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-10-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-10-12"></span>[10] Specification of Default Error Tracer

<span id="page-10-13"></span>[11] Specification of CAN Transceiver Driver

AUTOSAR\_CP\_SRS\_BSWGeneral

quired specification for CAN State Manager.

<span id="page-10-2"></span>**3.2 Related specification**

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

The CanSM module can be used for CAN communication only. Its task is to operate with the CanIf module to control one or multiple underlying CAN Controllers and CAN Transceiver Drivers. Other protocols than CAN (i.e. LIN or FlexRay) are not supported.

The CAN State Manager module can be used for all domain applications whenever the

12 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-11-1"></span>**4.1 Limitations**

CAN protocol is used.

«module» Dem

Dem\_SetEventStatus

«realize»

«mandatory»

«mandatory» «optional»

<span id="page-12-0"></span>**5 Dependencies to other modules**

CanSM\_Init

«realize»

«mandatory» «realize»

«realize» «optional»

CanSM module requires from other modules.

«module» EcuM

CanSM\_EcuMWakeUpValidation

«mandatory»

«realize»

CanSM\_Cbk

«realize»

«optional»

<span id="page-12-1"></span>**5.1 ECU State Manager (EcuM)**

detailed specification of this module).

<span id="page-12-2"></span>**5.2 BSW Scheduler (SchM, part of RTE)**

RTE Software] for a detailed specification of this module.

ComM\_BusSM\_ModeIndication

«realize»

«mandatory»

CanSM\_ComM

«realize»

«module» CanIf

CanIf\_CanSm

«module» ComM

The next sections give a brief description of configuration information and services the

«module» BswM

«realize»

CanSM BswM\_CanSM\_CurrentState

«optional»

CanSM\_TxTimeoutException

«module» SchM

> «module» CanSM

«mandatory»

«realize»

«use»

«module» CanNm

**Figure 5.1: Module dependencies of the CanSM module**

The EcuM module initializes the CanSM module and interacts with the CanSM module for the CAN wakeup validation (refer to [\[3,](#page-10-5) Specification of ECU State Manager] for a

The BSW Scheduler module calls the main function of the CanSM module, which is necessary for the cyclic processes of the CanSM module. Refer to [\[4,](#page-10-6) Specification of

13 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

CanNm\_ConfirmPnAvailability

«realize»

AUTOSAR CP R23-11

«module» Det

Det\_ReportError

«realize»

<span id="page-13-0"></span>**5.3 Communication Manager (ComM)**

<span id="page-13-2"></span>**5.5 Diagnostic Event Manager (DEM)**

<span id="page-13-3"></span>**5.6 Basic Software Mode Manager (BswM)**

<span id="page-13-4"></span>**5.7 CAN Network Management (CanNm)**

<span id="page-13-5"></span>**5.8 Default Error Tracer (DET)**

the ComM module.

module).

module).

this module).

<span id="page-13-1"></span>**5.4 CAN Interface (CanIf)**

The ComM module uses the API of the CanSM module to request communication modes of CAN networks, which are identified with unique network handles (refer to [\[5,](#page-10-7) Specification of Communication Manager] for a detailed specification of this module).

The CanSM module notifies the current communication mode of its CAN networks to

The CanSM module uses the API of the CanIf module to control the operating modes of the CAN controllers and CAN transceivers assigned to the CAN networks (refer to

The CanSM module reports bus specific production errors to the DEM module (refer to [\[7,](#page-10-9) Specification of Diagnostic Event Manager] for a detailed specification of this

The CanSM need to notify bus specific mode changes to the BswM module (refer to [\[8,](#page-10-10) Specification of Basic Software Mode Manager] for a detailed specification of this

The CanSM module needs to notify the partial network availability to the CanNm module and shall handle notified CanNm timeout exceptions in case of partial networking (refer to [\[9,](#page-10-11) Specification of CAN Network Management] for a detailed specification of

The CanSM module reports development and runtime errors to the DET module.

Development Errors are only reported if development error handling is switched on by

14 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[\[6,](#page-10-8) Specification of CAN Interface] for a detailed specification of this module).

The CanIf module notifies the CanSM module about peripheral events.

configuration (refer to [\[10,](#page-10-12) Specification of Default Error Tracer] for a detailed specifi-

For details refer to the chapter 5.1.6 "Code file structure" in [\[2,](#page-10-4) SWS BSW General].

<span id="page-14-4"></span>**[SWS\_CanSM\_00008]** dThe header file CanSM.h shall export CanSM module specific types and the APIs [CanSM\\_GetVersionInfo](#page-88-1) and [CanSM\\_Init](#page-82-3).c*[\(SRS\\_BSW\\_-](#page-21-0)*

For details refer to the chapter 5.1.8 "Version Check" in [\[2,](#page-10-4) SWS BSW General].

15 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

cation of this module).

<span id="page-14-0"></span>**5.9 File structure**

<span id="page-14-1"></span>**5.9.1 Code file structure**

<span id="page-14-2"></span>**5.9.2 Header file structure**

<span id="page-14-3"></span>**5.9.3 Version check**

*[00447\)](#page-21-0)*

[\[SWS\\_CanSM\\_00024\]](#page-88-2) [\[SWS\\_CanSM\\_00374\]](#page-88-3)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00023\]](#page-82-4)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

<span id="page-15-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

<span id="page-15-2"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-15-7"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-15-6"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-15-8"></span>**[SRS\_BSW\_00006]** The source code of software modules

<span id="page-15-9"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

<span id="page-15-10"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

standard.

<span id="page-15-11"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic

<span id="page-15-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-15-12"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-15-13"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

<span id="page-15-4"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-15-5"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

modules

<span id="page-15-3"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a

the Basis-SW

plausibility checks

<span id="page-15-14"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-15-15"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

configuration

for human beings

horizontal interfaces

compiler dependent.

C 2012 Standard.

**Requirement Description Satisfied by**

version and identification information

pre-processor check of the versions of all imported include files

(MCAL) may not have hard coded

above the µC Abstraction Layer (MCAL) shall not be processor and

language shall conform to the MISRA

documented according to a common

SW Modules shall be documented for a defined configuration for all supported platforms.

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

Basic SW module shall be readable

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

service routines shall be done by the Operating System, complex drivers or

Modules shall provide configuration rules and constraints to enable

function defined in a common API in

5

16 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

shall provide information about their dependency from faults, signal qualities, driver demands

inside the Basic Software Modules shall be compatible with the strategy

Modules shall be identified by an

Modules shall only import the necessary information

needed by other modules

Modules shall only export information

<span id="page-16-8"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_CanSM\\_00652\]](#page-112-1)

<span id="page-16-10"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_CanSM\\_00652\]](#page-112-1)

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

<span id="page-16-12"></span><span id="page-16-11"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_CanSM\\_00652\]](#page-112-1) **[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_CanSM\\_00652\]](#page-112-1)

separate the interrupt frame definition

Module file shall provide version numbers in the header file

Basic Software Modules shall be enumerated according specific rules

Modules shall check passed API

routines and functions that are running in interrupt context shall be

<span id="page-16-17"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_CanSM\\_00652\]](#page-112-1)

Modules shall avoid the duplication of

5

17 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

instead of functions where source code is used and runtime is critical

parameters for validity

from the service routine

shall be compiler and platform

<span id="page-16-0"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-16-4"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-16-5"></span>**[SRS\_BSW\_00300]** All AUTOSAR Basic Software

<span id="page-16-6"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-16-7"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

<span id="page-16-9"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

<span id="page-16-2"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-16-3"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

<span id="page-16-1"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

<span id="page-16-13"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-16-14"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR

<span id="page-16-15"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-16-16"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-16-18"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

code

<span id="page-16-19"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

kept short

independent

used in the system

unambiguous name

[\[SWS\\_CanSM\\_00064\]](#page-90-2) [\[SWS\\_CanSM\\_00189\]](#page-91-1) [\[SWS\\_CanSM\\_00190\]](#page-91-2) [\[SWS\\_CanSM\\_00235\]](#page-91-3)

[\[SWS\\_CanSM\\_00652\]](#page-112-1) [\[SWS\\_CanSM\\_91001\]](#page-83-2)

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00023\]](#page-82-4)

[\[SWS\\_CanSM\\_00064\]](#page-90-2) [\[SWS\\_CanSM\\_00189\]](#page-91-1) [\[SWS\\_CanSM\\_00190\]](#page-91-2) [\[SWS\\_CanSM\\_00235\]](#page-91-3)

[\[SWS\\_CanSM\\_00652\]](#page-112-1) [\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

strictly separate error and status

specified if it is called from interrupt

provide an XML file that contains the

<span id="page-17-11"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_CanSM\\_00652\]](#page-112-1)

<span id="page-17-0"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_CanSM\\_00654\]](#page-78-5)

<span id="page-17-9"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-17-10"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

<span id="page-17-2"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-17-12"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-17-8"></span>**[SRS\_BSW\_00341]** Module documentation shall contains

even mixed

set of module files

development errors.

<span id="page-17-14"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

unit

<span id="page-17-5"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-17-16"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-17-6"></span>**[SRS\_BSW\_00353]** All integer type definitions of target

header

<span id="page-17-18"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-17-1"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-17-3"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

possible

<span id="page-17-7"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

have parameters

<span id="page-17-17"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-17-15"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-17-13"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

configuration of Basic SW modules shall be preferably in physical time

Modules shall provide at least a basic

instances of BSW drivers shall be in

constants shall be placed and organized in a standard type header

Modules shall allow the enabling/ disabling of detection and reporting of

and compiler specific scope shall be placed and organized in a single type

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other than void if

callback functions are allowed to

5

18 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

information

context or not

meta data

<span id="page-17-4"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

[\[SWS\\_CanSM\\_00652\]](#page-112-1) [\[SWS\\_CanSM\\_00660\]](#page-83-3)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

4

**Requirement Description Satisfied by**

Modules shall not return specific development error codes via the API

AUTOSAR Basic Software Module shall be named according the defined

provide a readable module vendor

module identifier in the header file and in the module XML description

stored in memory shall be placed into

specifications shall specify which other configuration files from other modules they use at least in the

specifications shall specify at least in the description which other modules

<span id="page-18-11"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_CanSM\\_00652\]](#page-112-1)

configuration and conditions for

configuration parameters that are defined for the same object

<span id="page-18-14"></span>**[SRS\_BSW\_00389]** Containers shall have names [\[SWS\\_CanSM\\_00652\]](#page-112-1)

<span id="page-18-17"></span><span id="page-18-16"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_CanSM\\_00652\]](#page-112-1) **[SRS\_BSW\_00393]** Parameters shall have a range [\[SWS\\_CanSM\\_00652\]](#page-112-1)

> specifications shall specify the scope of the configuration parameters

> > 5

19 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

specifications shall list all configuration parameter dependencies

<span id="page-18-0"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-18-4"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

identification

a module specific types

<span id="page-18-1"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-18-3"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-18-6"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-18-7"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-18-8"></span>**[SRS\_BSW\_00380]** Configuration parameters being

<span id="page-18-9"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-18-10"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-18-12"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-18-13"></span>**[SRS\_BSW\_00388]** Containers shall be used to group

<span id="page-18-15"></span>**[SRS\_BSW\_00390]** Parameter content shall be unique

<span id="page-18-18"></span>**[SRS\_BSW\_00394]** The Basic Software Module

<span id="page-18-2"></span>**[SRS\_BSW\_00395]** The Basic Software Module

separate c-files

description

they require

detecting an error

within the module

<span id="page-18-5"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00023\]](#page-82-4)

[\[SWS\\_CanSM\\_00023\]](#page-82-4)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00023\]](#page-82-4)

[\[SWS\\_CanSM\\_00023\]](#page-82-4) [\[SWS\\_CanSM\\_00597\]](#page-81-4)

[\[SWS\\_CanSM\\_00023\]](#page-82-4) [\[SWS\\_CanSM\\_00184\]](#page-84-1)

[\[SWS\\_CanSM\\_00024\]](#page-88-2) [\[SWS\\_CanSM\\_00374\]](#page-88-3)

**Requirement Description Satisfied by**

each parameter/container

compilation starts

specifications shall specify the supported configuration classes for changing values and multiplicities for

pre-compile time are fixed before

achieved on object code basis in the stage after compiling and before

multiple sets of parameters after code has been loaded and started

of configuration parameters shall be

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

Modules configuration parameters shall be named according to a

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

Modules shall apply a naming rule for enabling/disabling the existence of

instances of BSW modules shall be

configuration structure as single

5

20 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

post-build configuration

separate segment and shall be loaded after the code

<span id="page-19-6"></span>**[SRS\_BSW\_00396]** The Basic Software Module

<span id="page-19-7"></span>**[SRS\_BSW\_00397]** The configuration parameters in

<span id="page-19-8"></span>**[SRS\_BSW\_00398]** The link-time configuration is

linking

<span id="page-19-9"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located in a

<span id="page-19-0"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-19-10"></span>**[SRS\_BSW\_00401]** Documentation of multiple instances

available

<span id="page-19-11"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-19-1"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-19-2"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-19-5"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-19-12"></span>**[SRS\_BSW\_00408]** All AUTOSAR Basic Software

<span id="page-19-13"></span>**[SRS\_BSW\_00409]** All production code error ID symbols

<span id="page-19-14"></span>**[SRS\_BSW\_00410]** Compiler switches shall have defined values

the API

<span id="page-19-16"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-19-3"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-19-15"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

implementation

specific naming rule

<span id="page-19-4"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00023\]](#page-82-4) [\[SWS\\_CanSM\\_00597\]](#page-81-4)

[\[SWS\\_CanSM\\_00498\]](#page-68-0) [\[SWS\\_CanSM\\_00522\]](#page-69-0) [\[SWS\\_CanSM\\_00605\]](#page-61-1) [\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00065\]](#page-97-3) [\[SWS\\_CanSM\\_00167\]](#page-97-4)

[\[SWS\\_CanSM\\_00065\]](#page-97-3) [\[SWS\\_CanSM\\_00167\]](#page-97-4)

**Requirement Description Satisfied by**

exclusively for one module shall be separated into a dedicated header file

SW-C shall report error events only after the Dem is fully operational.

parameter is implemented as const it should be placed into a separate

information is done within the Dem

interfaces shall be describable with the means of the SW-C Template

functions shall not be allowed to enter

template shall provide means to model the defined trigger conditions

consistency of data which is shared

documented in the BSW module

processing function(s) has to be executed in a specific order or

<span id="page-20-10"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_CanSM\\_00652\]](#page-112-1)

processing functions for read/receive and write/transmit data path

allowed to be called from task bodies provided by the BSW Scheduler

possibility to define RAM segments which are not to be initialized during

the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

5

21 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

of schedulable objects

between BSW modules

description template

initialized shall be configurable

<span id="page-20-16"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-20-4"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-20-13"></span>**[SRS\_BSW\_00417]** Software which is not part of the

<span id="page-20-17"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration

c-file

<span id="page-20-0"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

<span id="page-20-6"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

<span id="page-20-2"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-20-3"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-20-7"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

<span id="page-20-8"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and

<span id="page-20-9"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

sequence

<span id="page-20-11"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-20-12"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-20-5"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

<span id="page-20-14"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts

<span id="page-20-15"></span>**[SRS\_BSW\_00440]** The callback function invocation by

<span id="page-20-18"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-20-1"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

a wait state

4

[\[SWS\\_CanSM\\_00008\]](#page-14-4)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1) [\[SWS\\_CanSM\\_00664\]](#page-78-6)

**Requirement Description Satisfied by**

BSW Modules Implementing Autosar

requirements from other modules

Application Software shall return a

module shall return immediately

<span id="page-21-7"></span><span id="page-21-6"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_CanSM\\_00652\]](#page-112-1) **[SRS\_BSW\_00453]** BSW Modules shall be harmonized [\[SWS\\_CanSM\\_00652\]](#page-112-1)

if concurrent access to these

parameter of category DATA\_ REFERENCE shall be available.

to harmonize BSW Modules

software components shall be invoked by the Basis SW

<span id="page-21-11"></span>**[SRS\_BSW\_00458]** Classification of production errors [\[SWS\\_CanSM\\_00652\]](#page-112-1)

execute a service offered by a BSW module in different partitions

<span id="page-21-13"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_CanSM\\_00652\]](#page-112-1)

shall satisfy all interfaces requested

shall have unique requirement Id /

two files so that they only differ by the

by the generic module

cases of their letters

called by BswM or EcuM

production errors

production errors

production errors and extended

of production errors - the ability to heal from previously detected

errors with the same root cause.

5

22 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-21-0"></span>**[SRS\_BSW\_00447]** Standardizing Include file structure of

Service

<span id="page-21-3"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by Autosar

<span id="page-21-4"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

<span id="page-21-8"></span>**[SRS\_BSW\_00454]** An alternative interface without a

<span id="page-21-10"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-21-12"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-21-14"></span>**[SRS\_BSW\_00461]** Modules called by generic modules

<span id="page-21-15"></span>**[SRS\_BSW\_00462]** All Standardized Autosar Interfaces

number

<span id="page-21-17"></span>**[SRS\_BSW\_00465]** It shall not be allowed to name any

<span id="page-21-1"></span>**[SRS\_BSW\_00466]** Classification of extended production errors

<span id="page-21-18"></span>**[SRS\_BSW\_00467]** The init / deinit services shall only be

<span id="page-21-19"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-21-20"></span>**[SRS\_BSW\_00470]** Execution frequency of production error detection

<span id="page-21-22"></span>**[SRS\_BSW\_00472]** Avoid detection of two production

<span id="page-21-21"></span>**[SRS\_BSW\_00471]** Do not cause dead-locks on detection

prototypes

<span id="page-21-16"></span>**[SRS\_BSW\_00463]** Naming convention of callout

<span id="page-21-9"></span>**[SRS\_BSW\_00456]** A Header file shall be defined in order

<span id="page-21-5"></span>**[SRS\_BSW\_00451]** Hardware registers shall be protected

Std\_ReturnType

registers occur

<span id="page-21-2"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

CAN Transceiver

received PDUs

occurred reception

and interface shall be independent from underlying CAN Controller and

responsible for the dispatching of the

communication stack shall be notified by the CAN Interface about an

implemented by the CAN Interface

check for correct DLC of received

service to enable/disable L-PDU reception per CAN Controller

transmission request by an upper layer module to the desired CAN

transmission confirmation dispatcher

Tx-L-PDU enable/disable service per

network configuration independent interface for upper layers

be able to import information from CAN communication matrix.

interface to the static configuration information of the CAN Driver

interface to the static configuration information of the CAN Driver

implement an interface for

selection of configuration sets

service to change the CAN Controller

5

23 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

transmission request service

<span id="page-22-0"></span>**[SRS\_Can\_01001]** The CAN Interface implementation

<span id="page-22-1"></span>**[SRS\_Can\_01002]** The CAN Interface shall be

<span id="page-22-2"></span>**[SRS\_Can\_01003]** The appropriate higher

<span id="page-22-3"></span>**[SRS\_Can\_01004]** Software filtering shall be

<span id="page-22-4"></span>**[SRS\_Can\_01005]** The CAN Interface shall perform a

PDUs

<span id="page-22-5"></span>**[SRS\_Can\_01006]** The CAN Interface shall provide a

<span id="page-22-6"></span>**[SRS\_Can\_01007]** The CAN Interface shall dispatch the

controller

<span id="page-22-7"></span>**[SRS\_Can\_01008]** The CAN Interface shall provide a

<span id="page-22-8"></span>**[SRS\_Can\_01009]** The CAN Interface shall provide a

<span id="page-22-9"></span>**[SRS\_Can\_01011]** The CAN Interface shall provide a transmit buffer

<span id="page-22-10"></span>**[SRS\_Can\_01013]** The CAN Interface shall provide a

<span id="page-22-11"></span>**[SRS\_Can\_01014]** The CAN State Manager shall offer a

<span id="page-22-12"></span>**[SRS\_Can\_01015]** The CAN Interface configuration shall

<span id="page-22-13"></span>**[SRS\_Can\_01016]** The CAN Interface shall have an

<span id="page-22-14"></span>**[SRS\_Can\_01018]** The CAN Interface shall have an

<span id="page-22-15"></span>**[SRS\_Can\_01020]** The TX-Buffer shall be statically configurable

<span id="page-22-16"></span>**[SRS\_Can\_01021]** CAN The CAN Interface shall

initialization

<span id="page-22-17"></span>**[SRS\_Can\_01022]** The CAN Interface shall support the

<span id="page-22-18"></span>**[SRS\_Can\_01023]** The CAN Interface shall be initialized in a defined way.

<span id="page-22-19"></span>**[SRS\_Can\_01027]** The CAN Interface shall provide a

mode.

CAN Controller

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

service to query the CAN controller

bus-off state of a device to an upper

wake-up notification to the ECU State

general requirements for Basic Software Modules as specified in AUTOSAR\_SRS\_SPAL

Hardware independent interface.

CAN controllers of the same CAN

Standard Identifier and Extended

provided for the CAN Interface in the

dynamic selection of configuration

service to enable/disable interrupts of

dynamic transmission request service

transmission confirmation service

notification for controller wake-up

notification for bus-off state

Multiplex Transmission is used

consistency of received L-PDUs

5

24 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

service to change the CAN controller

configuration of the hardware

<span id="page-23-0"></span>**[SRS\_Can\_01028]** The CAN Interface shall provide a

state

layer

<span id="page-23-2"></span>**[SRS\_Can\_01032]** The CAN Interface shall report a

<span id="page-23-3"></span>**[SRS\_Can\_01033]** The CAN Driver shall fulfill the

<span id="page-23-4"></span>**[SRS\_Can\_01034]** The CAN Driver shall offer a

<span id="page-23-6"></span>**[SRS\_Can\_01036]** The Can Driver shall support

Manager

<span id="page-23-5"></span>**[SRS\_Can\_01035]** The CAN Driver shall support multiple

Identifier

<span id="page-23-7"></span>**[SRS\_Can\_01037]** The CAN driver shall allow the static

<span id="page-23-8"></span>**[SRS\_Can\_01038]** The bit timing of each CAN Controller

<span id="page-23-9"></span>**[SRS\_Can\_01039]** Hardware Object Handles shall be

<span id="page-23-10"></span>**[SRS\_Can\_01041]** The CAN Driver shall implement an

<span id="page-23-11"></span>**[SRS\_Can\_01042]** The CAN Driver shall support

sets

<span id="page-23-12"></span>**[SRS\_Can\_01043]** The CAN Driver shall provide a

<span id="page-23-13"></span>**[SRS\_Can\_01045]** The CAN Driver shall offer a

<span id="page-23-14"></span>**[SRS\_Can\_01049]** The CAN Driver shall provide a

<span id="page-23-15"></span>**[SRS\_Can\_01051]** The CAN Driver shall provide a

<span id="page-23-16"></span>**[SRS\_Can\_01053]** The CAN Driver shall provide a

<span id="page-23-17"></span>**[SRS\_Can\_01054]** The CAN Driver shall provide a

<span id="page-23-18"></span>**[SRS\_Can\_01055]** CAN Driver shall provide a

<span id="page-23-19"></span>**[SRS\_Can\_01058]** shall be configurable whether

mode.

events

<span id="page-23-20"></span>**[SRS\_Can\_01059]** The CAN Driver shall guarantee data

hardware unit

reception filter

shall be configurable

static configuration file.

interface for initialization

the CAN Controller.

reception indication service.

<span id="page-23-1"></span>**[SRS\_Can\_01029]** The CAN Interface shall report

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

bus-off automatically

dynamic TX Handles

15765-4 specifications

shall be configurable to be detected by polling or by an interrupt

shall be based on ISO 15765-2 and

shall be statically configurable to support either single or multiple connections in an optimizing way

identify each N-SDU with a unique

identify each N-PDU (also called L-SDU) with a unique identifier

statically configured to pad unused

shall be statically configured

implement an interface for

shall not be operational before initializing the module

shall support the ISO 15765-2

compliant with the CAN Interface

<span id="page-24-16"></span><span id="page-24-15"></span>**[SRS\_Can\_01082]** Error handling [\[SWS\\_CanSM\\_00652\]](#page-112-1) **[SRS\_Can\_01086]** Data padding value of unused bytes [\[SWS\\_CanSM\\_00652\]](#page-112-1)

> shall offer configuration parameters that are needed to configure the driver for a given bus and the supported notifications

support the configuration for more

5

25 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

addressing formats

module notifications

timeouts shall be statically configurable for each connection

<span id="page-24-0"></span>**[SRS\_Can\_01060]** The CAN driver shall not recover from

<span id="page-24-1"></span>**[SRS\_Can\_01061]** The CAN Interface shall provide

<span id="page-24-2"></span>**[SRS\_Can\_01062]** Each event for each CAN Controller

<span id="page-24-3"></span>**[SRS\_Can\_01065]** The AUTOSAR CAN Transport Layer

<span id="page-24-4"></span>**[SRS\_Can\_01066]** The AUTOSAR CAN Transport Layer

identifier.

<span id="page-24-6"></span>**[SRS\_Can\_01069]** CAN address information and N-SDU identifier mapping

<span id="page-24-5"></span>**[SRS\_Can\_01068]** The CAN Transport Layer shall

<span id="page-24-7"></span>**[SRS\_Can\_01071]** The CAN Transport Layer shall

<span id="page-24-8"></span>**[SRS\_Can\_01073]** The CAN Transport Layer shall be

<span id="page-24-9"></span>**[SRS\_Can\_01074]** The Transport connection properties

<span id="page-24-10"></span>**[SRS\_Can\_01075]** The CAN Transport Layer shall

bytes of PDU

initialization

<span id="page-24-11"></span>**[SRS\_Can\_01076]** The CAN Transport Layer services

<span id="page-24-12"></span>**[SRS\_Can\_01078]** The AUTOSAR CAN Transport Layer

<span id="page-24-13"></span>**[SRS\_Can\_01079]** The CAN Transport Layer shall be

<span id="page-24-14"></span>**[SRS\_Can\_01081]** The value of CAN Transport protocol

<span id="page-24-17"></span>**[SRS\_Can\_01090]** The bus transceiver driver package

<span id="page-24-18"></span>**[SRS\_Can\_01091]** The CAN bus transceiver driver shall

than one bus

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

support the compile time

"wakeup by bus" events

configuration of one notification to an upper layer for change notification for

provide an API to initialize the driver

support an API to send the addressed transceiver into its Standby mode

support an API to send the addressed transceiver into its Sleep mode

support an API to send the addressed transceiver into its Normal mode

support an API to read out the current operation mode of the transceiver of a specified bus within the ECU

support an API to read out the reason of the last wakeup of a specified bus

support the situation where a wakeup by bus occurs during the same time the transition to standby/sleep is in

support the AUTOSAR ECU state manager in a way that a safe system startup and shutdown is possible

the control communication to the transceiver and the reaction of the transceiver for correctness

handle the transceiver specific timing

interface layer between PDU Router and CAN Interface for CAN

messages needing transport protocol

shall be independent of its internal communication configuration

support an API to enable and disable the wakeup notification for each bus

5

26 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

transmit shall be guaranteed

requirements internally

<span id="page-25-0"></span>**[SRS\_Can\_01095]** The bus transceiver driver shall

<span id="page-25-1"></span>**[SRS\_Can\_01096]** The bus transceiver driver shall

<span id="page-25-3"></span>**[SRS\_Can\_01098]** The bus transceiver driver shall

<span id="page-25-4"></span>**[SRS\_Can\_01099]** The bus transceiver driver shall

<span id="page-25-5"></span>**[SRS\_Can\_01100]** The bus transceiver driver shall

<span id="page-25-6"></span>**[SRS\_Can\_01101]** The bus transceiver driver shall

<span id="page-25-7"></span>**[SRS\_Can\_01103]** The bus transceiver driver shall

<span id="page-25-8"></span>**[SRS\_Can\_01107]** The CAN Transceiver Driver shall

progress

<span id="page-25-10"></span>**[SRS\_Can\_01109]** The bus transceiver driver shall check

<span id="page-25-12"></span>**[SRS\_Can\_01111]** The CAN Transport Layer shall be the

<span id="page-25-13"></span>**[SRS\_Can\_01112]** The CAN Transport Layer interface

<span id="page-25-14"></span>**[SRS\_Can\_01114]** Data Consistency of L-PDUs to

<span id="page-25-15"></span>**[SRS\_Can\_01115]** The bus transceiver driver shall

separately

functionalities

<span id="page-25-11"></span>**[SRS\_Can\_01110]** CAN Bus Transceiver driver shall

<span id="page-25-9"></span>**[SRS\_Can\_01108]** The bus transceiver driver shall

within the ECU

internally

<span id="page-25-2"></span>**[SRS\_Can\_01097]** CAN Bus Transceiver driver API shall be synchronous

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

shall be able to manage both normal and extended modes in parallel

layer between the underlying CAN Driver(s) and CAN transceiver Driver(s) and Upper Layers

situation where a wakeup by bus occurs during the same time the transition to standby/sleep is in

lose messages in receive direction

provide a procedural interface to read out data of single CAN messages by upper layers (Polling mechanism)

provide the possibility to have polling and callback notification mechanism

detect notification events message object specific by CAN-Interrupt and

or several TX Hardware Objects

provide a service to check for validation of a CAN wake-up event

provide one callback function for lower layer ICU Driver for wake up by

offer a CAN Controller specific interface for initialization

Standard (11bit) and Extended (29bit)

Standard (11bit) and Extended (29bit) Identifiers at same time on one

5

27 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

multiplexed transmission

produce 100% bus load

<span id="page-26-0"></span>**[SRS\_Can\_01116]** The AUTOSAR CAN Transport Layer

<span id="page-26-1"></span>**[SRS\_Can\_01121]** CAN Interface shall be the interface

<span id="page-26-2"></span>**[SRS\_Can\_01122]** The CAN driver shall support the

progress

<span id="page-26-3"></span>**[SRS\_Can\_01125]** The CAN stack shall ensure not to

<span id="page-26-4"></span>**[SRS\_Can\_01126]** The CAN stack shall be able to

<span id="page-26-5"></span>**[SRS\_Can\_01129]** The CAN Interface module shall

<span id="page-26-6"></span>**[SRS\_Can\_01130]** Receive Status Interface of CAN Interface

<span id="page-26-7"></span>**[SRS\_Can\_01131]** The CAN Interface module shall

<span id="page-26-8"></span>**[SRS\_Can\_01132]** The CAN driver shall be able to

<span id="page-26-9"></span>**[SRS\_Can\_01134]** The CAN Driver shall support

polling

<span id="page-26-10"></span>**[SRS\_Can\_01135]** It shall be possible to configure one

<span id="page-26-12"></span>**[SRS\_Can\_01138]** The CAN Bus Transceiver Driver shall

bus events

<span id="page-26-13"></span>**[SRS\_Can\_01139]** The CAN Interface and Driver shall

<span id="page-26-14"></span>**[SRS\_Can\_01140]** The CAN Interface shall support both

Identifiers

<span id="page-26-15"></span>**[SRS\_Can\_01141]** The CAN Interface shall support both

network

<span id="page-26-11"></span>**[SRS\_Can\_01136]** The CAN Interface module shall

in parallel

[\[SWS\\_CanSM\\_00062\]](#page-83-4) [\[SWS\\_CanSM\\_00065\]](#page-97-3) [\[SWS\\_CanSM\\_00167\]](#page-97-4) [\[SWS\\_CanSM\\_00182\]](#page-84-2) [\[SWS\\_CanSM\\_00183\]](#page-84-3) [\[SWS\\_CanSM\\_00186\]](#page-85-0) [\[SWS\\_CanSM\\_00187\]](#page-85-1) [\[SWS\\_CanSM\\_00188\]](#page-85-2) [\[SWS\\_CanSM\\_00266\]](#page-40-0) [\[SWS\\_CanSM\\_00278\]](#page-40-1) [\[SWS\\_CanSM\\_00282\]](#page-85-3) [\[SWS\\_CanSM\\_00284\]](#page-40-2) [\[SWS\\_CanSM\\_00360\]](#page-85-4) [\[SWS\\_CanSM\\_00369\]](#page-84-4) [\[SWS\\_CanSM\\_00370\]](#page-84-5) [\[SWS\\_CanSM\\_00371\]](#page-85-5) [\[SWS\\_CanSM\\_00372\]](#page-85-6) [\[SWS\\_CanSM\\_00385\]](#page-40-3) [\[SWS\\_CanSM\\_00399\]](#page-92-1) [\[SWS\\_CanSM\\_00410\]](#page-93-1) [\[SWS\\_CanSM\\_00422\]](#page-40-4) [\[SWS\\_CanSM\\_00423\]](#page-41-4) [\[SWS\\_CanSM\\_00425\]](#page-42-5) [\[SWS\\_CanSM\\_00426\]](#page-42-6) [\[SWS\\_CanSM\\_00427\]](#page-43-4) [\[SWS\\_CanSM\\_00428\]](#page-40-5) [\[SWS\\_CanSM\\_00429\]](#page-43-5) [\[SWS\\_CanSM\\_00430\]](#page-44-2) [\[SWS\\_CanSM\\_00431\]](#page-43-6) [\[SWS\\_CanSM\\_00432\]](#page-45-4) [\[SWS\\_CanSM\\_00433\]](#page-45-5) [\[SWS\\_CanSM\\_00434\]](#page-45-6) [\[SWS\\_CanSM\\_00436\]](#page-49-1) [\[SWS\\_CanSM\\_00437\]](#page-49-2) [\[SWS\\_CanSM\\_00438\]](#page-51-0) [\[SWS\\_CanSM\\_00439\]](#page-51-1) [\[SWS\\_CanSM\\_00440\]](#page-51-2) [\[SWS\\_CanSM\\_00441\]](#page-51-3) [\[SWS\\_CanSM\\_00442\]](#page-52-0) [\[SWS\\_CanSM\\_00443\]](#page-51-4) [\[SWS\\_CanSM\\_00444\]](#page-52-1) [\[SWS\\_CanSM\\_00445\]](#page-52-2) [\[SWS\\_CanSM\\_00446\]](#page-52-3) [\[SWS\\_CanSM\\_00447\]](#page-52-4) [\[SWS\\_CanSM\\_00448\]](#page-53-0) [\[SWS\\_CanSM\\_00449\]](#page-53-1) [\[SWS\\_CanSM\\_00450\]](#page-53-2) [\[SWS\\_CanSM\\_00451\]](#page-53-3) [\[SWS\\_CanSM\\_00452\]](#page-53-4) [\[SWS\\_CanSM\\_00453\]](#page-54-0) [\[SWS\\_CanSM\\_00454\]](#page-54-1) [\[SWS\\_CanSM\\_00455\]](#page-54-2) [\[SWS\\_CanSM\\_00456\]](#page-54-3) [\[SWS\\_CanSM\\_00457\]](#page-54-4) [\[SWS\\_CanSM\\_00458\]](#page-55-0) [\[SWS\\_CanSM\\_00459\]](#page-55-1) [\[SWS\\_CanSM\\_00460\]](#page-55-2) [\[SWS\\_CanSM\\_00461\]](#page-55-3) [\[SWS\\_CanSM\\_00462\]](#page-55-4) [\[SWS\\_CanSM\\_00464\]](#page-57-0) [\[SWS\\_CanSM\\_00465\]](#page-57-1) [\[SWS\\_CanSM\\_00466\]](#page-57-2) [\[SWS\\_CanSM\\_00467\]](#page-57-3) [\[SWS\\_CanSM\\_00468\]](#page-57-4) [\[SWS\\_CanSM\\_00469\]](#page-58-0) [\[SWS\\_CanSM\\_00470\]](#page-58-1) [\[SWS\\_CanSM\\_00471\]](#page-58-2) [\[SWS\\_CanSM\\_00472\]](#page-58-3) [\[SWS\\_CanSM\\_00473\]](#page-59-0) [\[SWS\\_CanSM\\_00474\]](#page-59-1) [\[SWS\\_CanSM\\_00475\]](#page-59-2) [\[SWS\\_CanSM\\_00476\]](#page-59-3) [\[SWS\\_CanSM\\_00477\]](#page-60-0) [\[SWS\\_CanSM\\_00478\]](#page-60-1) [\[SWS\\_CanSM\\_00479\]](#page-60-2) [\[SWS\\_CanSM\\_00483\]](#page-63-1) [\[SWS\\_CanSM\\_00484\]](#page-64-0) [\[SWS\\_CanSM\\_00485\]](#page-64-1) [\[SWS\\_CanSM\\_00486\]](#page-64-2) [\[SWS\\_CanSM\\_00487\]](#page-64-3) [\[SWS\\_CanSM\\_00488\]](#page-65-0) [\[SWS\\_CanSM\\_00489\]](#page-65-1) [\[SWS\\_CanSM\\_00490\]](#page-65-2) [\[SWS\\_CanSM\\_00491\]](#page-65-3) [\[SWS\\_CanSM\\_00492\]](#page-65-4) [\[SWS\\_CanSM\\_00493\]](#page-66-0) [\[SWS\\_CanSM\\_00494\]](#page-66-1) [\[SWS\\_CanSM\\_00496\]](#page-67-1) [\[SWS\\_CanSM\\_00497\]](#page-67-2) [\[SWS\\_CanSM\\_00499\]](#page-42-7) [\[SWS\\_CanSM\\_00500\]](#page-68-1) [\[SWS\\_CanSM\\_00502\]](#page-89-0) [\[SWS\\_CanSM\\_00503\]](#page-89-1) [\[SWS\\_CanSM\\_00504\]](#page-89-2) [\[SWS\\_CanSM\\_00505\]](#page-89-3) [\[SWS\\_CanSM\\_00506\]](#page-89-4) [\[SWS\\_CanSM\\_00507\]](#page-68-2) [\[SWS\\_CanSM\\_00508\]](#page-69-1) [\[SWS\\_CanSM\\_00509\]](#page-69-2) [\[SWS\\_CanSM\\_00510\]](#page-69-3) [\[SWS\\_CanSM\\_00511\]](#page-69-4) [\[SWS\\_CanSM\\_00512\]](#page-70-0) [\[SWS\\_CanSM\\_00514\]](#page-70-1) [\[SWS\\_CanSM\\_00515\]](#page-70-2) [\[SWS\\_CanSM\\_00517\]](#page-71-0) [\[SWS\\_CanSM\\_00518\]](#page-71-1) [\[SWS\\_CanSM\\_00521\]](#page-69-5) [\[SWS\\_CanSM\\_00524\]](#page-75-0) [\[SWS\\_CanSM\\_00525\]](#page-75-1) [\[SWS\\_CanSM\\_00526\]](#page-76-0) [\[SWS\\_CanSM\\_00527\]](#page-76-1) [\[SWS\\_CanSM\\_00528\]](#page-68-3) [\[SWS\\_CanSM\\_00529\]](#page-76-2) [\[SWS\\_CanSM\\_00530\]](#page-89-5) [\[SWS\\_CanSM\\_00531\]](#page-76-3) [\[SWS\\_CanSM\\_00532\]](#page-76-4) [\[SWS\\_CanSM\\_00533\]](#page-77-0) [\[SWS\\_CanSM\\_00534\]](#page-77-1) [\[SWS\\_CanSM\\_00535\]](#page-77-2) [\[SWS\\_CanSM\\_00538\]](#page-45-7) [\[SWS\\_CanSM\\_00540\]](#page-44-3) [\[SWS\\_CanSM\\_00541\]](#page-45-8) [\[SWS\\_CanSM\\_00542\]](#page-77-3) [\[SWS\\_CanSM\\_00543\]](#page-77-4) [\[SWS\\_CanSM\\_00550\]](#page-45-9) [\[SWS\\_CanSM\\_00555\]](#page-84-6) 5

4

5

28 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Requirement Description Satisfied by**

network abstract API to upper layer

<span id="page-27-0"></span>**[SRS\_Can\_01142]** The CAN State Manager shall offer a

4 [\[SWS\\_CanSM\\_00556\]](#page-59-4) [\[SWS\\_CanSM\\_00557\]](#page-60-3) [\[SWS\\_CanSM\\_00558\]](#page-64-4) [\[SWS\\_CanSM\\_00561\]](#page-88-4) [\[SWS\\_CanSM\\_00569\]](#page-89-6) [\[SWS\\_CanSM\\_00570\]](#page-89-7) [\[SWS\\_CanSM\\_00576\]](#page-72-0) [\[SWS\\_CanSM\\_00577\]](#page-72-1) [\[SWS\\_CanSM\\_00578\]](#page-73-0) [\[SWS\\_CanSM\\_00579\]](#page-73-1) [\[SWS\\_CanSM\\_00580\]](#page-73-2) [\[SWS\\_CanSM\\_00581\]](#page-73-3) [\[SWS\\_CanSM\\_00582\]](#page-73-4) [\[SWS\\_CanSM\\_00584\]](#page-71-2) [\[SWS\\_CanSM\\_00600\]](#page-62-0) [\[SWS\\_CanSM\\_00602\]](#page-62-1) [\[SWS\\_CanSM\\_00603\]](#page-62-2) [\[SWS\\_CanSM\\_00604\]](#page-61-2) [\[SWS\\_CanSM\\_00607\]](#page-42-8) [\[SWS\\_CanSM\\_00608\]](#page-42-9) [\[SWS\\_CanSM\\_00623\]](#page-46-1) [\[SWS\\_CanSM\\_00624\]](#page-46-2) [\[SWS\\_CanSM\\_00625\]](#page-47-0) [\[SWS\\_CanSM\\_00626\]](#page-47-1) [\[SWS\\_CanSM\\_00627\]](#page-47-2) [\[SWS\\_CanSM\\_00628\]](#page-47-3) [\[SWS\\_CanSM\\_00629\]](#page-47-4) [\[SWS\\_CanSM\\_00630\]](#page-48-0) [\[SWS\\_CanSM\\_00631\]](#page-48-1) [\[SWS\\_CanSM\\_00632\]](#page-48-2) [\[SWS\\_CanSM\\_00633\]](#page-48-3) [\[SWS\\_CanSM\\_00634\]](#page-48-4) [\[SWS\\_CanSM\\_00635\]](#page-41-5) [\[SWS\\_CanSM\\_00636\]](#page-70-3) [\[SWS\\_CanSM\\_00639\]](#page-75-2) [\[SWS\\_CanSM\\_00641\]](#page-75-3) [\[SWS\\_CanSM\\_00642\]](#page-75-4) [\[SWS\\_CanSM\\_00651\]](#page-44-4) [\[SWS\\_CanSM\\_00653\]](#page-68-4) [\[SWS\\_CanSM\\_00667\]](#page-40-6)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00600\]](#page-62-0) [\[SWS\\_CanSM\\_00602\]](#page-62-1) [\[SWS\\_CanSM\\_00603\]](#page-62-2) [\[SWS\\_CanSM\\_00604\]](#page-61-2) [\[SWS\\_CanSM\\_00606\]](#page-43-7) [\[SWS\\_CanSM\\_00637\]](#page-99-1)

[\[SWS\\_CanSM\\_00062\]](#page-83-4) [\[SWS\\_CanSM\\_00065\]](#page-97-3) [\[SWS\\_CanSM\\_00167\]](#page-97-4) [\[SWS\\_CanSM\\_00182\]](#page-84-2) [\[SWS\\_CanSM\\_00183\]](#page-84-3) [\[SWS\\_CanSM\\_00369\]](#page-84-4) [\[SWS\\_CanSM\\_00370\]](#page-84-5) [\[SWS\\_CanSM\\_00396\]](#page-91-4) [\[SWS\\_CanSM\\_00397\]](#page-92-2) [\[SWS\\_CanSM\\_00398\]](#page-92-3) [\[SWS\\_CanSM\\_00399\]](#page-92-1) [\[SWS\\_CanSM\\_00400\]](#page-92-4) [\[SWS\\_CanSM\\_00401\]](#page-93-2) [\[SWS\\_CanSM\\_00410\]](#page-93-1) [\[SWS\\_CanSM\\_00411\]](#page-93-3) [\[SWS\\_CanSM\\_00412\]](#page-93-4) [\[SWS\\_CanSM\\_00413\]](#page-94-2) [\[SWS\\_CanSM\\_00414\]](#page-94-3) [\[SWS\\_CanSM\\_00415\]](#page-94-4) [\[SWS\\_CanSM\\_00416\]](#page-94-5) [\[SWS\\_CanSM\\_00417\]](#page-95-1) [\[SWS\\_CanSM\\_00418\]](#page-95-2) [\[SWS\\_CanSM\\_00419\]](#page-95-3) [\[SWS\\_CanSM\\_00420\]](#page-95-4) [\[SWS\\_CanSM\\_00421\]](#page-95-5) [\[SWS\\_CanSM\\_00423\]](#page-41-4) [\[SWS\\_CanSM\\_00425\]](#page-42-5) [\[SWS\\_CanSM\\_00426\]](#page-42-6) [\[SWS\\_CanSM\\_00427\]](#page-43-4) [\[SWS\\_CanSM\\_00428\]](#page-40-5) [\[SWS\\_CanSM\\_00429\]](#page-43-5) [\[SWS\\_CanSM\\_00430\]](#page-44-2) [\[SWS\\_CanSM\\_00431\]](#page-43-6) [\[SWS\\_CanSM\\_00432\]](#page-45-4) [\[SWS\\_CanSM\\_00433\]](#page-45-5) [\[SWS\\_CanSM\\_00434\]](#page-45-6) [\[SWS\\_CanSM\\_00436\]](#page-49-1) [\[SWS\\_CanSM\\_00437\]](#page-49-2) [\[SWS\\_CanSM\\_00438\]](#page-51-0) [\[SWS\\_CanSM\\_00439\]](#page-51-1) [\[SWS\\_CanSM\\_00440\]](#page-51-2) [\[SWS\\_CanSM\\_00441\]](#page-51-3) [\[SWS\\_CanSM\\_00442\]](#page-52-0) [\[SWS\\_CanSM\\_00443\]](#page-51-4) [\[SWS\\_CanSM\\_00444\]](#page-52-1) [\[SWS\\_CanSM\\_00445\]](#page-52-2) [\[SWS\\_CanSM\\_00446\]](#page-52-3) [\[SWS\\_CanSM\\_00447\]](#page-52-4) [\[SWS\\_CanSM\\_00448\]](#page-53-0) [\[SWS\\_CanSM\\_00449\]](#page-53-1) [\[SWS\\_CanSM\\_00450\]](#page-53-2) [\[SWS\\_CanSM\\_00451\]](#page-53-3) [\[SWS\\_CanSM\\_00452\]](#page-53-4) [\[SWS\\_CanSM\\_00453\]](#page-54-0) [\[SWS\\_CanSM\\_00454\]](#page-54-1) [\[SWS\\_CanSM\\_00455\]](#page-54-2) [\[SWS\\_CanSM\\_00456\]](#page-54-3) [\[SWS\\_CanSM\\_00457\]](#page-54-4) [\[SWS\\_CanSM\\_00458\]](#page-55-0) [\[SWS\\_CanSM\\_00459\]](#page-55-1) [\[SWS\\_CanSM\\_00460\]](#page-55-2) [\[SWS\\_CanSM\\_00461\]](#page-55-3) [\[SWS\\_CanSM\\_00462\]](#page-55-4) [\[SWS\\_CanSM\\_00464\]](#page-57-0) [\[SWS\\_CanSM\\_00465\]](#page-57-1) [\[SWS\\_CanSM\\_00466\]](#page-57-2) [\[SWS\\_CanSM\\_00467\]](#page-57-3) [\[SWS\\_CanSM\\_00468\]](#page-57-4) 5

4

5

29 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Requirement Description Satisfied by**

<span id="page-28-2"></span>**[SRS\_Can\_01143]** The CAN State Manager shall

<span id="page-28-1"></span>**[SRS\_Can\_01144]** The CAN State Manager shall

recovery time

initialization.

<span id="page-28-0"></span>**[SRS\_Can\_01145]** The CAN State Manager shall control

support a configurable BusOff

implement an interface for

the assigned CAN Devices

4 [\[SWS\\_CanSM\\_00469\]](#page-58-0) [\[SWS\\_CanSM\\_00470\]](#page-58-1) [\[SWS\\_CanSM\\_00471\]](#page-58-2) [\[SWS\\_CanSM\\_00472\]](#page-58-3) [\[SWS\\_CanSM\\_00473\]](#page-59-0) [\[SWS\\_CanSM\\_00474\]](#page-59-1) [\[SWS\\_CanSM\\_00475\]](#page-59-2) [\[SWS\\_CanSM\\_00476\]](#page-59-3) [\[SWS\\_CanSM\\_00477\]](#page-60-0) [\[SWS\\_CanSM\\_00478\]](#page-60-1) [\[SWS\\_CanSM\\_00479\]](#page-60-2) [\[SWS\\_CanSM\\_00483\]](#page-63-1) [\[SWS\\_CanSM\\_00484\]](#page-64-0) [\[SWS\\_CanSM\\_00485\]](#page-64-1) [\[SWS\\_CanSM\\_00486\]](#page-64-2) [\[SWS\\_CanSM\\_00487\]](#page-64-3) [\[SWS\\_CanSM\\_00488\]](#page-65-0) [\[SWS\\_CanSM\\_00489\]](#page-65-1) [\[SWS\\_CanSM\\_00490\]](#page-65-2) [\[SWS\\_CanSM\\_00491\]](#page-65-3) [\[SWS\\_CanSM\\_00492\]](#page-65-4) [\[SWS\\_CanSM\\_00493\]](#page-66-0) [\[SWS\\_CanSM\\_00494\]](#page-66-1) [\[SWS\\_CanSM\\_00496\]](#page-67-1) [\[SWS\\_CanSM\\_00497\]](#page-67-2) [\[SWS\\_CanSM\\_00499\]](#page-42-7) [\[SWS\\_CanSM\\_00500\]](#page-68-1) [\[SWS\\_CanSM\\_00507\]](#page-68-2) [\[SWS\\_CanSM\\_00508\]](#page-69-1) [\[SWS\\_CanSM\\_00509\]](#page-69-2) [\[SWS\\_CanSM\\_00510\]](#page-69-3) [\[SWS\\_CanSM\\_00511\]](#page-69-4) [\[SWS\\_CanSM\\_00512\]](#page-70-0) [\[SWS\\_CanSM\\_00514\]](#page-70-1) [\[SWS\\_CanSM\\_00515\]](#page-70-2) [\[SWS\\_CanSM\\_00517\]](#page-71-0) [\[SWS\\_CanSM\\_00518\]](#page-71-1) [\[SWS\\_CanSM\\_00521\]](#page-69-5) [\[SWS\\_CanSM\\_00524\]](#page-75-0) [\[SWS\\_CanSM\\_00525\]](#page-75-1) [\[SWS\\_CanSM\\_00526\]](#page-76-0) [\[SWS\\_CanSM\\_00527\]](#page-76-1) [\[SWS\\_CanSM\\_00528\]](#page-68-3) [\[SWS\\_CanSM\\_00529\]](#page-76-2) [\[SWS\\_CanSM\\_00531\]](#page-76-3) [\[SWS\\_CanSM\\_00532\]](#page-76-4) [\[SWS\\_CanSM\\_00533\]](#page-77-0) [\[SWS\\_CanSM\\_00534\]](#page-77-1) [\[SWS\\_CanSM\\_00535\]](#page-77-2) [\[SWS\\_CanSM\\_00538\]](#page-45-7) [\[SWS\\_CanSM\\_00540\]](#page-44-3) [\[SWS\\_CanSM\\_00541\]](#page-45-8) [\[SWS\\_CanSM\\_00542\]](#page-77-3) [\[SWS\\_CanSM\\_00543\]](#page-77-4) [\[SWS\\_CanSM\\_00546\]](#page-95-6) [\[SWS\\_CanSM\\_00550\]](#page-45-9) [\[SWS\\_CanSM\\_00555\]](#page-84-6) [\[SWS\\_CanSM\\_00556\]](#page-59-4) [\[SWS\\_CanSM\\_00557\]](#page-60-3) [\[SWS\\_CanSM\\_00558\]](#page-64-4) [\[SWS\\_CanSM\\_00560\]](#page-40-7) [\[SWS\\_CanSM\\_00576\]](#page-72-0) [\[SWS\\_CanSM\\_00577\]](#page-72-1) [\[SWS\\_CanSM\\_00578\]](#page-73-0) [\[SWS\\_CanSM\\_00579\]](#page-73-1) [\[SWS\\_CanSM\\_00580\]](#page-73-2) [\[SWS\\_CanSM\\_00581\]](#page-73-3) [\[SWS\\_CanSM\\_00582\]](#page-73-4) [\[SWS\\_CanSM\\_00584\]](#page-71-2) [\[SWS\\_CanSM\\_00600\]](#page-62-0) [\[SWS\\_CanSM\\_00602\]](#page-62-1) [\[SWS\\_CanSM\\_00603\]](#page-62-2) [\[SWS\\_CanSM\\_00604\]](#page-61-2) [\[SWS\\_CanSM\\_00607\]](#page-42-8) [\[SWS\\_CanSM\\_00608\]](#page-42-9) [\[SWS\\_CanSM\\_00609\]](#page-86-1) [\[SWS\\_CanSM\\_00610\]](#page-87-1) [\[SWS\\_CanSM\\_00611\]](#page-86-2) [\[SWS\\_CanSM\\_00612\]](#page-86-3) [\[SWS\\_CanSM\\_00613\]](#page-86-4) [\[SWS\\_CanSM\\_00616\]](#page-86-5) [\[SWS\\_CanSM\\_00617\]](#page-86-6) [\[SWS\\_CanSM\\_00618\]](#page-87-2) [\[SWS\\_CanSM\\_00619\]](#page-87-3) [\[SWS\\_CanSM\\_00620\]](#page-87-4) [\[SWS\\_CanSM\\_00621\]](#page-87-5) [\[SWS\\_CanSM\\_00622\]](#page-87-6) [\[SWS\\_CanSM\\_00623\]](#page-46-1) [\[SWS\\_CanSM\\_00624\]](#page-46-2) [\[SWS\\_CanSM\\_00625\]](#page-47-0) [\[SWS\\_CanSM\\_00626\]](#page-47-1) [\[SWS\\_CanSM\\_00627\]](#page-47-2) [\[SWS\\_CanSM\\_00628\]](#page-47-3) [\[SWS\\_CanSM\\_00629\]](#page-47-4) [\[SWS\\_CanSM\\_00630\]](#page-48-0) [\[SWS\\_CanSM\\_00631\]](#page-48-1) [\[SWS\\_CanSM\\_00632\]](#page-48-2) [\[SWS\\_CanSM\\_00633\]](#page-48-3) [\[SWS\\_CanSM\\_00634\]](#page-48-4) [\[SWS\\_CanSM\\_00636\]](#page-70-3) [\[SWS\\_CanSM\\_00638\]](#page-41-6) [\[SWS\\_CanSM\\_00639\]](#page-75-2) [\[SWS\\_CanSM\\_00641\]](#page-75-3) [\[SWS\\_CanSM\\_00642\]](#page-75-4) [\[SWS\\_CanSM\\_00651\]](#page-44-4) [\[SWS\\_CanSM\\_00653\]](#page-68-4) [\[SWS\\_CanSM\\_00668\]](#page-96-2) [\[SWS\\_CanSM\\_00669\]](#page-96-3) [\[SWS\\_CanSM\\_00670\]](#page-96-4) [\[SWS\\_CanSM\\_91004\]](#page-96-5)

[\[SWS\\_CanSM\\_00600\]](#page-62-0) [\[SWS\\_CanSM\\_00602\]](#page-62-1) [\[SWS\\_CanSM\\_00603\]](#page-62-2) [\[SWS\\_CanSM\\_00604\]](#page-61-2) [\[SWS\\_CanSM\\_00606\]](#page-43-7) [\[SWS\\_CanSM\\_00637\]](#page-99-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

4

**Requirement Description Satisfied by**

<span id="page-29-0"></span>**[SRS\_Can\_01146]** The CAN State Manager shall contain

<span id="page-29-1"></span>**[SRS\_Can\_01147]** The CAN Driver shall not support remote frames

a CAN BusOff recovery algorithm for

5

30 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

each used CAN Controller

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00656\]](#page-80-2)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00435\]](#page-44-5) [\[SWS\\_CanSM\\_00516\]](#page-71-3) [\[SWS\\_CanSM\\_00539\]](#page-44-6) [\[SWS\\_CanSM\\_00644\]](#page-90-3) [\[SWS\\_CanSM\\_00645\]](#page-90-4) [\[SWS\\_CanSM\\_00646\]](#page-79-2) [\[SWS\\_CanSM\\_00647\]](#page-44-7) [\[SWS\\_CanSM\\_00648\]](#page-71-4) [\[SWS\\_CanSM\\_00649\]](#page-79-3) [\[SWS\\_CanSM\\_00650\]](#page-80-1)

[\[SWS\\_CanSM\\_00658\]](#page-41-7) [\[SWS\\_CanSM\\_91001\]](#page-83-2)

**Requirement Description Satisfied by**

shall provide a service to enable dynamic setting of protocol

support full-duplex communication for

service to check for a CAN Wake-up

first message which is sent on the bus is a Wakeup Frame (WUF) in the

shall offer configuration parameters that are required to configure the driver for partial networking

support the selection of configuration

support wake up events by a Remote Wake-up Pattern (RWUP) or Remote Wake-up Frame (RWUF) if partial networking is supported by the

provide an API for clearing the WUF bit in the tranceiver hardware

offline active mode for ECU passive

case of partial networking

tranceiver hardware

dynamic RX Handles

CAN and CAN FD frames

implement an interface for

shall support classic CAN and CAN FD communication as specified by

The Communication Manager shall initiate the wake-up and keep awake

The number and names of main states and the transitions between main states shall be standardized.

5

31 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-30-2"></span>**[SRS\_Can\_01148]** The AUTOSAR CAN Transport Layer

parameters

TP channels

<span id="page-30-3"></span>**[SRS\_Can\_01149]** The CAN Transport Layer shall

<span id="page-30-4"></span>**[SRS\_Can\_01151]** The CAN Interface shall provide a

event.

<span id="page-30-5"></span>**[SRS\_Can\_01153]** The Tx-Filter shall ensure, that the

<span id="page-30-6"></span>**[SRS\_Can\_01154]** The bus transceiver driver package

<span id="page-30-7"></span>**[SRS\_Can\_01155]** The bus transceiver driver shall

sets

<span id="page-30-8"></span>**[SRS\_Can\_01156]** The bus transceiver driver shall

<span id="page-30-9"></span>**[SRS\_Can\_01157]** The bus transceiver driver shall

<span id="page-30-1"></span>**[SRS\_Can\_01158]** The CAN stack shall provide a TX

mode

<span id="page-30-10"></span>**[SRS\_Can\_01159]** The CAN Interface shall provide

<span id="page-30-12"></span>**[SRS\_Can\_01161]** The CAN Driver shall not support remote frames

<span id="page-30-13"></span>**[SRS\_Can\_01162]** CAN Interface shall support classic

<span id="page-30-14"></span>**[SRS\_Can\_01163]** The AUTOSAR CAN Transport Layer

<span id="page-30-0"></span>**[SRS\_Can\_01164]** The CAN State Manager shall

<span id="page-30-15"></span>**[SRS\_ModeMgm\_-**

<span id="page-30-16"></span>**[SRS\_ModeMgm\_-**

**00049]**

**09001]**

ISO 15765-2

de-initialization.

physical channels

<span id="page-30-11"></span>**[SRS\_Can\_01160]** Padding of bytes due to discrete CAN FD DLC

4

ECU shutdown shall be forced [\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00063\]](#page-84-7) [\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

The ECU State Manager shall provide the ability to execute external, statically-configured code at each transition between ECU states

The ECU State Manager shall provide an API to query the current

It shall be possible to limit

for each physical channel

The Watchdog Manager shall support multiple watchdog instances

communication modes independently

The Communication Manager shall coordinate multiple communication

The Communication Manager shall provide an API allowing collecting communication requests

The Communication Manager shall support two communication modes for each physical channel

The Communication Manager shall provide an API which allows application to query the current communication mode

The Communication Manager shall

communication request after wakeup

The Communication Manager shall be able to prevent waking up physical

Relationship between users and physical channels shall be configurable at pre compile time

The ECU State Manager module shall start a timeout after receiving a

Storing the wake-up reasons shall be

Selection of wake-up sources shall

An API to query the reset reason

API for selecting the sleep mode shall

ECU State Manager shall take over control after OS shutdown

5

32 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

provide an indication of communication mode changes

The Minimum duration of

shall be configurable

wake-up indication

be configurable

shall be provided

be provided

channels

available

Each physical channel shall be controlled by an independent communication mode

ECU state

requests

<span id="page-31-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-9"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-11"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-12"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-13"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-14"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-15"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-16"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-17"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-18"></span>**[SRS\_ModeMgm\_-**

<span id="page-31-19"></span>**[SRS\_ModeMgm\_-**

**09009]**

**09017]**

**09028]**

**09071]**

**09072]**

**09078]**

**09080]**

**09081]**

**09083]**

**09084]**

**09085]**

**09087]**

**09089]**

**09090]**

**09097]**

**09098]**

**09100]**

**09101]**

**09102]**

**09104]**

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

an initialization service

disabling of watchdog

supervised entities

of the Watchdog Manager

The Watchdog Manager shall cyclically check the periodicity of the

Initialization of Basic Software modules shall be done

Starting/invoking the shutdown process shall be provided

The ECU State Manager shall include a mechanism to evaluate the condition to stay in the RUN state

Requesting and releasing the RUN

The ECU State Manager shall provide a mechanism to enter a step by step decreasing power mode

Several sleep modes shall be

Configuration of initialization process of Basic Software modules shall be

Configuration of users of the ECU

An API for querying the wake-up reason shall be provided

The ECU State Manager shall de-initialize Basic Software modules where appropriate during the

Several shutdown targets shall be

It shall be possible to assign Network Management to physical channels

It shall be possible to assign physical channels to the Communication

The ECU State Manager shall be the receiver of all wake-up events

The Communication Manager shall be able to configure the physical channel wake-up prevention

5

33 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

The Watchdog Manager shall provide a service allowing the Update temporal program flow monitoring

state shall be provided

available

available

State Manager

shutdown process

supported

Manager

The list of entities supervised by the Watchdog Manager shall be configurable at pre-compile time

The Watchdog Manager shall provide

The watchdog Manager shall provide a service interface, to select a mode

It shall be possible to prohibit the

<span id="page-32-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-9"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-11"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-12"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-13"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-14"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-15"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-16"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-17"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-18"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-19"></span>**[SRS\_ModeMgm\_-**

<span id="page-32-20"></span>**[SRS\_ModeMgm\_-**

**09106]**

**09107]**

**09109]**

**09110]**

**09112]**

**09113]**

**09114]**

**09115]**

**09116]**

**09118]**

**09119]**

**09120]**

**09122]**

**09125]**

**09126]**

**09127]**

**09128]**

**09132]**

**09133]**

**09136]**

**09141]**

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

Wake-sleep operation shall be

Configuration of time triggered increased inoperation shall be

Configuration of de-initialization process of Basic Software modules

The Communication Manager shall provide an API for querying the requested communication mode

The Communication Manager shall provide a counter for inhibited communication requests

It shall be provided an API to retrieve the number of inhibited "Full Communication" mode requests

The Watchdog Manager shall support Post build time and mode dependent selectable configuration sets for the

The Watchdog Manager shall report failure of temporal or program flow

The Watchdog Manager shall provide the indication of failed temporal

The Watchdog Manager shall reset the triggering condition in the Watchdog Driver in Case of temporal

The Watchdog Manager shall be able to notify the software of an upcoming

It shall be possible to configure a delay before provoking a watchdog

Shutdown synchronization for SW-Components shall be supported

The ECU State Manager shall provide services to request and release the POST-RUN state

The ECU State Manager shall evaluate the condition to stay in the

The Communication Manager shall support users that are connected to

The Watchdog Manager shall be able to immediately reset the MCU

5

34 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

It shall be possible to revoke a communication mode limitation, independently for each physical

monitoring

supported

provided

channel

Watchdog Manager

monitoring to DEM

monitoring

failure

reset

watchdog reset

POST-RUN state

no physical channel

shall be provided

The Watchdog Manager shall set the triggering condition during inactive

<span id="page-33-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-9"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-11"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-12"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-13"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-14"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-15"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-16"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-17"></span>**[SRS\_ModeMgm\_-**

<span id="page-33-18"></span>**[SRS\_ModeMgm\_-**

**09143]**

**09145]**

**09146]**

**09147]**

**09149]**

**09155]**

**09156]**

**09157]**

**09158]**

**09159]**

**09160]**

**09161]**

**09162]**

**09163]**

**09164]**

**09165]**

**09166]**

**09168]**

**09169]**

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

duration

supported

configurable

Communication'

It shall be possible to evaluate the current communication mode

A Run State shall have a minimum

The BSW Mode Manager shall support the 'disable normal

A configurable Set of Mode dependent enabled and concomitant disabled IPDU groups shall be

Configurable Sets of Mode dependent enabled I-PDU Groups

The rules of the mode arbitration shall be pre-compile and post-build

The lists of mode transition specific actions shall be pre-compile and post-build configurable

The BSW Mode Manager shall provide an Interface to allow Mode

The BSW Mode Manager shall evaluate the current mode requests

The BSW Mode Manager shall propagate a performed mode change

Configurable Mode Activation initiated Reset of Signals to Initial Values shall be supported

The mode manager shall be able to use a COM interface to activate, respectively deactivate, I-PDU groups

A persistent Alarm Clock used by local SW-Cs shall be provided

In Case of wakeup, all the alarm clock shall be canceled

Alarm Clock shall be active while the

In Case of startup, all the alarm clock

Consecutive requests shall honor the

The alarm clock service shall allow setting an alarm relative to the current time using a time resolution of

The alarm clock service shall allow

The alarm clock service shall allow setting an alarm absolute by using an absolute time with a resolution of

ComM shall allow for additional bus

5

35 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

specific state managers

earliest expiring alarm only

Requests of SW-C's

to all local SW-Cs

ECU is powered

shall be canceled

seconds

seconds

setting the clock

shall be supported

<span id="page-34-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-9"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-11"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-12"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-13"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-14"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-15"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-16"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-17"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-18"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-19"></span>**[SRS\_ModeMgm\_-**

<span id="page-34-20"></span>**[SRS\_ModeMgm\_-**

**09172]**

**09173]**

**09174]**

**09175]**

**09176]**

**09177]**

**09178]**

**09179]**

**09180]**

**09182]**

**09183]**

**09184]**

**09185]**

**09186]**

**09187]**

**09188]**

**09189]**

**09190]**

**09194]**

**09199]**

**09207]**

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

program flow monitoring

program flow violation

relations

monitoring

mode change

modules

core.

transition relations

It shall be possible to configure all the

The Watchdog Manager shall check the correct sequence of code execution in supervised entities

The Watchdog Manager shall provide a service allowing the Update logical

The Watchdog Manager shall support Post build time and mode dependent selectable configuration of transition

The Watchdog Manager shall provide the indication of failed logical

The Watchdog Manager shall reset reset the triggering condition in the Watchdog Driver in Case of logical

The BSW Mode Manager shall provide an Interface to allow Mode Requests of BSW Modules

The mode manager shall be able to make generic, configured callouts of void functions to other BSW modules

All actions shall only be performed on

The Watchdog Manager shall provide a service to cause a watchdog reset

The ECU State Manager shall offer two targets for shutting down the ECU

There shall be one instance of the function EcuM\_Init that distinguishes between the different cores

RTE\_Start shall be called on each

To shutdown, ShutdownAllCores shall be called on the master core after

ComM shall notify BswM of any PNC communication state change

BswM shall be able to request communication modes for existing

synchronizing all cores

CommUsers

State changes shall be ECU global [\[SWS\\_CanSM\\_00652\]](#page-112-1)

5

36 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

The Watchdog Manager shall periodically set the triggering condition in the Watchdog Driver as long as the monitoring has not failed

The EcuM shall handle the initialization of Basic Software

<span id="page-35-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-9"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-11"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-12"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-13"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-14"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-15"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-16"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-17"></span>**[SRS\_ModeMgm\_-**

<span id="page-35-18"></span>**[SRS\_ModeMgm\_-**

**09220]**

**09221]**

**09222]**

**09223]**

**09225]**

**09226]**

**09228]**

**09229]**

**09230]**

**09231]**

**09232]**

**09234]**

**09235]**

**09236]**

**09237]**

**09238]**

**09239]**

**09240]**

**09241]**

4

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

[\[SWS\\_CanSM\\_00598\]](#page-82-5) [\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

Ethernet

users on PNCs

activation requests

instantiated

functionality

independently

network

time

The Communication Manager shall be able to handle the Partial Networks on Flexray, CAN and

The number of supported PNCs shall be configurable strictly at pre-compile

Enabling or disabling the Partial Network Cluster management in Com M shall be post-build selectable.

The communication manager shall arbitrate and coordinate requests from users on physical channel and

For each configured PNC an independent state machine shall be

it shall be possible to distinguish between internal and external PNC

PNC gateway and coordination

PNC activation requests shall be exchanged with the Network Management via a PNC bit vector

PNC communication state shall be

The BswM shall be able to set the halt mode for each single CPU Core

Validation and handling of a wakeup event shall be done locally

PNC Gateway Functionality shall consider systems with more than one gateways connected to the same

The ECU State Manager shall provide a service for the selection of

The ECU State Manager shall provide a service for the retrieval of the current shutdown target

The ECU State Manager shall provide a service for the retrieval of

The ECU State Manager shall provide a service for the retrieval of the selected reset modality

The ECU State Manager shall provide a service for querying the

The ECU State Manager shall provide a service allowing the selection of the boot target

5

37 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

the shutdown target

the last sleep targets

time of previous resets

forwarded to the BswM

<span id="page-36-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-9"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-11"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-12"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-13"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-14"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-15"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-16"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-17"></span>**[SRS\_ModeMgm\_-**

<span id="page-36-18"></span>**[SRS\_ModeMgm\_-**

**09243]**

**09244]**

**09245]**

**09246]**

**09247]**

**09248]**

**09249]**

**09250]**

**09251]**

**09253]**

**09254]**

**09255]**

**09256]**

**09270]**

**09271]**

**09272]**

**09274]**

**09275]**

**09276]**

4

**Table 6.1: RequirementsTracing**

38 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[\[SWS\\_CanSM\\_00652\]](#page-112-1)

**Requirement Description Satisfied by**

values

The ECU State Manager shall provide an alarm clock service which shall allow the retrieval of clock

<span id="page-37-0"></span>**[SRS\_ModeMgm\_-**

**09277]**

<span id="page-38-0"></span>**7 Functional specification**

the mode requests from the ComM module.

of network. In case of CAN, it uses the CanSM module.

ComM and the BswM (ref. to chapter [7.2](#page-41-0) for details).

BSW architecture.

Note:

This chapter specifies the different functions of the CanSM module in the AUTOSAR

An ECU can have different communication networks. Each network has to be identified with an unique network handle. The ComM module requests communication modes from the networks. It knows by its configuration, which handle is assigned to what kind

The CanSM module is responsible for the control flow abstraction of CAN networks:

It changes the communication modes of the configured CAN networks depending on

Therefore the CanSM module uses the API of the CanIf module. The CanIf module is responsible for the control flow abstraction of the configured CAN Controllers and CAN Transceivers (the data flow abstraction of the CanIf module is not relevant for the CanSM module). Any change of the CAN Controller modes and CAN Transceiver modes will be notified by the CanIf module to the CanSM module. Depending on this notifications and state of the CAN network state machine, which the CanSM module shall implement for each configured CAN network, the CanSM module notifies the

CanSM module will not notify ComM about its communication mode after initialization,

39 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

unless a communication mode has explicitly been requested by ComM.

CANSM\_BSM\_S\_SILENTCOM

T\_SILENT\_COM\_MODE\_REQUEST /E\_FULL\_TO\_SILENT\_COM

> T\_NO\_COM\_MODE\_REQUEST /E\_PRE\_NOCOM

T\_FULL\_COM\_MODE\_REQUEST /E\_SILENT\_TO\_FULL\_COM

CANSM\_BSM\_S\_NOT\_INITIALIZED

CanSM\_Init

CANSM\_BSM\_S\_PRE\_NOCOM

<span id="page-39-0"></span>**7.1 General requirements**

CANSM\_BSM\_S\_PRE\_FULLCOM

CANSM\_BSM\_WUVALIDATION

T\_FULL\_COM\_MODE\_REQUEST

T\_FULL\_COM\_MODE\_REQUEST

ExitPoint To FULLCOM

/E\_FULL\_COM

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

<span id="page-39-1"></span>**Figure 7.1: CANSM\_BSM, state machine diagram for one CAN network**

40 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_NO\_COM\_MODE\_REQUEST /E\_PRE\_NOCOM

ExitPoint CHANGE\_BR

CANSM\_BSM\_S\_NOCOM

T\_START\_WAKEUP\_SOURCE

T\_START\_WAKEUP\_SOURCE

T\_STOP\_WAKEUP\_SOURCE

AUTOSAR CP R23-11

PowerOff

PowerOn

<span id="page-40-0"></span>**[SWS\_CanSM\_00266]** dThe CanSM module shall store the current network mode for each configured CAN network internally (ref. to [\[ECUC\\_CanSM\\_00126\]](#page-107-1)).c*[\(SRS\\_-](#page-27-0)*

<span id="page-40-2"></span>**[SWS\_CanSM\_00284]** dThe internally stored network modes of the CanSM module can have the values COMM\_NO\_COMMUNICATION, COMM\_SILENT\_COMMUNICATION,

<span id="page-40-5"></span>**[SWS\_CanSM\_00428]** dAll effects of the CanSM state machine CANSM\_BSM shall be operated in the context of the CanSM main function (ref. to [\[SWS\\_CanSM\\_00065\]](#page-97-3)).c

<span id="page-40-1"></span>**[SWS\_CanSM\_00278]** dIf the CanSM state machine CANSM\_BSM is in the state CANSM\_BSM\_S\_NOT\_INITIALIZED, it shall deny network mode requests from the

<span id="page-40-3"></span>**[SWS\_CanSM\_00385]** dIf CanSM has repeated one of the CanIf API calls CanIf\_- SetControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)), CanIf\_SetTrcvMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)), CanIf\_ClearTrcvWufFlag (ref. [\[SWS\\_CanSM\\_91002\]](#page-97-5)) or CanIf\_CheckTrcvWakeFlag (ref. [\[SWS\\_CanSM\\_91002\]](#page-97-5)) more often than [CanSMModeRequestRepetitionMax](#page-103-1) (ref. to [\[ECUC\\_CanSM\\_00335\]](#page-103-2)) without getting the return value E\_OK or without getting the corresponding mode indication callbacks [CanSM\\_ControllerModeIndication](#page-91-5), [CanSM\\_Transceiver-](#page-92-5)[ModeIndication](#page-92-5), [CanSM\\_ClearTrcvWufFlagIndication](#page-94-6) or [CanSM\\_Check-](#page-94-7)[TransceiverWakeFlagIndication](#page-94-7), CanSM shall call the function Det\_ReportRuntimeError (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with ErrorId parameter

<span id="page-40-4"></span>**[SWS\_CanSM\_00422]** dIf the CanIf module notifies PN availability for a configured CAN Transceiver to the CanSM module with the callback function [CanSM\\_ConfirmP](#page-95-7)[nAvailability](#page-95-7) (ref. to [\[SWS\\_CanSM\\_00419\]](#page-95-3)), then the CanSM module shall call the API CanNm\_ConfirmPnAvailability (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the related CAN network as channel to confirm the PN availability to the CanNm module.c

<span id="page-40-6"></span>**[SWS\_CanSM\_00667]**{DRAFT} dIf the CanIf module notifies PN availability for a configured CAN Controller to the CanSM module with the callback function [CanSM\\_ConfirmCtrlPnAvailability](#page-96-6) (ref. to [\[SWS\\_CanSM\\_91004\]](#page-96-5)), then the CanSM module shall call the API CanNm\_ConfirmPnAvailability (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the related CAN network as channel to confirm the PN

<span id="page-40-7"></span>**[SWS\_CanSM\_00560]** dIf no [CanSMTransceiverId](#page-110-1) (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) is configured for a CAN Network, then the CanSM module shall bypass all specified CanIf\_SetTrcvMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) (e.g. [\[SWS\\_CanSM\\_00446\]](#page-52-3)) calls for the CAN Network and proceed in the different state transitions as if it has got the supposed [CanSM\\_TransceiverModeIndication](#page-92-5)

41 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

ComM module (ref. to [\[SWS\\_CanSM\\_00062\]](#page-83-4)).c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

CANSM\_E\_MODE\_REQUEST\_TIMEOUT.c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

availability to the CanNm module.c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

already (e.g. [\[SWS\\_CanSM\\_00448\]](#page-53-0)).c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

COMM\_FULL\_COMMUNICATION.c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

*[Can\\_01142\)](#page-27-0)*

*[\(SRS\\_Can\\_01142\)](#page-27-0)*

<span id="page-41-5"></span>**[SWS\_CanSM\_00635]** dThe CanSM module shall store for each configured CAN network (ref. to [\[ECUC\\_CanSM\\_00126\]](#page-107-1)) the latest communication mode request, which has been accepted by returning E\_OK in the API request [CanSM\\_Request-](#page-83-5)[ComMode](#page-83-5) (ref. to [\[SWS\\_CanSM\\_00062\]](#page-83-4), [\[SWS\\_CanSM\\_00182\]](#page-84-2)) and use it as trigger for the state machine of the related CAN network, [\[SWS\\_CanSM\\_00427\]](#page-43-4), [\[SWS\\_CanSM\\_00429\]](#page-43-5), [\[SWS\\_CanSM\\_00499\]](#page-42-7), [\[SWS\\_CanSM\\_00542\]](#page-77-3), [\[SWS\\_CanSM\\_00543\]](#page-77-4), [\[SWS\\_CanSM\\_00425\]](#page-42-5), [\[SWS\\_CanSM\\_00426\]](#page-42-6)).c*[\(SRS\\_-](#page-27-0)*

<span id="page-41-6"></span>**[SWS\_CanSM\_00638]** dThe CanSM module shall store after every successful CAN controller mode change (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) or bus-off conditioned change to CAN\_CS\_STOPPED (ref. to [\[SWS\\_CanSM\\_00064\]](#page-90-2)), the changed mode internally for

The diagram (ref. to Figure [7.1\)](#page-39-1) specifies the behavioral state machine of the CanSM module, which shall be implemented for each configured CAN network (ref. to

**[SWS\_CanSM\_00424]** dAfter PowerOn the CanSM state machines shall be in the state

<span id="page-41-4"></span>**[SWS\_CanSM\_00423]** dIf the CanSM module is requested with the function [CanSM\\_-](#page-82-3) [Init](#page-82-3), this shall trigger the CanSM state machines for all configured CAN Networks (ref. to [\[ECUC\\_CanSM\\_00126\]](#page-107-1)) with the trigger CanSM\_Init.c*[\(SRS\\_Can\\_01142,](#page-27-0)*

<span id="page-41-7"></span>**[SWS\_CanSM\_00658]** dIf the CanSM module is requested with the function [CanSM\\_-](#page-83-6) [DeInit](#page-83-6), this shall trigger the CanSM state machines for all configured CAN Networks (ref. to [\[ECUC\\_CanSM\\_00126\]](#page-107-1)) with the trigger CanSM\_DeInit.c*[\(SRS\\_Can\\_01164\)](#page-30-0)*

Note: Caller of the [CanSM\\_DeInit](#page-83-6) function has to ensure all CAN networks are in the

42 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*[Can\\_01142\)](#page-27-0)*

each CAN controller.c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

[\[ECUC\\_CanSM\\_00126\]](#page-107-1))

<span id="page-41-1"></span>**7.2.1 Trigger: PowerOn**

<span id="page-41-2"></span>**7.2.2 Trigger: CanSM\_Init**

<span id="page-41-3"></span>**7.2.3 Trigger: CanSM\_DeInit**

state CANSM\_NO\_COMMUNICATION

*[SRS\\_Can\\_01145\)](#page-28-0)*

CANSM\_BSM\_NOT\_INITIALIZED.c*()*

<span id="page-41-0"></span>**7.2 State machine for each CAN network**

<span id="page-42-0"></span>**7.2.4 Trigger: T\_START\_WAKEUP\_SOURCE**

<span id="page-42-1"></span>**7.2.5 Trigger: T\_STOP\_WAKEUP\_SOURCE**

<span id="page-42-2"></span>**7.2.6 Trigger: T\_FULL\_COM\_MODE\_REQUEST**

<span id="page-42-3"></span>**7.2.7 Trigger: T\_SILENT\_COM\_MODE\_REQUEST**

[\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

*[01145\)](#page-28-0)*

*[01145\)](#page-28-0)*

*[SRS\\_Can\\_01142\)](#page-27-0)*

CanNm Prepare Bus-Sleep mode.

<span id="page-42-4"></span>**7.2.8 Trigger: T\_NO\_COM\_MODE\_REQUEST**

<span id="page-42-8"></span>**[SWS\_CanSM\_00607]** dIf the API request [CanSM\\_StartWakeupSource](#page-86-7) (ref. to [\[SWS\\_CanSM\\_00609\]](#page-86-1)) returns E\_OK (ref. to [\[SWS\\_CanSM\\_00616\]](#page-86-5)), it shall trigger the state machine with T\_START\_WAKEUP\_SOURCE.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_-](#page-28-0)*

<span id="page-42-9"></span>**[SWS\_CanSM\_00608]** dIf the API request [CanSM\\_StopWakeupSource](#page-87-7) (ref. to [\[SWS\\_CanSM\\_00610\]](#page-87-1)) returns E\_OK (ref. to [\[SWS\\_CanSM\\_00622\]](#page-87-6)), it shall trigger the state machine with T\_STOP\_WAKEUP\_SOURCE.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_-](#page-28-0)*

<span id="page-42-5"></span>**[SWS\_CanSM\_00425]** dThe API request [CanSM\\_RequestComMode](#page-83-5) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-41-5)) with the parameter ComM\_Mode equal to COMM\_FULL\_COMMUNICATION shall trigger the state machine with T\_FULL\_COM\_MODE\_REQUEST, if the function parameter network matches the configuration parameter [CanSMComMNetworkHandleRef](#page-109-0) (ref. to

<span id="page-42-7"></span>**[SWS\_CanSM\_00499]** dThe API request [CanSM\\_RequestComMode](#page-83-5) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-41-5)) with the parameter ComM\_Mode equal to COMM\_SILENT\_COMMUNICATION shall trigger the sub state machine CANSM\_BSM\_S\_FULLCOM with T\_SILENT\_COM\_MODE\_REQUEST, which corresponds to the function parameter network and the configuration parameter [CanSM-](#page-109-0)[ComMNetworkHandleRef](#page-109-0) (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c*[\(SRS\\_Can\\_01145,](#page-28-0)*

Rationale: Regular use case for the transition of the CanNm Network mode to the

<span id="page-42-6"></span>**[SWS\_CanSM\_00426]** dThe API request [CanSM\\_RequestComMode](#page-83-5) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-41-5)) with the parameter ComM\_Mode equal to COMM\_NO\_COMMUNICATION shall trigger the state machine with T\_NO\_COM\_MODE\_REQUEST, if the function parameter network matches the configu-

43 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

ration parameter [CanSMComMNetworkHandleRef](#page-109-0)) (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c

*Remark: Depending on the ComM configuration, the ComM module will request* COMM\_SILENT\_COMMUNICATION *first and then* COMM\_NO\_COMMUNICATION *or*

<span id="page-43-7"></span>**[SWS\_CanSM\_00606]** dThe callback function [CanSM\\_ControllerBusOff](#page-90-5) (ref. to [\[SWS\\_CanSM\\_00064\]](#page-90-2)) shall trigger the state machine CANSM\_BSM for the CAN network with T\_BUS\_OFF, if one of its configured CAN controllers matches to the function parameter ControllerId of the callback function [CanSM\\_ControllerBusOff](#page-90-5).c

<span id="page-43-4"></span>**[SWS\_CanSM\_00427]** dThe guarding condition G\_FULL\_COM\_MODE\_REQUESTED of the CanSM\_BSM state machine shall evaluate, if the latest accepted communication mode request with [CanSM\\_RequestComMode](#page-83-5) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-41-5)) for the respective network handle of the state machine has been with the parameter ComM\_Mode equal to COMM\_FULL\_COMMUNICATION.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_-](#page-28-0)*

<span id="page-43-5"></span>**[SWS\_CanSM\_00429]** dThe guarding condition G\_SILENT\_COM\_MODE\_REQUESTED of the CanSM\_BSM state machine shall evaluate, if the latest accepted communication mode request with [CanSM\\_RequestComMode](#page-83-5) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-41-5)) for the respective network handle of the state machine has been with the parameter ComM\_Mode equal to COMM\_SILENT\_COMMUNICATION.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_-](#page-28-0)*

<span id="page-43-6"></span>**[SWS\_CanSM\_00431]** dThe effect E\_PRE\_NOCOM of the CanSM\_BSM state machine shall call for the corresponding CAN network the API BswM\_CanSM\_CurrentState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters Network := [CanSMComM-](#page-109-0)[NetworkHandleRef](#page-109-0) and CurrentState := CANSM\_BSWM\_NO\_COMMUNICATION.c

44 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

COMM\_NO\_COMMUNICATION *directly (*ComMNmVariant=LIGHT*)".*

<span id="page-43-1"></span>**7.2.10 Guarding condition: G\_FULL\_COM\_MODE\_REQUESTED**

<span id="page-43-2"></span>**7.2.11 Guarding condition: G\_SILENT\_COM\_MODE\_REQUESTED**

*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

*[\(SRS\\_Can\\_01144,](#page-28-1) [SRS\\_Can\\_01146\)](#page-29-0)*

<span id="page-43-0"></span>**7.2.9 Trigger: T\_BUS\_OFF**

*[01145\)](#page-28-0)*

*[Can\\_01145\)](#page-28-0)*

<span id="page-43-3"></span>**7.2.12 Effect: E\_PRE\_NOCOM**

*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-44-2"></span>**[SWS\_CanSM\_00430]** dThe effect E\_NOCOM of the CanSM\_BSM state machine shall change the internally stored network mode (ref. to [\[SWS\\_CanSM\\_00266\]](#page-40-0)) of the addressed CAN network to COMM\_NO\_COMMUNICATION.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_-](#page-28-0)*

<span id="page-44-4"></span>**[SWS\_CanSM\_00651]** dIf a communication mode request for the network is present already (ref. to [\[SWS\\_CanSM\\_00635\]](#page-41-5)) and the stored communication mode request is COMM\_NO\_COMMUNICATION, then the effect E\_NOCOM of the CanSM\_BSM state machine shall call the API ComM\_BusSM\_ModeIndication (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters Channel := [CanSM-](#page-109-0)[ComMNetworkHandleRef](#page-109-0) (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)) and ComMode :=

<span id="page-44-6"></span>**[SWS\_CanSM\_00539]** dIf ECU passive is FALSE (ref. to [\[SWS\\_CanSM\\_00646\]](#page-79-2)), then the effect E\_FULL\_COM of the CanSM\_BSM state machine shall call at 1st place for each configured CAN controller of the CAN network the API CanIf\_SetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters ControllerId := [CanSMControl](#page-107-2)[lerId](#page-107-2) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) and PduModeRequest := CANIF\_ONLINE.c

<span id="page-44-7"></span>**[SWS\_CanSM\_00647]** dIf ECU passive is TRUE (ref. to [\[SWS\\_CanSM\\_00646\]](#page-79-2)), then the effect E\_FULL\_COM of the CanSM\_BSM state machine shall call at 1st place for each configured CAN controller of the CAN network the API CanIf\_SetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters ControllerId := [CanSMControllerId](#page-107-2) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) and PduModeRequest :=

<span id="page-44-5"></span>**[SWS\_CanSM\_00435]** dAfter considering [\[SWS\\_CanSM\\_00539\]](#page-44-6) and [\[SWS\\_CanSM\\_00647\]](#page-44-7) in context of the effect E\_FULL\_COM of the CanSM\_BSM state machine, the CanSM module shall call the API ComM\_BusSM\_ModeIndication (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) for the corresponding CAN network with the parameters Channel := [CanSMComMNetworkHandleRef](#page-109-0) (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)) and

<span id="page-44-3"></span>**[SWS\_CanSM\_00540]** dAfter considering [\[SWS\\_CanSM\\_00435\]](#page-44-5) in context of the effect E\_FULL\_COM of the CanSM\_BSM state machine, the CanSM module shall call the API BswM\_CanSM\_CurrentState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) for the corresponding CAN network with the parameters Network := CanSMComMNetworkHandleRef and CurrentState := CANSM\_BSWM\_FULL\_COMMUNICATION.c*[\(SRS\\_Can\\_01142,](#page-27-0)*

45 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

COMM\_NO\_COMMUNICATION.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

CANIF\_TX\_OFFLINE\_ACTIVE.c*[\(SRS\\_Can\\_01158\)](#page-30-1)*

ComMode := COMM\_FULL\_COMMUNICATION.c*[\(SRS\\_Can\\_01158\)](#page-30-1)*

<span id="page-44-0"></span>**7.2.13 Effect: E\_NOCOM**

<span id="page-44-1"></span>**7.2.14 Effect: E\_FULL\_COM**

*[\(SRS\\_Can\\_01158\)](#page-30-1)*

*[SRS\\_Can\\_01145\)](#page-28-0)*

*[Can\\_01145\)](#page-28-0)*

<span id="page-45-0"></span>**7.2.15 Effect: E\_FULL\_TO\_SILENT\_COM**

<span id="page-45-1"></span>**7.2.16 Effect: E\_BR\_END\_FULL\_COM**

<span id="page-45-2"></span>**7.2.17 Effect: E\_BR\_END\_SILENT\_COM**

<span id="page-45-3"></span>**7.2.18 Effect: E\_SILENT\_TO\_FULL\_COM**

*[01145\)](#page-28-0)*

*[Can\\_01145\)](#page-28-0)*

*[01145\)](#page-28-0)*

<span id="page-45-6"></span>**[SWS\_CanSM\_00434]** dThe effect E\_FULL\_TO\_SILENT\_COM of the CanSM\_BSM state machine shall call at 1st place for the corresponding CAN network the API BswM\_CanSM\_CurrentState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters Network := CanSMComMNetworkHandleRef and CurrentState := CANSM\_BSWM\_SILENT\_COMMUNICATION.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-45-8"></span>**[SWS\_CanSM\_00541]** dThe effect E\_FULL\_TO\_SILENT\_COM of the CanSM\_BSM state machine shall call at 2nd place for each configured CAN controller of the CAN network the API CanIf\_SetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters ControllerId := [CanSMControllerId](#page-107-2) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) and PduModeRequest := CANIF\_TX\_OFFLINE.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-45-7"></span>**[SWS\_CanSM\_00538]** dThe effect E\_FULL\_TO\_SILENT\_COM of the CanSM\_BSM state machine shall call at 3th place for the corresponding CAN network the API ComM\_BusSM\_ModeIndication (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters Channel := [CanSMComMNetworkHandleRef](#page-109-0) (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)) and ComMode := COMM\_SILENT\_COMMUNICATION.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_-](#page-28-0)*

<span id="page-45-4"></span>**[SWS\_CanSM\_00432]** dThe effect E\_BR\_END\_FULL\_COM of the CanSM\_BSM state machine shall be the same as E\_FULL\_COM.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-45-5"></span>**[SWS\_CanSM\_00433]** dThe effect E\_BR\_END\_SILENT\_COM of the CanSM\_BSM state machine shall be the same as E\_FULL\_TO\_SILENT\_COM.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_-](#page-28-0)*

<span id="page-45-9"></span>**[SWS\_CanSM\_00550]** dThe effect E\_SILENT\_TO\_FULL\_COM of the CanSM\_BSM state machine shall be the same as E\_FULL\_COM.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_-](#page-28-0)*

46 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

S\_TRCV\_NORMAL\_WAIT

[G\_TRCV\_NORMAL\_E\_OK]

S\_CC\_STOPPED\_WAIT

[G\_CC\_STOPPED\_E\_OK]

[G\_CC\_STARTED\_E\_OK]

T\_CC\_STOPPED\_INDICATED

T\_CC\_STOPPED\_TIMEOUT

T\_CC\_STARTED\_TIMEOUT

T\_CC\_STARTED\_INDICATED

**Figure 7.2: CANSM\_BSM\_WUVALIDATION, sub state machine of CANSM\_BSM**

<span id="page-46-1"></span>**[SWS\_CanSM\_00623]** dIf for the CAN network a CAN Transceiver is configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)), then as long the sub state machine CANSM\_BSM\_WUVALIDATION is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) the API request CanIf\_SetTrcvMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with TransceiverMode equal to CANTRCV\_TRCVMODE\_NORMAL.c*[\(SRS\\_Can\\_01142,](#page-27-0)*

<span id="page-46-2"></span>**[SWS\_CanSM\_00624]** dThe guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_WUVALIDATION shall be passed, if the API call of [\[SWS\\_CanSM\\_00483\]](#page-63-1) has returned E\_OK.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

47 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_TRCV\_NORMAL\_INDICATED

T\_TRCV\_NORMAL\_TIMEOUT

S\_CC\_STARTED\_WAIT

<span id="page-46-0"></span>**7.2.19 Sub state machine CANSM\_BSM\_WUVALIDATION**

S\_TRCV\_NORMAL do / DO\_SET\_TRCV\_MODE\_NORMAL

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED

S\_CC\_STARTED do / DO\_SET\_CC\_MODE\_STARTED

WAIT\_WUVALIDATION\_LEAVE

**7.2.19.1 State operation to do in: S\_TRCV\_NORMAL**

**7.2.19.2 Guarding condition G\_TRCV\_NORMAL\_E\_OK**

T\_CC\_STARTED\_INDICATED

T\_CC\_STOPPED\_INDICATED

T\_TRCV\_NORMAL\_INDICATED

stm CANSM\_BSM\_WUVALIDATION

EntryPoint

*[SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.19.3 Trigger: T\_TRCV\_NORMAL\_INDICATED**

**7.2.19.4 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

**7.2.19.5 State operation to do in: S\_CC\_STOPPED**

is different.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.19.7 Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.19.6 Guarding condition: G\_CC\_STOPPED\_OK**

<span id="page-47-0"></span>**[SWS\_CanSM\_00625]** dIf CanSM module has got the CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to [\[SWS\\_CanSM\\_00399\]](#page-92-1)) for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) after the respective request (ref. to [\[SWS\\_CanSM\\_00623\]](#page-46-1)), this shall trigger the sub state machine machine CANSM\_BSM\_WUVALIDATION of the CAN network with

<span id="page-47-1"></span>**[SWS\_CanSM\_00626]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for the supposed transceiver normal indication (ref. to [\[SWS\\_CanSM\\_00625\]](#page-47-0)), this condition shall trigger the sub state machine CANSM\_BSM\_WUVALIDATION of the respective network with

<span id="page-47-2"></span>**[SWS\_CanSM\_00627]** dAs long the sub state machine CANSM\_BSM\_WUVALIDATION is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-41-6))

<span id="page-47-3"></span>**[SWS\_CanSM\_00628]** dThe guarding condition G\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_WUVALIDATION shall be passed, if all API calls of [\[SWS\\_CanSM\\_00627\]](#page-47-2) have returned E\_OK.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-47-4"></span>**[SWS\_CanSM\_00629]** dIf the CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to stop the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00627\]](#page-47-2)), this shall trigger the sub state machine CANSM\_BSM\_WUVALIDATION of the CAN network with

48 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_CC\_STOPPED\_INDICATED.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

T\_TRCV\_NORMAL\_INDICATED.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

T\_TRCV\_NORMAL\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.19.8 Trigger: T\_CC\_STOPPED\_TIMEOUT**

<span id="page-48-0"></span>**[SWS\_CanSM\_00630]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for all supposed controller stopped mode indications (ref. to [\[SWS\\_CanSM\\_00629\]](#page-47-4)), this condition shall trigger the sub state machine CANSM\_BSM\_WUVALIDATION of the respective network with

<span id="page-48-1"></span>**[SWS\_CanSM\_00631]** dAs long the sub state machine CANSM\_BSM\_WUVALIDATION is in the state S\_CC\_STARTED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_Set-ControllerMode with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-41-6)) is different.c*[\(SRS\\_Can\\_01142,](#page-27-0)*

<span id="page-48-2"></span>**[SWS\_CanSM\_00632]** dThe guarding condition G\_CC\_STARTED\_OK of the sub state machine CANSM\_BSM\_WUVALIDATION shall be passed, if all API calls of [\[SWS\\_CanSM\\_00631\]](#page-48-1) have returned E\_OK.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-48-3"></span>**[SWS\_CanSM\_00633]** dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to start the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00631\]](#page-48-1)), this shall trigger the sub state machine CANSM\_BSM\_WUVALIDATION of the CAN network with

<span id="page-48-4"></span>**[SWS\_CanSM\_00634]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for all supposed controller started mode indications (ref. to[\[SWS\\_CanSM\\_00633\]](#page-48-3)), this condition shall trigger the sub state machine CANSM\_BSM\_WUVALIDATION of the respective network with

49 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_CC\_STARTED\_INDICATED.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

T\_CC\_STARTED\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

T\_CC\_STOPPED\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.19.9 State operation to do in: S\_CC\_STARTED**

**7.2.19.10 Guarding condition: G\_CC\_STARTED\_E\_OK**

**7.2.19.11 Trigger: T\_CC\_STARTED\_INDICATED**

**7.2.19.12 Trigger: T\_CC\_STARTED\_TIMEOUT**

*[SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-49-0"></span>**7.2.20 Sub state machine: CANSM\_BSM\_S\_PRE\_NOCOM**

EntryPoint

[CANSM\_BSM\_G\_PN\_SUPPORTED] [CANSM\_BSM\_G\_PN\_NOT\_SUPPORTED]

ExitPoint

**7.2.20.1 Guarding condition: CANSM\_BSM\_G\_PN\_NOT\_SUPPORTED**

**7.2.20.2 Guarding condition: CANSM\_BSM\_G\_PN\_SUPPORTED**

[\[ECUC\\_CanSM\\_00137\]](#page-110-2)).c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**Figure 7.3: CANSM\_BSM\_S\_PRE\_NOCOM, sub state machine of CANSM\_BSM**

<span id="page-49-1"></span>**[SWS\_CanSM\_00436]** dThe guarding condition CANSM\_BSM\_G\_PN\_NOT\_SUPPORTED of the sub state machine CANSM\_BSM\_S\_PRE\_NO\_COM shall evaluate, if the configuration parameter CanTrcvPnEnabled (ref. to [\[11,](#page-10-13) ECUC\_CanTrcv\_00172]) is FALSE, which is available via the reference [CanSMTransceiverId](#page-110-1) (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) or if no [CanSMTransceiverId](#page-110-1) is configured at all.c*[\(SRS\\_-](#page-27-0)*

<span id="page-49-2"></span>**[SWS\_CanSM\_00437]** dThe guarding condition CANSM\_BSM\_G\_PN\_SUPPORTED of the sub state machine CANSM\_BSM\_S\_PRE\_NO\_COM shall evaluate, if a [CanSM-](#page-110-1)[TransceiverId](#page-110-1) (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) is configured and if the configuration parameter CanTrcvPnEnabled (ref. to [\[11,](#page-10-13) ECUC\_CanTrcv\_00172]) is TRUE, which is available via the reference [CanSMTransceiverId](#page-110-1) (ref. to

50 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

CANSM\_BSM\_DeinitPnNotSupported CANSM\_BSM\_DeinitPnSupported

stm CANSM\_BSM\_S\_PRE\_NOCOM

*[Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.20.3 Sub state machine: CANSM\_BSM\_DeinitPnSupported**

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

**Figure 7.4: CANSM\_BSM\_DeinitPnSupported, sub state machine of**

51 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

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

S\_CC\_SLEEP do / DO\_SET\_CC\_MODE\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

T\_CHECK\_WFLAG\_INDICATED

[G\_CHECK\_WFLAG\_E\_OK]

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

**CANSM\_BSM\_S\_PRE\_NOCOM**

AUTOSAR CP R23-11

Junction

T\_CHECK\_WFLAG\_INDICATED

**7.2.20.3.1 State operation to do in: S\_PN\_CLEAR\_WUF**

**7.2.20.3.2 Guarding condition: G\_PN\_CLEAR\_WUF\_E\_OK**

**7.2.20.3.3 Trigger: T\_CLEAR\_WUF\_INDICATED**

**7.2.20.3.4 Trigger: T\_CLEAR\_WUF\_TIMEOUT**

T\_CLEAR\_WUF\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.20.3.5 State operation to do in: S\_CC\_STOPPED**

is different.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

*[01145\)](#page-28-0)*

*[01145\)](#page-28-0)*

<span id="page-51-0"></span>**[SWS\_CanSM\_00438]** dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_PN\_CLEAR\_WUF, the CanSM module operate the do action DO\_CLEAR\_TRCV\_WUF and therefore repeat the API request CanIf\_ClearTrcvWufFlag and use the configured Transceiver (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) as API function parameter.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_-](#page-28-0)*

<span id="page-51-1"></span>**[SWS\_CanSM\_00439]** dThe guarding condition G\_PN\_CLEAR\_WUF\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported shall be passed, if the API call of [\[SWS\\_CanSM\\_00438\]](#page-51-0) has returned E\_OK.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-51-2"></span>**[SWS\_CanSM\_00440]** dThe callback function [CanSM\\_ClearTrcvWuf-](#page-94-6)[FlagIndication](#page-94-6) (ref. to [\[SWS\\_CanSM\\_00413\]](#page-94-2)) shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the CAN network with T\_CLEAR\_WUF\_INDICATED, if the function parameter Transceiver of [CanSM\\_-](#page-94-6) [ClearTrcvWufFlagIndication](#page-94-6) matches to the configured CAN Transceiver (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) of the CAN network.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_-](#page-28-0)*

<span id="page-51-4"></span>**[SWS\_CanSM\_00443]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for the callback function [CanSM\\_ClearTrcvWufFlagIndi](#page-94-6)[cation](#page-94-6) (ref. to [\[SWS\\_CanSM\\_00440\]](#page-51-2)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the respective network with

<span id="page-51-3"></span>**[SWS\_CanSM\_00441]** dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_SetControllerMode with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-41-6))

52 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**7.2.20.3.6 Guarding condition: G\_CC\_STOPPED\_E\_OK**

**7.2.20.3.7 Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.20.3.8 Trigger: T\_CC\_STOPPED\_TIMEOUT**

<span id="page-52-0"></span>**[SWS\_CanSM\_00442]** dThe guarding condition G\_CC\_STOPPED\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported shall be passed, if all API calls of [\[SWS\\_CanSM\\_00441\]](#page-51-3) have returned E\_OK.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-52-1"></span>**[SWS\_CanSM\_00444]** dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to stop the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00442\]](#page-52-0)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the CAN network with

<span id="page-52-2"></span>**[SWS\_CanSM\_00445]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for all supposed controller stopped mode indications (ref. to [\[SWS\\_CanSM\\_00444\]](#page-52-1)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the respective network with

<span id="page-52-3"></span>**[SWS\_CanSM\_00446]** dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) the API request CanIf\_SetTrcv-Mode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with TransceiverMode equal to

<span id="page-52-4"></span>**[SWS\_CanSM\_00447]** dThe guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported shall be passed, if the API call of [\[SWS\\_CanSM\\_00446\]](#page-52-3) has returned E\_OK.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

53 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_CC\_STOPPED\_INDICATED.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

T\_CC\_STOPPED\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

CANTRCV\_TRCVMODE\_NORMAL.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.20.3.10 Guarding condition: G\_TRCV\_NORMAL\_E\_OK**

**7.2.20.3.9 State operation to do in: S\_TRCV\_NORMAL**

**7.2.20.3.11 Trigger: T\_TRCV\_NORMAL\_INDICATED**

**7.2.20.3.12 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

<span id="page-53-0"></span>**[SWS\_CanSM\_00448]** dIf CanSM module has got the CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to [\[SWS\\_CanSM\\_00399\]](#page-92-1)) for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) after the respective request (ref. to [\[SWS\\_CanSM\\_00446\]](#page-52-3)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the CAN network with

<span id="page-53-1"></span>**[SWS\_CanSM\_00449]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for the supposed transceiver normal indication (ref. to [\[SWS\\_CanSM\\_00448\]](#page-53-0)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the respective network with

<span id="page-53-2"></span>**[SWS\_CanSM\_00450]** dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_TRCV\_STANDBY, the CanSM module shall operate the do action DO\_SET\_TRCV\_STANDBY and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) the API request CanIf\_SetTrcvMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with TransceiverMode equal to CANTRCV\_TRCVMODE\_STANDBY.c*[\(SRS\\_Can\\_01142,](#page-27-0)*

<span id="page-53-3"></span>**[SWS\_CanSM\_00451]** dThe guarding condition G\_TRCV\_STANDBY\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported shall be passed, if the API call of [\[SWS\\_CanSM\\_00450\]](#page-53-2) has returned E\_OK.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-53-4"></span>**[SWS\_CanSM\_00452]** dIf the CanSM module has got the CANTRCV\_TRCVMODE\_STANDBY mode indication (ref. to [\[SWS\\_CanSM\\_00399\]](#page-92-1)) for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) after the respective request (ref. to [\[SWS\\_CanSM\\_00450\]](#page-53-2)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the CAN network with

54 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_TRCV\_STANDBY\_INDICATED.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

T\_TRCV\_NORMAL\_INDICATED.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

T\_TRCV\_NORMAL\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.20.3.13 State operation to do in: S\_TRCV\_STANDBY**

**7.2.20.3.14 Guarding condition: G\_TRCV\_STANDBY\_E\_OK**

**7.2.20.3.15 Trigger: T\_TRCV\_STANDBY\_INDICATED**

*[SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.20.3.16 Trigger: T\_TRCV\_STANDBY\_TIMEOUT**

**7.2.20.3.17 State operation to do in: S\_CC\_SLEEP**

**7.2.20.3.18 Guarding condition: G\_CC\_SLEEP\_E\_OK**

**7.2.20.3.19 Trigger: T\_CC\_SLEEP\_INDICATED**

*[01145\)](#page-28-0)*

T\_CC\_SLEEP\_INDICATED.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.20.3.20 Trigger: CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT**

<span id="page-54-1"></span>**[SWS\_CanSM\_00454]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for the supposed transceiver standby indication (ref. to [\[SWS\\_CanSM\\_00452\]](#page-53-4)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the respective network with

<span id="page-54-0"></span>**[SWS\_CanSM\_00453]** dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_CC\_SLEEP, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_SLEEP and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_SetControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with ControllerMode equal to CAN\_CS\_SLEEP, if the current CAN controller mode (ref.

<span id="page-54-2"></span>**[SWS\_CanSM\_00455]** dThe guarding condition G\_CC\_SLEEP\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported shall be passed, if all API calls of [\[SWS\\_CanSM\\_00453\]](#page-54-0) have returned E\_OK.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-54-3"></span>**[SWS\_CanSM\_00456]** dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to set the CAN controllers of the CAN network to sleep mode (ref. to [\[SWS\\_CanSM\\_00453\]](#page-54-0)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the CAN network with

<span id="page-54-4"></span>**[SWS\_CanSM\_00457]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for all supposed controller sleep mode indications (ref. to [\[SWS\\_CanSM\\_00456\]](#page-54-3)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to Figure 7-4Figure 7-4) of the respective network with CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_-](#page-28-0)*

55 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

to [\[SWS\\_CanSM\\_00638\]](#page-41-6)) is different.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

T\_TRCV\_STANDBY\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.20.3.21 State operation to do in: S\_CHECK\_WFLAG\_IN\_CC\_SLEEP**

as Transceiver parameter.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.20.3.22 Guarding condition: G\_CHECK\_WFLAG\_E\_OK**

**7.2.20.3.23 Trigger: T\_CHECK\_WFLAG\_INDICATED**

**7.2.20.3.24 Trigger: T\_CHECK\_WFLAG\_TIMEOUT**

T\_CHECK\_WFLAG\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

*[01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

*[01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-55-0"></span>**[SWS\_CanSM\_00458]** dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_CHECK\_WFLAG\_IN\_CC\_SLEEP, the CanSM module operate the do action DO\_CHECK\_WFLAG and therefore repeat the API request CanIf\_CheckTrcvWakeFlag (ref. [\[SWS\\_CanSM\\_91002\]](#page-97-5)) and use the configured CAN Transceiver of the related Network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2))

<span id="page-55-1"></span>**[SWS\_CanSM\_00459]** dThe guarding condition G\_CHECK\_WFLAG\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported shall be passed, if the API call of [\[SWS\\_CanSM\\_00458\]](#page-55-0) or [\[SWS\\_CanSM\\_00462\]](#page-55-4) has returned E\_OK.c*[\(SRS\\_Can\\_-](#page-27-0)*

<span id="page-55-2"></span>**[SWS\_CanSM\_00460]** dThe callback function [CanSM\\_CheckTransceiver-](#page-94-7)[WakeFlagIndication](#page-94-7) (ref. to [\[SWS\\_CanSM\\_00416\]](#page-94-5)) shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the CAN network with T\_CHECK\_WFLAG\_INDICATED, if the function parameter Transceiver of CanSM\_CheckTransceiverWakeFlagIndication matches to the configured CAN Transceiver (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) of the CAN network.c*[\(SRS\\_Can\\_-](#page-27-0)*

<span id="page-55-3"></span>**[SWS\_CanSM\_00461]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for the callback function [CanSM\\_CheckTransceiverWake-](#page-94-7)[FlagIndication](#page-94-7) (ref. to [\[SWS\\_CanSM\\_00460\]](#page-55-2)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the respective network with

**7.2.20.3.25 State operation to do in: S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP**

<span id="page-55-4"></span>**[SWS\_CanSM\_00462]** dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP, the CanSM module operate the do action DO\_CHECK\_WFLAG and therefore repeat the API request CanIf\_CheckTrcvWake-Flag (ref. [\[SWS\\_CanSM\\_91002\]](#page-97-5)) and use the configured CAN Transceiver of the

56 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

related Network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) as Transceiver parameter.c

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

**Figure 7.5: CANSM\_BSM\_DeinitPnNotSupported, sub state machine of**

57 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**7.2.20.4 Sub state machine: CANSM\_BSM\_DeinitPnNotSupported**

do / DO\_SET\_CC\_MODE\_SLEEP

T\_CC\_SLEEP\_INDICATED

T\_TRCV\_NORMAL\_INDICATED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_NORMAL

do / DO\_SET\_TRCV\_MODE\_STANDBY

T\_TRCV\_STANDBY\_INDICATED

ExitPoint

**CANSM\_BSM\_S\_PRE\_NOCOM**

do / DO\_SET\_CC\_MODE\_STOPPED

*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

stm CANSM\_BSM\_DeinitPnNotSupported

**7.2.20.4.1 State operation to do in: S\_CC\_STOPPED**

**7.2.20.4.3 Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.20.4.4 Trigger: T\_CC\_STOPPED\_TIMEOUT**

**7.2.20.4.5 State operation to do in: S\_CC\_SLEEP**

*[Can\\_01145\)](#page-28-0)*

<span id="page-57-0"></span>**[SWS\_CanSM\_00464]** dAs long the sub state machine CANSM\_BSM\_DeinitPnNotSupported is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_SetControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-41-6)) is different.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-57-1"></span>**[SWS\_CanSM\_00465]** dThe guarding condition CANSM\_BSM\_\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported shall be passed, if all API calls of [\[SWS\\_CanSM\\_00464\]](#page-57-0) have returned E\_OK.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_-](#page-28-0)*

<span id="page-57-2"></span>**[SWS\_CanSM\_00466]** dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to stop the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00464\]](#page-57-0)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the CAN network with

<span id="page-57-3"></span>**[SWS\_CanSM\_00467]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for all supposed controller stopped mode indications (ref. to [\[SWS\\_CanSM\\_00466\]](#page-57-2)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the respective network with

<span id="page-57-4"></span>**[SWS\_CanSM\_00468]** dAs long the sub state machine CANSM\_BSM\_DeinitPnNotSupported is in the state S\_CC\_SLEEP, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_SLEEP and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_SetControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with

58 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**7.2.20.4.2 Guarding condition: CANSM\_BSM\_G\_CC\_STOPPED\_OK**

T\_CC\_STOPPED\_INDICATED.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

T\_CC\_STOPPED\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

ControllerMode equal to CAN\_CS\_SLEEP, if the current CAN controller mode (ref.

<span id="page-58-0"></span>**[SWS\_CanSM\_00469]** dThe guarding condition G\_CC\_SLEEP\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported shall be passed, if all API calls of [\[SWS\\_CanSM\\_00468\]](#page-57-4) have returned E\_OK.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-58-1"></span>**[SWS\_CanSM\_00470]** dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to set the CAN controllers of the CAN network to sleep mode (ref. to [\[SWS\\_CanSM\\_00468\]](#page-57-4)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the CAN network with

<span id="page-58-2"></span>**[SWS\_CanSM\_00471]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for all supposed controller sleep mode indications (ref. to [\[SWS\\_CanSM\\_00470\]](#page-58-1)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the respective network with

<span id="page-58-3"></span>**[SWS\_CanSM\_00472]** dIf for the CAN network a CAN Transceiver is configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)), then as long the sub state machine CANSM\_BSM\_DeinitPnNotSupported is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) the API request CanIf\_SetTrcv-Mode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with TransceiverMode equal to

59 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_CC\_SLEEP\_INDICATED.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

T\_CC\_SLEEP\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

CANTRCV\_TRCVMODE\_NORMAL.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.20.4.9 State operation to do in: S\_TRCV\_NORMAL**

to [\[SWS\\_CanSM\\_00638\]](#page-41-6)) is different.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.20.4.6 Guarding condition: G\_CC\_SLEEP\_E\_OK**

**7.2.20.4.7 Trigger: T\_CC\_SLEEP\_INDICATED**

**7.2.20.4.8 Trigger: T\_CC\_SLEEP\_TIMEOUT**

**7.2.20.4.10 Guarding condition: G\_TRCV\_NORMAL\_E\_OK**

**7.2.20.4.11 Trigger: T\_TRCV\_NORMAL\_INDICATED**

**7.2.20.4.12 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-59-0"></span>**[SWS\_CanSM\_00473]** dThe guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported shall be passed, if the API call of [\[SWS\\_CanSM\\_00472\]](#page-58-3) has returned E\_OK.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-59-1"></span>**[SWS\_CanSM\_00474]** dIf CanSM module has got the CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to [\[SWS\\_CanSM\\_00399\]](#page-92-1)) for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) after the respective request (ref. to [\[SWS\\_CanSM\\_00472\]](#page-58-3)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the CAN network with

<span id="page-59-4"></span>**[SWS\_CanSM\_00556]** dIf no CAN Transceiver is configured for the CAN network, then this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the CAN network in the state S\_TRCV\_NORMAL with T\_TRCV\_NORMAL\_INDICATED.c

<span id="page-59-2"></span>**[SWS\_CanSM\_00475]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for the supposed transceiver normal indication (ref. to [\[SWS\\_CanSM\\_00474\]](#page-59-1)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the respective network with

<span id="page-59-3"></span>**[SWS\_CanSM\_00476]** dIf for the CAN network a CAN Transceiver is configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)), then as long the sub state machine CANSM\_BSM\_DeinitPnNotSupported is in the state S\_TRCV\_STANDBY, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_STANDBY and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) the API request CanIf\_SetTrcv-Mode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with TransceiverMode equal to

60 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_TRCV\_NORMAL\_INDICATED.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

T\_TRCV\_NORMAL\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

CANTRCV\_TRCVMODE\_STANDBY.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.20.4.13 State operation to do in: S\_TRCV\_STANDBY**

**7.2.20.4.14 Guarding condition: G\_TRCV\_STANDBY\_E\_OK**

**7.2.20.4.15 Trigger: T\_TRCV\_STANDBY\_INDICATED**

*[Can\\_01145\)](#page-28-0)*

<span id="page-60-0"></span>**[SWS\_CanSM\_00477]** dThe guarding condition G\_TRCV\_STANDBY\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported shall be passed, if the API call of [\[SWS\\_CanSM\\_00476\]](#page-59-3) has returned E\_OK.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-60-1"></span>**[SWS\_CanSM\_00478]** dIf CanSM module has got the CANTRCV\_TRCVMODE\_STANDBY mode indication (ref. to [\[SWS\\_CanSM\\_00399\]](#page-92-1)) for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) after the respective request (ref. to [\[SWS\\_CanSM\\_00476\]](#page-59-3)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the CAN network with

<span id="page-60-3"></span>**[SWS\_CanSM\_00557]** dIf no CAN Transceiver is configured for the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)), then this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the CAN network in the state S\_TRCV\_STANDBY with T\_TRCV\_STANDBY\_INDICATED.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_-](#page-28-0)*

<span id="page-60-2"></span>**[SWS\_CanSM\_00479]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for the supposed transceiver standby indication (ref. to [\[SWS\\_CanSM\\_00478\]](#page-60-1)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the respective network with CANSM\_BSM\_T\_TRCV\_STANDBY\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

61 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_TRCV\_STANDBY\_INDICATED.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

**7.2.20.4.16 Trigger: CANSM\_BSM\_T\_TRCV\_STANDBY\_TIMEOUT**

T\_RESTART\_CC\_TIMEOUT

<span id="page-61-0"></span>**7.2.21 Sub state machine: CANSM\_BSM\_S\_SILENTCOM\_BOR**

do / DO\_SET\_CC\_MODE\_STARTED

ExitPoint

DEM\_EVENT\_STATUS\_PRE\_FAILED.c*[\(SRS\\_BSW\\_00422\)](#page-20-0)*

**7.2.21.2 State operation: S\_RESTART\_CC**

*[SRS\\_Can\\_01144,](#page-28-1) [SRS\\_Can\\_01146\)](#page-29-0)*

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

S\_RESTART\_CC

**Figure 7.6: CANSM\_BSM\_S\_SILENTCOM\_BOR, sub state machine of CANSM\_BSM**

<span id="page-61-1"></span>**[SWS\_CanSM\_00605]** dThe effect E\_BUS\_OFF of the sub state machine CANSM\_BSM\_S\_FULLCOM CANSM\_BSM\_S\_SILENTCOM\_BOR shall invocate Dem\_- SetEventStatus (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters EventId := [CANSM\\_E\\_BUS\\_OFF](#page-111-1) (ref. to [\[ECUC\\_CanSM\\_00070\]](#page-111-2)) and EventStatus :=

<span id="page-61-2"></span>**[SWS\_CanSM\_00604]** dAs long the sub state machine CANSM\_BSM\_S\_SILENTCOM\_BOR is in the state S\_RESTART\_CC, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_SetControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-41-6)) is different.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145,](#page-28-0)*

62 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[G\_RESTART\_CC\_E\_OK]

CANSM\_BSM\_S\_RESTART\_CC\_WAIT

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

stm CANSM\_BSM\_S\_SILENTCOM\_BOR

/E\_BUS\_OFF

EntryPoint

**7.2.21.1 Effect: E\_BUS\_OFF**

**7.2.21.3 G\_RESTART\_CC\_E\_OK**

*[SRS\\_Can\\_01144,](#page-28-1) [SRS\\_Can\\_01146\)](#page-29-0)*

*[Can\\_01144,](#page-28-1) [SRS\\_Can\\_01146\)](#page-29-0)*

*[SRS\\_Can\\_01146\)](#page-29-0)*

**7.2.21.6 Effect: E\_TX\_OFF**

troller is already TX OFF, ref. to CanIf SWS).

**7.2.21.5 T\_RESTART\_CC\_TIMEOUT**

**7.2.21.4 Trigger: T\_RESTART\_CC\_INDICATED**

<span id="page-62-2"></span>**[SWS\_CanSM\_00603]** dThe guarding condition G\_RESTART\_CC\_OK of the sub state machine CANSM\_BSM\_S\_SILENTCOM\_BOR shall be passed, if all API calls of [\[SWS\\_CanSM\\_00604\]](#page-61-2) have returned E\_OK.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145,](#page-28-0)*

<span id="page-62-0"></span>**[SWS\_CanSM\_00600]** dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to start the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00604\]](#page-61-2)), this shall trigger the sub state CANSM\_BSM\_S\_SILENTCOM\_BOR of the CAN network with T\_RESTART\_CC\_INDICATED.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145,](#page-28-0) [SRS\\_-](#page-28-1)*

<span id="page-62-1"></span>**[SWS\_CanSM\_00602]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for all supposed controller started mode indications (ref. to [\[SWS\\_CanSM\\_00600\]](#page-62-0)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_SILENTCOM\_BOR of the respective network with T\_RESTART\_CC\_TIMEOUT.c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01144,](#page-28-1)*

The effect E\_TX\_OFF shall do nothing (default PDU mode after restart of CAN con-

63 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

S\_TRCV\_NORMAL\_WAIT

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_NORMAL\_INDICATED

S\_CC\_STOPPED\_WAIT

[G\_CC\_STOPPED\_E\_OK]

[G\_TRCV\_NORMAL\_E\_OK]

S\_CC\_STARTED\_WAIT

[G\_CC\_STARTED\_E\_OK]

T\_CC\_STARTED\_INDICATED

T\_CC\_STARTED\_TIMEOUT

ExitPoint To FULLCOM

<span id="page-63-0"></span>**7.2.22 Sub state machine: CANSM\_BSM\_S\_PRE\_FULLCOM**

S\_TRCV\_NORMAL do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED

S\_CC\_STARTED do / DO\_SET\_CC\_MODE\_STARTED

**7.2.22.1 State operation to do in: S\_TRCV\_NORMAL**

T\_CC\_STARTED\_INDICATED

**Figure 7.7: CANSM\_BSM\_S\_PRE\_FULLCOM, sub state machine of CANSM\_BSM**

<span id="page-63-1"></span>**[SWS\_CanSM\_00483]** dIf for the CAN network a CAN Transceiver is configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)), then as long the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) the API request CanIf\_SetTrcvMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with TransceiverMode equal to CANTRCV\_TRCVMODE\_NORMAL.c*[\(SRS\\_Can\\_01145,](#page-28-0)*

64 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_CC\_STOPPED\_INDICATED

T\_CC\_STOPPED\_INDICATED T\_CC\_STOPPED\_TIMEOUT

stm CANSM\_BSM\_S\_PRE\_FULLCOM

EntryPoint

*[SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.22.2 Guarding condition: G\_TRCV\_NORMAL\_E\_OK**

**7.2.22.3 Trigger: T\_TRCV\_NORMAL\_INDICATED**

**7.2.22.4 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

**7.2.22.5 State operation to do in: S\_CC\_STOPPED**

<span id="page-64-0"></span>**[SWS\_CanSM\_00484]** dThe guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM shall be passed, if the API call of [\[SWS\\_CanSM\\_00483\]](#page-63-1) has returned E\_OK.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

<span id="page-64-1"></span>**[SWS\_CanSM\_00485]** dIf CanSM module has got the CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to [\[SWS\\_CanSM\\_00399\]](#page-92-1)) for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) after the respective request (ref. to [\[SWS\\_CanSM\\_00483\]](#page-63-1)), this shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the CAN network with

<span id="page-64-4"></span>**[SWS\_CanSM\_00558]** dIf no CAN Transceiver is configured for the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)), then this shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the CAN network in the state S\_TRCV\_NORMAL with

<span id="page-64-2"></span>**[SWS\_CanSM\_00486]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for the supposed transceiver normal indication (ref. to [\[SWS\\_CanSM\\_00485\]](#page-64-1)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the respective network with

<span id="page-64-3"></span>**[SWS\_CanSM\_00487]** dAs long the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_SetControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-41-6)) is different.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

65 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_TRCV\_NORMAL\_INDICATED.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

T\_TRCV\_NORMAL\_INDICATED.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

T\_TRCV\_NORMAL\_TIMEOUT.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.22.6 Guarding condition: G\_CC\_STOPPED\_OK**

**7.2.22.7 Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.22.8 Trigger: T\_CC\_STOPPED\_TIMEOUT**

<span id="page-65-0"></span>**[SWS\_CanSM\_00488]** dThe guarding condition G\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM shall be passed, if all API calls of [\[SWS\\_CanSM\\_00487\]](#page-64-3) have returned E\_OK.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

<span id="page-65-1"></span>**[SWS\_CanSM\_00489]** dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to stop the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00487\]](#page-64-3)), this shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the CAN network with

<span id="page-65-2"></span>**[SWS\_CanSM\_00490]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for all supposed controller stopped mode indications (ref. to [\[SWS\\_CanSM\\_00489\]](#page-65-1)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the respective network with

<span id="page-65-3"></span>**[SWS\_CanSM\_00491]** dAs long the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM is in the state S\_CC\_STARTED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_SetControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-41-6)) is different.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

<span id="page-65-4"></span>**[SWS\_CanSM\_00492]** dThe guarding condition G\_CC\_STARTED\_OK of the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM shall be passed, if all API calls of [\[SWS\\_CanSM\\_00491\]](#page-65-3) have returned E\_OK.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

66 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_CC\_STOPPED\_INDICATED.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

T\_CC\_STOPPED\_TIMEOUT.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.22.9 State operation to do in: S\_CC\_STARTED**

**7.2.22.10 Guarding condition: G\_CC\_STARTED\_OK**

**7.2.22.11 Trigger: T\_CC\_STARTED\_INDICATED**

**7.2.22.12 Trigger: T\_CC\_STARTED\_TIMEOUT**

<span id="page-66-0"></span>**[SWS\_CanSM\_00493]** dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to start the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00491\]](#page-65-3)), this shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the CAN network with

<span id="page-66-1"></span>**[SWS\_CanSM\_00494]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for all supposed controller started mode indications (ref. to [\[SWS\\_CanSM\\_00493\]](#page-66-0)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the respective network with

67 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_CC\_STARTED\_INDICATED.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

T\_CC\_STARTED\_TIMEOUT.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

S\_NO\_BUS\_OFF

[G\_BUS\_OFF\_PASSIVE] /E\_BUS\_OFF\_PASSIVE

T\_BUS\_OFF /E\_BUS\_OFF

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION

T\_TX\_TIMEOUT\_EXCEPTION

<span id="page-67-0"></span>**7.2.23 Sub state machine CANSM\_BSM\_S\_FULLCOM**

S\_BUS\_OFF\_CHECK

T\_BUS\_OFF /E\_BUS\_OFF

S\_RESTART\_CC

**Figure 7.8: CANSM\_BSM\_S\_FULLCOM, sub state machine of CANSM\_BSM**

<span id="page-67-1"></span>**[SWS\_CanSM\_00496]** dThe guarding condition G\_BUS\_OFF\_PASSIVE of the sub state machine CANSM\_BSM\_S\_FULLCOM shall be passed, if CANSM\_BOR\_TX\_CONFIRMATION\_POLLING is disabled (ref. to [\[ECUC\\_CanSM\\_00339\]](#page-109-2)) and the time duration since the effect E\_TX\_ON is greater or equal the configuration parameter CANSM\_BOR\_TIME\_TX\_ENSURED (ref. to

<span id="page-67-2"></span>**[SWS\_CanSM\_00497]** dThe guarding condition G\_BUS\_OFF\_PASSIVE of the sub state machine CANSM\_BSM\_S\_FULLCOM shall be passed, if CANSM\_BOR\_TX\_CONFIRMATION\_POLLING is enabled (ref. to [\[ECUC\\_CanSM\\_00339\]](#page-109-2)) and the API CanIf\_GetTxConfirmationState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) returns CANIF\_TX\_RX\_NOTIFICATION for all configured

68 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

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

**7.2.23.1 Guarding condition: G\_BUS\_OFF\_PASSIVE**

[\[ECUC\\_CanSM\\_00130\]](#page-108-0)).c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

AUTOSAR CP R23-11

EntryPoint

T\_CHANGE\_BR\_REQUEST /E\_CHANGE\_BR\_BSWM\_MODE

> ExitPoint CHANGE\_BR

CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)).c*[\(SRS\\_Can\\_-](#page-28-0)*

<span id="page-68-0"></span>**[SWS\_CanSM\_00498]** dThe effect E\_BUS\_OFF\_PASSIVE of the sub state machine CANSM\_BSM\_S\_FULLCOM shall invocate Dem\_SetEventStatus (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters EventId := [CANSM\\_E\\_BUS\\_OFF](#page-111-1) (ref. to [\[ECUC\\_CanSM\\_00070\]](#page-111-2)) and EventStatus := DEM\_EVENT\_STATUS\_PASSED.c

<span id="page-68-2"></span>**[SWS\_CanSM\_00507]** dIf no condition is present to deny the CanSM\_SetBaudrate request (ref. to [\[SWS\\_CanSM\\_00503\]](#page-89-1)), this shall trigger the state machine CANSM\_BSM\_S\_FULLCOM and respectively the parent state machine CanSM\_BSM with T\_CHANGE\_BR\_REQUEST (causes either a direct baud rate change if possible via CanIf\_SetBaudrate (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1))) or the start of the required

<span id="page-68-3"></span>**[SWS\_CanSM\_00528]** dThe effect E\_CHANGE\_BR\_BSWM\_MODE of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call for the corresponding CAN network the API BswM\_CanSM\_CurrentState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters Network := CanSMComMNetworkHandleRef and CurrentState :=

<span id="page-68-1"></span>**[SWS\_CanSM\_00500]** dThe callback function [CanSM\\_ControllerBusOff](#page-90-5) (ref. to [\[SWS\\_CanSM\\_00064\]](#page-90-2)) shall trigger the sub state machine CANSM\_BSM\_S\_FULLCOM for the CAN network with T\_BUS\_OFF, if one of its configured CAN controllers matches to the function parameter ControllerId of the callback function [CanSM\\_Con-](#page-90-5)

<span id="page-68-4"></span>**[SWS\_CanSM\_00653]** dIf more than one CAN controller belongs to one CAN network and for one of its controllers a bus-off is indicated with [CanSM\\_ControllerBusOff](#page-90-5), then the CanSM shall stop in context of the effect E\_BUS\_OFF the other CAN con-

69 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

toller(s) of the CAN network, too.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

asynchronous process to do thatc*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

CANSM\_BSWM\_CHANGE\_BAUDRATE.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

*[01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

*[\(SRS\\_BSW\\_00422\)](#page-20-0)*

**7.2.23.2 Effect: E\_BUS\_OFF\_PASSIVE**

**7.2.23.3 Trigger: T\_CHANGE\_BR\_REQUEST**

**7.2.23.4 Effect: E\_CHANGE\_BR\_BSWM\_MODE**

[trollerBusOff](#page-90-5).c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.23.5 Trigger: T\_BUS\_OFF**

<span id="page-69-1"></span>**[SWS\_CanSM\_00508]** dThe effect E\_BUS\_OFF of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call at 1st place for the corresponding CAN network the API BswM\_CanSM\_CurrentState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters Network := CanSMComMNetworkHandleRef and CurrentState

<span id="page-69-5"></span>**[SWS\_CanSM\_00521]** dThe effect E\_BUS\_OFF of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call at 2nd place for the corresponding CAN network the API ComM\_BusSM\_ModeIndication (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters Channel := [CanSMComMNetworkHandleRef](#page-109-0) (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)) and ComMode := COMM\_SILENT\_COMMUNICATION.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_-](#page-27-0)*

<span id="page-69-0"></span>**[SWS\_CanSM\_00522]** dThe effect E\_BUS\_OFF of the sub state machine CANSM\_BSM\_S\_FULLCOM shall invocate Dem\_SetEventStatus (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters EventId := [CANSM\\_E\\_BUS\\_OFF](#page-111-1) (ref. to [\[ECUC\\_CanSM\\_00070\]](#page-111-2)) and EventStatus := DEM\_EVENT\_STATUS\_PRE\_FAILED.c

<span id="page-69-2"></span>**[SWS\_CanSM\_00509]** dAs long the sub state machine CANSM\_BSM\_S\_FULLCOM is in the state S\_RESTART\_CC, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-41-6))

<span id="page-69-3"></span>**[SWS\_CanSM\_00510]** dThe guarding condition G\_RESTART\_CC\_OK of the sub state machine CANSM\_BSM\_S\_FULLCOM shall be passed, if all API calls of [\[SWS\\_CanSM\\_00509\]](#page-69-2) have returned E\_OK.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

<span id="page-69-4"></span>**[SWS\_CanSM\_00511]** dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to start the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00509\]](#page-69-2)), this shall trigger the sub state

70 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

:= CANSM\_BSWM\_BUS\_OFF.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.23.7 State operation to do in: S\_RESTART\_CC**

is different.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.23.9 Trigger: T\_RESTART\_CC\_INDICATED**

**7.2.23.8 Guarding condition: G\_RESTART\_CC\_OK**

**7.2.23.6 Effect: E\_BUS\_OFF**

*[01142\)](#page-27-0)*

*[\(SRS\\_BSW\\_00422\)](#page-20-0)*

CANSM\_BSM\_S\_FULLCOM of the CAN network with T\_RESTART\_CC\_INDICATED.c

<span id="page-70-0"></span>**[SWS\_CanSM\_00512]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for all supposed controller started mode indications (ref. to [\[SWS\\_CanSM\\_00511\]](#page-69-4)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_FULLCOM of the respective network with T\_RESTART\_CC\_TIMEOUT.c

<span id="page-70-1"></span>**[SWS\_CanSM\_00514]** dIf [CanSMEnableBusOffDelay](#page-109-3) is FALSE, then guarding condition G\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM shall be passed after a time duration of [CanSMBorTimeL1](#page-108-1) (ref. to [\[ECUC\\_CanSM\\_00128\]](#page-108-2)) related to the last T\_BUS\_OFF, if the count of bus-off recovery retries with E\_BUS\_OFF without passing the guarding condition G\_BUS\_OFF\_PASSIVE is lower than [CanSMBorCoun](#page-107-4)[terL1ToL2](#page-107-4) (ref. to [\[ECUC\\_CanSM\\_00131\]](#page-107-5)).c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

<span id="page-70-2"></span>**[SWS\_CanSM\_00515]** dIf [CanSMEnableBusOffDelay](#page-109-3) is FALSE, then the guarding condition G\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM shall be passed after a time duration of CanSMBorTimeL2 (ref. to [\[ECUC\\_CanSM\\_00129\]](#page-108-3)) related to the last T\_BUS\_OFF, if the count of bus-off recovery retries with E\_BUS\_OFF without passing the guarding condition G\_BUS\_OFF\_PASSIVE is greater than or equal to [CanSMBorCounterL1ToL2](#page-107-4) (ref. to [\[ECUC\\_CanSM\\_00131\]](#page-107-5)).c*[\(SRS\\_Can\\_01145,](#page-28-0)*

<span id="page-70-3"></span>**[SWS\_CanSM\_00636]** dIf [CanSMEnableBusOffDelay](#page-109-3) is TRUE, then the guarding conditions of [\[SWS\\_CanSM\\_00514\]](#page-70-1) and [\[SWS\\_CanSM\\_00515\]](#page-70-2) shall be passed after the specified time duration in each case plus the additional random delay value, which shall be requested after the bus-off event with the configured call out function [<User\\_GetBusOffDelay>](#page-99-2) (API name defined by [CanSMGetBusOffDelayFunc-](#page-104-1)

71 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

The effect E\_TX\_OFF shall do nothing.

**7.2.23.12 Guarding condition: G\_TX\_ON**

[tion](#page-104-1)).c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.23.11 Effect: E\_TX\_OFF**

*[SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.23.10 Trigger: T\_RESTART\_CC\_TIMEOUT**

<span id="page-71-3"></span>**[SWS\_CanSM\_00516]** dIf ECU passive is FALSE (ref. to [\[SWS\\_CanSM\\_00646\]](#page-79-2)), then the effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call at 1st place for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API function CanIf\_SetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters ControllerId := [CanSMControl](#page-107-2)[lerId](#page-107-2) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) and PduModeRequest := CANIF\_ONLINE.c

<span id="page-71-4"></span>**[SWS\_CanSM\_00648]** dIf ECU passive is TRUE (ref. to [\[SWS\\_CanSM\\_00646\]](#page-79-2)), then the effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call at 1st place for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API function CanIf\_SetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters ControllerId := [CanSM-](#page-107-2)[ControllerId](#page-107-2) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) and PduModeRequest :=

<span id="page-71-0"></span>**[SWS\_CanSM\_00517]** dThe effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call at 2nd place for the corresponding CAN network the API BswM\_CanSM\_CurrentState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters Network := [CanSMComMNetworkHandleRef](#page-109-0) and CurrentState :=

<span id="page-71-1"></span>**[SWS\_CanSM\_00518]** dThe effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call at 3rd place the API ComM\_BusSM\_ModeIndication (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters Channel := [CanSMComMNetworkHandleRef](#page-109-0) (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)) and ComMode :=

<span id="page-71-2"></span>**[SWS\_CanSM\_00584]** dThe callback function [CanSM\\_TxTimeoutException](#page-93-5) (ref. to [\[SWS\\_CanSM\\_00410\]](#page-93-1)) shall trigger the sub state machine CANSM\_BSM\_S\_FULLCOM

In the state S\_NO\_BUS\_OFF no state operation is required for the CanSM module.

72 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

CANSM\_BSWM\_FULL\_COMMUNICATION.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

COMM\_FULL\_COMMUNICATION.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

with T\_TX\_TIMEOUT\_EXCEPTION.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.23.13 Effect: E\_TX\_ON**

CANIF\_TX\_OFFLINE\_ACTIVE.c*[\(SRS\\_Can\\_01158\)](#page-30-1)*

**7.2.23.14 Trigger: T\_TX\_TIMEOUT\_EXCEPTION**

*[\(SRS\\_Can\\_01158\)](#page-30-1)*

**7.2.23.15 Notes**

S\_CC\_STOPPED\_WAIT

**7.2.23.16 Sub state machine: CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION**

S\_CC\_STARTED

T\_CC\_STARTED\_TIMEOUT

[G\_CC\_STOPPED\_E\_OK]

T\_CC\_STOPPED\_TIMEOUT

T\_CC\_STOPPED\_INDICATED T\_CC\_STOPPED\_INDICATED

EntryPoint S\_TX\_TIMEOUT\_EXCEPTION\_PROCEED

do / DO\_SET\_CC\_MODE\_STARTED()

[G\_CC\_STARTED\_E\_OK]

S\_CC\_STARTED\_WAIT

T\_CC\_STARTED\_INDICATED

**Figure 7.9: CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION, sub state machine of**

<span id="page-72-0"></span>**[SWS\_CanSM\_00576]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for all supposed controller stopped mode indications (ref. to [\[SWS\\_CanSM\\_00579\]](#page-73-1)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION of the respective network with

<span id="page-72-1"></span>**[SWS\_CanSM\_00577]** dThe guarding condition G\_CC\_STOPPED\_E\_OK of the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION shall be passed, if all API calls of [\[SWS\\_CanSM\\_00578\]](#page-73-0) have returned E\_OK.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_-](#page-27-0)*

73 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED()

stm CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION

ExitPoint TxTimeout

**7.2.23.16.1 Trigger: T\_CC\_STOPPED\_TIMEOUT**

T\_CC\_STOPPED\_TIMEOUT.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.23.16.2 Guarding condition: G\_CC\_STOPPED\_E\_OK**

**CANSM\_BSM\_S\_FULLCOM**

*[01142\)](#page-27-0)*

T\_CC\_STARTED\_INDICATED

**7.2.23.16.3 State operation: DO\_SET\_CC\_MODE\_STOPPED ()**

**7.2.23.16.4 Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.23.16.5 Trigger: T\_CC\_STARTED\_INDICATED**

*[01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

*[01142\)](#page-27-0)*

<span id="page-73-0"></span>**[SWS\_CanSM\_00578]** dAs long the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_SetControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-41-6)) is different.c*[\(SRS\\_Can\\_-](#page-28-0)*

<span id="page-73-1"></span>**[SWS\_CanSM\_00579]** dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to stop the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00524\]](#page-75-0)), this shall trigger the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION of the CAN network with

<span id="page-73-2"></span>**[SWS\_CanSM\_00580]** dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to start the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00582\]](#page-73-4)), this shall trigger the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION of the CAN network with

<span id="page-73-3"></span>**[SWS\_CanSM\_00581]** dThe guarding condition G\_CC\_STARTED\_E\_OK of the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION shall be passed, if all API calls of [\[SWS\\_CanSM\\_00582\]](#page-73-4) have returned E\_OK.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_-](#page-27-0)*

<span id="page-73-4"></span>**[SWS\_CanSM\_00582]** dAs long the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION is in the state S\_CC\_STARTED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to

74 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_CC\_STOPPED\_INDICATED.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

T\_CC\_STARTED\_INDICATED.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.23.16.6 Guarding condition: G\_CC\_STARTED\_E\_OK**

**7.2.23.16.7 State operation: DO\_SET\_CC\_MODE\_STARTED**

ExitPoint

S\_CC\_STOPPED\_WAIT

T\_CC\_STARTED\_INDICATED [G\_NO\_COM\_MODE\_NOT\_REQUESTED]

T\_CC\_STOPPED\_INDICATED /E\_CHANGE\_BAUDRATE

[G\_SET\_BAUDRATE\_DIRECT\_OK G\_NO\_COM\_MODE\_NOT\_REQUESTED]

FULL\_OR\_SILENT\_COM

[\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_SetControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-41-6)) is different.c*[\(SRS\\_Can\\_-](#page-28-0)*

**[SWS\_CanSM\_00655]** dIf the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION is triggered with T\_CC\_STARTED\_INDICATED, the API CanIf\_SetPduMode (ref. to

CANSM\_BSM\_S\_CHANGE\_BAUDRATE\_PROCEED

[G\_CC\_STOPPED\_E\_OK] T\_CC\_STOPPED\_TIMEOUT

[G\_SET\_BAUDRATE\_DIRECT\_NOT\_OK]

CANSM\_BSM\_CHANGE\_BR\_SYNC

S\_CC\_STARTED

S\_CC\_STARTED\_WAIT

**Figure 7.10: CANSM\_BSM\_S\_CHANGE\_BAUDRATE, sub state machine of CANSM\_BSM**

75 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[G\_CC\_STARTED\_E\_OK]

T\_CC\_STARTED\_INDICATED [G\_NO\_COM\_MODE\_REQUESTED]

T\_CC\_STARTED\_TIMEOUT

T\_CC\_STARTED\_INDICATED [G\_NO\_COM\_MODE\_NOT\_REQUESTED]

[\[SWS\\_CanSM\\_91002\]](#page-97-5)) shall be called with CANIF\_ONLINE.c*()*

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED /E\_CHANGE\_BAUDRATE

entry / DO\_SET\_BAUDRATE\_DIRECT

do / DO\_SET\_CC\_MODE\_STARTED

T\_CC\_STARTED\_INDICATED [G\_NO\_COM\_MODE\_REQUESTED]

<span id="page-74-0"></span>**7.2.24 Sub state machine: CANSM\_BSM\_S\_CHANGE\_BAUDRATE**

*[01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.23.16.8 ExitPoint: TxTimeout**

stm CANSM\_BSM\_S\_CHANGE\_BAUDRATE

[G\_SET\_BAUDRATE\_DIRECT\_OK G\_NO\_COM\_MODE\_REQUESTED]

> ExitPoint NO\_COM

EntryPoint

**7.2.24.1 State operation to do on entry: DO\_SET\_BAUDRATE\_DIRECT**

**7.2.24.2 Guarding condition: G\_SET\_BAUDRATE\_DIRECT\_OK**

**7.2.24.3 Guarding conditions: G\_SET\_BAUDRATE\_DIRECT\_NOT\_OK**

[Baudrate](#page-88-5).c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.24.4 State operation to do in: S\_CC\_STOPPED**

**7.2.24.5 Guarding condition: G\_CC\_STOPPED\_OK**

*[01142\)](#page-27-0)*

*[01142\)](#page-27-0)*

<span id="page-75-2"></span>**[SWS\_CanSM\_00639]** dThe state operation DO\_SET\_BAUDRATE\_DIRECT shall call the API request CanIf\_SetBaudrate (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1))) for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3) with the respective ControllerId parameter. It shall use as BaudRateConfigID parameter the respective function parameter BaudRateConfigID from the call [CanSM\\_Set-](#page-88-5)

<span id="page-75-3"></span>**[SWS\_CanSM\_00641]** dIf all CanIf\_SetBaudrate (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1))) (ref. to [\[SWS\\_CanSM\\_00639\]](#page-75-2)) requests returned with E\_OK, the guarding condition G\_SET\_BAUDRATE\_DIRECT\_OK shall be passed.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_-](#page-27-0)*

<span id="page-75-4"></span>**[SWS\_CanSM\_00642]** dIf any of the CanIf\_SetBaudrate (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1))) (ref. to [\[SWS\\_CanSM\\_00639\]](#page-75-2)) requests did return with E\_NOT\_OK, the guarding condition G\_SET\_BAUDRATE\_NOT\_OK of the state CANSM\_BSM\_CHANGE\_BR\_SYNC shall be passed.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_-](#page-27-0)*

<span id="page-75-0"></span>**[SWS\_CanSM\_00524]** dAs long the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_SetControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-41-6)) is different.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

<span id="page-75-1"></span>**[SWS\_CanSM\_00525]** dThe guarding condition G\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE shall be passed, if all API calls of [\[SWS\\_CanSM\\_00524\]](#page-75-0) have returned E\_OK.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

76 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**7.2.24.6 Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.24.7 Trigger: T\_CC\_STOPPED\_TIMEOUT**

**7.2.24.8 Effect: E\_CHANGE\_BAUDRATE**

**7.2.24.9 State operation to do in: S\_CC\_STARTED**

*[01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

*[Can\\_01142\)](#page-27-0)*

<span id="page-76-0"></span>**[SWS\_CanSM\_00526]** dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to stop the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00524\]](#page-75-0)), this shall trigger the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE of the CAN network with

<span id="page-76-1"></span>**[SWS\_CanSM\_00527]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for all supposed controller stopped mode indications (ref. to [\[SWS\\_CanSM\\_00526\]](#page-76-0)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE of the respective network with

<span id="page-76-2"></span>**[SWS\_CanSM\_00529]** dThe effect E\_CHANGE\_BAUDRATE of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE shall call at 1st place for the corresponding CAN network the API ComM\_BusSM\_ModeIndication (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters Channel := [CanSMComMNetworkHandleRef](#page-109-0) (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)) and ComMode := COMM\_NO\_COMMUNICATION.c*[\(SRS\\_Can\\_-](#page-28-0)*

<span id="page-76-3"></span>**[SWS\_CanSM\_00531]** dThe effect E\_CHANGE\_BAUDRATE of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE shall call at 2nd place for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_SetBaudrate (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1))) with the respective ControllerId parameter and shall use as BaudRateConfigID parameter the remembered BaudRateConfigID from the call [CanSM\\_SetBaudrate](#page-88-5).c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_-](#page-27-0)*

<span id="page-76-4"></span>**[SWS\_CanSM\_00532]** dAs long the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE is in the state S\_CC\_STARTED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) the API request CanIf\_SetControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-41-6)) is different.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

77 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_CC\_STOPPED\_INDICATED.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

T\_CC\_STOPPED\_TIMEOUT.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.24.10 Guarding condition: G\_CC\_STARTED\_OK**

**7.2.24.11 Trigger: T\_CC\_STARTED\_INDICATED**

**7.2.24.12 Trigger: T\_CC\_STARTED\_TIMEOUT**

*[Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

<span id="page-77-0"></span>**[SWS\_CanSM\_00533]** dThe guarding condition G\_CC\_STARTED\_OK of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE shall be passed, if all API calls of [\[SWS\\_CanSM\\_00532\]](#page-76-4) have returned E\_OK.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

<span id="page-77-1"></span>**[SWS\_CanSM\_00534]** dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-91-4)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) after the respective requests to start the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00532\]](#page-76-4)), this shall trigger the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE of the CAN network with

<span id="page-77-2"></span>**[SWS\_CanSM\_00535]** dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-103-3)) for all supposed controller started mode indications (ref. to[\[SWS\\_CanSM\\_00534\]](#page-77-1)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE of the respective network with

<span id="page-77-3"></span>**[SWS\_CanSM\_00542]** dThe sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE shall pass the guarding condition G\_NO\_COM\_MODE\_REQUESTED, if the latest accepted communication mode request with [CanSM\\_RequestComMode](#page-83-5) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-41-5)) for the respective network handle of the state machine has been with the parameter ComM\_Mode equal to COMM\_NO\_COMMUNICATION.c*[\(SRS\\_-](#page-28-0)*

<span id="page-77-4"></span>**[SWS\_CanSM\_00543]** dThe sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE shall pass the guarding condition G\_NO\_COM\_MODE\_NOT\_REQUESTED, if the latest accepted communication mode request with [CanSM\\_RequestComMode](#page-83-5) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-41-5)) for the respective network handle of the state machine has been with the parameter ComM\_Mode equal to COMM\_SILENT\_COMMUNICATION or

78 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_CC\_STARTED\_INDICATED.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

T\_CC\_STARTED\_TIMEOUT.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

**7.2.24.13 Guarding condition: G\_NO\_COM\_MODE\_REQUESTED**

**7.2.24.14 Guarding condition: G\_NO\_COM\_MODE\_NOT\_REQUESTED**

COMM\_FULL\_COMMUNICATION.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

Section "Error Handling" of the document [\[2\]](#page-10-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-78-5"></span>**[SWS\_CanSM\_00654] Definiton of development errors in module CanSM** d

<span id="page-78-6"></span>**[SWS\_CanSM\_00664] Definiton of runtime errors in module CanSM** d

*Type of error Related error code Error value*

79 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Type of error Related error code Error value* API service used without module initialization CANSM\_E\_UNINIT 0x01 API service called with wrong pointer CANSM\_E\_PARAM\_POINTER 0x02 API service called with wrong parameter CANSM\_E\_INVALID\_NETWORK\_HANDLE 0x03 API service called with wrong parameter CANSM\_E\_PARAM\_CONTROLLER 0x04 API service called with wrong parameter CANSM\_E\_PARAM\_TRANSCEIVER 0x05

<span id="page-78-11"></span><span id="page-78-10"></span><span id="page-78-9"></span><span id="page-78-8"></span><span id="page-78-7"></span>CANSM\_E\_NOT\_IN\_NO\_COM 0x0B

CANSM\_E\_MODE\_REQUEST\_TIMEOUT 0x0A

<span id="page-78-0"></span>**7.3 Error Classification**

the respective subsections below.

<span id="page-78-1"></span>**7.3.1 Development Errors**

DeInit API service called when not all CAN networks are in state CANSM\_NO\_

Mode request for a network failed more often than

COMMUNICATION

c*[\(SRS\\_BSW\\_00337\)](#page-17-0)*

<span id="page-78-2"></span>**7.3.2 Runtime Errors**

allowed by configuration

c*[\(SRS\\_BSW\\_00466\)](#page-21-1)*

<span id="page-78-3"></span>**7.3.3 Transient Faults**

There are no transient faults.

<span id="page-78-4"></span>**7.3.4 Production Errors**

There are no production errors.

BSW modules.

<span id="page-79-0"></span>**7.3.5 Extended Production Errors**

**7.3.5.1 CANSM\_E\_BUS\_OFF**

**[SWS\_CanSM\_00666]** d

*Detection Criteria:*

*Secondary Parameters:*

c*()*

There are no extended production errors.

*Short Description:* Bus-off detection

*Recommended DTC:* Assigned by DEM

*Monitor Frequency* Continuous

*MIL illumniation:* Assigned by DEM

<span id="page-79-1"></span>**7.4 ECU online active / passive mode**

CANIF\_TX\_OFFLINE\_ACTIVE.c*[\(SRS\\_Can\\_01158\)](#page-30-1)*

None

*Error Name:* CANSM\_E\_BUS\_OFF (ref. to ECUC\_CanSM\_00070)

successful recovery

*Long Description:* The bus-off recovery state machine of a CAN network has

PASSIVE)

<span id="page-79-2"></span>**[SWS\_CanSM\_00646]** dThe CanSM module shall store the state of the requested

<span id="page-79-3"></span>**[SWS\_CanSM\_00649]** dWhen [CanSM\\_SetEcuPassive](#page-90-6) is called with CanSM\_Passive=true; (ref. to [\[SWS\\_CanSM\\_00644\]](#page-90-3)), then the CanSM shall change all PDU modes of the configured CAN controllers, which are CANIF\_ONLINE at the moment to CANIF\_TX\_OFFLINE\_ACTIVE by calling the API CanIf\_Set-PduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters ControllerId := [CanSMControllerId](#page-107-2) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) and PduModeRequest :=

80 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

ECU passive mode (ref. to [\[SWS\\_CanSM\\_00644\]](#page-90-3)).c*[\(SRS\\_Can\\_01158\)](#page-30-1)*

*Time Required:* PRE\_FAILED immediately (in error interrupt context),

detected a certain amount of sequential bus-offs without

Fail PRE\_FAILED when CanSM\_ControllerBusOff is called (T\_BUS\_OFF/E\_BUS\_OFF),

Pass After successful transmission of a CAN frame

FAILED depending on debounce configuration of DEM

debouncing to be defined by OEM in DEM

(G\_BUS\_OFF\_PASSIVE/E\_BUS\_OFF\_

<span id="page-80-1"></span>**[SWS\_CanSM\_00650]** dIf [CanSM\\_SetEcuPassive](#page-90-6) called with CanSM\_Passive= false; (ref. to [\[SWS\\_CanSM\\_00644\]](#page-90-3)), then the CanSM shall change all PDU modes of the configured CAN controllers, which are CANIF\_TX\_OFFLINE\_ACTIVE at the moment to CANIF\_ONLINE by calling the API CanIf\_SetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) with the parameters ControllerId := [CanSMControl](#page-107-2)[lerId](#page-107-2) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) and PduModeRequest := CANIF\_ONLINE.c

<span id="page-80-2"></span>**[SWS\_CanSM\_00656]** dIf the CanSM module needs informations about the actual PduMode, the CanSM shall call the API CanIf\_GetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-97-5)) to get the current Pdu Mode of the CanIf.c*[\(SRS\\_Can\\_01158\)](#page-30-1)*

The CanSM shall cover the software module design requirements of the [\[12,](#page-10-14) General

81 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*[\(SRS\\_Can\\_01158\)](#page-30-1)*

<span id="page-80-0"></span>**7.5 Non-functional design rules**

Requirements on Basic Software Modules].

<span id="page-81-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

Can Can\_GeneralTypes.h Can\_ControllerStateType CanIf CanIf.h CanIf\_NotifStatusType

CanTrcv Can\_GeneralTypes.h CanTrcv\_TrcvModeType ComM Rte\_ComM\_Type.h ComM\_ModeType ComStack\_Types ComStack\_Types.h NetworkHandleType Dem Rte\_Dem\_Type.h Dem\_EventIdType

**[SWS\_CanSM\_00243] Definition of imported datatypes of module CanSM** d

CanIf.h CanIf\_PduModeType

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

The following tables contain the type definitions of the CanSM module.

<span id="page-81-4"></span>**[SWS\_CanSM\_00597] Definition of datatype CanSM\_ConfigType** d

*Description* This type defines a data structure for the post build parameters of the CanSM. At initialization the

82 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

CanSM gets a pointer to a structure of this type to get access to its configuration data, which is

*Type* –

*Comment* –

necessary for initialization.

<span id="page-81-1"></span>**8.1 Imported types**

<span id="page-81-2"></span>**8.2 Type definitions**

<span id="page-81-3"></span>**8.2.1 CanSM\_ConfigType**

*Kind* Structure

*Available via* CanSM.h

*Elements*

*Name* CanSM\_ConfigType

<span id="page-81-5"></span>–

c*[\(SRS\\_BSW\\_00400,](#page-19-0) [SRS\\_BSW\\_00438\)](#page-20-1)*

c*()*

<span id="page-82-0"></span>**8.2.2 CanSM\_BswMCurrentStateType**

*Name* CanSM\_BswMCurrentStateType

CANSM\_BSWM\_NO\_ COMMUNICATION

CANSM\_BSWM\_SILENT\_ COMMUNICATION

CANSM\_BSWM\_FULL\_ COMMUNICATION

CANSM\_BSWM\_ CHANGE\_BAUDRATE

*Kind* Enumeration

*Available via* CanSM.h

c*[\(SRS\\_ModeMgm\\_09251\)](#page-36-0)*

<span id="page-82-2"></span>**8.3.1 CanSM\_Init**

<span id="page-82-1"></span>**8.3 Function definitions**

*Service Name* CanSM\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanSM.h

*Syntax* void CanSM\_Init (

)

*Description* This service initializes the CanSM module

*Range*

<span id="page-82-5"></span>**[SWS\_CanSM\_00598] Definition of datatype CanSM\_BswMCurrentStateType** d

CANSM\_BSWM\_BUS\_OFF – –

The following sections specify the provided API functions of the CanSM module.

<span id="page-82-3"></span>[const CanSM\\_ConfigType\\*](#page-81-5) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to init structure for the post build parameters of the Can SM

c*[\(SRS\\_BSW\\_00405,](#page-19-1) [SRS\\_BSW\\_00101,](#page-15-1) [SRS\\_BSW\\_00406,](#page-19-2) [SRS\\_BSW\\_00358,](#page-17-1)*

83 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*[SRS\\_BSW\\_00414,](#page-19-3) [SRS\\_BSW\\_00404,](#page-19-4) [SRS\\_BSW\\_00400,](#page-19-0) [SRS\\_BSW\\_00438\)](#page-20-1)*

*Description* Can specific communication modes / states notified to the BswM module

<span id="page-82-4"></span>**[SWS\_CanSM\_00023] Definition of API function CanSM\_Init** d

– –

– –

– –

– –

<span id="page-83-0"></span>**8.3.2 CanSM\_DeInit**

*Service Name* CanSM\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x14

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanSM.h

*Syntax* void CanSM\_DeInit (

<span id="page-83-6"></span>void )

*Description* This service de-initializes the CanSM module.

[SWS\_BSW\_00232], [SWS\_BSW\_00233].

the state CANSM\_NO\_COMMUNICATION.

<span id="page-83-1"></span>**8.3.3 CanSM\_RequestComMode**

*Service Name* CanSM\_RequestComMode

)

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanSM.h

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType CanSM\_RequestComMode (

*Reentrancy* Reentrant (only for different network handles)

*Return value* Std\_ReturnType E\_OK: Service accepted

<span id="page-83-5"></span>NetworkHandleType network, ComM\_ModeType ComM\_Mode

<span id="page-83-2"></span>**[SWS\_CanSM\_91001] Definition of API function CanSM\_DeInit** d

c*[\(SRS\\_Can\\_01164,](#page-30-0) [SRS\\_BSW\\_00336\)](#page-17-2)* Note: General behavior and constraints on de-initialization functions are specified by [SWS\_BSW\_00152], [SWS\_BSW\_00072],

Caveat: Caller of the [CanSM\\_DeInit](#page-83-6) function has to ensure all CAN networks are in

<span id="page-83-3"></span>**[SWS\_CanSM\_00660]** dIf development error detection for the CanSM module is enabled: The function [CanSM\\_DeInit](#page-83-6) shall raise the error CANSM\_E\_NOT\_IN\_NO\_COM if not all CAN networks are in state CANSM\_NO\_COMMUNICATION.c*[\(SRS\\_BSW\\_00369\)](#page-18-0)*

<span id="page-83-4"></span>**[SWS\_CanSM\_00062] Definition of API function CanSM\_RequestComMode** d

*Parameters (in)* network Handle of destined communication network for request

ComM\_Mode Requested communication mode

*Description* This service shall change the communication mode of a CAN network to the requested one.

84 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

E\_NOT\_OK: Service denied

c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)* Remark: Please refer to [\[5,](#page-10-7) Specification of Communication Manager] for a detailed description of the communication modes.

<span id="page-84-4"></span>**[SWS\_CanSM\_00369]** dThe function [CanSM\\_RequestComMode](#page-83-5) shall accept its request, if the NetworkHandle parameter of the request is a handle contained in the configuration of the CanSM module (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c*[\(SRS\\_Can\\_01145,](#page-28-0)*

<span id="page-84-5"></span>**[SWS\_CanSM\_00370]** dThe function [CanSM\\_RequestComMode](#page-83-5) shall deny its request, if the NetworkHandle parameter of the request is not a handle contained in the configuration of the CanSM module (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c*[\(SRS\\_Can\\_-](#page-28-0)*

<span id="page-84-6"></span>**[SWS\_CanSM\_00555]** dThe CanSM module shall deny the API request[CanSM\\_-](#page-83-5) [RequestComMode](#page-83-5), if the initial transition for the requested CAN network is not finished yet after the [CanSM\\_Init](#page-82-3) request (ref. to [\[SWS\\_CanSM\\_00423\]](#page-41-4),

<span id="page-84-3"></span>**[SWS\_CanSM\_00183]** dThe function [CanSM\\_RequestComMode](#page-83-5) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_INVALID\\_NETWORK\\_HANDLE](#page-78-7), if it does not accept the network handle of

<span id="page-84-2"></span>**[SWS\_CanSM\_00182]** dIf the function [CanSM\\_RequestComMode](#page-83-5) accepts the request, the request shall be considered by the CanSM state machine (ref. to

<span id="page-84-1"></span>**[SWS\_CanSM\_00184]** dIf the CanSM module is not initialized, when the function [CanSM\\_RequestComMode](#page-83-5) is called, then this function shall call the function Det\_- ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_-](#page-78-8)

<span id="page-84-7"></span>**[SWS\_CanSM\_00063] Definition of API function CanSM\_GetCurrentComMode** d

*Parameters (in)* network Network handle, whose current communication mode shall be put out

85 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Parameters (out)* ComM\_ModePtr Pointer, where to put out the current communication mode 5

[\[SWS\\_CanSM\\_00430\]](#page-44-2)).c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

[\[SWS\\_CanSM\\_00635\]](#page-41-5)).c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

the request.c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

*[SRS\\_Can\\_01142\)](#page-27-0)*

*[01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

[UNINIT](#page-78-8).c*[\(SRS\\_BSW\\_00406\)](#page-19-2)*

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-84-0"></span>**8.3.4 CanSM\_GetCurrentComMode**

*Service Name* CanSM\_GetCurrentComMode

)

*Syntax* Std\_ReturnType CanSM\_GetCurrentComMode (

<span id="page-84-8"></span>NetworkHandleType network, ComM\_ModeType\* ComM\_ModePtr

4

<span id="page-85-3"></span>**[SWS\_CanSM\_00282]** dThe CanSM module shall return E\_NOT\_OK for the API request [CanSM\\_GetCurrentComMode](#page-84-8) until the call of the provided API [CanSM\\_Init](#page-82-3)

<span id="page-85-5"></span>**[SWS\_CanSM\_00371]** dThe function [CanSM\\_GetCurrentComMode](#page-84-8) shall accept its request, if the NetworkHandle parameter of the request is a handle contained in the configuration of the CanSM module (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c*[\(SRS\\_Can\\_-](#page-27-0)*

<span id="page-85-6"></span>**[SWS\_CanSM\_00372]** dThe function [CanSM\\_GetCurrentComMode](#page-84-8) shall deny its request, if the NetworkHandle parameter of the request is not a handle contained in the configuration of the CanSM module (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c*[\(SRS\\_Can\\_-](#page-27-0)*

<span id="page-85-1"></span>**[SWS\_CanSM\_00187]** dThe function [CanSM\\_GetCurrentComMode](#page-84-8) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_INVALID\\_NETWORK\\_HANDLE](#page-78-7), if it does not accept the network handle

<span id="page-85-0"></span>**[SWS\_CanSM\_00186]** dThe function [CanSM\\_GetCurrentComMode](#page-84-8) shall put out the current communication mode for the network handle (ref. to [\[SWS\\_CanSM\\_00266\]](#page-40-0)) to the designated pointer of type ComM\_ModeType, if it accepts the request.c*[\(SRS\\_-](#page-27-0)*

<span id="page-85-2"></span>**[SWS\_CanSM\_00188]** dIf the CanSM module is not initialized (ref. to [\[SWS\\_CanSM\\_00282\]](#page-85-3)), when the function [CanSM\\_GetCurrentComMode](#page-84-8) is called, then this function shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_UNINIT](#page-78-8).c*[\(SRS\\_-](#page-27-0)*

<span id="page-85-4"></span>**[SWS\_CanSM\_00360]** dThe function [CanSM\\_GetCurrentComMode](#page-84-8) shall report the development error [CANSM\\_E\\_PARAM\\_POINTER](#page-78-9) to the DET, if the user of this function

86 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

hands over a NULL-pointer as ComM\_ModePtr.c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

*Description* This service shall put out the current communication mode of a CAN network.

E\_NOT\_OK: Service denied

*Return value* Std\_ReturnType E\_OK: Service accepted

(ref. to [\[SWS\\_CanSM\\_00023\]](#page-82-4)).c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

*Available via* CanSM.h

of the request.c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

c*[\(SRS\\_ModeMgm\\_09084\)](#page-31-0)*

*[01142\)](#page-27-0)*

*[01142\)](#page-27-0)*

*[Can\\_01142\)](#page-27-0)*

*[Can\\_01142\)](#page-27-0)*

<span id="page-86-0"></span>**8.3.5 CanSM\_StartWakeupSource**

*Service Name* CanSM\_StartWakeupSource

)

[\[SWS\\_CanSM\\_00023\]](#page-82-4)).c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

(ref. to [\[SWS\\_CanSM\\_00023\]](#page-82-4)).c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

[\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

[\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanSM.h

c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

*[\(SRS\\_Can\\_01145\)](#page-28-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanSM\_StartWakeupSource (

*Parameters (in)* network Affected CAN network

*Return value* Std\_ReturnType E\_OK: Request accepted

<span id="page-86-7"></span>NetworkHandleType network

*Description* This function shall be called by EcuM when a wakeup source shall be started.

<span id="page-86-2"></span>**[SWS\_CanSM\_00611]** dThe API function [CanSM\\_StartWakeupSource](#page-86-7) shall return E\_NOT\_OK, if the CanSM module is not initialized yet with [CanSM\\_Init](#page-82-3) (ref. to

<span id="page-86-6"></span>**[SWS\_CanSM\_00617]** dThe function [CanSM\\_StartWakeupSource](#page-86-7) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_UNINIT](#page-78-8), if the CanSM module is not initialized yet with [CanSM\\_Init](#page-82-3)

<span id="page-86-3"></span>**[SWS\_CanSM\_00612]** dThe function [CanSM\\_StartWakeupSource](#page-86-7) shall return E\_NOT\_OK, if the CanSM module is initialized and the network parameter of the request is not a handle contained in the configuration of the CanSM module (ref. to

<span id="page-86-4"></span>**[SWS\_CanSM\_00613]** dThe function [CanSM\\_StartWakeupSource](#page-86-7) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_INVALID\\_NETWORK\\_HANDLE](#page-78-7), if the CanSM module is initialized and the requested handle is invalid concerning the CanSM configuration (ref. to

<span id="page-86-5"></span>**[SWS\_CanSM\_00616]** dThe function [CanSM\\_StartWakeupSource](#page-86-7) shall return E\_OK and it shall be considered as trigger (ref. to [\[SWS\\_CanSM\\_00607\]](#page-42-8)) for the state machine of the related network, if the CanSM module is initialized and the requested handle is valid concerning the CanSM configuration (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c

87 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-86-1"></span>**[SWS\_CanSM\_00609] Definition of API function CanSM\_StartWakeupSource** d

E\_NOT\_OK: Request denied

<span id="page-87-0"></span>**8.3.6 CanSM\_StopWakeupSource**

*Service Name* CanSM\_StopWakeupSource

)

[\[SWS\\_CanSM\\_00023\]](#page-82-4)).c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

to [\[SWS\\_CanSM\\_00023\]](#page-82-4)).c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

[\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

[\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanSM.h

c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

*[\(SRS\\_Can\\_01145\)](#page-28-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanSM\_StopWakeupSource (

*Parameters (in)* network Affected CAN network

*Return value* Std\_ReturnType E\_OK: Request accepted

<span id="page-87-7"></span>NetworkHandleType network

*Description* This function shall be called by EcuM when a wakeup source shall be stopped.

<span id="page-87-2"></span>**[SWS\_CanSM\_00618]** dThe API function [CanSM\\_StopWakeupSource](#page-87-7) shall return E\_NOT\_OK, if the CanSM module is not initialized yet with [CanSM\\_Init](#page-82-3) (ref. to

<span id="page-87-3"></span>**[SWS\_CanSM\_00619]** dThe function [CanSM\\_StopWakeupSource](#page-87-7) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_UNINIT](#page-78-8), if the CanSM module is not initialized yet with [CanSM\\_Init](#page-82-3) (ref.

<span id="page-87-4"></span>**[SWS\_CanSM\_00620]** dThe function [CanSM\\_StopWakeupSource](#page-87-7) shall return E\_NOT\_OK, if the CanSM module is initialized and the network parameter of the request is not a handle contained in the configuration of the CanSM module (ref. to

<span id="page-87-5"></span>**[SWS\_CanSM\_00621]** dThe function [CanSM\\_StopWakeupSource](#page-87-7) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_INVALID\\_NETWORK\\_HANDLE](#page-78-7), if the CanSM module is initialized and the requested handle is invalid concerning the CanSM configuration (ref. to

<span id="page-87-6"></span>**[SWS\_CanSM\_00622]** dThe function [CanSM\\_StopWakeupSource](#page-87-7) shall return E\_OK and it shall be considered as trigger (ref. to [\[SWS\\_CanSM\\_00608\]](#page-42-9)) for the state machine of the related network, if the CanSM module is initialized and the requested handle is valid concerning the CanSM configuration (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c

88 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-87-1"></span>**[SWS\_CanSM\_00610] Definition of API function CanSM\_StopWakeupSource** d

E\_NOT\_OK: Request denied

<span id="page-88-0"></span>**8.3.7 Optional**

**8.3.7.1 CanSM\_GetVersionInfo**

*Service Name* CanSM\_GetVersionInfo

*Service ID [hex]* 0x01

*Return value* None

*Available via* CanSM.h

**8.3.7.2 CanSM\_SetBaudrate**

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Service Name* CanSM\_SetBaudrate

)

*Syntax* Std\_ReturnType CanSM\_SetBaudrate (

*[00003\)](#page-15-2)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void CanSM\_GetVersionInfo (

)

c*[\(SRS\\_BSW\\_00407,](#page-19-5) [SRS\\_BSW\\_00003\)](#page-15-2)*

<span id="page-88-2"></span>**[SWS\_CanSM\_00024] Definition of API function CanSM\_GetVersionInfo** d

<span id="page-88-1"></span>Std\_VersionInfoType\* VersionInfo

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

<span id="page-88-3"></span>**[SWS\_CanSM\_00374]** dThe function [CanSM\\_GetVersionInfo](#page-88-1) shall report the development error [CANSM\\_E\\_PARAM\\_POINTER](#page-78-9) to the DET, if the user of this function hands over a NULL-pointer as VersionInfo.c*[\(SRS\\_BSW\\_00407,](#page-19-5) [SRS\\_BSW\\_-](#page-15-2)*

*Description* This service puts out the version information of this module (module ID, vendor ID, vendor

specific version numbers related to BSW00407)

<span id="page-88-4"></span>**[SWS\_CanSM\_00561] Definition of API function CanSM\_SetBaudrate** d

<span id="page-88-5"></span>NetworkHandleType Network, uint16 BaudRateConfigID

*Reentrancy* Reentrant for different Networks. Non reentrant for the same Network.

*Parameters (in)* Network Handle of the addressed CAN network for the baud rate change

*Return value* Std\_ReturnType E\_OK: Service request accepted, setting of (new) baud rate started

5

89 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

BaudRateConfigID references a baud rate configuration by ID (see CanController

E\_NOT\_OK: Service request not accepted

BaudRateConfigID)

4 *Description* This service shall start an asynchronous process to change the baud rate for the configured

<span id="page-89-6"></span>**[SWS\_CanSM\_00569]** dThe CanSM module shall provide the API function [CanSM\\_-](#page-88-5) [SetBaudrate](#page-88-5), if the [CanSMSetBaudrateApi](#page-106-0) parameter is configured with the value

<span id="page-89-7"></span>**[SWS\_CanSM\_00570]** dThe CanSM module shall not provide the API function [CanSM\\_SetBaudrate](#page-88-5), if the [CanSMSetBaudrateApi](#page-106-0) is configured with the value

<span id="page-89-0"></span>**[SWS\_CanSM\_00502]** dThe CanSM module shall deny the [CanSM\\_SetBaudrate](#page-88-5) API request, if the NetworkHandle parameter does not match to the configured Network handles of the CanSM module (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-109-1)).c*[\(SRS\\_Can\\_-](#page-27-0)*

<span id="page-89-2"></span>**[SWS\_CanSM\_00504]** dThe function [CanSM\\_SetBaudrate](#page-88-5) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_INVALID\\_NETWORK\\_HANDLE](#page-78-7), if it does not accept the network handle of

<span id="page-89-3"></span>**[SWS\_CanSM\_00505]** dThe function [CanSM\\_SetBaudrate](#page-88-5) shall deny its request, if the requested CAN network is not in the communication mode

<span id="page-89-5"></span>**[SWS\_CanSM\_00530]** dThe CanSM module shall deny the [CanSM\\_SetBaudrate](#page-88-5)

<span id="page-89-4"></span>**[SWS\_CanSM\_00506]** dIf the function [CanSM\\_SetBaudrate](#page-88-5) is called and the CanSM module is not initialized, then this function shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_-](#page-78-8)

<span id="page-89-1"></span>**[SWS\_CanSM\_00503]** dIIf no condition is present to deny the [CanSM\\_SetBau](#page-88-5)[drate](#page-88-5) request according to [\[SWS\\_CanSM\\_00502\]](#page-89-0) and [\[SWS\\_CanSM\\_00505\]](#page-89-3), [\[SWS\\_CanSM\\_00530\]](#page-89-5), then the CanSM module shall return E\_OK and operate the process for the requested baud rate change as specified with [\[SWS\\_CanSM\\_00507\]](#page-68-2).c

90 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

API request, if the CanSM module is not initialized.c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

the controllers might have to reset.

*Available via* CanSM.h

TRUE.c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

FALSE.c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

the request.c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

[UNINIT](#page-78-8).c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

*[\(SRS\\_Can\\_01142\)](#page-27-0)*

COMM\_FULL\_COMMUNICATION.c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

*[01142\)](#page-27-0)*

c*[\(SRS\\_Can\\_01142\)](#page-27-0)*

CAN controllers of a certain CAN network. Depending on necessary baud rate modifications

FALSE: set all CanSM channels back to non-passive

E\_NOT\_OK: Request not accepted

**8.3.7.3 CanSM\_SetEcuPassive**

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanSM.h

with the value TRUE.c*[\(SRS\\_Can\\_01158\)](#page-30-1)*

This is a list of functions provided for other modules.

<span id="page-90-0"></span>**8.4 Call-back notifications**

<span id="page-90-1"></span>**8.4.1 CanSM\_ControllerBusOff**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Service Name* CanSM\_ControllerBusOff

)

*Syntax* void CanSM\_ControllerBusOff (

*Reentrancy* Reentrant (only for different CanControllers)

<span id="page-90-5"></span>uint8 ControllerId

*Parameters (in)* ControllerId CAN controller, which detected a bus-off event

c*[\(SRS\\_Can\\_01158\)](#page-30-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanSM\_SetEcuPassive

)

*Syntax* Std\_ReturnType CanSM\_SetEcuPassive (

*Return value* Std\_ReturnType E\_OK: Request accepted

<span id="page-90-6"></span>boolean CanSM\_Passive

<span id="page-90-3"></span>**[SWS\_CanSM\_00644] Definition of API function CanSM\_SetEcuPassive** d

*Parameters (in)* CanSM\_Passive TRUE: set all CanSM channels to passive, i.e. receive only

*Description* This function can be used to set all CanSM channels of the ECU to a receive only mode.

<span id="page-90-4"></span>**[SWS\_CanSM\_00645]** dThe CanSM module shall provide the API function [CanSM\\_-](#page-90-6) [SetEcuPassive](#page-90-6), if the [CanSMTxOfflineActiveSupport](#page-106-1) parameter is configured

<span id="page-90-2"></span>**[SWS\_CanSM\_00064] Definition of callback function CanSM\_ControllerBusOff** d

5

91 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

4 *Description* This callback function notifies the CanSM about a bus-off event on a certain CAN controller,

<span id="page-91-1"></span>**[SWS\_CanSM\_00189]** dIf the function [CanSM\\_ControllerBusOff](#page-90-5) gets a Controller, which is not configured as CanSMControllerId in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_PARAM\\_CONTROLLER](#page-78-10).c

<span id="page-91-2"></span>**[SWS\_CanSM\_00190]** dIf the CanSM module is not initialized, when the function [CanSM\\_ControllerBusOff](#page-90-5) is called, then the function [CanSM\\_ControllerBu](#page-90-5)[sOff](#page-90-5) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_UNINIT](#page-78-8).c*[\(SRS\\_BSW\\_00359,](#page-17-3) [SRS\\_BSW\\_00333\)](#page-17-4)*

<span id="page-91-3"></span>**[SWS\_CanSM\_00235]** dIf the CanSM module is initialized and the input parameter Controller is one of the CAN controllers configured with the parameter CanSMControllerId, this bus-off event shall be considered by the CAN Network state machine

1.) The call context is either on interrupt level (interrupt mode) or on task level (polling

<span id="page-91-4"></span>**[SWS\_CanSM\_00396] Definition of callback function CanSM\_ControllerModeIn-**

Can\_ControllerStateType ControllerMode

ControllerMode Notified CAN controller mode

5

92 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

(ref. to [\[SWS\\_CanSM\\_00500\]](#page-68-1)).c*[\(SRS\\_BSW\\_00359,](#page-17-3) [SRS\\_BSW\\_00333\)](#page-17-4)*

2.) Reentrancy is necessary for multiple CAN controller usage.

<span id="page-91-0"></span>**8.4.2 CanSM\_ControllerModeIndication**

*Service Name* CanSM\_ControllerModeIndication

)

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Syntax* void CanSM\_ControllerModeIndication (

*Reentrancy* Reentrant (only for different CAN controllers)

<span id="page-91-5"></span>uint8 ControllerId,

*Parameters (in)* ControllerId CAN controller, whose mode has changed

CAN network.

*Available via* CanSM\_CanIf.h

c*[\(SRS\\_BSW\\_00359,](#page-17-3) [SRS\\_BSW\\_00333\)](#page-17-4)*

*[\(SRS\\_BSW\\_00359,](#page-17-3) [SRS\\_BSW\\_00333\)](#page-17-4)*

Additional remarks:

mode).

**dication** d

which needs to be considered with the specified bus-off recovery handling for the impacted

4

<span id="page-92-2"></span>**[SWS\_CanSM\_00397]** dIf the function [CanSM\\_ControllerModeIndication](#page-91-5) gets a ControllerId, which is not configured as CanSMControllerId in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_PARAM\\_CONTROLLER](#page-78-10).c

<span id="page-92-3"></span>**[SWS\_CanSM\_00398]** dIf the CanSM module is not initialized, when the function [CanSM\\_ControllerModeIndication](#page-91-5) is called, then the function [CanSM\\_-](#page-91-5) [ControllerModeIndication](#page-91-5) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_UNINIT](#page-78-8).c*[\(SRS\\_Can\\_-](#page-28-0)*

<span id="page-92-1"></span>**[SWS\_CanSM\_00399] Definition of callback function CanSM\_TransceiverMode**

CanTrcv\_TrcvModeType TransceiverMode

TransceiverMode Notified CAN transceiver mode

c*[\(SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)* Note: CANTRCV\_TRCVMODE\_SLEEP state can be requested to Can\_Trcv module only by integration code and not by CanSM module. Hence when [CanSM\\_TransceiverModeIndication](#page-92-5)() is invoked for

<span id="page-92-4"></span>**[SWS\_CanSM\_00400]** dIf the function [CanSM\\_TransceiverModeIndication](#page-92-5) gets a TransceiverId, which is not configured as CanSMTransceiverId in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_PARAM\\_TRANSCEIVER](#page-78-11).c

93 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Description* This callback shall notify the CanSM module about a CAN transceiver mode change.

CANTRCV\_TRCVMODE\_SLEEP, CanSM module should ignore this request.

*Parameters (in)* TransceiverId CAN transceiver, whose mode has changed

*Description* This callback shall notify the CanSM module about a CAN controller mode change.

*Available via* CanSM\_CanIf.h

<span id="page-92-0"></span>**8.4.3 CanSM\_TransceiverModeIndication**

*Service Name* CanSM\_TransceiverModeIndication

)

*Reentrancy* Reentrant for different CAN Transceivers

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*[\(SRS\\_Can\\_01145\)](#page-28-0)*

*Sync/Async* Synchronous

*Available via* CanSM\_CanIf.h

*Syntax* void CanSM\_TransceiverModeIndication (

<span id="page-92-5"></span>uint8 TransceiverId,

c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

*[\(SRS\\_Can\\_01145\)](#page-28-0)*

*[01145\)](#page-28-0)*

**Indication** d

<span id="page-93-2"></span>**[SWS\_CanSM\_00401]** dIf the CanSM module is not initialized, when the function [CanSM\\_TransceiverModeIndication](#page-92-5) is called, then the function [CanSM\\_-](#page-92-5) [TransceiverModeIndication](#page-92-5) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_UNINIT](#page-78-8).c*[\(SRS\\_Can\\_-](#page-28-0)*

<span id="page-93-1"></span>**[SWS\_CanSM\_00410] Definition of callback function CanSM\_TxTimeoutExcep-**

*Description* This function shall notify the CanSM module, that the CanNm has detected for the affected

<span id="page-93-3"></span>**[SWS\_CanSM\_00411]** dThe function [CanSM\\_TxTimeoutException](#page-93-5) shall report [CANSM\\_E\\_UNINIT](#page-78-8) to the DET, if the CanSM module is not initialized yet.c*[\(SRS\\_Can\\_-](#page-28-0)*

<span id="page-93-4"></span>**[SWS\_CanSM\_00412]** dIf the function [CanSM\\_TxTimeoutException](#page-93-5) is referenced with a Channel, which is not configured as CanSMNetworkHandle in the CanSM configuration, it shall report [CANSM\\_E\\_INVALID\\_NETWORK\\_HANDLE](#page-78-7) to the DET.c*[\(SRS\\_-](#page-28-0)*

94 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

network state machine of the CanSM module.

partial CAN network a tx timeout exception, which shall be recovered within the respective

*[01145\)](#page-28-0)*

**tion** d

*[01145\)](#page-28-0)*

*[Can\\_01145\)](#page-28-0)*

<span id="page-93-0"></span>**8.4.4 CanSM\_TxTimeoutException**

*Service Name* CanSM\_TxTimeoutException

)

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanSM\_CanIf.h

c*[\(SRS\\_Can\\_01142,](#page-27-0) [SRS\\_Can\\_01145\)](#page-28-0)*

*Syntax* void CanSM\_TxTimeoutException (

*Parameters (in)* Channel Affected CAN network

Remarks: Reentrancy is necessary for different Channels.

<span id="page-93-5"></span>NetworkHandleType Channel

<span id="page-94-0"></span>**8.4.5 CanSM\_ClearTrcvWufFlagIndication**

*Service Name* CanSM\_ClearTrcvWufFlagIndication

*Reentrancy* Reentrant for different CAN Transceivers

<span id="page-94-6"></span>)

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

*[\(SRS\\_Can\\_01145\)](#page-28-0)*

**WakeFlagIndication** d

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Sync/Async* Synchronous

*Available via* CanSM\_CanIf.h

[TRANSCEIVER](#page-78-11).c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

*Syntax* void CanSM\_ClearTrcvWufFlagIndication ( uint8 Transceiver

*Parameters (in)* Transceiver Requested Transceiver

notified CAN Transceiver.

<span id="page-94-1"></span>**8.4.6 CanSM\_CheckTransceiverWakeFlagIndication**

*Service Name* CanSM\_CheckTransceiverWakeFlagIndication

*Reentrancy* Reentrant for different CAN Transceivers

*Parameters (in)* Transceiver Requested Transceiver

)

*Syntax* void CanSM\_CheckTransceiverWakeFlagIndication ( uint8 Transceiver

**Indication** d

<span id="page-94-2"></span>**[SWS\_CanSM\_00413] Definition of callback function CanSM\_ClearTrcvWufFlag**

*Description* This callback function shall indicate the CanIf\_ClearTrcvWufFlag API process end for the

<span id="page-94-3"></span>**[SWS\_CanSM\_00414]** dThe function [CanSM\\_ClearTrcvWufFlagIndication](#page-94-6) shall report [CANSM\\_E\\_UNINIT](#page-78-8) to the DET, if the CanSM module is not initialized yet.c

<span id="page-94-4"></span>**[SWS\_CanSM\_00415]** dIf the function [CanSM\\_ClearTrcvWufFlagIndication](#page-94-6) gets a TransceiverId, which is not configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_PARAM\\_-](#page-78-11)

<span id="page-94-5"></span>**[SWS\_CanSM\_00416] Definition of callback function CanSM\_CheckTransceiver**

<span id="page-94-7"></span>5

95 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

4 *Description* This callback function indicates the CanIf\_CheckTrcvWakeFlag API process end for the notified

<span id="page-95-1"></span>**[SWS\_CanSM\_00417]** dThe function [CanSM\\_CheckTransceiverWakeFlagIndi](#page-94-7)[cation](#page-94-7) shall report [CANSM\\_E\\_UNINIT](#page-78-8) to the DET, if the CanSM module is not initial-

<span id="page-95-2"></span>**[SWS\_CanSM\_00418]** dIf the function [CanSM\\_CheckTransceiverWake-](#page-94-7)[FlagIndication](#page-94-7) gets a TransceiverId, which is not configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter

<span id="page-95-3"></span>**[SWS\_CanSM\_00419] Definition of callback function CanSM\_ConfirmPnAvail-**

*Parameters (in)* TransceiverId CAN transceiver, which was checked for PN availability

*Description* This callback function indicates that the transceiver is running in PN communication mode.

<span id="page-95-6"></span>**[SWS\_CanSM\_00546]** dThe function [CanSM\\_ConfirmPnAvailability](#page-95-7) shall notify the Can\_Nm module (ref. to [\[SWS\\_CanSM\\_00422\]](#page-40-4)), if it is called with a configured Transceiver as input parameter (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)).c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-95-4"></span>**[SWS\_CanSM\_00420]** dThe function [CanSM\\_ConfirmPnAvailability](#page-95-7) shall report [CANSM\\_E\\_UNINIT](#page-78-8) to the DET, if the CanSM module is not initialized yet.c*[\(SRS\\_Can\\_-](#page-28-0)*

<span id="page-95-5"></span>**[SWS\_CanSM\_00421]** dIf the function [CanSM\\_ConfirmPnAvailability](#page-95-7) gets a TransceiverId, which is not configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-110-2)) in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to

96 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

CAN Transceiver.

[CANSM\\_E\\_PARAM\\_TRANSCEIVER](#page-78-11).c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

*Syntax* void CanSM\_ConfirmPnAvailability (

<span id="page-95-7"></span>uint8 TransceiverId

<span id="page-95-0"></span>**8.4.7 CanSM\_ConfirmPnAvailability**

*Service Name* CanSM\_ConfirmPnAvailability

)

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

*[01145\)](#page-28-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanSM\_CanIf.h

*Available via* CanSM\_CanIf.h

ized yet.c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

**ability** d

[\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_PARAM\\_TRANSCEIVER](#page-78-11).c

<span id="page-96-5"></span>**[SWS\_CanSM\_91004]**{DRAFT} **Definition of callback function CanSM\_Confirm**

*Parameters (in)* ControllerId CAN controller, which was checked for PN availability

*Description* This callback function indicates that the controller is running in PN communication mode.

<span id="page-96-2"></span>**[SWS\_CanSM\_00668]**{DRAFT} dThe function [CanSM\\_ConfirmCtrlPnAvailabil](#page-96-6)[ity](#page-96-6) shall notify the CanNm module (ref. to [\[SWS\\_CanSM\\_00667\]](#page-40-6)), if it is called with a configured Controller as input parameter (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)).c*[\(SRS\\_-](#page-28-0)*

<span id="page-96-3"></span>**[SWS\_CanSM\_00669]**{DRAFT} dThe function [CanSM\\_ConfirmCtrlPnAvailabil](#page-96-6)[ity](#page-96-6) shall report [CANSM\\_E\\_UNINIT](#page-78-8) to the DET, if the CanSM module is not initialized

<span id="page-96-4"></span>**[SWS\_CanSM\_00670]**{DRAFT} dIf the function [CanSM\\_ConfirmCtrlPnAvail](#page-96-6)[ability](#page-96-6) gets a ControllerId, which is not configured (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-107-3)) in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-98-1)) with ErrorId parameter [CANSM\\_E\\_PARAM\\_CON-](#page-78-10)

For details refer to the chapter 8.5 "Scheduled functions" in SWS\_BSWGeneral.

97 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*[\(SRS\\_Can\\_01145\)](#page-28-0)*

**CtrlPnAvailability** d

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

yet.c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

[TROLLER](#page-78-10).c*[\(SRS\\_Can\\_01145\)](#page-28-0)*

<span id="page-96-1"></span>**8.5 Scheduled functions**

*[Can\\_01145\)](#page-28-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanSM\_CanIf.h

<span id="page-96-0"></span>**8.4.8 CanSM\_ConfirmCtrlPnAvailability**

<span id="page-96-6"></span>)

*Service Name* CanSM\_ConfirmCtrlPnAvailability (draft)

*Syntax* void CanSM\_ConfirmCtrlPnAvailability ( uint8 ControllerId

**Tags:** atp.Status=draft

<span id="page-97-0"></span>**8.5.1 CanSM\_MainFunction**

*Service ID [hex]* 0x05

*[01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

<span id="page-97-1"></span>**8.6 Expected interfaces**

<span id="page-97-2"></span>**8.6.1 Mandatory Interfaces**

the module.

*Service Name* CanSM\_MainFunction

*Available via* SchM\_CanSM.h

*Syntax* void CanSM\_MainFunction ( void )

*Description* Scheduled function of the CanSM

<span id="page-97-3"></span>**[SWS\_CanSM\_00065] Definition of scheduled function CanSM\_MainFunction** d

c*[\(SRS\\_BSW\\_00424,](#page-20-2) [SRS\\_BSW\\_00425,](#page-20-3) [SRS\\_Can\\_01145,](#page-28-0) [SRS\\_Can\\_01142\)](#page-27-0)*

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

<span id="page-97-4"></span>**[SWS\_CanSM\_00167]** dThe main function of the CanSM module shall operate the effects of the CanSM state machine, which the CanSM module shall implement for each configured CAN Network.c*[\(SRS\\_BSW\\_00424,](#page-20-2) [SRS\\_BSW\\_00425,](#page-20-3) [SRS\\_Can\\_-](#page-28-0)*

This chapter defines all interfaces, which are required to fulfill the core functionality of

<span id="page-97-5"></span>**[SWS\_CanSM\_91002] Definition of mandatory interfaces in module CanSM** d

BswM\_CanSM\_CurrentState BswM\_CanSM.h Function called by CanSM to indicate its current

CanIf\_CheckTrcvWakeFlag CanIf.h Requests the CanIf module to check the Wake flag

CanIf\_ClearTrcvWufFlag CanIf.h Requests the CanIf module to clear the WUF flag of

CanIf\_GetPduMode CanIf.h This service reports the current mode of a

CanIf\_GetTxConfirmationState CanIf.h This service reports, if any TX confirmation has

CanIf\_SetControllerMode CanIf.h This service calls the corresponding CAN Driver

CanIf\_SetPduMode CanIf.h This service sets the requested mode at the L-PDUs

5

98 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

state.

of the designated CAN transceiver.

the designated CAN transceiver.

been done for the whole CAN controller since the

service for changing of the CAN controller mode.

of a predefined logical PDU channel.

requested PDU channel.

last CAN controller start.

tansceiver TransceiverId, via calling the corresponding CAN Transceiver Driver service.

CanNmGlobalPnSupport is TRUE.

means of the RTE and BswM.

NM channel. Availability: The API is only available if

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

been configured then this callout shall be called.

the CAN controller. Depending on necessary baud rate modifications the controller might have to reset.

corresponding Bus State Manager. ComM shall propagate the indicated state to the users with

4

CanIf\_SetTrcvMode CanIf.h This service changes the operation mode of the

CanNm\_ConfirmPnAvailability CanNm.h Enables the PN filter functionality on the indicated

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

Although the CanIf module provides more requestable PDU modes, the CanSM module only uses the parameters CANIF\_ONLINE, CANIF\_TX\_OFFLINE\_ACTIVE and

The CANIF\_OFFLINE mode is assumed automatically by CanIf and needs not to be

This chapter defines all interfaces, which are required to fulfill an optional functionality

CanIf\_SetBaudrate CanIf.h This service shall set the baud rate configuration of

99 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-98-1"></span>**[SWS\_CanSM\_91003] Definition of optional interfaces in module CanSM** d

Det\_ReportError Det.h Service to report development errors.

ComM\_BusSM\_ModeIndication ComM.h Indication of the actual bus mode by the

*API Function Header File Description*

**8.6.1.1 Remark: Usage of CanIf\_SetPduMode**

CANIF\_TX\_OFFLINE for the call of the API CanIf\_SetPduMode.

*API Function Header File Description*

c*()*

set by CanSM.

of the module.

c*()*

<span id="page-98-0"></span>**8.6.2 Optional Interfaces**

<span id="page-99-0"></span>**8.6.3 Configurable Interfaces**

is not fixed because they are configurable.

**8.6.3.1 <User\_GetBusOffDelay>**

*Service Name* <User\_GetBusOffDelay>

*Sync/Async* Synchronous

*Parameters (inout)* None

*Return value* None

*Syntax* void <User\_GetBusOffDelay> (

)

*Reentrancy* Reentrant for different networks

c*[\(SRS\\_Can\\_01144,](#page-28-1) [SRS\\_Can\\_01146\)](#page-29-0)*

**lay>** d

In this chapter all interfaces are listed where the target functions could be configured. The target function is usually a callback function. The names of these kind of interfaces

<span id="page-99-1"></span>**[SWS\_CanSM\_00637] Definition of configurable interface <User\_GetBusOffDe-**

*Parameters (out)* delayCyclesPtr Number of CanSM base cycles to wait additionally to L1/L2 after

*Description* This callout function returns the number of CanSM base cycles to wait additionally to L1/L2

100 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Available via* Configuration parameter CanSM/CanSMGeneral/CanSMGetBusOffDelayHeader

a BusOff occurred.

<span id="page-99-2"></span>NetworkHandleType network, uint8\* delayCyclesPtr

*Parameters (in)* network CAN network where a BusOff occurred.

after a BusOff occurred.

<span id="page-100-0"></span>**9 Sequence diagrams**

«module» CanSM

[CAN controller mode change performed synchronously]

loop CanSm\_StartCanControllerLoop1

[Do for every configured CAN controller of the CAN network]

=CAN\_CS\_STARTED)

[Do for every configured CAN controller of the CAN network]

Can\_ControllerStateType)

[Wait for CAN\_CS\_STARTED indication for all CAN controllers of the CAN network]

CanSM\_ControllerModeIndication(ControllerId, ControllerMode:=CAN\_CS\_STARTED)

**Figure 9.1: CanSm\_StartCanController**

101 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

:E\_OK

CanIf\_SetControllerMode(Std\_ReturnType, uint8,

:E\_OK

CanSM\_ControllerModeIndication(ControllerId, ControllerMode:=CAN\_CS\_STARTED)

CanIf\_SetControllerMode(return, ControllerId, ControllerMode:

[CAN controller mode change performed asynchronously]

loop CanSm\_StartCanControllerLoop2

loop CanSm\_StartCanControllerLoop3

alt CanSm\_StartCanControllerVariants

All interactions of the CanSM module with the depending modules CanIf, ComM, Bsw M, Dem and CanNm are specified in the state machine diagrams (ref. to Figure 7-1- Figure 7-10). Therefore the CanSM SWS provides only some exemplary sequences

Remark: For the special use case of CAN network deinitialization with partial network support please refer to chapter 9 of [\[11,](#page-10-13) Specification of CAN Transceiver Driver].

> «module» CanIf

---  -

--

  -

 --- -

  !   " #\$%\$%& 

 - -

 

  -

for the use case to start and to stop the CAN controller(s) of a CAN network.

<span id="page-100-1"></span>**9.1 Sequence diagram CanSm\_StartCanController**

«module» CanIf

---  -

--

  -

 ---

<span id="page-101-0"></span>**9.2 Sequence diagram CanSm\_StopCanController**

«module» CanSM

[CAN controller mode change performed synchronously]

loop CanSm\_StopCanControllerLoop1

[Do for every configured CAN controller of the CAN network]

[Do for every configured CAN controller of the CAN network]

[Wait for CAN\_CS\_STOPPED indication for all CAN controllers of the CAN network]

:E\_OK

CanSM\_ControllerModeIndication(ControllerId, ControllerMode:=CAN\_CS\_STOPPED)

**Figure 9.2: CanSm\_StopCanController**

102 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

CanIf\_SetControllerMode(Std\_ReturnType, uint8, Can\_ControllerStateType)

:E\_OK

CanSM\_ControllerModeIndication(ControllerId, ControllerMode:=CAN\_CS\_STOPPED)

CanIf\_SetControllerMode(return, ControllerId, ControllerMode:=CAN\_CS\_STOPPED)

[CAN controller mode change performed asynchronously]

loop CanSm\_StopCanControllerLoop2

loop CanSm\_StopCanControllerLoop3

alt CanSm\_StopCanControllerVariants

AUTOSAR CP R23-11

-

  !   " #\$%\$%& 

 - -

 

  -

<span id="page-102-0"></span>**10 Configuration specification**

<span id="page-102-1"></span>**10.1 How to read this chapter**

CanSM.

SWS\_BSWGeneral.

<span id="page-102-3"></span>**10.2.1 CanSM**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-102-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-102-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters of the CanSM module. The detailed meanings of the parameters is described in chapter [7](#page-38-0) and chapter [8.](#page-81-0)

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[CanSMConfiguration](#page-103-4) 1 This container contains the global parameters of the CanSM and

103 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[CanSMGeneral](#page-104-2) 1 Container for general pre-compile parameters of the CanSM module

configuration.

<span id="page-102-4"></span>sub containers, which are for the CAN network specific

intend to leave Chapter [10.1](#page-102-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-111-0) specifies published information of the module CanSM.

<span id="page-102-2"></span>**10.2 Containers and configuration parameters**

**SWS Item [ECUC\_CanSM\_00351]**

**Description** Configuration of the CanSM module

**Container Name Multiplicity Scope / Dependency**

**Module Name** CanSM

**Post-Build Variant Support** true

<span id="page-103-0"></span>**10.2.2 CanSMConfiguration**

**Parent Container** [CanSM](#page-102-4)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_CanSM\_00336]**

**Parent Container** [CanSMConfiguration](#page-103-4)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Parameter Name** CanSMModeRequestRepetitionTime

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**SWS Item [ECUC\_CanSM\_00123] Container Name** CanSMConfiguration

**SWS Item [ECUC\_CanSM\_00335]**

**Parent Container** [CanSMConfiguration](#page-103-4)

**Type** EcucIntegerParamDef

**Parameter Name** CanSMModeRequestRepetitionMax

**Description** This container contains the global parameters of the CanSM and sub containers, which are for the CAN network specific configuration.

**Description** Specifies the maximal amount of mode request repetitions without a respective mode

**Description** Specifies in which time duration the CanSM module shall repeat mode change requests by using the API of the CanIf module.

[CanSMManagerNetwork](#page-107-6) 1..\* This container contains the CAN network specific parameters of

104 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

to the Det and tries to go back to no communication.

<span id="page-103-4"></span><span id="page-103-2"></span><span id="page-103-1"></span>indication from the CanIf module until the CanSM module reports a Development Error

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-103-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

each CAN network

<span id="page-104-0"></span>**10.2.3 CanSMGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanSMGeneral](#page-104-2)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [CanSMGeneral](#page-104-2)

**SWS Item [ECUC\_CanSM\_00348] Parameter Name** CanSMGetBusOffDelayHeader

**Value Configuration Class**

**SWS Item [ECUC\_CanSM\_00314]**

**SWS Item [ECUC\_CanSM\_00133] Parameter Name** CanSMDevErrorDetect **Parent Container** [CanSMGeneral](#page-104-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanSM\_00347] Parameter Name** CanSMGetBusOffDelayFunction

**Type** EcucFunctionNameDef

**Description** Container for general pre-compile parameters of the CanSM module

**Description** Switches the development error detection and notification on or off.

<span id="page-104-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** This parameter configures the name of the <User\_GetBusOffDelay> callout function,

called for channels where CanSMEnableBusOffDelay is enabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter configures the header file containing the prototype of the <User\_Get

5

105 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

BusOffDelay> callout function.

<span id="page-104-1"></span>which is used by CanSM to acquire an additional L1/L2 delay time. This function is only

**Pre-compile time** X All Variants

**Container Name** CanSMGeneral **Parent Container** [CanSM](#page-102-4)

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

True: Partial Networking is enabled

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

106 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Description** Enables or disables support of partial networking. False: Partial Networking is disabled

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter shall be available only if ComMPncSupport is enabled in

**Description** This parameter defines the cycle time of the function CanSM\_MainFunction in seconds

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [CanSMGeneral](#page-104-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

ComM

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanSM\_00344] Parameter Name** CanSMPncSupport **Parent Container** [CanSMGeneral](#page-104-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanSM\_00312] Parameter Name** CanSMMainFunctionTimePeriod

**Value Configuration Class**

**Type** EcucStringParamDef

**SWS Item [ECUC\_CanSM\_00343] Parameter Name** CanSMSetBaudrateApi **Parent Container** [CanSMGeneral](#page-104-2)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanSMGeneral](#page-104-2)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_CanSM\_00311] Parameter Name** CanSMVersionInfoApi **Parent Container** [CanSMGeneral](#page-104-2)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanSM\_00349] Parameter Name** CanSMTxOfflineActiveSupport

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** The support of the Can\_SetBaudrate API is optional. If this parameter is set to true the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Determines whether the ECU passive feature is supported by CanSM. True: Enabled

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Activate/Deactivate the version information API (CanSM\_GetVersionInfo).

**Link time** –

5

107 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Value Configuration Class Pre-compile time** X All Variants

dependency: CanIfTxOfflineActiveSupport

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

true: version information API activated false: version information API deactivated

<span id="page-106-1"></span>False: Disabled

<span id="page-106-0"></span>Can\_SetBaudrate API shall be supported. Otherwise the API is not supported.

4

<span id="page-107-7"></span>**Post-build time** –

**Description** This container contains the controller IDs assigned to a CAN network.

**Description** Unique handle to identify one certain CAN controller. Reference to one of the CAN controllers managed by the CanIf module.

**Description** This container contains the CAN network specific parameters of each CAN network

**Description** This threshold defines the count of bus-offs until the bus-off recovery switches from

5

108 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-107-5"></span><span id="page-107-4"></span>level 1 (short recovery time) to level 2 (long recovery time).

<span id="page-107-3"></span><span id="page-107-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

<span id="page-107-0"></span>**10.2.4 CanSMManagerNetwork**

**SWS Item [ECUC\_CanSM\_00338] Container Name** CanSMController **Parent Container** [CanSMManagerNetwork](#page-107-6)

**SWS Item [ECUC\_CanSM\_00141] Parameter Name** CanSMControllerId **Parent Container** [CanSMController](#page-107-7)

**Type** Symbolic name reference to CanIfCtrlCfg

<span id="page-107-6"></span><span id="page-107-1"></span>dependency: CanIf

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255 **Default value** –

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanSM\_00126] Container Name** CanSMManagerNetwork **Parent Container** [CanSMConfiguration](#page-103-4)

**SWS Item [ECUC\_CanSM\_00131] Parameter Name** CanSMBorCounterL1ToL2 **Parent Container** [CanSMManagerNetwork](#page-107-6)

**Type** EcucIntegerParamDef

4

**Description** This time parameter defines in seconds the duration of the bus-off recovery time in

**Description** This time parameter defines in seconds the duration of the bus-off recovery time in

**Description** This parameter defines in seconds the duration of the bus-off event check. This check

the COM module, ComTxModeTimePeriod).

5

109 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

level 2 (long recovery time).

<span id="page-108-1"></span>level 1 (short recovery time).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-108-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-108-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-108-0"></span>**Post-build time** X VARIANT-POST-BUILD

assesses, if the recovery has been successful after the recovery reenables the transmit path. If a new bus-off occurs during this time period, the CanSM assesses this bus-off as sequential bus-off without successful recovery. Because a bus-off only can be detected, when PDUs are transmitted, the time has to be great enough to ensure that PDUs are transmitted again (e. g. time period of the fastest cyclic transmitted PDU of

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanSM\_00130] Parameter Name** CanSMBorTimeTxEnsured **Parent Container** [CanSMManagerNetwork](#page-107-6)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanSM\_00129] Parameter Name** CanSMBorTimeL2 **Parent Container** [CanSMManagerNetwork](#page-107-6)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanSM\_00128] Parameter Name** CanSMBorTimeL1 **Parent Container** [CanSMManagerNetwork](#page-107-6)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Value Configuration Class**

4

**Description** This parameter shall configure, if the CanSM polls the CanIf\_GetTxConfirmationState

**Pre-compile time** X All Variants

Ensured parameter for this decision.

**Link time** –

<span id="page-109-3"></span>**Post-build time** –

**Description** This parameter defines if the <User\_GetBusOffDelay> shall be called for this network.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-109-1"></span>**Post-build time** –

**Description** Unique handle to identify one certain CAN network. Reference to one of the network

<span id="page-109-0"></span>5

110 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

handles configured for the ComM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-109-2"></span>dependency: CANSM\_BOR\_TX\_CONFIRMATION\_POLLING disabled

API to decide the bus-off state to be recovered instead of using the CanSMBorTimeTx

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_CanSM\_00161]**

**Parameter Name** CanSMComMNetworkHandleRef **Parent Container** [CanSMManagerNetwork](#page-107-6)

**Type** Symbolic name reference to ComMChannel

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanSM\_00339]**

**Parent Container** [CanSMManagerNetwork](#page-107-6)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanSM\_00346] Parameter Name** CanSMEnableBusOffDelay **Parent Container** [CanSMManagerNetwork](#page-107-6)

**Type** EcucBooleanParamDef

**Parameter Name** CanSMBorTxConfirmationPolling

**Value Configuration Class**

4

**Description** ID of the CAN transceiver assigned to the configured network handle. Reference to one of the transceivers managed by the CanIf module.

[CanSMController](#page-107-7) 1..\* This container contains the controller IDs assigned to a CAN network. [CanSMDemEventParameterRefs](#page-110-3) 0..1 Container for the references to DemEventParameter elements

**Description** Container for the references to DemEventParameter elements which shall be invoked

111 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

vendor-specific error references.

<span id="page-110-2"></span><span id="page-110-1"></span>dependency: ComM

dependency: CanIf

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

<span id="page-110-3"></span>can be extended by vendor-specific error references.

using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-110-0"></span>**10.2.5 CanSMDemEventParameterRefs**

**SWS Item [ECUC\_CanSM\_00127]**

**Container Name** CanSMDemEventParameterRefs **Parent Container** [CanSMManagerNetwork](#page-107-6)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Configuration Parameters**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanSM\_00137] Parameter Name** CanSMTransceiverId **Parent Container** [CanSMManagerNetwork](#page-107-6)

**Type** Symbolic name reference to CanIfTrcvCfg

**Value Configuration Class**

**SWS Item [ECUC\_CanSM\_00070] Parameter Name** CANSM\_E\_BUS\_OFF

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-111-0"></span>**10.3 Published Information**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_CanSM\_00352]**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CanSMDemEventParameterRefs](#page-110-3)

**Type** Symbolic name reference to DemEventParameter

dependency: Dem

**Parameter Name** CANSM\_E\_MODE\_REQUEST\_TIMEOUT

**Type** Symbolic name reference to DemEventParameter

dependency: Dem

**Parent Container** [CanSMDemEventParameterRefs](#page-110-3)

**Description** Reference to configured DEM event to report bus off errors for this CAN network.

**Description** Reference to configured DEM event to report bus off errors for this CAN network.

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

112 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-111-2"></span><span id="page-111-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-112-0"></span>**A Not applicable requirements**

<span id="page-112-1"></span>**[SWS\_CanSM\_00652]** dThe following requirements are not applicable to this specification, because they are either general BSW requirements, which apply to all BSW modules and not only especially to the CanSM module or they are not applicable at all.c*[\(SRS\\_BSW\\_00170,](#page-16-0) [SRS\\_BSW\\_00375,](#page-18-1) [SRS\\_BSW\\_00395,](#page-18-2) [SRS\\_BSW\\_00416,](#page-20-4) [SRS\\_BSW\\_00437,](#page-20-5) [SRS\\_BSW\\_00168,](#page-15-3) [SRS\\_BSW\\_00423,](#page-20-6) [SRS\\_BSW\\_00426,](#page-20-7) [SRS\\_BSW\\_00427,](#page-20-8) [SRS\\_BSW\\_00428,](#page-20-9) [SRS\\_BSW\\_00429,](#page-20-10) [SRS\\_BSW\\_00432,](#page-20-11) [SRS\\_BSW\\_00433,](#page-20-12) [SRS\\_BSW\\_00336,](#page-17-2) [SRS\\_BSW\\_00417,](#page-20-13) [SRS\\_BSW\\_00161,](#page-15-4) [SRS\\_BSW\\_00162,](#page-15-5) [SRS\\_BSW\\_00005,](#page-15-6) [SRS\\_BSW\\_00347,](#page-17-5) [SRS\\_BSW\\_00314,](#page-16-1) [SRS\\_BSW\\_00353,](#page-17-6) [SRS\\_BSW\\_00377,](#page-18-3) [SRS\\_BSW\\_00308,](#page-16-2) [SRS\\_BSW\\_00309,](#page-16-3) [SRS\\_BSW\\_00360,](#page-17-7) [SRS\\_BSW\\_00341,](#page-17-8) [SRS\\_BSW\\_00439,](#page-20-14) [SRS\\_BSW\\_00440,](#page-20-15) [SRS\\_BSW\\_00004,](#page-15-7) [SRS\\_BSW\\_00006,](#page-15-8) [SRS\\_BSW\\_00007,](#page-15-9) [SRS\\_BSW\\_00009,](#page-15-10) [SRS\\_BSW\\_00010,](#page-15-11) [SRS\\_BSW\\_00159,](#page-15-12) [SRS\\_BSW\\_00160,](#page-15-13) [SRS\\_BSW\\_00164,](#page-15-14) [SRS\\_BSW\\_00167,](#page-15-15) [SRS\\_BSW\\_00172,](#page-16-4) [SRS\\_BSW\\_00300,](#page-16-5) [SRS\\_BSW\\_00301,](#page-16-6) [SRS\\_BSW\\_00302,](#page-16-7) [SRS\\_BSW\\_00305,](#page-16-8) [SRS\\_BSW\\_00306,](#page-16-9) [SRS\\_BSW\\_00307,](#page-16-10) [SRS\\_BSW\\_00310,](#page-16-11) [SRS\\_BSW\\_00312,](#page-16-12) [SRS\\_BSW\\_00318,](#page-16-13) [SRS\\_BSW\\_00321,](#page-16-14) [SRS\\_BSW\\_00323,](#page-16-15) [SRS\\_BSW\\_00325,](#page-16-16) [SRS\\_BSW\\_00327,](#page-16-17) [SRS\\_BSW\\_00328,](#page-16-18) [SRS\\_BSW\\_00330,](#page-16-19) [SRS\\_BSW\\_00331,](#page-17-9) [SRS\\_BSW\\_00334,](#page-17-10) [SRS\\_BSW\\_00335,](#page-17-11) [SRS\\_BSW\\_00339,](#page-17-12) [SRS\\_BSW\\_00342,](#page-17-13) [SRS\\_BSW\\_00343,](#page-17-14) [SRS\\_BSW\\_00346,](#page-17-15) [SRS\\_BSW\\_00348,](#page-17-16) [SRS\\_BSW\\_00350,](#page-17-17) [SRS\\_BSW\\_00357,](#page-17-18) [SRS\\_BSW\\_00360,](#page-17-7) [SRS\\_BSW\\_00369,](#page-18-0) [SRS\\_BSW\\_00373,](#page-18-4) [SRS\\_BSW\\_00374,](#page-18-5) [SRS\\_BSW\\_00378,](#page-18-6) [SRS\\_BSW\\_00379,](#page-18-7) [SRS\\_BSW\\_00380,](#page-18-8) [SRS\\_BSW\\_00383,](#page-18-9) [SRS\\_BSW\\_00384,](#page-18-10) [SRS\\_BSW\\_00385,](#page-18-11) [SRS\\_BSW\\_00386,](#page-18-12) [SRS\\_BSW\\_00388,](#page-18-13) [SRS\\_BSW\\_00389,](#page-18-14) [SRS\\_BSW\\_00390,](#page-18-15) [SRS\\_BSW\\_00392,](#page-18-16) [SRS\\_BSW\\_00393,](#page-18-17) [SRS\\_BSW\\_00394,](#page-18-18) [SRS\\_BSW\\_00396,](#page-19-6) [SRS\\_BSW\\_00397,](#page-19-7) [SRS\\_BSW\\_00398,](#page-19-8) [SRS\\_BSW\\_00399,](#page-19-9) [SRS\\_BSW\\_00400,](#page-19-0) [SRS\\_BSW\\_00401,](#page-19-10) [SRS\\_BSW\\_00402,](#page-19-11) [SRS\\_BSW\\_00408,](#page-19-12) [SRS\\_BSW\\_00409,](#page-19-13) [SRS\\_BSW\\_00410,](#page-19-14) [SRS\\_BSW\\_00411,](#page-19-15) [SRS\\_BSW\\_00413,](#page-19-16) [SRS\\_BSW\\_00415,](#page-20-16) [SRS\\_BSW\\_00419,](#page-20-17) [SRS\\_BSW\\_00422,](#page-20-0) [SRS\\_BSW\\_00438,](#page-20-1) [SRS\\_BSW\\_00441,](#page-20-18) [SRS\\_BSW\\_00448,](#page-21-2) [SRS\\_BSW\\_00449,](#page-21-3) [SRS\\_BSW\\_00450,](#page-21-4) [SRS\\_BSW\\_00451,](#page-21-5) [SRS\\_BSW\\_00452,](#page-21-6) [SRS\\_BSW\\_00453,](#page-21-7) [SRS\\_BSW\\_00454,](#page-21-8) [SRS\\_BSW\\_00456,](#page-21-9) [SRS\\_BSW\\_00457,](#page-21-10) [SRS\\_BSW\\_00458,](#page-21-11) [SRS\\_BSW\\_00459,](#page-21-12) [SRS\\_BSW\\_00460,](#page-21-13) [SRS\\_BSW\\_00461,](#page-21-14) [SRS\\_BSW\\_00462,](#page-21-15) [SRS\\_BSW\\_00463,](#page-21-16) [SRS\\_BSW\\_00465,](#page-21-17) [SRS\\_BSW\\_00466,](#page-21-1) [SRS\\_BSW\\_00467,](#page-21-18) [SRS\\_BSW\\_00469,](#page-21-19) [SRS\\_BSW\\_00470,](#page-21-20) [SRS\\_BSW\\_00471,](#page-21-21) [SRS\\_BSW\\_00472,](#page-21-22) [SRS\\_Can\\_01001,](#page-22-0) [SRS\\_Can\\_01002,](#page-22-1) [SRS\\_Can\\_01003,](#page-22-2) [SRS\\_Can\\_01004,](#page-22-3) [SRS\\_Can\\_01005,](#page-22-4) [SRS\\_-](#page-22-5) [Can\\_01006,](#page-22-5) [SRS\\_Can\\_01007,](#page-22-6) [SRS\\_Can\\_01008,](#page-22-7) [SRS\\_Can\\_01009,](#page-22-8) [SRS\\_Can\\_-](#page-22-9) [01011,](#page-22-9) [SRS\\_Can\\_01013,](#page-22-10) [SRS\\_Can\\_01014,](#page-22-11) [SRS\\_Can\\_01015,](#page-22-12) [SRS\\_Can\\_01016,](#page-22-13) [SRS\\_Can\\_01018,](#page-22-14) [SRS\\_Can\\_01020,](#page-22-15) [SRS\\_Can\\_01021,](#page-22-16) [SRS\\_Can\\_01022,](#page-22-17) [SRS\\_-](#page-22-18) [Can\\_01023,](#page-22-18) [SRS\\_Can\\_01027,](#page-22-19) [SRS\\_Can\\_01028,](#page-23-0) [SRS\\_Can\\_01029,](#page-23-1) [SRS\\_Can\\_-](#page-23-2) [01032,](#page-23-2) [SRS\\_Can\\_01033,](#page-23-3) [SRS\\_Can\\_01034,](#page-23-4) [SRS\\_Can\\_01035,](#page-23-5) [SRS\\_Can\\_01036,](#page-23-6) [SRS\\_Can\\_01037,](#page-23-7) [SRS\\_Can\\_01038,](#page-23-8) [SRS\\_Can\\_01039,](#page-23-9) [SRS\\_Can\\_01041,](#page-23-10) [SRS\\_-](#page-23-11) [Can\\_01042,](#page-23-11) [SRS\\_Can\\_01043,](#page-23-12) [SRS\\_Can\\_01045,](#page-23-13) [SRS\\_Can\\_01049,](#page-23-14) [SRS\\_Can\\_-](#page-23-15) [01051,](#page-23-15) [SRS\\_Can\\_01053,](#page-23-16) [SRS\\_Can\\_01054,](#page-23-17) [SRS\\_Can\\_01055,](#page-23-18) [SRS\\_Can\\_01058,](#page-23-19) [SRS\\_Can\\_01059,](#page-23-20) [SRS\\_Can\\_01060,](#page-24-0) [SRS\\_Can\\_01061,](#page-24-1) [SRS\\_Can\\_01062,](#page-24-2) [SRS\\_-](#page-24-3) [Can\\_01065,](#page-24-3) [SRS\\_Can\\_01066,](#page-24-4) [SRS\\_Can\\_01068,](#page-24-5) [SRS\\_Can\\_01069,](#page-24-6) [SRS\\_Can\\_-](#page-24-7)*

113 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*[01071,](#page-24-7) [SRS\\_Can\\_01073,](#page-24-8) [SRS\\_Can\\_01074,](#page-24-9) [SRS\\_Can\\_01075,](#page-24-10) [SRS\\_Can\\_01076,](#page-24-11) [SRS\\_Can\\_01078,](#page-24-12) [SRS\\_Can\\_01079,](#page-24-13) [SRS\\_Can\\_01081,](#page-24-14) [SRS\\_Can\\_01082,](#page-24-15) [SRS\\_-](#page-24-16) [Can\\_01086,](#page-24-16) [SRS\\_Can\\_01090,](#page-24-17) [SRS\\_Can\\_01091,](#page-24-18) [SRS\\_Can\\_01095,](#page-25-0) [SRS\\_Can\\_-](#page-25-1) [01096,](#page-25-1) [SRS\\_Can\\_01097,](#page-25-2) [SRS\\_Can\\_01098,](#page-25-3) [SRS\\_Can\\_01099,](#page-25-4) [SRS\\_Can\\_01100,](#page-25-5) [SRS\\_Can\\_01101,](#page-25-6) [SRS\\_Can\\_01103,](#page-25-7) [SRS\\_Can\\_01107,](#page-25-8) [SRS\\_Can\\_01108,](#page-25-9) [SRS\\_-](#page-25-10) [Can\\_01109,](#page-25-10) [SRS\\_Can\\_01110,](#page-25-11) [SRS\\_Can\\_01111,](#page-25-12) [SRS\\_Can\\_01112,](#page-25-13) [SRS\\_Can\\_-](#page-25-14) [01114,](#page-25-14) [SRS\\_Can\\_01115,](#page-25-15) [SRS\\_Can\\_01116,](#page-26-0) [SRS\\_Can\\_01121,](#page-26-1) [SRS\\_Can\\_01122,](#page-26-2) [SRS\\_Can\\_01125,](#page-26-3) [SRS\\_Can\\_01126,](#page-26-4) [SRS\\_Can\\_01129,](#page-26-5) [SRS\\_Can\\_01130,](#page-26-6) [SRS\\_-](#page-26-7) [Can\\_01131,](#page-26-7) [SRS\\_Can\\_01132,](#page-26-8) [SRS\\_Can\\_01134,](#page-26-9) [SRS\\_Can\\_01135,](#page-26-10) [SRS\\_Can\\_-](#page-26-11) [01136,](#page-26-11) [SRS\\_Can\\_01138,](#page-26-12) [SRS\\_Can\\_01139,](#page-26-13) [SRS\\_Can\\_01140,](#page-26-14) [SRS\\_Can\\_01141,](#page-26-15) [SRS\\_Can\\_01143,](#page-28-2) [SRS\\_Can\\_01147,](#page-29-1) [SRS\\_Can\\_01148,](#page-30-2) [SRS\\_Can\\_01149,](#page-30-3) [SRS\\_-](#page-30-4) [Can\\_01151,](#page-30-4) [SRS\\_Can\\_01153,](#page-30-5) [SRS\\_Can\\_01154,](#page-30-6) [SRS\\_Can\\_01155,](#page-30-7) [SRS\\_Can\\_-](#page-30-8) [01156,](#page-30-8) [SRS\\_Can\\_01157,](#page-30-9) [SRS\\_Can\\_01159,](#page-30-10) [SRS\\_Can\\_01160,](#page-30-11) [SRS\\_Can\\_01161,](#page-30-12) [SRS\\_Can\\_01162,](#page-30-13) [SRS\\_Can\\_01163,](#page-30-14) [SRS\\_ModeMgm\\_00049,](#page-30-15) [SRS\\_ModeMgm\\_-](#page-30-16) [09001,](#page-30-16) [SRS\\_ModeMgm\\_09009,](#page-31-1) [SRS\\_ModeMgm\\_09017,](#page-31-2) [SRS\\_ModeMgm\\_-](#page-31-3) [09028,](#page-31-3) [SRS\\_ModeMgm\\_09071,](#page-31-4) [SRS\\_ModeMgm\\_09072,](#page-31-5) [SRS\\_ModeMgm\\_-](#page-31-6) [09078,](#page-31-6) [SRS\\_ModeMgm\\_09080,](#page-31-7) [SRS\\_ModeMgm\\_09081,](#page-31-8) [SRS\\_ModeMgm\\_-](#page-31-9) [09083,](#page-31-9) [SRS\\_ModeMgm\\_09084,](#page-31-0) [SRS\\_ModeMgm\\_09085,](#page-31-10) [SRS\\_ModeMgm\\_-](#page-31-11) [09087,](#page-31-11) [SRS\\_ModeMgm\\_09089,](#page-31-12) [SRS\\_ModeMgm\\_09090,](#page-31-13) [SRS\\_ModeMgm\\_-](#page-31-14) [09097,](#page-31-14) [SRS\\_ModeMgm\\_09098,](#page-31-15) [SRS\\_ModeMgm\\_09100,](#page-31-16) [SRS\\_ModeMgm\\_-](#page-31-17) [09101,](#page-31-17) [SRS\\_ModeMgm\\_09102,](#page-31-18) [SRS\\_ModeMgm\\_09104,](#page-31-19) [SRS\\_ModeMgm\\_-](#page-32-0) [09106,](#page-32-0) [SRS\\_ModeMgm\\_09107,](#page-32-1) [SRS\\_ModeMgm\\_09109,](#page-32-2) [SRS\\_ModeMgm\\_-](#page-32-3) [09110,](#page-32-3) [SRS\\_ModeMgm\\_09112,](#page-32-4) [SRS\\_ModeMgm\\_09113,](#page-32-5) [SRS\\_ModeMgm\\_-](#page-32-6) [09114,](#page-32-6) [SRS\\_ModeMgm\\_09115,](#page-32-7) [SRS\\_ModeMgm\\_09116,](#page-32-8) [SRS\\_ModeMgm\\_-](#page-32-9) [09118,](#page-32-9) [SRS\\_ModeMgm\\_09119,](#page-32-10) [SRS\\_ModeMgm\\_09120,](#page-32-11) [SRS\\_ModeMgm\\_-](#page-32-12) [09122,](#page-32-12) [SRS\\_ModeMgm\\_09125,](#page-32-13) [SRS\\_ModeMgm\\_09126,](#page-32-14) [SRS\\_ModeMgm\\_-](#page-32-15) [09127,](#page-32-15) [SRS\\_ModeMgm\\_09128,](#page-32-16) [SRS\\_ModeMgm\\_09132,](#page-32-17) [SRS\\_ModeMgm\\_-](#page-32-18) [09133,](#page-32-18) [SRS\\_ModeMgm\\_09136,](#page-32-19) [SRS\\_ModeMgm\\_09141,](#page-32-20) [SRS\\_ModeMgm\\_-](#page-33-0) [09143,](#page-33-0) [SRS\\_ModeMgm\\_09145,](#page-33-1) [SRS\\_ModeMgm\\_09146,](#page-33-2) [SRS\\_ModeMgm\\_-](#page-33-3) [09147,](#page-33-3) [SRS\\_ModeMgm\\_09149,](#page-33-4) [SRS\\_ModeMgm\\_09155,](#page-33-5) [SRS\\_ModeMgm\\_-](#page-33-6) [09156,](#page-33-6) [SRS\\_ModeMgm\\_09157,](#page-33-7) [SRS\\_ModeMgm\\_09158,](#page-33-8) [SRS\\_ModeMgm\\_-](#page-33-9) [09159,](#page-33-9) [SRS\\_ModeMgm\\_09160,](#page-33-10) [SRS\\_ModeMgm\\_09161,](#page-33-11) [SRS\\_ModeMgm\\_-](#page-33-12) [09162,](#page-33-12) [SRS\\_ModeMgm\\_09163,](#page-33-13) [SRS\\_ModeMgm\\_09164,](#page-33-14) [SRS\\_ModeMgm\\_-](#page-33-15) [09165,](#page-33-15) [SRS\\_ModeMgm\\_09166,](#page-33-16) [SRS\\_ModeMgm\\_09168,](#page-33-17) [SRS\\_ModeMgm\\_-](#page-33-18) [09169,](#page-33-18) [SRS\\_ModeMgm\\_09172,](#page-34-0) [SRS\\_ModeMgm\\_09173,](#page-34-1) [SRS\\_ModeMgm\\_-](#page-34-2) [09174,](#page-34-2) [SRS\\_ModeMgm\\_09175,](#page-34-3) [SRS\\_ModeMgm\\_09176,](#page-34-4) [SRS\\_ModeMgm\\_-](#page-34-5) [09177,](#page-34-5) [SRS\\_ModeMgm\\_09178,](#page-34-6) [SRS\\_ModeMgm\\_09179,](#page-34-7) [SRS\\_ModeMgm\\_-](#page-34-8) [09180,](#page-34-8) [SRS\\_ModeMgm\\_09182,](#page-34-9) [SRS\\_ModeMgm\\_09183,](#page-34-10) [SRS\\_ModeMgm\\_-](#page-34-11) [09184,](#page-34-11) [SRS\\_ModeMgm\\_09185,](#page-34-12) [SRS\\_ModeMgm\\_09186,](#page-34-13) [SRS\\_ModeMgm\\_-](#page-34-14) [09187,](#page-34-14) [SRS\\_ModeMgm\\_09188,](#page-34-15) [SRS\\_ModeMgm\\_09189,](#page-34-16) [SRS\\_ModeMgm\\_-](#page-34-17) [09190,](#page-34-17) [SRS\\_ModeMgm\\_09194,](#page-34-18) [SRS\\_ModeMgm\\_09199,](#page-34-19) [SRS\\_ModeMgm\\_-](#page-34-20) [09207,](#page-34-20) [SRS\\_ModeMgm\\_09220,](#page-35-0) [SRS\\_ModeMgm\\_09221,](#page-35-1) [SRS\\_ModeMgm\\_-](#page-35-2) [09222,](#page-35-2) [SRS\\_ModeMgm\\_09223,](#page-35-3) [SRS\\_ModeMgm\\_09225,](#page-35-4) [SRS\\_ModeMgm\\_-](#page-35-5) [09226,](#page-35-5) [SRS\\_ModeMgm\\_09228,](#page-35-6) [SRS\\_ModeMgm\\_09229,](#page-35-7) [SRS\\_ModeMgm\\_-](#page-35-8) [09230,](#page-35-8) [SRS\\_ModeMgm\\_09231,](#page-35-9) [SRS\\_ModeMgm\\_09232,](#page-35-10) [SRS\\_ModeMgm\\_-](#page-35-11)*

114 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*[09234,](#page-35-11) [SRS\\_ModeMgm\\_09235,](#page-35-12) [SRS\\_ModeMgm\\_09236,](#page-35-13) [SRS\\_ModeMgm\\_-](#page-35-14) [09237,](#page-35-14) [SRS\\_ModeMgm\\_09238,](#page-35-15) [SRS\\_ModeMgm\\_09239,](#page-35-16) [SRS\\_ModeMgm\\_-](#page-35-17) [09240,](#page-35-17) [SRS\\_ModeMgm\\_09241,](#page-35-18) [SRS\\_ModeMgm\\_09243,](#page-36-1) [SRS\\_ModeMgm\\_-](#page-36-2) [09244,](#page-36-2) [SRS\\_ModeMgm\\_09245,](#page-36-3) [SRS\\_ModeMgm\\_09246,](#page-36-4) [SRS\\_ModeMgm\\_-](#page-36-5) [09247,](#page-36-5) [SRS\\_ModeMgm\\_09248,](#page-36-6) [SRS\\_ModeMgm\\_09249,](#page-36-7) [SRS\\_ModeMgm\\_-](#page-36-8) [09250,](#page-36-8) [SRS\\_ModeMgm\\_09251,](#page-36-0) [SRS\\_ModeMgm\\_09253,](#page-36-9) [SRS\\_ModeMgm\\_-](#page-36-10) [09254,](#page-36-10) [SRS\\_ModeMgm\\_09255,](#page-36-11) [SRS\\_ModeMgm\\_09256,](#page-36-12) [SRS\\_ModeMgm\\_09270,](#page-36-13) [SRS\\_ModeMgm\\_09271,](#page-36-14) [SRS\\_ModeMgm\\_09272,](#page-36-15) [SRS\\_ModeMgm\\_09274,](#page-36-16) [SRS\\_-](#page-36-17)*

115 of 115 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*[ModeMgm\\_09275,](#page-36-17) [SRS\\_ModeMgm\\_09276,](#page-36-18) [SRS\\_ModeMgm\\_09277\)](#page-37-0)*