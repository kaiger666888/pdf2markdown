**Document Title** Specification of CAN State

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

AUTOSAR Release Management

**Document Identification No** 253

Manager

**Document Change History**

• Editorial changes

CAN-Controller

Configurable"

• Editorial changes

• Note added for

Strategy

5

1 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

• Editorial changes

• Support for selective WakeUp via

• Clarification of "Available via:

• Added SWS IDs for "mandatory interfaces" & "optional interfaces

with ComTxModeTimePeriod

• ComTxModeTimePeriodFactor replaced

CanSM\_TransceiverModeIndication()

• Communication mode notification to ComM after initialization clarified

• Clean-up in CANSM\_BSM regarding REPEAT\_MAX / No Never-Give-Up

• Pretended Networking removed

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

2 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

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

3 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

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

4 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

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

[7 Functional specification](#page-20-0) 21

6 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[7.1 General requirements](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2 State machine for each CAN network](#page-24-0) . . . . . . . . . . . . . . . . . . . 25 [7.2.1 Trigger: PowerOn](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.2 Trigger: CanSM\\_Init](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.3 Trigger: CanSM\\_DeInit](#page-24-3) . . . . . . . . . . . . . . . . . . . . . 25 [7.2.4 Trigger: T\\_START\\_WAKEUP\\_SOURCE](#page-25-0) . . . . . . . . . . . . 26 [7.2.5 Trigger: T\\_STOP\\_WAKEUP\\_SOURCE](#page-25-1) . . . . . . . . . . . . 26 [7.2.6 Trigger: T\\_FULL\\_COM\\_MODE\\_REQUEST](#page-25-2) . . . . . . . . . . 26 [7.2.7 Trigger: T\\_SILENT\\_COM\\_MODE\\_REQUEST](#page-25-3) . . . . . . . . 26 [7.2.8 Trigger: T\\_NO\\_COM\\_MODE\\_REQUEST](#page-26-0) . . . . . . . . . . . 27 [7.2.9 Trigger: T\\_BUS\\_OFF](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.10 Guarding condition: G\\_FULL\\_COM\\_MODE\\_REQUESTED](#page-26-2) . 27 [7.2.11 Guarding condition: G\\_SILENT\\_COM\\_MODE\\_REQUESTED](#page-27-0) 28 [7.2.12 Effect: E\\_PRE\\_NOCOM](#page-27-1) . . . . . . . . . . . . . . . . . . . . 28 [7.2.13 Effect: E\\_NOCOM](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.14 Effect: E\\_FULL\\_COM](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 ECU State Manager \(EcuM\)](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 BSW Scheduler \(SchM, part of RTE\)](#page-12-2) . . . . . . . . . . . . . . . . . . . 13 [5.3 Communication Manager \(ComM\)](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14 [5.4 CAN Interface \(CanIf\)](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.5 Diagnostic Event Manager \(DEM\)](#page-13-2) . . . . . . . . . . . . . . . . . . . . . 14 [5.6 Basic Software Mode Manager \(BswM\)](#page-13-3) . . . . . . . . . . . . . . . . . . 14 [5.7 CAN Network Management \(CanNm\)](#page-13-4) . . . . . . . . . . . . . . . . . . . 14 [5.8 Default Error Tracer \(DET\)](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.9 File structure](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.9.1 Code file structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.9.2 Header file structure](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . 15 [5.9.3 Version check](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[7.2.15 Effect: E\\_FULL\\_TO\\_SILENT\\_COM](#page-29-0) . . . . . . . . . . . . . . 30 [7.2.16 Effect: E\\_BR\\_END\\_FULL\\_COM](#page-29-1) . . . . . . . . . . . . . . . . 30 [7.2.17 Effect: E\\_BR\\_END\\_SILENT\\_COM](#page-30-0) . . . . . . . . . . . . . . . 31 [7.2.18 Effect: E\\_SILENT\\_TO\\_FULL\\_COM](#page-30-1) . . . . . . . . . . . . . . 31 [7.2.19 Sub state machine CANSM\\_BSM\\_WUVALIDATION](#page-30-2) . . . . . 31 [7.2.20 Sub state machine: CANSM\\_BSM\\_S\\_PRE\\_NOCOM](#page-34-0) . . . . 35 [7.2.21 Sub state machine: CANSM\\_BSM\\_S\\_SILENTCOM\\_BOR](#page-51-0) . 52 [7.2.22 Sub state machine: CANSM\\_BSM\\_S\\_PRE\\_FULLCOM](#page-54-0) . . . 55 [7.2.23 Sub state machine CANSM\\_BSM\\_S\\_FULLCOM](#page-59-0) . . . . . . . 60 [7.2.24 Sub state machine: CANSM\\_BSM\\_S\\_CHANGE\\_BAUDRATE](#page-69-0) 70 [7.3 Error Classification](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.3.1 Development Errors](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . 75 [7.3.2 Runtime Errors](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.3.3 Production Errors](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.3.4 Extended Production Errors](#page-75-2) . . . . . . . . . . . . . . . . . . . 76 [7.4 ECU online active / passive mode](#page-76-0) . . . . . . . . . . . . . . . . . . . . . 77 [7.5 Non-functional design rules](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . 78

[8 API specification](#page-78-0) 79

7 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[8.1 Imported types](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.2 Type definitions](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.2.1 CanSM\\_ConfigType](#page-78-3) . . . . . . . . . . . . . . . . . . . . . . . 79 [8.2.2 CanSM\\_BswMCurrentStateType](#page-79-0) . . . . . . . . . . . . . . . . 80 [8.3 Function definitions](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.3.1 CanSM\\_Init](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.3.2 CanSM\\_DeInit](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.3.3 CanSM\\_RequestComMode](#page-81-0) . . . . . . . . . . . . . . . . . . . 82 [8.3.4 CanSM\\_GetCurrentComMode](#page-83-0) . . . . . . . . . . . . . . . . . 84 [8.3.5 CanSM\\_StartWakeupSource](#page-84-0) . . . . . . . . . . . . . . . . . . 85 [8.3.6 CanSM\\_StopWakeupSource](#page-86-0) . . . . . . . . . . . . . . . . . . 87 [8.3.7 Optional](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [8.4 Call-back notifications](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [8.4.1 CanSM\\_ControllerBusOff](#page-91-0) . . . . . . . . . . . . . . . . . . . . 92 [8.4.2 CanSM\\_ControllerModeIndication](#page-92-0) . . . . . . . . . . . . . . . 93 [8.4.3 CanSM\\_TransceiverModeIndication](#page-93-0) . . . . . . . . . . . . . . 94 [8.4.4 CanSM\\_TxTimeoutException](#page-94-0) . . . . . . . . . . . . . . . . . . 95 [8.4.5 CanSM\\_ClearTrcvWufFlagIndication](#page-95-0) . . . . . . . . . . . . . . 96 [8.4.6 CanSM\\_CheckTransceiverWakeFlagIndication](#page-96-0) . . . . . . . . 97 [8.4.7 CanSM\\_ConfirmPnAvailability](#page-97-0) . . . . . . . . . . . . . . . . . 98 [8.4.8 CanSM\\_ConfirmCtrlPnAvailability](#page-98-0) . . . . . . . . . . . . . . . 99 [8.5 Scheduled functions](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.5.1 CanSM\\_MainFunction](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . 100 [8.6 Expected interfaces](#page-99-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.6.1 Mandatory Interfaces](#page-99-3) . . . . . . . . . . . . . . . . . . . . . . 100 [8.6.2 Optional Interfaces](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . 102 [8.6.3 Configurable Interfaces](#page-101-1) . . . . . . . . . . . . . . . . . . . . . 102

[9 Sequence diagrams](#page-103-0) 104

[10 Configuration specification](#page-105-0) 106

[A Not applicable requirements](#page-119-0) 120

[B Change history of AUTOSAR traceable items](#page-122-0) 123

[lease R24-11](#page-122-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [B.1.1 Added Specification Items in R24-11](#page-122-2) . . . . . . . . . . . . . . 123 [B.1.2 Changed Specification Items in R24-11](#page-122-3) . . . . . . . . . . . . 123 [B.1.3 Deleted Specification Items in R24-11](#page-122-4) . . . . . . . . . . . . . 123

[lease R23-11](#page-122-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [B.2.1 Added Specification Items in R23-11](#page-122-6) . . . . . . . . . . . . . . 123 [B.2.2 Changed Specification Items in R23-11](#page-133-0) . . . . . . . . . . . . 134 [B.2.3 Deleted Specification Items in R23-11](#page-133-1) . . . . . . . . . . . . . 134

[lease R22-11](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [B.3.1 Added Specification Items in R22-11](#page-134-1) . . . . . . . . . . . . . . 135 [B.3.2 Changed Specification Items in R22-11](#page-144-0) . . . . . . . . . . . . 145 [B.3.3 Deleted Specification Items in R22-11](#page-145-0) . . . . . . . . . . . . . 146 [B.3.4 Added Constraints in R22-11](#page-145-1) . . . . . . . . . . . . . . . . . . 146 [B.3.5 Changed Constraints in R22-11](#page-145-2) . . . . . . . . . . . . . . . . 146 [B.3.6 Deleted Constraints in R22-11](#page-145-3) . . . . . . . . . . . . . . . . . 146

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-122-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-122-5)

[B.3 Traceable item history of this document according to AUTOSAR Re-](#page-134-0)

8 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[9.1 Sequence diagram CanSm\\_StartCanController](#page-103-1) . . . . . . . . . . . . . 104 [9.2 Sequence diagram CanSm\\_StopCanController](#page-104-0) . . . . . . . . . . . . . 105

[10.1 How to read this chapter](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [10.2 Containers and configuration parameters](#page-105-2) . . . . . . . . . . . . . . . . . 106 [10.2.1 CanSM](#page-105-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [10.2.2 CanSMConfiguration](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . 107 [10.2.3 CanSMGeneral](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . 108 [10.2.4 CanSMManagerNetwork](#page-111-0) . . . . . . . . . . . . . . . . . . . . 112 [10.2.5 CanSMDemEventParameterRefs](#page-116-0) . . . . . . . . . . . . . . . 117 [10.3 Published Information](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 119

<span id="page-8-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module CAN State Manager.

Layer and the System Service Layer.

This specification describes the functionality, API and the configuration for the

The AUTOSAR BSW stack specifies for each communication bus a bus specific state manager. This module shall implement the control flow for the respective bus. Like shown in the figure below, the CAN State Manager (CanSM) is a member of the Communication Service Layer. It interacts with the Communication Hardware Abstraction

**Figure 1.1: Layered Software Architecture from CanSM point of view**

9 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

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

10 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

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

11 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-10-12"></span>[10] Specification of Default Error Tracer

<span id="page-10-13"></span>[11] Specification of CAN Transceiver Driver

AUTOSAR\_CP\_RS\_BSWGeneral

quired specification for CAN State Manager.

<span id="page-10-2"></span>**3.2 Related specification**

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

The CanSM module can be used for CAN communication only. Its task is to operate with the CanIf module to control one or multiple underlying CAN Controllers and CAN Transceiver Drivers. Other protocols than CAN (i.e. LIN or FlexRay) are not supported.

The CAN State Manager module can be used for all domain applications whenever the

12 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-11-1"></span>**4.1 Limitations**

CAN protocol is used.

«module» Dem

Dem\_SetEventStatus

«realize»

«mandatory»

<span id="page-12-0"></span>**5 Dependencies to other modules**

CanSM\_Init

«mandatory» «realize»

CanSM module requires from other modules.

«module» EcuM

CanSM\_EcuMWakeUpValidation

«mandatory»

«realize»

CanSM\_Cbk

«optional»

<span id="page-12-1"></span>**5.1 ECU State Manager (EcuM)**

detailed specification of this module).

<span id="page-12-2"></span>**5.2 BSW Scheduler (SchM, part of RTE)**

RTE Software] for a detailed specification of this module.

«realize»

ComM\_BusSM\_ModeIndication

«mandatory»

«realize»

CanSM\_ComM

«realize»

«module» CanIf

CanIf\_CanSm

«realize»

«module» ComM

The next sections give a brief description of configuration information and services the

«module» BswM

CanSM BswM\_CanSM\_CurrentState

«realize» «optional»

«mandatory»

«realize»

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

13 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

«realize» «optional»

CanNm\_ConfirmPnAvailability

AUTOSAR CP R24-11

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

14 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[\[6,](#page-10-8) Specification of CAN Interface] for a detailed specification of this module).

The CanIf module notifies the CanSM module about peripheral events.

configuration (refer to [\[10,](#page-10-12) Specification of Default Error Tracer] for a detailed specifi-

For details refer to the chapter 5.1.6 "Code file structure" in [\[2,](#page-10-4) SWS BSW General].

dThe header file CanSM.h shall export CanSM module specific types and the APIs

For details refer to the chapter 5.1.8 "Version Check" in [\[2,](#page-10-4) SWS BSW General].

15 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

cation of this module).

<span id="page-14-0"></span>**5.9 File structure**

<span id="page-14-1"></span>**5.9.1 Code file structure**

<span id="page-14-2"></span>**5.9.2 Header file structure**

*Upstream requirements:* [SRS\\_BSW\\_00447](#page-16-0)

[CanSM\\_GetVersionInfo](#page-87-1) and [CanSM\\_Init](#page-80-2).c

<span id="page-14-4"></span>**[SWS\_CanSM\_00008]**

<span id="page-14-3"></span>**5.9.3 Version check**

[\[SWS\\_CanSM\\_00024\]](#page-87-2) [\[SWS\\_CanSM\\_00374\]](#page-88-0)

[\[SWS\\_CanSM\\_00064\]](#page-91-1) [\[SWS\\_CanSM\\_00189\]](#page-91-2) [\[SWS\\_CanSM\\_00190\]](#page-91-3) [\[SWS\\_CanSM\\_00235\]](#page-91-4)

[\[SWS\\_CanSM\\_00064\]](#page-91-1) [\[SWS\\_CanSM\\_00189\]](#page-91-2) [\[SWS\\_CanSM\\_00190\]](#page-91-3) [\[SWS\\_CanSM\\_00235\]](#page-91-4)

[\[SWS\\_CanSM\\_00023\]](#page-80-3) [\[SWS\\_CanSM\\_00597\]](#page-78-4)

[\[SWS\\_CanSM\\_00024\]](#page-87-2) [\[SWS\\_CanSM\\_00374\]](#page-88-0)

[\[SWS\\_CanSM\\_00498\]](#page-60-0) [\[SWS\\_CanSM\\_00522\]](#page-62-0)

[\[SWS\\_CanSM\\_00065\]](#page-99-4) [\[SWS\\_CanSM\\_00167\]](#page-99-5)

[\[SWS\\_CanSM\\_00065\]](#page-99-4) [\[SWS\\_CanSM\\_00167\]](#page-99-5)

[\[SWS\\_CanSM\\_00023\]](#page-80-3) [\[SWS\\_CanSM\\_00597\]](#page-78-4)

[\[SWS\\_CanSM\\_00023\]](#page-80-3)

[\[SWS\\_CanSM\\_91001\]](#page-80-4)

[\[SWS\\_CanSM\\_00023\]](#page-80-3)

[\[SWS\\_CanSM\\_00660\]](#page-81-1)

[\[SWS\\_CanSM\\_00023\]](#page-80-3)

[\[SWS\\_CanSM\\_00023\]](#page-80-3)

[\[SWS\\_CanSM\\_00023\]](#page-80-3)

[\[SWS\\_CanSM\\_00605\]](#page-52-0)

<span id="page-15-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

<span id="page-15-14"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-15-6"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-15-16"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

<span id="page-15-11"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-15-8"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-15-15"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

<span id="page-15-12"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-15-3"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-15-5"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-15-13"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-15-9"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

a wait state

<span id="page-15-4"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-15-1"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

<span id="page-15-17"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-15-18"></span>**[SRS\_BSW\_00425]** The BSW module description

implementation

<span id="page-15-10"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

context or not

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

version and identification information

specified if it is called from interrupt

<span id="page-15-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_CanSM\\_00654\]](#page-74-2)

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

post-build configuration

function to read out the version information of a dedicated module

configuration structure as single

information is done within the Dem

template shall provide means to model the defined trigger conditions

of schedulable objects

functions shall not be allowed to enter

multiple sets of parameters after code has been loaded and started

<span id="page-15-7"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_CanSM\\_00023\]](#page-80-3) [\[SWS\\_CanSM\\_00184\]](#page-82-0)

5

16 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

4

5

17 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[\[SWS\\_CanSM\\_00008\]](#page-14-4)

[\[SWS\\_CanSM\\_00664\]](#page-75-3)

[\[SWS\\_CanSM\\_00062\]](#page-81-2) [\[SWS\\_CanSM\\_00065\]](#page-99-4) [\[SWS\\_CanSM\\_00167\]](#page-99-5) [\[SWS\\_CanSM\\_00182\]](#page-82-1) [\[SWS\\_CanSM\\_00183\]](#page-82-2) [\[SWS\\_CanSM\\_00186\]](#page-84-1) [\[SWS\\_CanSM\\_00187\]](#page-84-2) [\[SWS\\_CanSM\\_00188\]](#page-84-3) [\[SWS\\_CanSM\\_00266\]](#page-22-0) [\[SWS\\_CanSM\\_00278\]](#page-22-1) [\[SWS\\_CanSM\\_00282\]](#page-83-1) [\[SWS\\_CanSM\\_00284\]](#page-22-2) [\[SWS\\_CanSM\\_00360\]](#page-84-4) [\[SWS\\_CanSM\\_00369\]](#page-82-3) [\[SWS\\_CanSM\\_00370\]](#page-82-4) [\[SWS\\_CanSM\\_00371\]](#page-83-2) [\[SWS\\_CanSM\\_00372\]](#page-83-3) [\[SWS\\_CanSM\\_00385\]](#page-22-3) [\[SWS\\_CanSM\\_00399\]](#page-93-1) [\[SWS\\_CanSM\\_00410\]](#page-94-1) [\[SWS\\_CanSM\\_00422\]](#page-22-4) [\[SWS\\_CanSM\\_00423\]](#page-24-4) [\[SWS\\_CanSM\\_00425\]](#page-25-4) [\[SWS\\_CanSM\\_00426\]](#page-26-3) [\[SWS\\_CanSM\\_00427\]](#page-26-4) [\[SWS\\_CanSM\\_00428\]](#page-22-5) [\[SWS\\_CanSM\\_00429\]](#page-27-3) [\[SWS\\_CanSM\\_00430\]](#page-27-4) [\[SWS\\_CanSM\\_00431\]](#page-27-5) [\[SWS\\_CanSM\\_00432\]](#page-29-2) [\[SWS\\_CanSM\\_00433\]](#page-30-3) [\[SWS\\_CanSM\\_00434\]](#page-29-3) [\[SWS\\_CanSM\\_00436\]](#page-35-0) [\[SWS\\_CanSM\\_00437\]](#page-35-1) [\[SWS\\_CanSM\\_00438\]](#page-37-0) [\[SWS\\_CanSM\\_00439\]](#page-37-1) [\[SWS\\_CanSM\\_00440\]](#page-37-2) [\[SWS\\_CanSM\\_00441\]](#page-38-0) [\[SWS\\_CanSM\\_00442\]](#page-38-1) [\[SWS\\_CanSM\\_00443\]](#page-37-3) [\[SWS\\_CanSM\\_00444\]](#page-38-2) [\[SWS\\_CanSM\\_00445\]](#page-39-0) [\[SWS\\_CanSM\\_00446\]](#page-39-1) [\[SWS\\_CanSM\\_00447\]](#page-39-2) [\[SWS\\_CanSM\\_00448\]](#page-39-3) [\[SWS\\_CanSM\\_00449\]](#page-40-0) [\[SWS\\_CanSM\\_00450\]](#page-40-1) [\[SWS\\_CanSM\\_00451\]](#page-40-2) [\[SWS\\_CanSM\\_00452\]](#page-41-0) [\[SWS\\_CanSM\\_00453\]](#page-41-1) [\[SWS\\_CanSM\\_00454\]](#page-41-2) [\[SWS\\_CanSM\\_00455\]](#page-42-0) [\[SWS\\_CanSM\\_00456\]](#page-42-1) [\[SWS\\_CanSM\\_00457\]](#page-42-2) [\[SWS\\_CanSM\\_00458\]](#page-42-3) [\[SWS\\_CanSM\\_00459\]](#page-43-0) [\[SWS\\_CanSM\\_00460\]](#page-43-1) [\[SWS\\_CanSM\\_00461\]](#page-43-2) [\[SWS\\_CanSM\\_00462\]](#page-44-0) [\[SWS\\_CanSM\\_00464\]](#page-46-0) [\[SWS\\_CanSM\\_00465\]](#page-46-1) [\[SWS\\_CanSM\\_00466\]](#page-46-2) [\[SWS\\_CanSM\\_00467\]](#page-47-0) [\[SWS\\_CanSM\\_00468\]](#page-47-1) [\[SWS\\_CanSM\\_00469\]](#page-47-2) [\[SWS\\_CanSM\\_00470\]](#page-48-0) [\[SWS\\_CanSM\\_00471\]](#page-48-1) [\[SWS\\_CanSM\\_00472\]](#page-48-2) [\[SWS\\_CanSM\\_00473\]](#page-49-0) [\[SWS\\_CanSM\\_00474\]](#page-49-1) [\[SWS\\_CanSM\\_00475\]](#page-49-2) [\[SWS\\_CanSM\\_00476\]](#page-50-0) [\[SWS\\_CanSM\\_00477\]](#page-50-1) [\[SWS\\_CanSM\\_00478\]](#page-50-2) [\[SWS\\_CanSM\\_00479\]](#page-51-1) [\[SWS\\_CanSM\\_00483\]](#page-54-1) [\[SWS\\_CanSM\\_00484\]](#page-55-0) [\[SWS\\_CanSM\\_00485\]](#page-55-1) [\[SWS\\_CanSM\\_00486\]](#page-55-2) [\[SWS\\_CanSM\\_00487\]](#page-56-0) [\[SWS\\_CanSM\\_00488\]](#page-56-1) [\[SWS\\_CanSM\\_00489\]](#page-56-2) [\[SWS\\_CanSM\\_00490\]](#page-57-0) [\[SWS\\_CanSM\\_00491\]](#page-57-1) [\[SWS\\_CanSM\\_00492\]](#page-57-2) [\[SWS\\_CanSM\\_00493\]](#page-57-3) [\[SWS\\_CanSM\\_00494\]](#page-58-0) [\[SWS\\_CanSM\\_00496\]](#page-59-1) [\[SWS\\_CanSM\\_00497\]](#page-60-1) [\[SWS\\_CanSM\\_00499\]](#page-25-5) [\[SWS\\_CanSM\\_00500\]](#page-61-0) [\[SWS\\_CanSM\\_00502\]](#page-89-0) [\[SWS\\_CanSM\\_00503\]](#page-89-1) [\[SWS\\_CanSM\\_00504\]](#page-89-2) [\[SWS\\_CanSM\\_00505\]](#page-89-3) [\[SWS\\_CanSM\\_00506\]](#page-89-4) [\[SWS\\_CanSM\\_00507\]](#page-60-2) [\[SWS\\_CanSM\\_00508\]](#page-61-1) [\[SWS\\_CanSM\\_00509\]](#page-62-1) [\[SWS\\_CanSM\\_00510\]](#page-62-2) [\[SWS\\_CanSM\\_00511\]](#page-62-3) [\[SWS\\_CanSM\\_00512\]](#page-63-0) [\[SWS\\_CanSM\\_00514\]](#page-63-1) [\[SWS\\_CanSM\\_00515\]](#page-63-2) [\[SWS\\_CanSM\\_00517\]](#page-64-0) [\[SWS\\_CanSM\\_00518\]](#page-64-1) [\[SWS\\_CanSM\\_00521\]](#page-61-2) [\[SWS\\_CanSM\\_00524\]](#page-70-0) [\[SWS\\_CanSM\\_00525\]](#page-71-0) [\[SWS\\_CanSM\\_00526\]](#page-71-1) [\[SWS\\_CanSM\\_00527\]](#page-71-2) [\[SWS\\_CanSM\\_00528\]](#page-60-3) [\[SWS\\_CanSM\\_00529\]](#page-71-3) [\[SWS\\_CanSM\\_00530\]](#page-89-5) 5

**Requirement Description Satisfied by**

BSW Modules Implementing Autosar

network abstract API to upper layer

<span id="page-16-0"></span>**[SRS\_BSW\_00447]** Standardizing Include file structure of

Service

<span id="page-16-2"></span>**[SRS\_BSW\_00466]** Classification of extended production errors

<span id="page-16-1"></span>**[SRS\_Can\_01142]** The CAN State Manager shall offer a

4 [\[SWS\\_CanSM\\_00531\]](#page-72-0) [\[SWS\\_CanSM\\_00532\]](#page-72-1) [\[SWS\\_CanSM\\_00533\]](#page-72-2) [\[SWS\\_CanSM\\_00534\]](#page-73-0) [\[SWS\\_CanSM\\_00535\]](#page-73-1) [\[SWS\\_CanSM\\_00538\]](#page-29-4) [\[SWS\\_CanSM\\_00540\]](#page-28-1) [\[SWS\\_CanSM\\_00541\]](#page-29-5) [\[SWS\\_CanSM\\_00542\]](#page-73-2) [\[SWS\\_CanSM\\_00543\]](#page-74-3) [\[SWS\\_CanSM\\_00550\]](#page-30-4) [\[SWS\\_CanSM\\_00555\]](#page-82-5) [\[SWS\\_CanSM\\_00556\]](#page-49-3) [\[SWS\\_CanSM\\_00557\]](#page-50-3) [\[SWS\\_CanSM\\_00558\]](#page-55-3) [\[SWS\\_CanSM\\_00561\]](#page-88-1) [\[SWS\\_CanSM\\_00569\]](#page-88-2) [\[SWS\\_CanSM\\_00570\]](#page-88-3) [\[SWS\\_CanSM\\_00576\]](#page-66-0) [\[SWS\\_CanSM\\_00577\]](#page-67-0) [\[SWS\\_CanSM\\_00578\]](#page-67-1) [\[SWS\\_CanSM\\_00579\]](#page-67-2) [\[SWS\\_CanSM\\_00580\]](#page-68-0) [\[SWS\\_CanSM\\_00581\]](#page-68-1) [\[SWS\\_CanSM\\_00582\]](#page-68-2) [\[SWS\\_CanSM\\_00584\]](#page-65-0) [\[SWS\\_CanSM\\_00600\]](#page-53-0) [\[SWS\\_CanSM\\_00602\]](#page-53-1) [\[SWS\\_CanSM\\_00603\]](#page-52-1) [\[SWS\\_CanSM\\_00604\]](#page-52-2) [\[SWS\\_CanSM\\_00607\]](#page-25-6) [\[SWS\\_CanSM\\_00608\]](#page-25-7) [\[SWS\\_CanSM\\_00623\]](#page-31-0) [\[SWS\\_CanSM\\_00624\]](#page-31-1) [\[SWS\\_CanSM\\_00625\]](#page-31-2) [\[SWS\\_CanSM\\_00626\]](#page-32-0) [\[SWS\\_CanSM\\_00627\]](#page-32-1) [\[SWS\\_CanSM\\_00628\]](#page-32-2) [\[SWS\\_CanSM\\_00629\]](#page-32-3) [\[SWS\\_CanSM\\_00630\]](#page-33-0) [\[SWS\\_CanSM\\_00631\]](#page-33-1) [\[SWS\\_CanSM\\_00632\]](#page-33-2) [\[SWS\\_CanSM\\_00633\]](#page-34-1) [\[SWS\\_CanSM\\_00634\]](#page-34-2) [\[SWS\\_CanSM\\_00635\]](#page-23-0) [\[SWS\\_CanSM\\_00636\]](#page-64-2) [\[SWS\\_CanSM\\_00639\]](#page-69-1) [\[SWS\\_CanSM\\_00641\]](#page-70-1) [\[SWS\\_CanSM\\_00642\]](#page-70-2) [\[SWS\\_CanSM\\_00651\]](#page-27-6) [\[SWS\\_CanSM\\_00653\]](#page-61-3) [\[SWS\\_CanSM\\_00667\]](#page-23-1)

[\[SWS\\_CanSM\\_00600\]](#page-53-0) [\[SWS\\_CanSM\\_00602\]](#page-53-1) [\[SWS\\_CanSM\\_00603\]](#page-52-1) [\[SWS\\_CanSM\\_00604\]](#page-52-2) [\[SWS\\_CanSM\\_00606\]](#page-26-5) [\[SWS\\_CanSM\\_00637\]](#page-101-2)

[\[SWS\\_CanSM\\_00062\]](#page-81-2) [\[SWS\\_CanSM\\_00065\]](#page-99-4) [\[SWS\\_CanSM\\_00167\]](#page-99-5) [\[SWS\\_CanSM\\_00182\]](#page-82-1) [\[SWS\\_CanSM\\_00183\]](#page-82-2) [\[SWS\\_CanSM\\_00369\]](#page-82-3) [\[SWS\\_CanSM\\_00370\]](#page-82-4) [\[SWS\\_CanSM\\_00396\]](#page-92-1) [\[SWS\\_CanSM\\_00397\]](#page-92-2) [\[SWS\\_CanSM\\_00398\]](#page-92-3) [\[SWS\\_CanSM\\_00399\]](#page-93-1) [\[SWS\\_CanSM\\_00400\]](#page-93-2) [\[SWS\\_CanSM\\_00401\]](#page-93-3) [\[SWS\\_CanSM\\_00410\]](#page-94-1) [\[SWS\\_CanSM\\_00411\]](#page-94-2) [\[SWS\\_CanSM\\_00412\]](#page-94-3) [\[SWS\\_CanSM\\_00413\]](#page-95-1) [\[SWS\\_CanSM\\_00414\]](#page-95-2) [\[SWS\\_CanSM\\_00415\]](#page-95-3) [\[SWS\\_CanSM\\_00416\]](#page-96-1) [\[SWS\\_CanSM\\_00417\]](#page-96-2) [\[SWS\\_CanSM\\_00418\]](#page-96-3) [\[SWS\\_CanSM\\_00419\]](#page-97-1) [\[SWS\\_CanSM\\_00420\]](#page-97-2) [\[SWS\\_CanSM\\_00421\]](#page-97-3) [\[SWS\\_CanSM\\_00423\]](#page-24-4) [\[SWS\\_CanSM\\_00425\]](#page-25-4) [\[SWS\\_CanSM\\_00426\]](#page-26-3) [\[SWS\\_CanSM\\_00427\]](#page-26-4) [\[SWS\\_CanSM\\_00428\]](#page-22-5) [\[SWS\\_CanSM\\_00429\]](#page-27-3) [\[SWS\\_CanSM\\_00430\]](#page-27-4) [\[SWS\\_CanSM\\_00431\]](#page-27-5) [\[SWS\\_CanSM\\_00432\]](#page-29-2) [\[SWS\\_CanSM\\_00433\]](#page-30-3) [\[SWS\\_CanSM\\_00434\]](#page-29-3) [\[SWS\\_CanSM\\_00436\]](#page-35-0) [\[SWS\\_CanSM\\_00437\]](#page-35-1) [\[SWS\\_CanSM\\_00438\]](#page-37-0) [\[SWS\\_CanSM\\_00439\]](#page-37-1) [\[SWS\\_CanSM\\_00440\]](#page-37-2) [\[SWS\\_CanSM\\_00441\]](#page-38-0) [\[SWS\\_CanSM\\_00442\]](#page-38-1) [\[SWS\\_CanSM\\_00443\]](#page-37-3) [\[SWS\\_CanSM\\_00444\]](#page-38-2) [\[SWS\\_CanSM\\_00445\]](#page-39-0) [\[SWS\\_CanSM\\_00446\]](#page-39-1) [\[SWS\\_CanSM\\_00447\]](#page-39-2) [\[SWS\\_CanSM\\_00448\]](#page-39-3) [\[SWS\\_CanSM\\_00449\]](#page-40-0) [\[SWS\\_CanSM\\_00450\]](#page-40-1) [\[SWS\\_CanSM\\_00451\]](#page-40-2) [\[SWS\\_CanSM\\_00452\]](#page-41-0) [\[SWS\\_CanSM\\_00453\]](#page-41-1) [\[SWS\\_CanSM\\_00454\]](#page-41-2) [\[SWS\\_CanSM\\_00455\]](#page-42-0) [\[SWS\\_CanSM\\_00456\]](#page-42-1) [\[SWS\\_CanSM\\_00457\]](#page-42-2) [\[SWS\\_CanSM\\_00458\]](#page-42-3) [\[SWS\\_CanSM\\_00459\]](#page-43-0) [\[SWS\\_CanSM\\_00460\]](#page-43-1) [\[SWS\\_CanSM\\_00461\]](#page-43-2) [\[SWS\\_CanSM\\_00462\]](#page-44-0) [\[SWS\\_CanSM\\_00464\]](#page-46-0) [\[SWS\\_CanSM\\_00465\]](#page-46-1) [\[SWS\\_CanSM\\_00466\]](#page-46-2) 5

4

5

18 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Requirement Description Satisfied by**

<span id="page-17-1"></span>**[SRS\_Can\_01144]** The CAN State Manager shall

initialization.

<span id="page-17-0"></span>**[SRS\_Can\_01145]** The CAN State Manager shall control

implement an interface for

the assigned CAN Devices

4 [\[SWS\\_CanSM\\_00467\]](#page-47-0) [\[SWS\\_CanSM\\_00468\]](#page-47-1) [\[SWS\\_CanSM\\_00469\]](#page-47-2) [\[SWS\\_CanSM\\_00470\]](#page-48-0) [\[SWS\\_CanSM\\_00471\]](#page-48-1) [\[SWS\\_CanSM\\_00472\]](#page-48-2) [\[SWS\\_CanSM\\_00473\]](#page-49-0) [\[SWS\\_CanSM\\_00474\]](#page-49-1) [\[SWS\\_CanSM\\_00475\]](#page-49-2) [\[SWS\\_CanSM\\_00476\]](#page-50-0) [\[SWS\\_CanSM\\_00477\]](#page-50-1) [\[SWS\\_CanSM\\_00478\]](#page-50-2) [\[SWS\\_CanSM\\_00479\]](#page-51-1) [\[SWS\\_CanSM\\_00483\]](#page-54-1) [\[SWS\\_CanSM\\_00484\]](#page-55-0) [\[SWS\\_CanSM\\_00485\]](#page-55-1) [\[SWS\\_CanSM\\_00486\]](#page-55-2) [\[SWS\\_CanSM\\_00487\]](#page-56-0) [\[SWS\\_CanSM\\_00488\]](#page-56-1) [\[SWS\\_CanSM\\_00489\]](#page-56-2) [\[SWS\\_CanSM\\_00490\]](#page-57-0) [\[SWS\\_CanSM\\_00491\]](#page-57-1) [\[SWS\\_CanSM\\_00492\]](#page-57-2) [\[SWS\\_CanSM\\_00493\]](#page-57-3) [\[SWS\\_CanSM\\_00494\]](#page-58-0) [\[SWS\\_CanSM\\_00496\]](#page-59-1) [\[SWS\\_CanSM\\_00497\]](#page-60-1) [\[SWS\\_CanSM\\_00499\]](#page-25-5) [\[SWS\\_CanSM\\_00500\]](#page-61-0) [\[SWS\\_CanSM\\_00507\]](#page-60-2) [\[SWS\\_CanSM\\_00508\]](#page-61-1) [\[SWS\\_CanSM\\_00509\]](#page-62-1) [\[SWS\\_CanSM\\_00510\]](#page-62-2) [\[SWS\\_CanSM\\_00511\]](#page-62-3) [\[SWS\\_CanSM\\_00512\]](#page-63-0) [\[SWS\\_CanSM\\_00514\]](#page-63-1) [\[SWS\\_CanSM\\_00515\]](#page-63-2) [\[SWS\\_CanSM\\_00517\]](#page-64-0) [\[SWS\\_CanSM\\_00518\]](#page-64-1) [\[SWS\\_CanSM\\_00521\]](#page-61-2) [\[SWS\\_CanSM\\_00524\]](#page-70-0) [\[SWS\\_CanSM\\_00525\]](#page-71-0) [\[SWS\\_CanSM\\_00526\]](#page-71-1) [\[SWS\\_CanSM\\_00527\]](#page-71-2) [\[SWS\\_CanSM\\_00528\]](#page-60-3) [\[SWS\\_CanSM\\_00529\]](#page-71-3) [\[SWS\\_CanSM\\_00531\]](#page-72-0) [\[SWS\\_CanSM\\_00532\]](#page-72-1) [\[SWS\\_CanSM\\_00533\]](#page-72-2) [\[SWS\\_CanSM\\_00534\]](#page-73-0) [\[SWS\\_CanSM\\_00535\]](#page-73-1) [\[SWS\\_CanSM\\_00538\]](#page-29-4) [\[SWS\\_CanSM\\_00540\]](#page-28-1) [\[SWS\\_CanSM\\_00541\]](#page-29-5) [\[SWS\\_CanSM\\_00542\]](#page-73-2) [\[SWS\\_CanSM\\_00543\]](#page-74-3) [\[SWS\\_CanSM\\_00546\]](#page-97-4) [\[SWS\\_CanSM\\_00550\]](#page-30-4) [\[SWS\\_CanSM\\_00555\]](#page-82-5) [\[SWS\\_CanSM\\_00556\]](#page-49-3) [\[SWS\\_CanSM\\_00557\]](#page-50-3) [\[SWS\\_CanSM\\_00558\]](#page-55-3) [\[SWS\\_CanSM\\_00560\]](#page-23-2) [\[SWS\\_CanSM\\_00576\]](#page-66-0) [\[SWS\\_CanSM\\_00577\]](#page-67-0) [\[SWS\\_CanSM\\_00578\]](#page-67-1) [\[SWS\\_CanSM\\_00579\]](#page-67-2) [\[SWS\\_CanSM\\_00580\]](#page-68-0) [\[SWS\\_CanSM\\_00581\]](#page-68-1) [\[SWS\\_CanSM\\_00582\]](#page-68-2) [\[SWS\\_CanSM\\_00584\]](#page-65-0) [\[SWS\\_CanSM\\_00600\]](#page-53-0) [\[SWS\\_CanSM\\_00602\]](#page-53-1) [\[SWS\\_CanSM\\_00603\]](#page-52-1) [\[SWS\\_CanSM\\_00604\]](#page-52-2) [\[SWS\\_CanSM\\_00607\]](#page-25-6) [\[SWS\\_CanSM\\_00608\]](#page-25-7) [\[SWS\\_CanSM\\_00609\]](#page-84-5) [\[SWS\\_CanSM\\_00610\]](#page-86-1) [\[SWS\\_CanSM\\_00611\]](#page-85-0) [\[SWS\\_CanSM\\_00612\]](#page-85-1) [\[SWS\\_CanSM\\_00613\]](#page-85-2) [\[SWS\\_CanSM\\_00616\]](#page-85-3) [\[SWS\\_CanSM\\_00617\]](#page-85-4) [\[SWS\\_CanSM\\_00618\]](#page-86-2) [\[SWS\\_CanSM\\_00619\]](#page-86-3) [\[SWS\\_CanSM\\_00620\]](#page-86-4) [\[SWS\\_CanSM\\_00621\]](#page-87-3) [\[SWS\\_CanSM\\_00622\]](#page-87-4) [\[SWS\\_CanSM\\_00623\]](#page-31-0) [\[SWS\\_CanSM\\_00624\]](#page-31-1) [\[SWS\\_CanSM\\_00625\]](#page-31-2) [\[SWS\\_CanSM\\_00626\]](#page-32-0) [\[SWS\\_CanSM\\_00627\]](#page-32-1) [\[SWS\\_CanSM\\_00628\]](#page-32-2) [\[SWS\\_CanSM\\_00629\]](#page-32-3) [\[SWS\\_CanSM\\_00630\]](#page-33-0) [\[SWS\\_CanSM\\_00631\]](#page-33-1) [\[SWS\\_CanSM\\_00632\]](#page-33-2) [\[SWS\\_CanSM\\_00633\]](#page-34-1) [\[SWS\\_CanSM\\_00634\]](#page-34-2) [\[SWS\\_CanSM\\_00636\]](#page-64-2) [\[SWS\\_CanSM\\_00638\]](#page-23-3) [\[SWS\\_CanSM\\_00639\]](#page-69-1) [\[SWS\\_CanSM\\_00641\]](#page-70-1) [\[SWS\\_CanSM\\_00642\]](#page-70-2) [\[SWS\\_CanSM\\_00651\]](#page-27-6) [\[SWS\\_CanSM\\_00653\]](#page-61-3) [\[SWS\\_CanSM\\_00668\]](#page-98-1) [\[SWS\\_CanSM\\_00669\]](#page-98-2) [\[SWS\\_CanSM\\_00670\]](#page-98-3) [\[SWS\\_CanSM\\_91004\]](#page-98-4)

[\[SWS\\_CanSM\\_00600\]](#page-53-0) [\[SWS\\_CanSM\\_00602\]](#page-53-1) [\[SWS\\_CanSM\\_00603\]](#page-52-1) [\[SWS\\_CanSM\\_00604\]](#page-52-2) [\[SWS\\_CanSM\\_00606\]](#page-26-5) [\[SWS\\_CanSM\\_00637\]](#page-101-2)

4

**Requirement Description Satisfied by**

<span id="page-18-0"></span>**[SRS\_Can\_01146]** The CAN State Manager shall contain

a CAN BusOff recovery algorithm for

5

19 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

each used CAN Controller

[\[SWS\\_CanSM\\_00435\]](#page-28-2) [\[SWS\\_CanSM\\_00516\]](#page-64-3) [\[SWS\\_CanSM\\_00539\]](#page-28-3) [\[SWS\\_CanSM\\_00644\]](#page-90-1) [\[SWS\\_CanSM\\_00645\]](#page-90-2) [\[SWS\\_CanSM\\_00646\]](#page-76-1) [\[SWS\\_CanSM\\_00647\]](#page-28-4) [\[SWS\\_CanSM\\_00648\]](#page-64-4) [\[SWS\\_CanSM\\_00649\]](#page-76-2) [\[SWS\\_CanSM\\_00650\]](#page-76-3)

[\[SWS\\_CanSM\\_00658\]](#page-24-5) [\[SWS\\_CanSM\\_91001\]](#page-80-4)

[\[SWS\\_CanSM\\_00656\]](#page-77-1)

[\[SWS\\_CanSM\\_00063\]](#page-83-4)

[\[SWS\\_CanSM\\_00598\]](#page-79-2)

4

**Table 6.1: Requirements Tracing**

20 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Requirement Description Satisfied by**

implement an interface for

forwarded to the BswM

de-initialization.

offline active mode for ECU passive

The Communication Manager shall provide an API which allows application to query the current communication mode

PNC communication state shall be

<span id="page-19-1"></span>**[SRS\_Can\_01158]** The CAN stack shall provide a TX

mode

<span id="page-19-0"></span>**[SRS\_Can\_01164]** The CAN State Manager shall

<span id="page-19-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-19-2"></span>**[SRS\_ModeMgm\_-**

**09084]**

**09251]**

<span id="page-20-0"></span>**7 Functional specification**

the mode requests from the ComM module.

of network. In case of CAN, it uses the CanSM module.

ComM and the BswM (ref. to chapter [7.2](#page-24-0) for details).

BSW architecture.

Note:

This chapter specifies the different functions of the CanSM module in the AUTOSAR

An ECU can have different communication networks. Each network has to be identified with an unique network handle. The ComM module requests communication modes from the networks. It knows by its configuration, which handle is assigned to what kind

The CanSM module is responsible for the control flow abstraction of CAN networks:

It changes the communication modes of the configured CAN networks depending on

Therefore the CanSM module uses the API of the CanIf module. The CanIf module is responsible for the control flow abstraction of the configured CAN Controllers and CAN Transceivers (the data flow abstraction of the CanIf module is not relevant for the CanSM module). Any change of the CAN Controller modes and CAN Transceiver modes will be notified by the CanIf module to the CanSM module. Depending on this notifications and state of the CAN network state machine, which the CanSM module shall implement for each configured CAN network, the CanSM module notifies the

CanSM module will not notify ComM about its communication mode after initialization,

21 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

unless a communication mode has explicitly been requested by ComM.

CANSM\_BSM\_S\_SILENTCOM

T\_FULL\_COM\_MODE\_REQUEST /E\_SILENT\_TO\_FULL\_COM

CANSM\_BSM\_S\_NOT\_INITIALIZED

CanSM\_Init

CANSM\_BSM\_S\_PRE\_NOCOM

<span id="page-21-0"></span>**7.1 General requirements**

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

[G\_SILENT\_COM\_MODE\_REQUESTED] /E\_BR\_END\_SILENT\_COM

[G\_FULL\_COM\_MODE\_REQUESTED] /E\_BR\_END\_FULL\_COM

> T\_SILENT\_COM\_MODE\_REQUEST /E\_FULL\_TO\_SILENT\_COM

ExitPoint NO\_COM

/E\_PRE\_NOCOM

T\_NO\_COM\_MODE\_REQUEST /E\_PRE\_NOCOM

/E\_NOCOM

CanSM\_DeInit

<span id="page-21-1"></span>**Figure 7.1: CANSM\_BSM, state machine diagram for one CAN network**

22 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

ExitPoint CHANGE\_BR

CANSM\_BSM\_S\_NOCOM

T\_START\_WAKEUP\_SOURCE

T\_STOP\_WAKEUP\_SOURCE

T\_START\_WAKEUP\_SOURCE

AUTOSAR CP R24-11

PowerOff

PowerOn

T\_NO\_COM\_MODE\_REQUEST /E\_PRE\_NOCOM

<span id="page-22-0"></span>**[SWS\_CanSM\_00266]**

<span id="page-22-2"></span>**[SWS\_CanSM\_00284]**

<span id="page-22-5"></span>**[SWS\_CanSM\_00428]**

<span id="page-22-1"></span>**[SWS\_CanSM\_00278]**

<span id="page-22-3"></span>**[SWS\_CanSM\_00385]**

<span id="page-22-4"></span>**[SWS\_CanSM\_00422]**

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

CANSM\_E\_MODE\_REQUEST\_TIMEOUT.c

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

COMM\_FULL\_COMMUNICATION.c

network internally (ref. to [\[ECUC\\_CanSM\\_00126\]](#page-112-0)).c

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

the ComM module (ref. to [\[SWS\\_CanSM\\_00062\]](#page-81-2)).c

of the CanSM main function (ref. to [\[SWS\\_CanSM\\_00065\]](#page-99-4)).c

dThe CanSM module shall store the current network mode for each configured CAN

dThe internally stored network modes of the CanSM module can have the values COMM\_NO\_COMMUNICATION, COMM\_SILENT\_COMMUNICATION,

dAll effects of the CanSM state machine CANSM\_BSM shall be operated in the context

dIf the CanSM state machine CANSM\_BSM is in the state CANSM\_BSM\_S\_NOT\_INITIALIZED, it shall deny network mode requests from

dIf CanSM has repeated one of the CanIf API calls CanIf\_SetControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)), CanIf\_SetTrcvMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)), CanIf\_ClearTrcvWufFlag (ref. [\[SWS\\_CanSM\\_91002\]](#page-100-0)) or CanIf\_Check-TrcvWakeFlag (ref. [\[SWS\\_CanSM\\_91002\]](#page-100-0)) more often than [CanSMMod](#page-106-1)[eRequestRepetitionMax](#page-106-1) (ref. to [\[ECUC\\_CanSM\\_00335\]](#page-106-2)) without getting the return value E\_OK or without getting the corresponding mode indication callbacks [CanSM\\_ControllerModeIndication](#page-92-4), [CanSM\\_Transceiver-](#page-93-4)[ModeIndication](#page-93-4), [CanSM\\_ClearTrcvWufFlagIndication](#page-95-4) or [CanSM\\_Check-](#page-96-4)[TransceiverWakeFlagIndication](#page-96-4), CanSM shall call the function Det\_ReportRuntimeError (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with ErrorId parameter

dIf the CanIf module notifies PN availability for a configured CAN Transceiver to the CanSM module with the callback function [CanSM\\_ConfirmPnAvailability](#page-97-5) (ref. to [\[SWS\\_CanSM\\_00419\]](#page-97-1)), then the CanSM module shall call the API CanNm\_Con-

23 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

firmPnAvailability (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the related CAN network

dIf the CanIf module notifies PN availability for a configured CAN Controller to the CanSM module with the callback function [CanSM\\_ConfirmCtrlPnAvailability](#page-98-5) (ref. to [\[SWS\\_CanSM\\_91004\]](#page-98-4)), then the CanSM module shall call the API CanNm\_- ConfirmPnAvailability (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the related CAN net-

dIf no [CanSMTransceiverId](#page-116-1) (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) is configured for a CAN Network, then the CanSM module shall bypass all specified CanIf\_SetTrcv-Mode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) (e.g. [\[SWS\\_CanSM\\_00446\]](#page-39-1)) calls for the CAN Network and proceed in the different state transitions as if it has got the supposed [CanSM\\_TransceiverModeIndication](#page-93-4) already (e.g. [\[SWS\\_CanSM\\_00448\]](#page-39-3)).c

dThe CanSM module shall store for each configured CAN network (ref. to [\[ECUC\\_CanSM\\_00126\]](#page-112-0)) the latest communication mode request, which has been accepted by returning E\_OK in the API request [CanSM\\_RequestComMode](#page-81-3) (ref. to [\[SWS\\_CanSM\\_00062\]](#page-81-2), [\[SWS\\_CanSM\\_00182\]](#page-82-1)) and use it as trigger for the state machine of the related CAN network, [\[SWS\\_CanSM\\_00427\]](#page-26-4), [\[SWS\\_CanSM\\_00429\]](#page-27-3), [\[SWS\\_CanSM\\_00499\]](#page-25-5), [\[SWS\\_CanSM\\_00542\]](#page-73-2), [\[SWS\\_CanSM\\_00543\]](#page-74-3),

dThe CanSM module shall store after every successful CAN controller mode change (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) or bus-off conditioned change to CAN\_CS\_STOPPED (ref. to [\[SWS\\_CanSM\\_00064\]](#page-91-1)), the changed mode internally for each CAN controller.c

24 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

as channel to confirm the PN availability to the CanNm module.c

work as channel to confirm the PN availability to the CanNm module.c

<span id="page-23-1"></span>**[SWS\_CanSM\_00667]**

<span id="page-23-2"></span>**[SWS\_CanSM\_00560]**

<span id="page-23-0"></span>**[SWS\_CanSM\_00635]**

<span id="page-23-3"></span>**[SWS\_CanSM\_00638]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

[\[SWS\\_CanSM\\_00425\]](#page-25-4), [\[SWS\\_CanSM\\_00426\]](#page-26-3)).c

<span id="page-24-0"></span>**7.2 State machine for each CAN network**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

[\[ECUC\\_CanSM\\_00126\]](#page-112-0)) with the trigger CanSM\_Init.c

[\[ECUC\\_CanSM\\_00126\]](#page-112-0)) with the trigger CanSM\_DeInit.c

[\[ECUC\\_CanSM\\_00126\]](#page-112-0))

<span id="page-24-1"></span>**7.2.1 Trigger: PowerOn**

<span id="page-24-2"></span>**7.2.2 Trigger: CanSM\_Init**

<span id="page-24-3"></span>**7.2.3 Trigger: CanSM\_DeInit**

*Upstream requirements:* [SRS\\_Can\\_01164](#page-19-0)

state CANSM\_NO\_COMMUNICATION

<span id="page-24-5"></span>**[SWS\_CanSM\_00658]**

<span id="page-24-4"></span>**[SWS\_CanSM\_00423]**

state CANSM\_BSM\_NOT\_INITIALIZED.c

The diagram (ref. to Figure [7.1\)](#page-21-1) specifies the behavioral state machine of the CanSM module, which shall be implemented for each configured CAN network (ref. to

<span id="page-24-6"></span>**[SWS\_CanSM\_00424]** dAfter PowerOn the CanSM state machines shall be in the

dIf the CanSM module is requested with the function [CanSM\\_Init](#page-80-2), this shall trigger the CanSM state machines for all configured CAN Networks (ref. to

dIf the CanSM module is requested with the function [CanSM\\_DeInit](#page-80-5), this shall trigger the CanSM state machines for all configured CAN Networks (ref. to

Note: Caller of the [CanSM\\_DeInit](#page-80-5) function has to ensure all CAN networks are in the

25 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-25-0"></span>**7.2.4 Trigger: T\_START\_WAKEUP\_SOURCE**

<span id="page-25-1"></span>**7.2.5 Trigger: T\_STOP\_WAKEUP\_SOURCE**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

<span id="page-25-2"></span>**7.2.6 Trigger: T\_FULL\_COM\_MODE\_REQUEST**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

<span id="page-25-3"></span>**7.2.7 Trigger: T\_SILENT\_COM\_MODE\_REQUEST**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

[CanSMComMNetworkHandleRef](#page-116-3) (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

dIf the API request [CanSM\\_StartWakeupSource](#page-84-6) (ref. to [\[SWS\\_CanSM\\_00609\]](#page-84-5)) returns E\_OK (ref. to [\[SWS\\_CanSM\\_00616\]](#page-85-3)), it shall trigger the state machine with

dIf the API request [CanSM\\_StopWakeupSource](#page-86-5) (ref. to [\[SWS\\_CanSM\\_00610\]](#page-86-1)) returns E\_OK (ref. to [\[SWS\\_CanSM\\_00622\]](#page-87-4)), it shall trigger the state machine with

dThe API request [CanSM\\_RequestComMode](#page-81-3) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-23-0)) with the parameter ComM\_Mode equal to COMM\_FULL\_COMMUNICATION shall trigger the state machine with T\_FULL\_COM\_MODE\_REQUEST, if the function parameter network matches the configuration parameter [CanSMComMNetworkHandleRef](#page-116-3) (ref. to

dThe API request [CanSM\\_RequestComMode](#page-81-3) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-23-0)) with the parameter ComM\_Mode equal to COMM\_SILENT\_COMMUNICATION shall trigger the sub state machine CANSM\_BSM\_S\_FULLCOM with T\_SILENT\_COM\_MODE\_REQUEST, which corresponds to the function parameter network and the configuration parameter

26 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-25-6"></span>**[SWS\_CanSM\_00607]**

<span id="page-25-7"></span>**[SWS\_CanSM\_00608]**

<span id="page-25-4"></span>**[SWS\_CanSM\_00425]**

[\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

<span id="page-25-5"></span>**[SWS\_CanSM\_00499]**

T\_STOP\_WAKEUP\_SOURCE.c

T\_START\_WAKEUP\_SOURCE.c

Rationale: Regular use case for the transition of the CanNm Network mode to the

dThe API request [CanSM\\_RequestComMode](#page-81-3) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-23-0)) with the parameter ComM\_Mode equal to COMM\_NO\_COMMUNICATION shall trigger the state machine with T\_NO\_COM\_MODE\_REQUEST, if the function parameter network matches the configuration parameter [CanSMComMNetworkHandleRef](#page-116-3)) (ref. to

*Remark: Depending on the ComM configuration, the ComM module will request* COMM\_SILENT\_COMMUNICATION *first and then* COMM\_NO\_COMMUNICATION *or*

dThe callback function [CanSM\\_ControllerBusOff](#page-91-5) (ref. to [\[SWS\\_CanSM\\_00064\]](#page-91-1)) shall trigger the state machine CANSM\_BSM for the CAN network with T\_BUS\_OFF, if one of its configured CAN controllers matches to the function parameter Control-

dThe guarding condition G\_FULL\_COM\_MODE\_REQUESTED of the CanSM\_BSM state machine shall evaluate, if the latest accepted communication mode request with [CanSM\\_RequestComMode](#page-81-3) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-23-0)) for the respective network handle of the state machine has been with the parameter ComM\_Mode equal

27 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

CanNm Prepare Bus-Sleep mode.

<span id="page-26-3"></span>**[SWS\_CanSM\_00426]**

[\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

<span id="page-26-1"></span>**7.2.9 Trigger: T\_BUS\_OFF**

<span id="page-26-5"></span>**[SWS\_CanSM\_00606]**

<span id="page-26-4"></span>**[SWS\_CanSM\_00427]**

to COMM\_FULL\_COMMUNICATION.c

<span id="page-26-0"></span>**7.2.8 Trigger: T\_NO\_COM\_MODE\_REQUEST**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

COMM\_NO\_COMMUNICATION *directly (*ComMNmVariant=LIGHT*)".*

*Upstream requirements:* [SRS\\_Can\\_01144,](#page-17-1) [SRS\\_Can\\_01146](#page-18-0)

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

lerId of the callback function [CanSM\\_ControllerBusOff](#page-91-5).c

<span id="page-26-2"></span>**7.2.10 Guarding condition: G\_FULL\_COM\_MODE\_REQUESTED**

<span id="page-27-0"></span>**7.2.11 Guarding condition: G\_SILENT\_COM\_MODE\_REQUESTED**

dThe guarding condition G\_SILENT\_COM\_MODE\_REQUESTED of the CanSM\_BSM state machine shall evaluate, if the latest accepted communication mode request with [CanSM\\_RequestComMode](#page-81-3) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-23-0)) for the respective network handle of the state machine has been with the parameter ComM\_Mode equal

dThe effect E\_PRE\_NOCOM of the CanSM\_BSM state machine shall call for the corresponding CAN network the API BswM\_CanSM\_CurrentState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters Network := [CanSMComMNetworkHan-](#page-116-3)

dThe effect E\_NOCOM of the CanSM\_BSM state machine shall change the internally stored network mode (ref. to [\[SWS\\_CanSM\\_00266\]](#page-22-0)) of the addressed CAN network

dIf a communication mode request for the network is present already (ref. to [\[SWS\\_CanSM\\_00635\]](#page-23-0)) and the stored communication mode request is COMM\_NO\_COMMUNICATION, then the effect E\_NOCOM of the CanSM\_BSM state machine shall call the API ComM\_BusSM\_ModeIndication (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters Channel := [CanSMComM-](#page-116-3)[NetworkHandleRef](#page-116-3) (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)) and ComMode :=

28 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[dleRef](#page-116-3) and CurrentState := CANSM\_BSWM\_NO\_COMMUNICATION.c

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

<span id="page-27-3"></span>**[SWS\_CanSM\_00429]**

to COMM\_SILENT\_COMMUNICATION.c

<span id="page-27-1"></span>**7.2.12 Effect: E\_PRE\_NOCOM**

<span id="page-27-5"></span>**[SWS\_CanSM\_00431]**

<span id="page-27-2"></span>**7.2.13 Effect: E\_NOCOM**

to COMM\_NO\_COMMUNICATION.c

COMM\_NO\_COMMUNICATION.c

<span id="page-27-4"></span>**[SWS\_CanSM\_00430]**

<span id="page-27-6"></span>**[SWS\_CanSM\_00651]**

<span id="page-28-0"></span>**7.2.14 Effect: E\_FULL\_COM**

*Upstream requirements:* [SRS\\_Can\\_01158](#page-19-1)

*Upstream requirements:* [SRS\\_Can\\_01158](#page-19-1)

CANIF\_TX\_OFFLINE\_ACTIVE.c

COMM\_FULL\_COMMUNICATION.c

CANSM\_BSWM\_FULL\_COMMUNICATION.c

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01158](#page-19-1)

dIf ECU passive is FALSE (ref. to [\[SWS\\_CanSM\\_00646\]](#page-76-1)), then the effect E\_FULL\_COM of the CanSM\_BSM state machine shall call at 1st place for each configured CAN controller of the CAN network the API CanIf\_SetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters ControllerId := [CanSMControl](#page-112-1)[lerId](#page-112-1) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) and PduModeRequest := CANIF\_ONLINE.c

dIf ECU passive is TRUE (ref. to [\[SWS\\_CanSM\\_00646\]](#page-76-1)), then the effect E\_FULL\_COM of the CanSM\_BSM state machine shall call at 1st place for each configured CAN controller of the CAN network the API CanIf\_SetPdu-Mode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters ControllerId := [CanSMControllerId](#page-112-1) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) and PduModeRequest :=

dAfter considering [\[SWS\\_CanSM\\_00539\]](#page-28-3) and [\[SWS\\_CanSM\\_00647\]](#page-28-4) in context of the effect E\_FULL\_COM of the CanSM\_BSM state machine, the CanSM module shall call the API ComM\_BusSM\_ModeIndication (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) for the corresponding CAN network with the parameters Channel := [CanSM-](#page-116-3)[ComMNetworkHandleRef](#page-116-3) (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)) and ComMode :=

dAfter considering [\[SWS\\_CanSM\\_00435\]](#page-28-2) in context of the effect E\_FULL\_COM of the CanSM\_BSM state machine, the CanSM module shall call the API BswM\_CanSM\_CurrentState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) for the corresponding CAN network with the parameters Network := CanSMComMNetworkHandleRef and CurrentState :=

29 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-28-3"></span>**[SWS\_CanSM\_00539]**

<span id="page-28-4"></span>**[SWS\_CanSM\_00647]**

<span id="page-28-2"></span>**[SWS\_CanSM\_00435]**

<span id="page-28-1"></span>**[SWS\_CanSM\_00540]**

<span id="page-29-0"></span>**7.2.15 Effect: E\_FULL\_TO\_SILENT\_COM**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

dThe effect E\_FULL\_TO\_SILENT\_COM of the CanSM\_BSM state machine shall call at

dThe effect E\_FULL\_TO\_SILENT\_COM of the CanSM\_BSM state machine shall call at

dThe effect E\_FULL\_TO\_SILENT\_COM of the CanSM\_BSM state machine shall call at 3th place for the corresponding CAN network the API ComM\_BusSM\_ModeIndication (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters Channel := [CanSMComMNetworkHandleRef](#page-116-3) (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)) and ComMode :=

dThe effect E\_BR\_END\_FULL\_COM of the CanSM\_BSM state machine shall be the same

30 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

nd place for each configured CAN controller of the CAN network the API CanIf\_- SetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters ControllerId := [CanSMControllerId](#page-112-1) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) and PduModeRequest :=

st place for the corresponding CAN network the API BswM\_CanSM\_CurrentState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters Network := CanSMComMNetworkHandleRef and CurrentState := CANSM\_BSWM\_SILENT\_COMMUNICATION.c

<span id="page-29-3"></span>**[SWS\_CanSM\_00434]**

<span id="page-29-5"></span>**[SWS\_CanSM\_00541]**

CANIF\_TX\_OFFLINE.c

<span id="page-29-4"></span>**[SWS\_CanSM\_00538]**

<span id="page-29-2"></span>**[SWS\_CanSM\_00432]**

as E\_FULL\_COM.c

COMM\_SILENT\_COMMUNICATION.c

<span id="page-29-1"></span>**7.2.16 Effect: E\_BR\_END\_FULL\_COM**

1

2

S\_TRCV\_NORMAL\_WAIT

[G\_TRCV\_NORMAL\_E\_OK]

S\_CC\_STOPPED\_WAIT

[G\_CC\_STOPPED\_E\_OK]

[G\_CC\_STARTED\_E\_OK]

S\_CC\_STARTED\_WAIT

<span id="page-30-0"></span>**7.2.17 Effect: E\_BR\_END\_SILENT\_COM**

same as E\_FULL\_TO\_SILENT\_COM.c

<span id="page-30-1"></span>**7.2.18 Effect: E\_SILENT\_TO\_FULL\_COM**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

<span id="page-30-2"></span>**7.2.19 Sub state machine CANSM\_BSM\_WUVALIDATION**

S\_TRCV\_NORMAL do / DO\_SET\_TRCV\_MODE\_NORMAL

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED

T\_TRCV\_NORMAL\_INDICATED

T\_CC\_STOPPED\_INDICATED

T\_CC\_STARTED\_INDICATED

S\_CC\_STARTED do / DO\_SET\_CC\_MODE\_STARTED

WAIT\_WUVALIDATION\_LEAVE

dThe effect E\_BR\_END\_SILENT\_COM of the CanSM\_BSM state machine shall be the

dThe effect E\_SILENT\_TO\_FULL\_COM of the CanSM\_BSM state machine shall be the

CANSM\_BSM\_WUVALIDATION

T\_TRCV\_NORMAL\_TIMEOUT

T\_CC\_STOPPED\_TIMEOUT

T\_CC\_STARTED\_TIMEOUT

T\_CC\_STARTED\_INDICATED

**Figure 7.2: CANSM\_BSM\_WUVALIDATION, sub state machine of CANSM\_BSM**

31 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_CC\_STOPPED\_INDICATED

T\_TRCV\_NORMAL\_INDICATED

<span id="page-30-3"></span>**[SWS\_CanSM\_00433]**

<span id="page-30-4"></span>**[SWS\_CanSM\_00550]**

same as E\_FULL\_COM.c

EntryPoint

**7.2.19.1 State operation to do in: S\_TRCV\_NORMAL**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

TransceiverMode equal to CANTRCV\_TRCVMODE\_NORMAL.c

**7.2.19.2 Guarding condition G\_TRCV\_NORMAL\_E\_OK**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.19.3 Trigger: T\_TRCV\_NORMAL\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

CAN network with T\_TRCV\_NORMAL\_INDICATED.c

dIf for the CAN network a CAN Transceiver is configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)), then as long the sub state machine CANSM\_BSM\_WUVALIDATION is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) the API request CanIf\_SetTrcvMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with

dThe guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_WUVALIDATION shall be passed, if the API call of [\[SWS\\_CanSM\\_00483\]](#page-54-1)

dIf CanSM module has got the CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to [\[SWS\\_CanSM\\_00399\]](#page-93-1)) for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) after the respective request (ref. to [\[SWS\\_CanSM\\_00623\]](#page-31-0)), this shall trigger the sub state machine machine CANSM\_BSM\_WUVALIDATION of the

32 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-31-0"></span>**[SWS\_CanSM\_00623]**

<span id="page-31-1"></span>**[SWS\_CanSM\_00624]**

has returned E\_OK.c

<span id="page-31-2"></span>**[SWS\_CanSM\_00625]**

**7.2.19.4 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

spective network with T\_TRCV\_NORMAL\_TIMEOUT.c

**7.2.19.5 State operation to do in: S\_CC\_STOPPED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.19.6 Guarding condition: G\_CC\_STOPPED\_OK**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.19.7 Trigger: T\_CC\_STOPPED\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for the supposed transceiver normal indication (ref. to [\[SWS\\_CanSM\\_00625\]](#page-31-2)), this condition shall trigger the sub state machine CANSM\_BSM\_WUVALIDATION of the re-

dAs long the sub state machine CANSM\_BSM\_WUVALIDATION is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3))

dThe guarding condition G\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_WUVALIDATION shall be passed, if all API calls of [\[SWS\\_CanSM\\_00627\]](#page-32-1)

dIf the CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to

33 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-32-0"></span>**[SWS\_CanSM\_00626]**

<span id="page-32-1"></span>**[SWS\_CanSM\_00627]**

<span id="page-32-2"></span>**[SWS\_CanSM\_00628]**

have returned E\_OK.c

<span id="page-32-3"></span>**[SWS\_CanSM\_00629]**

is different.c

[\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to stop the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00627\]](#page-32-1)), this shall trigger the sub state machine CANSM\_BSM\_WUVALIDATION of the CAN network with

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for all supposed controller stopped mode indications (ref. to [\[SWS\\_CanSM\\_00629\]](#page-32-3)), this condition shall trigger the sub state machine CANSM\_BSM\_WUVALIDATION of the

dAs long the sub state machine CANSM\_BSM\_WUVALIDATION is in the state S\_CC\_STARTED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_SetControllerMode with ControllerMode equal to CAN\_CS\_STARTED,

dThe guarding condition G\_CC\_STARTED\_OK of the sub state machine CANSM\_BSM\_WUVALIDATION shall be passed, if all API calls of [\[SWS\\_CanSM\\_00631\]](#page-33-1)

34 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3)) is different.c

T\_CC\_STOPPED\_INDICATED.c

<span id="page-33-0"></span>**[SWS\_CanSM\_00630]**

<span id="page-33-1"></span>**[SWS\_CanSM\_00631]**

<span id="page-33-2"></span>**[SWS\_CanSM\_00632]**

have returned E\_OK.c

**7.2.19.8 Trigger: T\_CC\_STOPPED\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

respective network with T\_CC\_STOPPED\_TIMEOUT.c

**7.2.19.9 State operation to do in: S\_CC\_STARTED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.19.10 Guarding condition: G\_CC\_STARTED\_E\_OK**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.19.11 Trigger: T\_CC\_STARTED\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.19.12 Trigger: T\_CC\_STARTED\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

respective network with T\_CC\_STARTED\_TIMEOUT.c

<span id="page-34-0"></span>**7.2.20 Sub state machine: CANSM\_BSM\_S\_PRE\_NOCOM**

dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to start the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00631\]](#page-33-1)), this shall trigger the sub state machine CANSM\_BSM\_WUVALIDATION of the CAN network with

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for all supposed controller started mode indications (ref. to[\[SWS\\_CanSM\\_00633\]](#page-34-1)), this condition shall trigger the sub state machine CANSM\_BSM\_WUVALIDATION of the

CANSM\_BSM\_S\_PRE\_NOCOM

[CANSM\_BSM\_G\_PN\_NOT\_SUPPORTED] [CANSM\_BSM\_G\_PN\_SUPPORTED]

EntryPoint

ExitPoint

**Figure 7.3: CANSM\_BSM\_S\_PRE\_NOCOM, sub state machine of CANSM\_BSM**

35 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

CANSM\_BSM\_DeinitPnNotSupported CANSM\_BSM\_DeinitPnSupported

<span id="page-34-1"></span>**[SWS\_CanSM\_00633]**

<span id="page-34-2"></span>**[SWS\_CanSM\_00634]**

T\_CC\_STARTED\_INDICATED.c

**7.2.20.1 Guarding condition: CANSM\_BSM\_G\_PN\_NOT\_SUPPORTED**

**7.2.20.2 Guarding condition: CANSM\_BSM\_G\_PN\_SUPPORTED**

reference [CanSMTransceiverId](#page-116-1) (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)).c

dThe guarding condition CANSM\_BSM\_G\_PN\_NOT\_SUPPORTED of the sub state machine CANSM\_BSM\_S\_PRE\_NO\_COM shall evaluate, if the configuration parameter CanTrcvPnEnabled (ref. to [\[11,](#page-10-13) ECUC\_CanTrcv\_00172]) is FALSE, which is available via the reference [CanSMTransceiverId](#page-116-1) (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) or if

dThe guarding condition CANSM\_BSM\_G\_PN\_SUPPORTED of the sub state machine CANSM\_BSM\_S\_PRE\_NO\_COM shall evaluate, if a [CanSMTransceiverId](#page-116-1) (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) is configured and if the configuration parameter CanTrcvPnEnabled (ref. to [\[11,](#page-10-13) ECUC\_CanTrcv\_00172]) is TRUE, which is available via the

36 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

no [CanSMTransceiverId](#page-116-1) is configured at all.c

<span id="page-35-0"></span>**[SWS\_CanSM\_00436]**

<span id="page-35-1"></span>**[SWS\_CanSM\_00437]**

**7.2.20.3 Sub state machine: CANSM\_BSM\_DeinitPnSupported**

S\_PN\_CLEAR\_WUF\_WAIT

T\_CLEAR\_WUF\_INDICATED

[G\_PN\_CLEAR\_WUF\_E\_OK]

S\_CC\_STOPPED

S\_TRCV\_STANDBY

[G\_TRCV\_STANDBY\_E\_OK] T\_TRCV\_STANDBY\_INDICATED

T\_TRCV\_NORMAL\_INDICATED

S\_TRCV\_NORMAL

[G\_TRCV\_NORMAL\_E\_OK] T\_TRCV\_NORMAL\_INDICATED

S\_CC\_SLEEP do / DO\_SET\_CC\_MODE\_SLEEP

S\_CHECK\_WFLAG\_IN\_CC\_SLEEP

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

S\_CHECK\_WUF\_IN\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

T\_TRCV\_STANDBY\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

do / DO\_CHECK\_WFLAG

T\_CC\_SLEEP\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STOPPED\_E\_OK]

S\_TRCV\_STANDBY\_WAIT

S\_CC\_SLEEP\_WAIT

S\_TRCV\_NORMAL\_WAIT

do / DO\_CHECK\_WFLAG

**Figure 7.4: CANSM\_BSM\_DeinitPnSupported, sub state machine of**

37 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

S\_CHECK\_WUF\_IN\_NOT\_CC\_SLEEP\_WAIT

[G\_CHECK\_WFLAG\_E\_OK]

S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT

[G\_CC\_SLEEP\_E\_OK] T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_INDICATED

T\_CHECK\_WFLAG\_TIMEOUT

T\_TRCV\_STANDBY\_TIMOUT

T\_TRCV\_NORMAL\_TIMEOUT

T\_CC\_STOPPED\_TIMEOUT

Junction

do / DO\_CLEAR\_TRCV\_WUF

T\_CLEAR\_WUF\_INDICATED

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

do / DO\_SET\_TRCV\_MODE\_STANDBY

do / DO\_SET\_TRCV\_MODE\_NORMAL

ExitPoint

**CANSM\_BSM\_S\_PRE\_NOCOM**

CANSM\_BSM\_DeinitPnSupported CANSM\_BSM\_DeinitPnSupportedProceed

S\_PN\_CLEAR\_WUF

T\_CLEAR\_WUF\_TIMEOUT

**7.2.20.3.1 State operation to do in: S\_PN\_CLEAR\_WUF**

**7.2.20.3.2 Guarding condition: G\_PN\_CLEAR\_WUF\_E\_OK**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.3.3 Trigger: T\_CLEAR\_WUF\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) of the CAN network.c

**7.2.20.3.4 Trigger: T\_CLEAR\_WUF\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

[\[SWS\\_CanSM\\_00438\]](#page-37-0) has returned E\_OK.c

dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_PN\_CLEAR\_WUF, the CanSM module operate the do action DO\_CLEAR\_TRCV\_WUF and therefore repeat the API request CanIf\_ClearTrcvWufFlag and use the con-

dThe guarding condition G\_PN\_CLEAR\_WUF\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported shall be passed, if the API call of

dThe callback function [CanSM\\_ClearTrcvWufFlagIndication](#page-95-4) (ref. to [\[SWS\\_CanSM\\_00413\]](#page-95-1)) shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the CAN network with T\_CLEAR\_WUF\_INDICATED, if the function parameter Transceiver of [CanSM\\_-](#page-95-4) [ClearTrcvWufFlagIndication](#page-95-4) matches to the configured CAN Transceiver (ref.

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for the callback function [CanSM\\_ClearTrcvWufFlagIndication](#page-95-4) (ref. to [\[SWS\\_CanSM\\_00440\]](#page-37-2)), this condition shall trigger the sub state ma-

38 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

figured Transceiver (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) as API function parameter.c

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

<span id="page-37-0"></span>**[SWS\_CanSM\_00438]**

<span id="page-37-1"></span>**[SWS\_CanSM\_00439]**

<span id="page-37-2"></span>**[SWS\_CanSM\_00440]**

<span id="page-37-3"></span>**[SWS\_CanSM\_00443]**

chine CANSM\_BSM\_DeinitPnSupported of the respective network with

dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_Set-ControllerMode with ControllerMode equal to CAN\_CS\_STOPPED, if the current

dThe guarding condition G\_CC\_STOPPED\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported shall be passed, if all API calls of

dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to stop the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00442\]](#page-38-1)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the CAN network with

39 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_CLEAR\_WUF\_TIMEOUT.c

<span id="page-38-0"></span>**[SWS\_CanSM\_00441]**

<span id="page-38-1"></span>**[SWS\_CanSM\_00442]**

<span id="page-38-2"></span>**[SWS\_CanSM\_00444]**

T\_CC\_STOPPED\_INDICATED.c

**7.2.20.3.5 State operation to do in: S\_CC\_STOPPED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3)) is different.c

**7.2.20.3.6 Guarding condition: G\_CC\_STOPPED\_E\_OK**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.3.7 Trigger: T\_CC\_STOPPED\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

[\[SWS\\_CanSM\\_00441\]](#page-38-0) have returned E\_OK.c

**7.2.20.3.8 Trigger: T\_CC\_STOPPED\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

of the respective network with T\_CC\_STOPPED\_TIMEOUT.c

**7.2.20.3.9 State operation to do in: S\_TRCV\_NORMAL**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.3.10 Guarding condition: G\_TRCV\_NORMAL\_E\_OK**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.3.11 Trigger: T\_TRCV\_NORMAL\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

[\[SWS\\_CanSM\\_00446\]](#page-39-1) has returned E\_OK.c

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for all supposed controller stopped mode indications (ref. to [\[SWS\\_CanSM\\_00444\]](#page-38-2)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported

dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) the API request CanIf\_SetTrcvMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with TransceiverMode equal

dThe guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported shall be passed, if the API call of

dIf CanSM module has got the CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to [\[SWS\\_CanSM\\_00399\]](#page-93-1)) for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) after the respective request (ref. to [\[SWS\\_CanSM\\_00446\]](#page-39-1)),

40 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-39-0"></span>**[SWS\_CanSM\_00445]**

<span id="page-39-1"></span>**[SWS\_CanSM\_00446]**

<span id="page-39-2"></span>**[SWS\_CanSM\_00447]**

<span id="page-39-3"></span>**[SWS\_CanSM\_00448]**

to CANTRCV\_TRCVMODE\_NORMAL.c

this shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for the supposed transceiver normal indication (ref. to [\[SWS\\_CanSM\\_00448\]](#page-39-3)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of

dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_TRCV\_STANDBY, the CanSM module shall operate the do action DO\_SET\_TRCV\_STANDBY and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) the API request CanIf\_- SetTrcvMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with TransceiverMode equal to

dThe guarding condition G\_TRCV\_STANDBY\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported shall be passed, if the API call of

41 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

CAN network with T\_TRCV\_NORMAL\_INDICATED.c

**7.2.20.3.12 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

the respective network with T\_TRCV\_NORMAL\_TIMEOUT.c

**7.2.20.3.13 State operation to do in: S\_TRCV\_STANDBY**

**7.2.20.3.14 Guarding condition: G\_TRCV\_STANDBY\_E\_OK**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

[\[SWS\\_CanSM\\_00450\]](#page-40-1) has returned E\_OK.c

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

<span id="page-40-0"></span>**[SWS\_CanSM\_00449]**

<span id="page-40-1"></span>**[SWS\_CanSM\_00450]**

<span id="page-40-2"></span>**[SWS\_CanSM\_00451]**

CANTRCV\_TRCVMODE\_STANDBY.c

**7.2.20.3.15 Trigger: T\_TRCV\_STANDBY\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.3.16 Trigger: T\_TRCV\_STANDBY\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

the respective network with T\_TRCV\_STANDBY\_TIMEOUT.c

**7.2.20.3.17 State operation to do in: S\_CC\_SLEEP**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

dIf the CanSM module has got the CANTRCV\_TRCVMODE\_STANDBY mode indication (ref. to [\[SWS\\_CanSM\\_00399\]](#page-93-1)) for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) after the respective request (ref. to [\[SWS\\_CanSM\\_00450\]](#page-40-1)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the CAN network with

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for the supposed transceiver standby indication (ref. to [\[SWS\\_CanSM\\_00452\]](#page-41-0)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of

dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_CC\_SLEEP, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_SLEEP and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with ControllerMode equal to CAN\_CS\_SLEEP, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3)) is

42 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-41-0"></span>**[SWS\_CanSM\_00452]**

<span id="page-41-2"></span>**[SWS\_CanSM\_00454]**

<span id="page-41-1"></span>**[SWS\_CanSM\_00453]**

different.c

T\_TRCV\_STANDBY\_INDICATED.c

**7.2.20.3.18 Guarding condition: G\_CC\_SLEEP\_E\_OK**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

[\[SWS\\_CanSM\\_00453\]](#page-41-1) have returned E\_OK.c

**7.2.20.3.19 Trigger: T\_CC\_SLEEP\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.3.20 Trigger: CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

CANSM\_BSM\_T\_CC\_SLEEP\_TIMEOUT.c

dThe guarding condition G\_CC\_SLEEP\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported shall be passed, if all API calls of

dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to set the CAN controllers of the CAN network to sleep mode (ref. to [\[SWS\\_CanSM\\_00453\]](#page-41-1)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the CAN network with

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for all supposed controller sleep mode indications (ref. to [\[SWS\\_CanSM\\_00456\]](#page-42-1)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported (ref. to Figure 7-4Figure 7-4) of the respective network with

**7.2.20.3.21 State operation to do in: S\_CHECK\_WFLAG\_IN\_CC\_SLEEP**

dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_CHECK\_WFLAG\_IN\_CC\_SLEEP, the CanSM module operate the do action

43 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-42-0"></span>**[SWS\_CanSM\_00455]**

<span id="page-42-1"></span>**[SWS\_CanSM\_00456]**

T\_CC\_SLEEP\_INDICATED.c

<span id="page-42-2"></span>**[SWS\_CanSM\_00457]**

<span id="page-42-3"></span>**[SWS\_CanSM\_00458]**

DO\_CHECK\_WFLAG and therefore repeat the API request CanIf\_CheckTrcvWake-Flag (ref. [\[SWS\\_CanSM\\_91002\]](#page-100-0)) and use the configured CAN Transceiver of the

dThe guarding condition G\_CHECK\_WFLAG\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnSupported shall be passed, if the API call of

dThe callback function [CanSM\\_CheckTransceiverWakeFlagIndica](#page-96-4)[tion](#page-96-4) (ref. to [\[SWS\\_CanSM\\_00416\]](#page-96-1)) shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the CAN network with T\_CHECK\_WFLAG\_INDICATED, if the function parameter Transceiver of CanSM\_CheckTransceiverWakeFlagIndication matches to the configured

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for the callback function [CanSM\\_CheckTransceiverWakeFlagIndication](#page-96-4) (ref. to [\[SWS\\_CanSM\\_00460\]](#page-43-1)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnSupported of the respective network with

44 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

related Network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) as Transceiver parameter.c

**7.2.20.3.22 Guarding condition: G\_CHECK\_WFLAG\_E\_OK**

[\[SWS\\_CanSM\\_00458\]](#page-42-3) or [\[SWS\\_CanSM\\_00462\]](#page-44-0) has returned E\_OK.c

CAN Transceiver (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) of the CAN network.c

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.3.23 Trigger: T\_CHECK\_WFLAG\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.3.24 Trigger: T\_CHECK\_WFLAG\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

<span id="page-43-0"></span>**[SWS\_CanSM\_00459]**

<span id="page-43-1"></span>**[SWS\_CanSM\_00460]**

<span id="page-43-2"></span>**[SWS\_CanSM\_00461]**

T\_CHECK\_WFLAG\_TIMEOUT.c

**7.2.20.3.25 State operation to do in: S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP**

dAs long the sub state machine CANSM\_BSM\_DeinitPnSupported is in the state S\_CHECK\_WFLAG\_IN\_NOT\_CC\_SLEEP, the CanSM module operate the do action DO\_CHECK\_WFLAG and therefore repeat the API request CanIf\_CheckTrcvWake-Flag (ref. [\[SWS\\_CanSM\\_91002\]](#page-100-0)) and use the configured CAN Transceiver of the

45 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

related Network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) as Transceiver parameter.c

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

<span id="page-44-0"></span>**[SWS\_CanSM\_00462]**

**7.2.20.4 Sub state machine: CANSM\_BSM\_DeinitPnNotSupported**

do / DO\_SET\_CC\_MODE\_SLEEP

do / DO\_SET\_TRCV\_MODE\_NORMAL

do / DO\_SET\_TRCV\_MODE\_STANDBY

T\_TRCV\_STANDBY\_INDICATED

ExitPoint

**CANSM\_BSM\_S\_PRE\_NOCOM**

do / DO\_SET\_CC\_MODE\_STOPPED

T\_CC\_STOPPED\_INDICATED

T\_CC\_SLEEP\_INDICATED

T\_TRCV\_NORMAL\_INDICATED

CANSM\_BSM\_DeinitPnNotSupported

S\_CC\_SLEEP

[G\_CC\_SLEEP\_E\_OK]

S\_TRCV\_NORMAL

[G\_TRCV\_NORMAL\_E\_OK]

S\_TRCV\_STANDBY

[G\_TRCV\_STANDBY\_E\_OK]

**Figure 7.5: CANSM\_BSM\_DeinitPnNotSupported, sub state machine of**

46 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_TRCV\_STANDBY\_INDICATED

CANSM\_BSM\_DeinitPnNotSupportedProceed

[CANSM\_BSM\_G\_CC\_STOPPED\_E\_OK]

S\_CC\_STOPPED

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_TIMEOUT

T\_CC\_STOPPED\_INDICATED

S\_CC\_SLEEP\_WAIT

T\_CC\_SLEEP\_INDICATED

T\_TRCV\_NORMAL\_INDICATED

T\_CC\_SLEEP\_TIMEOUT

S\_TRCV\_NORMAL\_WAIT

T\_TRCV\_NORMAL\_TIMEOUT

S\_TRCV\_STANDBY\_WAIT

CANSM\_BSM\_T\_TRCV\_STANDBY\_TIMOUT

**7.2.20.4.1 State operation to do in: S\_CC\_STOPPED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.4.3 Trigger: T\_CC\_STOPPED\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

[\[SWS\\_CanSM\\_00464\]](#page-46-0) have returned E\_OK.c

dAs long the sub state machine CANSM\_BSM\_DeinitPnNotSupported is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3))

dThe guarding condition CANSM\_BSM\_\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported shall be passed, if all API calls of

dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to stop the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00464\]](#page-46-0)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the CAN network with

47 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**7.2.20.4.2 Guarding condition: CANSM\_BSM\_G\_CC\_STOPPED\_OK**

<span id="page-46-0"></span>**[SWS\_CanSM\_00464]**

<span id="page-46-1"></span>**[SWS\_CanSM\_00465]**

<span id="page-46-2"></span>**[SWS\_CanSM\_00466]**

T\_CC\_STOPPED\_INDICATED.c

is different.c

**7.2.20.4.4 Trigger: T\_CC\_STOPPED\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.4.5 State operation to do in: S\_CC\_SLEEP**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.4.6 Guarding condition: G\_CC\_SLEEP\_E\_OK**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

[\[SWS\\_CanSM\\_00468\]](#page-47-1) have returned E\_OK.c

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for all supposed controller stopped mode indications (ref. to [\[SWS\\_CanSM\\_00466\]](#page-46-2)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the respective network with

dAs long the sub state machine CANSM\_BSM\_DeinitPnNotSupported is in the state S\_CC\_SLEEP, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_SLEEP and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with ControllerMode equal to CAN\_CS\_SLEEP, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3)) is

dThe guarding condition G\_CC\_SLEEP\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported shall be passed, if all API calls of

48 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-47-0"></span>**[SWS\_CanSM\_00467]**

T\_CC\_STOPPED\_TIMEOUT.c

<span id="page-47-1"></span>**[SWS\_CanSM\_00468]**

<span id="page-47-2"></span>**[SWS\_CanSM\_00469]**

different.c

**7.2.20.4.7 Trigger: T\_CC\_SLEEP\_INDICATED**

**7.2.20.4.8 Trigger: T\_CC\_SLEEP\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

of the respective network with T\_CC\_SLEEP\_TIMEOUT.c

**7.2.20.4.9 State operation to do in: S\_TRCV\_NORMAL**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to set the CAN controllers of the CAN network to sleep mode (ref. to [\[SWS\\_CanSM\\_00468\]](#page-47-1)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the CAN network with

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for all supposed controller sleep mode indications (ref. to [\[SWS\\_CanSM\\_00470\]](#page-48-0)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported

dIf for the CAN network a CAN Transceiver is configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)), then as long the sub state machine CANSM\_BSM\_DeinitPnNotSupported is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) the API request CanIf\_SetTrcv-Mode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with TransceiverMode equal to

49 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-48-0"></span>**[SWS\_CanSM\_00470]**

T\_CC\_SLEEP\_INDICATED.c

<span id="page-48-1"></span>**[SWS\_CanSM\_00471]**

<span id="page-48-2"></span>**[SWS\_CanSM\_00472]**

CANTRCV\_TRCVMODE\_NORMAL.c

**7.2.20.4.10 Guarding condition: G\_TRCV\_NORMAL\_E\_OK**

dThe guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported shall be passed, if the API call of

dIf CanSM module has got the CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to [\[SWS\\_CanSM\\_00399\]](#page-93-1)) for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) after the respective request (ref. to [\[SWS\\_CanSM\\_00472\]](#page-48-2)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the

dIf no CAN Transceiver is configured for the CAN network, then this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the CAN network in the

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for the supposed transceiver normal indication (ref. to [\[SWS\\_CanSM\\_00474\]](#page-49-1)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported

50 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.4.11 Trigger: T\_TRCV\_NORMAL\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

CAN network with T\_TRCV\_NORMAL\_INDICATED.c

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.4.12 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

of the respective network with T\_TRCV\_NORMAL\_TIMEOUT.c

state S\_TRCV\_NORMAL with T\_TRCV\_NORMAL\_INDICATED.c

[\[SWS\\_CanSM\\_00472\]](#page-48-2) has returned E\_OK.c

<span id="page-49-0"></span>**[SWS\_CanSM\_00473]**

<span id="page-49-1"></span>**[SWS\_CanSM\_00474]**

<span id="page-49-3"></span>**[SWS\_CanSM\_00556]**

<span id="page-49-2"></span>**[SWS\_CanSM\_00475]**

**7.2.20.4.13 State operation to do in: S\_TRCV\_STANDBY**

**7.2.20.4.14 Guarding condition: G\_TRCV\_STANDBY\_E\_OK**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

**7.2.20.4.15 Trigger: T\_TRCV\_STANDBY\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

[\[SWS\\_CanSM\\_00476\]](#page-50-0) has returned E\_OK.c

dIf for the CAN network a CAN Transceiver is configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)), then as long the sub state machine CANSM\_BSM\_DeinitPnNotSupported is in the state S\_TRCV\_STANDBY, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_STANDBY and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) the API request CanIf\_SetTrcv-Mode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with TransceiverMode equal to

dThe guarding condition G\_TRCV\_STANDBY\_E\_OK of the sub state machine CANSM\_BSM\_DeinitPnNotSupported shall be passed, if the API call of

dIf CanSM module has got the CANTRCV\_TRCVMODE\_STANDBY mode indication (ref. to [\[SWS\\_CanSM\\_00399\]](#page-93-1)) for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) after the respective request (ref. to [\[SWS\\_CanSM\\_00476\]](#page-50-0)), this shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported of the CAN network with

dIf no CAN Transceiver is configured for the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)), then this shall trigger the sub state machine

51 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

<span id="page-50-0"></span>**[SWS\_CanSM\_00476]**

<span id="page-50-1"></span>**[SWS\_CanSM\_00477]**

<span id="page-50-2"></span>**[SWS\_CanSM\_00478]**

<span id="page-50-3"></span>**[SWS\_CanSM\_00557]**

T\_TRCV\_STANDBY\_INDICATED.c

CANTRCV\_TRCVMODE\_STANDBY.c

CANSM\_BSM\_DeinitPnNotSupported of the CAN network in the state

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for the supposed transceiver standby indication (ref. to [\[SWS\\_CanSM\\_00478\]](#page-50-2)), this condition shall trigger the sub state machine CANSM\_BSM\_DeinitPnNotSupported

CANSM\_BSM\_S\_SILENTCOM\_BOR

**Figure 7.6: CANSM\_BSM\_S\_SILENTCOM\_BOR, sub state machine of CANSM\_BSM**

52 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

S\_RESTART\_CC

[G\_RESTART\_CC\_E\_OK]

CANSM\_BSM\_S\_RESTART\_CC\_WAIT

T\_RESTART\_CC\_TIMEOUT

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

of the respective network with CANSM\_BSM\_T\_TRCV\_STANDBY\_TIMEOUT.c

<span id="page-51-0"></span>**7.2.21 Sub state machine: CANSM\_BSM\_S\_SILENTCOM\_BOR**

do / DO\_SET\_CC\_MODE\_STARTED

ExitPoint

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

S\_TRCV\_STANDBY with T\_TRCV\_STANDBY\_INDICATED.c

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

<span id="page-51-1"></span>**[SWS\_CanSM\_00479]**

EntryPoint

/E\_BUS\_OFF

**7.2.20.4.16 Trigger: CANSM\_BSM\_T\_TRCV\_STANDBY\_TIMEOUT**

**7.2.21.1 Effect: E\_BUS\_OFF**

*Upstream requirements:* [SRS\\_BSW\\_00422](#page-15-1)

**7.2.21.2 State operation: S\_RESTART\_CC**

[01146](#page-18-0)

[01146](#page-18-0)

[\[SWS\\_CanSM\\_00604\]](#page-52-2) have returned E\_OK.c

dThe effect E\_BUS\_OFF of the sub state machine CANSM\_BSM\_S\_FULLCOM CANSM\_BSM\_S\_SILENTCOM\_BOR shall invocate Dem\_SetEventStatus (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters EventId := [CANSM\\_E\\_BUS\\_OFF](#page-117-0) (ref. to [\[ECUC\\_CanSM\\_00070\]](#page-117-1)) and EventStatus := DEM\_EVENT\_STATUS\_PRE\_FAILED.c

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01144,](#page-17-1) [SRS\\_Can\\_-](#page-18-0)

dAs long the sub state machine CANSM\_BSM\_S\_SILENTCOM\_BOR is in the state S\_RESTART\_CC, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3))

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01144,](#page-17-1) [SRS\\_Can\\_-](#page-18-0)

dThe guarding condition G\_RESTART\_CC\_OK of the sub state machine CANSM\_BSM\_S\_SILENTCOM\_BOR shall be passed, if all API calls of

53 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-52-0"></span>**[SWS\_CanSM\_00605]**

<span id="page-52-2"></span>**[SWS\_CanSM\_00604]**

**7.2.21.3 G\_RESTART\_CC\_E\_OK**

<span id="page-52-1"></span>**[SWS\_CanSM\_00603]**

is different.c

**7.2.21.4 Trigger: T\_RESTART\_CC\_INDICATED**

[01146](#page-18-0)

[01146](#page-18-0)

the respective network with T\_RESTART\_CC\_TIMEOUT.c

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01144,](#page-17-1) [SRS\\_Can\\_-](#page-18-0)

dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to start the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00604\]](#page-52-2)), this shall trigger the sub state CANSM\_BSM\_S\_SILENTCOM\_BOR of the CAN network with

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01144,](#page-17-1) [SRS\\_Can\\_-](#page-18-0)

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for all supposed controller started mode indications (ref. to [\[SWS\\_CanSM\\_00600\]](#page-53-0)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_SILENTCOM\_BOR of

The effect E\_TX\_OFF shall do nothing (default PDU mode after restart of CAN con-

54 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-53-0"></span>**[SWS\_CanSM\_00600]**

T\_RESTART\_CC\_INDICATED.c

<span id="page-53-1"></span>**[SWS\_CanSM\_00602]**

**7.2.21.6 Effect: E\_TX\_OFF**

troller is already TX OFF, ref. to CanIf SWS).

**7.2.21.5 T\_RESTART\_CC\_TIMEOUT**

S\_TRCV\_NORMAL\_WAIT

[G\_TRCV\_NORMAL\_E\_OK]

T\_TRCV\_NORMAL\_TIMEOUT

T\_TRCV\_NORMAL\_INDICATED

S\_CC\_STOPPED\_WAIT

[G\_CC\_STOPPED\_E\_OK]

S\_CC\_STARTED\_WAIT

[G\_CC\_STARTED\_E\_OK]

T\_CC\_STARTED\_INDICATED

T\_CC\_STARTED\_TIMEOUT

ExitPoint To FULLCOM

<span id="page-54-0"></span>**7.2.22 Sub state machine: CANSM\_BSM\_S\_PRE\_FULLCOM**

S\_TRCV\_NORMAL do / DO\_SET\_TRCV\_MODE\_NORMAL

T\_TRCV\_NORMAL\_INDICATED

EntryPoint

<span id="page-54-1"></span>**[SWS\_CanSM\_00483]**

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED

S\_CC\_STARTED do / DO\_SET\_CC\_MODE\_STARTED

**7.2.22.1 State operation to do in: S\_TRCV\_NORMAL**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

TransceiverMode equal to CANTRCV\_TRCVMODE\_NORMAL.c

CANSM\_BSM\_S\_PRE\_FULLCOM

T\_CC\_STOPPED\_INDICATED T\_CC\_STOPPED\_TIMEOUT

T\_CC\_STOPPED\_INDICATED

T\_CC\_STARTED\_INDICATED

**Figure 7.7: CANSM\_BSM\_S\_PRE\_FULLCOM, sub state machine of CANSM\_BSM**

dIf for the CAN network a CAN Transceiver is configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)), then as long the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM is in the state S\_TRCV\_NORMAL, the CanSM module shall operate the do action DO\_SET\_TRCV\_MODE\_NORMAL and therefore repeat for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) the API request CanIf\_SetTrcvMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with

55 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**7.2.22.2 Guarding condition: G\_TRCV\_NORMAL\_E\_OK**

dThe guarding condition G\_TRCV\_NORMAL\_E\_OK of the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM shall be passed, if the API call of

dIf CanSM module has got the CANTRCV\_TRCVMODE\_NORMAL mode indication (ref. to [\[SWS\\_CanSM\\_00399\]](#page-93-1)) for the configured CAN Transceiver of the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) after the respective request (ref. to [\[SWS\\_CanSM\\_00483\]](#page-54-1)), this shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the CAN

dIf no CAN Transceiver is configured for the CAN network (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)), then this shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the CAN network in the state S\_TRCV\_NORMAL with

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for the supposed transceiver normal indication (ref. to [\[SWS\\_CanSM\\_00485\]](#page-55-1)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the re-

56 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**7.2.22.3 Trigger: T\_TRCV\_NORMAL\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**7.2.22.4 Trigger: T\_TRCV\_NORMAL\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

spective network with T\_TRCV\_NORMAL\_TIMEOUT.c

network with T\_TRCV\_NORMAL\_INDICATED.c

[\[SWS\\_CanSM\\_00483\]](#page-54-1) has returned E\_OK.c

<span id="page-55-0"></span>**[SWS\_CanSM\_00484]**

<span id="page-55-1"></span>**[SWS\_CanSM\_00485]**

<span id="page-55-3"></span>**[SWS\_CanSM\_00558]**

<span id="page-55-2"></span>**[SWS\_CanSM\_00486]**

T\_TRCV\_NORMAL\_INDICATED.c

**7.2.22.5 State operation to do in: S\_CC\_STOPPED**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**7.2.22.6 Guarding condition: G\_CC\_STOPPED\_OK**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

[\[SWS\\_CanSM\\_00487\]](#page-56-0) have returned E\_OK.c

**7.2.22.7 Trigger: T\_CC\_STOPPED\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

dAs long the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3))

dThe guarding condition G\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM shall be passed, if all API calls of

dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to stop the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00487\]](#page-56-0)), this shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the CAN network with

57 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-56-0"></span>**[SWS\_CanSM\_00487]**

<span id="page-56-1"></span>**[SWS\_CanSM\_00488]**

<span id="page-56-2"></span>**[SWS\_CanSM\_00489]**

T\_CC\_STOPPED\_INDICATED.c

is different.c

**7.2.22.8 Trigger: T\_CC\_STOPPED\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

respective network with T\_CC\_STOPPED\_TIMEOUT.c

**7.2.22.9 State operation to do in: S\_CC\_STARTED**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**7.2.22.10 Guarding condition: G\_CC\_STARTED\_OK**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

[\[SWS\\_CanSM\\_00491\]](#page-57-1) have returned E\_OK.c

**7.2.22.11 Trigger: T\_CC\_STARTED\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for all supposed controller stopped mode indications (ref. to [\[SWS\\_CanSM\\_00489\]](#page-56-2)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the

dAs long the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM is in the state S\_CC\_STARTED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3))

dThe guarding condition G\_CC\_STARTED\_OK of the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM shall be passed, if all API calls of

dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to

58 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-57-0"></span>**[SWS\_CanSM\_00490]**

<span id="page-57-1"></span>**[SWS\_CanSM\_00491]**

<span id="page-57-2"></span>**[SWS\_CanSM\_00492]**

<span id="page-57-3"></span>**[SWS\_CanSM\_00493]**

is different.c

[\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to start the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00491\]](#page-57-1)), this shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the CAN network with

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for all supposed controller started mode indications (ref. to [\[SWS\\_CanSM\\_00493\]](#page-57-3)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_PRE\_FULLCOM of the

59 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

T\_CC\_STARTED\_INDICATED.c

<span id="page-58-0"></span>**[SWS\_CanSM\_00494]**

**7.2.22.12 Trigger: T\_CC\_STARTED\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

respective network with T\_CC\_STARTED\_TIMEOUT.c

S\_NO\_BUS\_OFF

T\_BUS\_OFF /E\_BUS\_OFF

[G\_BUS\_OFF\_PASSIVE] /E\_BUS\_OFF\_PASSIVE

T\_TX\_TIMEOUT\_EXCEPTION

<span id="page-59-0"></span>**7.2.23 Sub state machine CANSM\_BSM\_S\_FULLCOM**

S\_BUS\_OFF\_CHECK

T\_BUS\_OFF /E\_BUS\_OFF

S\_RESTART\_CC

do / DO\_SET\_CC\_MODE\_STARTED

<span id="page-59-1"></span>**[SWS\_CanSM\_00496]**

[\[ECUC\\_CanSM\\_00130\]](#page-114-0)).c

T\_RESTART\_CC\_TIMEOUT

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

CANSM\_BSM\_S\_RESTART\_CC\_WAIT

[G\_RESTART\_CC\_E\_OK]

**7.2.23.1 Guarding condition: G\_BUS\_OFF\_PASSIVE**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

T\_RESTART\_CC\_INDICATED /E\_TX\_OFF

S\_TX\_OFF

[G\_TX\_ON] /E\_TX\_ON

CANSM\_BSM\_S\_FULLCOM

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION

ExitPoint TxTimeout

**Figure 7.8: CANSM\_BSM\_S\_FULLCOM, sub state machine of CANSM\_BSM**

dThe guarding condition G\_BUS\_OFF\_PASSIVE of the sub state machine CANSM\_BSM\_S\_FULLCOM shall be passed, if CANSM\_BOR\_TX\_CONFIRMATION\_POLLING is disabled (ref. to [\[ECUC\\_CanSM\\_00339\]](#page-115-0)) and the time duration since the effect E\_TX\_ON is greater or equal the configuration parameter CANSM\_BOR\_TIME\_TX\_ENSURED (ref. to

60 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

AUTOSAR CP R24-11

EntryPoint

T\_CHANGE\_BR\_REQUEST /E\_CHANGE\_BR\_BSWM\_MODE

> ExitPoint CHANGE\_BR

<span id="page-60-1"></span>**[SWS\_CanSM\_00497]**

<span id="page-60-0"></span>**[SWS\_CanSM\_00498]**

<span id="page-60-2"></span>**[SWS\_CanSM\_00507]**

<span id="page-60-3"></span>**[SWS\_CanSM\_00528]**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**7.2.23.2 Effect: E\_BUS\_OFF\_PASSIVE**

*Upstream requirements:* [SRS\\_BSW\\_00422](#page-15-1)

EventStatus := DEM\_EVENT\_STATUS\_PASSED.c

**7.2.23.3 Trigger: T\_CHANGE\_BR\_REQUEST**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**7.2.23.4 Effect: E\_CHANGE\_BR\_BSWM\_MODE**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

dThe guarding condition G\_BUS\_OFF\_PASSIVE of the sub state machine CANSM\_BSM\_S\_FULLCOM shall be passed, if CANSM\_BOR\_TX\_CONFIRMATION\_POLLING is enabled (ref. to [\[ECUC\\_CanSM\\_00339\]](#page-115-0)) and the API CanIf\_GetTxConfirmationState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) returns CANIF\_TX\_RX\_NOTIFICATION for all configured

dThe effect E\_BUS\_OFF\_PASSIVE of the sub state machine CANSM\_BSM\_S\_FULLCOM shall invocate Dem\_SetEventStatus (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters EventId := [CANSM\\_E\\_BUS\\_OFF](#page-117-0) (ref. to [\[ECUC\\_CanSM\\_00070\]](#page-117-1)) and

dIf no condition is present to deny the CanSM\_SetBaudrate request (ref. to [\[SWS\\_CanSM\\_00503\]](#page-89-1)), this shall trigger the state machine CANSM\_BSM\_S\_FULLCOM and respectively the parent state machine CanSM\_BSM with T\_CHANGE\_BR\_REQUEST (causes either a direct baud rate change if possible via CanIf\_SetBaudrate (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3))) or the start of the required asynchronous process to do thatc

dThe effect E\_CHANGE\_BR\_BSWM\_MODE of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call for the corresponding CAN network the API BswM\_CanSM\_CurrentState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the pa-

61 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)).c

rameters Network := CanSMComMNetworkHandleRef and CurrentState :=

dThe callback function [CanSM\\_ControllerBusOff](#page-91-5) (ref. to [\[SWS\\_CanSM\\_00064\]](#page-91-1)) shall trigger the sub state machine CANSM\_BSM\_S\_FULLCOM for the CAN network with T\_BUS\_OFF, if one of its configured CAN controllers matches to the function parameter

dIf more than one CAN controller belongs to one CAN network and for one of its controllers a bus-off is indicated with [CanSM\\_ControllerBusOff](#page-91-5), then the CanSM shall stop in context of the effect E\_BUS\_OFF the other CAN contoller(s) of the CAN network,

dThe effect E\_BUS\_OFF of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call at 1st place for the corresponding CAN network the API BswM\_CanSM\_CurrentState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters Network := CanSMComMNet-

dThe effect E\_BUS\_OFF of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call at 2nd place for the corresponding CAN network the API ComM\_BusSM\_ModeIndication (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters Channel := [CanSMComMNetworkHandleRef](#page-116-3) (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)) and ComMode :=

62 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

ControllerId of the callback function [CanSM\\_ControllerBusOff](#page-91-5).c

CANSM\_BSWM\_CHANGE\_BAUDRATE.c

**7.2.23.5 Trigger: T\_BUS\_OFF**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

workHandleRef and CurrentState := CANSM\_BSWM\_BUS\_OFF.c

<span id="page-61-0"></span>**[SWS\_CanSM\_00500]**

<span id="page-61-3"></span>**[SWS\_CanSM\_00653]**

**7.2.23.6 Effect: E\_BUS\_OFF**

<span id="page-61-1"></span>**[SWS\_CanSM\_00508]**

<span id="page-61-2"></span>**[SWS\_CanSM\_00521]**

COMM\_SILENT\_COMMUNICATION.c

too.c

<span id="page-62-0"></span>**[SWS\_CanSM\_00522]**

<span id="page-62-1"></span>**[SWS\_CanSM\_00509]**

<span id="page-62-2"></span>**[SWS\_CanSM\_00510]**

have returned E\_OK.c

<span id="page-62-3"></span>**[SWS\_CanSM\_00511]**

is different.c

*Upstream requirements:* [SRS\\_BSW\\_00422](#page-15-1)

:= DEM\_EVENT\_STATUS\_PRE\_FAILED.c

**7.2.23.7 State operation to do in: S\_RESTART\_CC**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**7.2.23.8 Guarding condition: G\_RESTART\_CC\_OK**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**7.2.23.9 Trigger: T\_RESTART\_CC\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

dThe effect E\_BUS\_OFF of the sub state machine CANSM\_BSM\_S\_FULLCOM shall invocate Dem\_SetEventStatus (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters EventId := [CANSM\\_E\\_BUS\\_OFF](#page-117-0) (ref. to [\[ECUC\\_CanSM\\_00070\]](#page-117-1)) and EventStatus

dAs long the sub state machine CANSM\_BSM\_S\_FULLCOM is in the state S\_RESTART\_CC, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3))

dThe guarding condition G\_RESTART\_CC\_OK of the sub state machine CANSM\_BSM\_S\_FULLCOM shall be passed, if all API calls of [\[SWS\\_CanSM\\_00509\]](#page-62-1)

dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to start the CAN controllers of the CAN network (ref. to

63 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[\[SWS\\_CanSM\\_00509\]](#page-62-1)), this shall trigger the sub state CANSM\_BSM\_S\_FULLCOM of the

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for all supposed controller started mode indications (ref. to [\[SWS\\_CanSM\\_00511\]](#page-62-3)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_FULLCOM of the re-

dIf [CanSMEnableBusOffDelay](#page-115-1) is FALSE, then guarding condition G\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM shall be passed after a time duration of [CanSMBorTimeL1](#page-113-0) (ref. to [\[ECUC\\_CanSM\\_00128\]](#page-113-1)) related to the last T\_BUS\_OFF, if the count of bus-off recovery retries with E\_BUS\_OFF without passing the guarding condition G\_BUS\_OFF\_PASSIVE is lower than [CanSMBorCounterL1ToL2](#page-113-2) (ref. to

dIf [CanSMEnableBusOffDelay](#page-115-1) is FALSE, then the guarding condition G\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM shall be passed after a time duration of CanSMBorTimeL2 (ref. to [\[ECUC\\_CanSM\\_00129\]](#page-114-1)) related to the last T\_BUS\_OFF, if the count of bus-off recovery retries with E\_BUS\_OFF without passing the guarding condition G\_BUS\_OFF\_PASSIVE is greater than or equal to [CanSMBorCounterL1ToL2](#page-113-2)

64 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

CAN network with T\_RESTART\_CC\_INDICATED.c

**7.2.23.10 Trigger: T\_RESTART\_CC\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

spective network with T\_RESTART\_CC\_TIMEOUT.c

<span id="page-63-0"></span>**[SWS\_CanSM\_00512]**

**7.2.23.11 Effect: E\_TX\_OFF**

<span id="page-63-1"></span>**[SWS\_CanSM\_00514]**

[\[ECUC\\_CanSM\\_00131\]](#page-113-3)).c

(ref. to [\[ECUC\\_CanSM\\_00131\]](#page-113-3)).c

<span id="page-63-2"></span>**[SWS\_CanSM\_00515]**

The effect E\_TX\_OFF shall do nothing.

**7.2.23.12 Guarding condition: G\_TX\_ON**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

<span id="page-64-2"></span>**[SWS\_CanSM\_00636]**

**7.2.23.13 Effect: E\_TX\_ON**

*Upstream requirements:* [SRS\\_Can\\_01158](#page-19-1)

ModeRequest := CANIF\_ONLINE.c

*Upstream requirements:* [SRS\\_Can\\_01158](#page-19-1)

ModeRequest := CANIF\_TX\_OFFLINE\_ACTIVE.c

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

<span id="page-64-3"></span>**[SWS\_CanSM\_00516]**

<span id="page-64-4"></span>**[SWS\_CanSM\_00648]**

<span id="page-64-0"></span>**[SWS\_CanSM\_00517]**

<span id="page-64-1"></span>**[SWS\_CanSM\_00518]**

2

3

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

dIf [CanSMEnableBusOffDelay](#page-115-1) is TRUE, then the guarding conditions of [\[SWS\\_CanSM\\_00514\]](#page-63-1) and [\[SWS\\_CanSM\\_00515\]](#page-63-2) shall be passed after the specified time duration in each case plus the additional random delay value, which shall be requested after the bus-off event with the configured call out function [<User\\_GetBu-](#page-101-4)

dIf ECU passive is FALSE (ref. to [\[SWS\\_CanSM\\_00646\]](#page-76-1)), then the effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call at 1st place for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API function CanIf\_SetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters ControllerId := [CanSMControllerId](#page-112-1) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) and Pdu-

dIf ECU passive is TRUE (ref. to [\[SWS\\_CanSM\\_00646\]](#page-76-1)), then the effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call at 1st place for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API function CanIf\_SetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters ControllerId := [CanSMControllerId](#page-112-1) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) and Pdu-

dThe effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call at

dThe effect E\_TX\_ON of the sub state machine CANSM\_BSM\_S\_FULLCOM shall call at

65 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

rd place the API ComM\_BusSM\_ModeIndication (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0))

nd place for the corresponding CAN network the API BswM\_CanSM\_CurrentState (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters Network := [CanSMComMNet](#page-116-3)[workHandleRef](#page-116-3) and CurrentState := CANSM\_BSWM\_FULL\_COMMUNICATION.c

[sOffDelay>](#page-101-4) (API name defined by [CanSMGetBusOffDelayFunction](#page-108-0)).c

with the parameters Channel := [CanSMComMNetworkHandleRef](#page-116-3) (ref. to

dThe callback function [CanSM\\_TxTimeoutException](#page-94-4) (ref. to [\[SWS\\_CanSM\\_00410\]](#page-94-1)) shall trigger the sub state machine CANSM\_BSM\_S\_FULLCOM

In the state S\_NO\_BUS\_OFF no state operation is required for the CanSM module.

66 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[\[ECUC\\_CanSM\\_00161\]](#page-116-4)) and ComMode := COMM\_FULL\_COMMUNICATION.c

**7.2.23.14 Trigger: T\_TX\_TIMEOUT\_EXCEPTION**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

<span id="page-65-0"></span>**[SWS\_CanSM\_00584]**

**7.2.23.15 Notes**

with T\_TX\_TIMEOUT\_EXCEPTION.c

S\_CC\_STOPPED\_WAIT

T\_CC\_STOPPED\_INDICATED

**7.2.23.16 Sub state machine: CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION**

EntryPoint S\_TX\_TIMEOUT\_EXCEPTION\_PROCEED

do / DO\_SET\_CC\_MODE\_STARTED()

T\_CC\_STOPPED\_INDICATED

[G\_CC\_STARTED\_E\_OK]

S\_CC\_STARTED\_WAIT

T\_CC\_STARTED\_INDICATED

**Figure 7.9: CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION, sub state machine of**

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for all supposed controller stopped mode indications (ref. to [\[SWS\\_CanSM\\_00579\]](#page-67-2)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION of the respective network with

67 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED()

ExitPoint TxTimeout

**7.2.23.16.1 Trigger: T\_CC\_STOPPED\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**CANSM\_BSM\_S\_FULLCOM**

<span id="page-66-0"></span>**[SWS\_CanSM\_00576]**

T\_CC\_STOPPED\_TIMEOUT.c

T\_CC\_STARTED\_INDICATED

CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION

S\_CC\_STARTED

T\_CC\_STARTED\_TIMEOUT

T\_CC\_STOPPED\_TIMEOUT

[G\_CC\_STOPPED\_E\_OK]

**7.2.23.16.2 Guarding condition: G\_CC\_STOPPED\_E\_OK**

**7.2.23.16.3 State operation: DO\_SET\_CC\_MODE\_STOPPED ()**

dThe guarding condition G\_CC\_STOPPED\_E\_OK of the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION shall be passed, if all API calls of

dAs long the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3))

dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to stop the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00524\]](#page-70-0)), this shall trigger the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION of the CAN network with

68 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**7.2.23.16.4 Trigger: T\_CC\_STOPPED\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

[\[SWS\\_CanSM\\_00578\]](#page-67-1) have returned E\_OK.c

<span id="page-67-0"></span>**[SWS\_CanSM\_00577]**

<span id="page-67-1"></span>**[SWS\_CanSM\_00578]**

<span id="page-67-2"></span>**[SWS\_CanSM\_00579]**

T\_CC\_STOPPED\_INDICATED.c

is different.c

**7.2.23.16.5 Trigger: T\_CC\_STARTED\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**7.2.23.16.6 Guarding condition: G\_CC\_STARTED\_E\_OK**

**7.2.23.16.7 State operation: DO\_SET\_CC\_MODE\_STARTED**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

[\[SWS\\_CanSM\\_00582\]](#page-68-2) have returned E\_OK.c

dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to start the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00582\]](#page-68-2)), this shall trigger the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION of the CAN network with

dThe guarding condition G\_CC\_STARTED\_E\_OK of the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION shall be passed, if all API calls of

dAs long the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION is in the state S\_CC\_STARTED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3))

<span id="page-68-3"></span>**[SWS\_CanSM\_00655]** dIf the sub state machine CANSM\_BSM\_S\_TX\_TIMEOUT\_EXCEPTION is triggered with

69 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-68-0"></span>**[SWS\_CanSM\_00580]**

<span id="page-68-1"></span>**[SWS\_CanSM\_00581]**

<span id="page-68-2"></span>**[SWS\_CanSM\_00582]**

**7.2.23.16.8 ExitPoint: TxTimeout**

is different.c

T\_CC\_STARTED\_INDICATED.c

ExitPoint

S\_CC\_STOPPED\_WAIT

[G\_SET\_BAUDRATE\_DIRECT\_OK G\_NO\_COM\_MODE\_NOT\_REQUESTED]

T\_CC\_STOPPED\_INDICATED /E\_CHANGE\_BAUDRATE

T\_CC\_STARTED\_INDICATED [G\_NO\_COM\_MODE\_NOT\_REQUESTED]

FULL\_OR\_SILENT\_COM

T\_CC\_STARTED\_INDICATED, the API CanIf\_SetPduMode (ref. to

CANSM\_BSM\_S\_CHANGE\_BAUDRATE

CANSM\_BSM\_S\_CHANGE\_BAUDRATE\_PROCEED

[G\_CC\_STOPPED\_E\_OK]

T\_CC\_STOPPED\_TIMEOUT

T\_CC\_STARTED\_TIMEOUT

T\_CC\_STARTED\_INDICATED [G\_NO\_COM\_MODE\_NOT\_REQUESTED]

CANSM\_BSM\_CHANGE\_BR\_SYNC

S\_CC\_STARTED

S\_CC\_STARTED\_WAIT

**Figure 7.10: CANSM\_BSM\_S\_CHANGE\_BAUDRATE, sub state machine of CANSM\_BSM**

dThe state operation DO\_SET\_BAUDRATE\_DIRECT shall call the API request CanIf\_- SetBaudrate (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3))) for all configured CAN controllers of

70 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**7.2.24.1 State operation to do on entry: DO\_SET\_BAUDRATE\_DIRECT**

[\[SWS\\_CanSM\\_91002\]](#page-100-0)) shall be called with CANIF\_ONLINE.c

S\_CC\_STOPPED do / DO\_SET\_CC\_MODE\_STOPPED

> T\_CC\_STOPPED\_INDICATED /E\_CHANGE\_BAUDRATE

entry / DO\_SET\_BAUDRATE\_DIRECT

[G\_SET\_BAUDRATE\_DIRECT\_NOT\_OK] [G\_SET\_BAUDRATE\_DIRECT\_OK

do / DO\_SET\_CC\_MODE\_STARTED

T\_CC\_STARTED\_INDICATED [G\_NO\_COM\_MODE\_REQUESTED]

> T\_CC\_STARTED\_INDICATED [G\_NO\_COM\_MODE\_REQUESTED]

[G\_CC\_STARTED\_E\_OK]

EntryPoint

G\_NO\_COM\_MODE\_REQUESTED]

ExitPoint NO\_COM

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

<span id="page-69-1"></span>**[SWS\_CanSM\_00639]**

<span id="page-69-0"></span>**7.2.24 Sub state machine: CANSM\_BSM\_S\_CHANGE\_BAUDRATE**

the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2) with the respective ControllerId parameter. It shall use as BaudRateConfigID parameter the respective function

dIf all CanIf\_SetBaudrate (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3))) (ref. to [\[SWS\\_CanSM\\_00639\]](#page-69-1)) requests returned with E\_OK, the guarding condition

dIf any of the CanIf\_SetBaudrate (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3))) (ref. to [\[SWS\\_CanSM\\_00639\]](#page-69-1)) requests did return with E\_NOT\_OK, the guarding condition G\_SET\_BAUDRATE\_NOT\_OK of the state CANSM\_BSM\_CHANGE\_BR\_SYNC shall be

dAs long the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE is in the state S\_CC\_STOPPED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STOPPED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with ControllerMode equal to CAN\_CS\_STOPPED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3))

71 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**7.2.24.3 Guarding conditions: G\_SET\_BAUDRATE\_DIRECT\_NOT\_OK**

parameter BaudRateConfigID from the call [CanSM\\_SetBaudrate](#page-88-4).c

**7.2.24.2 Guarding condition: G\_SET\_BAUDRATE\_DIRECT\_OK**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**7.2.24.4 State operation to do in: S\_CC\_STOPPED**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

G\_SET\_BAUDRATE\_DIRECT\_OK shall be passed.c

<span id="page-70-1"></span>**[SWS\_CanSM\_00641]**

<span id="page-70-2"></span>**[SWS\_CanSM\_00642]**

<span id="page-70-0"></span>**[SWS\_CanSM\_00524]**

passed.c

is different.c

**7.2.24.5 Guarding condition: G\_CC\_STOPPED\_OK**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

[\[SWS\\_CanSM\\_00524\]](#page-70-0) have returned E\_OK.c

**7.2.24.6 Trigger: T\_CC\_STOPPED\_INDICATED**

**7.2.24.7 Trigger: T\_CC\_STOPPED\_TIMEOUT**

**7.2.24.8 Effect: E\_CHANGE\_BAUDRATE**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

of the respective network with T\_CC\_STOPPED\_TIMEOUT.c

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

dThe guarding condition G\_CC\_STOPPED\_OK of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE shall be passed, if all API calls of

dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to stop the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00524\]](#page-70-0)), this shall trigger the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE of the CAN network with

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for all supposed controller stopped mode indications (ref. to [\[SWS\\_CanSM\\_00526\]](#page-71-1)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE

dThe effect E\_CHANGE\_BAUDRATE of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE shall call at 1st place for the corresponding CAN network the API ComM\_BusSM\_ModeIndication (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0))

72 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-71-0"></span>**[SWS\_CanSM\_00525]**

<span id="page-71-1"></span>**[SWS\_CanSM\_00526]**

<span id="page-71-2"></span>**[SWS\_CanSM\_00527]**

<span id="page-71-3"></span>**[SWS\_CanSM\_00529]**

T\_CC\_STOPPED\_INDICATED.c

with the parameters Channel := [CanSMComMNetworkHandleRef](#page-116-3) (ref. to

dThe effect E\_CHANGE\_BAUDRATE of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE shall call at 2nd place for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_SetBaudrate (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3))) with the respective ControllerId parameter and shall use as BaudRateConfigID parameter the remembered

dAs long the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE is in the state S\_CC\_STARTED, the CanSM module shall operate the do action DO\_SET\_CC\_MODE\_STARTED and therefore repeat for all configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) the API request CanIf\_Set-ControllerMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with ControllerMode equal to CAN\_CS\_STARTED, if the current CAN controller mode (ref. to [\[SWS\\_CanSM\\_00638\]](#page-23-3))

dThe guarding condition G\_CC\_STARTED\_OK of the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE shall be passed, if all API calls of

73 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[\[ECUC\\_CanSM\\_00161\]](#page-116-4)) and ComMode := COMM\_NO\_COMMUNICATION.c

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

BaudRateConfigID from the call [CanSM\\_SetBaudrate](#page-88-4).c

**7.2.24.9 State operation to do in: S\_CC\_STARTED**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**7.2.24.10 Guarding condition: G\_CC\_STARTED\_OK**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

[\[SWS\\_CanSM\\_00532\]](#page-72-1) have returned E\_OK.c

<span id="page-72-0"></span>**[SWS\_CanSM\_00531]**

<span id="page-72-1"></span>**[SWS\_CanSM\_00532]**

<span id="page-72-2"></span>**[SWS\_CanSM\_00533]**

is different.c

**7.2.24.11 Trigger: T\_CC\_STARTED\_INDICATED**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

**7.2.24.12 Trigger: T\_CC\_STARTED\_TIMEOUT**

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

of the respective network with T\_CC\_STARTED\_TIMEOUT.c

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

equal to COMM\_NO\_COMMUNICATION.c

**7.2.24.13 Guarding condition: G\_NO\_COM\_MODE\_REQUESTED**

dIf CanSM module has got all mode indications (ref. to [\[SWS\\_CanSM\\_00396\]](#page-92-1)) for the configured CAN controllers of the CAN network (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) after the respective requests to start the CAN controllers of the CAN network (ref. to [\[SWS\\_CanSM\\_00532\]](#page-72-1)), this shall trigger the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE of the CAN network with

dAfter a timeout of CANSM\_MODEREQ\_REPEAT\_TIME (ref. to [\[ECUC\\_CanSM\\_00336\]](#page-107-1)) for all supposed controller started mode indications (ref. to[\[SWS\\_CanSM\\_00534\]](#page-73-0)), this condition shall trigger the sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE

dThe sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE shall pass the guarding condition G\_NO\_COM\_MODE\_REQUESTED, if the latest accepted communication mode request with [CanSM\\_RequestComMode](#page-81-3) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-23-0)) for the respective network handle of the state machine has been with the parameter ComM\_Mode

74 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-73-0"></span>**[SWS\_CanSM\_00534]**

<span id="page-73-1"></span>**[SWS\_CanSM\_00535]**

<span id="page-73-2"></span>**[SWS\_CanSM\_00542]**

T\_CC\_STARTED\_INDICATED.c

**7.2.24.14 Guarding condition: G\_NO\_COM\_MODE\_NOT\_REQUESTED**

dThe sub state machine CANSM\_BSM\_S\_CHANGE\_BAUDRATE shall pass the guarding condition G\_NO\_COM\_MODE\_NOT\_REQUESTED, if the latest accepted communication mode request with [CanSM\\_RequestComMode](#page-81-3) (ref. to [\[SWS\\_CanSM\\_00635\]](#page-23-0)) for the respective network handle of the state machine has been with the parameter ComM\_Mode equal to COMM\_SILENT\_COMMUNICATION or

Section "Error Handling" of the document [\[2\]](#page-10-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-74-2"></span>**[SWS\_CanSM\_00654] Definiton of development errors in module CanSM**

*Type of error Related error code Error value* API service used without module initialization CANSM\_E\_UNINIT 0x01 API service called with wrong pointer CANSM\_E\_PARAM\_POINTER 0x02 API service called with wrong parameter CANSM\_E\_INVALID\_NETWORK\_HANDLE 0x03 API service called with wrong parameter CANSM\_E\_PARAM\_CONTROLLER 0x04 API service called with wrong parameter CANSM\_E\_PARAM\_TRANSCEIVER 0x05

75 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-74-8"></span><span id="page-74-7"></span><span id="page-74-6"></span><span id="page-74-5"></span><span id="page-74-4"></span>CANSM\_E\_NOT\_IN\_NO\_COM 0x0B

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

<span id="page-74-3"></span>**[SWS\_CanSM\_00543]**

COMM\_FULL\_COMMUNICATION.c

<span id="page-74-0"></span>**7.3 Error Classification**

the respective subsections below.

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-15-2)

<span id="page-74-1"></span>**7.3.1 Development Errors**

DeInit API service called when not all CAN networks are in state CANSM\_NO\_

COMMUNICATION

BSW modules.

d

c

<span id="page-75-0"></span>**7.3.2 Runtime Errors**

allowed by configuration

<span id="page-75-1"></span>**7.3.3 Production Errors**

There are no production errors.

**7.3.4.1 CANSM\_E\_BUS\_OFF**

<span id="page-75-4"></span>**[SWS\_CanSM\_00666]** d

*Detection Criteria:*

<span id="page-75-2"></span>**7.3.4 Extended Production Errors**

There are no extended production errors.

*Short Description:* Bus-off detection

*Recommended DTC:* Assigned by DEM

d

c

*Upstream requirements:* [SRS\\_BSW\\_00466](#page-16-2)

Mode request for a network failed more often than

<span id="page-75-3"></span>**[SWS\_CanSM\_00664] Definiton of runtime errors in module CanSM**

*Type of error Related error code Error value*

*Error Name:* CANSM\_E\_BUS\_OFF (ref. to ECUC\_CanSM\_00070)

successful recovery

*Long Description:* The bus-off recovery state machine of a CAN network has

PASSIVE) 5

76 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

detected a certain amount of sequential bus-offs without

Fail PRE\_FAILED when CanSM\_ControllerBusOff is called (T\_BUS\_OFF/E\_BUS\_OFF),

Pass After successful transmission of a CAN frame

debouncing to be defined by OEM in DEM

(G\_BUS\_OFF\_PASSIVE/E\_BUS\_OFF\_

CANSM\_E\_MODE\_REQUEST\_TIMEOUT 0x0A

4

dThe CanSM module shall store the state of the requested ECU passive mode (ref. to

dWhen [CanSM\\_SetEcuPassive](#page-90-3) is called with CanSM\_Passive=true; (ref. to [\[SWS\\_CanSM\\_00644\]](#page-90-1)), then the CanSM shall change all PDU modes of the configured CAN controllers, which are CANIF\_ONLINE at the moment to CANIF\_TX\_OFFLINE\_ACTIVE by calling the API CanIf\_SetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters ControllerId := [CanSM-](#page-112-1)[ControllerId](#page-112-1) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) and PduModeRequest :=

dIf [CanSM\\_SetEcuPassive](#page-90-3) called with CanSM\_Passive=false; (ref. to [\[SWS\\_CanSM\\_00644\]](#page-90-1)), then the CanSM shall change all PDU modes of the configured CAN controllers, which are CANIF\_TX\_OFFLINE\_ACTIVE at the moment to CANIF\_ONLINE by calling the API CanIf\_SetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) with the parameters ControllerId := [CanSMControl](#page-112-1)[lerId](#page-112-1) (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) and PduModeRequest := CANIF\_ONLINE.c

77 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

FAILED depending on debounce configuration of DEM

*Time Required:* PRE\_FAILED immediately (in error interrupt context),

None

*Monitor Frequency* Continuous

*Upstream requirements:* [SRS\\_Can\\_01158](#page-19-1)

*Upstream requirements:* [SRS\\_Can\\_01158](#page-19-1)

CANIF\_TX\_OFFLINE\_ACTIVE.c

*Upstream requirements:* [SRS\\_Can\\_01158](#page-19-1)

<span id="page-76-1"></span>**[SWS\_CanSM\_00646]**

[\[SWS\\_CanSM\\_00644\]](#page-90-1)).c

<span id="page-76-2"></span>**[SWS\_CanSM\_00649]**

<span id="page-76-3"></span>**[SWS\_CanSM\_00650]**

*MIL illumniation:* Assigned by DEM

<span id="page-76-0"></span>**7.4 ECU online active / passive mode**

*Secondary Parameters:*

c

<span id="page-77-1"></span>**[SWS\_CanSM\_00656]**

Pdu Mode of the CanIf.c

*Upstream requirements:* [SRS\\_Can\\_01158](#page-19-1)

<span id="page-77-0"></span>**7.5 Non-functional design rules**

Requirements on Basic Software Modules].

dIf the CanSM module needs informations about the actual PduMode, the CanSM shall call the API CanIf\_GetPduMode (ref. to [\[SWS\\_CanSM\\_91002\]](#page-100-0)) to get the current

The CanSM shall cover the software module design requirements of the [\[12,](#page-10-14) General

78 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-78-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

Can Can\_GeneralTypes.h Can\_ControllerStateType CanIf CanIf.h CanIf\_NotifStatusType

CanTrcv Can\_GeneralTypes.h CanTrcv\_TrcvModeType ComM Rte\_ComM\_Type.h ComM\_ModeType Comtype ComStack\_Types.h NetworkHandleType Dem Rte\_Dem\_Type.h Dem\_EventIdType

<span id="page-78-6"></span>**[SWS\_CanSM\_00243] Definition of imported datatypes of module CanSM** d

CanIf.h CanIf\_PduModeType

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

The following tables contain the type definitions of the CanSM module.

<span id="page-78-4"></span>**[SWS\_CanSM\_00597] Definition of datatype CanSM\_ConfigType**

*Description* This type defines a data structure for the post build parameters of the CanSM. At initialization the

5

79 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

CanSM gets a pointer to a structure of this type to get access to its configuration data, which is

*Upstream requirements:* [SRS\\_BSW\\_00400,](#page-15-3) [SRS\\_BSW\\_00438](#page-15-4)

*Type* –

*Comment* –

necessary for initialization.

<span id="page-78-1"></span>**8.1 Imported types**

<span id="page-78-2"></span>**8.2 Type definitions**

<span id="page-78-3"></span>**8.2.1 CanSM\_ConfigType**

*Name* CanSM\_ConfigType

<span id="page-78-5"></span>--

*Kind* Structure

c

d

*Elements*

4

<span id="page-79-2"></span>**[SWS\_CanSM\_00598] Definition of datatype CanSM\_BswMCurrentStateType**

CANSM\_BSWM\_BUS\_OFF – –

The following sections specify the provided API functions of the CanSM module.

80 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Description* Can specific communication modes / states notified to the BswM module

– –

– –

– –

– –

*Available via* CanSM.h

<span id="page-79-0"></span>**8.2.2 CanSM\_BswMCurrentStateType**

*Upstream requirements:* [SRS\\_ModeMgm\\_09251](#page-19-2)

*Name* CanSM\_BswMCurrentStateType

CANSM\_BSWM\_NO\_ COMMUNICATION

CANSM\_BSWM\_SILENT\_ COMMUNICATION

CANSM\_BSWM\_FULL\_ COMMUNICATION

CANSM\_BSWM\_ CHANGE\_BAUDRATE

*Kind* Enumeration

*Available via* CanSM.h

<span id="page-79-1"></span>**8.3 Function definitions**

c

d

c

*Range*

<span id="page-80-0"></span>**8.3.1 CanSM\_Init**

*Service Name* CanSM\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanSM.h

<span id="page-80-1"></span>**8.3.2 CanSM\_DeInit**

*Service Name* CanSM\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x14

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanSM.h

*Syntax* void CanSM\_DeInit (

<span id="page-80-5"></span>void )

*Description* This service de-initializes the CanSM module.

*Syntax* void CanSM\_Init (

)

*Description* This service initializes the CanSM module

<span id="page-80-4"></span>**[SWS\_CanSM\_91001] Definition of API function CanSM\_DeInit**

*Upstream requirements:* [SRS\\_Can\\_01164,](#page-19-0) [SRS\\_BSW\\_00336](#page-15-11)

d

c

d

c

<span id="page-80-3"></span>**[SWS\_CanSM\_00023] Definition of API function CanSM\_Init**

[SRS\\_BSW\\_00438](#page-15-4)

*Upstream requirements:* [SRS\\_BSW\\_00405,](#page-15-5) [SRS\\_BSW\\_00101,](#page-15-6) [SRS\\_BSW\\_00406,](#page-15-7) [SRS\\_BSW\\_-](#page-15-8)

<span id="page-80-2"></span>[const CanSM\\_ConfigType\\*](#page-78-5) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to init structure for the post build parameters of the Can SM

81 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[00358,](#page-15-8) [SRS\\_BSW\\_00414,](#page-15-9) [SRS\\_BSW\\_00404,](#page-15-10) [SRS\\_BSW\\_00400,](#page-15-3)

Note: General behavior and constraints on de-initialization functions are specified by [SWS\_BSW\_00152], [SWS\_BSW\_00072], [SWS\_BSW\_00232], [SWS\_BSW\_00233].

Caveat: Caller of the [CanSM\\_DeInit](#page-80-5) function has to ensure all CAN networks are in

dIf development error detection for the CanSM module is enabled: The function [CanSM\\_DeInit](#page-80-5) shall raise the error CANSM\_E\_NOT\_IN\_NO\_COM if not all CAN net-

<span id="page-81-2"></span>**[SWS\_CanSM\_00062] Definition of API function CanSM\_RequestComMode**

*Parameters (in)* network Handle of destined communication network for request

ComM\_Mode Requested communication mode

*Description* This service shall change the communication mode of a CAN network to the requested one.

Remark: Please refer to [\[5,](#page-10-7) Specification of Communication Manager] for a detailed

82 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

E\_NOT\_OK: Service denied

the state CANSM\_NO\_COMMUNICATION.

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-15-12)

<span id="page-81-0"></span>**8.3.3 CanSM\_RequestComMode**

*Service Name* CanSM\_RequestComMode

)

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanSM.h

description of the communication modes.

*Sync/Async* Asynchronous

works are in state CANSM\_NO\_COMMUNICATION.c

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Syntax* Std\_ReturnType CanSM\_RequestComMode (

*Reentrancy* Reentrant (only for different network handles)

*Return value* Std\_ReturnType E\_OK: Service accepted

<span id="page-81-3"></span>NetworkHandleType network, ComM\_ModeType ComM\_Mode

<span id="page-81-1"></span>**[SWS\_CanSM\_00660]**

d

c

<span id="page-82-3"></span>**[SWS\_CanSM\_00369]**

<span id="page-82-4"></span>**[SWS\_CanSM\_00370]**

<span id="page-82-5"></span>**[SWS\_CanSM\_00555]**

<span id="page-82-2"></span>**[SWS\_CanSM\_00183]**

<span id="page-82-1"></span>**[SWS\_CanSM\_00182]**

<span id="page-82-0"></span>**[SWS\_CanSM\_00184]**

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-15-7)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

request (ref. to [\[SWS\\_CanSM\\_00423\]](#page-24-4), [\[SWS\\_CanSM\\_00430\]](#page-27-4)).c

[WORK\\_HANDLE](#page-74-4), if it does not accept the network handle of the request.c

considered by the CanSM state machine (ref. to [\[SWS\\_CanSM\\_00635\]](#page-23-0)).c

[\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter [CANSM\\_E\\_UNINIT](#page-74-5).c

module (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

module (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

dThe function [CanSM\\_RequestComMode](#page-81-3) shall accept its request, if the NetworkHandle parameter of the request is a handle contained in the configuration of the CanSM

dThe function [CanSM\\_RequestComMode](#page-81-3) shall deny its request, if the NetworkHandle parameter of the request is not a handle contained in the configuration of the CanSM

dThe CanSM module shall deny the API request[CanSM\\_RequestComMode](#page-81-3), if the initial transition for the requested CAN network is not finished yet after the [CanSM\\_Init](#page-80-2)

dThe function [CanSM\\_RequestComMode](#page-81-3) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter [CANSM\\_E\\_INVALID\\_NET-](#page-74-4)

dIf the function [CanSM\\_RequestComMode](#page-81-3) accepts the request, the request shall be

dIf the CanSM module is not initialized, when the function [CanSM\\_RequestCom-](#page-81-3)[Mode](#page-81-3) is called, then this function shall call the function Det\_ReportError (ref. to

83 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-83-0"></span>**8.3.4 CanSM\_GetCurrentComMode**

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09084](#page-19-3)

*Service Name* CanSM\_GetCurrentComMode

)

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* CanSM.h

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

the CanSM module (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

of the CanSM module (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

<span id="page-83-1"></span>**[SWS\_CanSM\_00282]**

[\[SWS\\_CanSM\\_00023\]](#page-80-3)).c

<span id="page-83-2"></span>**[SWS\_CanSM\_00371]**

<span id="page-83-3"></span>**[SWS\_CanSM\_00372]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType CanSM\_GetCurrentComMode (

*Return value* Std\_ReturnType E\_OK: Service accepted

<span id="page-83-5"></span>NetworkHandleType network, ComM\_ModeType\* ComM\_ModePtr

<span id="page-83-4"></span>**[SWS\_CanSM\_00063] Definition of API function CanSM\_GetCurrentComMode**

*Parameters (in)* network Network handle, whose current communication mode shall be put out

dThe CanSM module shall return E\_NOT\_OK for the API request [CanSM\\_-](#page-83-5) [GetCurrentComMode](#page-83-5) until the call of the provided API [CanSM\\_Init](#page-80-2) (ref. to

dThe function [CanSM\\_GetCurrentComMode](#page-83-5) shall accept its request, if the NetworkHandle parameter of the request is a handle contained in the configuration of

dThe function [CanSM\\_GetCurrentComMode](#page-83-5) shall deny its request, if the NetworkHandle parameter of the request is not a handle contained in the configuration

84 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

E\_NOT\_OK: Service denied

*Parameters (out)* ComM\_ModePtr Pointer, where to put out the current communication mode

*Description* This service shall put out the current communication mode of a CAN network.

<span id="page-84-2"></span>**[SWS\_CanSM\_00187]**

<span id="page-84-1"></span>**[SWS\_CanSM\_00186]**

<span id="page-84-3"></span>**[SWS\_CanSM\_00188]**

[CANSM\\_E\\_UNINIT](#page-74-5).c

<span id="page-84-4"></span>**[SWS\_CanSM\_00360]**

d

pointer as ComM\_ModePtr.c

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

<span id="page-84-0"></span>**8.3.5 CanSM\_StartWakeupSource**

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Service Name* CanSM\_StartWakeupSource

)

*Service ID [hex]* 0x11

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanSM\_StartWakeupSource (

*Parameters (in)* network Affected CAN network

<span id="page-84-6"></span>NetworkHandleType network

of type ComM\_ModeType, if it accepts the request.c

dThe function [CanSM\\_GetCurrentComMode](#page-83-5) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter [CANSM\\_E\\_INVALID\\_-](#page-74-4)

dThe function [CanSM\\_GetCurrentComMode](#page-83-5) shall put out the current communication mode for the network handle (ref. to [\[SWS\\_CanSM\\_00266\]](#page-22-0)) to the designated pointer

dIf the CanSM module is not initialized (ref. to [\[SWS\\_CanSM\\_00282\]](#page-83-1)), when the function [CanSM\\_GetCurrentComMode](#page-83-5) is called, then this function shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter

dThe function [CanSM\\_GetCurrentComMode](#page-83-5) shall report the development error [CANSM\\_E\\_PARAM\\_POINTER](#page-74-6) to the DET, if the user of this function hands over a NULL-

<span id="page-84-5"></span>**[SWS\_CanSM\_00609] Definition of API function CanSM\_StartWakeupSource**

5

85 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[NETWORK\\_HANDLE](#page-74-4), if it does not accept the network handle of the request.c

4

dThe API function [CanSM\\_StartWakeupSource](#page-84-6) shall return E\_NOT\_OK, if the CanSM module is not initialized yet with [CanSM\\_Init](#page-80-2) (ref. to

dThe function [CanSM\\_StartWakeupSource](#page-84-6) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter [CANSM\\_E\\_-](#page-74-5) [UNINIT](#page-74-5), if the CanSM module is not initialized yet with [CanSM\\_Init](#page-80-2) (ref. to

dThe function [CanSM\\_StartWakeupSource](#page-84-6) shall return E\_NOT\_OK, if the CanSM module is initialized and the network parameter of the request is not a handle contained

dThe function [CanSM\\_StartWakeupSource](#page-84-6) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter [CANSM\\_E\\_INVALID\\_-](#page-74-4) [NETWORK\\_HANDLE](#page-74-4), if the CanSM module is initialized and the requested handle is

dThe function [CanSM\\_StartWakeupSource](#page-84-6) shall return E\_OK and it shall be considered as trigger (ref. to [\[SWS\\_CanSM\\_00607\]](#page-25-6)) for the state machine of the related network, if the CanSM module is initialized and the requested handle is valid concern-

86 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

in the configuration of the CanSM module (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

invalid concerning the CanSM configuration (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

ing the CanSM configuration (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

*Description* This function shall be called by EcuM when a wakeup source shall be started.

E\_NOT\_OK: Request denied

*Return value* Std\_ReturnType E\_OK: Request accepted

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanSM.h

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

<span id="page-85-0"></span>**[SWS\_CanSM\_00611]**

[\[SWS\\_CanSM\\_00023\]](#page-80-3)).c

<span id="page-85-4"></span>**[SWS\_CanSM\_00617]**

[\[SWS\\_CanSM\\_00023\]](#page-80-3)).c

<span id="page-85-1"></span>**[SWS\_CanSM\_00612]**

<span id="page-85-2"></span>**[SWS\_CanSM\_00613]**

<span id="page-85-3"></span>**[SWS\_CanSM\_00616]**

c

<span id="page-86-0"></span>**8.3.6 CanSM\_StopWakeupSource**

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Service Name* CanSM\_StopWakeupSource

)

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanSM.h

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

<span id="page-86-2"></span>**[SWS\_CanSM\_00618]**

<span id="page-86-3"></span>**[SWS\_CanSM\_00619]**

[\[SWS\\_CanSM\\_00023\]](#page-80-3)).c

<span id="page-86-4"></span>**[SWS\_CanSM\_00620]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanSM\_StopWakeupSource (

*Parameters (in)* network Affected CAN network

*Return value* Std\_ReturnType E\_OK: Request accepted

<span id="page-86-5"></span>NetworkHandleType network

*Description* This function shall be called by EcuM when a wakeup source shall be stopped.

dThe API function [CanSM\\_StopWakeupSource](#page-86-5) shall return E\_NOT\_OK, if the CanSM

dThe function [CanSM\\_StopWakeupSource](#page-86-5) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter [CANSM\\_E\\_-](#page-74-5) [UNINIT](#page-74-5), if the CanSM module is not initialized yet with [CanSM\\_Init](#page-80-2) (ref. to

dThe function [CanSM\\_StopWakeupSource](#page-86-5) shall return E\_NOT\_OK, if the CanSM module is initialized and the network parameter of the request is not a handle contained in the configuration of the CanSM module (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

87 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

module is not initialized yet with [CanSM\\_Init](#page-80-2) (ref. to [\[SWS\\_CanSM\\_00023\]](#page-80-3)).c

d

c

<span id="page-86-1"></span>**[SWS\_CanSM\_00610] Definition of API function CanSM\_StopWakeupSource**

E\_NOT\_OK: Request denied

<span id="page-87-3"></span>**[SWS\_CanSM\_00621]**

<span id="page-87-4"></span>**[SWS\_CanSM\_00622]**

<span id="page-87-0"></span>**8.3.7 Optional**

d

c

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

**8.3.7.1 CanSM\_GetVersionInfo**

*Service Name* CanSM\_GetVersionInfo

*Service ID [hex]* 0x01

*Return value* None

*Available via* CanSM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void CanSM\_GetVersionInfo (

)

dThe function [CanSM\\_StopWakeupSource](#page-86-5) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter [CANSM\\_E\\_INVALID\\_NET-](#page-74-4)[WORK\\_HANDLE](#page-74-4), if the CanSM module is initialized and the requested handle is invalid

dThe function [CanSM\\_StopWakeupSource](#page-86-5) shall return E\_OK and it shall be considered as trigger (ref. to [\[SWS\\_CanSM\\_00608\]](#page-25-7)) for the state machine of the related network, if the CanSM module is initialized and the requested handle is valid concern-

<span id="page-87-2"></span>**[SWS\_CanSM\_00024] Definition of API function CanSM\_GetVersionInfo**

<span id="page-87-1"></span>Std\_VersionInfoType\* VersionInfo

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

88 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Description* This service puts out the version information of this module (module ID, vendor ID, vendor

specific version numbers related to BSW00407)

concerning the CanSM configuration (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

ing the CanSM configuration (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-15-13) [SRS\\_BSW\\_00003](#page-15-14)

<span id="page-88-0"></span>**[SWS\_CanSM\_00374]**

as VersionInfo.c

d

c

**8.3.7.2 CanSM\_SetBaudrate**

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Service Name* CanSM\_SetBaudrate

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanSM.h

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

<span id="page-88-2"></span>**[SWS\_CanSM\_00569]**

<span id="page-88-3"></span>**[SWS\_CanSM\_00570]**

*Sync/Async* Synchronous

)

*Syntax* Std\_ReturnType CanSM\_SetBaudrate (

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-15-13) [SRS\\_BSW\\_00003](#page-15-14)

dThe function [CanSM\\_GetVersionInfo](#page-87-1) shall report the development error [CANSM\\_-](#page-74-6) [E\\_PARAM\\_POINTER](#page-74-6) to the DET, if the user of this function hands over a NULL-pointer

<span id="page-88-1"></span>**[SWS\_CanSM\_00561] Definition of API function CanSM\_SetBaudrate**

<span id="page-88-4"></span>NetworkHandleType Network, uint16 BaudRateConfigID

*Reentrancy* Reentrant for different Networks. Non reentrant for the same Network.

the controllers might have to reset.

*Parameters (in)* Network Handle of the addressed CAN network for the baud rate change

*Return value* Std\_ReturnType E\_OK: Service request accepted, setting of (new) baud rate started

*Description* This service shall start an asynchronous process to change the baud rate for the configured

dThe CanSM module shall provide the API function [CanSM\\_SetBaudrate](#page-88-4), if the

dThe CanSM module shall not provide the API function [CanSM\\_SetBaudrate](#page-88-4), if the

89 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[CanSMSetBaudrateApi](#page-110-0) parameter is configured with the value TRUE.c

[CanSMSetBaudrateApi](#page-110-0) is configured with the value FALSE.c

BaudRateConfigID references a baud rate configuration by ID (see CanController

CAN controllers of a certain CAN network. Depending on necessary baud rate modifications

E\_NOT\_OK: Service request not accepted

BaudRateConfigID)

<span id="page-89-0"></span>**[SWS\_CanSM\_00502]**

<span id="page-89-2"></span>**[SWS\_CanSM\_00504]**

<span id="page-89-3"></span>**[SWS\_CanSM\_00505]**

<span id="page-89-5"></span>**[SWS\_CanSM\_00530]**

module is not initialized.c

<span id="page-89-4"></span>**[SWS\_CanSM\_00506]**

<span id="page-89-1"></span>**[SWS\_CanSM\_00503]**

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

*Upstream requirements:* [SRS\\_Can\\_01142](#page-16-1)

change as specified with [\[SWS\\_CanSM\\_00507\]](#page-60-2).c

CanSM module (ref. to [\[ECUC\\_CanSM\\_00161\]](#page-116-4)).c

[HANDLE](#page-74-4), if it does not accept the network handle of the request.c

dThe CanSM module shall deny the [CanSM\\_SetBaudrate](#page-88-4) API request, if the NetworkHandle parameter does not match to the configured Network handles of the

dThe function [CanSM\\_SetBaudrate](#page-88-4) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter [CANSM\\_E\\_INVALID\\_NETWORK\\_-](#page-74-4)

dThe function [CanSM\\_SetBaudrate](#page-88-4) shall deny its request, if the requested CAN net-

dThe CanSM module shall deny the [CanSM\\_SetBaudrate](#page-88-4) API request, if the CanSM

dIf the function [CanSM\\_SetBaudrate](#page-88-4) is called and the CanSM module is not initialized, then this function shall call the function Det\_ReportError (ref. to

dIIf no condition is present to deny the [CanSM\\_SetBaudrate](#page-88-4) request according to [\[SWS\\_CanSM\\_00502\]](#page-89-0) and [\[SWS\\_CanSM\\_00505\]](#page-89-3), [\[SWS\\_CanSM\\_00530\]](#page-89-5), then the CanSM module shall return E\_OK and operate the process for the requested baud rate

90 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

work is not in the communication mode COMM\_FULL\_COMMUNICATION.c

[\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter [CANSM\\_E\\_UNINIT](#page-74-5).c

**8.3.7.3 CanSM\_SetEcuPassive**

d

c

*Upstream requirements:* [SRS\\_Can\\_01158](#page-19-1)

*Service Name* CanSM\_SetEcuPassive

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanSM.h

*Upstream requirements:* [SRS\\_Can\\_01158](#page-19-1)

<span id="page-90-0"></span>**8.4 Call-back notifications**

This is a list of functions provided for other modules.

<span id="page-90-2"></span>**[SWS\_CanSM\_00645]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType CanSM\_SetEcuPassive (

*Return value* Std\_ReturnType E\_OK: Request accepted

<span id="page-90-3"></span>boolean CanSM\_Passive

<span id="page-90-1"></span>**[SWS\_CanSM\_00644] Definition of API function CanSM\_SetEcuPassive**

*Parameters (in)* CanSM\_Passive TRUE: set all CanSM channels to passive, i.e. receive only

*Description* This function can be used to set all CanSM channels of the ECU to a receive only mode.

dThe CanSM module shall provide the API function [CanSM\\_SetEcuPassive](#page-90-3), if the [CanSMTxOfflineActiveSupport](#page-111-1) parameter is configured with the value TRUE.c

91 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

FALSE: set all CanSM channels back to non-passive

E\_NOT\_OK: Request not accepted

<span id="page-91-0"></span>**8.4.1 CanSM\_ControllerBusOff**

*Service Name* CanSM\_ControllerBusOff

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-91-2"></span>**[SWS\_CanSM\_00189]**

<span id="page-91-3"></span>**[SWS\_CanSM\_00190]**

[CANSM\\_E\\_UNINIT](#page-74-5).c

<span id="page-91-4"></span>**[SWS\_CanSM\_00235]**

[\[SWS\\_CanSM\\_00500\]](#page-61-0)).c

*Sync/Async* Synchronous

*Available via* CanSM\_CanIf.h

[CANSM\\_E\\_PARAM\\_CONTROLLER](#page-74-7).c

)

*Syntax* void CanSM\_ControllerBusOff (

*Reentrancy* Reentrant (only for different CanControllers)

CAN network.

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-15-15) [SRS\\_BSW\\_00333](#page-15-16)

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-15-15) [SRS\\_BSW\\_00333](#page-15-16)

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-15-15) [SRS\\_BSW\\_00333](#page-15-16)

d

c

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-15-15) [SRS\\_BSW\\_00333](#page-15-16)

<span id="page-91-5"></span>uint8 ControllerId

*Parameters (in)* ControllerId CAN controller, which detected a bus-off event

*Description* This callback function notifies the CanSM about a bus-off event on a certain CAN controller,

dIf the function [CanSM\\_ControllerBusOff](#page-91-5) gets a Controller, which is not configured as CanSMControllerId in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter

dIf the CanSM module is not initialized, when the function [CanSM\\_ControllerBu](#page-91-5)[sOff](#page-91-5) is called, then the function [CanSM\\_ControllerBusOff](#page-91-5) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter

dIf the CanSM module is initialized and the input parameter Controller is one of the CAN controllers configured with the parameter CanSMControllerId, this bus-off event shall be considered by the CAN Network state machine (ref. to

92 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

which needs to be considered with the specified bus-off recovery handling for the impacted

<span id="page-91-1"></span>**[SWS\_CanSM\_00064] Definition of callback function CanSM\_ControllerBusOff**

1.) The call context is either on interrupt level (interrupt mode) or on task level (polling

<span id="page-92-1"></span>**[SWS\_CanSM\_00396] Definition of callback function CanSM\_ControllerModeIn-**

Can\_ControllerStateType ControllerMode

ControllerMode Notified CAN controller mode

dIf the function [CanSM\\_ControllerModeIndication](#page-92-4) gets a ControllerId, which is not configured as CanSMControllerId in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with Er-

dIf the CanSM module is not initialized, when the function [CanSM\\_ControllerMod](#page-92-4)[eIndication](#page-92-4) is called, then the function [CanSM\\_ControllerModeIndication](#page-92-4) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with Er-

93 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Description* This callback shall notify the CanSM module about a CAN controller mode change.

2.) Reentrancy is necessary for multiple CAN controller usage.

<span id="page-92-0"></span>**8.4.2 CanSM\_ControllerModeIndication**

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Service Name* CanSM\_ControllerModeIndication

)

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-92-2"></span>**[SWS\_CanSM\_00397]**

<span id="page-92-3"></span>**[SWS\_CanSM\_00398]**

*Sync/Async* Synchronous

*Available via* CanSM\_CanIf.h

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

rorId parameter [CANSM\\_E\\_UNINIT](#page-74-5).c

rorId parameter [CANSM\\_E\\_PARAM\\_CONTROLLER](#page-74-7).c

*Syntax* void CanSM\_ControllerModeIndication (

*Reentrancy* Reentrant (only for different CAN controllers)

<span id="page-92-4"></span>uint8 ControllerId,

*Parameters (in)* ControllerId CAN controller, whose mode has changed

Additional remarks:

mode).

**dication**

d

c

<span id="page-93-0"></span>**8.4.3 CanSM\_TransceiverModeIndication**

*Service Name* CanSM\_TransceiverModeIndication

)

*Reentrancy* Reentrant for different CAN Transceivers

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None *Return value* None

should ignore this request.

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

rorId parameter [CANSM\\_E\\_UNINIT](#page-74-5).c

with ErrorId parameter [CANSM\\_E\\_PARAM\\_TRANSCEIVER](#page-74-8).c

<span id="page-93-2"></span>**[SWS\_CanSM\_00400]**

<span id="page-93-3"></span>**[SWS\_CanSM\_00401]**

*Sync/Async* Synchronous

*Available via* CanSM\_CanIf.h

*Upstream requirements:* [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_01142](#page-16-1)

*Syntax* void CanSM\_TransceiverModeIndication (

<span id="page-93-4"></span>uint8 TransceiverId,

CanTrcv\_TrcvModeType TransceiverMode

TransceiverMode Notified CAN transceiver mode

Note: CANTRCV\_TRCVMODE\_SLEEP state can be requested to Can\_Trcv module only by integration code and not by CanSM module. Hence when [CanSM\\_Transceiver-](#page-93-4)[ModeIndication](#page-93-4)() is invoked for CANTRCV\_TRCVMODE\_SLEEP, CanSM module

dIf the function [CanSM\\_TransceiverModeIndication](#page-93-4) gets a TransceiverId, which is not configured as CanSMTransceiverId in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3))

dIf the CanSM module is not initialized, when the function [CanSM\\_TransceiverMod](#page-93-4)[eIndication](#page-93-4) is called, then the function [CanSM\\_TransceiverModeIndication](#page-93-4) shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with Er-

94 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Description* This callback shall notify the CanSM module about a CAN transceiver mode change.

*Parameters (in)* TransceiverId CAN transceiver, whose mode has changed

**Indication**

d

c

<span id="page-93-1"></span>**[SWS\_CanSM\_00399] Definition of callback function CanSM\_TransceiverMode**

<span id="page-94-0"></span>**8.4.4 CanSM\_TxTimeoutException**

*Service Name* CanSM\_TxTimeoutException

)

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-94-2"></span>**[SWS\_CanSM\_00411]**

<span id="page-94-3"></span>**[SWS\_CanSM\_00412]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanSM\_CanIf.h

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

DET, if the CanSM module is not initialized yet.c

[CANSM\\_E\\_INVALID\\_NETWORK\\_HANDLE](#page-74-4) to the DET.c

Remarks: Reentrancy is necessary for different Channels.

*Upstream requirements:* [SRS\\_Can\\_01142,](#page-16-1) [SRS\\_Can\\_01145](#page-17-0)

*Parameters (in)* Channel Affected CAN network

<span id="page-94-4"></span>NetworkHandleType Channel

*Syntax* void CanSM\_TxTimeoutException (

**tion**

d

c

<span id="page-94-1"></span>**[SWS\_CanSM\_00410] Definition of callback function CanSM\_TxTimeoutExcep-**

*Description* This function shall notify the CanSM module, that the CanNm has detected for the affected

dThe function [CanSM\\_TxTimeoutException](#page-94-4) shall report [CANSM\\_E\\_UNINIT](#page-74-5) to the

dIf the function [CanSM\\_TxTimeoutException](#page-94-4) is referenced with a Channel, which is not configured as CanSMNetworkHandle in the CanSM configuration, it shall report

95 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

network state machine of the CanSM module.

partial CAN network a tx timeout exception, which shall be recovered within the respective

<span id="page-95-0"></span>**8.4.5 CanSM\_ClearTrcvWufFlagIndication**

*Service Name* CanSM\_ClearTrcvWufFlagIndication

*Reentrancy* Reentrant for different CAN Transceivers

<span id="page-95-4"></span>)

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-95-2"></span>**[SWS\_CanSM\_00414]**

<span id="page-95-3"></span>**[SWS\_CanSM\_00415]**

*Sync/Async* Synchronous

*Available via* CanSM\_CanIf.h

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Syntax* void CanSM\_ClearTrcvWufFlagIndication ( uint8 Transceiver

*Parameters (in)* Transceiver Requested Transceiver

notified CAN Transceiver.

[UNINIT](#page-74-5) to the DET, if the CanSM module is not initialized yet.c

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

**Indication**

d

c

<span id="page-95-1"></span>**[SWS\_CanSM\_00413] Definition of callback function CanSM\_ClearTrcvWufFlag**

*Description* This callback function shall indicate the CanIf\_ClearTrcvWufFlag API process end for the

dThe function [CanSM\\_ClearTrcvWufFlagIndication](#page-95-4) shall report [CANSM\\_E\\_-](#page-74-5)

dIf the function [CanSM\\_ClearTrcvWufFlagIndication](#page-95-4) gets a TransceiverId, which is not configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter [CANSM\\_E\\_PARAM\\_TRANSCEIVER](#page-74-8).c

96 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-96-0"></span>**8.4.6 CanSM\_CheckTransceiverWakeFlagIndication**

*Service Name* CanSM\_CheckTransceiverWakeFlagIndication

*Reentrancy* Reentrant for different CAN Transceivers

*Parameters (in)* Transceiver Requested Transceiver

CAN Transceiver.

*Syntax* void CanSM\_CheckTransceiverWakeFlagIndication ( uint8 Transceiver

**WakeFlagIndication**

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-96-2"></span>**[SWS\_CanSM\_00417]**

<span id="page-96-3"></span>**[SWS\_CanSM\_00418]**

*Sync/Async* Synchronous

*Available via* CanSM\_CanIf.h

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

d

c

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

<span id="page-96-4"></span>)

<span id="page-96-1"></span>**[SWS\_CanSM\_00416] Definition of callback function CanSM\_CheckTransceiver**

*Description* This callback function indicates the CanIf\_CheckTrcvWakeFlag API process end for the notified

dThe function [CanSM\\_CheckTransceiverWakeFlagIndication](#page-96-4) shall report

dIf the function [CanSM\\_CheckTransceiverWakeFlagIndication](#page-96-4) gets a TransceiverId, which is not configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3)) with ErrorId parameter [CANSM\\_E\\_PARAM\\_TRANSCEIVER](#page-74-8).c

97 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[CANSM\\_E\\_UNINIT](#page-74-5) to the DET, if the CanSM module is not initialized yet.c

<span id="page-97-0"></span>**8.4.7 CanSM\_ConfirmPnAvailability**

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Service Name* CanSM\_ConfirmPnAvailability

)

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-97-4"></span>**[SWS\_CanSM\_00546]**

<span id="page-97-2"></span>**[SWS\_CanSM\_00420]**

<span id="page-97-3"></span>**[SWS\_CanSM\_00421]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanSM\_CanIf.h

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

parameter (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)).c

the DET, if the CanSM module is not initialized yet.c

with ErrorId parameter [CANSM\\_E\\_PARAM\\_TRANSCEIVER](#page-74-8).c

*Syntax* void CanSM\_ConfirmPnAvailability (

<span id="page-97-5"></span>uint8 TransceiverId

**ability**

d

c

<span id="page-97-1"></span>**[SWS\_CanSM\_00419] Definition of callback function CanSM\_ConfirmPnAvail-**

*Parameters (in)* TransceiverId CAN transceiver, which was checked for PN availability

*Description* This callback function indicates that the transceiver is running in PN communication mode.

dThe function [CanSM\\_ConfirmPnAvailability](#page-97-5) shall notify the Can\_Nm module (ref. to [\[SWS\\_CanSM\\_00422\]](#page-22-4)), if it is called with a configured Transceiver as input

dThe function [CanSM\\_ConfirmPnAvailability](#page-97-5) shall report [CANSM\\_E\\_UNINIT](#page-74-5) to

dIf the function [CanSM\\_ConfirmPnAvailability](#page-97-5) gets a TransceiverId, which is not configured (ref. to [\[ECUC\\_CanSM\\_00137\]](#page-116-2)) in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3))

98 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-98-0"></span>**8.4.8 CanSM\_ConfirmCtrlPnAvailability**

*Status:* DRAFT

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-98-1"></span>**[SWS\_CanSM\_00668]**

<span id="page-98-2"></span>**[SWS\_CanSM\_00669]**

<span id="page-98-3"></span>**[SWS\_CanSM\_00670]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanSM\_CanIf.h

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

parameter (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)).c

*Upstream requirements:* [SRS\\_Can\\_01145](#page-17-0)

*Service Name* CanSM\_ConfirmCtrlPnAvailability (draft)

<span id="page-98-5"></span>)

*Syntax* void CanSM\_ConfirmCtrlPnAvailability ( uint8 ControllerId

**Tags:** atp.Status=draft

**Availability**

d

c

<span id="page-98-4"></span>**[SWS\_CanSM\_91004] Definition of callback function CanSM\_ConfirmCtrlPn**

*Parameters (in)* ControllerId CAN controller, which was checked for PN availability

*Description* This callback function indicates that the controller is running in PN communication mode.

dThe function [CanSM\\_ConfirmCtrlPnAvailability](#page-98-5) shall notify the CanNm module (ref. to [\[SWS\\_CanSM\\_00667\]](#page-23-1)), if it is called with a configured Controller as input

dThe function [CanSM\\_ConfirmCtrlPnAvailability](#page-98-5) shall report [CANSM\\_E\\_-](#page-74-5)

dIf the function [CanSM\\_ConfirmCtrlPnAvailability](#page-98-5) gets a ControllerId, which is not configured (ref. to [\[ECUC\\_CanSM\\_00141\]](#page-112-2)) in the configuration of the CanSM module, it shall call the function Det\_ReportError (ref. to [\[SWS\\_CanSM\\_91003\]](#page-101-3))

99 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[UNINIT](#page-74-5) to the DET, if the CanSM module is not initialized yet.c

with ErrorId parameter [CANSM\\_E\\_PARAM\\_CONTROLLER](#page-74-7).c

<span id="page-99-0"></span>**8.5 Scheduled functions**

<span id="page-99-1"></span>**8.5.1 CanSM\_MainFunction**

*Service Name* CanSM\_MainFunction

*Available via* SchM\_CanSM.h

<span id="page-99-2"></span>**8.6 Expected interfaces**

<span id="page-99-3"></span>**8.6.1 Mandatory Interfaces**

*Service ID [hex]* 0x05

<span id="page-99-5"></span>**[SWS\_CanSM\_00167]**

*Syntax* void CanSM\_MainFunction ( void )

*Description* Scheduled function of the CanSM

[01142](#page-16-1)

In this chapter all interfaces required from other modules are listed.

d

c

work.c

the module.

[01142](#page-16-1)

For details refer to the chapter 8.5 "Scheduled functions" in SWS\_BSWGeneral.

<span id="page-99-4"></span>**[SWS\_CanSM\_00065] Definition of scheduled function CanSM\_MainFunction** *Upstream requirements:* [SRS\\_BSW\\_00424,](#page-15-17) [SRS\\_BSW\\_00425,](#page-15-18) [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_-](#page-16-1)

*Upstream requirements:* [SRS\\_BSW\\_00424,](#page-15-17) [SRS\\_BSW\\_00425,](#page-15-18) [SRS\\_Can\\_01145,](#page-17-0) [SRS\\_Can\\_-](#page-16-1)

dThe main function of the CanSM module shall operate the effects of the CanSM state machine, which the CanSM module shall implement for each configured CAN Net-

This chapter defines all interfaces, which are required to fulfill the core functionality of

100 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-100-0"></span>**[SWS\_CanSM\_91002] Definition of mandatory interfaces required by module Can**

BswM\_CanSM\_CurrentState BswM\_CanSM.h Function called by CanSM to indicate its current

CanIf\_CheckTrcvWakeFlag CanIf.h Requests the CanIf module to check the Wake flag

CanIf\_ClearTrcvWufFlag CanIf.h Requests the CanIf module to clear the WUF flag of

CanIf\_GetPduMode CanIf.h This service reports the current mode of a

CanIf\_GetTxConfirmationState CanIf.h This service reports, if any TX confirmation has

CanIf\_SetControllerMode CanIf.h This service calls the corresponding CAN Driver

CanIf\_SetTrcvMode CanIf.h This service changes the operation mode of the

CanNm\_ConfirmPnAvailability CanNm.h Enables the PN filter functionality on the indicated

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

Although the CanIf module provides more requestable PDU modes, the CanSM module only uses the parameters CANIF\_ONLINE, CANIF\_TX\_OFFLINE\_ACTIVE and

The CANIF\_OFFLINE mode is assumed automatically by CanIf and needs not to be

101 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**8.6.1.1 Remark: Usage of CanIf\_SetPduMode**

CANIF\_TX\_OFFLINE for the call of the API CanIf\_SetPduMode.

ComM\_BusSM\_ModeIndication ComM.h Indication of the actual bus mode by the

CanIf\_SetPduMode CanIf.h This service sets the requested mode at the L-PDUs

state.

of the designated CAN transceiver.

the designated CAN transceiver.

been done for the whole CAN controller since the

service for changing of the CAN controller mode.

NM channel. Availability: The API is only available if

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

been configured then this callout shall be called.

corresponding Bus State Manager. ComM shall propagate the indicated state to the users with

of a predefined logical PDU channel.

tansceiver TransceiverId, via calling the corresponding CAN Transceiver Driver service.

CanNmGlobalPnSupport is TRUE.

means of the RTE and BswM.

requested PDU channel.

last CAN controller start.

*API Function Header File Description*

**SM** d

c

set by CanSM.

the CAN controller. Depending on necessary baud rate modifications the controller might have to reset.

This chapter defines all interfaces, which are required to fulfill an optional functionality

<span id="page-101-3"></span>**[SWS\_CanSM\_91003] Definition of optional interfaces requested by module Can**

CanIf\_SetBaudrate CanIf.h This service shall set the baud rate configuration of

In this chapter all interfaces are listed where the target functions could be configured. The target function is usually a callback function. The names of these kind of interfaces

<span id="page-101-2"></span>**[SWS\_CanSM\_00637] Definition of configurable interface <User\_GetBusOffDe-**

*Parameters (out)* delayCyclesPtr Number of CanSM base cycles to wait additionally to L1/L2 after

*Description* This callout function returns the number of CanSM base cycles to wait additionally to L1/L2

5

102 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

a BusOff occurred.

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

<span id="page-101-0"></span>**8.6.2 Optional Interfaces**

<span id="page-101-1"></span>**8.6.3 Configurable Interfaces**

is not fixed because they are configurable.

*Upstream requirements:* [SRS\\_Can\\_01144,](#page-17-1) [SRS\\_Can\\_01146](#page-18-0)

<span id="page-101-4"></span>NetworkHandleType network, uint8\* delayCyclesPtr

*Parameters (in)* network CAN network where a BusOff occurred.

after a BusOff occurred.

**8.6.3.1 <User\_GetBusOffDelay>**

*Service Name* <User\_GetBusOffDelay>

*Sync/Async* Synchronous

*Parameters (inout)* None

*Return value* None

*Syntax* void <User\_GetBusOffDelay> (

)

*Reentrancy* Reentrant for different networks

of the module.

**SM** d

c

**lay>**

d

4

103 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

*Available via* Configuration parameter CanSM/CanSMGeneral/CanSMGetBusOffDelayHeader

c

<span id="page-103-0"></span>**9 Sequence diagrams**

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

104 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

:E\_OK

CanIf\_SetControllerMode(Std\_ReturnType, uint8,

:E\_OK

CanIf\_SetControllerMode(return, ControllerId, ControllerMode:

CanSM\_ControllerModeIndication(ControllerId, ControllerMode:=CAN\_CS\_STARTED)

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

<span id="page-103-1"></span>**9.1 Sequence diagram CanSm\_StartCanController**

«module» CanIf

---  -

--

  -

 ---

<span id="page-104-0"></span>**9.2 Sequence diagram CanSm\_StopCanController**

«module» CanSM

[CAN controller mode change performed synchronously]

loop CanSm\_StopCanControllerLoop1

[Do for every configured CAN controller of the CAN network]

[Do for every configured CAN controller of the CAN network]

[Wait for CAN\_CS\_STOPPED indication for all CAN controllers of the CAN network]

:E\_OK

CanIf\_SetControllerMode(Std\_ReturnType, uint8, Can\_ControllerStateType)

CanSM\_ControllerModeIndication(ControllerId, ControllerMode:=CAN\_CS\_STOPPED)

**Figure 9.2: CanSm\_StopCanController**

105 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

CanSM\_ControllerModeIndication(ControllerId, ControllerMode:=CAN\_CS\_STOPPED)

CanIf\_SetControllerMode(return, ControllerId, ControllerMode:=CAN\_CS\_STOPPED)

:E\_OK

[CAN controller mode change performed asynchronously]

loop CanSm\_StopCanControllerLoop2

loop CanSm\_StopCanControllerLoop3

alt CanSm\_StopCanControllerVariants

AUTOSAR CP R24-11

-

  !   " #\$%\$%& 

 - -

 

  -

<span id="page-105-0"></span>**10 Configuration specification**

<span id="page-105-1"></span>**10.1 How to read this chapter**

**Module Name** CanSM

**Post-Build Variant Support** true

CanSM.

SWS\_BSWGeneral.

<span id="page-105-3"></span>**10.2.1 CanSM**

**Included Containers**

c

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-105-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-105-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters of the CanSM module. The detailed meanings of the parameters is described in chapter [7](#page-20-0) and chapter [8.](#page-78-0)

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[CanSMConfiguration](#page-106-3) 1 This container contains the global parameters of the CanSM and

106 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

[CanSMGeneral](#page-107-2) 1 Container for general pre-compile parameters of the CanSM module

configuration.

<span id="page-105-4"></span>sub containers, which are for the CAN network specific

intend to leave Chapter [10.1](#page-105-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-118-0) specifies published information of the module CanSM.

<span id="page-105-2"></span>**10.2 Containers and configuration parameters**

**[ECUC\_CanSM\_00351] Definition of EcucModuleDef CanSM** d

**Description** Configuration of the CanSM module

**Container Name Multiplicity Scope / Dependency**

**[ECUC\_CanSM\_00123] Definition of EcucParamConfContainerDef CanSMCon-**

**Description** This container contains the global parameters of the CanSM and sub containers, which are for the CAN network specific configuration.

[CanSMManagerNetwork](#page-112-3) 1..\* This container contains the CAN network specific parameters of

<span id="page-106-2"></span>**[ECUC\_CanSM\_00335] Definition of EcucIntegerParamDef CanSMModeRequest**

**Description** Specifies the maximal amount of mode request repetitions without a respective mode

to the Det and tries to go back to no communication.

107 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-106-3"></span><span id="page-106-1"></span>each CAN network

indication from the CanIf module until the CanSM module reports a Development Error

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanSMModeRequestRepetitionMax

**Parent Container** [CanSMConfiguration](#page-106-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

[CanSMModeRequestRepetitionMax](#page-106-1) 1 [\[ECUC\\_CanSM\\_00335\]](#page-106-2) [CanSMModeRequestRepetitionTime](#page-107-3) 1 [\[ECUC\\_CanSM\\_00336\]](#page-107-1)

<span id="page-106-0"></span>**10.2.2 CanSMConfiguration**

**Parent Container** [CanSM](#page-105-4)

**Container Name** CanSMConfiguration

**figuration** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**RepetitionMax** d

c

c

<span id="page-107-1"></span>**[ECUC\_CanSM\_00336] Definition of EcucFloatParamDef CanSMModeRequest**

**[ECUC\_CanSM\_00314] Definition of EcucParamConfContainerDef CanSMGen-**

108 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Description** Container for general pre-compile parameters of the CanSM module

[CanSMDevErrorDetect](#page-108-1) 1 [\[ECUC\\_CanSM\\_00133\]](#page-108-2) [CanSMGetBusOffDelayFunction](#page-108-0) 0..1 [\[ECUC\\_CanSM\\_00347\]](#page-108-3) [CanSMGetBusOffDelayHeader](#page-109-0) 0..1 [\[ECUC\\_CanSM\\_00348\]](#page-109-1) [CanSMMainFunctionTimePeriod](#page-109-2) 1 [\[ECUC\\_CanSM\\_00312\]](#page-109-3) [CanSMPncSupport](#page-110-1) 0..1 [\[ECUC\\_CanSM\\_00344\]](#page-110-2) [CanSMSetBaudrateApi](#page-110-0) 0..1 [\[ECUC\\_CanSM\\_00343\]](#page-110-3) [CanSMTxOfflineActiveSupport](#page-111-1) 0..1 [\[ECUC\\_CanSM\\_00349\]](#page-111-2) [CanSMVersionInfoApi](#page-111-3) 1 [\[ECUC\\_CanSM\\_00311\]](#page-111-4)

**Parameter Name Multiplicity ECUC ID**

<span id="page-107-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-107-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Description** Specifies in which time duration the CanSM module shall repeat mode change requests by using the API of the CanIf module.

**RepetitionTime** d

**Parameter Name** CanSMModeRequestRepetitionTime

**Parent Container** [CanSMConfiguration](#page-106-3)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** CanSMGeneral **Parent Container** [CanSM](#page-105-4)

**Value Configuration Class**

<span id="page-107-0"></span>**10.2.3 CanSMGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**eral** d

<span id="page-108-2"></span>**[ECUC\_CanSM\_00133] Definition of EcucBooleanParamDef CanSMDevErrorDe-**

<span id="page-108-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-108-3"></span>**[ECUC\_CanSM\_00347] Definition of EcucFunctionNameDef CanSMGetBusOff**

**Description** This parameter configures the name of the <User\_GetBusOffDelay> callout function,

called for channels where CanSMEnableBusOffDelay is enabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

109 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-108-0"></span>which is used by CanSM to acquire an additional L1/L2 delay time. This function is only

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**tect** d

c

c

**Parameter Name** CanSMDevErrorDetect **Parent Container** [CanSMGeneral](#page-107-2)

**Type** EcucBooleanParamDef

**Parameter Name** CanSMGetBusOffDelayFunction

**Multiplicity** 1

**Value Configuration Class**

**DelayFunction** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanSMGeneral](#page-107-2)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-109-1"></span>**[ECUC\_CanSM\_00348] Definition of EcucStringParamDef CanSMGetBusOffDe-**

**Description** This parameter configures the header file containing the prototype of the <User\_Get

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-109-2"></span>**Post-build time** –

<span id="page-109-3"></span>**[ECUC\_CanSM\_00312] Definition of EcucFloatParamDef CanSMMainFunction**

**Description** This parameter defines the cycle time of the function CanSM\_MainFunction in seconds

**Link time** –

**Post-build time** –

110 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-109-0"></span>BusOffDelay> callout function.

**layHeader** d

**Parameter Name** CanSMGetBusOffDelayHeader

**Parent Container** [CanSMGeneral](#page-107-2)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [CanSMGeneral](#page-107-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanSMMainFunctionTimePeriod

**Value Configuration Class**

**TimePeriod** d

c

c

<span id="page-110-2"></span>**[ECUC\_CanSM\_00344] Definition of EcucBooleanParamDef CanSMPncSupport**

**Description** Enables or disables support of partial networking. False: Partial Networking is disabled

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter shall be available only if ComMPncSupport is enabled in

<span id="page-110-0"></span>Can\_SetBaudrate API shall be supported. Otherwise the API is not supported.

<span id="page-110-1"></span>True: Partial Networking is enabled

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-110-3"></span>**[ECUC\_CanSM\_00343] Definition of EcucBooleanParamDef CanSMSetBaudrate**

**Description** The support of the Can\_SetBaudrate API is optional. If this parameter is set to true the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

111 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

d

c

c

**Api** d

**Parameter Name** CanSMPncSupport **Parent Container** [CanSMGeneral](#page-107-2)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanSMSetBaudrateApi **Parent Container** [CanSMGeneral](#page-107-2)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

ComM

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-111-2"></span>**[ECUC\_CanSM\_00349] Definition of EcucBooleanParamDef CanSMTxOfflineAc-**

**Description** Determines whether the ECU passive feature is supported by CanSM. True: Enabled

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Activate/Deactivate the version information API (CanSM\_GetVersionInfo).

**Link time** –

**Post-build time** –

**[ECUC\_CanSM\_00338] Definition of EcucParamConfContainerDef CanSMCon-**

112 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

dependency: CanIfTxOfflineActiveSupport

<span id="page-111-4"></span>**[ECUC\_CanSM\_00311] Definition of EcucBooleanParamDef CanSMVersionInfo**

**Pre-compile time** X All Variants

<span id="page-111-3"></span>true: version information API activated false: version information API deactivated

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**tiveSupport** d

**Parameter Name** CanSMTxOfflineActiveSupport

<span id="page-111-1"></span>False: Disabled

**Parent Container** [CanSMGeneral](#page-107-2)

**Scope / Dependency** scope: local

**Parameter Name** CanSMVersionInfoApi **Parent Container** [CanSMGeneral](#page-107-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-111-0"></span>**10.2.4 CanSMManagerNetwork**

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**troller** d

**Api** d

<span id="page-112-4"></span>**Container Name** CanSMController **Parent Container** [CanSMManagerNetwork](#page-112-3)

**Parameter Name** CanSMControllerId **Parent Container** [CanSMController](#page-112-4)

**Type** Symbolic name reference to CanIfCtrlCfg

<span id="page-112-3"></span>dependency: CanIf

**Parameter Name Multiplicity ECUC ID**

[CanSMBorCounterL1ToL2](#page-113-2) 1 [\[ECUC\\_CanSM\\_00131\]](#page-113-3) [CanSMBorTimeL1](#page-113-0) 1 [\[ECUC\\_CanSM\\_00128\]](#page-113-1) [CanSMBorTimeL2](#page-114-2) 1 [\[ECUC\\_CanSM\\_00129\]](#page-114-1) [CanSMBorTimeTxEnsured](#page-114-3) 1 [\[ECUC\\_CanSM\\_00130\]](#page-114-0) [CanSMBorTxConfirmationPolling](#page-115-2) 1 [\[ECUC\\_CanSM\\_00339\]](#page-115-0) [CanSMEnableBusOffDelay](#page-115-1) 0..1 [\[ECUC\\_CanSM\\_00346\]](#page-115-3)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** CanSMManagerNetwork **Parent Container** [CanSMConfiguration](#page-106-3)

**Value Configuration Class**

**agerNetwork** d

**Configuration Parameters**

**Included Parameters**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** This container contains the controller IDs assigned to a CAN network.

[CanSMControllerId](#page-112-1) 1 [\[ECUC\\_CanSM\\_00141\]](#page-112-2)

<span id="page-112-2"></span>**[ECUC\_CanSM\_00141] Definition of EcucReferenceDef CanSMControllerId** d

**Description** Unique handle to identify one certain CAN controller. Reference to one of the CAN controllers managed by the CanIf module.

<span id="page-112-0"></span>**[ECUC\_CanSM\_00126] Definition of EcucParamConfContainerDef CanSMMan-**

**Description** This container contains the CAN network specific parameters of each CAN network

5

113 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-112-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

4

[CanSMController](#page-112-4) 1..\* This container contains the controller IDs assigned to a CAN network. [CanSMDemEventParameterRefs](#page-117-2) 0..1 Container for the references to DemEventParameter elements

<span id="page-113-3"></span>**[ECUC\_CanSM\_00131] Definition of EcucIntegerParamDef CanSMBorCounter**

**Description** This threshold defines the count of bus-offs until the bus-off recovery switches from

<span id="page-113-1"></span>**[ECUC\_CanSM\_00128] Definition of EcucFloatParamDef CanSMBorTimeL1** d

**Description** This time parameter defines in seconds the duration of the bus-off recovery time in

5

114 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-113-0"></span>level 1 (short recovery time).

<span id="page-113-2"></span>level 1 (short recovery time) to level 2 (long recovery time).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanSMBorCounterL1ToL2 **Parent Container** [CanSMManagerNetwork](#page-112-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanSMBorTimeL1 **Parent Container** [CanSMManagerNetwork](#page-112-3)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** –

[CanSMComMNetworkHandleRef](#page-116-3) 1 [\[ECUC\\_CanSM\\_00161\]](#page-116-4) [CanSMTransceiverId](#page-116-1) 0..1 [\[ECUC\\_CanSM\\_00137\]](#page-116-2)

**Included Parameters**

**Included Containers**

c

c

**L1ToL2** d

4

<span id="page-114-1"></span>**[ECUC\_CanSM\_00129] Definition of EcucFloatParamDef CanSMBorTimeL2** d

**Description** This time parameter defines in seconds the duration of the bus-off recovery time in

<span id="page-114-0"></span>**[ECUC\_CanSM\_00130] Definition of EcucFloatParamDef CanSMBorTimeTxEn-**

**Description** This parameter defines in seconds the duration of the bus-off event check. This check

the COM module, ComTxModeTimePeriod).

5

115 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

<span id="page-114-2"></span>level 2 (long recovery time).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-114-3"></span>assesses, if the recovery has been successful after the recovery reenables the transmit path. If a new bus-off occurs during this time period, the CanSM assesses this bus-off as sequential bus-off without successful recovery. Because a bus-off only can be detected, when PDUs are transmitted, the time has to be great enough to ensure that PDUs are transmitted again (e. g. time period of the fastest cyclic transmitted PDU of

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanSMBorTimeL2 **Parent Container** [CanSMManagerNetwork](#page-112-3)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** CanSMBorTimeTxEnsured **Parent Container** [CanSMManagerNetwork](#page-112-3)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Value Configuration Class**

**Value Configuration Class**

c

c

**sured** d

4

<span id="page-115-0"></span>**[ECUC\_CanSM\_00339] Definition of EcucBooleanParamDef CanSMBorTxConfir-**

**Description** This parameter shall configure, if the CanSM polls the CanIf\_GetTxConfirmationState

**Pre-compile time** X All Variants

Ensured parameter for this decision.

**Link time** –

<span id="page-115-1"></span>**Post-build time** –

<span id="page-115-3"></span>**[ECUC\_CanSM\_00346] Definition of EcucBooleanParamDef CanSMEnableBus**

**Description** This parameter defines if the <User\_GetBusOffDelay> shall be called for this network.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

116 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: CANSM\_BOR\_TX\_CONFIRMATION\_POLLING disabled

<span id="page-115-2"></span>API to decide the bus-off state to be recovered instead of using the CanSMBorTimeTx

**Scope / Dependency** scope: local

**Parameter Name** CanSMBorTxConfirmationPolling

**Parent Container** [CanSMManagerNetwork](#page-112-3)

**Type** EcucBooleanParamDef

**Parameter Name** CanSMEnableBusOffDelay **Parent Container** [CanSMManagerNetwork](#page-112-3)

**Type** EcucBooleanParamDef

c

c

c

**OffDelay** d

**mationPolling** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

<span id="page-116-4"></span>**[ECUC\_CanSM\_00161] Definition of EcucReferenceDef CanSMComMNetwork**

**Description** Unique handle to identify one certain CAN network. Reference to one of the network

<span id="page-116-2"></span>**[ECUC\_CanSM\_00137] Definition of EcucReferenceDef CanSMTransceiverId** d

**Description** ID of the CAN transceiver assigned to the configured network handle. Reference to one of the transceivers managed by the CanIf module.

**[ECUC\_CanSM\_00127] Definition of EcucParamConfContainerDef CanSMDem**

117 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-116-3"></span>handles configured for the ComM.

**HandleRef** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanSMTransceiverId **Parent Container** [CanSMManagerNetwork](#page-112-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-116-0"></span>**10.2.5 CanSMDemEventParameterRefs**

**Multiplicity Configuration Class**

**Value Configuration Class**

**EventParameterRefs** d

**Value Configuration Class**

c

c

**Parameter Name** CanSMComMNetworkHandleRef **Parent Container** [CanSMManagerNetwork](#page-112-3)

**Type** Symbolic name reference to ComMChannel

**Type** Symbolic name reference to CanIfTrcvCfg

dependency: CanIf

<span id="page-116-1"></span>dependency: ComM

**Container Name** CanSMDemEventParameterRefs **Parent Container** [CanSMManagerNetwork](#page-112-3)

**Parameter Name** CANSM\_E\_BUS\_OFF

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**QUEST\_TIMEOUT** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true

**Parent Container** [CanSMDemEventParameterRefs](#page-117-2)

**Type** Symbolic name reference to DemEventParameter

dependency: Dem

**Parameter Name** CANSM\_E\_MODE\_REQUEST\_TIMEOUT

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [CanSMDemEventParameterRefs](#page-117-2)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** Container for the references to DemEventParameter elements which shall be invoked

<span id="page-117-1"></span>**[ECUC\_CanSM\_00070] Definition of EcucReferenceDef CANSM\_E\_BUS\_OFF** d

**Description** Reference to configured DEM event to report bus off errors for this CAN network.

<span id="page-117-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-117-4"></span>**[ECUC\_CanSM\_00352] Definition of EcucReferenceDef CANSM\_E\_MODE\_RE-**

**Description** Reference to configured DEM event to report bus off errors for this CAN network.

<span id="page-117-3"></span>5

118 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

vendor-specific error references.

[CANSM\\_E\\_BUS\\_OFF](#page-117-0) 0..1 [\[ECUC\\_CanSM\\_00070\]](#page-117-1) [CANSM\\_E\\_MODE\\_REQUEST\\_TIMEOUT](#page-117-3) 0..1 [\[ECUC\\_CanSM\\_00352\]](#page-117-4)

**Parameter Name Multiplicity ECUC ID**

<span id="page-117-2"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

4

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

119 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

dependency: Dem

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-118-0"></span>**10.3 Published Information**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

<span id="page-119-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00395, SRS\_BSW\_-

dThe following requirements are not applicable to this specification, because they are either general BSW requirements, which apply to all BSW modules and not only espe-

120 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

00471, SRS\_BSW\_00472

cially to the CanSM module or they are not applicable at all.c

00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_- 00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00004, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00323, SRS\_BSW\_- 00339, [SRS\\_BSW\\_00369,](#page-15-12) SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_- 00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00396, SRS\_BSW\_- 00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00402, SRS\_BSW\_00409, SRS\_BSW\_00419, SRS\_BSW\_00450, SRS\_BSW\_- 00451, SRS\_BSW\_00452, SRS\_BSW\_00458, SRS\_BSW\_00461, SRS\_BSW\_00467, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_-

**[SWS\_CanSM\_NA\_00001]**

*Upstream requirements:* SRS\_Can\_01001, SRS\_Can\_01002, SRS\_Can\_01003, SRS\_Can\_-

dThe following requirements are not applicable to this specification, because they are either general BSW requirements, which apply to all BSW modules and not only espe-

121 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

01004, SRS\_Can\_01005, SRS\_Can\_01006, SRS\_Can\_01007, SRS\_- Can\_01008, SRS\_Can\_01009, SRS\_Can\_01011, SRS\_Can\_01013, SRS\_Can\_01014, SRS\_Can\_01015, SRS\_Can\_01016, SRS\_Can\_- 01018, SRS\_Can\_01020, SRS\_Can\_01021, SRS\_Can\_01022, SRS\_- Can\_01023, SRS\_Can\_01027, SRS\_Can\_01028, SRS\_Can\_01029, SRS\_Can\_01032, SRS\_Can\_01033, SRS\_Can\_01034, SRS\_Can\_- 01035, SRS\_Can\_01036, SRS\_Can\_01037, SRS\_Can\_01038, SRS\_- Can\_01039, SRS\_Can\_01041, SRS\_Can\_01042, SRS\_Can\_01043, SRS\_Can\_01045, SRS\_Can\_01049, SRS\_Can\_01051, SRS\_Can\_- 01053, SRS\_Can\_01054, SRS\_Can\_01055, SRS\_Can\_01058, SRS\_- Can\_01059, SRS\_Can\_01060, SRS\_Can\_01061, SRS\_Can\_01062, SRS\_Can\_01065, SRS\_Can\_01066, SRS\_Can\_01068, SRS\_Can\_- 01069, SRS\_Can\_01071, SRS\_Can\_01073, SRS\_Can\_01074, SRS\_- Can\_01075, SRS\_Can\_01076, SRS\_Can\_01078, SRS\_Can\_01079, SRS\_Can\_01081, SRS\_Can\_01082, SRS\_Can\_01086, SRS\_Can\_- 01090, SRS\_Can\_01091, SRS\_Can\_01095, SRS\_Can\_01096, SRS\_- Can\_01097, SRS\_Can\_01098, SRS\_Can\_01099, SRS\_Can\_01100, SRS\_Can\_01101, SRS\_Can\_01103, SRS\_Can\_01107, SRS\_Can\_- 01108, SRS\_Can\_01109, SRS\_Can\_01110, SRS\_Can\_01111, SRS\_- Can\_01112, SRS\_Can\_01114, SRS\_Can\_01115, SRS\_Can\_01116, SRS\_Can\_01121, SRS\_Can\_01122, SRS\_Can\_01125, SRS\_Can\_- 01126, SRS\_Can\_01129, SRS\_Can\_01130, SRS\_Can\_01131, SRS\_- Can\_01132, SRS\_Can\_01134, SRS\_Can\_01135, SRS\_Can\_01136, SRS\_Can\_01138, SRS\_Can\_01139, SRS\_Can\_01140, SRS\_Can\_- 01141, SRS\_Can\_01143, SRS\_Can\_01147, SRS\_Can\_01148, SRS\_- Can\_01149, SRS\_Can\_01151, SRS\_Can\_01153, SRS\_Can\_01154, SRS\_Can\_01155, SRS\_Can\_01156, SRS\_Can\_01157, SRS\_Can\_- 01159, SRS\_Can\_01160, SRS\_Can\_01161, SRS\_Can\_01162, SRS\_-

**[SWS\_CanSM\_NA\_00002]**

Can\_01163

cially to the CanSM module or they are not applicable at all.c

*Upstream requirements:* SRS\_ModeMgm\_00049, SRS\_ModeMgm\_09028, SRS\_ModeMgm\_-

09253, SRS\_ModeMgm\_09255, SRS\_ModeMgm\_09256

dThe following requirements are not applicable to this specification, because they are either general BSW requirements, which apply to all BSW modules and not only espe-

122 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

cially to the CanSM module or they are not applicable at all.c

09071, SRS\_ModeMgm\_09078, SRS\_ModeMgm\_09080, SRS\_- ModeMgm\_09081, SRS\_ModeMgm\_09083, SRS\_ModeMgm\_09085, SRS\_ModeMgm\_09087, SRS\_ModeMgm\_09089, SRS\_ModeMgm\_- 09090, SRS\_ModeMgm\_09106, SRS\_ModeMgm\_09107, SRS\_- ModeMgm\_09109, SRS\_ModeMgm\_09110, SRS\_ModeMgm\_09112, SRS\_ModeMgm\_09125, SRS\_ModeMgm\_09132, SRS\_ModeMgm\_- 09133, SRS\_ModeMgm\_09141, SRS\_ModeMgm\_09143, SRS\_- ModeMgm\_09149, SRS\_ModeMgm\_09155, SRS\_ModeMgm\_09156, SRS\_ModeMgm\_09157, SRS\_ModeMgm\_09158, SRS\_ModeMgm\_- 09159, SRS\_ModeMgm\_09160, SRS\_ModeMgm\_09161, SRS\_- ModeMgm\_09162, SRS\_ModeMgm\_09163, SRS\_ModeMgm\_09168, SRS\_ModeMgm\_09169, SRS\_ModeMgm\_09172, SRS\_ModeMgm\_- 09174, SRS\_ModeMgm\_09175, SRS\_ModeMgm\_09176, SRS\_- ModeMgm\_09177, SRS\_ModeMgm\_09178, SRS\_ModeMgm\_09179, SRS\_ModeMgm\_09180, SRS\_ModeMgm\_09182, SRS\_ModeMgm\_- 09183, SRS\_ModeMgm\_09184, SRS\_ModeMgm\_09207, SRS\_- ModeMgm\_09220, SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222, SRS\_ModeMgm\_09223, SRS\_ModeMgm\_09225, SRS\_ModeMgm\_- 09226, SRS\_ModeMgm\_09228, SRS\_ModeMgm\_09229, SRS\_- ModeMgm\_09230, SRS\_ModeMgm\_09231, SRS\_ModeMgm\_09232, SRS\_ModeMgm\_09240, SRS\_ModeMgm\_09241, SRS\_ModeMgm\_- 09243, SRS\_ModeMgm\_09244, SRS\_ModeMgm\_09245, SRS\_- ModeMgm\_09246, SRS\_ModeMgm\_09247, SRS\_ModeMgm\_09248, SRS\_ModeMgm\_09249, SRS\_ModeMgm\_09250, SRS\_ModeMgm\_-

**[SWS\_CanSM\_NA\_00003]**

<span id="page-122-0"></span>**B Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

none

none

<span id="page-122-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-122-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-122-4"></span>**B.1.3 Deleted Specification Items in R24-11**

**TOSAR Release R23-11**

<span id="page-122-6"></span>**B.2.1 Added Specification Items in R23-11**

**Number Heading**

**Number Heading**

[SWS\_CanSM\_-

[\[SWS\\_CanSM\\_-](#page-14-4)

[\[SWS\\_CanSM\\_-](#page-80-3)

[\[SWS\\_CanSM\\_-](#page-87-2)

[\[SWS\\_CanSM\\_-](#page-81-2)

[\[SWS\\_CanSM\\_-](#page-83-4)

[\[SWS\\_CanSM\\_-](#page-91-1)

[00008\]](#page-14-4)

[00023\]](#page-80-3)

[00024\]](#page-87-2)

[00062\]](#page-81-2)

[00063\]](#page-83-4)

[00064\]](#page-91-1)

00652]

<span id="page-122-1"></span>**B.1 Traceable item history of this document according to AU-**

**Table B.1: Deleted Specification Items in R24-11**

<span id="page-122-5"></span>**B.2 Traceable item history of this document according to AU-**

Definition of API function CanSM\_Init

Definition of API function CanSM\_GetVersionInfo

Definition of API function CanSM\_RequestComMode

Definition of API function CanSM\_GetCurrentComMode

Definition of callback function CanSM\_ControllerBusOff

5

123 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

4

Definition of scheduled function CanSM\_MainFunction

Definition of imported datatypes of module CanSM

5

124 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-99-4)

[\[SWS\\_CanSM\\_-](#page-99-5)

[\[SWS\\_CanSM\\_-](#page-82-1)

[\[SWS\\_CanSM\\_-](#page-82-2)

[\[SWS\\_CanSM\\_-](#page-82-0)

[\[SWS\\_CanSM\\_-](#page-84-1)

[\[SWS\\_CanSM\\_-](#page-84-2)

[\[SWS\\_CanSM\\_-](#page-84-3)

[\[SWS\\_CanSM\\_-](#page-91-2)

[\[SWS\\_CanSM\\_-](#page-91-3)

[\[SWS\\_CanSM\\_-](#page-91-4)

[\[SWS\\_CanSM\\_-](#page-78-6)

[\[SWS\\_CanSM\\_-](#page-22-0)

[\[SWS\\_CanSM\\_-](#page-22-1)

[\[SWS\\_CanSM\\_-](#page-83-1)

[\[SWS\\_CanSM\\_-](#page-22-2)

[\[SWS\\_CanSM\\_-](#page-84-4)

[\[SWS\\_CanSM\\_-](#page-82-3)

[\[SWS\\_CanSM\\_-](#page-82-4)

[\[SWS\\_CanSM\\_-](#page-83-2)

[\[SWS\\_CanSM\\_-](#page-83-3)

[\[SWS\\_CanSM\\_-](#page-88-0)

[00065\]](#page-99-4)

[00167\]](#page-99-5)

[00182\]](#page-82-1)

[00183\]](#page-82-2)

[00184\]](#page-82-0)

[00186\]](#page-84-1)

[00187\]](#page-84-2)

[00188\]](#page-84-3)

[00189\]](#page-91-2)

[00190\]](#page-91-3)

[00235\]](#page-91-4)

[00243\]](#page-78-6)

[00266\]](#page-22-0)

[00278\]](#page-22-1)

[00282\]](#page-83-1)

[00284\]](#page-22-2)

[00360\]](#page-84-4)

[00369\]](#page-82-3)

[00370\]](#page-82-4)

[00371\]](#page-83-2)

[00372\]](#page-83-3)

[00374\]](#page-88-0)

4

Definition of callback function CanSM\_ControllerModeIndication

Definition of callback function CanSM\_TransceiverModeIndication

Definition of callback function CanSM\_TxTimeoutException

Definition of callback function CanSM\_ClearTrcvWufFlagIndication

Definition of callback function CanSM\_ConfirmPnAvailability

5

125 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

Definition of callback function CanSM\_CheckTransceiverWakeFlagIndication

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-22-3)

[\[SWS\\_CanSM\\_-](#page-92-1)

[\[SWS\\_CanSM\\_-](#page-92-2)

[\[SWS\\_CanSM\\_-](#page-92-3)

[\[SWS\\_CanSM\\_-](#page-93-1)

[\[SWS\\_CanSM\\_-](#page-93-2)

[\[SWS\\_CanSM\\_-](#page-93-3)

[\[SWS\\_CanSM\\_-](#page-94-1)

[\[SWS\\_CanSM\\_-](#page-94-2)

[\[SWS\\_CanSM\\_-](#page-94-3)

[\[SWS\\_CanSM\\_-](#page-95-1)

[\[SWS\\_CanSM\\_-](#page-95-2)

[\[SWS\\_CanSM\\_-](#page-95-3)

[\[SWS\\_CanSM\\_-](#page-96-1)

[\[SWS\\_CanSM\\_-](#page-96-2)

[\[SWS\\_CanSM\\_-](#page-96-3)

[\[SWS\\_CanSM\\_-](#page-97-1)

[\[SWS\\_CanSM\\_-](#page-97-2)

[\[SWS\\_CanSM\\_-](#page-97-3)

[\[SWS\\_CanSM\\_-](#page-22-4)

[\[SWS\\_CanSM\\_-](#page-24-4)

[\[SWS\\_CanSM\\_-](#page-24-6)

[00385\]](#page-22-3)

[00396\]](#page-92-1)

[00397\]](#page-92-2)

[00398\]](#page-92-3)

[00399\]](#page-93-1)

[00400\]](#page-93-2)

[00401\]](#page-93-3)

[00410\]](#page-94-1)

[00411\]](#page-94-2)

[00412\]](#page-94-3)

[00413\]](#page-95-1)

[00414\]](#page-95-2)

[00415\]](#page-95-3)

[00416\]](#page-96-1)

[00417\]](#page-96-2)

[00418\]](#page-96-3)

[00419\]](#page-97-1)

[00420\]](#page-97-2)

[00421\]](#page-97-3)

[00422\]](#page-22-4)

[00423\]](#page-24-4)

[00424\]](#page-24-6)

4

5

126 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-25-4)

[\[SWS\\_CanSM\\_-](#page-26-3)

[\[SWS\\_CanSM\\_-](#page-26-4)

[\[SWS\\_CanSM\\_-](#page-22-5)

[\[SWS\\_CanSM\\_-](#page-27-3)

[\[SWS\\_CanSM\\_-](#page-27-4)

[\[SWS\\_CanSM\\_-](#page-27-5)

[\[SWS\\_CanSM\\_-](#page-29-2)

[\[SWS\\_CanSM\\_-](#page-30-3)

[\[SWS\\_CanSM\\_-](#page-29-3)

[\[SWS\\_CanSM\\_-](#page-28-2)

[\[SWS\\_CanSM\\_-](#page-35-0)

[\[SWS\\_CanSM\\_-](#page-35-1)

[\[SWS\\_CanSM\\_-](#page-37-0)

[\[SWS\\_CanSM\\_-](#page-37-1)

[\[SWS\\_CanSM\\_-](#page-37-2)

[\[SWS\\_CanSM\\_-](#page-38-0)

[\[SWS\\_CanSM\\_-](#page-38-1)

[\[SWS\\_CanSM\\_-](#page-37-3)

[\[SWS\\_CanSM\\_-](#page-38-2)

[\[SWS\\_CanSM\\_-](#page-39-0)

[\[SWS\\_CanSM\\_-](#page-39-1)

[00425\]](#page-25-4)

[00426\]](#page-26-3)

[00427\]](#page-26-4)

[00428\]](#page-22-5)

[00429\]](#page-27-3)

[00430\]](#page-27-4)

[00431\]](#page-27-5)

[00432\]](#page-29-2)

[00433\]](#page-30-3)

[00434\]](#page-29-3)

[00435\]](#page-28-2)

[00436\]](#page-35-0)

[00437\]](#page-35-1)

[00438\]](#page-37-0)

[00439\]](#page-37-1)

[00440\]](#page-37-2)

[00441\]](#page-38-0)

[00442\]](#page-38-1)

[00443\]](#page-37-3)

[00444\]](#page-38-2)

[00445\]](#page-39-0)

[00446\]](#page-39-1)

4

5

127 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-39-2)

[\[SWS\\_CanSM\\_-](#page-39-3)

[\[SWS\\_CanSM\\_-](#page-40-0)

[\[SWS\\_CanSM\\_-](#page-40-1)

[\[SWS\\_CanSM\\_-](#page-40-2)

[\[SWS\\_CanSM\\_-](#page-41-0)

[\[SWS\\_CanSM\\_-](#page-41-1)

[\[SWS\\_CanSM\\_-](#page-41-2)

[\[SWS\\_CanSM\\_-](#page-42-0)

[\[SWS\\_CanSM\\_-](#page-42-1)

[\[SWS\\_CanSM\\_-](#page-42-2)

[\[SWS\\_CanSM\\_-](#page-42-3)

[\[SWS\\_CanSM\\_-](#page-43-0)

[\[SWS\\_CanSM\\_-](#page-43-1)

[\[SWS\\_CanSM\\_-](#page-43-2)

[\[SWS\\_CanSM\\_-](#page-44-0)

[\[SWS\\_CanSM\\_-](#page-46-0)

[\[SWS\\_CanSM\\_-](#page-46-1)

[\[SWS\\_CanSM\\_-](#page-46-2)

[\[SWS\\_CanSM\\_-](#page-47-0)

[\[SWS\\_CanSM\\_-](#page-47-1)

[\[SWS\\_CanSM\\_-](#page-47-2)

[00447\]](#page-39-2)

[00448\]](#page-39-3)

[00449\]](#page-40-0)

[00450\]](#page-40-1)

[00451\]](#page-40-2)

[00452\]](#page-41-0)

[00453\]](#page-41-1)

[00454\]](#page-41-2)

[00455\]](#page-42-0)

[00456\]](#page-42-1)

[00457\]](#page-42-2)

[00458\]](#page-42-3)

[00459\]](#page-43-0)

[00460\]](#page-43-1)

[00461\]](#page-43-2)

[00462\]](#page-44-0)

[00464\]](#page-46-0)

[00465\]](#page-46-1)

[00466\]](#page-46-2)

[00467\]](#page-47-0)

[00468\]](#page-47-1)

[00469\]](#page-47-2)

4

5

128 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-48-0)

[\[SWS\\_CanSM\\_-](#page-48-1)

[\[SWS\\_CanSM\\_-](#page-48-2)

[\[SWS\\_CanSM\\_-](#page-49-0)

[\[SWS\\_CanSM\\_-](#page-49-1)

[\[SWS\\_CanSM\\_-](#page-49-2)

[\[SWS\\_CanSM\\_-](#page-50-0)

[\[SWS\\_CanSM\\_-](#page-50-1)

[\[SWS\\_CanSM\\_-](#page-50-2)

[\[SWS\\_CanSM\\_-](#page-51-1)

[\[SWS\\_CanSM\\_-](#page-54-1)

[\[SWS\\_CanSM\\_-](#page-55-0)

[\[SWS\\_CanSM\\_-](#page-55-1)

[\[SWS\\_CanSM\\_-](#page-55-2)

[\[SWS\\_CanSM\\_-](#page-56-0)

[\[SWS\\_CanSM\\_-](#page-56-1)

[\[SWS\\_CanSM\\_-](#page-56-2)

[\[SWS\\_CanSM\\_-](#page-57-0)

[\[SWS\\_CanSM\\_-](#page-57-1)

[\[SWS\\_CanSM\\_-](#page-57-2)

[\[SWS\\_CanSM\\_-](#page-57-3)

[\[SWS\\_CanSM\\_-](#page-58-0)

[00470\]](#page-48-0)

[00471\]](#page-48-1)

[00472\]](#page-48-2)

[00473\]](#page-49-0)

[00474\]](#page-49-1)

[00475\]](#page-49-2)

[00476\]](#page-50-0)

[00477\]](#page-50-1)

[00478\]](#page-50-2)

[00479\]](#page-51-1)

[00483\]](#page-54-1)

[00484\]](#page-55-0)

[00485\]](#page-55-1)

[00486\]](#page-55-2)

[00487\]](#page-56-0)

[00488\]](#page-56-1)

[00489\]](#page-56-2)

[00490\]](#page-57-0)

[00491\]](#page-57-1)

[00492\]](#page-57-2)

[00493\]](#page-57-3)

[00494\]](#page-58-0)

4

5

129 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-59-1)

[\[SWS\\_CanSM\\_-](#page-60-1)

[\[SWS\\_CanSM\\_-](#page-60-0)

[\[SWS\\_CanSM\\_-](#page-25-5)

[\[SWS\\_CanSM\\_-](#page-61-0)

[\[SWS\\_CanSM\\_-](#page-89-0)

[\[SWS\\_CanSM\\_-](#page-89-1)

[\[SWS\\_CanSM\\_-](#page-89-2)

[\[SWS\\_CanSM\\_-](#page-89-3)

[\[SWS\\_CanSM\\_-](#page-89-4)

[\[SWS\\_CanSM\\_-](#page-60-2)

[\[SWS\\_CanSM\\_-](#page-61-1)

[\[SWS\\_CanSM\\_-](#page-62-1)

[\[SWS\\_CanSM\\_-](#page-62-2)

[\[SWS\\_CanSM\\_-](#page-62-3)

[\[SWS\\_CanSM\\_-](#page-63-0)

[\[SWS\\_CanSM\\_-](#page-63-1)

[\[SWS\\_CanSM\\_-](#page-63-2)

[\[SWS\\_CanSM\\_-](#page-64-3)

[\[SWS\\_CanSM\\_-](#page-64-0)

[\[SWS\\_CanSM\\_-](#page-64-1)

[\[SWS\\_CanSM\\_-](#page-61-2)

[00496\]](#page-59-1)

[00497\]](#page-60-1)

[00498\]](#page-60-0)

[00499\]](#page-25-5)

[00500\]](#page-61-0)

[00502\]](#page-89-0)

[00503\]](#page-89-1)

[00504\]](#page-89-2)

[00505\]](#page-89-3)

[00506\]](#page-89-4)

[00507\]](#page-60-2)

[00508\]](#page-61-1)

[00509\]](#page-62-1)

[00510\]](#page-62-2)

[00511\]](#page-62-3)

[00512\]](#page-63-0)

[00514\]](#page-63-1)

[00515\]](#page-63-2)

[00516\]](#page-64-3)

[00517\]](#page-64-0)

[00518\]](#page-64-1)

[00521\]](#page-61-2)

4

5

130 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-62-0)

[\[SWS\\_CanSM\\_-](#page-70-0)

[\[SWS\\_CanSM\\_-](#page-71-0)

[\[SWS\\_CanSM\\_-](#page-71-1)

[\[SWS\\_CanSM\\_-](#page-71-2)

[\[SWS\\_CanSM\\_-](#page-60-3)

[\[SWS\\_CanSM\\_-](#page-71-3)

[\[SWS\\_CanSM\\_-](#page-89-5)

[\[SWS\\_CanSM\\_-](#page-72-0)

[\[SWS\\_CanSM\\_-](#page-72-1)

[\[SWS\\_CanSM\\_-](#page-72-2)

[\[SWS\\_CanSM\\_-](#page-73-0)

[\[SWS\\_CanSM\\_-](#page-73-1)

[\[SWS\\_CanSM\\_-](#page-29-4)

[\[SWS\\_CanSM\\_-](#page-28-3)

[\[SWS\\_CanSM\\_-](#page-28-1)

[\[SWS\\_CanSM\\_-](#page-29-5)

[\[SWS\\_CanSM\\_-](#page-73-2)

[\[SWS\\_CanSM\\_-](#page-74-3)

[\[SWS\\_CanSM\\_-](#page-97-4)

[\[SWS\\_CanSM\\_-](#page-30-4)

[\[SWS\\_CanSM\\_-](#page-82-5)

[00522\]](#page-62-0)

[00524\]](#page-70-0)

[00525\]](#page-71-0)

[00526\]](#page-71-1)

[00527\]](#page-71-2)

[00528\]](#page-60-3)

[00529\]](#page-71-3)

[00530\]](#page-89-5)

[00531\]](#page-72-0)

[00532\]](#page-72-1)

[00533\]](#page-72-2)

[00534\]](#page-73-0)

[00535\]](#page-73-1)

[00538\]](#page-29-4)

[00539\]](#page-28-3)

[00540\]](#page-28-1)

[00541\]](#page-29-5)

[00542\]](#page-73-2)

[00543\]](#page-74-3)

[00546\]](#page-97-4)

[00550\]](#page-30-4)

[00555\]](#page-82-5)

4

Definition of API function CanSM\_SetBaudrate

Definition of datatype CanSM\_ConfigType

Definition of datatype CanSM\_BswMCurrentStateType

5

131 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-49-3)

[\[SWS\\_CanSM\\_-](#page-50-3)

[\[SWS\\_CanSM\\_-](#page-55-3)

[\[SWS\\_CanSM\\_-](#page-23-2)

[\[SWS\\_CanSM\\_-](#page-88-1)

[\[SWS\\_CanSM\\_-](#page-88-2)

[\[SWS\\_CanSM\\_-](#page-88-3)

[\[SWS\\_CanSM\\_-](#page-66-0)

[\[SWS\\_CanSM\\_-](#page-67-0)

[\[SWS\\_CanSM\\_-](#page-67-1)

[\[SWS\\_CanSM\\_-](#page-67-2)

[\[SWS\\_CanSM\\_-](#page-68-0)

[\[SWS\\_CanSM\\_-](#page-68-1)

[\[SWS\\_CanSM\\_-](#page-68-2)

[\[SWS\\_CanSM\\_-](#page-65-0)

[\[SWS\\_CanSM\\_-](#page-78-4)

[\[SWS\\_CanSM\\_-](#page-79-2)

[\[SWS\\_CanSM\\_-](#page-53-0)

[\[SWS\\_CanSM\\_-](#page-53-1)

[\[SWS\\_CanSM\\_-](#page-52-1)

[\[SWS\\_CanSM\\_-](#page-52-2)

[\[SWS\\_CanSM\\_-](#page-52-0)

[00556\]](#page-49-3)

[00557\]](#page-50-3)

[00558\]](#page-55-3)

[00560\]](#page-23-2)

[00561\]](#page-88-1)

[00569\]](#page-88-2)

[00570\]](#page-88-3)

[00576\]](#page-66-0)

[00577\]](#page-67-0)

[00578\]](#page-67-1)

[00579\]](#page-67-2)

[00580\]](#page-68-0)

[00581\]](#page-68-1)

[00582\]](#page-68-2)

[00584\]](#page-65-0)

[00597\]](#page-78-4)

[00598\]](#page-79-2)

[00600\]](#page-53-0)

[00602\]](#page-53-1)

[00603\]](#page-52-1)

[00604\]](#page-52-2)

[00605\]](#page-52-0)

4

Definition of API function CanSM\_StartWakeupSource

Definition of API function CanSM\_StopWakeupSource

5

132 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-26-5)

[\[SWS\\_CanSM\\_-](#page-25-6)

[\[SWS\\_CanSM\\_-](#page-25-7)

[\[SWS\\_CanSM\\_-](#page-84-5)

[\[SWS\\_CanSM\\_-](#page-86-1)

[\[SWS\\_CanSM\\_-](#page-85-0)

[\[SWS\\_CanSM\\_-](#page-85-1)

[\[SWS\\_CanSM\\_-](#page-85-2)

[\[SWS\\_CanSM\\_-](#page-85-3)

[\[SWS\\_CanSM\\_-](#page-85-4)

[\[SWS\\_CanSM\\_-](#page-86-2)

[\[SWS\\_CanSM\\_-](#page-86-3)

[\[SWS\\_CanSM\\_-](#page-86-4)

[\[SWS\\_CanSM\\_-](#page-87-3)

[\[SWS\\_CanSM\\_-](#page-87-4)

[\[SWS\\_CanSM\\_-](#page-31-0)

[\[SWS\\_CanSM\\_-](#page-31-1)

[\[SWS\\_CanSM\\_-](#page-31-2)

[\[SWS\\_CanSM\\_-](#page-32-0)

[\[SWS\\_CanSM\\_-](#page-32-1)

[\[SWS\\_CanSM\\_-](#page-32-2)

[\[SWS\\_CanSM\\_-](#page-32-3)

[00606\]](#page-26-5)

[00607\]](#page-25-6)

[00608\]](#page-25-7)

[00609\]](#page-84-5)

[00610\]](#page-86-1)

[00611\]](#page-85-0)

[00612\]](#page-85-1)

[00613\]](#page-85-2)

[00616\]](#page-85-3)

[00617\]](#page-85-4)

[00618\]](#page-86-2)

[00619\]](#page-86-3)

[00620\]](#page-86-4)

[00621\]](#page-87-3)

[00622\]](#page-87-4)

[00623\]](#page-31-0)

[00624\]](#page-31-1)

[00625\]](#page-31-2)

[00626\]](#page-32-0)

[00627\]](#page-32-1)

[00628\]](#page-32-2)

[00629\]](#page-32-3)

4

Definition of configurable interface <User\_GetBusOffDelay>

Definition of API function CanSM\_SetEcuPassive

5

133 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-33-0)

[\[SWS\\_CanSM\\_-](#page-33-1)

[\[SWS\\_CanSM\\_-](#page-33-2)

[\[SWS\\_CanSM\\_-](#page-34-1)

[\[SWS\\_CanSM\\_-](#page-34-2)

[\[SWS\\_CanSM\\_-](#page-23-0)

[\[SWS\\_CanSM\\_-](#page-64-2)

[\[SWS\\_CanSM\\_-](#page-101-2)

[\[SWS\\_CanSM\\_-](#page-23-3)

[\[SWS\\_CanSM\\_-](#page-69-1)

[\[SWS\\_CanSM\\_-](#page-70-1)

[\[SWS\\_CanSM\\_-](#page-70-2)

[\[SWS\\_CanSM\\_-](#page-90-1)

[\[SWS\\_CanSM\\_-](#page-90-2)

[\[SWS\\_CanSM\\_-](#page-76-1)

[\[SWS\\_CanSM\\_-](#page-28-4)

[\[SWS\\_CanSM\\_-](#page-64-4)

[\[SWS\\_CanSM\\_-](#page-76-2)

[\[SWS\\_CanSM\\_-](#page-76-3)

[\[SWS\\_CanSM\\_-](#page-27-6)

[SWS\_CanSM\_-

[\[SWS\\_CanSM\\_-](#page-61-3)

[00630\]](#page-33-0)

[00631\]](#page-33-1)

[00632\]](#page-33-2)

[00633\]](#page-34-1)

[00634\]](#page-34-2)

[00635\]](#page-23-0)

[00636\]](#page-64-2)

[00637\]](#page-101-2)

[00638\]](#page-23-3)

[00639\]](#page-69-1)

[00641\]](#page-70-1)

[00642\]](#page-70-2)

[00644\]](#page-90-1)

[00645\]](#page-90-2)

[00646\]](#page-76-1)

[00647\]](#page-28-4)

[00648\]](#page-64-4)

[00649\]](#page-76-2)

[00650\]](#page-76-3)

[00651\]](#page-27-6)

00652]

[00653\]](#page-61-3)

4

Definiton of development errors in module CanSM

Definiton of runtime errors in module CanSM

Definition of API function CanSM\_DeInit

Definition of mandatory interfaces in module CanSM

Definition of callback function CanSM\_ConfirmCtrlPnAvailability

Definition of optional interfaces in module CanSM

**Table B.2: Added Specification Items in R23-11**

134 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-74-2)

[\[SWS\\_CanSM\\_-](#page-68-3)

[\[SWS\\_CanSM\\_-](#page-77-1)

[\[SWS\\_CanSM\\_-](#page-24-5)

[\[SWS\\_CanSM\\_-](#page-81-1)

[\[SWS\\_CanSM\\_-](#page-75-3)

[\[SWS\\_CanSM\\_-](#page-75-4)

[\[SWS\\_CanSM\\_-](#page-23-1)

[\[SWS\\_CanSM\\_-](#page-98-1)

[\[SWS\\_CanSM\\_-](#page-98-2)

[\[SWS\\_CanSM\\_-](#page-98-3)

[\[SWS\\_CanSM\\_-](#page-80-4)

[\[SWS\\_CanSM\\_-](#page-100-0)

[\[SWS\\_CanSM\\_-](#page-101-3)

[\[SWS\\_CanSM\\_-](#page-98-4)

<span id="page-133-0"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-133-1"></span>**B.2.3 Deleted Specification Items in R23-11**

[00654\]](#page-74-2)

[00655\]](#page-68-3)

[00656\]](#page-77-1)

[00658\]](#page-24-5)

[00660\]](#page-81-1)

[00664\]](#page-75-3)

[00666\]](#page-75-4)

[00667\]](#page-23-1)

[00668\]](#page-98-1)

[00669\]](#page-98-2)

[00670\]](#page-98-3)

[91001\]](#page-80-4)

[91002\]](#page-100-0)

[91003\]](#page-101-3)

[91004\]](#page-98-4)

none

none

<span id="page-134-0"></span>**B.3 Traceable item history of this document according to AU-**

5

135 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**TOSAR Release R22-11**

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-14-4)

[\[SWS\\_CanSM\\_-](#page-80-3)

[\[SWS\\_CanSM\\_-](#page-87-2)

[\[SWS\\_CanSM\\_-](#page-81-2)

[\[SWS\\_CanSM\\_-](#page-83-4)

[\[SWS\\_CanSM\\_-](#page-91-1)

[\[SWS\\_CanSM\\_-](#page-99-4)

[\[SWS\\_CanSM\\_-](#page-99-5)

[\[SWS\\_CanSM\\_-](#page-82-1)

[\[SWS\\_CanSM\\_-](#page-82-2)

[\[SWS\\_CanSM\\_-](#page-82-0)

[\[SWS\\_CanSM\\_-](#page-84-1)

[\[SWS\\_CanSM\\_-](#page-84-2)

[\[SWS\\_CanSM\\_-](#page-84-3)

[\[SWS\\_CanSM\\_-](#page-91-2)

[\[SWS\\_CanSM\\_-](#page-91-3)

[\[SWS\\_CanSM\\_-](#page-91-4)

[\[SWS\\_CanSM\\_-](#page-78-6)

[00008\]](#page-14-4)

[00023\]](#page-80-3)

[00024\]](#page-87-2)

[00062\]](#page-81-2)

[00063\]](#page-83-4)

[00064\]](#page-91-1)

[00065\]](#page-99-4)

[00167\]](#page-99-5)

[00182\]](#page-82-1)

[00183\]](#page-82-2)

[00184\]](#page-82-0)

[00186\]](#page-84-1)

[00187\]](#page-84-2)

[00188\]](#page-84-3)

[00189\]](#page-91-2)

[00190\]](#page-91-3)

[00235\]](#page-91-4)

[00243\]](#page-78-6)

<span id="page-134-1"></span>**B.3.1 Added Specification Items in R22-11**

4

5

136 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-22-0)

[\[SWS\\_CanSM\\_-](#page-22-1)

[\[SWS\\_CanSM\\_-](#page-83-1)

[\[SWS\\_CanSM\\_-](#page-22-2)

[\[SWS\\_CanSM\\_-](#page-84-4)

[\[SWS\\_CanSM\\_-](#page-82-3)

[\[SWS\\_CanSM\\_-](#page-82-4)

[\[SWS\\_CanSM\\_-](#page-83-2)

[\[SWS\\_CanSM\\_-](#page-83-3)

[\[SWS\\_CanSM\\_-](#page-88-0)

[\[SWS\\_CanSM\\_-](#page-22-3)

[\[SWS\\_CanSM\\_-](#page-92-1)

[\[SWS\\_CanSM\\_-](#page-92-2)

[\[SWS\\_CanSM\\_-](#page-92-3)

[\[SWS\\_CanSM\\_-](#page-93-1)

[\[SWS\\_CanSM\\_-](#page-93-2)

[\[SWS\\_CanSM\\_-](#page-93-3)

[\[SWS\\_CanSM\\_-](#page-94-1)

[\[SWS\\_CanSM\\_-](#page-94-2)

[\[SWS\\_CanSM\\_-](#page-94-3)

[\[SWS\\_CanSM\\_-](#page-95-1)

[\[SWS\\_CanSM\\_-](#page-95-2)

[00266\]](#page-22-0)

[00278\]](#page-22-1)

[00282\]](#page-83-1)

[00284\]](#page-22-2)

[00360\]](#page-84-4)

[00369\]](#page-82-3)

[00370\]](#page-82-4)

[00371\]](#page-83-2)

[00372\]](#page-83-3)

[00374\]](#page-88-0)

[00385\]](#page-22-3)

[00396\]](#page-92-1)

[00397\]](#page-92-2)

[00398\]](#page-92-3)

[00399\]](#page-93-1)

[00400\]](#page-93-2)

[00401\]](#page-93-3)

[00410\]](#page-94-1)

[00411\]](#page-94-2)

[00412\]](#page-94-3)

[00413\]](#page-95-1)

[00414\]](#page-95-2)

4

5

137 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-95-3)

[\[SWS\\_CanSM\\_-](#page-96-1)

[\[SWS\\_CanSM\\_-](#page-96-2)

[\[SWS\\_CanSM\\_-](#page-96-3)

[\[SWS\\_CanSM\\_-](#page-97-1)

[\[SWS\\_CanSM\\_-](#page-97-2)

[\[SWS\\_CanSM\\_-](#page-97-3)

[\[SWS\\_CanSM\\_-](#page-22-4)

[\[SWS\\_CanSM\\_-](#page-24-4)

[\[SWS\\_CanSM\\_-](#page-24-6)

[\[SWS\\_CanSM\\_-](#page-25-4)

[\[SWS\\_CanSM\\_-](#page-26-3)

[\[SWS\\_CanSM\\_-](#page-26-4)

[\[SWS\\_CanSM\\_-](#page-22-5)

[\[SWS\\_CanSM\\_-](#page-27-3)

[\[SWS\\_CanSM\\_-](#page-27-4)

[\[SWS\\_CanSM\\_-](#page-27-5)

[\[SWS\\_CanSM\\_-](#page-29-2)

[\[SWS\\_CanSM\\_-](#page-30-3)

[\[SWS\\_CanSM\\_-](#page-29-3)

[\[SWS\\_CanSM\\_-](#page-28-2)

[\[SWS\\_CanSM\\_-](#page-35-0)

[00415\]](#page-95-3)

[00416\]](#page-96-1)

[00417\]](#page-96-2)

[00418\]](#page-96-3)

[00419\]](#page-97-1)

[00420\]](#page-97-2)

[00421\]](#page-97-3)

[00422\]](#page-22-4)

[00423\]](#page-24-4)

[00424\]](#page-24-6)

[00425\]](#page-25-4)

[00426\]](#page-26-3)

[00427\]](#page-26-4)

[00428\]](#page-22-5)

[00429\]](#page-27-3)

[00430\]](#page-27-4)

[00431\]](#page-27-5)

[00432\]](#page-29-2)

[00433\]](#page-30-3)

[00434\]](#page-29-3)

[00435\]](#page-28-2)

[00436\]](#page-35-0)

4

5

138 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-35-1)

[\[SWS\\_CanSM\\_-](#page-37-0)

[\[SWS\\_CanSM\\_-](#page-37-1)

[\[SWS\\_CanSM\\_-](#page-37-2)

[\[SWS\\_CanSM\\_-](#page-38-0)

[\[SWS\\_CanSM\\_-](#page-38-1)

[\[SWS\\_CanSM\\_-](#page-37-3)

[\[SWS\\_CanSM\\_-](#page-38-2)

[\[SWS\\_CanSM\\_-](#page-39-0)

[\[SWS\\_CanSM\\_-](#page-39-1)

[\[SWS\\_CanSM\\_-](#page-39-2)

[\[SWS\\_CanSM\\_-](#page-39-3)

[\[SWS\\_CanSM\\_-](#page-40-0)

[\[SWS\\_CanSM\\_-](#page-40-1)

[\[SWS\\_CanSM\\_-](#page-40-2)

[\[SWS\\_CanSM\\_-](#page-41-0)

[\[SWS\\_CanSM\\_-](#page-41-1)

[\[SWS\\_CanSM\\_-](#page-41-2)

[\[SWS\\_CanSM\\_-](#page-42-0)

[\[SWS\\_CanSM\\_-](#page-42-1)

[\[SWS\\_CanSM\\_-](#page-42-2)

[\[SWS\\_CanSM\\_-](#page-42-3)

[00437\]](#page-35-1)

[00438\]](#page-37-0)

[00439\]](#page-37-1)

[00440\]](#page-37-2)

[00441\]](#page-38-0)

[00442\]](#page-38-1)

[00443\]](#page-37-3)

[00444\]](#page-38-2)

[00445\]](#page-39-0)

[00446\]](#page-39-1)

[00447\]](#page-39-2)

[00448\]](#page-39-3)

[00449\]](#page-40-0)

[00450\]](#page-40-1)

[00451\]](#page-40-2)

[00452\]](#page-41-0)

[00453\]](#page-41-1)

[00454\]](#page-41-2)

[00455\]](#page-42-0)

[00456\]](#page-42-1)

[00457\]](#page-42-2)

[00458\]](#page-42-3)

4

5

139 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-43-0)

[\[SWS\\_CanSM\\_-](#page-43-1)

[\[SWS\\_CanSM\\_-](#page-43-2)

[\[SWS\\_CanSM\\_-](#page-44-0)

[\[SWS\\_CanSM\\_-](#page-46-0)

[\[SWS\\_CanSM\\_-](#page-46-1)

[\[SWS\\_CanSM\\_-](#page-46-2)

[\[SWS\\_CanSM\\_-](#page-47-0)

[\[SWS\\_CanSM\\_-](#page-47-1)

[\[SWS\\_CanSM\\_-](#page-47-2)

[\[SWS\\_CanSM\\_-](#page-48-0)

[\[SWS\\_CanSM\\_-](#page-48-1)

[\[SWS\\_CanSM\\_-](#page-48-2)

[\[SWS\\_CanSM\\_-](#page-49-0)

[\[SWS\\_CanSM\\_-](#page-49-1)

[\[SWS\\_CanSM\\_-](#page-49-2)

[\[SWS\\_CanSM\\_-](#page-50-0)

[\[SWS\\_CanSM\\_-](#page-50-1)

[\[SWS\\_CanSM\\_-](#page-50-2)

[\[SWS\\_CanSM\\_-](#page-51-1)

[\[SWS\\_CanSM\\_-](#page-54-1)

[\[SWS\\_CanSM\\_-](#page-55-0)

[00459\]](#page-43-0)

[00460\]](#page-43-1)

[00461\]](#page-43-2)

[00462\]](#page-44-0)

[00464\]](#page-46-0)

[00465\]](#page-46-1)

[00466\]](#page-46-2)

[00467\]](#page-47-0)

[00468\]](#page-47-1)

[00469\]](#page-47-2)

[00470\]](#page-48-0)

[00471\]](#page-48-1)

[00472\]](#page-48-2)

[00473\]](#page-49-0)

[00474\]](#page-49-1)

[00475\]](#page-49-2)

[00476\]](#page-50-0)

[00477\]](#page-50-1)

[00478\]](#page-50-2)

[00479\]](#page-51-1)

[00483\]](#page-54-1)

[00484\]](#page-55-0)

4

5

140 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-55-1)

[\[SWS\\_CanSM\\_-](#page-55-2)

[\[SWS\\_CanSM\\_-](#page-56-0)

[\[SWS\\_CanSM\\_-](#page-56-1)

[\[SWS\\_CanSM\\_-](#page-56-2)

[\[SWS\\_CanSM\\_-](#page-57-0)

[\[SWS\\_CanSM\\_-](#page-57-1)

[\[SWS\\_CanSM\\_-](#page-57-2)

[\[SWS\\_CanSM\\_-](#page-57-3)

[\[SWS\\_CanSM\\_-](#page-58-0)

[\[SWS\\_CanSM\\_-](#page-59-1)

[\[SWS\\_CanSM\\_-](#page-60-1)

[\[SWS\\_CanSM\\_-](#page-60-0)

[\[SWS\\_CanSM\\_-](#page-25-5)

[\[SWS\\_CanSM\\_-](#page-61-0)

[\[SWS\\_CanSM\\_-](#page-89-0)

[\[SWS\\_CanSM\\_-](#page-89-1)

[\[SWS\\_CanSM\\_-](#page-89-2)

[\[SWS\\_CanSM\\_-](#page-89-3)

[\[SWS\\_CanSM\\_-](#page-89-4)

[\[SWS\\_CanSM\\_-](#page-60-2)

[\[SWS\\_CanSM\\_-](#page-61-1)

[00485\]](#page-55-1)

[00486\]](#page-55-2)

[00487\]](#page-56-0)

[00488\]](#page-56-1)

[00489\]](#page-56-2)

[00490\]](#page-57-0)

[00491\]](#page-57-1)

[00492\]](#page-57-2)

[00493\]](#page-57-3)

[00494\]](#page-58-0)

[00496\]](#page-59-1)

[00497\]](#page-60-1)

[00498\]](#page-60-0)

[00499\]](#page-25-5)

[00500\]](#page-61-0)

[00502\]](#page-89-0)

[00503\]](#page-89-1)

[00504\]](#page-89-2)

[00505\]](#page-89-3)

[00506\]](#page-89-4)

[00507\]](#page-60-2)

[00508\]](#page-61-1)

4

5

141 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-62-1)

[\[SWS\\_CanSM\\_-](#page-62-2)

[\[SWS\\_CanSM\\_-](#page-62-3)

[\[SWS\\_CanSM\\_-](#page-63-0)

[\[SWS\\_CanSM\\_-](#page-63-1)

[\[SWS\\_CanSM\\_-](#page-63-2)

[\[SWS\\_CanSM\\_-](#page-64-3)

[\[SWS\\_CanSM\\_-](#page-64-0)

[\[SWS\\_CanSM\\_-](#page-64-1)

[\[SWS\\_CanSM\\_-](#page-61-2)

[\[SWS\\_CanSM\\_-](#page-62-0)

[\[SWS\\_CanSM\\_-](#page-70-0)

[\[SWS\\_CanSM\\_-](#page-71-0)

[\[SWS\\_CanSM\\_-](#page-71-1)

[\[SWS\\_CanSM\\_-](#page-71-2)

[\[SWS\\_CanSM\\_-](#page-60-3)

[\[SWS\\_CanSM\\_-](#page-71-3)

[\[SWS\\_CanSM\\_-](#page-89-5)

[\[SWS\\_CanSM\\_-](#page-72-0)

[\[SWS\\_CanSM\\_-](#page-72-1)

[\[SWS\\_CanSM\\_-](#page-72-2)

[\[SWS\\_CanSM\\_-](#page-73-0)

[00509\]](#page-62-1)

[00510\]](#page-62-2)

[00511\]](#page-62-3)

[00512\]](#page-63-0)

[00514\]](#page-63-1)

[00515\]](#page-63-2)

[00516\]](#page-64-3)

[00517\]](#page-64-0)

[00518\]](#page-64-1)

[00521\]](#page-61-2)

[00522\]](#page-62-0)

[00524\]](#page-70-0)

[00525\]](#page-71-0)

[00526\]](#page-71-1)

[00527\]](#page-71-2)

[00528\]](#page-60-3)

[00529\]](#page-71-3)

[00530\]](#page-89-5)

[00531\]](#page-72-0)

[00532\]](#page-72-1)

[00533\]](#page-72-2)

[00534\]](#page-73-0)

4

5

142 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-73-1)

[\[SWS\\_CanSM\\_-](#page-29-4)

[\[SWS\\_CanSM\\_-](#page-28-3)

[\[SWS\\_CanSM\\_-](#page-28-1)

[\[SWS\\_CanSM\\_-](#page-29-5)

[\[SWS\\_CanSM\\_-](#page-73-2)

[\[SWS\\_CanSM\\_-](#page-74-3)

[\[SWS\\_CanSM\\_-](#page-97-4)

[\[SWS\\_CanSM\\_-](#page-30-4)

[\[SWS\\_CanSM\\_-](#page-82-5)

[\[SWS\\_CanSM\\_-](#page-49-3)

[\[SWS\\_CanSM\\_-](#page-50-3)

[\[SWS\\_CanSM\\_-](#page-55-3)

[\[SWS\\_CanSM\\_-](#page-23-2)

[\[SWS\\_CanSM\\_-](#page-88-1)

[\[SWS\\_CanSM\\_-](#page-88-2)

[\[SWS\\_CanSM\\_-](#page-88-3)

[\[SWS\\_CanSM\\_-](#page-66-0)

[\[SWS\\_CanSM\\_-](#page-67-0)

[\[SWS\\_CanSM\\_-](#page-67-1)

[\[SWS\\_CanSM\\_-](#page-67-2)

[\[SWS\\_CanSM\\_-](#page-68-0)

[00535\]](#page-73-1)

[00538\]](#page-29-4)

[00539\]](#page-28-3)

[00540\]](#page-28-1)

[00541\]](#page-29-5)

[00542\]](#page-73-2)

[00543\]](#page-74-3)

[00546\]](#page-97-4)

[00550\]](#page-30-4)

[00555\]](#page-82-5)

[00556\]](#page-49-3)

[00557\]](#page-50-3)

[00558\]](#page-55-3)

[00560\]](#page-23-2)

[00561\]](#page-88-1)

[00569\]](#page-88-2)

[00570\]](#page-88-3)

[00576\]](#page-66-0)

[00577\]](#page-67-0)

[00578\]](#page-67-1)

[00579\]](#page-67-2)

[00580\]](#page-68-0)

4

5

143 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-68-1)

[\[SWS\\_CanSM\\_-](#page-68-2)

[\[SWS\\_CanSM\\_-](#page-65-0)

[\[SWS\\_CanSM\\_-](#page-78-4)

[\[SWS\\_CanSM\\_-](#page-79-2)

[\[SWS\\_CanSM\\_-](#page-53-0)

[\[SWS\\_CanSM\\_-](#page-53-1)

[\[SWS\\_CanSM\\_-](#page-52-1)

[\[SWS\\_CanSM\\_-](#page-52-2)

[\[SWS\\_CanSM\\_-](#page-52-0)

[\[SWS\\_CanSM\\_-](#page-26-5)

[\[SWS\\_CanSM\\_-](#page-25-6)

[\[SWS\\_CanSM\\_-](#page-25-7)

[\[SWS\\_CanSM\\_-](#page-84-5)

[\[SWS\\_CanSM\\_-](#page-86-1)

[\[SWS\\_CanSM\\_-](#page-85-0)

[\[SWS\\_CanSM\\_-](#page-85-1)

[\[SWS\\_CanSM\\_-](#page-85-2)

[\[SWS\\_CanSM\\_-](#page-85-3)

[\[SWS\\_CanSM\\_-](#page-85-4)

[\[SWS\\_CanSM\\_-](#page-86-2)

[\[SWS\\_CanSM\\_-](#page-86-3)

[00581\]](#page-68-1)

[00582\]](#page-68-2)

[00584\]](#page-65-0)

[00597\]](#page-78-4)

[00598\]](#page-79-2)

[00600\]](#page-53-0)

[00602\]](#page-53-1)

[00603\]](#page-52-1)

[00604\]](#page-52-2)

[00605\]](#page-52-0)

[00606\]](#page-26-5)

[00607\]](#page-25-6)

[00608\]](#page-25-7)

[00609\]](#page-84-5)

[00610\]](#page-86-1)

[00611\]](#page-85-0)

[00612\]](#page-85-1)

[00613\]](#page-85-2)

[00616\]](#page-85-3)

[00617\]](#page-85-4)

[00618\]](#page-86-2)

[00619\]](#page-86-3)

4

5

144 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-86-4)

[\[SWS\\_CanSM\\_-](#page-87-3)

[\[SWS\\_CanSM\\_-](#page-87-4)

[\[SWS\\_CanSM\\_-](#page-31-0)

[\[SWS\\_CanSM\\_-](#page-31-1)

[\[SWS\\_CanSM\\_-](#page-31-2)

[\[SWS\\_CanSM\\_-](#page-32-0)

[\[SWS\\_CanSM\\_-](#page-32-1)

[\[SWS\\_CanSM\\_-](#page-32-2)

[\[SWS\\_CanSM\\_-](#page-32-3)

[\[SWS\\_CanSM\\_-](#page-33-0)

[\[SWS\\_CanSM\\_-](#page-33-1)

[\[SWS\\_CanSM\\_-](#page-33-2)

[\[SWS\\_CanSM\\_-](#page-34-1)

[\[SWS\\_CanSM\\_-](#page-34-2)

[\[SWS\\_CanSM\\_-](#page-23-0)

[\[SWS\\_CanSM\\_-](#page-64-2)

[\[SWS\\_CanSM\\_-](#page-101-2)

[\[SWS\\_CanSM\\_-](#page-23-3)

[\[SWS\\_CanSM\\_-](#page-69-1)

[\[SWS\\_CanSM\\_-](#page-70-1)

[\[SWS\\_CanSM\\_-](#page-70-2)

[00620\]](#page-86-4)

[00621\]](#page-87-3)

[00622\]](#page-87-4)

[00623\]](#page-31-0)

[00624\]](#page-31-1)

[00625\]](#page-31-2)

[00626\]](#page-32-0)

[00627\]](#page-32-1)

[00628\]](#page-32-2)

[00629\]](#page-32-3)

[00630\]](#page-33-0)

[00631\]](#page-33-1)

[00632\]](#page-33-2)

[00633\]](#page-34-1)

[00634\]](#page-34-2)

[00635\]](#page-23-0)

[00636\]](#page-64-2)

[00637\]](#page-101-2)

[00638\]](#page-23-3)

[00639\]](#page-69-1)

[00641\]](#page-70-1)

[00642\]](#page-70-2)

4

**Table B.3: Added Specification Items in R22-11**

145 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

**Number Heading**

[\[SWS\\_CanSM\\_-](#page-90-1)

[\[SWS\\_CanSM\\_-](#page-90-2)

[\[SWS\\_CanSM\\_-](#page-76-1)

[\[SWS\\_CanSM\\_-](#page-28-4)

[\[SWS\\_CanSM\\_-](#page-64-4)

[\[SWS\\_CanSM\\_-](#page-76-2)

[\[SWS\\_CanSM\\_-](#page-76-3)

[\[SWS\\_CanSM\\_-](#page-27-6)

[SWS\_CanSM\_-

[\[SWS\\_CanSM\\_-](#page-61-3)

[\[SWS\\_CanSM\\_-](#page-74-2)

[\[SWS\\_CanSM\\_-](#page-68-3)

[\[SWS\\_CanSM\\_-](#page-77-1)

[\[SWS\\_CanSM\\_-](#page-24-5)

[\[SWS\\_CanSM\\_-](#page-81-1)

[\[SWS\\_CanSM\\_-](#page-75-3)

[\[SWS\\_CanSM\\_-](#page-75-4)

[\[SWS\\_CanSM\\_-](#page-80-4)

<span id="page-144-0"></span>**B.3.2 Changed Specification Items in R22-11**

[00644\]](#page-90-1)

[00645\]](#page-90-2)

[00646\]](#page-76-1)

[00647\]](#page-28-4)

[00648\]](#page-64-4)

[00649\]](#page-76-2)

[00650\]](#page-76-3)

[00651\]](#page-27-6)

00652]

[00653\]](#page-61-3)

[00654\]](#page-74-2)

[00655\]](#page-68-3)

[00656\]](#page-77-1)

[00658\]](#page-24-5)

[00660\]](#page-81-1)

[00664\]](#page-75-3)

[00666\]](#page-75-4)

[91001\]](#page-80-4)

none

<span id="page-145-0"></span>**B.3.3 Deleted Specification Items in R22-11**

<span id="page-145-1"></span>**B.3.4 Added Constraints in R22-11**

<span id="page-145-2"></span>**B.3.5 Changed Constraints in R22-11**

<span id="page-145-3"></span>**B.3.6 Deleted Constraints in R22-11**

146 of 146 Document ID 253: AUTOSAR\_CP\_SWS\_CANStateManager

none

none

none

none