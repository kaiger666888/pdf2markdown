**Document Title** Specification of CAN Interface

**Document Change History**

• Introduction of Runtime errors • Replace Can\_ReturnType with Std\_ReturnType overlay

• Rework MetaData handling • Reliable TxConfirmation

• Removed deprecated APIs

• Error Active/Passive State API

• Clarified wakeup, buffering, transmit,

• Global Time Synchronization over

CanIf\_CancelTxConfirmation

• Removed BSW Exclusive areas • Set ICOM support to optional

Document ID 012: AUTOSAR\_SWS\_CANInterface

• Minor corrections • Editorial changes

• Remove CCMSM

and variants

CAN • Removed

— AUTOSAR CONFIDENTIAL —

• Editorial changes

• Full CAN FD Support

• Small improvements

• Can\_IdType handling • Small improvements

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 012

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

• Restricted PDU mode changes • Removed critical section handling

• Set CanIfInitRefCfgSet oboslete • Pretended Networking section

• CAN FD (without DLC extension) • Pretended Networking (ICOM)

• Relation between PDUs & HOHs

• Post-build loadable concept

• Partial Networking Support • Improved Transmit Buffering • Improved Error Detection

• Updated chapters "Version Checking" and "Published

assigned to one I-PDU

• Multiple CAN IDs could optionally be

• Wake-up validation optionally only

• Asynch. mode indication call-backs instead of synch. mode changes • No automatic PDU channel mode change when CC mode changes • TxConfirmation state entered for

• Heavy Duty Vehicle (J1939) support • PduModes and PnTxFilter for clean

description in [chapter](#page-128-0) [9](#page-128-0)

• Small improvements

wake-up

Information"

via NM PDUs

BusOff Recovery

• WakeupSourceRefIn and WakeupSourceRefOut

and Can\_HwHandleType • Transceiver types of chapter 8. shifted to transceiver SWS

• PduInfoPtr instead of SduDataPtr • Introduction of Can\_GeneralTypes.h

Document ID 012: AUTOSAR\_SWS\_CANInterface

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2 of 212

AUTOSAR Release Management

Administration

Administration

Administration

— AUTOSAR CONFIDENTIAL —

• HOH definition

TransceiverId

L-PDU

Administration Legal disclaimer revised

MetaModel.

Wakeup

initialization)

responsibility

extended

— AUTOSAR CONFIDENTIAL —

• abstracted ControllerId and

and CanIf\_ControllerInit

controller/transceiver;

• Legal disclaimer revised

wakeupSource)

• No changing of baudrate via CanIf

• Wake up mechanism adapted to environment behavior (network ->

• Mode changes made asynchronous • no complete state machine in CanIf, just buffered states per controller

• Replaced chapter 10 content with generated tables from AUTOSAR

• Interface abstraction: network related interface changed into a

• Wakeup mechanism completely

• Scheduled main functions skipped due to changed BSW Scheduler

reworked, APIs added & changed for

controller related one

• Initialization changed (flat

• Document meta information

• Small layout adaptations made

Document ID 012: AUTOSAR\_SWS\_CANInterface

• Dispatcher adapted because of CDD • TxBuffering: only one buffer per

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

3 of 212

Administration

Administration

Administration

• Header file structure changed • Support of mixed mode operation (Standard CAN & Extended CAN in parallel on one network) added • Support of CAN Transceiver API

<User>\_DlcErrorNotification deleted

• Pre-compile/Link-Time/Post-Built definition for configuration parameters partly changed

• Re-entrant interface call allowed for

• Support of memory mapping added • Configuration container structure

• Various of clarification extensions

Document ID 012: AUTOSAR\_SWS\_CANInterface

• Support of AUTOSAR BSW

certain APIs

reworked

Administration Second Release

Administration Initial Release

— AUTOSAR CONFIDENTIAL —

Scheduler added

and corrections

2007-12-21 3.0.1 AUTOSAR

2006-05-16 2.0.0 AUTOSAR

2005-05-31 1.0.0 AUTOSAR

4 of 212

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

5 of 212

writing from the publisher.

**Table of Contents**

6 of 212

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-12-0) 13

[3 Related documentation](#page-14-0) 15

[4 Constraints and assumptions](#page-16-0) 17

[5 Dependencies to other modules](#page-17-0) 18

[6 Requirements Tracing](#page-25-0) 26

[7 Functional specification](#page-30-0) 31

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[7.1 General Functionality](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.2 Hardware object handles](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.3 Static L-PDUs](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.4 Dynamic L-PDUs](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.4.1 Dynamic Transmit L-PDUs](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [7.4.2 Dynamic receive L-PDUs](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37 [7.5 Physical channel view](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.6 CAN Hardware Unit](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.7 BasicCAN and FullCAN reception](#page-39-0) . . . . . . . . . . . . . . . . . . . . . 40 [7.8 Initialization](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.9 Transmit request](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.10 Transmit data flow](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.11 Transmit buffering](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.11.1 General behavior](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.11.2 Buffer characteristics](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . 45 [7.11.2.1 Storage of L-PDUs in the transmit L-PDU buffer](#page-45-0) . . . 46 [7.11.2.2 Clearance of transmit L-PDU buffers](#page-46-0) . . . . . . . . . 47 [7.11.2.3 Initialization of transmit L-PDU buffers](#page-47-0) . . . . . . . . 48 [7.11.3 Data integrity of transmit L-PDU buffers](#page-47-1) . . . . . . . . . . . . 48

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . 15 [3.2 Related specification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Limitations](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2 Applicability to car domains](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17

[5.1 Upper Protocol Layers](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2 Initialization: Ecu State Manager](#page-18-1) . . . . . . . . . . . . . . . . . . . . . 19 [5.3 Mode Control: CAN State Manager](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19 [5.4 Lower layers: CAN Driver](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.5 Lower layers: CAN Transceiver Driver](#page-19-0) . . . . . . . . . . . . . . . . . . 20 [5.6 Configuration](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.7 File structure](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.7.1 Code file structure](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.7.2 Header file structure](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . 22

[7.12 Transmit confirmation](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.13 Receive data flow](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.14 Receive indication](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.15 Read received data](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.16 Read Tx/Rx notification status](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [7.17 Data integrity](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.18 CAN Controller Mode](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.18.1 General Functionality](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . 55 [7.18.2 CAN Controller Operation Modes](#page-55-0) . . . . . . . . . . . . . . . 56 [7.18.3 Controller Mode Transitions](#page-56-0) . . . . . . . . . . . . . . . . . . . 57 [7.18.4 Wake-up](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.18.4.1 Wake-up detection](#page-57-1) . . . . . . . . . . . . . . . . . . . 58 [7.18.4.2 Wake-up Validation](#page-57-2) . . . . . . . . . . . . . . . . . . . 58

[7.19 PDU channel mode control](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.19.1 PDU channel groups](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . 60 [7.19.2 PDU channel modes](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . 61 [7.19.2.1 CANIF\\_OFFLINE](#page-60-1) . . . . . . . . . . . . . . . . . . . . 61 [7.19.2.2 CANIF\\_ONLINE](#page-62-0) . . . . . . . . . . . . . . . . . . . . 63 [7.19.2.3 CANIF\\_OFFLINE\\_ACTIVE](#page-62-1) . . . . . . . . . . . . . . 63

[7.20 Software receive filter](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.20.1 Software filtering concept](#page-63-0) . . . . . . . . . . . . . . . . . . . . 64 [7.20.2 Software filter algorithms](#page-64-0) . . . . . . . . . . . . . . . . . . . . 65 [7.21 Data Length Check](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.22 L-SDU dispatcher to upper layers](#page-65-0) . . . . . . . . . . . . . . . . . . . . . 66 [7.23 Polling mode](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [7.24 Multiple CAN Driver support](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . 67 [7.24.1 Transmit requests by using multiple CAN Drivers](#page-66-1) . . . . . . . 67 [7.24.2 Notification mechanism using multiple CAN Drivers](#page-68-0) . . . . . 69 [7.25 Partial Networking](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.26 CAN FD Support](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.27 Error classification](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [7.27.1 Development Errors](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . 73 [7.27.2 Runtime Errors](#page-72-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [7.27.3 Transient Faults](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . 74 [7.27.4 Production Errors](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . 74 [7.27.5 Extended Production Errors](#page-73-2) . . . . . . . . . . . . . . . . . . . 74 [7.28 Error detection](#page-73-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [7.29 Error notification](#page-73-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74

[8 API specification](#page-74-0) 75

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

7 of 212

[8.1 Imported types](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.2 Type definitions](#page-74-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.2.1 CanIf\\_ConfigType](#page-74-3) . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.2.2 CanIf\\_PduModeType](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . 76 [8.2.3 CanIf\\_NotifStatusType](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . 76 [8.3 Function definitions](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77

[8.3.1 CanIf\\_Init](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.3.2 CanIf\\_DeInit](#page-76-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.3.3 CanIf\\_SetControllerMode](#page-77-0) . . . . . . . . . . . . . . . . . . . . 78 [8.3.4 CanIf\\_GetControllerMode](#page-78-0) . . . . . . . . . . . . . . . . . . . . 79 [8.3.5 CanIf\\_GetControllerErrorState](#page-79-0) . . . . . . . . . . . . . . . . . 80 [8.3.6 CanIf\\_Transmit](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.3.7 CanIf\\_CancelTransmit](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . 83 [8.3.8 CanIf\\_ReadRxPduData](#page-82-1) . . . . . . . . . . . . . . . . . . . . . 83 [8.3.9 CanIf\\_ReadTxNotifStatus](#page-84-0) . . . . . . . . . . . . . . . . . . . . 85 [8.3.10 CanIf\\_ReadRxNotifStatus](#page-84-1) . . . . . . . . . . . . . . . . . . . . 85 [8.3.11 CanIf\\_SetPduMode](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . 86 [8.3.12 CanIf\\_GetPduMode](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . 87 [8.3.13 CanIf\\_GetVersionInfo](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . 88 [8.3.14 CanIf\\_SetDynamicTxId](#page-88-0) . . . . . . . . . . . . . . . . . . . . . 89 [8.3.15 CanIf\\_SetTrcvMode](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . 90 [8.3.16 CanIf\\_GetTrcvMode](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . 91 [8.3.17 CanIf\\_GetTrcvWakeupReason](#page-91-0) . . . . . . . . . . . . . . . . . 92 [8.3.18 CanIf\\_SetTrcvWakeupMode](#page-93-0) . . . . . . . . . . . . . . . . . . 94 [8.3.19 CanIf\\_CheckWakeup](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . 95 [8.3.20 CanIf\\_CheckValidation](#page-95-0) . . . . . . . . . . . . . . . . . . . . . 96 [8.3.21 CanIf\\_GetTxConfirmationState](#page-96-0) . . . . . . . . . . . . . . . . . 97 [8.3.22 CanIf\\_ClearTrcvWufFlag](#page-97-0) . . . . . . . . . . . . . . . . . . . . 98 [8.3.23 CanIf\\_CheckTrcvWakeFlag](#page-98-0) . . . . . . . . . . . . . . . . . . . 99 [8.3.24 CanIf\\_SetBaudrate](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . 100 [8.3.25 CanIf\\_SetIcomConfiguration](#page-99-1) . . . . . . . . . . . . . . . . . . 100 [8.4 Callback notifications](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [8.4.1 CanIf\\_TriggerTransmit](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . 101 [8.4.2 CanIf\\_TxConfirmation](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . 102 [8.4.3 CanIf\\_RxIndication](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . 104 [8.4.4 CanIf\\_ControllerBusOff](#page-104-0) . . . . . . . . . . . . . . . . . . . . . 105 [8.4.5 CanIf\\_ConfirmPnAvailability](#page-105-0) . . . . . . . . . . . . . . . . . . 106 [8.4.6 CanIf\\_ClearTrcvWufFlagIndication](#page-106-0) . . . . . . . . . . . . . . . 107 [8.4.7 CanIf\\_CheckTrcvWakeFlagIndication](#page-107-0) . . . . . . . . . . . . . 108 [8.4.8 CanIf\\_ControllerModeIndication](#page-108-0) . . . . . . . . . . . . . . . . 109 [8.4.9 CanIf\\_TrcvModeIndication](#page-109-0) . . . . . . . . . . . . . . . . . . . 110 [8.4.10 CanIf\\_CurrentIcomConfiguration](#page-110-0) . . . . . . . . . . . . . . . . 111 [8.5 Scheduled functions](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.6 Expected interfaces](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.6.1 Mandatory interfaces](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . 112 [8.6.2 Optional interfaces](#page-111-2) . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.6.3 Configurable interfaces](#page-113-0) . . . . . . . . . . . . . . . . . . . . . 114 [8.6.3.1 <User\\_TriggerTransmit>](#page-113-1) . . . . . . . . . . . . . . . . 114 [8.6.3.2 <User\\_TxConfirmation>](#page-115-0) . . . . . . . . . . . . . . . . 116 [8.6.3.3 <User\\_RxIndication>](#page-116-0) . . . . . . . . . . . . . . . . . . 117 [8.6.3.4 <User\\_ValidateWakeupEvent>](#page-118-0) . . . . . . . . . . . . 119 [8.6.3.5 <User\\_ControllerBusOff>](#page-120-0) . . . . . . . . . . . . . . . 121

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[8.6.3.6 <User\\_ConfirmPnAvailability>](#page-121-0) . . . . . . . . . . . . . 122 [8.6.3.7 <User\\_ClearTrcvWufFlagIndication>](#page-122-0) . . . . . . . . . 123 [8.6.3.8 <User\\_CheckTrcvWakeFlagIndication>](#page-123-0) . . . . . . . . 124 [8.6.3.9 <User\\_ControllerModeIndication>](#page-124-0) . . . . . . . . . . 125 [8.6.3.10 <User\\_TrcvModeIndication>](#page-126-0) . . . . . . . . . . . . . . 127

[9 Sequence diagrams](#page-128-0) 129

[10 Configuration specification](#page-149-0) 150

[A Not applicable requirements](#page-211-0) 212

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

9 of 212

[10.1 Containers and configuration parameters](#page-149-1) . . . . . . . . . . . . . . . . . 150 [10.1.1 CanIf](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [10.1.2 CanIfPrivateCfg](#page-152-0) . . . . . . . . . . . . . . . . . . . . . . . . . 153 [10.1.3 CanIfPublicCfg](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 155 [10.1.4 CanIfInitCfg](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [10.1.5 CanIfTxPduCfg](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 168 [10.1.6 CanIfRxPduCfg](#page-176-0) . . . . . . . . . . . . . . . . . . . . . . . . . 177 [10.1.7 CanIfRxPduCanIdRange](#page-183-0) . . . . . . . . . . . . . . . . . . . . 184 [10.1.8 CanIfDispatchCfg](#page-183-1) . . . . . . . . . . . . . . . . . . . . . . . . 184 [10.1.9 CanIfCtrlCfg](#page-193-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 194 [10.1.10 CanIfCtrlDrvCfg](#page-196-0) . . . . . . . . . . . . . . . . . . . . . . . . . 197 [10.1.11 CanIfTrcvDrvCfg](#page-197-0) . . . . . . . . . . . . . . . . . . . . . . . . . 198 [10.1.12 CanIfTrcvCfg](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 199 [10.1.13 CanIfInitHohCfg](#page-200-0) . . . . . . . . . . . . . . . . . . . . . . . . . 201 [10.1.14 CanIfHthCfg](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 202 [10.1.15 CanIfHrhCfg](#page-202-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 203 [10.1.16 CanIfHrhRangeCfg](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . 206 [10.1.17 CanIfBufferCfg](#page-208-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 209

[9.1 Transmit request \(single CAN Driver\)](#page-128-1) . . . . . . . . . . . . . . . . . . . 129 [9.2 Transmit request \(multiple CAN Drivers\)](#page-129-0) . . . . . . . . . . . . . . . . . 130 [9.3 Transmit confirmation \(interrupt mode\)](#page-131-0) . . . . . . . . . . . . . . . . . . 132 [9.4 Transmit confirmation \(polling mode\)](#page-132-0) . . . . . . . . . . . . . . . . . . . 133 [9.5 Transmit confirmation \(with buffering\)](#page-133-0) . . . . . . . . . . . . . . . . . . . 134 [9.6 Transmit Cancelation](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [9.7 Trigger Transmit Request](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [9.8 Receive indication \(interrupt mode\)](#page-138-0) . . . . . . . . . . . . . . . . . . . . 139 [9.9 Receive indication \(polling mode\)](#page-140-0) . . . . . . . . . . . . . . . . . . . . . 141 [9.10 Read received data](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [9.11 Start CAN network](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [9.12 BusOff notification](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [9.13 BusOff recovery](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148

<span id="page-9-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module CAN Interface.

of the CAN Driver for the upper communication layers.

physical CAN channel related view.

10 of 212

This specification describes the functionality, API and the configuration for the

As depicted in [Figure](#page-10-0) [1.1](#page-10-0) the CAN Interface module is located between the low level CAN device drivers (CAN Driver [\[1\]](#page-14-2) and Transceiver Driver [\[2\]](#page-14-3)) and the upper communication service layers (i.e. CAN State Manager [\[3\]](#page-14-4), CAN Network Management [\[4\]](#page-14-5), CAN Transport Protocol [\[5\]](#page-14-6), PDU Router [\[6\]](#page-14-7)). It represents the interface to the services

The CAN Interface module provides a unique interface to manage different CAN hardware device types like CAN Controllers and CAN Transceivers used by the defined ECU hardware layout. Thus multiple underlying internal and external CAN Controllers/CAN Transceivers can be controlled by the CAN State Managers module based on a

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-10-0"></span>**Figure 1.1: AUTOSAR CAN Layer Model (see [\[7\]](#page-14-8))**

The CAN Interface module consists of all CAN hardware independent tasks, which belongs to the CAN communication device drivers of the corresponding ECU. Those functionality is implemented once in the CAN Interface module, so that underlying CAN device drivers only focus on access and control of the corresponding specific CAN

[CanIf](#page-12-1) fulfils main control flow and data flow requirements of the PDU Router and upper layer communication modules of the AUTOSAR COM stack: *transmit request processing*, *transmit confirmation* / *receive indication* / *error notification* and *start* / *stop* of a [CAN Controller](#page-12-2) and thus *waking up* / *participating on a network*. Its data processing and notification API is based on [CAN L-SDU](#page-12-3)s, whereas APIs for control

In case of [Transmit Request](#page-13-0)s [CanIf](#page-12-1) completes the [L-PDU](#page-12-4) transmission with corresponding parameters and relays the [CAN L-PDU](#page-12-4) via the appropriate [CanDrv](#page-12-5) to the

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

and mode handling provides a [CAN Controller](#page-12-2) related view.

hardware device.

[CAN Controller](#page-12-2). At reception [CanIf](#page-12-1) distributes the [Received L-PDU](#page-13-1)s as [L-](#page-12-3)[SDU](#page-12-3)s to the upper layer. The assignment between Receive [L-SDU](#page-12-3) and upper layer is statically configured. At transmit confirmation [CanIf](#page-12-1) is responsible for the notifica-

The CAN Interface module provides CAN communication abstracted access to the CAN Driver and CAN Transceiver Driver services for control and supervision of the CAN network. The CAN Interface forwards downwards the status change requests from the CAN State Manager to the lower layer CAN device drivers, and upwards the CAN Driver / CAN Transceiver Driver events are forwarded by the CAN Interface

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

tion of upper layers about successful transmission.

module to e.g. the corresponding NM module.

<span id="page-12-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-12-5"></span>CanDrv CAN Driver module

<span id="page-12-1"></span>CanIf CAN Interface module

<span id="page-12-19"></span>CanId CAN Identifier

<span id="page-12-23"></span>CAN FD CAN with Flexible Data-Rate

<span id="page-12-9"></span><span id="page-12-8"></span>CanSm CAN State Manager module CanTp CAN Transport Layer module CanTrcv CAN Transceiver Driver module

<span id="page-12-18"></span><span id="page-12-17"></span><span id="page-12-16"></span><span id="page-12-10"></span>EcuM ECU State Manager module HOH CAN hardware object handle HRH CAN hardware receive handle HTH CAN hardware transmit handle J1939Nm J1939 Network Management module J1939Tp J1939 Transport Layer module

<span id="page-12-15"></span><span id="page-12-13"></span><span id="page-12-12"></span><span id="page-12-6"></span>PduR PDU Router module PN Partial Networking SchM Scheduler Module

**Abbreviation / Acronym: Description:**

<span id="page-12-7"></span>CanNm CAN Network Management module

<span id="page-12-20"></span><span id="page-12-14"></span><span id="page-12-11"></span>CanTSyn Global Time Synchronization over CAN ComM Communication Manager module

RAM.

channel.

Driver.

CAN Device Driver Generic term of CAN Driver and CAN Transceiver Driver.

— AUTOSAR CONFIDENTIAL —

<span id="page-12-21"></span>DCM Diagnostic Communication Manager module

<span id="page-12-3"></span>CAN L-SDU

Buffer

CAN communication matrix

<span id="page-12-2"></span>CAN Controller

<span id="page-12-22"></span>CAN Hardware Unit

13 of 212

module that are not included in the [\[8,](#page-14-9) AUTOSAR glossary].

Router).

The glossary below includes acronyms and abbreviations relevant to the CAN Interface

<span id="page-12-4"></span>CAN L-PDU CAN Protocol Data Unit. Consists of an identifier, Data Length

and data (SDU) Visible to the CAN driver.

CAN Service Data Unit. Data that are transported inside the CAN L-PDU. Visible to the upper layers of the CAN interface (e.g. PDU

Fixed sized memory area for a single data unit (e.g. CAN ID, Data Length, SDU, etc.) is stored at a dedicated memory address in

• Definition of all CAN PDUs (Identifier, Data Length)

A CAN Controller is a CPU on-chip or external standalone hardware device. One CAN Controller is connected to one physical

A CAN Hardware Unit may consist of one or multiple CAN Controllers of the same type and one, two or multiple CAN RAM areas. The CAN Hardware Unit is located on-chip or as external device. The CAN hardware unit is represented by one CAN

Document ID 012: AUTOSAR\_SWS\_CANInterface

Describes the complete CAN network:

• Source and Sinks for PDUs

• Participating nodes

This is not really a state machine, which may be influenced by transmission requests. This is an image of the current abstracted state of an appropriate CAN Controller. The state transitions can only be realized by upper layer modules like the CanSm or by

Single element RAM buffer located in the CAN Interface module

Single CanIfTxBuffer element located in the CanIf to store one or multiple CanIf Tx L-PDUs. If the buffersize of a single CanIfTxBuffer element is set to 0, a CanIfTxBuffer element is only

The Hardware Receive Handle (HRH) is defined and provided by the CAN Driver. Each HRH typically represents just one hardware object. The HRH is used as a parameter by the CAN Inter-

The Hardware Transmit Handle (HTH) is defined and provided by the CAN Driver. Each HTH typically represents just one or multiple CAN hardware objects that are configured as CAN hardware

Transmission of a high-priority L-PDU is prevented by the presence of a pending low-priority L-PDU in the same transmit hard-

Code that the Integrator needs to add to an AUTOSAR System, to adapt non-standardized functionalities. Examples are Callouts of the ECU State Manager and Callbacks of various other BSW modules. The I/O Hardware Abstraction is called Integra-

work. Usually they are handled by one upper layer module.

A time gap occurs between two consecutive transmit L-PDUs. In this case a lower priority L-PDU from another node can prevent sending the own higher priority L-PDU. Here the higher priority L-PDU cannot participate in arbitration during network access because the lower priority L-PDU already won the arbitration.

A physical channel represents an interface from a CAN Controller to the CAN Network. Different physical channels of the CAN

Document ID 012: AUTOSAR\_SWS\_CANInterface

CAN RAM of the CAN Hardware Unit / CAN Controller.

external events like e.g. if a BusOff occurred.

L-PDU L-PDU of which the direction is set to "lower to upper layer".

L-PDU L-PDU of which the direction is set to "upper to lower layer".

used to refer a HTH.

transmit buffer pool.

ware object.

tion Code, too.

Lowest In - First Out / LOFO This is a data storage procedure, whereas always the elements

L-PDU channel group Group of CAN L-PDUs, which belong to just one underlying net-

<span id="page-13-0"></span>Tx request Transmit request to the CAN Interface module from a upper layer

— AUTOSAR CONFIDENTIAL —

module of the CanIf

with the lowest values will be extracted.

Hardware Unit may access different networks.

to store whole receive L-PDUs.

<span id="page-13-2"></span>Hardware object / HW object A CAN hardware object is defined as a PDU buffer inside the

face Layer for i.e. software filtering.

CanIf Controller mode state ma-

<span id="page-13-1"></span>CanIf Receive L-PDU / CanIf Rx

CanIf Receive L-PDU buffer /

<span id="page-13-5"></span>CanIf Transmit L-PDU / CanIf Tx

<span id="page-13-7"></span>CanIf Transmit L-PDU buffer /

<span id="page-13-4"></span>Hardware Receive Handle

<span id="page-13-3"></span>Hardware Transmit Handle

Inner priority inversion

Outer priority inversion

<span id="page-13-6"></span>Physical channel

14 of 212

Integration Code

chine

CanIfRxBuffer

CanIfTxBuffer

(HRH)

(HTH)

<span id="page-14-0"></span>**3 Related documentation**

<span id="page-14-2"></span>[1] Specification of CAN Driver

AUTOSAR\_SWS\_CANDriver

<span id="page-14-3"></span>[2] Specification of CAN Transceiver Driver AUTOSAR\_SWS\_CANTransceiverDriver

<span id="page-14-5"></span>[4] Specification of CAN Network Management AUTOSAR\_SWS\_CANNetworkManagement

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-14-10"></span>[9] General Specification of Basic Software Modules

<span id="page-14-11"></span>[10] General Requirements on Basic Software Modules

<span id="page-14-14"></span><span id="page-14-13"></span>[12] ISO 11898-1:2003 – Road vehicles – Controller area network (CAN)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-14-4"></span>[3] Specification of CAN State Manager AUTOSAR\_SWS\_CANStateManager

<span id="page-14-6"></span>[5] Specification of CAN Transport Layer AUTOSAR\_SWS\_CANTransportLayer

<span id="page-14-7"></span>[6] Specification of PDU Router

<span id="page-14-8"></span>[7] Layered Software Architecture

AUTOSAR\_TR\_Glossary

<span id="page-14-12"></span>[11] Requirements on CAN AUTOSAR\_SRS\_CAN

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

[13] Specification of ECU State Manager

<span id="page-14-15"></span>[14] Specification of ECU Configuration

AUTOSAR\_SWS\_ECUStateManager

AUTOSAR\_TPS\_ECUConfiguration

<span id="page-14-9"></span>[8] Glossary

15 of 212

AUTOSAR\_SWS\_PDURouter

**Bibliography**

<span id="page-14-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-15-0"></span>**3.2 Related specification**

quired specification for CAN Interface.

16 of 212

General], which is also valid for CAN Interface.

AUTOSAR provides a General Specification on Basic Software modules [\[9,](#page-14-10) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-16-0"></span>**4 Constraints and assumptions**

<span id="page-16-2"></span>**4.2 Applicability to car domains**

used.

17 of 212

The CAN Interface can be used for CAN communication only and is specifically designed to operate with one or multiple underlying CAN Drivers and CAN Transceiver Drivers. Several CAN Driver modules covering different CAN Hardware Units are represented by just one generic interface as specified in the CAN Driver specification [\[1\]](#page-14-2). As well in the same manner several CAN Transceiver Driver modules covering different CAN Transceiver devices are represented by just one generic interface as specified in the CAN Transceiver Driver specification [\[2,](#page-14-3) Specification of CAN Transceiver Driver].

Please be aware that an active PnTxFilter ensures that the first messages on bus is CanIfTxPduPnFilterPdu. In case that CanIfTxPduPnFilterPdu is the NM-PDU the COM-Stack start up takes care that the PduGroups are disabled until successful transmission of that PDU. However, transmit requests for other PDUs (i.e. initially started PDUs, TP-PDUs, XCP-PDUs) will be rejected until the configured PDU was sent. Only the very first PDU which initiates the Wake-up of the Network has to be the CanIfTx-PduPnFilterPdu. In case communication is ongoing and there is an successful reception of frame with PnTxFilter enabled, PnTxFilter shall be disabled. The PnTxFilter is

in this case not needed since an Ack will be provided by an already active Node.

The CAN Interface can be used for all domain applications when the CAN protocol is

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

Other protocols than CAN (i.e. LIN or FlexRay) are not supported.

<span id="page-16-1"></span>**4.1 Limitations**

<span id="page-17-0"></span>**5 Dependencies to other modules**

[Figure](#page-17-1) [5.1\)](#page-17-1).

18 of 212

This section describes the relations to other modules within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information and services, which are required by the CAN Interface Layer from other modules (see

<span id="page-17-1"></span>**Figure 5.1: CANIF dependencies in AUTOSAR BSW**

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-18-0"></span>**5.1 Upper Protocol Layers**

module (Abbr.: [J1939Nm](#page-12-13)).

[section](#page-53-1) [7.17](#page-53-1) ["Data integrity"](#page-53-1).

refer directly to the CAN Hardware.

Controllers and CAN Transceivers.

to the CanIf.

19 of 212

<span id="page-18-3"></span>**5.4 Lower layers: CAN Driver**

<span id="page-18-1"></span>**5.2 Initialization: Ecu State Manager**

<span id="page-18-2"></span>**5.3 Mode Control: CAN State Manager**

position in the AUTOSAR Basic Software Architecture.

control of operation modes is done in CanSm only.

Inside the AUTOSAR BSW architecture the upper layers of the CAN Interface module (Abbr.: [CanIf](#page-12-1)) are represented by the PDU Router module (Abbr.: [PduR](#page-12-6)), CAN Network Management module (Abbr.: [CanNm](#page-12-7)), CAN Transport Layer module (Abbr.: [CanTp](#page-12-8)), CAN State Manager module (Abbr.: [CanSm](#page-12-9)), ECU State Manager module (Abbr.: [EcuM](#page-12-10)), Complex Driver modules (Abbr.: *CDD*), Universal Calibration Protocol module (Abbr.: *XCP*), Global Time Synchronization over CAN (Abbr.: [CanTSyn](#page-12-11)), J1939 Transport Layer module (Abbr.: [J1939Tp](#page-12-12)) and J1939 Network Management

The AUTOSAR BSW architecture indicates that the application data buffers are located in the upper layer, to which they belong. Direct access to these buffers is prohibited. The buffer location is passed by the CanIf from or to the CAN Driver module (Abbr.: [CanDrv](#page-12-5)) during transmission and reception. During execution of these transmission/reception indication services buffer location is passed. Data integrity is guaranteed by use of lock mechanisms each time the buffer has been accessed. See

The API used by the CanIf consists of notification services as basic agents for the transfer of CAN related data (i.e. Data Length) to the target upper layer. The call parameters of these services points to the information buffered in the CanDrv or they

The EcuM initializes the CanIf (refer to [\[3,](#page-14-4) Specification of ECU State Manager]).

The CanSm module is responsible for mode control management of all supported CAN

The main lower layer CAN device driver is represented by the CanDrv (see [\[1,](#page-14-2) Specification of CAN Driver]). The CanIf has a close relation to the CanDrv as a result of its

The CanDrv provides a hardware abstracted access to the CAN Controller only, but

The CanDrv detects and processes events of the CAN Controllers and notifies those

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

The CanIf passes operation mode requests of the CanSm to the corresponding under-

[CanDrv](#page-12-5) provides a normalized L-PDU to ensure hardware independence of [CanIf](#page-12-1). The pointer to this normalized L-PDU points either to a temporary buffer (for e.g. data normalizing) or to the CAN hardware dependent [CanDrv](#page-12-5). For [CanIf](#page-12-1) the kind of L-PDU

The CanIf provides notification services used by the CanDrv in all notifications scenarios, for example: *transmit confirmation* [\(subsection](#page-101-0) [8.4.2](#page-101-0) ["CanIf\\_TxConfirmation"](#page-101-0), see [\[SWS\\_CANIF\\_00007\]](#page-101-1)), *receive indication* [\(subsection](#page-103-0) [8.4.3](#page-103-0) ["CanIf\\_RxIndication"](#page-103-0), see [\[SWS\\_CANIF\\_00006\]](#page-103-1)), *transmit cancellation notification* [\(subsec](#page-104-0)[tion](#page-104-0) [8.4.4](#page-104-0) ["CanIf\\_ControllerBusOff"](#page-104-0), see [\[SWS\\_CANIF\\_00218\]](#page-104-1)) and *notification*

In case of using multiple CanDrv serving different interrupt vectors these callback services mentioned above must be re-entrant, refer to [section](#page-66-0) [7.24](#page-66-0) ["Multiple CAN Driver](#page-66-0)

The callback services called by the CanDrv are declared and implemented inside the CanIf. The callback services called by the CanIf are declared and placed inside the appropriate upper communication service layer, for example PduR, CanNm, CanTp.

The number of configured CAN Controllers does not necessarily belong to the number of used CAN Transceivers. In case multiple CAN Controllers of a different types operate on the same CAN network, one CAN Transceiver and [CanTrcv](#page-12-14) is sufficient, whereas dependent to the type of the CAN Controller devices one or two different CanDrv are

The second available lower layer CAN device driver is represented by the CanTrcv (see

Each CanTrcv itself does operation mode control of the CAN Transceiver device. The CanIf just maps all APIs of several underlying CanTrcvs to a unique one, thus CanSm is able to trigger a transition of the corresponding CAN Transceiver modes. No control

The CanIf maps the following services of all underlying CanTrcvs to one unique interface. These are further described in the CAN Transceiver Driver SWS (see [\[2,](#page-14-3) Specifi-

• Unique CanTrcv mode request and read services to manage the operation modes

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

or handling functionality belonging to CanTrcv is done inside the CanIf.

• Read service for CAN Transceiver *wake up reason* support.

*of a controller mode change* [\(subsection](#page-108-0) [8.4.8,](#page-108-0) see [\[SWS\\_CANIF\\_00699\]](#page-108-1)).

[support"](#page-66-0). Reentrancy of callback functions is specified in [section](#page-100-0) [8.4.](#page-100-0)

The CanIf structure is specified in [section](#page-21-0) [5.7](#page-21-0) ["File structure"](#page-21-0).

needed (see [section](#page-36-1) [7.5](#page-36-1) ["Physical channel view"](#page-36-1)).

[\[2,](#page-14-3) Specification of CAN Transceiver Driver]).

cation of CAN Transceiver Driver]):

20 of 212

<span id="page-19-0"></span>**5.5 Lower layers: CAN Transceiver Driver**

of each underlying CAN Transceiver device.

lying CAN Controllers.

buffer is invisible.

• Mode request service to *enable*/*disable*/*clear* wake up event state of each used

CAN transceiver ([CanIf\\_SetTrcvMode\(\)](#page-89-1), see [\[SWS\\_CANIF\\_00287\]](#page-89-2)).

The [CanIf](#page-12-1) design is optimized to manage CAN protocol specific capabilities and han-

The CanIf is capable to change the CAN configuration without a *re-build*. Therefore, the function [CanIf\\_Init\(\)](#page-76-3) (see [\[SWS\\_CANIF\\_00001\]](#page-76-4)) retrieves the required CAN configuration information from configuration containers and parameters, which are specified (linked as references, or additional parameters) in [chapter](#page-149-0) [10,](#page-149-0) see [Figure](#page-150-1) [10.1.](#page-150-1)

• Number of CAN Controllers. The number of CAN Controllers is necessary for dispatching of transmit and receive L-PDUs and for the control of the status of

• Number of Hardware Object Handles. To supervise transmit requests the CAN Interface needs to know the number of HTHs and the assignments between each HTH and the corresponding CAN Controller (see CANIF\_HTH\_CAN\_CONTROLLER\_ID\_REF, *ECUC\_CanIf\_00625*;

• Range of received CAN IDs passing hardware acceptance filter for each hardware object. The CAN Interface uses fixed assignments between HRHs and L-PDUs to be received in the corresponding hardware object to conduct a search algorithm (see [section](#page-62-2) [7.20](#page-62-2) ["Software receive filter"](#page-62-2), see CANIF\_SOFTWARE\_FILTER\_HRH, CANIF\_HRH\_CAN\_CONTROLLER\_ID\_REF,

[CanIf](#page-12-1) needs information about all used upper communication service layers and [L-](#page-12-3)[SDU](#page-12-3)s to be dispatched. The following information has to be set up at configuration time

• Transmitting upper layer module and transmit *I-PDU* for each transmit [L-SDU](#page-12-3).

• Receiving upper layer module and receive *I-PDU* for each receive [L-SDU](#page-12-3).

The CanIf needs the description of the controller and the own ECU, which is connected to one or multiple CAN networks. The following information is therefore retrieved from the CAN communication matrix, part of the AUTOSAR system configuration (see containers: CanIfTxPduConfig, *ECUC\_CanIf\_00248*; CanIfRxPduConfig,

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-20-0"></span>**5.6 Configuration**

dling of the used underlying CAN Controller.

This section gives a summary of the retrieved information, e.g.:

CANIF\_HTH\_ID\_SYMREF, *ECUC\_CanIf\_00627*).

CANIF\_HRH\_ID\_SYMREF, *ECUC\_CanIf\_00634*)

for integration of [CanIf](#page-12-1) inside the AUTOSAR COM stack:

(see [CanIfTxPduId](#page-169-0)).

(see [CanIfRxPduId](#page-178-0)).

*ECUC\_CanIf\_00249*):

21 of 212

=> Used for dispatching of transmit confirmation services

=> Used for [L-SDU](#page-12-3) dispatching during receive indication

the available CAN Drivers (see CanIfCanControllerIdRef).

• All L-PDUs received on each physical channel of this ECU. => Used for software filtering and receive [L-SDU](#page-12-3) dispatch

• Properties of these L-PDUs (ID, Data Length).

=> Used for the transmit confirmation services

=> Used for the L-PDU dispatch

• Symbolic [L-PDU](#page-12-4)/[L-SDU](#page-12-3) name.

<span id="page-21-0"></span>**5.7 File structure**

CanIf\_Cfg.c. c*()*

c*()*

<span id="page-21-1"></span>**5.7.1 Code file structure**

<span id="page-21-2"></span>**5.7.2 Header file structure**

declared within CanIf.c.

22 of 212

=> Used for the transmit request and Transmit L-PDU dispatch

• Transmitter for each transmitted [L-SDU](#page-12-3) (i.e. PduR, CanNm, CanTp).

• Receiver for each receive [L-SDU](#page-12-3) (i.e. PduR, CanNm, CanTp)

=> Used for the representation of Rx/Tx data buffer addresses

• All [L-SDU](#page-12-3)s that shall be transmitted by each physical channel on this ECU.

=> Used for software filtering, receive indication services, Data Length Check

<span id="page-21-3"></span>**[SWS\_CANIF\_00377]** d [CanIf](#page-12-1) shall access the location of the API of all used underlying [CanDrv](#page-12-5)s for pre-compile time configuration either by using of external declaration in includes of all [CanDrv](#page-12-5)s public header files can\_<x>.h or by the code file

<span id="page-21-4"></span>**[SWS\_CANIF\_00378]** d [CanIf](#page-12-1) shall access the location of the API of all used underlying [CanDrv](#page-12-5)s for link time configuration by a set of function pointers for each [CanDrv](#page-12-5).

Rationale for [\[SWS\\_CANIF\\_00377\]](#page-21-3) and [\[SWS\\_CANIF\\_00378\]](#page-21-4): The API of all used

**[SWS\_CANIF\_00672]** d The header file CanIf.h only contains extern declarations of

Constants, global data types and functions that are only used by [CanIf](#page-12-1) internally, are

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

The values for the function pointers for each [CanDrv](#page-12-5) are given at link time.

underlying [CanDrv](#page-12-5) must be known at the latest at *link time*.

The include file structure can be constructed as shown in [Figure](#page-22-0) [5.2.](#page-22-0)

constants, global data and services that are specified in [CanIf](#page-12-1). c*()*

**[SWS\_CANIF\_00643]** d The generic type definitions of [CanIf](#page-12-1) which are described in [section](#page-74-2) [8.2](#page-74-2) shall be performed in the header file CanIf\_Types.h. This file has to be

<span id="page-22-0"></span>**Figure 5.2: Code and include file structure**

**[SWS\_CANIF\_00463]** d [CanIf](#page-12-1) include the header files <Module>.h according to

(e.g.: CanTrcv\_99\_Ext1.h)

— AUTOSAR CONFIDENTIAL —

(e.g.: Can\_99\_Ext1.h, Can\_99\_Ext2.h)

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-22-1"></span>Can\_<vendorID>\_<Vendor specific name><driver

CanTrcv\_<vendorID>\_<Vendor specific name><driver

abbreviation>.h for services and type definitions of the CanDrv

abbreviation>.h for services and type definitions of the [CanTrcv](#page-12-14)

included in the header file CanIf.h. c*()*

Table [5.1.](#page-22-1) c*()*

Can\_GeneralTypes.h for general CAN stack type declarations

Compiler.h for compiler specific language extensions

<span id="page-23-0"></span>PduR\_CanIf.h for services and callback declarations of the [PduR](#page-12-6) SchM\_CanIf.h for services and callback declarations of the [SchM](#page-12-15)

<span id="page-23-1"></span>CanSM\_Cbk.h for callback declarations of the [CanSm](#page-12-9) CanNm\_Cbk.h for callback declarations of the [CanNm](#page-12-7) CanTp\_Cbk.h for callback declarations of the [CanTp](#page-12-8) EcuM\_Cbk.h for callback declarations of the [EcuM](#page-12-10)

Xcp\_Cbk.h for callback declarations of the *XCP* CanTSyn\_Cbk.h for callback declarations of the [CanTSyn](#page-12-11) J1939Tp\_Cbk.h for callback declarations of the [J1939Tp](#page-12-12) J1939Nm\_Cbk.h for callback declarations of the [J1939Nm](#page-12-13)

**nitions**

24 of 212

ing to Table [5.3.](#page-23-1) c*()*

MemMap.h for accessing the module specific functionality provided by the

**Table 5.1: CanIf include header files**

<span id="page-23-3"></span>**[SWS\_CANIF\_00208]** d [CanIf](#page-12-1) shall include the header files <Module>\_CanIf.h of those upper layer modules, from which declarations of only [CanIf](#page-12-1) specific API services or type definitions are needed according to Table [5.2.](#page-23-0) c*[\(SRS\\_BSW\\_00415\)](#page-27-0)*

**Table 5.2: CanIf include header files upper layer CanIf specific API services or type defi-**

**[SWS\_CANIF\_00233]** d [CanIf](#page-12-1) shall include the header files <Module>\_Cbk.h, in which the callback functions called by [CanIf](#page-12-1) at the upper layers are declared accord-

<CDD>\_Cbk.h for callback declarations of *CDD*; <CDD> is configurable via parameter CANIF\_CDD\_HEADERFILE (see *ECUC\_CanIf\_00671*)

**Table 5.3: CanIf include header files upper layer callback functions**

**[SWS\_CANIF\_00280]** d [CanIf](#page-12-1) shall include the header files <Module>.h, which con-

for configuration data of [CanDrv](#page-12-5) (e.g.: Can\_99\_Ext1.h)

— AUTOSAR CONFIDENTIAL —

for configuration data of [CanTrcv](#page-12-14) (e.g.: CanTrcv\_99\_Ext1.h)

Document ID 012: AUTOSAR\_SWS\_CANInterface

tain the configuration data used by [CanIf](#page-12-1) according to Table [5.4.](#page-23-2) c*()*

PduR.h for PduR configuration data (e.g. PduR target PDU Ids) CanNm.h for CanNm configuration data (e.g. CanNm target PDU Ids) CanTp.h for CanTp configuration data (e.g. CanTp target PDU Ids) Xcp.h for XCP configuration data (e.g. XCP target PDU Ids)

<span id="page-23-2"></span>Can\_<vendorID>\_<Vendor specific name><driver abbreviation>.h

CanTrcv\_<Vendor Id>\_<Vendor specific name><driver abbreviation>.h

BSW Memory Mapping

Note: The following header files are indirectly included by ComStack\_Types.h:

ComStack\_Types.h for COM related type definitions

Std\_Types.h for AUTOSAR standard types Platform\_Types.h for platform specific types

J1939Tp.h for J1939Tp configuration data (e.g. J1939Tp target PDU Ids) J1939Nm.h for J1939Nm configuration data (e.g. J1939Nm target PDU Ids)

25 of 212

**Table 5.4: CanIf include header files configuration data**

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00001\]](#page-76-4)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-25-0"></span>**6 Requirements Tracing**

The following tables references the requirements specified in [\[10\]](#page-14-11) as well as [\[11\]](#page-14-12) and links to the fulfillment of these. Please note that if column 'Satisfied by' is empty for a specific requirement this means that this requirement is not fulfilled by this document.

shall conform to the MISRA C 2012 Standard.

initialize variables and hardware in a separate

shall be done by the Operating System, complex

provide configuration rules and constraints to

defined in a common API in the Basis-SW

information about their dependency from faults,

Basic Software Modules shall be compatible

<span id="page-25-9"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_CANIF\\_00999\]](#page-211-1)

define global data in their header files, but in the

indicate all global data with read-only purposes by explicitly assigning the const keyword

<span id="page-25-1"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_CANIF\\_00064\]](#page-53-2)

— AUTOSAR CONFIDENTIAL —

shall support a tool based configuration

Modules shall be documented for a defined configuration for all supported platforms.

**Requirement Description Satisfied by**

<span id="page-25-8"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C language

<span id="page-25-14"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic SW

<span id="page-25-2"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be able to

initialization function

<span id="page-25-3"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic Software

drivers or modules

<span id="page-25-4"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software Modules shall

<span id="page-25-6"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a function

<span id="page-25-5"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components shall provide

<span id="page-25-13"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built inside the

<span id="page-25-10"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules shall be

<span id="page-25-11"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules shall not

<span id="page-25-12"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software Modules shall

C file

26 of 212

<span id="page-25-7"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt service routines

enable plausibility checks

signal qualities, driver demands

with the strategy used in the system

compiler and platform independent

> [\[SWS\\_CANIF\\_00311\]](#page-78-1) [\[SWS\\_CANIF\\_00313\]](#page-78-2) [\[SWS\\_CANIF\\_00319\]](#page-81-0) [\[SWS\\_CANIF\\_00320\]](#page-81-1) [\[SWS\\_CANIF\\_00325\]](#page-83-0) [\[SWS\\_CANIF\\_00326\]](#page-83-1) [\[SWS\\_CANIF\\_00331\]](#page-84-2) [\[SWS\\_CANIF\\_00336\]](#page-85-1) [\[SWS\\_CANIF\\_00341\]](#page-86-1) [\[SWS\\_CANIF\\_00346\]](#page-87-1) [\[SWS\\_CANIF\\_00352\]](#page-88-1) [\[SWS\\_CANIF\\_00353\]](#page-88-2) [\[SWS\\_CANIF\\_00364\]](#page-91-1) [\[SWS\\_CANIF\\_00398\]](#page-95-1) [\[SWS\\_CANIF\\_00404\]](#page-96-1) [\[SWS\\_CANIF\\_00410\]](#page-102-0) [\[SWS\\_CANIF\\_00416\]](#page-103-2) [\[SWS\\_CANIF\\_00417\]](#page-103-3) [\[SWS\\_CANIF\\_00419\]](#page-103-4) [\[SWS\\_CANIF\\_00429\]](#page-104-2) [\[SWS\\_CANIF\\_00535\]](#page-94-1) [\[SWS\\_CANIF\\_00536\]](#page-94-2) [\[SWS\\_CANIF\\_00537\]](#page-92-0) [\[SWS\\_CANIF\\_00538\]](#page-89-3) [\[SWS\\_CANIF\\_00648\]](#page-90-1) [\[SWS\\_CANIF\\_00649\]](#page-92-1) [\[SWS\\_CANIF\\_00650\]](#page-91-2) [\[SWS\\_CANIF\\_00652\]](#page-82-2) [\[SWS\\_CANIF\\_00656\]](#page-79-1) [\[SWS\\_CANIF\\_00657\]](#page-87-2) [\[SWS\\_CANIF\\_00774\]](#page-78-3) [\[SWS\\_CANIF\\_00860\]](#page-86-2) [\[SWS\\_CANIF\\_00869\]](#page-99-2) [\[SWS\\_CANIF\\_00872\]](#page-100-2) [\[SWS\\_CANIF\\_00873\]](#page-110-2) [\[SWS\\_CANIF\\_00898\]](#page-79-2) [\[SWS\\_CANIF\\_00899\]](#page-79-3)

> [\[SWS\\_CANIF\\_00135\]](#page-51-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_91002\]](#page-76-5)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00142\]](#page-74-4)

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-26-3"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software Modules shall

<span id="page-26-0"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service routines and

shall be kept short

<span id="page-26-4"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software Modules shall

<span id="page-26-5"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros instead of

runtime is critical

informations

<span id="page-26-7"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall provide an

<span id="page-26-6"></span>**[SRS\_BSW\_00341]** Module documentation shall contains all needed

<span id="page-26-1"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and constants

type header file

27 of 212

avoid the duplication of code

functions that are running in interrupt context

functions where source code is used and

<span id="page-26-2"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown [\[SWS\\_CANIF\\_00999\]](#page-211-1)

shall be placed and organized in a standard

— AUTOSAR CONFIDENTIAL —

XML file that contains the meta data

check passed API parameters for validity

[\[SWS\\_CANIF\\_00142\]](#page-74-4)

[\[SWS\\_CANIF\\_00001\]](#page-76-4)

[\[SWS\\_CANIF\\_00142\]](#page-74-4)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00001\]](#page-76-4)

[\[SWS\\_CANIF\\_00158\]](#page-87-3)

[\[SWS\\_CANIF\\_00158\]](#page-87-3)

[\[SWS\\_CANIF\\_00001\]](#page-76-4)

[\[SWS\\_CANIF\\_00208\]](#page-23-3)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-27-1"></span>**[SRS\_BSW\_00353]** All integer type definitions of target and compiler

a single type header

<span id="page-27-4"></span>**[SRS\_BSW\_00358]** The return type of init() functions implemented

<span id="page-27-2"></span>**[SRS\_BSW\_00361]** All mappings of not standardized keywords of

<span id="page-27-6"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a function to

<span id="page-27-7"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software Modules shall

existence of the API

<span id="page-27-0"></span>**[SRS\_BSW\_00415]** Interfaces which are provided exclusively for

<span id="page-27-8"></span>**[SRS\_BSW\_00416]** The sequence of modules to be initialized shall be configurable

<span id="page-27-18"></span>**[SRS\_BSW\_00417]** Software which is not part of the SW-C shall

<span id="page-27-9"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR interfaces shall

<span id="page-27-10"></span>**[SRS\_BSW\_00424]** BSW module main processing functions shall

<span id="page-27-11"></span>**[SRS\_BSW\_00425]** The BSW module description template shall

<span id="page-27-12"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data consistency of

<span id="page-27-13"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and documented

<span id="page-27-14"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main processing

<span id="page-27-16"></span>**[SRS\_BSW\_00432]** Modules should have separate main processing

<span id="page-27-17"></span>**[SRS\_BSW\_00433]** Main processing functions are only allowed to

or sequence

data path

Scheduler

28 of 212

<span id="page-27-5"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

header file

operational.

Template

module implementation

keyword header

<span id="page-27-19"></span>**[SRS\_BSW\_00373]** The main processing function of each

<span id="page-27-3"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

void

specific scope shall be placed and organized in

by AUTOSAR Basic Software Modules shall be

compiler specific scope shall be placed and organized in a compiler specific type and

AUTOSAR Basic Software Module shall be named according the defined convention

<span id="page-27-20"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type [\[SWS\\_CANIF\\_00999\]](#page-211-1)

read out the version information of a dedicated

apply a naming rule for enabling/disabling the

configuration structure as single parameter

one module shall be separated into a dedicated

report error events only after the DEM is fully

be describable with the means of the SW-C

provide means to model the defined trigger

data which is shared between BSW modules

function(s) has to be executed in a specific order

<span id="page-27-15"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_CANIF\\_00999\]](#page-211-1)

be called from task bodies provided by the BSW

— AUTOSAR CONFIDENTIAL —

functions for read/receive and write/transmit

in the BSW module description template

not be allowed to enter a wait state

conditions of schedulable objects

[\[SWS\\_CANIF\\_00023\]](#page-31-1)

[\[SWS\\_CANIF\\_00012\]](#page-116-1)

[\[SWS\\_CANIF\\_00026\]](#page-64-2)

[\[SWS\\_CANIF\\_00005\]](#page-80-1)

[\[SWS\\_CANIF\\_00007\]](#page-101-1)

[\[SWS\\_CANIF\\_00068\]](#page-46-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00104\]](#page-149-2)

[\[SWS\\_CANIF\\_00030\]](#page-63-1)

[\[SWS\\_CANIF\\_00001\]](#page-76-4)

[\[SWS\\_CANIF\\_00001\]](#page-76-4)

[\[SWS\\_CANIF\\_00003\]](#page-77-1)

[\[SWS\\_CANIF\\_00229\]](#page-78-4)

[\[SWS\\_CANIF\\_00014\]](#page-120-1)

[\[SWS\\_CANIF\\_00033\]](#page-47-3)

[\[SWS\\_CANIF\\_00194\]](#page-82-3)

[\[SWS\\_CANIF\\_00381\]](#page-45-2) [\[SWS\\_CANIF\\_00382\]](#page-42-1) [\[SWS\\_CANIF\\_00881\]](#page-45-3)

[\[SWS\\_CANIF\\_00194\]](#page-82-3)

[\[SWS\\_CANIF\\_00230\]](#page-84-4)

[\[SWS\\_CANIF\\_00230\]](#page-84-4)

[\[SWS\\_CANIF\\_00179\]](#page-58-0)

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-28-0"></span>**[SRS\_Can\_01001]** The CAN Interface implementation and interface

<span id="page-28-18"></span>**[SRS\_Can\_01003]** The appropriate higher communication stack

occurred reception

<span id="page-28-7"></span>**[SRS\_Can\_01005]** The CAN Interface shall perform a check for

<span id="page-28-12"></span>**[SRS\_Can\_01008]** The CAN Interface shall provide a transmission request service

<span id="page-28-17"></span>**[SRS\_Can\_01009]** The CAN Interface shall provide a transmission confirmation dispatcher

<span id="page-28-3"></span>**[SRS\_Can\_01011]** The CAN Interface shall provide a transmit

<span id="page-28-21"></span>**[SRS\_Can\_01014]** The CAN State Manager shall offer a network

<span id="page-28-20"></span>**[SRS\_Can\_01015]** The CAN Interface configuration shall be able to

<span id="page-28-6"></span>**[SRS\_Can\_01018]** The CAN Interface shall allow the configuration

<span id="page-28-8"></span>**[SRS\_Can\_01021]** CAN The CAN Interface shall implement an interface for initialization

<span id="page-28-10"></span>**[SRS\_Can\_01027]** The CAN Interface shall provide a service to

<span id="page-28-11"></span>**[SRS\_Can\_01028]** The CAN Interface shall provide a service to

<span id="page-28-19"></span>**[SRS\_Can\_01029]** The CAN Interface shall report bus-off state of a device to an upper layer

<span id="page-28-4"></span>**[SRS\_Can\_01114]** Data Consistency of L-PDUs to transmit shall be

<span id="page-28-1"></span>**[SRS\_Can\_01126]** The CAN stack shall be able to produce 100%

<span id="page-28-14"></span>**[SRS\_Can\_01129]** The CAN Interface module shall provide a

<span id="page-28-16"></span>**[SRS\_Can\_01131]** The CAN Interface module shall provide the

<span id="page-28-5"></span>**[SRS\_Can\_01136]** The CAN Interface module shall provide a

event

29 of 212

mechanism)

guaranteed

bus load

<span id="page-28-13"></span>**[SRS\_Can\_01125]** The CAN stack shall ensure not to lose

<span id="page-28-9"></span>**[SRS\_Can\_01022]** The CAN Interface shall support the selection of configuration sets

change the CAN Controller mode.

query the CAN controller state

messages in receive direction

procedural interface to read out data of single CAN messages by upper layers (Polling

<span id="page-28-15"></span>**[SRS\_Can\_01130]** Receive Status Interface of CAN Interface [\[SWS\\_CANIF\\_00202\]](#page-84-3)

service to check for validation of a CAN wake-up

— AUTOSAR CONFIDENTIAL —

possibility to have polling and callback notification mechanism in parallel

buffer

layers

matrix.

Controller and CAN Transceiver

correct DLC of received PDUs

shall be independent from underlying CAN

shall be notified by the CAN Interface about an

configuration independent interface for upper

import information from CAN communication

of its software reception filter Pre-Compile-Time as well as Link-Time and Post-Build-Time

<span id="page-28-2"></span>**[SRS\_Can\_01020]** The TX-Buffer shall be statically configurable [\[SWS\\_CANIF\\_00063\]](#page-45-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00281\]](#page-40-0) [\[SWS\\_CANIF\\_00877\]](#page-40-1)

[\[SWS\\_CANIF\\_00243\]](#page-80-2) [\[SWS\\_CANIF\\_00877\]](#page-40-1)

[\[SWS\\_CANIF\\_00286\]](#page-58-1)

[\[SWS\\_CANIF\\_00877\]](#page-40-1)

[\[SWS\\_CANIF\\_91002\]](#page-76-5)

[\[SWS\\_CANIF\\_91001\]](#page-79-4)

<span id="page-29-6"></span>**[SRS\_Can\_01139]** The CAN Interface and Driver shall offer a CAN

<span id="page-29-0"></span>**[SRS\_Can\_01140]** The CAN Interface shall support both Standard

<span id="page-29-1"></span>**[SRS\_Can\_01141]** The CAN Interface shall support both Standard

time on one network

<span id="page-29-3"></span>**[SRS\_Can\_01151]** The CAN Interface shall provide a service to

<span id="page-29-2"></span>**[SRS\_Can\_01162]** The CAN Interface shall support classic CAN and CAN FD frames

<span id="page-29-5"></span>**[SRS\_Can\_01169]** The CAN interface shall provide a function to

30 of 212

<span id="page-29-4"></span>**[SRS\_Can\_01168]** The CAN Interface shall implement an interface for de-initialization

Controller specific interface for initialization

(11bit) and Extended (29bit) Identifiers at same

return the current CAN controller error state

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

(11bit) and Extended (29bit) Identifiers

check for a CAN Wake-up event.

<span id="page-30-0"></span>**7 Functional specification**

The services of [CanIf](#page-12-1) can be divided into the following main groups:

services are called within the corresponding *ISRs* in [CanDrv](#page-12-5).

[Controller](#page-12-2), for example reception of a [L-PDU](#page-12-4).

tion mode depending on the used [CAN Controller](#page-12-2)s.

services are performed in accordance with the configuration.

The following paragraphs describe the functionality of [CanIf](#page-12-1).

tion, polling driven transmit and interrupt driven reception, etc.

iii. Mixed Mode: interrupt and polling driven [CanDrv](#page-12-5)

[CanDrv](#page-12-5) processes interrupts triggered by the [CAN Controller](#page-12-2). [CanIf](#page-12-1), which is event based, is notified when an event occurs. In this case the relevant [CanIf](#page-12-1)

[CanDrv](#page-12-5) is triggered by the [SchM](#page-12-15) and performs subsequent processes (*Polling Mode*). In this case Can\_MainFunction\_<Write/Read/BusOff/Wakeup/ Transceiver>() must be called periodically within a defined time interval. [CanIf](#page-12-1) is notified by [CanDrv](#page-12-5) about events (*Reception*, *Transmission*, *BusOff*, *Transmit Cancelation*, *Timeout*), that occurred in one of the [CAN Controller](#page-12-2)s, equally to the interrupt driven operation. [CanDrv](#page-12-5) is responsible for the update of the corresponding information which belongs to the occurred event in the [CAN](#page-12-2)

The functionality can be divided between *interrupt driven* and *polling driven* opera-

Examples: Polling driven *FullCAN* reception and interrupt driven *BasicCAN* recep-

This specification describes a unique interface, which is valid for all three types of operation modes. Summarized, [CanIf](#page-12-1) works in the same way, either if any events are processed on interrupt, task level or mixed. The only difference is the call context and probably the way of interruption of the notifications: *pre-emptive* or *co-operative*. All

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-30-1"></span>**7.1 General Functionality**

• Transmit request services

• Transmit confirmation services

• Reception indication services

• PDU mode control services

Possible applications of [CanIf](#page-12-1):

• Controller mode control services

• Initialization

i. Interrupt Mode

ii. Polling Mode

<span id="page-31-0"></span>**7.2 Hardware object handles**

concrete CAN hardware buffer properties.

• [Hardware Transmit Handle](#page-13-3) ([HTH](#page-12-17)) and

*reception*, software filtering shall be enabled in [CanIf](#page-12-1). c*()*

single or fixed group of Rx [L-SDU](#page-12-3) (CanRxPduIds). c*()*

• [Hardware Receive Handle](#page-13-4) ([HRH](#page-12-18)).

a target upper layer module. c*()*

<span id="page-31-1"></span>of hardware.

[Drv](#page-12-5):

c*()*

32 of 212

*[\(SRS\\_Can\\_01001\)](#page-28-0)*

identifier for communication buffers of the CAN mailbox.

[Hardware Object Handle](#page-12-16)s ([HOH](#page-12-16)) for transmission ([HTH](#page-12-17)) as well as for reception ([HRH](#page-12-18)) represent an abstract reference to a *CAN mailbox structure*, that contains CAN related parameters such as CanId, DLC and data. Based on the CAN hardware buffer abstraction each [Hardware Object](#page-13-2) is referenced in [CanIf](#page-12-1) independent of the CAN hardware buffer layout. The [HOH](#page-12-16) is used as a parameter in the calls of [CanDrv](#page-12-5)'s interface services and is provided by [CanDrv](#page-12-5)'s configuration and used by [CanDrv](#page-12-5) as

[CanIf](#page-12-1) acts only as user of the [Hardware Object Handle](#page-12-16), but does not interpret it on the basis of hardware specific information. [CanIf](#page-12-1) therefore remains independent

**[SWS\_CANIF\_00023]** d [CanIf](#page-12-1) shall avoid direct access to hardware specific communication buffers and shall access it exclusively via [CanDrv](#page-12-5) interface services. c

Rationale for [\[SWS\\_CANIF\\_00023\]](#page-31-1): [CanIf](#page-12-1) remains independent of hardware, because [CanDrv](#page-12-5) interfaces are called with [HOH](#page-12-16) parameters, which abstract from the

Each [CAN Controller](#page-12-2) can provide multiple [CAN Transmit Hardware Object](#page-13-2)s in the CAN mailbox. These can be logically linked to one entire pool of [Hardware](#page-13-2)

**[SWS\_CANIF\_00662]** d [CanIf](#page-12-1) shall use two types of [HOH](#page-12-16)s to enable access to [Can-](#page-12-5)

**[SWS\_CANIF\_00291]** d Definition of [HRH](#page-12-18): The [HRH](#page-12-18) shall be a handle referencing a

**[SWS\_CANIF\_00665]** d The [HRH](#page-12-18) shall enable [CanIf](#page-12-1) to use *BasicCAN* or a *FullCAN* reception method of the referenced reception unit and to indicate a Received [L-SDU](#page-12-3) to

**[SWS\_CANIF\_00663]** d If the [HRH](#page-12-18) references a reception unit configured for *BasicCAN*

**[SWS\_CANIF\_00664]** d If multiple [HRH](#page-12-18)s are used, each [HRH](#page-12-18) shall belong at least to a

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

logical [Hardware Receive Object](#page-13-2) of the CAN Controller mailbox. c*()*

[Object](#page-13-2)s (multiplexed [Hardware Object](#page-13-2)s) and thus addressed by one [HTH](#page-12-17).

The [HRH](#page-12-18) can be configured to receive

• one single CanId (*FullCAN*)

• all CanIds.

33 of 212

• a group of single CanIds (*BasicCAN*)

• a range/area of CanIds (*BasicCAN*) or

**Figure 7.1: Mapping between PDU Ids and HW object handles**

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**[SWS\_CANIF\_00292]** d Definition of [HTH](#page-12-17): The [HTH](#page-12-17) shall be a handle referencing a

**[SWS\_CANIF\_00666]** d The [HTH](#page-12-17) shall enable [CanIf](#page-12-1) to use *BasicCAN* or *FullCAN* transmission method of the referenced transmission unit and to confirm a transmitted

<span id="page-33-1"></span>**[SWS\_CANIF\_00466]** d Each [CanIf Tx L-PDU](#page-13-5) shall statically be assigned to one [CanIfBufferCfg](#page-208-1) configuration container at configuration time (see [CanIfTxP-](#page-174-0)

Rationale for [\[SWS\\_CANIF\\_00466\]](#page-33-1): [CanIf Tx L-PDU](#page-13-5)s do not refer [HTH](#page-12-17)s, but [Can-](#page-208-1)

**[SWS\_CANIF\_00667]** d If multiple [HTH](#page-12-17)s are used, each [HTH](#page-12-17) shall belong to a single

**[SWS\_CANIF\_00115]** d [CanIf](#page-12-1) shall be able to use all [HRH](#page-12-18)s and [HTH](#page-12-17)s of one [CanDrv](#page-12-5)

The dedicated [HRH](#page-12-18)s and [HTH](#page-12-17)s are derived from the configuration set of [CanDrv](#page-12-5). The definition of [HTH](#page-12-17)/[HRH](#page-12-18) inside the numbering area and [Hardware Object](#page-13-2)s is up to

[CanIf](#page-12-1) offers general access to the [CAN L-SDU](#page-12-3) related data for upper layers. Attributes of the following table are represented as configuration parameters and are

[CAN Identifier](#page-12-19) ([CanId](#page-12-19))

[CanIfRxPduDataLength](#page-178-1)

Reference to the PDU data (see [\[1,](#page-14-2) Specification of CAN Driver])

(see [CanIfRxPduCanIdRange](#page-183-2)),

[CanIfTxPduCanId](#page-168-0), range of [CanId](#page-12-19)s per *PDU*

CanIfRxPduCanId, [CanIfRxPduCanIdMask](#page-177-0)

Document ID 012: AUTOSAR\_SWS\_CANInterface

Type of [CAN Identifier](#page-12-19) (*StandardCAN*, *ExtendedCAN*) referenced from [CanDrv](#page-12-5) via [CanIfHthIdSymRef](#page-202-1), [CanIfHrhIdSymRef](#page-204-0)

**CAN Interface specific attributes CAN Protocol Control Information (PCI)**

[HTH](#page-12-17)/[HRH](#page-12-18) of the [CAN Controller](#page-12-2) Data Length and Data Length Code (*DLC*)

— AUTOSAR CONFIDENTIAL —

logical [Hardware Transmit Object](#page-13-2) of the CAN Controller mailbox. c*()*

[L-SDU](#page-12-3) to a target upper layer module. c*()*

[IfBufferCfg](#page-208-1), which in turn do refer [HTH](#page-12-17)s.

or fixed group of [Tx L-PDU](#page-13-5) (CanTxPduIds). c*()*

as common, single numbering area starting with zero. c*()*

[duBufferRef](#page-174-0)). c*()*

[CanDrv](#page-12-5).

<span id="page-33-0"></span>**7.3 Static L-PDUs**

specified in [chapter](#page-149-0) [10:](#page-149-0)

Method of SW filtering

[CanIfRxPduId](#page-178-0))

[CanIfTxPduType](#page-171-0)

34 of 212

[CanIfPrivateSoftwareFilterType](#page-153-0)

Direction of [L-PDU](#page-12-4) (Tx, Rx) [CanIfTxPduId](#page-169-0),

Target ID for the corresponding upper layer [CanIfTxPduUserTxConfirmationUL](#page-173-0), [CanIfRxPduUserRxIndicationUL](#page-180-0)

Type of [Transmit L-PDU](#page-13-5) (STATIC, DYNAMIC)

<span id="page-33-2"></span>Type of [Tx/Rx L-PDU](#page-13-1) (*FullCAN*, *BasicCAN*) [CanIfHthIdSymRef](#page-202-1), [CanIfHrhIdSymRef](#page-204-0)

**[SWS\_CANIF\_00046]** d [CanIf](#page-12-1) shall assign each [L-PDU](#page-12-4) to one [CAN Controller](#page-12-2) only. Thus, the assignment of single [L-PDU](#page-12-4)s to more than one [CAN Controller](#page-12-2) is

Rationale for [\[SWS\\_CANIF\\_00046\]](#page-33-2): This relation is used in order to ensure correct *L-SDU* dispatching at transmission confirmation and reception indication events. In this

[CanIf](#page-12-1) supports activation and deactivation of all [L-PDU](#page-12-4)s belonging to one [CAN Controller](#page-12-2) for transmission as well as for reception (see [7.19.2,](#page-60-0) see [CanIf\\_SetPduMode\(\)](#page-85-2), [\[SWS\\_CANIF\\_00008\]](#page-85-3)). For [L-PDU](#page-12-4) mode control refer

Each [L-PDU](#page-12-4) is associated with an upper layer module in order to ensure correct dispatching during reception, transmission confirmation, and data access. Each upper layer module can use the [L-PDU](#page-12-4)s to serve different [CAN Controller](#page-12-2)s simultane-

According to the *PDU* architecture defined for the entire AUTOSAR communication stack (see [\[7,](#page-14-8) Layered Software Architecture]), the usage of [L-PDU](#page-12-4)s is split in two

• For transmission request and transmission/reception polling API the upper layer module uses the [L-SDU](#page-12-3) ID (CanTxPduId/CanRxPduId) defined by [CanIf](#page-12-1) as

• For all callback APIs, which are invoked by [CanIf](#page-12-1) at upper layer modules, [CanIf](#page-12-1) passes the target PduId defined by each upper layer module as parameter.

The principle is that the caller must use the defined target [L-PDU](#page-12-4)/[L-SDU](#page-12-3) Id of the

If power on initialization is not performed and upper layer performs transmit requests to [CanIf](#page-12-1), no [L-SDU](#page-12-3)s are transmitted to lower layer and *DET* shall be invoked. Thus, no un-initialized data can be transmitted on the network. Behavior of [L-PDU](#page-12-4)/[L-SDU](#page-12-3)

[CanIf](#page-12-1) shall support the ability to filter incoming messages using the CanIfRxPdu-CanIdMask. The filtering shall be done by comparing the incoming [CanId](#page-12-19) with the stored [CanIfRxPduCanId](#page-176-1) after applying the [CanIfRxPduCanIdMask](#page-177-0) to both IDs. This should be done after the filtering of regular [CanId](#page-12-19)s without mask, to allow for separate handling of some of the [CanId](#page-12-19)s that fall into the range defined by the mask

Additionally, DYNAMIC Tx and Rx [L-SDU](#page-12-3)s shall be supported, where the [CanId](#page-12-19) resides

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

transmitting function is specified in detail in [subsection](#page-80-0) [8.3.6.](#page-80-0)

manner [CanIf](#page-12-1) is able to identify the [CAN Controller](#page-12-2) from the [L-PDU](#page-12-4).

prohibited. c*()*

to [section](#page-59-0) [7.19.](#page-59-0)

different ways:

parameter.

<span id="page-34-0"></span>**7.4 Dynamic L-PDUs**

or a [CanId](#page-12-19) based range.

35 of 212

in the MetaData of the [L-SDU](#page-12-3).

ously.

callee.

During transmission of dynamic [L-SDU](#page-12-3)s, when a [CanIfTxPduCanIdMask](#page-168-1) is defined, the variable parts of the [CanId](#page-12-19) provided via the MetaData must be merged with the [CanId](#page-12-19) by using this mask. When no [CanIfTxPduCanIdMask](#page-168-1) and no [CanIfTxPdu-](#page-168-0)

During reception of dynamic [L-SDU](#page-12-3)s, the received [CanId](#page-12-19) shall be placed in the [L-SDU](#page-12-3) MetaData. The content of the MetaData is independent of the [CanIfRxPduCanId-](#page-177-0)

**[SWS\_CANIF\_00844]** d [CanIf](#page-12-1) shall support dynamic [L-PDU](#page-12-4)s, where the [CanId](#page-12-19) or

Definition of dynamic [Transmit L-PDU](#page-13-5)s: [L-PDU](#page-12-4)s which allow reconfiguration of the [CanId](#page-12-19) during runtime ([CanIfTxPduType](#page-171-0)) or where the ID or parts thereof are pro-

The usage of all other [L-PDU](#page-12-4) elements are equal to normal static [Transmit L-PDU](#page-13-5)s:

• The transmit confirmation notification [CanIfTxPduUserTxConfirmationUL](#page-173-0)

• The Data Length and the pointer to the data buffer are both determined by the

The function [CanIf\\_SetDynamicTxId\(\)](#page-88-3) (see [\[SWS\\_CANIF\\_00189\]](#page-88-4)) reconfigures

**[SWS\_CANIF\_00188]** d [CanIf](#page-12-1) shall process the two most significant bits of the CanId (see [\[1,](#page-14-2) Specification of CAN Driver], definition of Can\_IdType [*SWS\_Can\_00416*]) to determine which type of CanId is used and thus how the dynamic [Transmit L-PDU](#page-13-5)

**[SWS\_CANIF\_00673]** d The CanIf shall guarantee data consistency of the [CanId](#page-12-19) in case of running function [CanIf\\_SetDynamicTxId\(\)](#page-88-3). This service may be interrupted by a *pre-emptive* call of [CanIf\\_Transmit\(\)](#page-80-3) affecting the same L-PDU,

**[SWS\_CANIF\_00855]** d If CanIfTxPduCanIdMask and CanIfTxPduCanId are

**[SWS\_CANIF\_00856]** d CanIfTxPduCanIdMask shall be ignored when meta data

**[SWS\_CANIF\_00854]** d If the MetaDataItem CAN\_ID\_32, CanIfTxPduCanIdMask and CanIfTxPduCanId are available, CanIfTxPduCanIdMask defines the bits in CanIfTxPduCanId that shall appear in the actual [CanId](#page-12-19), the other bits are taken

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[CanId](#page-168-0) are configured, the MetaData shall be used directly as [CanId](#page-12-19).

relevant parts of the [CanId](#page-12-19) are placed in the MetaData of a [L-SDU](#page-12-3). c*()*

cannot be reconfigured as it belongs to the [L-PDU](#page-12-4).

upper layer module at call of [CanIf\\_Transmit\(\)](#page-80-3).

the [CanId](#page-12-19) of a dynamic [L-PDU](#page-12-4) with [CanIfTxPduType](#page-171-0).

omitted, the [CanId](#page-12-19) is directly taken from the MetaData. c*()*

configuration does not contain CAN\_ID\_32 for this [L-SDU](#page-12-3). c*()*

[Mask](#page-177-0) parameter.

<span id="page-35-0"></span>**7.4.1 Dynamic Transmit L-PDUs**

vided as MetaData of the [L-SDU](#page-12-3).

shall be transmitted. c*()*

from the MetaData. c*()*

36 of 212

see [\[SWS\\_CANIF\\_00064\]](#page-53-2). c*()*

Note: The resulting ID could be calculated in the following way: (CanIfTxPduCanId & CanIfTxPduCanIdMask) | (<dynamic ID parts> & ∼CanIfTxPduCanIdMask)

**[SWS\_CANIF\_00857]** d [CanIf\\_Init\(\)](#page-76-3) (see [\[SWS\\_CANIF\\_00085\]](#page-76-6)) initializes the [CanId](#page-12-19)s of the dynamic [Transmit L-PDU](#page-13-5)s with [CanIfTxPduType](#page-171-0) to the value con-

Definition of dynamic [Receive L-PDU](#page-13-1)s: L-PDUs that correspond to a set of [CanId](#page-12-19)s, where the actually received [CanId](#page-12-19) is provided to upper layers as part of the PDU data.

**[SWS\_CANIF\_00847]** d Configuration shall ensure that dynamic [Receive L-PDU](#page-13-1)s use an ID range or a mask and that the MetaDataItem CAN\_ID\_32 is configured for

**[SWS\_CANIF\_00848]** d Upon reception of a dynamic [L-SDU](#page-12-3), [CanIf](#page-12-1) shall place the

A physical channel is linked with one CAN Controller and one CAN Transceiver, whereas one or multiple physical channels may be connected to a single network.

The CanIf provides services to control all CAN devices like CAN Controllers and CAN Transceivers of all supported ECU's CAN channel. Those APIs are used by the CanSm to provide a network view to the [ComM](#page-12-20) (see [\[3\]](#page-14-4)) used to perform *wake up* and *sleep*

The CanIf passes status information provided by the CanDrv and CanTrcv separately for each physical channel as status information for the CanSm

**[SWS\_CANIF\_00653]** d The CanIf shall provide a ControllerId, which abstracts from the different Controllers of the different CanDrv instances. The range of the ControllerIds within the CanIf shall start with '0'. It shall be configurable via

**CanIf CanDrv A CanDrv B**

ControllerId 2 Controller 0

**[SWS\_CANIF\_00655]** d The CanIf shall provide a TransceiverId, which abstracts from the different Transceivers of the different CanTrcv instances. The range of the

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

the [L-SDU](#page-12-3). Besides, the software filtering must be enabled for these [L-SDU](#page-12-3)s. c*()*

[CanId](#page-12-19) in the MetaDataItem of type CAN\_ID\_32. c*()*

request for all physical channels connected to a single network.

(<User\_ControllerBusOff>(), refer to [\[SWS\\_CANIF\\_00014\]](#page-120-1)).

ControllerId 0 Controller 0 ControllerId 1 Controller 1

CANIF\_CTRL\_ID (see *ECUC\_CanIf\_00647*). c*()*

Example:

37 of 212

figured via CanIfTxPduCanId. c*()*

<span id="page-36-0"></span>**7.4.2 Dynamic receive L-PDUs**

<span id="page-36-1"></span>**7.5 Physical channel view**

TransceiverIds within the CanIf shall start with '0'. It shall be configurable via

**CanIf CanDrv A CanDrv B**

TransceiverId 2 Transceiver 0

During the notification process the CanIf maps the original CAN Controller or CAN Transceiver parameter from the Driver module to the CanSm. This mapping is done as the referenced CAN Controller or CAN Transceiver parameters are configured with the

**Figure 7.2: Physical channel view definition example A**

The CanIf supports multiple physical CAN channels. These have to be distinguished by the CanSm for network control. The CanIf API provides request and read control

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

for multiple underlying physical CAN channels.

38 of 212

TransceiverId 0 Transceiver 0 TransceiverId 1 Transceiver 1

abstracted CanIf parameters ControllerId or TransceiverId.

CANIF\_TRCV\_ID (see *ECUC\_CanIf\_00654*). c*()*

Example:

Moreover the CanIf does not distinguish between dedicated types of CAN physical layers (i.e. *Low-Speed CAN* or *High-Speed CAN*), to which one or multiple CAN Con-

**Figure 7.3: Physical channel view definition example B**

The CAN Hardware Unit combines one or multiple CAN Controller modules of the same type, which may be located on-chip or as external standalone devices. Each

If different types of [CAN Controller](#page-12-2)s are used, also different types of [CanDrv](#page-12-5)s have to be applied with a unified API to [CanIf](#page-12-1). [CanIf](#page-12-1) collects information about number and types of [CAN Controller](#page-12-2)s and their [Hardware Object](#page-13-2)s at configuration time. This allows transparent and hardware independent access to the [CAN Controller](#page-12-2)s from upper layer modules using [HOH](#page-12-16)s (refer to [section](#page-31-0) [7.2](#page-31-0) ["Hardware object handles"](#page-31-0)

[Figure](#page-39-1) [7.4](#page-39-1) shows a CAN Hardware Unit consisting of two CAN Controllers of the same

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

CAN Hardware Unit is served by the corresponding [CanDrv](#page-12-5).

and [section](#page-66-0) [7.24](#page-66-0) ["Multiple CAN Driver support"](#page-66-0)).

type connected to two physical channels:

39 of 212

trollers are connected.

<span id="page-38-0"></span>**7.6 CAN Hardware Unit**

<span id="page-39-1"></span>**Figure 7.4: Typical CAN Hardware Unit**

[CanIf](#page-12-1) distinguishes between *BasicCAN* and *FullCAN* handling for activation of soft-

A CAN mailbox ([Hardware Object](#page-13-2)) for *FullCAN* operation only enables transmission or reception of single [CanId](#page-12-19)s. Accordingly, *BasicCAN* operation of one [Hardware](#page-13-2)

A [Hardware Receive Object](#page-13-2) for configured *BasicCAN* reception is able to receive a range of [CanId](#page-12-19)s, which pass its hardware acceptance filter. This range may exceed the list of predefined [Rx L-PDU](#page-13-1)s to be received by this [HRH](#page-12-18). Therefore, [CanIf](#page-12-1) subsequently shall execute software filtering to pass only the predefined list of [Rx L-](#page-13-1)[PDU](#page-13-1)s to the corresponding upper layer modules. For more details please refer to [sec-](#page-62-2)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-39-0"></span>**7.7 BasicCAN and FullCAN reception**

[Object](#page-13-2) enables to transmit or receive a range of [CanId](#page-12-19)s.

ware acceptance filtering.

[tion](#page-62-2) [7.20](#page-62-2) ["Software receive filter"](#page-62-2).

**[SWS\_CANIF\_00467]** d [CanIf](#page-12-1) shall configure and store an order on [HTH](#page-12-17)s and [HRH](#page-12-18)s for all [HOH](#page-12-16)s derived from the configuration containers CanIfHthCfg

**[SWS\_CANIF\_00468]** d [CanIf](#page-12-1) shall reference a hardware acceptance filter for each [HOH](#page-12-16) derived from the configuration parameters CANIF\_HTH\_ID\_SYMREF (see *ECUC\_CanIf\_00627*) and CANIF\_HRH\_ID\_SYMREF (see *ECUC\_CanIf\_00634*).

The main difference between *BasicCAN* and *FullCAN* operation is in the need of a software acceptance filtering mechanism (see [section](#page-62-2) [7.20](#page-62-2) ["Software receive filter"](#page-62-2)).

<span id="page-40-2"></span>**[SWS\_CANIF\_00469]** d [CanIf](#page-12-1) shall give the possibility to configure and store a software acceptance filter for each [HRH](#page-12-18) of type *BasicCAN* configured by parameter

**[SWS\_CANIF\_00211]** d [CanIf](#page-12-1) shall execute the software acceptance filter from [\[SWS\\_CANIF\\_00469\]](#page-40-2) for the [HRH](#page-12-18) passed by callback function

*BasicCAN* and *FullCAN* objects may coexist in a single configuration setup. Multiple *BasicCAN* and *FullCAN* receive objects can be used, if provided by the underlying [CAN](#page-12-2)

**[SWS\_CANIF\_00877]** d If [CanIf](#page-12-1) receives a [L-PDU](#page-12-4) (see [CanIf\\_RxIndication\(\)](#page-103-5)), it shall perform the following comparisons to select the correct reception [L-SDU](#page-12-3) con-

• compare [CanIfRxPduCanId](#page-176-1) with the passed Mailbox->CanId

• compare CanIfRxPduCanIdType with the two most significant bits of the

Basically, [CanIf](#page-12-1) supports reception either of *Standard CAN IDs* or *Extended CAN IDs* on one [Physical CAN Channel](#page-13-6) by the parameters CANIF\_TXPDU\_CANIDTYPE (see *ECUC\_CanIf\_00590*) and

<span id="page-40-0"></span>**[SWS\_CANIF\_00281]** d [CanIf](#page-12-1) shall accept and handle *StandardCAN IDs* and *ExtendedCAN IDs* on the same [Physical Channel](#page-13-6) (= mixed mode operation). c

In a mixed mode operation *Standard CAN IDs* and *Extended CAN IDs* can be used mixed at the same time on the same CAN network. Mixed mode operation can be accomplished, if the *BasicCAN*/*FullCAN* [Hardware Object](#page-13-2)s have been configured separately for either *StandardCAN* or *ExtendedCAN* operation using configuration parameters CANIF\_TXPDU\_CANIDTYPE (see *ECUC\_CanIf\_00590*) and CANIF\_RXPDU\_CANIDTYPE (see *ECUC\_CanIf\_00596*). In case of mixed mode

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

CANIF\_HRH\_SOFTWARE\_FILTER (see *ECUC\_CanIf\_00632*). c*()*

(Can\_IdType) excluding the two most significant bits

passed Mailbox->CanId (Can\_IdType)

c*[\(SRS\\_Can\\_01140,](#page-29-0) [SRS\\_Can\\_01141,](#page-29-1) [SRS\\_Can\\_01162\)](#page-29-2)*

CANIF\_RXPDU\_CANIDTYPE (see *ECUC\_CanIf\_00596*).

[CanIf\\_RxIndication\(\)](#page-103-5). c*()*

figured in CanIfRxPduCfg:

<span id="page-40-1"></span>[Controller](#page-12-2)s.

*[\(SRS\\_Can\\_01140\)](#page-29-0)*

41 of 212

(see *ECUC\_CanIf\_00258*) and CanIfHrhCfg (see *ECUC\_CanIf\_00259*) c*()*

c*()*

operation the software acceptance filter algorithm (see [section](#page-62-2) [7.20](#page-62-2) ["Software receive](#page-62-2)

[\[SWS\\_CANIF\\_00281\]](#page-40-0) is an optional feature. This feature can be realized by different

The [EcuM](#page-12-10) calls the CanIf's function [CanIf\\_Init\(\)](#page-76-3) for initialization of the entire CanIf (see [\[SWS\\_CANIF\\_00001\]](#page-76-4)). All global variables and data structures are initialized including flags and buffers during the initialization process. The EcuM executes initialization of [CanDrv](#page-12-5)s and CanTrcvs separately by call of their corresponding initialization

The CanIf expects that the CAN Controller remains in *STOPPED* mode like after power-on reset after the initialization process has been completed. In this mode the CanIf and CanDrv are neither able to transmit nor receive [CAN L-PDU](#page-12-4)s

If re-initialization of the entire CAN modules during runtime is required, the [EcuM](#page-12-10) shall invoke the CanSm (see [\[3\]](#page-14-4)) to initiate the required state transitions of the CAN Controller by call of CAN Interface module's API service [CanIf\\_SetControllerMode\(\)](#page-77-2). The CanIf maps the calls from CanSm to calls of the respective [CanDrv](#page-12-5)s (see [subsec-](#page-113-0)

[CanIf](#page-12-1)'s transmit request function [CanIf\\_Transmit\(\)](#page-80-3) ([\[SWS\\_CANIF\\_00005\]](#page-80-1)) is a common interface for upper layers to transmit [L-PDU](#page-12-4)s on the CAN network. The upper communication layer modules initiate the transmission only via [CanIf](#page-12-1)'s services without direct access to [CanDrv](#page-12-5). The initiated [Transmit Request](#page-13-0) is successfully completed, if [CanDrv](#page-12-5) could write the [L-PDU](#page-12-4) data into the CAN hardware transmit ob-

Upper layer modules use the API service [CanIf\\_Transmit\(\)](#page-80-3) to initiate a transmit

[CanIf](#page-12-1) performs following actions for [L-PDU](#page-12-4) transmission at call of the service

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[filter"](#page-62-2)) must be able to deal with both type of [CanId](#page-12-19)s.

<span id="page-41-0"></span>**7.8 Initialization**

(see [\[SWS\\_CANIF\\_00001\]](#page-76-4)).

<span id="page-41-1"></span>**7.9 Transmit request**

[CanIf\\_Transmit\(\)](#page-80-3):

request (refer to [subsection](#page-80-0) [8.3.6](#page-80-0) ["CanIf\\_Transmit"](#page-80-0)).

• Identify [CanDrv](#page-12-5) (only if multiple [CanDrv](#page-12-5)s are used)

• Determine [HTH](#page-12-17) for access to the CAN hardware transmit object

• Check, initialization status of [CanIf](#page-12-1)

• Call Can\_Write() of [CanDrv](#page-12-5)

[tion](#page-113-0) [8.6.3\)](#page-113-0).

ject.

42 of 212

variants of implementations, no configuration options are available.

services (refer to [\[1\]](#page-14-2) and [\[2,](#page-14-3) Specification of CAN Transceiver Driver]).

The transmission is successfully completed, if the transmit request service

**[SWS\_CANIF\_00382]** d If an L-PDU is requested to be transmitted via a PDU channel mode (refer to [subsection](#page-60-0) [7.19.2](#page-60-0) ["PDU channel modes"](#page-60-0)), which equals CANIF\_OFFLINE, the CanIf shall report the runtime error code CANIF\_E\_STOPPED to the Det\_ReportRuntimeError() service of the *DET* and [CanIf\\_Transmit\(\)](#page-80-3)

If the call of Can\_Write() returns with CAN\_BUSY, please refer to [section](#page-47-2) [7.12](#page-47-2) ["Trans-](#page-47-2)

The [Transmit Request](#page-13-0) service [CanIf\\_Transmit\(\)](#page-80-3) is based on [L-PDU](#page-12-4)s. The

• Reference to a data structure, which contains [L-SDU](#page-12-3) related data: Pointer to the

The reference to the [L-SDU](#page-12-3) data structure is used as a parameter in several [CanIf](#page-12-1)'s API services, e.g. [CanIf\\_Transmit\(\)](#page-80-3) or the callback service [<User\\_RxIndication>\(\)](#page-116-2). In case the [L-PDU](#page-12-4) is configured for triggered transmis-

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

access to the [L-SDU](#page-12-3) specific data is organized by the following parameters:

[L-SDU](#page-12-3), pointer to the MetaData and [L-SDU](#page-12-3) length.

<span id="page-42-1"></span>[CanIf\\_Transmit\(\)](#page-80-3) returns E\_OK.

[mit confirmation"](#page-47-2) for further details.

<span id="page-42-0"></span>**7.10 Transmit data flow**

shall return E\_NOT\_OK. c*[\(SRS\\_Can\\_01126\)](#page-28-1)*

• [Transmit L-PDU](#page-13-5) => [L-SDU](#page-12-3) ID

sion, the [L-SDU](#page-12-3) pointer is a null pointer.

Upper layers call CanIf\_Transmit()

CAN Driver

CAN Interface

CAN Hardware is free?

CAN Controller

<span id="page-43-0"></span>**7.11 Transmit buffering**

<span id="page-43-1"></span>**7.11.1 General behavior**

44 of 212

Call of Can\_Write()

«datastore» Copy data into CAN hardware

[Yes]

[No]

Set transmit request in CAN controller

CanIf\_Transmit() returns with E\_OK

**Figure 7.5: Transmit data flow**

[CanIf](#page-12-1) stores information about the available hardware objects configured for transmission purposes. The function [CanIf\\_Transmit\(\)](#page-80-3) maps the CanTxPduId to the corresponding [HTH](#page-12-17) and calls the function Can\_Write() (see [\[SWS\\_CANIF\\_00318\]](#page-80-4)).

At the scope of [CanIf](#page-12-1) the transmit process starts with the call of [CanIf\\_Transmit\(\)](#page-80-3) and it ends with invocation of upper layer module's callback service [<User\\_TxConfirmation>\(\)](#page-115-1). During the transmit process [CanIf](#page-12-1), [CanDrv](#page-12-5) and the CAN Mailbox altogether shall store the [L-PDU](#page-12-4) to be transmitted only once at

• The [Transmit L-PDU Buffer](#page-13-7) inside [CanIf](#page-12-1), if transmit buffering is enabled.

— AUTOSAR CONFIDENTIAL —

a single location. Depending on the transmit method, these are:

• The CAN hardware transmit object or

Buffer is free

«datastore» Copy data into transmit buffer

Can Interface

Document ID 012: AUTOSAR\_SWS\_CANInterface

[No] [Yes]

Trigger-transmit PDU?

> «datastore» Queue transmit request

For triggered transmission, [CanIf](#page-12-1) only has to store the transmit request for the given [L-PDU](#page-12-4) but not its data. The data is fetched just in time by means of the trigger transmit function when the [HTH](#page-12-17) is free (again). A single [Tx L-PDU](#page-13-5), requested for transmission, shall never be stored twice. This behavior corresponds to the usual way of periodic

If transmit buffering is enabled, [CanIf](#page-12-1) will store a [Tx L-PDU](#page-13-5) in a [CanIf Trans](#page-13-7)[mit L-PDU Buffer](#page-13-7) ([CanIfBufferCfg](#page-208-1)), if it is rejected by [CanDrv](#page-12-5) at [Transmit](#page-13-0)

Basically, the overall buffer in [CanIf](#page-12-1) for buffering [Tx L-PDU](#page-13-5)s consits of one or multiple [CanIfBufferCfg](#page-208-1) (see [CanIfBufferCfg](#page-208-1)). Whereas each [CanIfBufferCfg](#page-208-1) is assigned to one or multiple dedicated [CanIfBufferHthRef](#page-209-0) (see [CanIfBuffer-](#page-209-0)[HthRef](#page-209-0)) and can be configured to buffer one or multiple [Tx L-PDU](#page-13-5)s. But as already mentioned above only one instance per [Tx L-PDU](#page-13-5) can be buffered in the overall

The behavior of [CanIf](#page-12-1) during [L-PDU](#page-12-4) transmission differs whether transmit buffering is enabled in the configuration setup for the corresponding [Tx L-PDU](#page-13-5), or not. If transmit buffering is disabled and a transmit request to [CanDrv](#page-12-5) fails ([CAN Controller](#page-12-2) mailbox is in use, *BasicCAN*), the [L-PDU](#page-12-4) is not copied to the [CAN Controller](#page-12-2)'s mailbox and [CanIf\\_Transmit\(\)](#page-80-3) returns the value E\_NOT\_OK. If transmit buffering is enabled and a transmit request to [CanDrv](#page-12-5) fails, depending on the CanIfTxBuffer configuration the [L-PDU](#page-12-4) can be stored in a CanIfTxBuffer. In this case the API [CanIf\\_Transmit\(\)](#page-80-3) returns the value E\_OK although the transmission could not be performed. In this case [CanIf](#page-12-1) takes care of the outstanding transmission of the [L-PDU](#page-12-4) via [CanIf\\_TxConfirmation\(\)](#page-101-2) callback and the upper layer doesn't have to retry the

The number of available transmit [CanIf Tx L-PDU Buffer](#page-13-7)s can be configured completely independent from the number of used [Transmit L-PDU](#page-13-5)s defined in the

As per [\[SWS\\_CANIF\\_00835\]](#page-45-4) a [Tx L-PDU](#page-13-5) refers [HTH](#page-12-17)s via the [CanIfBufferCfg](#page-208-1) configuration container (see [CanIfBufferCfg](#page-208-1)). This is valid if transmit buffering is not needed as well. In this case, the buffer size (see [CanIfBufferSize](#page-209-1)) of the [Can-](#page-208-1)[IfBufferCfg](#page-208-1) has to be set to 0. Then [CanIfBufferCfg](#page-208-1) configuration container is

[CanIfTxPduBufferRef](#page-174-0), [CanIfBufferCfg](#page-208-1), [CanIfBufferHthRef](#page-209-0) and [CanIf-](#page-209-1)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[BufferSize](#page-209-1) describe the possible [CanIfBufferCfg](#page-208-1) configurations.

communication on the CAN network.

amount of [CanIfBufferCfg](#page-208-1).

CAN network description file for this ECU.

transmit request.

only used to refer a [HTH](#page-12-17).

45 of 212

<span id="page-44-0"></span>**7.11.2 Buffer characteristics**

[Request](#page-13-0).

<span id="page-45-0"></span>**7.11.2.1 Storage of L-PDUs in the transmit L-PDU buffer**

[IfPublicTxBuffering](#page-159-0)) is enabled. c*[\(SRS\\_Can\\_01020\)](#page-28-2)*

available at time of the transmit request ([Tx request](#page-13-0)).

• buffer the configured amount of data and discard the rest

Det\_ReportRuntimeError() service of the DET.

Can\_Write() (see [\[SWS\\_CANIF\\_00381\]](#page-45-2)).

stored in the CanIfTxBuffer. c*()*

*[\(SRS\\_Can\\_01126\)](#page-28-1)*

<span id="page-45-4"></span>*[\(SRS\\_Can\\_01126\)](#page-28-1)*

(see [CanIfBufferSize](#page-209-1)).

shall:

<span id="page-45-3"></span>c*()*

c*()*

46 of 212

[CanIf](#page-12-1) tries to store a new [Transmit L-PDU](#page-13-5) or its [Transmit Request](#page-13-0) in the [Transmit L-PDU Buffer](#page-13-7) only, if [CanDrv](#page-12-5) return CAN\_BUSY during a call of

<span id="page-45-1"></span>**[SWS\_CANIF\_00063]** d The [CanIf](#page-12-1) shall support buffering of a CAN L-PDU for *Basic-CAN* transmission in the [CanIf](#page-12-1), if parameter [CanIfPublicTxBuffering](#page-159-0) (see [Can-](#page-159-0)

**[SWS\_CANIF\_00849]** d For dynamic [Transmit L-PDU](#page-13-5)s, also the CanId has to be

<span id="page-45-2"></span>**[SWS\_CANIF\_00381]** d If transmit buffering is enabled (see [\[SWS\\_CANIF\\_00063\]](#page-45-1)) and if the call of Can\_Write() for a PDU configured for direct transmission returns with CAN\_BUSY, [CanIf](#page-12-1) shall check if it is possible to buffer the [CanIf Tx L-PDU](#page-13-5), which was requested to be transmitted via Can\_Write() in a CanIfTxBuffer. c

When the call of Can\_Write() returns with CAN\_BUSY, [CanDrv](#page-12-5) has rejected the requested transmission of the [L-PDU](#page-12-4) (see [\[1\]](#page-14-2)) because there is no free hardware object

**[SWS\_CANIF\_00895]** d If the rejected data length exceeds the configured size, [CanIf](#page-12-1)

• and report runtime error code CANIF\_E\_DATA\_LENGTH\_MISMATCH to the

**[SWS\_CANIF\_00881]** d If transmit buffering is enabled (see [\[SWS\\_CANIF\\_00063\]](#page-45-1)) and if the call of Can\_Write() for a PDU configured for triggered transmission returns with CAN\_BUSY, [CanIf](#page-12-1) shall check if it is possible to buffer the [Transmit Request](#page-13-0), which was requested to be transmitted via Can\_Write() in a CanIfTxBuffer. c

**[SWS\_CANIF\_00835]** d When [CanIf](#page-12-1) checks whether it is possible to buffer a [CanIf Tx L-PDU](#page-13-5) or a [Transmit Request](#page-13-0) (see [\[SWS\\_CANIF\\_00381\]](#page-45-2), [\[SWS\\_CANIF\\_00881\]](#page-45-3)), this shall only be possible, if the [CanIf Tx L-PDU](#page-13-5) is assigned (see [CanIfTxPduBufferRef](#page-174-0)) to a [CanIfBufferCfg](#page-208-1) (see [CanIfBuffer-](#page-208-1)[Cfg](#page-208-1)), which is configured with a buffer size (see [CanIfBufferSize](#page-209-1)) bigger than zero.

The buffer size of any CanIfTxBuffer is only configurable bigger than zero, if transmit buffering is enabled. Additionally the buffer size of a single CanIfTxBuffer is only configurable bigger than zero if the CanIfTxBuffer is not assigned to a FullCAN [HTH](#page-12-17)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**[SWS\_CANIF\_00836]** d If it is possible to buffer a [CanIf Tx L-PDU](#page-13-5) or a [Transmit](#page-13-0) [Request](#page-13-0), because the buffer size of the assigned CanIfTxBuffer is bigger than zero (see [\[SWS\\_CANIF\\_00835\]](#page-45-4)), [CanIf](#page-12-1) shall buffer a [CanIf Tx L-PDU](#page-13-5) or the [Transmit](#page-13-0) [Request](#page-13-0) in a free buffer element of the assigned CanIfTxBuffer, if the [CanIf Tx](#page-13-5) [L-PDU](#page-13-5) or the [Transmit Request](#page-13-0) is not already buffered in the CanIfTxBuffer. c

<span id="page-46-1"></span>**[SWS\_CANIF\_00068]** d If it is possible to buffer a [CanIf Tx L-PDU](#page-13-5) or a [Transmit](#page-13-0) [Request](#page-13-0), because the buffer size of the assigned CanIfTxBuffer is bigger than zero (see [\[SWS\\_CANIF\\_00835\]](#page-45-4)), [CanIf](#page-12-1) shall overwrite direct transmitted [CanIf Tx](#page-13-5) [L-PDU](#page-13-5) in the assigned CanIfTxBuffer, if the [CanIf Tx L-PDU](#page-13-5) is already buffered in the CanIfTxBuffer when Can\_Write() returns CAN\_BUSY. c*[\(SRS\\_Can\\_01011\)](#page-28-3)*

Note: There is nothing to do for already stored [Transmit Request](#page-13-0)s (see [\[SWS\\_CANIF\\_00068\]](#page-46-1)) due to the fact the data will be catched by [CanDrv](#page-12-5) directly (using [CanIf\\_TriggerTransmit\(\)](#page-100-3)). Therefore, the latest data will be sent

If the order of various transmit requests of different [L-PDU](#page-12-4)s shall be kept, transmit requests of upper layer modules must be connected to previous transmit confirmation notifications. This means that a subsequent [L-PDU](#page-12-4) is requested for transmission by the upper layer modules only, if the transmit confirmation of the previous one was notified

Note: Additionally the order of transmit requests can differ depending on the number

**[SWS\_CANIF\_00837]** d If the buffer size is greater zero, all buffer elements are busy and [CanIf\\_Transmit\(\)](#page-80-3) is called with a new [L-PDU](#page-12-4) (no other instance of the same [L-PDU](#page-12-4) is already stored in the buffer), then the new [L-PDU](#page-12-4) or its [Transmit Request](#page-13-0)

<span id="page-46-2"></span>**[SWS\_CANIF\_00386]** d [CanIf](#page-12-1) shall evaluate during transmit confirmation (see [\[SWS\\_CANIF\\_00007\]](#page-101-1)), whether pending [CanIf Tx L-PDU](#page-13-5)s or [Transmit](#page-13-0) [Request](#page-13-0)s are stored within the CanIfTxBuffers, which are assigned to the new

**[SWS\_CANIF\_00668]** d If pending [CanIf Tx L-PDU](#page-13-5)s or [Transmit Request](#page-13-0)s are available in the CanIfTxBuffers as per [\[SWS\\_CANIF\\_00386\]](#page-46-2), then [CanIf](#page-12-1) shall call Can\_Write() for that pending [CanIf Tx L-PDU](#page-13-5) or [Transmit Request](#page-13-0)s (of the one assigned to the new [Hardware Transmit Object](#page-13-2)) with the highest priority

<span id="page-46-3"></span>**[SWS\_CANIF\_00070]** d [CanIf](#page-12-1) shall transmit [L-PDU](#page-12-4)s or [Transmit Request](#page-13-0)s stored in the [Transmit L-PDU Buffer](#page-13-7)s in priority order (see [\[12\]](#page-14-13)) per each [HTH](#page-12-17). [CanIf](#page-12-1)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

shall not be stored and [CanIf\\_Transmit\(\)](#page-80-3) shall return E\_NOT\_OK. c*()*

free [Hardware Transmit Object](#page-13-2) (see [\[SWS\\_CANIF\\_00466\]](#page-33-1)). c*()*

<span id="page-46-4"></span>shall not differentiate between [L-PDU](#page-12-4)s and [Transmit Request](#page-13-0)s. c*()*

*()*

automatically.

by [CanIf](#page-12-1).

of configured hardware transmit objects.

(see [\[SWS\\_CANIF\\_00070\]](#page-46-3)). c*()*

47 of 212

<span id="page-46-0"></span>**7.11.2.2 Clearance of transmit L-PDU buffers**

**[SWS\_CANIF\_00183]** d When [CanIf](#page-12-1) calls the function Can\_Write() for prioritized [L-PDU](#page-12-4)s and [Transmit Request](#page-13-0)s stored in CanIfTxBuffer and the return value of Can\_Write() is E\_OK, then [CanIf](#page-12-1) shall remove this [L-PDU](#page-12-4) or [Transmit Request](#page-13-0) from the [Transmit L-PDU Buffer](#page-13-7) immediately, before the transmit confirmation re-

The behavior specified in [\[SWS\\_CANIF\\_00183\]](#page-46-4) simplifies the choice of the new trans-

<span id="page-47-4"></span>**[SWS\_CANIF\_00387]** d When function [CanIf\\_Init\(\)](#page-76-3) is called, [CanIf](#page-12-1) shall initialize

The requirement [\[SWS\\_CANIF\\_00387\]](#page-47-4) is necessary to prevent transmission of old

<span id="page-47-3"></span>**[SWS\_CANIF\_00033]** d [CanIf](#page-12-1) shall protect against concurrent access to [Transmit L-PDU Buffer](#page-13-7)s for transmit [L-PDU](#page-12-4)s and [Transmit Request](#page-13-0)s. c

This may be realized by using exclusive areas defined within the *BSW Scheduler*. These exclusive areas can e.g. configured, that all interrupts will be disabled while the exclusive area is entered. The corresponding services from the *BSW Scheduler*

Rationale: for [\[SWS\\_CANIF\\_00033\]](#page-47-3): pre-emptive accesses to the [Transmit L-PDU](#page-13-7) [Buffer](#page-13-7) cannot always be avoided. Such [Transmit L-PDU Buffer](#page-13-7) access like

If a previous transmit request is completed successfully, [CanDrv](#page-12-5) notifies it to [CanIf](#page-12-1)

**[SWS\_CANIF\_00383]** d When callback notification [CanIf\\_TxConfirmation\(\)](#page-101-2) is called, [CanIf](#page-12-1) shall identify the upper layer communication layer (see [\[SWS\\_CANIF\\_00414\]](#page-102-1)), which is linked to the successfully transmitted [L-PDU](#page-12-4), and shall notify it about the performed transmission by call of [CanIf](#page-12-1)'s transmit confirmation service [<User\\_TxConfirmation>\(E\\_OK\)](#page-115-1) (refer to [section](#page-47-2) [7.12](#page-47-2) ["Transmit](#page-47-2)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

storing a new [L-PDU](#page-12-4) or removing transmitted [L-PDU](#page-12-4) may occur preemptively.

mit [L-PDU](#page-12-4) stored in the [Transmit L-PDU Buffer](#page-13-7).

<span id="page-47-0"></span>**7.11.2.3 Initialization of transmit L-PDU buffers**

<span id="page-47-1"></span>**7.11.3 Data integrity of transmit L-PDU buffers**

data after restart of the [CAN Controller](#page-12-2).

<span id="page-47-2"></span>**7.12 Transmit confirmation**

every [Transmit L-PDU Buffer](#page-13-7) assigned to [CanIf](#page-12-1). c*()*

module are SchM\_Enter\_CanIf() and SchM\_Exit\_CanIf().

by the call of [CanIf\\_TxConfirmation\(\)](#page-101-2) ([\[SWS\\_CANIF\\_00007\]](#page-101-1)).

turns. c*()*

*[\(SRS\\_Can\\_01114\)](#page-28-4)*

[confirmation"](#page-47-2)). c*()*

The callback service [<User\\_TxConfirmation>\(\)](#page-115-1) is implemented by the notified

An upper communication layer module can be designed or configured in a way, that transmit confirmations can be processed with single or multiple callback services for different [L-PDU](#page-12-4)s or groups of [L-PDU](#page-12-4)s. All that services are called by [CanIf](#page-12-1) at transmit confirmation of the corresponding L-PDU transmission request. The Transmit L-PDU enables to dispatch different confirmation services associated to the target upper layer

One transmit L-PDU can only be assigned to one single transmit confirmation callback

**[SWS\_CANIF\_00740]** d If [CanIfPublicTxConfirmPollingSupport](#page-159-1) is enabled, [CanIf](#page-12-1) shall buffer the information about a received TxConfirmation per [CAN Con](#page-12-2)[troller](#page-12-2), if the controller mode of that controller is in state CAN\_CS\_STARTED. c*()*

According to the AUTOSAR Basic Software Architecture the received data will be evaluated and processed in the upper layer communication stacks (i.e. AUTOSAR COM, [CanNm](#page-12-7), [CanTp](#page-12-8), [DCM](#page-12-21)). This means, upper layer modules may neither work with (i.e. change) buffers of [CanDrv](#page-12-5) (Rx) nor do they have access to buffers of [CanIf](#page-12-1) (Tx).

[CanIf](#page-12-1) provides internal buffering in the receive path only if CANIF\_PUBLIC\_READRXPDU\_DATA\_API (see *ECUC\_CanIf\_00607*) is set to TRUE (refer to [section](#page-52-0) [7.15\)](#page-52-0). Tx buffering is addressed in [section](#page-43-0) [7.11](#page-43-0) and dynamic

In case of a new reception of an [L-PDU](#page-12-4) [CanDrv](#page-12-5) calls [CanIf\\_RxIndication\(\)](#page-103-5) (refer to [\[SWS\\_CANIF\\_00006\]](#page-103-1)) of [CanIf](#page-12-1). The access to the [L-PDU](#page-12-4) specific data is orga-

The [Received L-PDU](#page-13-1) is hardware dependent (nibble and byte ordering, access type) and allocated to the lowest layer in the communication system - to [CanDrv](#page-12-5). [HRH](#page-12-18) serves as a link between [CanDrv](#page-12-5) and the upper layer module using the [L-PDU](#page-12-4). The [HRH](#page-12-18) identifies one CAN hardware receive object, where a new [CAN L-PDU](#page-12-4) was received.

After the indication of a received [L-PDU](#page-12-4) by [CanDrv](#page-12-5) ([CanIf\\_RxIndication\(\)](#page-103-5) is called) the [CanIf](#page-12-1) shall proceed as described in [7.14](#page-51-0) [Receive indication.](#page-51-0) [CanIf](#page-12-1) is not able to recognize, whether [CanDrv](#page-12-5) uses temporary buffering or a direct hardware access. It expects normalized [L-PDU](#page-12-4) data in calls of the [CanIf\\_RxIndication\(\)](#page-103-5).

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

module. This assignment is made statically during configuration.

<span id="page-48-1"></span>service. Please refer to [subsubsection](#page-115-0) [8.6.3.2](#page-115-0) ["<User\\_TxConfirmation>"](#page-115-0).

upper layer module.

<span id="page-48-0"></span>**7.13 Receive data flow**

[L-PDU](#page-12-4)s are concerned in [section](#page-34-0) [7.4.](#page-34-0)

• Hardware Receive Handle ([HRH](#page-12-18))

• Received CAN Identifier (CanId)

• Reference to [Received L-PDU](#page-13-1)

nized by these parameters:

• Received Data Length

The CAN hardware receive object is locked until the end of the copy process to the temporary or upper layer module buffer. The hardware object will be immediately released

[CanDrv](#page-12-5), [CanIf](#page-12-1) and the upper layer module, which belongs to the received [L-PDU](#page-12-4), access the same temporary intermediate buffer, which can be located either in the CAN hardware receive object of the [CAN Controller](#page-12-2) or as temporary buffer in [CanDrv](#page-12-5).

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

after [CanIf\\_RxIndication\(\)](#page-103-5) of [CanIf](#page-12-1) returns to avoid loss of data.

> «datastore» Temporary buffer in CAN Driver

> > Software filtering

[L-PDU not passed]

[L-PDU passed]

Receive Interrupt

[Yes]

Call CanIf\_RxIndication()

Rx L-PDU received in BasicCAN ? [Yes]

[No]

Data Length Check enabled?

[No]

Call <User\_RxIndication>() to upper layers

> «datastore» Copy data to L-PDU buffer

**Figure 7.6: Receive data flow**

— AUTOSAR CONFIDENTIAL —

<User\_RxIndication>() returns CanIf\_RxIndication() returns

Document ID 012: AUTOSAR\_SWS\_CANInterface

Data Length Check failed ? [No]

[Yes]

CAN Driver

CAN Controller

CAN Interface

Upper Layer

51 of 212

Call Det\_ReportRuntimeError() with error code CANIF\_E\_INVALID\_DATA\_LENGTH

[Yes]

Data normalization necessary?

[No]

<span id="page-51-0"></span>**7.14 Receive indication**

[CanIf\\_RxIndication\(\)](#page-103-5). c*()*

(see *ECUC\_CanIf\_00617*). c*()*

DataItem of type CAN\_ID\_32. c*()*

<span id="page-51-1"></span>received [L-SDU](#page-12-3). c*()*

*[\(SRS\\_BSW\\_00325\)](#page-26-0)*

52 of 212

<span id="page-51-2"></span>detailed requirements for this behavior follow here.

A call of [CanIf\\_RxIndication\(\)](#page-103-5) (see [\[SWS\\_CANIF\\_00006\]](#page-103-1)) references in its parameters a newly received CAN L-PDU. If the function [CanIf\\_RxIndication\(\)](#page-103-5) is called, the CanIf evaluates the CAN L-PDU for acceptance and prepares the [L-SDU](#page-12-3) for later access by the upper communication layers. The CanIf notifies upper layer modules about this asynchronous event using [<User\\_RxIndication>\(\)](#page-116-2) (see [sub](#page-116-0)[subsection](#page-116-0) [8.6.3.3](#page-116-0) ["<User\\_RxIndication>"](#page-116-0), [\[SWS\\_CANIF\\_00012\]](#page-116-1)), if configured and if this CAN L-PDU is successfully detected and accepted for further processing. The

**[SWS\_CANIF\_00389]** d If the function [CanIf\\_RxIndication\(\)](#page-103-5) is called, the CanIf shall process the Software Filtering on the received L-PDU as specified in [7.20,](#page-62-2) if configured (see multiplicity of *ECUC\_CanIf\_00628* equals 0..∗) If Software Filtering rejects the received L-PDU, the CanIf shall end the receive indication for that call of

<span id="page-51-3"></span>**[SWS\_CANIF\_00390]** d If [CanIf](#page-12-1) accepts an L-PDU received via [CanIf\\_RxIndication\(\)](#page-103-5) during Software Filtering (see [\[SWS\\_CANIF\\_00389\]](#page-51-2)), [CanIf](#page-12-1) shall process the Data Length check afterwards, if configured

**[SWS\_CANIF\_00297]** d If [CanIf](#page-12-1) has accepted a [L-PDU](#page-12-4) received via [CanIf\\_RxIndication\(\)](#page-103-5) during Data Length Check (see [\[SWS\\_CANIF\\_00390\]](#page-51-3)), [CanIf](#page-12-1) shall copy the number of bytes according to the configured Data Length (see [ECUC\\_CanIf\\_00599\)](#page-178-1) to the static receive buffer, if configured for that L-PDU

**[SWS\_CANIF\_00851]** d If MetaData is configured for a received [L-SDU](#page-12-3), [CanIf](#page-12-1) shall copy the PDU payload to the static receive buffer and the CAN ID to the Meta-

<span id="page-51-4"></span>**[SWS\_CANIF\_00056]** d If [CanIf](#page-12-1) accepts a [L-PDU](#page-12-4) received via [CanIf\\_RxIndication\(\)](#page-103-5) during Data Length Check (see [\[SWS\\_CANIF\\_00390\]](#page-51-3), [\[SWS\\_CANIF\\_00026\]](#page-64-2)), [CanIf](#page-12-1) shall identify if a target upper layer module was configured (see configuration descrption of [\[SWS\\_CANIF\\_00012\]](#page-116-1), *ECUC\_CanIf\_00529*, *ECUC\_CanIf\_00530*) to be called with its providing receive indication service for the

**[SWS\_CANIF\_00135]** d If a target upper layer module was configured to be called with its providing receive indication service (see [\[SWS\\_CANIF\\_00056\]](#page-51-4)), the CanIf shall call this configured receive indication callback service (see *ECUC\_CanIf\_00530*) and shall provide the parameters required for upper layer notification callback functions (see [\[SWS\\_CANIF\\_00012\]](#page-116-1)) based on the parameters of [CanIf\\_RxIndication\(\)](#page-103-5). c

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

For further details, please refer to [section](#page-64-1) [7.21](#page-64-1) ["Data Length Check"](#page-64-1).

(see [\[SWS\\_CANIF\\_00198\]](#page-52-1), [ECUC\\_CanIf\\_00600\)](#page-178-2). c*()*

Note: A single receive L-PDU can only be assigned to a single receive indication callback service (refer to multiplicity of CANIF\_USERRXINDICATION\_NAME,

Overview: CanIf performs the following steps at a call of [CanIf\\_RxIndication\(\)](#page-103-5):

The read received data API [CanIf\\_ReadRxPduData\(\)](#page-83-2) (see [\[SWS\\_CANIF\\_00194\]](#page-82-3)) is a common interface for upper layer modules to read [CAN L-SDU](#page-12-3)s recently received from the CAN network. The upper layer modules initiate the receive request only via [CanIf](#page-12-1) services without direct access to [CanDrv](#page-12-5). The initiated receive request is successfully completed, if [CanIf](#page-12-1) wrote the received [L-SDU](#page-12-3) into the upper layer module

The function [CanIf\\_ReadRxPduData\(\)](#page-83-2) makes reading out data without dependence of reception event (RxIndication) possible. When it is enabled at configuration time (see CANIF\_PUBLIC\_READRXPDU\_DATA\_API, *ECUC\_CanIf\_00607*), not necessarily a receive indication service for the same [L-SDU](#page-12-3) has to be configured (see *ECUC\_CanIf\_00529*). If needed, the receive indication can be enabled, too.

By this way the type of mechanism to receive [L-SDU](#page-12-3)s (in the upper layer modules of [CanIf](#page-12-1)) can be chosen at configuration time by the parameter CANIF\_RXPDU\_USERRXINDICATION\_UL (see *ECUC\_CanIf\_00529*) and parameter CANIF\_RXPDU\_READ\_DATA (see *ECUC\_CanIf\_00600*) according to the needs of the upper layer module, to which the corresponding receive [L-SDU](#page-12-3) belongs to. For details

<span id="page-52-1"></span>**[SWS\_CANIF\_00198]** d If the configuration parameter CANIF\_PUBLIC\_READRXPDU\_DATA\_API (*ECUC\_CanIf\_00607*) is set to TRUE, [CanIf](#page-12-1) shall store each received [L-SDU](#page-12-3), at which CANIF\_RXPDU\_READDATA (*ECUC\_CanIf\_00600*) is enabled, into a receive [L-SDU](#page-12-3) buffer. This means that if the configuration parameter CANIF\_RXPDU\_READDATA (*ECUC\_CanIf\_00600*) is set to

**[SWS\_CANIF\_00199]** d After call of [CanIf\\_RxIndication\(\)](#page-103-5) and passing of software filtering and Data Length Check, [CanIf](#page-12-1) shall store the received [L-SDU](#page-12-3) in this receive [L-SDU](#page-12-3) buffer. During the call of [CanIf\\_ReadRxPduData\(\)](#page-83-2) the assigned receive [L-SDU](#page-12-3) buffer containing a recently received [L-SDU](#page-12-3), [CanIf](#page-12-1) shall avoid preemptive receive [L-SDU](#page-12-3) buffer access events (refer to [\[SWS\\_CANIF\\_00064\]](#page-53-2)) to that

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

TRUE, [CanIf](#page-12-1) has to allocate a receive [L-SDU](#page-12-3) buffer for this receive [L-SDU](#page-12-3). c*()*

• call upper layer receive indication callback service, if configured.

• Software Filtering (only BasicCAN), if configured

• Data Length Check, if configured

<span id="page-52-0"></span>**7.15 Read received data**

I-PDU buffer.

• buffer received [L-SDU](#page-12-3) if configured

please refer to [section](#page-142-0) [9.10](#page-142-0) ["Read received data"](#page-142-0).

receive [L-SDU](#page-12-3) buffer. c*()*

53 of 212

*ECUC\_CanIf\_00530*).

<span id="page-53-0"></span>**7.16 Read Tx/Rx notification status**

any receive [L-SDU](#page-12-3).

(*ECUC\_CanIf\_00595*).

last call of this service.

<span id="page-53-1"></span>**7.17 Data integrity**

c*()*

c*()*

network.

54 of 212

In addition to the notification callback functions [CanIf](#page-12-1) provides the API service [CanIf\\_ReadTxNotifStatus\(\)](#page-84-5) (see [\[SWS\\_CANIF\\_00202\]](#page-84-3)) to read the transmit confirmation status of any transmit [L-SDU](#page-12-3) and the API service [CanIf\\_ReadRxNotifStatus\(\)](#page-85-4) is provided to read the receive indication status of

[CanIf](#page-12-1)'s API services [CanIf\\_ReadTxNotifStatus\(\)](#page-84-5) (see [\[SWS\\_CANIF\\_00202\]](#page-84-3)) and [CanIf\\_ReadRxNotifStatus\(\)](#page-85-4) (see [\[SWS\\_CANIF\\_00230\]](#page-84-4)) can be enabled/disabled globally or per [L-SDU](#page-12-3) at pre-compile time configuration using the configuration parameters CANIF\_PUBLIC\_READTXPDU\_NOTIFY\_STATUS\_API (*ECUC\_CanIf\_00609*), CANIF\_PUBLIC\_READRXPDU\_NOTIFY\_STATUS\_API (*ECUC\_CanIf\_00608*), CANIF\_TXPDU\_READ\_NOTIFYSTATUS (*ECUC\_CanIf\_00589*), and CANIF\_RXPDU\_READ\_NOTIFYSTATUS

**[SWS\_CANIF\_00472]** d If configuration parameter CANIF\_PUBLIC\_READTXPDU\_NOTIFY\_STATUS\_API (*ECUC\_CanIf\_00609*) is set to TRUE, [CanIf](#page-12-1) shall store the current notification status for each transmit [L-SDU](#page-12-3).

**[SWS\_CANIF\_00473]** d If configuration parameter CANIF\_PUBLIC\_READRXPDU\_NOTIFY\_STATUS\_API (*ECUC\_CanIf\_00608*) is set to TRUE, [CanIf](#page-12-1) shall store the current notification status for each receive [L-SDU](#page-12-3).

Rationale for [\[SWS\\_CANIF\\_00391\]](#page-102-2) and [\[SWS\\_CANIF\\_00393\]](#page-84-6) respectively [\[SWS\\_CANIF\\_00392\]](#page-103-6) and [\[SWS\\_CANIF\\_00394\]](#page-85-5): This 'read-and-consume' behavior ensures, that at least one successful transmit or receive event occurred after

<span id="page-53-2"></span>**[SWS\_CANIF\_00064] Shared code shall be reentrant** d [CanIf](#page-12-1) shall protect preemptive events, which access shared resources, that could be changed during [CanIf](#page-12-1)'s

Rationale: An attempt to update the data in the upper layer module buffers as well as in [CanIf](#page-12-1)'s internal buffers has to be done with respect to possible changes done in the context of an interrupt service routine or other preemptive events. Preemptive events probably occur either from preemptive tasks, multiple CAN interrupts, if multiple physical channels i.e. for gateways are used, or in case of other peripherals or network systems interrupts, which have the needs to transmit and receive [L-PDU](#page-12-4)s on the

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

event handling, against each other. c*[\(SRS\\_BSW\\_00312\)](#page-25-1)*

**[SWS\_CANIF\_00058]** d If [CanIf](#page-12-1)'s environment reads data from [CanIf](#page-12-1) controlled memory areas initiated by calling one of the functions [CanIf\\_Transmit\(\)](#page-80-3), [CanIf\\_TxConfirmation\(\)](#page-101-2), and [CanIf\\_ReadRxPduData\(\)](#page-83-2), [CanIf](#page-12-1) shall guaran-

Hint: The functions [CanIf\\_Transmit\(\)](#page-80-3), [CanIf\\_TxConfirmation\(\)](#page-101-2), and [CanIf\\_ReadRxPduData\(\)](#page-83-2) access data from [CanIf](#page-12-1) controlled memory areas only, if

Handling of shared transmit and receive [L-PDU](#page-12-4)/[L-SDU](#page-12-3) buffers are critical issues for the implementation of [CanIf](#page-12-1). Therefore [CanIf](#page-12-1) shall ensure data integrity and thus use appropriate mechanisms for access to shared resources like transmission/reception [L-PDU](#page-12-4)/[L-SDU](#page-12-3) buffers. Preemptive events, i.e. transmission and reception event from other [CAN Controller](#page-12-2)s could compromise data integrity by writing into the same

[CanIf](#page-12-1) can e.g. use [CanDrv](#page-12-5) services to enable (Can\_EnableControllerInterrupts()) and disable (Can\_Disable-ControllerInterrupts()) CAN interrupts and its notifications at entry and exit of the critical sections separately for each [CAN Controller](#page-12-2). If there are common resources for multiple [CAN Controller](#page-12-2)s, the entire CAN Interrupts must be locked. These sections must not take a long time in order to prevent serious performance degradation. Thus copying of data, change of static variables, counters and semaphores should be carried out inside these critical sections. It is up to the implementation to use appropriate mechanisms to guarantee data integrity, interrupt

The transmit request API [CanIf\\_Transmit\(\)](#page-80-3) must be able to operate re-entrant to allow multiple transmit request calls caused by different preemptive events of different [L-PDU](#page-12-4)s/[L-SDU](#page-12-3)s. [CanDrv](#page-12-5)'s transmit request API Can\_Write() operates re-entrant

[CanIf](#page-12-1) provides services for controlling the communication mode of all supported [CAN](#page-12-2) [Controller](#page-12-2)s represented by the underlying [CanDrv](#page-12-5). This means that all [CAN Con](#page-12-2)[troller](#page-12-2)s are controlled by the corresponding provided API services to request and

The [CAN Controller](#page-12-2) status may be changed at request of the upper layer by the calling of [CanIf\\_SetControllerMode\(\)](#page-77-2) service. The request is passed by [CanIf](#page-12-1)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

tee that the provided values are the most recently acquired values. c*()*

[CanIf](#page-12-1) is configured to use transmit buffers or receive buffers.

[L-PDU](#page-12-4)/[L-SDU](#page-12-3) buffer.

ability and reentrancy.

<span id="page-54-0"></span>**7.18 CAN Controller Mode**

<span id="page-54-1"></span>**7.18.1 General Functionality**

read the current controller mode.

via the [CanDrv](#page-12-5) API to the addressed [CAN Controller](#page-12-2).

as well.

The consistent management of all [CAN Controller](#page-12-2)s connected at one CAN network is the task of [CanSm](#page-12-9). By this way [CanSm](#page-12-9) is responsible to set all [CAN Controller](#page-12-2)s

[CanIf](#page-12-1) accepts every state transition request by calling the function [CanIf\\_SetControllerMode\(\)](#page-77-2) or [CanIf\\_ControllerBusOff\(\)](#page-104-3). [CanIf](#page-12-1) does not decide if a requested mode transition of the [CAN Controller](#page-12-2) is valid or not. [CanIf](#page-12-1) only interacts with [CanDrv](#page-12-5) by fetching the current mode and execution of

This network related state machine is implemented in [CanSm](#page-12-9). Refer to [\[3\]](#page-14-4). [CanIf](#page-12-1) only

Hint: As optimisation to avoid frequent requests to [CanDrv](#page-12-5) for internal use the last state indicated by [CanIf\\_ControllerModeIndication\(\)](#page-108-2) and

Hint: It has to be regarded that not only [CanSm](#page-12-9) is able to request CAN Controller Mode

According to the requested operation mode by [CanSm](#page-12-9), [CanIf](#page-12-1) forwards request [Can-](#page-12-5)

**[SWS\_CANIF\_00677]** d If a controller mode referenced by ControllerId is in state CAN\_CS\_STOPPED and if the PduIdType parameter in a call of [CanIf\\_Transmit\(\)](#page-80-3) is assigned to that [CAN Controller](#page-12-2), then the call of [CanIf\\_Transmit\(\)](#page-80-3) does not result in a call of Can\_Write() (see [\[SWS\\_CANIF\\_00317\]](#page-80-5)) and returns E\_NOT\_OK. c

**[SWS\_CANIF\_00485]** d If a controller mode referenced by ControllerId enters state CAN\_CS\_STOPPED, then [CanIf](#page-12-1) shall clear the CanIf transmit buffers assigned to

**[SWS\_CANIF\_00739]** d If a controller mode referenced by ControllerId enters state CAN\_CS\_STOPPED, then [CanIf](#page-12-1) shall inform corresponding upper layer modules about failed transmission by calling [<User\\_TxConfirmation>\(id, E\\_NOT\\_OK\)](#page-115-1) for every outstanding TxConfirmation assigned to that CAN Controller. If [CanIfPub](#page-159-1)[licTxConfirmPollingSupport](#page-159-1) is enabled, [CanIf](#page-12-1) shall also clear the information

Note: This ensures, that for each PDU, which shall be transmitted via [CanIf\\_Transmit\(\)](#page-80-3), either a positive or negative [<User\\_TxConfirmation>\(\)](#page-115-1) is

**[SWS\_CANIF\_00724]** d When callback [CanIf\\_ControllerBusOff\(ControllerId\)](#page-104-3) is called, the [CanIf](#page-12-1) shall call CanSM\_ControllerBusOff(ControllerId) of

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

of one CAN network sequentially to sleep mode or to wake them up.

stores the requested mode and executes the requested transition.

Can\_GetControllerMode() could be stored per controller.

<span id="page-55-0"></span>**7.18.2 CAN Controller Operation Modes**

the [CAN Controller](#page-12-2) corresponding. c*()*

about a TxConfirmation (see [\[SWS\\_CANIF\\_00740\]](#page-48-1)). c*()*

requested mode transitions.

changes.

[Drv](#page-12-5)s.

*()*

called.

the [CanSm](#page-12-9) (see [subsubsection](#page-124-0) [8.6.3.9](#page-124-0) or a *CDD* (see [\[SWS\\_CANIF\\_00559\]](#page-121-1),

ControllerMode) of the [CanSm](#page-12-9) (see [subsubsec](#page-124-0)[tion](#page-124-0) [8.6.3.9](#page-124-0) ["<User\\_ControllerModeIndication>"](#page-124-0)) or a *CDD* (see [\[SWS\\_CANIF\\_00691\]](#page-125-0),

**[SWS\_CANIF\_00712]** d When callback [CanIf\\_TrcvModeIndication\(Transceive](#page-109-1)r, [TransceiverMode\)](#page-109-1) is called, [CanIf](#page-12-1) shall call

CanSM\_TransceiverModeIndication(TransceiverId, Transceiver-

or a *CDD* (see [\[SWS\\_CANIF\\_00697\]](#page-127-0), [\[SWS\\_CANIF\\_00698\]](#page-127-1)). c*()*

chronous manner with asynchronous notification via callback services.

[CanIf\\_SetControllerMode\(\)](#page-77-2). This is implementation specific.

ation modes via its interface, which has to be managed by [CanIf](#page-12-1).

Mode) of the [CanSm](#page-12-9) (see [subsubsection](#page-124-0) [8.6.3.9](#page-124-0) ["<User\\_ControllerModeIndication>"](#page-124-0))

The API for state change requests to the [CAN Controller](#page-12-2) behaves in an asyn-

The real transition to the requested mode occurs asynchronously based on setting of transition requests in the CAN controller hardware, e.g. request for sleep transition CAN\_CS\_SLEEP. After successful change to e.g. CAN\_CS\_SLEEP mode [CanDrv](#page-12-5) calls function [CanIf\\_ControllerModeIndication\(\)](#page-108-2) and [CanIf](#page-12-1) in turn calls function [<User\\_ControllerModeIndication>\(\)](#page-124-1). If CAN transitions very fast, [CanIf\\_ControllerModeIndication\(\)](#page-108-2) can be called during

Unsuccessful or no mode transitions of the [CAN Controller](#page-12-2)s have to be tracked by upper layer modules. Mode transitions CAN\_CS\_STARTED and CAN\_CS\_STOPPED are

Upper layer modules of [CanIf](#page-12-1) can poll the current Controller Mode by

Not all types of [CAN Controller](#page-12-2)s support *Sleep* and *Wake-Up Mode*. These modes are then encapsulated by [CanDrv](#page-12-5) by providing hardware independent oper-

Note: It is possible that during transition from CAN\_CS\_STOPPED to CAN\_CS\_SLEEP [CAN Controller](#page-12-2) may indicate a wake-up interrupt to the ECU Integration Code.

[CanIf](#page-12-1) distinguishes between internal initiated CAN controller wake-up request (internal request) and network wake-up request (external request). The internal request is initiated by call of [CanIf](#page-12-1)'s function [CanIf\\_SetControllerMode\(ControllerId,](#page-77-2) [CAN\\_CS\\_STARTED\)](#page-77-2) and it is an internal asynchronous request. The external request is a CAN controller event, which is notified by [CanDrv](#page-12-5) or [CanTrcv](#page-12-14) to the ECU Integration Code. For details see respective UML diagram in the chapter "CAN Wakeup

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**[SWS\_CANIF\_00711]** d When callback [CanIf\\_ControllerModeIndication\(Cont](#page-108-2)rollerId,

[ControllerMode\)](#page-108-2) is called, [CanIf](#page-12-1) shall call CanSm\_ControllerModeIndication(ControllerId,

[\[SWS\\_CANIF\\_00560\]](#page-121-2)). c*()*

[\[SWS\\_CANIF\\_00692\]](#page-126-1)). c*()*

treated similar.

<span id="page-56-0"></span>**7.18.3 Controller Mode Transitions**

[CanIf\\_GetControllerMode\(\)](#page-78-5).

Sequences" of document [\[13\]](#page-14-14).

The ECU supports wake-up over CAN network, regardless of the used wake-up method (directly about [CAN Controller](#page-12-2) or [CAN Transceiver](#page-12-14)), only if the [CAN](#page-12-2) [Controller](#page-12-2) and [CAN Transceiver](#page-12-14) are set to some kind of "listen for wake-up" mode. This is usually a *Sleep Mode*, where the usual communication is disabled. Only this mode ensures that the [CAN Controller](#page-12-2) is stopped. Thus, the wake-up interrupt

If *wake-up support* is enabled (see [\[SWS\\_CANIF\\_00180\]](#page-95-2)) [CanIf](#page-12-1) is notified by the Integration Code about a detected CAN wake-up by the service

In case of a CAN bus "*wake-up*" event the function [CanIf\\_CheckWakeup\(WakeupSource\)](#page-94-3) may be called during execution of EcuM\_CheckWakeup(WakeupSource) (see wake-up sequence diagrams of [EcuM](#page-12-10)). [CanIf](#page-12-1) in turn checks by configured input reference to EcuMWakeupSource in [CanDrv](#page-12-5)s, which [CanDrv](#page-12-5)s have to be checked. [CanIf](#page-12-1) gets this information via

The Communication Service, which is called, belongs to the service defined during configuration (see *ECUC\_CanIf\_00250*). In this way [EcuM](#page-12-10) as well as [CanSm](#page-12-9) are able to change CAN Controller States and to control the system behavior concerning the

**[SWS\_CANIF\_00395]** d When [CanIf\\_CheckWakeup\(EcuM\\_WakeupSourceType](#page-94-3) [WakeupSource\)](#page-94-3) is invoked, [CanIf](#page-12-1) shall query [CanDrv](#page-12-5)s / [CanTrcv](#page-12-14)s via CanTrcv\_CheckWakeup() or Can\_CheckWakeup(), which exact CAN hardware

Note: It is implementation specific, which controllers and transceivers are queried.

**[SWS\_CANIF\_00720]** d If at least one function call of Can\_CheckWakeup() or CanTrcv\_CheckWakeup() returns E\_OK to [CanIf](#page-12-1), then [CanIf\\_CheckWakeup\(\)](#page-94-3)

**[SWS\_CANIF\_00678]** d If all calls of Can\_CheckWakeup() or CanTrcv\_CheckWakeup() return E\_NOT\_OK to [CanIf](#page-12-1), then

Note: When a [CAN Controller](#page-12-2) / [CAN Transceiver](#page-12-14) detects a bus wake-up event, then this will be notified to the *ECU State Manager* directly. If such a *wake-up*

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[CanIf\\_CheckWakeup\(\)](#page-94-3) (see CAN Wakeup Sequences of [\[13\]](#page-14-14)).

reference CanIfCtrlCanCtrlRef (see *ECUC\_CanIf\_00636*).

[CanIf](#page-12-1) just has to find out the exact CAN hardware device.

[CanIf\\_CheckWakeup\(\)](#page-94-3) shall return E\_NOT\_OK. c*()*

<span id="page-57-0"></span>**7.18.4 Wake-up**

can be enabled.

<span id="page-57-1"></span>**7.18.4.1 Wake-up detection**

*BusOff recovery* or *wake-up procedure*.

device caused the bus wake-up. c*()*

shall return E\_OK. c*()*

58 of 212

<span id="page-57-2"></span>**7.18.4.2 Wake-up Validation**

*event* needs to be validated, the [EcuM](#page-12-10) (or a *CDD*) switches on the corresponding [CAN Controller](#page-12-2) ([CanIf\\_SetControllerMode\(\)](#page-77-2)) and [CAN Transceiver](#page-12-14)

Attention: [CanIf](#page-12-1) notifies the upper layer modules about received messages after the *PDU Channel Mode* has been set to CANIF\_ONLINE or CANIF\_TX\_OFFLINE. Thus, it is necessary that the *PDU Channel Mode* is not set to CANIF\_ONLINE or

Note: As per [SWS\_CAN\_00411] and *CAN Controller State Diagram* (see [\[1\]](#page-14-2)) a direct

**[SWS\_CANIF\_00226]** d [CanIf](#page-12-1) shall provide wake-up service

• underlying [CAN Controller](#page-12-2) provides *wake-up support* and wake-up is enabled by the parameter CANIF\_CTRL\_WAKEUP\_SUPPORT (see *ECUC\_CanIf\_00637*)

• and/or underlying [CAN Transceiver](#page-12-14) provides wake-up support and wake-up is enabled by the parameter CANIF\_TRCV\_WAKEUP\_SUPPORT

<span id="page-58-1"></span>**[SWS\_CANIF\_00286]** d If [CanIfPublicWakeupCheckValidSupport](#page-160-0) equals TRUE, [CanIf](#page-12-1) enables the detection for CAN wake-up validation. Therefore, [CanIf](#page-12-1) stores the event of the first valid call of [CanIf\\_RxIndication\(\)](#page-103-5) of a [CAN Controller](#page-12-2) which has been set to CAN\_CS\_STARTED. The first call of

• only for received NM messages if [CanIfPublicWakeupCheckValidByNM](#page-159-2) is

• for all received messages corresponding to a configured Rx PDU if [CanIfPub-](#page-159-2)

**[SWS\_CANIF\_00179]** d <User\_ValidateWakeupEvent>(sources) shall be called during [CanIf\\_CheckValidation\(WakeupSource\)](#page-95-3), whereas sources is set to WakeupSource, if the event of the first called [CanIf\\_RxIndication\(\)](#page-103-5) is

Note: If there is no *wake-up event* stored in [CanIf](#page-12-1), [CanIf\\_CheckValidation\(\)](#page-95-3)

Note: The parameter of the function <User\_ValidateWakeupEvent>() is of type:

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

stored in [CanIf](#page-12-1) at the corresponding [CAN Controller](#page-12-2). c*[\(SRS\\_Can\\_01136\)](#page-28-5)*

• and configuration parameter CANIF\_PUBLIC\_WAKEUP\_CHECK\_VALIDATION\_SUPPORT

transition from mode CAN\_CS\_SLEEP to CAN\_CS\_STARTED is not allowed.

(see *ECUC\_CanIf\_00606*) and by [CanTrcv](#page-12-14) configuration

([CanIf\\_SetTrcvMode\(\)](#page-89-1)) (For more details see chapter 9 of [\[13\]](#page-14-14)).

CANIF\_TX\_OFFLINE if wake-up validation is required.

[CanIf\\_CheckValidation\(\)](#page-95-3) only, if

and by [CanDrv](#page-12-5) configuration

[CanIf\\_RxIndication\(\)](#page-103-5) is valid:

TRUE

<span id="page-58-0"></span>c*[\(SRS\\_Can\\_01151\)](#page-29-3)*

59 of 212

c*()*

(see *ECUC\_CanIf\_00611*) is enabled.

[licWakeupCheckValidByNM](#page-159-2) is FALSE.

should not call <User\_ValidateWakeupEvent>().

• sources: EcuM\_WakeupSourceType (see [\[13\]](#page-14-14))

**[SWS\_CANIF\_00756]** d When controller mode is set to CAN\_CS\_SLEEP the stored event from previous wake-up (first call of [CanIf\\_RxIndication](#page-103-5)) shall be cleared

Each [L-PDU](#page-12-4) is assigned to one dedicated physical CAN channel connected to one [CAN Controller](#page-12-2) and one CAN network. By this way all [L-PDU](#page-12-4)s belonging to one [Physical Channel](#page-13-6) can be controlled on the view of handling logically single [L-PDU](#page-12-4) channel groups. Those logical groups represent all [L-PDU](#page-12-4)s of one ECU connected to

[Figure](#page-59-2) [7.7](#page-59-2) below shows one possible usage of [L-PDU](#page-12-4) channel group and its relation to

Typical users like [PduR](#page-12-6) or the Network Management are responsible for controlling the

<span id="page-59-2"></span>**Figure 7.7: Channel PDU groups**

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

(see [\[SWS\\_CANIF\\_00179\]](#page-58-0)). c*()*

<span id="page-59-1"></span>**7.19.1 PDU channel groups**

one underlying CAN network.

PDU operation modes.

60 of 212

the upper layers and/or networks.

An [L-PDU](#page-12-4) can only be assigned to one channel group.

<span id="page-59-0"></span>**7.19 PDU channel mode control**

<span id="page-60-0"></span>**7.19.2 PDU channel modes**

able/disable transmission path seperately.

prevent the processing of

[CanIf\\_GetPduMode\(\)](#page-86-3).

<span id="page-60-1"></span>**7.19.2.1 CANIF\_OFFLINE**

CANIF\_OFFLINE. c*()*

61 of 212

[CanIf](#page-12-1) provides the services [CanIf\\_SetPduMode\(\)](#page-85-2) and [CanIf\\_GetPduMode\(\)](#page-86-3) to

• all [Transmit L-PDU](#page-13-5)s and [Receive L-PDU](#page-13-1)s belonging to one logical channel.

Changing the PDU channel mode is only allowed in case corresponding controller

While CANIF\_ONLINE and CANIF\_OFFLINE affecting the whole communicatoin the PDU channel modes CANIF\_TX\_OFFLINE and CANIF\_TX\_OFFLINE\_ACTIVE en-

[CanIf](#page-12-1) provides information about the current PDU channel mode via the service

<span id="page-60-2"></span>**Figure 7.8: PDU channel mode control**

[Figure](#page-60-2) [7.8](#page-60-2) shows a diagram with possible PDU channel modes. Each [L-PDU](#page-12-4) channel can be in CANIF\_OFFLINE (no communication), CANIF\_TX\_OFFLINE (passive mode => listen without sending), CANIF\_TX\_OFFLINE\_ACTIVE (simulated transmission without listening (see [\[SWS\\_CANIF\\_00072\]](#page-62-3)), and CANIF\_ONLINE (full communi-

**[SWS\_CANIF\_00864]** d During initialization [CanIf](#page-12-1) shall switch every channel to

**[SWS\_CANIF\_00865]** d If [CanIf\\_SetControllerMode\(ControllerId,](#page-77-2) [CAN\\_CS\\_SLEEP\)](#page-77-2) is called, [CanIf](#page-12-1) shall set the PDU channel mode of the cor-

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

cation). The default state is the CANIF\_OFFLINE mode.

responding channel to CANIF\_OFFLINE. c*()*

• all [Transmit L-PDU](#page-13-5)s belonging to one logical channel,

mode equals CAN\_CS\_STARTED (refer to [\[SWS\\_CANIF\\_00874\]](#page-86-4)).

**[SWS\_CANIF\_00073]** d For [Physical Channel](#page-13-6)s switching to CANIF\_OFFLINE

[PDU](#page-12-4)s to [CanDrv](#page-12-5) (return E\_NOT\_OK to the calling upper layer modules),

• clear the corresponding [CanIf](#page-12-1) transmit buffers,

• clear the corresponding CanIf transmit buffers,

tion <User\_ControllerBusOff>(ControllerId). c*()*

• prevent forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-80-3) of associated [L-](#page-12-4)

• prevent invocation of receive indication callback services of the upper layer mod-

• prevent invocation of transmit confirmation callback services of the upper layer

**[SWS\_CANIF\_00866]** d If [CanIf\\_SetControllerMode\(ControllerId,](#page-77-2) [CAN\\_CS\\_STOPPED\)](#page-77-2) or [CanIf\\_ControllerBusOff\(ControllerId\)](#page-104-3) is called, [CanIf](#page-12-1) shall set the PDU channel mode of the corresponding channel to

**[SWS\_CANIF\_00489]** d For [Physical Channel](#page-13-6)s switching to CANIF\_TX\_OFFLINE

[PDU](#page-12-4)s to [CanDrv](#page-12-5) (return E\_NOT\_OK to the calling upper layer modules),

• prevent forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-80-3) of associated [L-](#page-12-4)

• prevent invocation of transmit confirmation callback services of the upper layer

• enable invocation of receive indication callback services of the upper layer mod-

The *BusOff* notification is implicitly suppressed in case of CANIF\_OFFLINE and CANIF\_TX\_OFFLINE due to the fact, that no [L-PDU](#page-12-4)s can be transmitted and thus the [CAN Controller](#page-12-2) is not able to go in *BusOff* mode by newly requested [L-PDU](#page-12-4)s

**[SWS\_CANIF\_00118]** d If those [Transmit L-PDU](#page-13-5)s, which are already waiting for transmission in the [CAN Transmit Hardware Object](#page-13-2), will be transmitted immediately after change to CANIF\_TX\_OFFLINE or CANIF\_OFFLINE mode and a subsequent *BusOff* event occurs, [CanIf](#page-12-1) does not prohibit execution of the *BusOff* notifica-

The wake-up notification is not affected concerning PDU channel mode changes.

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

mode [CanIf](#page-12-1) shall:

ules,

c*()*

modules.

CANIF\_TX\_OFFLINE. c*()*

mode [CanIf](#page-12-1) shall:

modules.

ules.

for transmission.

62 of 212

c*()*

<span id="page-62-0"></span>**7.19.2.2 CANIF\_ONLINE**

[PDU](#page-12-4)s to [CanDrv](#page-12-5),

<span id="page-62-1"></span>**7.19.2.3 CANIF\_OFFLINE\_ACTIVE**

<span id="page-62-3"></span>and only affects the transmission path.

mode is typically used for diagnostic usage.

[PDU](#page-12-4)s and prohibits further software processing.

<span id="page-62-2"></span>**7.20 Software receive filter**

63 of 212

mode [CanIf](#page-12-1) shall:

ules,

c*()*

modules.

**[SWS\_CANIF\_00075]** d For [Physical Channel](#page-13-6)s switching to CANIF\_ONLINE

• enable forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-80-3) of associated [L-](#page-12-4)

• enable invocation of receive indication callback services of the upper layer mod-

• enable invocation of transmit confirmation callback services of the upper layer

If CanIfTxOfflineActiveSupport = TRUE [CanIf](#page-12-1) provides simulation of successful transmission by CANIF\_TX\_OFFLINE\_ACTIVE mode. This mode is enabled by call of [CanIf\\_SetPduMode\(ControllerId, CANIF\\_TX\\_OFFLINE\\_ACTIVE\)](#page-85-2)

**[SWS\_CANIF\_00072]** d For every [L-PDU](#page-12-4) assigned to a channel which is in CANIF\_TX\_OFFLINE\_ACTIVE mode [CanIf](#page-12-1) shall call the transmit confirmation callback services of the upper layer modules immediately instead of buffering or forwarding

Note: During CANIF\_TX\_OFFLINE\_ACTIVE mode the upper layer has to handle the execution of the transmit confirmations. The transmit confirmation handling is executed

Rational: This functionality is useful to realize special operating modes (i.e. diagnosis passive mode) to avoid bus traffic without impact to the notification mechanism. This

Not all [L-PDU](#page-12-4)s, which may pass the hardware acceptance filter and therefore are successful received in *BasicCAN* [Hardware Object](#page-13-2)s, are defined as [Receive L-PDU](#page-13-1)s and thus needed from the corresponding ECU. [CanIf](#page-12-1) optionally filters out these [L-](#page-12-4)

Certain software filter algorithms are provided to optimize software filter runtime. The approach of software filter mechanisms is to find out the corresponding [L-PDU](#page-12-4) from the [HRH](#page-12-18) and [CanId](#page-12-19) currently being processed. After the [L-PDU](#page-12-4) is found, [CanIf](#page-12-1) accepts

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

the reception and enables upper layers to access [L-SDU](#page-12-3) information directly.

of the [L-PDU](#page-12-4)s to [CanDrv](#page-12-5) during the call of [CanIf\\_Transmit\(\)](#page-80-3). c*()*

immediately at the end of the transmit request (see [\[SWS\\_CANIF\\_00072\]](#page-62-3)).

<span id="page-63-0"></span>**7.20.1 Software filtering concept**

• a list of [Receive L-PDU](#page-13-1)s or

*()*

*ECUC\_CanIf\_00628*).

*[\(SRS\\_Can\\_01018\)](#page-28-6)*

64 of 212

The configuration tool handles the information about hardware acceptance filter settings. The most important settings are the number of the L-PDU hardware objects and their range. The outlet range defines, which [Receive L-PDU](#page-13-1)s belongs to each

• one or multiple ranges of [Receive L-PDU](#page-13-1)s can be linked to a [Hardware Re-](#page-13-2)

For definition of range reception it is necessary to define at least one [Rx L-PDU](#page-13-1) where

<span id="page-63-2"></span>**[SWS\_CANIF\_00645]** d A range of [CanId](#page-12-19)s which shall pass the software receive filter shall either be defined by its upper limit (see CANIF\_HRHRANGE\_UPPER\_CANID, *ECUC\_CanIf\_00630*) and lower limit (see CANIF\_HRHRANGE\_LOWER\_CANID, *ECUC\_CanIf\_00629*) [CanId](#page-12-19), or by a base ID (see CANIF\_HRHRANGE\_BASEID) and a mask that defines the relevant bits of the base ID (see CANIF\_HRHRANGE\_MASK). c

Note: Software receive filtering is optional (see multiplicity of 0..∗ in

**[SWS\_CANIF\_00646]** d Each configurable range of [CanId](#page-12-19)s (see [\[SWS\\_CANIF\\_00645\]](#page-63-2)), which shall pass the software receive filter, shall be configurable either for *Standard CAN IDs* or *Extended CAN IDs* via

[Receive L-PDU](#page-13-1)s are provided as constant structures statically generated from the communication matrix. They are arranged according to the corresponding hardware acceptance filter, so that there is one single list of receive [CanId](#page-12-19)s for every [Hardware](#page-13-2) [Receive Object](#page-13-2) ([HRH](#page-12-18)). The corresponding list can be derived by the [HRH](#page-12-18), if multiple *BasicCAN* objects are used. The subsequent filtering is the search through one list of multiple [CanId](#page-12-19)s by comparing them with the new received [CanId](#page-12-19). In case of a hit the

**[SWS\_CANIF\_00030]** d If the [CanId](#page-12-19) of the received [L-PDU](#page-12-4) in the [HRH](#page-12-18) is configured to be received, then [CanIf](#page-12-1) shall accept this [L-PDU](#page-12-4) and the software filtering algorithm shall derive the corresponding [Receive L-PDU](#page-13-1) from the found [CanId](#page-12-19). c

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[Hardware Receive Object](#page-13-2). The following definitions are possible:

• a single [Receive L-PDU](#page-13-1) (*FullCAN* reception),

the [CanId](#page-12-19) or the complete ID range is inside the defined range.

CANIF\_HRHRANGE\_CANIDTYPE (see *ECUC\_CanIf\_00644*). c*()*

<span id="page-63-1"></span>[Receive L-PDU](#page-13-1) is derived from the found [CanId](#page-12-19).

[ceive Object](#page-13-2) (*BasicCAN* reception).

**Figure 7.9: Software filtering example**

**[SWS\_CANIF\_00852]** d If a range is (partly) contained in another range, or a single [CanId](#page-12-19) is contained in a range, the software filter shall select the [L-PDU](#page-12-4) based on the

The choice of suitable software search algorithms it is up to the implementation of [CanIf](#page-12-1). According to the wide range of possible receive *BasicCAN* operations provided by the [CAN Controller](#page-12-2) it is recommended to offer several search algorithms like linear search, table search and/or hash search variants to provide the most optimal

The received Data Length value is compared with the configured Data Length value of the received L-PDU. The configured Data Length value shall be derived from the size of used bytes inside this L-PDU. The configured Data Length value may not be necessarily that Data Length value defined in the CAN communication matrix and used

<span id="page-64-2"></span>**[SWS\_CANIF\_00026]** d [CanIf](#page-12-1) shall accept all received L-PDUs (see [\[SWS\\_CANIF\\_00390\]](#page-51-3)) with a Data Length value equal or greater then the

Hint: The Data Length Check can be enabled or disabled globally by [CanIf](#page-12-1) configura-

<span id="page-64-3"></span>**[SWS\_CANIF\_00168]** d If the Data Length Check rejects a received L-PDU (see [\[SWS\\_CANIF\\_00026\]](#page-64-2)), [CanIf](#page-12-1) shall report runtime error code CANIF\_E\_INVALID\_DATA\_LENGTH to the Det\_ReportRuntimeError() ser-

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

configured Data Length value (see *ECUC\_CanIf\_00599*). c*[\(SRS\\_Can\\_01005\)](#page-28-7)*

tion (see [CanIfPrivateDataLengthCheck](#page-152-1)) for all used [CanDrv](#page-12-5)s.

• A single [CanId](#page-12-19) is always more relevant than a range.

• A smaller range is more relevant than a larger range.

following assumptions:

<span id="page-64-0"></span>**7.20.2 Software filter algorithms**

solution for most use cases.

<span id="page-64-1"></span>**7.21 Data Length Check**

by the sender of this CAN L-PDU.

vice of the DET module. c*()*

65 of 212

c*()*

**[SWS\_CANIF\_00829]** d [CanIf](#page-12-1) shall pass the received (see [\[SWS\\_CANIF\\_00006\]](#page-103-1)) length value to the target upper layer module (see [\[SWS\\_CANIF\\_00135\]](#page-51-1)), if the Data

**[SWS\_CANIF\_00830]** d [CanIf](#page-12-1) shall pass the received (see [\[SWS\\_CANIF\\_00006\]](#page-103-1)) length value to the target upper layer module (see [\[SWS\\_CANIF\\_00135\]](#page-51-1)), if the Data

Rationale: At transmission side the [L-SDU](#page-12-3) dispatcher has to find out the corresponding Tx confirmation callback service of the target upper layer module. At reception side each [L-SDU](#page-12-3) belongs to one single upper layer module as destination. This relation is assigned statically at configuration time. The task of the [L-SDU](#page-12-3) dispatcher inside of [CanIf](#page-12-1) is to find out the customer for a received [L-SDU](#page-12-3) and to dispatch the indications towards the found upper layer. These transmit confirmation as well as receive indication notification services may exist several times with different names defined in the notified upper layer modules. Those notification services are statically configured,

The polling mode provides handling of transmit, receive and error events occurred in the CAN hardware without the usage of hardware interrupts. Thus the CanIf and the CanDrv provides notification services for detection and execution corresponding hardware events. In polling mode the behavior of these CanIf notification services does not change. By this way upper layer modules are abstracted from the strategy to detect hardware events. If different CanDrvs are in use, the calling frequency has to

These notification services are able to detect new events that occurred in the CAN hardware objects since its last execution. The CanIf's notification services for forwarding of detected events by the CanDrv are the same like for interrupt operation

The user has to consider, that the CanIf has to be able to perform notification services triggered by interrupt on interrupt level as well as to perform invoked notification services on task level. If any access to the CAN controller's mailbox is blocked, subse-

The Polling and Interrupt mode can be configured for each underlying CAN controller.

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

quent transmit buffering takes place (refer [section](#page-43-0) [7.11](#page-43-0) ["Transmit buffering"](#page-43-0)).

be harmonized during configuration setup and system integration.

Length Check is not configured (see *ECUC\_CanIf\_00617*) c*()*

<span id="page-65-0"></span>**7.22 L-SDU dispatcher to upper layers**

depending on the layers that have to be served.

(see [section](#page-100-0) [8.4](#page-100-0) ["Callback notifications"](#page-100-0)).

Length Check is passed. c*()*

<span id="page-65-1"></span>**7.23 Polling mode**

<span id="page-66-0"></span>**7.24 Multiple CAN Driver support**

accordingly: i.e. L-SDU => HTH/HRH, CanId, Data Length."

<span id="page-66-1"></span>**7.24.1 Transmit requests by using multiple CAN Drivers**

parameter [CanIfPublicMultipleDrvSupport](#page-157-0).

[CanDrv](#page-12-5) in order to call the correct API service.

[CanDrv](#page-12-5)s.

[Hardware Unit](#page-12-22).

67 of 212

[CanIf](#page-12-1) needs a specific mapping to cover multiple [CanDrv](#page-12-5) to provide a common interface to upper layers. Thus, [CanIf](#page-12-1) must dispatch all actions up-down to the APIs of the corresponding [CanDrv](#page-12-5) and underlying [CAN Controller](#page-12-2)(s). For the way down-up [CanIf](#page-12-1) has to provide adequate callback notifications to differentiate between multiple

Each [CanDrv](#page-12-5) supports a certain number of underlying [CAN Controller](#page-12-2)s and a fixed number of [HTH](#page-12-17)s/[HRH](#page-12-18)s. Each [CanDrv](#page-12-5) has an own numbering area, which starts always at zero for [CAN Controller](#page-12-2)s and [HTH](#page-12-17)s. [CanIf](#page-12-1) has to derive the corresponding [CanDrv](#page-12-5) from the [L-SDU](#page-12-3) passed in the APIs. The parameters have to be translated

The support for multiple [CanDrv](#page-12-5)s can be enabled and disabled by the configuration

Each [Transmit L-PDU](#page-13-5) enables [CanIf](#page-12-1) to derive the corresponding [CAN Con](#page-12-2)[troller](#page-12-2) and implicitly [CanDrv](#page-12-5) serving the affected [Hardware Unit](#page-12-22). Resolving of these dependencies is possible because of the construction of the *CAN Controller Handle*: it combines *CanDrv Handle* and the corresponding [CAN Controller](#page-12-2) in the

At configuration time a CAN Controller Handle will be mapped to each [CAN Con](#page-12-2)[troller](#page-12-2). The sequence diagram [Figure](#page-67-0) [7.10](#page-67-0) below demonstrates two transmit requests directed to different [CanDrv](#page-12-5)s. [CanIf](#page-12-1) needs only to select the corresponding

Note: [Figure](#page-67-0) [7.10](#page-67-0) and the following table serve only as an example. Finally, it is up to

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

the implementation to access the correct APIs of underlying [CanDrv](#page-12-5)s.

> Copy L-PDU in CAN Hardware B() Copy L-PDU in CAN Hardware B()

«Peripheral» CanController B :CanController

:Can

«Peripheral» CanController A :CanController

Copy L-PDU in CAN Hardware A() Copy L-PDU in CAN Hardware A()

CanIf User Can\_99\_Ext2

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

**Figure 7.10: Transmission request with multiple CAN Drivers - simplified**

[Hardware Unit](#page-12-22).

*Number*.

transmit service.

Hardware request All [L-PDU](#page-12-4) data will be set in the Hardware of i.e. [CAN](#page-12-2)

— AUTOSAR CONFIDENTIAL —

request enabled.

[Unit](#page-12-22).

Upper layer initiates a *transmit request*. The PduId is used for tracing the requested [CAN Controller](#page-12-2) and then to serving the

The number of the [Hardware Unit](#page-12-22) is relevant for the dispatch as it is used as index for the array with pointer to functions. At first the number of the PDU channel group will be extracted from the PduId\_1. Each PDU channel group refers to a CAN channel and thus as well the *Hardware Unit Number* and the *CAN Controller*

The *Hardware Unit Number* points on an instance of [CanDrv](#page-12-5) and

therefore refers all API services configured for the used [Hardware Unit](#page-12-22)(s). One of these services is the requested

Request for transmission to the corresponding CAN\_Driver serving i.e. [CAN Controller](#page-12-2) #0 within the "A" Hardware Unit.

[Controller](#page-12-2) #0 within Hardware Unit "A" and the transmit

Upper layer initiates [Transmit Request](#page-13-0). The PduId leads to another [CAN Controller](#page-12-2) and then to another [Hardware](#page-12-22)

Document ID 012: AUTOSAR\_SWS\_CANInterface

Can\_Write()

Can\_99\_Ext1 :Can

«mod... CanIf

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const Can\_PduType\*)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const Can\_PduType\*)

Can\_Write()

alt CAN Controller A/B [CAN Controller A used]

[CAN Controller B used]

CanIf\_Transmit()

<span id="page-67-0"></span>CanIf\_Transmit()

[CanIf\\_Transmit\(PduId\\_1,](#page-80-3)

[PduInfoPtr\\_1\)](#page-80-3)

Can\_Write (Hth, PduInfoPtr)

[PduInfoPtr\\_2\)](#page-80-3)

68 of 212

[CanIf\\_Transmit\(PduId\\_2,](#page-80-3)

**Operations called Description**

The number of the [Hardware Unit](#page-12-22) is relevant for the dispatch as it is used as index for the array with pointer to functions. At first the number of the PDU channel group will be extracted from the PduId\_2. Each PDU channel group refers to a CAN channel and

The *Hardware Unit Number* points on an instance of [CanDrv](#page-12-5) and

thus as well to the *Hardware Unit Number* and to the *CAN*

therefore refers all API services configured for the used [Hardware Unit](#page-12-22)(s). One of these services is the requested

Request for transmission to the corresponding CAN\_Driver serving i.e. [CAN Controller](#page-12-2) #1 within the "B" Hardware Unit.

[Controller](#page-12-2) #1 within Hardware Unit "B" and the transmit

*Controller Number*.

transmit service.

Hardware request All [L-PDU](#page-12-4) data will be set in the Hardware of i.e. [CAN](#page-12-2)

Even if multiple [CanDrv](#page-12-5)s are used in a single ECU Every notification callback service invoked by [CanDrv](#page-12-5)s at the [CanIf](#page-12-1) exists only once. This means, that [CanIf](#page-12-1) has to identify calling [CanDrv](#page-12-5) using the passed parameters. [CanIf](#page-12-1) identifies the calling

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[CanDrv](#page-12-5) from the ControllerId within the Mailbox (Can\_HwType) structure.

request enabled.

<span id="page-68-0"></span>**7.24.2 Notification mechanism using multiple CAN Drivers**

Can\_Write (Hth, PduInfoPtr\_2)

> «Peripheral» CanController

CanIf User «module»

const PduInfoType\*)

<User\_RxIndication>()

<User\_RxIndication>(PduIdType, const PduInfoType\*)

<User\_RxIndication>()

**Operations called Description**

[CanIf\\_RxIndication\(Mail](#page-103-5)box\_1,

[PduInfoPtr\\_1\)](#page-103-5)

70 of 212

Validation check (SW Filtering, Data Length Check)

CanIf

<User\_RxIndication>(PduIdType, Length Check)

Can\_99\_Ext1 :Can

CanIf\_RxIndication(const Can\_HwType\*,

Received L-PDU validation check (SW Filtering, Data

CanIf\_RxIndication()

const PduInfoType\*)

Copy data() Copy data()

**Figure 7.11: Receive interrupt with multiple [CanDrv](#page-12-5)s - simplified**

Receive Interrupt [CAN Controller](#page-12-2) 1 signals a successful reception and triggers a

— AUTOSAR CONFIDENTIAL —

received [L-PDU](#page-12-4).

CanIf\_RxIndication(const Can\_HwType\*,

Received L-PDU validation check (SW Filtering, Data Length Check)

CanIf\_RxIndication()

*receive interrupt*. The *ISR* of [CanDrv](#page-12-5) A is invoked.

[CanIf\\_RxIndication\(\)](#page-103-5). The pointer Mailbox\_1 identifies the [HRH](#page-12-18) and its corresponding CAN Controller, which contains

The Software Filtering checks, whether the [Received L-PDU](#page-13-1) will be processed on a local ECU. If not, the Received [L-SDU](#page-12-3) is not indicated to upper layers and further processing is suppressed. If the [L-PDU](#page-12-4) is found, the Data Length of the [Received L-PDU](#page-13-1) is compared with the expected, statically configured one for the

Document ID 012: AUTOSAR\_SWS\_CANInterface

The reception is indicated to [CanIf](#page-12-1) by calling of

the received [L-PDU](#page-12-4) specified by PduInfoPtr\_1.

Copy Data() Copy Data()

const PduInfoType\*)

Can\_99\_Ext2 :Can

> Receive Interrupt()

Receive Interrupt()

> Receive Interrupt()

Receive Interrupt()

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter CanRxPduId\_1 specifies the ID of the received [L-SDU](#page-12-3). The second parameter is the reference on PduInfoType which provides access to the buffer containing the

triggers a *receive interrupt*. The *ISR* of [CanDrv](#page-12-5) B is invoked.

[CanIf\\_RxIndication\(\)](#page-103-5). The pointer Mailbox\_2 identifies the [HRH](#page-12-18) and its corresponding CAN Controller, which contains

The Software Filtering checks, whether the [Received L-PDU](#page-13-1) will be processed on a local ECU. If not, the Received [L-SDU](#page-12-3) is not indicated to upper layers and further processing is suppressed. If the [L-PDU](#page-12-4) is found, the Data Length of the [Received L-PDU](#page-13-1) is compared with the expected, statically configured one for the

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter CanRxPduId\_2 specifies the ID of the received [L-SDU](#page-12-3). The second parameter is the reference on PduInfoType which provides access to the buffer containing the

The reception is indicated to [CanIf](#page-12-1) by calling of

the received [L-PDU](#page-12-4) specified by PduInfoPtr\_2.

<User\_RxIndication> (CanRxPduId\_1, CanPduInfoPtr\_1)

[PduInfoPtr\\_2\)](#page-103-5)

Validation check (SW Filtering, Data Length Check)

<User\_RxIndication> (CanRxPduId\_2, CanPduInfoPtr\_2)

<span id="page-70-0"></span>**7.25 Partial Networking**

c*()*

71 of 212

[CanIf\\_RxIndication\(Mail](#page-103-5)box\_2,

[L-SDU](#page-12-3).

received [L-PDU](#page-12-4).

<span id="page-70-1"></span>**[SWS\_CANIF\_00747]** d If *Partial Networking* (PN) is enabled (see CANIF\_PUBLIC\_PN\_SUPPORT, *ECUC\_CanIf\_00772*), [CanIf](#page-12-1) shall support a PnTxFilter per [CAN Controller](#page-12-2) which overlays the *PDU channel modes*. c*()*

<span id="page-70-2"></span>**[SWS\_CANIF\_00748]** d The PnTxFilter of [\[SWS\\_CANIF\\_00747\]](#page-70-1) shall only have an effect and transition its modes (enabled/disabled) if more than zero [Tx L-](#page-13-5)[PDU](#page-13-5)s per [CAN Controller](#page-12-2) are configured as CanIfTxPduPnFilterPdu (see

**[SWS\_CANIF\_00863]** d PnTxFilter shall be enabled during initialization (ref. to

**[SWS\_CANIF\_00749]** d If [CanIf\\_SetControllerMode\(ControllerId,](#page-77-2) [CAN\\_CS\\_SLEEP\)](#page-77-2) is called the PnTxFilter of the corresponding [CAN Con](#page-12-2)[troller](#page-12-2) shall be enabled (ref. to [\[SWS\\_CANIF\\_00748\]](#page-70-2) and [\[SWS\\_CANIF\\_00747\]](#page-70-1)).

**[SWS\_CANIF\_00750]** d If the PnTxFilter of a [CAN Controller](#page-12-2) is enabled, [CanIf](#page-12-1) shall block all Tx requests to that [CAN Controller](#page-12-2) (return E\_NOT\_OK when [CanIf\\_Transmit\(\)](#page-80-3) is called), except if the requested [Tx L-PDU](#page-13-5)s is one of the configured CanIfTxPduPnFilterPdus of that [CAN Controller](#page-12-2). These CanIfTx-PduPnFilterPdus shall always be passed to the corresponding [CAN Driver](#page-12-5). c*()*

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[L-SDU](#page-12-3).

CANIF\_TXPDU\_PNFILTERPDU, *ECUC\_CanIf\_00773*). c*()*

[\[SWS\\_CANIF\\_00747\]](#page-70-1) and [\[SWS\\_CANIF\\_00748\]](#page-70-2)). c*()*

Receive Interrupt The [CAN Controller](#page-12-2) 2 signals a successful reception and

**[SWS\_CANIF\_00751]** d If [CanIf\\_TxConfirmation\(\)](#page-101-2) is called, the corresponding PnTxFilter shall be disabled (ref. to [\[SWS\\_CANIF\\_00747\]](#page-70-1) and

**[SWS\_CANIF\_00896]** d If [CanIf\\_RxIndication\(\)](#page-103-5) is called and PnTxFilter is enabled, the corresponding PnTxFilter shall be disabled (ref. to [\[SWS\\_CANIF\\_00747\]](#page-70-1)

**[SWS\_CANIF\_00752]** d If the PnTxFilter of a [CAN Controller](#page-12-2) is disabled, [CanIf](#page-12-1) shall behave as requested via [CanIf\\_SetPduMode\(\)](#page-85-2) (see [\[SWS\\_CANIF\\_00008\]](#page-85-3)). c

**[SWS\_CANIF\_00878]** d If [CanIf\\_SetPduMode\(ControllerId,](#page-85-2) [CANIF\\_TX\\_OFFLINE\)](#page-85-2) is called and Partial Networking is enabled (ref. to CANIF\_PUBLIC\_PN\_SUPPORT, *ECUC\_CanIf\_00772*) the PnTxFilter of the corresponding [CAN Controller](#page-12-2) shall be enabled (ref. to [\[SWS\\_CANIF\\_00748\]](#page-70-2) and

For performance reasons some [CAN Controller](#page-12-2)s allow to use a Flexible Data-Rate feature called [CAN FD](#page-12-23) (see [\[12,](#page-14-13) ISO 11898-1:2015]). Besides, the higher baud rate for the payload [CAN FD](#page-12-23) also supports an extended payload which allows the transmission of up to 64 bytes. If these features are available depends on the general [CAN FD](#page-12-23) support by the [CAN Controller](#page-12-2) and if the [CAN Controller](#page-12-2) is in [CAN FD](#page-12-23) mode

If an [L-SDU](#page-12-3) shall be sent as [CAN FD](#page-12-23) or conventional CAN 2.0 frame depends on the configured [CanIfTxPduCanIdType](#page-169-1). [CanIf](#page-12-1) indicates this to [CanDrv](#page-12-5) utilizing the second most significant bit of PduInfo->id (Can\_IdType) passed while calling

Note: If [CanDrv](#page-12-5) is not in [CAN FD](#page-12-23) mode (no CanControllerFdBaudrateConfig, the [L-PDU](#page-12-4) will be sent as conventional CAN 2.0 frame as long as the SduLength <=

Note: The arbitration phase of conventional CAN 2.0 frames and [CAN FD](#page-12-23) frames does not differ if the same [CanId](#page-12-19) is used. Therefore, even when using [CAN FD](#page-12-23) frames each

Which kind of frame was received by [CanDrv](#page-12-5) is also indicated utilizing the second most significant bit of the Can\_IdType passed with [CanIf\\_RxIndication\(\)](#page-103-5) (Mailbox- >CanId). Based on this information [CanIf](#page-12-1) decides how to map to the configured

Note: If upper layers don't care if a message was received by conventional CAN 2.0 frame or [CAN FD](#page-12-23) frame, it is possible to use only one [CanIfRxPduCfg](#page-176-2) for both types (see [CanIfRxPduCanIdType](#page-177-1)). This might allow local optimization. However, from a

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[L-SDU](#page-12-3) (CanIfRxPduCfg) as described in [\[SWS\\_CANIF\\_00877\]](#page-40-1).

[\[SWS\\_CANIF\\_00748\]](#page-70-2)). c*()*

[\[SWS\\_CANIF\\_00747\]](#page-70-1)). c*()*

<span id="page-71-0"></span>**7.26 CAN FD Support**

Can\_Write().

8 bytes.

72 of 212

(valid CanControllerFdBaudrateConfig).

[CanId](#page-12-19) must not be used more than once.

*()*

and [\[SWS\\_CANIF\\_00748\]](#page-70-2)). c*()*

system point of view, the format for each frame has to be configured. Otherwise the

This chapter lists and classifies all errors that can be detected within this software module. Each error is classified according to relevance (development / production)

The following table shows the available error codes. [CanIf](#page-12-1) shall detect them to the

**Type of error Relevance Related error code Value** API service called with Development CANIF\_E\_PARAM\_CANID 10 invalid parameter CANIF\_E\_PARAM\_HOH 12

Transmit PDU ID invalid Development CANIF\_E\_INVALID\_TXPDUID 50 Receive PDU ID invalid Development CANIF\_E\_INVALID\_RXPDUID 60

**Type of error Relevance Related error code Value** Failed Data Length Check Runtime CANIF\_E\_INVALID\_DATA\_LENGTH 61 Data Length Runtime CANIF\_E\_DATA\_LENGTH\_MISMATCH 62

— AUTOSAR CONFIDENTIAL —

CANIF\_E\_PARAM\_LPDU 13 CANIF\_E\_PARAM\_CONTROLLERID 15 CANIF\_E\_PARAM\_WAKEUPSOURCE 16 CANIF\_E\_PARAM\_TRCV 17 CANIF\_E\_PARAM\_TRCVMODE 18 CANIF\_E\_PARAM\_TRCVWAKEUPMODE 19 CANIF\_E\_PARAM\_CTRLMODE 21 CANIF\_E\_PARAM\_PDU\_MODE 22

Development CANIF\_E\_PARAM\_POINTER 20

Development CANIF\_E\_UNINIT 30

Development CANIF\_E\_INIT\_FAILED 80

Runtime CANIF\_E\_STOPPED 70

Runtime CANIF\_E\_TXPDU\_LENGTH\_EXCEEDED 90

Document ID 012: AUTOSAR\_SWS\_CANInterface

sender wouldn't know which kind of frame shall be transmitted.

and related error code. For development errors, a value is defined.

<span id="page-72-0"></span>**7.27 Error classification**

<span id="page-72-1"></span>**7.27.1 Development Errors**

*DET*, if configured.

API service called with

API service used without module initialization

CAN Interface initialisation

<span id="page-72-2"></span>**7.27.2 Runtime Errors**

Transmit requested on offline PDU channel

Message length was exceeding the maximum

invalid pointer

failed

length

<span id="page-73-0"></span>**7.27.3 Transient Faults**

There are no transient faults.

<span id="page-73-1"></span>**7.27.4 Production Errors**

<span id="page-73-3"></span>**7.28 Error detection**

<span id="page-73-4"></span>**7.29 Error notification**

events) occurs. Any status has not to be reported. c*()*

above can be extended with incremented enumerations. c*()*

[CanIf\\_Init\(\)](#page-76-3). c*()*

74 of 212

There are no production errors.

<span id="page-73-2"></span>**7.27.5 Extended Production Errors**

There are no extended production errors.

**[SWS\_CANIF\_00661]** d All CanIf API services other than [CanIf\\_Init\(\)](#page-76-3) and [CanIf\\_GetVersionInfo\(\)](#page-87-4) shall not execute their normal operation and return E\_NOT\_OK unless the [CanIf](#page-12-1) has been initialized with a preceding call of

**[SWS\_CANIF\_00901]** d If the switch CANIF\_PUBLIC\_DEV\_ERROR\_DETECT is enabled, all CanIf API services other than [CanIf\\_Init\(\)](#page-76-3) and [CanIf\\_GetVersionInfo\(\)](#page-87-4) shall report to the DET (using CANIF\_E\_UNINIT) unless the CanIf has been initialized with a preceding call of [CanIf\\_Init\(\)](#page-76-3). c*()*

**[SWS\_CANIF\_00223]** d For all defined production errors it is only required to report the event, when an error or diagnostic relevant event (e.g. state changes, no L-PDU

**[SWS\_CANIF\_00119]** d Additional errors that are detected because of specific implementation and/or specific hardware properties shall be added in the [CanIf](#page-12-1) specific implementation specification. For doing that, the classification and enumeration listed

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

> The contents of the initialization data structure are CAN interface specific

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-74-0"></span>**8 API specification**

*Module Imported Type*

ComStack\_Types IcomConfigIdType

Std\_Types Std\_ReturnType

<span id="page-74-2"></span>**8.2 Type definitions**

<span id="page-74-3"></span>**8.2.1 CanIf\_ConfigType**

*Name:* CanIf\_ConfigType

**[SWS\_CANIF\_00144]** d

*Type:* Structure

c*()*

75 of 212

Can\_GeneralTypes CanTrcv\_TrcvModeType

In this chapter all types included from the following files are listed.

CanTrcv\_TrcvWakeupModeType CanTrcv\_TrcvWakeupReasonType

Can\_ControllerStateType Can\_ErrorStateType Can\_HwHandleType Can\_HwType Can\_IdType Can\_PduType

IcomSwitch\_ErrorType

Std\_VersionInfoType

c*[\(SRS\\_BSW\\_00348,](#page-26-1) [SRS\\_BSW\\_00353,](#page-27-1) [SRS\\_BSW\\_00361\)](#page-27-2)*

*Element:* implementation

is necessary for initialization.

**Table 8.1: CanIf\_ImportedTypes**

specific

interface for all underlying CAN drivers. At initialization the CanIf gets a pointer to a structure of this type to get access to its configuration data, which

**Table 8.2: CanIf\_ConfigType**

— AUTOSAR CONFIDENTIAL —

*Description:* This type defines a data structure for the post build parameters of the CAN

PduIdType PduInfoType

EcuM EcuM\_WakeupSourceType

<span id="page-74-1"></span>**8.1 Imported types**

<span id="page-74-4"></span>**[SWS\_CANIF\_00142]** d

the corresponding channel are disabled => no communication

channel is disabled. The receive

channel is in offline active mode (see SWS\_CANIF\_00072). The

CanIfTxOfflineActiveSupport =

<span id="page-75-2"></span>was successfully transmitted or

occurred for the requested L-PDU.

received.

Document ID 012: AUTOSAR\_SWS\_CANInterface

corresponding channel are enabled => full operation mode

receive path is disabled. This mode requires

mode

TRUE.

path is enabled.

CANIF\_TX\_OFFLINE 0x01 Transmit path of the corresponding

CANIF\_TX\_OFFLINE\_ACTIVE 0x02 Transmit path of the corresponding

CANIF\_ONLINE 0x03 Transmit and receive path of the

Communication direction (transmission and/or reception) of the channel can

**Table 8.3: CanIf\_PduModeType**

*Range:* CANIF\_TX\_RX\_NOTIFICATION – The requested Rx/Tx CAN L-PDU

— AUTOSAR CONFIDENTIAL —

CANIF\_NO\_NOTIFICATION 0x00 No transmit or receive event

**[SWS\_CANIF\_00523]** d The initialization data structure for a specific CanIf\_ConfigType shall include the definition of [CanIf](#page-12-1) public parameters

Note: The definition of [CanIf](#page-12-1) public parameters and the definition for each [L-PDU](#page-12-4)/[L-](#page-12-3)

*Range:* CANIF\_OFFLINE 0x00 = 0 Transmit and receive path of

*Description:* The PduMode of a channel defines its transmit or receive activity.

be controlled separately or together by upper layers.

and the definition for each [L-PDU](#page-12-4)/[L-SDU](#page-12-3). c*()*

[SDU](#page-12-3) are specified in [chapter](#page-149-0) [10.](#page-149-0)

<span id="page-75-0"></span>**8.2.2 CanIf\_PduModeType**

*Type:* Enumeration

<span id="page-75-1"></span>**8.2.3 CanIf\_NotifStatusType**

*Name:* CanIf\_NotifStatusType

*Description:* Return value of CAN L-PDU notification status.

**[SWS\_CANIF\_00201]** d

*Type:* Enumeration

*Name:* CanIf\_PduModeType

**[SWS\_CANIF\_00137]** d

c*()*

**Table 8.4: CanIf\_NotifStatusType**

<span id="page-76-3"></span>const CanIf\_ConfigType\* ConfigPtr

**Parameters (in):** ConfigPtr Pointer to configuration parameter set, used e.g. for

*Description:* This service Initializes internal and external interfaces of the CAN Inter-

**Table 8.5: CanIf\_Init**

c*[\(SRS\\_BSW\\_00405,](#page-27-3) [SRS\\_BSW\\_00101,](#page-25-2) [SRS\\_BSW\\_00358,](#page-27-4) [SRS\\_BSW\\_00414,](#page-27-5)*

**[SWS\_CANIF\_00085]** d The service [CanIf\\_Init\(\)](#page-76-3) shall initialize the global vari-

— AUTOSAR CONFIDENTIAL —

<span id="page-76-7"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

Note: All underlying CAN controllers and transceivers still remain not operational.

face for the further processing.

<span id="page-76-6"></span>Note: The service [CanIf\\_Init\(\)](#page-76-3) is called only by the [EcuM](#page-12-10).

ables and data structures of the [CanIf](#page-12-1) including flags and buffers. c*()*

post build parameters

c*()*

<span id="page-76-0"></span>**8.3 Function definitions**

*Service name:* CanIf\_Init

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*[SRS\\_Can\\_01021,](#page-28-8) [SRS\\_Can\\_01022\)](#page-28-9)*

*Service ID[hex]:* 0x01

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

<span id="page-76-2"></span>**8.3.2 CanIf\_DeInit**

77 of 212

<span id="page-76-5"></span>**[SWS\_CANIF\_91002]** d

*Service name:* CanIf\_DeInit

*Sync/Async:* Synchronous

*Service ID[hex]:* 0x02

*Syntax:* void CanIf\_DeInit( void )

*Syntax:* void CanIf\_Init(

)

<span id="page-76-1"></span>**8.3.1 CanIf\_Init**

<span id="page-76-4"></span>**[SWS\_CANIF\_00001]** d

*Reentrancy:* Non Reentrant

c*[\(SRS\\_Can\\_01168,](#page-29-4) [SRS\\_BSW\\_00336\)](#page-26-2)*

<span id="page-77-0"></span>**8.3.3 CanIf\_SetControllerMode**

*Service name:* CanIf\_SetControllerMode

)

*Reentrancy:* Reentrant (Not for the same controller)

the CAN controller mode.

<span id="page-77-1"></span>**[SWS\_CANIF\_00003]** d

*Service ID[hex]:* 0x03

**Parameters (inout):** None **Parameters (out):** None

c*[\(SRS\\_Can\\_01027\)](#page-28-10)*

78 of 212

signed by parameter ControllerId.

*Sync/Async:* Asynchronous

*Description:* De-initializes the CanIf module.

**Table 8.6: CanIf\_DeInit**

Note: General behavior and constraints on de-initialization functions are specified by *[SWS\_BSW\_00152]*, *[SWS\_BSW\_00072]*, *[SWS\_BSW\_00232]*, *[SWS\_BSW\_00233]*.

Caveat: Caller of the [CanIf\\_DeInit\(\)](#page-76-7) function has to be sure there are no on-going

Can\_ControllerStateType ControllerMode

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

tion. ControllerMode Requested mode transition

**Return value:** Std\_ReturnType E\_OK: Controller mode request has been accepted

*Description:* This service calls the corresponding CAN Driver service for changing of

**Table 8.7: CanIf\_SetControllerMode**

Note: The service [CanIf\\_SetControllerMode\(\)](#page-77-2) initiates a transition to the requested CAN controller mode ControllerMode of the CAN controller which is as-

— AUTOSAR CONFIDENTIAL —

accepted

<span id="page-77-2"></span>CAN controller, which is requested for mode transi-

E\_NOT\_OK: Controller mode request has not been

Document ID 012: AUTOSAR\_SWS\_CANInterface

transmissions/receptions, nor any pending transmission confirmations.

*Syntax:* Std\_ReturnType CanIf\_SetControllerMode( uint8 ControllerId,

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

**[SWS\_CANIF\_00308]** d The service [CanIf\\_SetControllerMode\(\)](#page-77-2) shall call Can\_SetControllerMode(Controller, Transition) for the requested CAN

<span id="page-78-1"></span>**[SWS\_CANIF\_00311]** d If parameter ControllerId of [CanIf\\_SetControllerMode\(\)](#page-77-2) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET module, when [CanIf\\_SetControllerMode\(\)](#page-77-2) is called. c

**[SWS\_CANIF\_00774]** d If parameter ControllerMode of [CanIf\\_SetControllerMode\(\)](#page-77-2) has an invalid value (not CAN\_CS\_STARTED, CAN\_CS\_SLEEP or CAN\_CS\_STOPPED), the CanIfshall report development error code CANIF\_E\_PARAM\_CTRLMODE to the Det\_ReportError service of the DET

Note: The ID of the CAN controller is published inside the configuration description of

Can\_ControllerStateType\* ControllerModePtr

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

**Parameters (out):** ControllerModePtr Pointer to a memory location, where the current

**Return value:** Std\_ReturnType E\_OK: Controller mode request has been accepted.

*Description:* This service calls the corresponding CAN Driver service for obtaining the

**Table 8.8: CanIf\_GetControllerMode**

<span id="page-78-2"></span>**[SWS\_CANIF\_00313]** d If parameter ControllerId of [CanIf\\_GetControllerMode\(\)](#page-78-5) has an invalid, the CanIf shall report development

— AUTOSAR CONFIDENTIAL —

current status of the CAN controller.

accepted.

ation mode.

<span id="page-78-5"></span>CAN controller, which is requested for current oper-

E\_NOT\_OK: Controller mode request has not been

Document ID 012: AUTOSAR\_SWS\_CANInterface

mode of the CAN controller will be stored.

module, when [CanIf\\_SetControllerMode\(\)](#page-77-2) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

controller. c*()*

the CanIf.

<span id="page-78-3"></span>*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

<span id="page-78-0"></span>**8.3.4 CanIf\_GetControllerMode**

*Service name:* CanIf\_GetControllerMode

)

*Syntax:* Std\_ReturnType CanIf\_GetControllerMode( uint8 ControllerId,

<span id="page-78-4"></span>**[SWS\_CANIF\_00229]** d

*Service ID[hex]:* 0x04

**Parameters (inout):** None

c*[\(SRS\\_Can\\_01028\)](#page-28-11)*

79 of 212

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerMode\(\)](#page-78-5) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

<span id="page-79-1"></span>**[SWS\_CANIF\_00656]** d If parameter ControllerModePtr of [CanIf\\_GetControllerMode\(\)](#page-78-5) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of

Note: The ID of the CAN controller module is published inside the configuration de-

the DET, when [CanIf\\_GetControllerMode\(\)](#page-78-5) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

*Syntax:* Std\_ReturnType CanIf\_GetControllerErrorState(

Can\_ErrorStateType\* ErrorStatePtr

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

**Parameters (out):** ErrorStatePtr Pointer to a memory location, where the error state

cepted. *Description:* This service calls the corresponding CAN Driver service for obtaining the

**Table 8.9: CanIf\_GetControllerErrorState**

<span id="page-79-2"></span>**[SWS\_CANIF\_00898]** d If parameter ControllerId of [CanIf\\_GetControllerErrorState\(\)](#page-79-5) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when

<span id="page-79-3"></span>**[SWS\_CANIF\_00899]** d If parameter ErrorStatePtr of [CanIf\\_GetControllerErrorState\(\)](#page-79-5) is a null pointer, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerErrorState\(\)](#page-79-5) is called. c

— AUTOSAR CONFIDENTIAL —

**Return value:** Std\_ReturnType E\_OK: Error state request has been accepted.

error state of the CAN controller.

[CanIf\\_GetControllerErrorState\(\)](#page-79-5) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

<span id="page-79-5"></span>CAN controller, which is requested for ErrorState.

E\_NOT\_OK: Error state request has not been ac-

Document ID 012: AUTOSAR\_SWS\_CANInterface

of the CAN controller will be stored.

uint8 ControllerId,

*Reentrancy:* Non Reentrant for the same ControllerId

scription of the CanIf.

<span id="page-79-4"></span>**[SWS\_CANIF\_91001]** d

*Service ID[hex]:* 0x4b

**Parameters (inout):** None

c*[\(SRS\\_Can\\_01169\)](#page-29-5)*

*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

80 of 212

*Sync/Async:* Synchronous

<span id="page-79-0"></span>**8.3.5 CanIf\_GetControllerErrorState**

*Service name:* CanIf\_GetControllerErrorState

)

<span id="page-80-0"></span>**8.3.6 CanIf\_Transmit**

<span id="page-80-1"></span>**[SWS\_CANIF\_00005]** d

*Service ID[hex]:* 0x49

**Parameters (inout):** None **Parameters (out):** None

c*[\(SRS\\_Can\\_01008\)](#page-28-12)*

or offline active. c*()*

structure where:

c*()*

81 of 212

<span id="page-80-5"></span>PduId.

*Service name:* CanIf\_Transmit

*Sync/Async:* Synchronous

)

*Description:* Requests transmission of a PDU.

[CanIf\\_TxConfirmation\(\)](#page-101-2) call

reduced according to [\[SWS\\_CANIF\\_00894\]](#page-81-2)

• id is set to the CAN ID associated with the TxPduId

<span id="page-80-2"></span>dle and Data Length (see [\[1,](#page-14-2) Specification of CAN Driver]).

• sdu is set to the pointer provided as PduInfoPtr->SduDataPtr

*Syntax:* Std\_ReturnType CanIf\_Transmit( PduIdType TxPduId,

<span id="page-80-3"></span>const PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. **Parameters (in):** TxPduId Identifier of the PDU to be transmitted

**Return value:** Std\_ReturnType E\_OK: Transmit request has been accepted.

PduInfoPtr Length of and pointer to the PDU data and pointer

E\_NOT\_OK: Transmit request has not been ac-

Document ID 012: AUTOSAR\_SWS\_CANInterface

to MetaData.

cepted.

**Table 8.10: CanIf\_Transmit**

Note: The corresponding [CAN Controller](#page-12-2) and [HTH](#page-12-17) have to be resolved by the Tx-

**[SWS\_CANIF\_00317]** d The service [CanIf\\_Transmit\(\)](#page-80-3) shall not accept a transmit request, if the controller mode referenced by ControllerId is different to CAN\_CS\_STARTED and the channel mode at least for the transmit path is not online

<span id="page-80-4"></span>**[SWS\_CANIF\_00318]** d [CanIf\\_Transmit\(\)](#page-80-3) shall call Can\_Write() with the hardware transmit handle corresponding to the provided TxPduId and a Can\_PduType

• swPduHandle is set to the CanTxPduId used in the corresponding

• length is set to the value provided as PduInfoPtr->SduLength, possibly

Note: PduInfoPtr is a pointer to a [L-SDU](#page-12-3) user memory, *CAN Identifier*, [L-SDU](#page-12-3) han-

— AUTOSAR CONFIDENTIAL —

**[SWS\_CANIF\_00243]** d [CanIf](#page-12-1) shall set the two most significant bits ('IDentifier Extension flag' (see [\[12,](#page-14-13) ISO11898 (CAN)]) and 'CAN FD flag') of the *CanId* (PduInfoPtr- >id) before [CanIf](#page-12-1) passes the predefined *CanId* to [CanDrv](#page-12-5) at call of Can\_Write() (see [\[1,](#page-14-2) Specification of CAN Driver], definition of Can\_IdType [SWS\_Can\_00416]). The *CanId* format type of each [CAN L-PDU](#page-12-4) can be configured by [CanIfTxPdu-](#page-169-1)

**[SWS\_CANIF\_00882]** d [CanIf\\_Transmit\(\)](#page-80-3) shall accept a NULL pointer as PduInfoPtr->SduDataPtr, if the PDU is configured for triggered transmission:

**[SWS\_CANIF\_00162]** d If the call of Can\_Write() returns E\_OK the transmit request

Note: If the call of Can\_Write() returns E\_NOT\_OK, then the transmit request service [CanIf\\_Transmit\(\)](#page-80-3) shall return E\_NOT\_OK. If the transmit request service [CanIf\\_Transmit\(\)](#page-80-3) returns E\_NOT\_OK, then the upper layer module is responsible

**[SWS\_CANIF\_00319]** d If parameter TxPduId of [CanIf\\_Transmit\(\)](#page-80-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_TXPDUID to the Det\_ReportError service of the DET, when [CanIf\\_Transmit\(\)](#page-80-3) is called.

<span id="page-81-1"></span>**[SWS\_CANIF\_00320]** d If parameter PduInfoPtr of [CanIf\\_Transmit\(\)](#page-80-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when [CanIf\\_Transmit\(\)](#page-80-3)

**[SWS\_CANIF\_00893]** d When [CanIf\\_Transmit\(\)](#page-80-3) is called with PduInfoPtr- >SduLength exceeding the maximum length of the PDU referenced by TxPduId:

[CanIf](#page-12-1) shall report runtime error code CANIF\_E\_DATA\_LENGTH\_MISMATCH to the

Note: Besides static configured transmissions there are dynamic transmissions, too. Therefore, the valid data length is always passed by PduInfoPtr->SduLength. Furthermore, even the frame type might change via [CanIf\\_SetDynamicTxId\(\)](#page-88-3). [\[SWS\\_CANIF\\_00893\]](#page-81-3) ensures that not matching transmit requests can be detected

**[SWS\_CANIF\_00894]** d When [CanIf\\_Transmit\(\)](#page-80-3) is called with PduInfoPtr- >SduLength exceeding the maximum length of the PDU referenced by TxPduId and CanIfTxPduTruncation is enabled, [CanIf](#page-12-1) shall transmit as much data as possible

**[SWS\_CANIF\_00900]** d When [CanIf\\_Transmit\(\)](#page-80-3) is called with PduInfoPtr- >SduLength exceeding the maximum length of the PDU referenced by TxPduId

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

• SduLength > 8 if the Can\_IdType indicates a classic CAN frame

• SduLength > 64 if the Can\_IdType indicates a CAN FD frame

Det\_ReportRuntimeError() service of the *DET*. c*()*

[CanIdType](#page-169-1), refer to [CanIfTxPduCanIdType](#page-169-1). c*[\(SRS\\_Can\\_01141\)](#page-29-1)*

CanIfTxPduTriggerTransmit = TRUE. c*()*

<span id="page-81-0"></span>to repeat the transmit request.

<span id="page-81-3"></span>is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

<span id="page-81-2"></span>via DET.

82 of 212

and discard the rest. c*()*

service [CanIf\\_Transmit\(\)](#page-80-3) shall return E\_OK. c*()*

and CanIfTxPduTruncation is disabled, [CanIf](#page-12-1) shall report the runtime error CANIF\_E\_TXPDU\_LENGTH\_EXCEEDED and return E\_NOT\_OK without further actions.

Note: During the call of [CanIf\\_Transmit\(\)](#page-80-3) the buffer of PduInfoPtr is controlled by [CanIf](#page-12-1) and this buffer should not be accessed for read/write from another call con-

text. After return of this call the ownership changes to the upper layer.

*Syntax:* Std\_ReturnType CanIf\_CancelTransmit( PduIdType TxPduId

layer communication module.

when [CanIf\\_CancelTransmit\(\)](#page-82-4) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

the AUTOSAR PduR to achieve bus agnostic behavior.

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. **Parameters (in):** TxPduId Identification of the PDU to be cancelled.

**Return value:** Std\_ReturnType E\_OK: Cancellation was executed successfully by

*Description:* Requests cancellation of an ongoing transmission of a PDU in a lower

**Table 8.11: CanIf\_CancelTransmit**

Note: The service [CanIf\\_CancelTransmit\(\)](#page-82-4) has no functionality and is called by

**[SWS\_CANIF\_00521]** d The service [CanIf\\_CancelTransmit\(\)](#page-82-4) shall be pre-compile time configurable On/Off by the configuration parameter CANIF\_PUBLIC\_CANCEL\_TRANSMIT\_SUPPORT (see *ECUC\_CanIf\_00614*). It shall be configured ON if PduRComCancelTransmitSupport is configured as ON. c*()*

<span id="page-82-2"></span>**[SWS\_CANIF\_00652]** d If parameter TxPduId of [CanIf\\_CancelTransmit\(\)](#page-82-4) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_TXPDUID to the Det\_ReportError service of the DET,

— AUTOSAR CONFIDENTIAL —

the destination module.

tination module.

E\_NOT\_OK: Cancellation was rejected by the des-

Document ID 012: AUTOSAR\_SWS\_CANInterface

c*()*

c*()*

<span id="page-82-0"></span>**8.3.7 CanIf\_CancelTransmit**

*Service name:* CanIf\_CancelTransmit

<span id="page-82-4"></span>)

**[SWS\_CANIF\_00520]** d

*Service ID[hex]:* 0x4a

**Parameters (inout):** None **Parameters (out):** None

<span id="page-82-1"></span>**8.3.8 CanIf\_ReadRxPduData**

<span id="page-82-3"></span>**[SWS\_CANIF\_00194]** d

83 of 212

*Sync/Async:* Synchronous

<span id="page-83-2"></span>ing CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller

PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this PDU.

Document ID 012: AUTOSAR\_SWS\_CANInterface

E\_NOT\_OK: No valid data has been received

*Service name:* CanIf\_ReadRxPduData

)

*Service ID[hex]:* 0x06

**Parameters (inout):** None

path online. c*()*

84 of 212

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

c*[\(SRS\\_Can\\_01125,](#page-28-13) [SRS\\_Can\\_01129\)](#page-28-14)*

*Syntax:* Std\_ReturnType CanIf\_ReadRxPduData( PduIdType CanIfRxSduId, PduInfoType\* CanIfRxInfoPtr

**Parameters (in):** CanIfRxSduId Receive L-SDU handle specifying the correspond-

device.

**Parameters (out):** CanIfRxInfoPtr Contains the length (SduLength) of the received

**Return value:** Std\_ReturnType E\_OK: Request for L-SDU data has been accepted

**Table 8.12: CanIf\_ReadRxPduData**

**[SWS\_CANIF\_00324]** d The function [CanIf\\_ReadRxPduData\(\)](#page-83-2) shall not accept a request and return E\_NOT\_OK, if the corresponding controller mode refrenced by ControllerId is different to CAN\_CS\_STARTED and the channel mode is in the receive

<span id="page-83-0"></span>**[SWS\_CANIF\_00325]** d If parameter CanIfRxSduId of [CanIf\\_ReadRxPduData\(\)](#page-83-2) has an invalid value, e.g. not configured to be stored within [CanIf](#page-12-1) via CANIF\_READRXPDU\_DATA (*ECUC\_CanIf\_00600*), [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_RXPDUID to the Det\_ReportError service of the

<span id="page-83-1"></span>**[SWS\_CANIF\_00326]** d If parameter CanIfRxInfoPtr of [CanIf\\_ReadRxPduData\(\)](#page-83-2) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when [CanIf\\_ReadRxPduData\(\)](#page-83-2) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

**[SWS\_CANIF\_00329]** d [CanIf\\_ReadRxPduData\(\)](#page-83-2) shall not be used for CanIfRxS-

Note: During the call of [CanIf\\_ReadRxPduData\(\)](#page-83-2) the buffer of CanIfRxInfoPtr is controlled by [CanIf](#page-12-1) and this buffer should not be accessed for read/write from another

**[SWS\_CANIF\_00330]** d Configuration of [CanIf\\_ReadRxPduData\(\)](#page-83-2): This API can be enabled or disabled at pre-compile time configuration by the configuration parameter

— AUTOSAR CONFIDENTIAL —

DET, when [CanIf\\_ReadRxPduData\(\)](#page-83-2) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

duId, which are defined to receive multiple CAN-Ids (range reception). c*()*

call context. After return of this call the ownership changes to the upper layer.

CANIF\_PUBLIC\_READRXPDU\_DATA\_API (*ECUC\_CanIf\_00607*). c*()*

*Description:* This service provides the Data Length and the received data of the requested CanIfRxSduId to the calling upper layer.

<span id="page-84-5"></span>This handle specifies the corresponding CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller device.

Current confirmation status of the corresponding

Document ID 012: AUTOSAR\_SWS\_CANInterface

CAN Tx L-PDU.

not) of a specific static or dynamic CAN Tx L-PDU, requested by the

*Description:* This service returns the confirmation status (confirmation occurred or

**Table 8.13: CanIf\_ReadTxNotifStatus**

Note: This function notifies the upper layer about any transmit confirmation event to

**[SWS\_CANIF\_00393]** d If configuration parameters CANIF\_PUBLIC\_READTXPDU\_NOTIFY\_STATUS\_API (*ECUC\_CanIf\_00609*) and CANIF\_TXPDU\_READ\_NOTIFYSTATUS (*ECUC\_CanIf\_00589*) for the transmitted [L-SDU](#page-12-3) are set to TRUE, and if [CanIf\\_ReadTxNotifStatus\(\)](#page-84-5) is called, the [CanIf](#page-12-1)

<span id="page-84-2"></span>**[SWS\_CANIF\_00331]** d If parameter CanIfTxSduId of [CanIf\\_ReadTxNotifStatus\(\)](#page-84-5) is out of range or if no status information was configured for this CAN Tx [L-SDU](#page-12-3), [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_TXPDUID to the Det\_ReportError service of the DET

**[SWS\_CANIF\_00335]** d Configuration of CanIf\_ReadTxNotifyStatus(): This API can be enabled or disabled at pre-compile time configuration globally by the parameter CANIF\_PUBLIC\_READTXPDU\_NOTIFY\_STATUS\_API (see *ECUC\_CanIf\_00609*). c*()*

— AUTOSAR CONFIDENTIAL —

<span id="page-84-0"></span>**8.3.9 CanIf\_ReadTxNotifStatus**

*Service name:* CanIf\_ReadTxNotifStatus

)

*Syntax:* CanIf\_NotifStatusType CanIf\_ReadTxNotifStatus(

PduIdType CanIfTxSduId

**Parameters (in):** CanIfTxSduId L-SDU handle to be transmitted.

<span id="page-84-3"></span>**[SWS\_CANIF\_00202]** d

*Service ID[hex]:* 0x07

**Parameters (inout):** None **Parameters (out):** None

c*[\(SRS\\_Can\\_01130\)](#page-28-15)*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Return value:** [CanIf\\_NotifStatus](#page-75-2)

<span id="page-84-6"></span>the corresponding requested [L-SDU](#page-12-3).

<span id="page-84-1"></span>**8.3.10 CanIf\_ReadRxNotifStatus**

<span id="page-84-4"></span>**[SWS\_CANIF\_00230]** d

85 of 212

[Type](#page-75-2)

CanIfTxSduId.

shall reset the notification status for the transmitted [L-SDU](#page-12-3). c*()*

when [CanIf\\_ReadTxNotifStatus\(\)](#page-84-5) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

<span id="page-85-4"></span>ing CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller

Current indication status of the corresponding CAN

<span id="page-85-2"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

*Service name:* CanIf\_ReadRxNotifStatus

)

*Service ID[hex]:* 0x08

**Parameters (inout):** None **Parameters (out):** None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Return value:** [CanIf\\_NotifStatus](#page-75-2)

c*[\(SRS\\_Can\\_01130,](#page-28-15) [SRS\\_Can\\_01131\)](#page-28-16)*

corresponding requested [L-SDU](#page-12-3).

status for the received [L-SDU](#page-12-3). c*()*

<span id="page-85-0"></span>**8.3.11 CanIf\_SetPduMode**

*Service name:* CanIf\_SetPduMode

<span id="page-85-3"></span>**[SWS\_CANIF\_00008]** d

86 of 212

[Type](#page-75-2)

*Syntax:* CanIf\_NotifStatusType CanIf\_ReadRxNotifStatus(

**Parameters (in):** CanIfRxSduId Receive L-SDU handle specifying the correspond-

device.

Rx L-PDU.

specific CAN Rx L-PDU, requested by the CanIfRxSduId.

*Description:* This service returns the indication status (indication occurred or not) of a

**Table 8.14: CanIf\_ReadRxNotifStatus**

Note: This function notifies the upper layer about any receive indication event to the

<span id="page-85-5"></span>**[SWS\_CANIF\_00394]** d If configuration parameters CANIF\_PUBLIC\_READRXPDU\_NOTIFY\_STATUS\_API (*ECUC\_CanIf\_00608*) and CANIF\_RXPDU\_READ\_NOTIFYSTATUS (*ECUC\_CanIf\_00595*) are set to TRUE, and if [CanIf\\_ReadRxNotifStatus\(\)](#page-85-4) is called, then [CanIf](#page-12-1) shall reset the notification

<span id="page-85-1"></span>**[SWS\_CANIF\_00336]** d If parameter CanIfRxSduId of [CanIf\\_ReadRxNotifStatus\(\)](#page-85-4) is out of range or if status for CanRxPduId was requested whereas CANIF\_READRXPDU\_DATA\_API is disabled or if no status information was configured for this CAN Rx [L-SDU](#page-12-3), [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_RXPDUID to the Det\_ReportError service of

the DET, when [CanIf\\_ReadRxNotifStatus\(\)](#page-85-4) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

fRxSduIds, which are defined to receive multiple CAN-Ids (range reception).

Note: The function [CanIf\\_ReadRxNotifStatus\(\)](#page-85-4) must not be used for CanI-

**[SWS\_CANIF\_00340]** d Configuration of [CanIf\\_ReadRxNotifStatus\(\)](#page-85-4): This API can be enabled or disabled at pre-compile time configuration globally by the parameter CANIF\_PUBLIC\_READRXPDU\_NOTIFY\_STATUS\_API (see *ECUC\_CanIf\_00608*). c*()*

— AUTOSAR CONFIDENTIAL —

PduIdType CanIfRxSduId

sponding CanIf ControllerId, which is assigned to a

E\_NOT\_OK: Request for mode transition has not

Document ID 012: AUTOSAR\_SWS\_CANInterface

physical CAN controller are addressed.

*Syntax:* Std\_ReturnType CanIf\_SetPduMode( uint8 ControllerId,

logical PDU channel.

)

*Service ID[hex]:* 0x09

**Parameters (inout):** None **Parameters (out):** None

c*()*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

DET module. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

is not in state CAN\_CS\_STARTED. c*()*

*Service name:* CanIf\_GetPduMode

)

*Syntax:* Std\_ReturnType CanIf\_GetPduMode( uint8 ControllerId,

<span id="page-86-3"></span>CanIf\_PduModeType\* PduModePtr

— AUTOSAR CONFIDENTIAL —

<span id="page-86-0"></span>**8.3.12 CanIf\_GetPduMode**

**[SWS\_CANIF\_00009]** d

*Service ID[hex]:* 0x0a

87 of 212

*Sync/Async:* Synchronous

CanIf\_PduModeType PduModeRequest

**Parameters (in):** ControllerId All PDUs of the own ECU connected to the corre-

PduModeRequest Requested PDU mode change

**Return value:** Std\_ReturnType E\_OK: Request for mode transition has been accepted.

*Description:* This service sets the requested mode at the L-PDUs of a predefined

**Table 8.15: CanIf\_SetPduMode**

Note: The channel parameter denoting the predefined logical PDU channel can be

**[SWS\_CANIF\_00341]** d If [CanIf\\_SetPduMode\(\)](#page-85-2) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the

<span id="page-86-2"></span>**[SWS\_CANIF\_00860]** d If [CanIf\\_SetPduMode\(\)](#page-85-2) is called with invalid PduModeRequest, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_PDU\_MODE

<span id="page-86-4"></span>**[SWS\_CANIF\_00874]** d The service [CanIf\\_SetPduMode\(\)](#page-85-2) shall not accept any request and shall return E\_NOT\_OK, if the controller mode referenced by ControllerId

to the Det\_ReportError service of the *DET* module. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

<span id="page-86-1"></span>derived from parameter ControllerId of function [CanIf\\_SetPduMode\(\)](#page-85-2).

been accepted.

sponding CanIf ControllerId, which is assigned to a

mode of the logical PDU channel will be stored.

E\_NOT\_OK: PDU mode request has not been ac-

physical CAN controller are addressed.

*Reentrancy:* Reentrant (Not for the same channel)

**Parameters (inout):** None

DET module. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

<span id="page-87-0"></span>**8.3.13 CanIf\_GetVersionInfo**

*Service name:* CanIf\_GetVersionInfo

)

*Syntax:* void CanIf\_GetVersionInfo(

module.

c*[\(SRS\\_BSW\\_00407,](#page-27-6) [SRS\\_BSW\\_00411\)](#page-27-7)*

<span id="page-87-3"></span>**[SWS\_CANIF\_00158]** d

*Service ID[hex]:* 0x0b

**Return value:** None

88 of 212

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** None **Parameters (inout):** None

c*()*

**Parameters (in):** ControllerId All PDUs of the own ECU connected to the corre-

**Parameters (out):** PduModePtr Pointer to a memory location, where the current

cepted

**Table 8.16: CanIf\_GetPduMode**

<span id="page-87-1"></span>**[SWS\_CANIF\_00346]** d If [CanIf\\_GetPduMode\(\)](#page-86-3) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the

<span id="page-87-2"></span>**[SWS\_CANIF\_00657]** d If [CanIf\\_GetPduMode\(\)](#page-86-3) is called with invalid PduModePtr, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the

Det\_ReportError service of the DET module. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

<span id="page-87-4"></span>Std\_VersionInfoType\* VersionInfo

**Parameters (out):** VersionInfo Pointer to where to store the version information of

*Description:* This service returns the version information of the called CAN Interface

**Table 8.17: CanIf\_GetVersionInfo**

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

this module.

**Return value:** Std\_ReturnType E\_OK: PDU mode request has been accepted

*Description:* This service reports the current mode of a requested PDU channel.

This handle specifies the corresponding CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller device.

shall be transmitted as FD or conventional CAN

Document ID 012: AUTOSAR\_SWS\_CANInterface

CanId Standard/Extended CAN ID of CAN L-SDU that

frame.

*Description:* This service reconfigures the corresponding CAN identifier of the re-

**Table 8.18: CanIf\_SetDynamicTxId**

<span id="page-88-1"></span>**[SWS\_CANIF\_00352]** d If parameter CanIfTxSduId of [CanIf\\_SetDynamicTxId\(\)](#page-88-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_TXPDUID to the Det\_ReportError service of the DET module, when [CanIf\\_SetDynamicTxId\(\)](#page-88-3) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

<span id="page-88-2"></span>**[SWS\_CANIF\_00353]** d If parameter CanId of [CanIf\\_SetDynamicTxId\(\)](#page-88-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CANID to the Det\_ReportError service of the DET module,

**[SWS\_CANIF\_00355]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_SetDynamicTxId\(\)](#page-88-3), then the function [CanIf\\_SetDynamicTxId\(\)](#page-88-3)

**[SWS\_CANIF\_00356]** d [CanIf\\_SetDynamicTxId\(\)](#page-88-3) shall not be interrupted by

**[SWS\_CANIF\_00357]** d Configuration of [CanIf\\_SetDynamicTxId\(\)](#page-88-3): This function shall be pre compile time configurable On/Off by the configuration parameter

— AUTOSAR CONFIDENTIAL —

CANIF\_PUBLIC\_SETDYNAMICTXID\_API (see *ECUC\_CanIf\_00610*). c*()*

<span id="page-88-0"></span>**8.3.14 CanIf\_SetDynamicTxId**

*Service name:* CanIf\_SetDynamicTxId

)

*Syntax:* void CanIf\_SetDynamicTxId(

<span id="page-88-3"></span>PduIdType CanIfTxSduId,

**Parameters (in):** CanIfTxSduId L-SDU handle to be transmitted.

Can\_IdType CanId

quested CAN L-PDU.

when [CanIf\\_SetDynamicTxId\(\)](#page-88-3) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

shall not execute a reconfiguration of Tx CanId. c*()*

[CanIf\\_Transmit\(\)](#page-80-3), if the same [L-SDU](#page-12-3) ID is handled. c*()*

<span id="page-88-4"></span>**[SWS\_CANIF\_00189]** d

*Service ID[hex]:* 0x0c

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

89 of 212

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

to a CAN transceiver, which is requested for mode

E\_NOT\_OK: Transceiver mode request has not

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-89-0"></span>**8.3.15 CanIf\_SetTrcvMode**

*Service name:* CanIf\_SetTrcvMode

)

*Syntax:* Std\_ReturnType CanIf\_SetTrcvMode( uint8 TransceiverId,

<span id="page-89-1"></span>CanTrcv\_TrcvModeType TransceiverMode

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId, which is assigned

**Return value:** Std\_ReturnType E\_OK: Transceiver mode request has been accepted.

*Description:* This service changes the operation mode of the tansceiver TransceiverId,

**Table 8.19: CanIf\_SetTrcvMode**

Note: For more details, please refer to the [\[2,](#page-14-3) Specification of CAN Transceiver Driver].

**[SWS\_CANIF\_00358]** d The function [CanIf\\_SetTrcvMode\(\)](#page-89-1) shall call the function CanTrcv\_SetOpMode(Transceiver, OpMode) on the corresponding requested

• Transceiver: uint8 (Transceiver to which function call has to be applied)

<span id="page-89-3"></span>**[SWS\_CANIF\_00538]** d If parameter TransceiverId of [CanIf\\_SetTrcvMode\(\)](#page-89-1) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET, when

Note: The mode of a transceiver can only be changed to CANTRCV\_TRCVMODE\_STANDBY, when the former mode of the transceiver has been CANTRCV\_TRCVMODE\_NORMAL (see [\[2\]](#page-14-3)). But this is not checked by the CanIf.

— AUTOSAR CONFIDENTIAL —

Note: The parameters of the service CanTrcv\_SetOpMode() are of type:

• OpMode: CanTrcv\_TrcvModeType(desired operation mode)

transition TransceiverMode Requested mode transition

been accepted.

via calling the corresponding CAN Transceiver Driver service.

<span id="page-89-2"></span>**[SWS\_CANIF\_00287]** d

*Service ID[hex]:* 0x0d

**Parameters (inout):** None **Parameters (out):** None

c*()*

90 of 212

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

CAN Transceiver Driver module. c*()*

(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver])

[CanIf\\_SetTrcvMode\(\)](#page-89-1) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

Note: The mode of a transceiver can only be changed to CANTRCV\_TRCVMODE\_SLEEP, when the former mode of the transceiver has been

**[SWS\_CANIF\_00648]** d If parameter TransceiverMode of [CanIf\\_SetTrcvMode\(\)](#page-89-1) has an invalid value (not CANTRCV\_TRCVMODE\_STANDBY, CANTRCV\_TRCVMODE\_SLEEP or CANTRCV\_TRCVMODE\_NORMAL), the CanIf shall report development error code CANIF\_E\_PARAM\_TRCVMODE to the Det\_ReportError service of the DET module, when [CanIf\\_SetTrcvMode\(\)](#page-89-1) is called. c

Note: The function [CanIf\\_SetTrcvMode\(\)](#page-89-1) should be applicable to all CAN transceivers with all values of TransceiverMode independent, if the transceiver hardware supports these modes or not. This is to ease up the view of the CanIf to the

**[SWS\_CANIF\_00362]** d Configuration of [CanIf\\_SetTrcvMode\(\)](#page-89-1): The number of supported transceiver types for each network is set up in the configuration phase (see CanInterfaceTransceiverConfiguration *ECUC\_CanIf\_00587* and CanInterface-TransceiverDriverConfiguration *ECUC\_CanIf\_00273*). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class

<span id="page-90-2"></span>CanTrcv\_TrcvModeType\* TransceiverModePtr

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId, which is assigned

**Parameters (out):** TransceiverModePtr Requested mode of requested network the

**Return value:** Std\_ReturnType E\_OK: Transceiver mode request has been accepted.

*Description:* This function invokes CanTrcv\_GetOpMode and updates the parameter

**Table 8.20: CanIf\_GetTrcvMode**

— AUTOSAR CONFIDENTIAL —

operation mode.

been accepted.

TransceiverModePtr with the value OpMode provided by CanTrcv.

Transceiver is connected to.

to a CAN transceiver, which is requested for current

E\_NOT\_OK: Transceiver mode request has not

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-90-1"></span>CANTRCV\_TRCVMODE\_STANDBY (see [\[2\]](#page-14-3)). But this is not checked by the CanIf.

*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

assigned physical CAN channel.

the API shall return with E\_NOT\_OK. c*()*

*Service name:* CanIf\_GetTrcvMode

)

*Syntax:* Std\_ReturnType CanIf\_GetTrcvMode( uint8 TransceiverId,

<span id="page-90-0"></span>**8.3.16 CanIf\_GetTrcvMode**

**[SWS\_CANIF\_00288]** d

*Service ID[hex]:* 0x0e

**Parameters (inout):** None

91 of 212

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Note: For more details, please refer to the [\[2,](#page-14-3) Specification of CAN Transceiver Driver].

**[SWS\_CANIF\_00363]** d The function [CanIf\\_GetTrcvMode\(\)](#page-90-2) shall call the function CanTrcv\_GetOpMode(Transceiver, OpMode) on the corresponding requested

Note: The parameters of the function CanTrcv\_GetOpMode are of type:

• OpMode: CanTrcv\_TrcvModeType (desired operation mode)

ule, when [CanIf\\_GetTrcvMode\(\)](#page-90-2) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

• Transceiver: uint8 (Transceiver to which API call has to be applied)

<span id="page-91-1"></span>**[SWS\_CANIF\_00364]** d If parameter TransceiverId of [CanIf\\_GetTrcvMode\(\)](#page-90-2) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET mod-

<span id="page-91-2"></span>**[SWS\_CANIF\_00650]** d If parameter TransceiverModePtr of [CanIf\\_GetTrcvMode\(\)](#page-90-2) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when [CanIf\\_GetTrcvMode\(\)](#page-90-2) was called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

**[SWS\_CANIF\_00367]** d Configuration of [CanIf\\_GetTrcvMode\(\)](#page-90-2): The number of supported transceiver types for each network is set up in the configuration phase (see CanInterfaceTransceiverConfiguration *ECUC\_CanIf\_00587* and CanInterface-TransceiverDriverConfiguration *ECUC\_CanIf\_00273*). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class

CanTrcv\_TrcvWakeupReasonType\* TrcvWuReasonPtr

<span id="page-91-3"></span>to a CAN transceiver, which is requested for wake

Document ID 012: AUTOSAR\_SWS\_CANInterface

wake up reason shall be returned

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId, which is assigned

**Parameters (out):** TrcvWuReasonPtr provided pointer to where the requested transceiver

— AUTOSAR CONFIDENTIAL —

up reason.

c*()*

CAN Transceiver Driver module. c*()*

(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver])

the API shall return with E\_NOT\_OK. c*()*

<span id="page-91-0"></span>**8.3.17 CanIf\_GetTrcvWakeupReason**

*Service name:* CanIf\_GetTrcvWakeupReason

)

*Syntax:* Std\_ReturnType CanIf\_GetTrcvWakeupReason( uint8 TransceiverId,

**[SWS\_CANIF\_00289]** d

*Service ID[hex]:* 0x0f

**Parameters (inout):** None

92 of 212

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

E\_NOT\_OK: Transceiver wake up reason request

**Return value:** Std\_ReturnType E\_OK: Transceiver wake up reason request has

*Description:* This service returns the reason for the wake up of the transceiver

**Table 8.21: CanIf\_GetTrcvWakeupReason**

Note: The ability to detect and differentiate the possible wake up reasons depends strongly on the CAN transceiver hardware. For more details, please refer to the [\[2,](#page-14-3)

**[SWS\_CANIF\_00368]** d The function [CanIf\\_GetTrcvWakeupReason\(\)](#page-91-3) shall call CanTrcv\_GetBusWuReason(Transceiver, Reason) on the corresponding re-

Note: The parameters of the function CanTrcv\_GetBusWuReason() are of type:

• Transceiver: uint8 (Transceiver to which API call has to be applied)

**[SWS\_CANIF\_00537]** d If parameter TransceiverId of [CanIf\\_GetTrcvWakeupReason\(\)](#page-91-3) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when [CanIf\\_GetTrcvWakeupReason\(\)](#page-91-3) is called. c

**[SWS\_CANIF\_00649]** d If parameter TrcvWuReasonPtr of [CanIf\\_GetTrcvWakeupReason\(\)](#page-91-3) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when [CanIf\\_GetTrcvWakeupReason\(\)](#page-91-3) is called. c

Note: Please be aware, that if more than one network is available, each network may report a different wake-up reason. E.g. if an ECU uses CAN, a wake-up by CAN may occur and the incoming data may cause an internal wake-up for another CAN network.

The service [CanIf\\_GetTrcvWakeupReason\(\)](#page-91-3) has a "per network" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver controls the power supply and the other is just powered or unpowered. Then one may be able to return CANIF\_TRCV\_WU\_POWER\_ON, whereas the other may state e.g. CANIF\_TRCV\_WU\_RESET. It is up to the calling module to decide,

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

vice.

Specification of CAN Transceiver Driver].

• Reason: CanTrcv\_TrcvWakeupReasonType

<span id="page-92-0"></span>(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver])

quested [CanTrcv](#page-12-14). c*()*

<span id="page-92-1"></span>*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

93 of 212

how to handle the wake-up information.

c*()*

been accepted.

has not been accepted.

TransceiverId, via calling the corresponding CAN Transceiver Driver ser-

**[SWS\_CANIF\_00371]** d Configuration of [CanIf\\_GetTrcvWakeupReason\(\)](#page-91-3): The number of supported transceiver types for each network is set up in the configuration phase (see CanInterfaceTransceiverConfiguration *ECUC\_CanIf\_00587* and CanInterfaceTransceiverDriverConfiguration *ECUC\_CanIf\_00273*). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB

CanTrcv\_TrcvWakeupModeType TrcvWakeupMode

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId, which is assigned

**Return value:** Std\_ReturnType E\_OK: Will be returned, if the wake up notifications

**Table 8.22: CanIf\_SetTrcvWakeupMode**

Note: For more details, please refer to [\[2,](#page-14-3) Specification of CAN Transceiver Driver].

Info: The parameters of the function CanTrcv\_SetWakeupMode() are of type:

• Transceiver: uint8 (Transceiver to which API call has to be applied)

— AUTOSAR CONFIDENTIAL —

**[SWS\_CANIF\_00372]** d The function [CanIf\\_SetTrcvWakeupMode\(\)](#page-93-1) shall call CanTrcv\_SetWakeupMode(Transceiver, TrcvWakeupMode) on the corre-

• TrcvWakeupMode: CanTrcv\_TrcvWakeupModeType (see [\[2,](#page-14-3) Specification of

been changed.

<span id="page-93-1"></span>to a CAN transceiver, which is requested for wake

state has been changed to the requested mode. E\_NOT\_OK: Will be returned, if the wake up notifications state change has failed or the parameter is out of the allowed range. The previous state has not

Document ID 012: AUTOSAR\_SWS\_CANInterface

up notification mode transition. TrcvWakeupMode Requested transceiver wake up notification mode

class the API shall return with E\_NOT\_OK. c*()*

*Service name:* CanIf\_SetTrcvWakeupMode

)

*Syntax:* Std\_ReturnType CanIf\_SetTrcvWakeupMode( uint8 TransceiverId,

*Description:* This function shall call CanTrcv\_SetTrcvWakeupMode.

<span id="page-93-0"></span>**8.3.18 CanIf\_SetTrcvWakeupMode**

**[SWS\_CANIF\_00290]** d

*Service ID[hex]:* 0x10

**Parameters (inout):** None **Parameters (out):** None

sponding requested [CanTrcv](#page-12-14). c*()*

CAN Transceiver Driver])

(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver])

c*()*

94 of 212

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Note: The following three paragraphs are already described in the Specification of CanTrcv (see [\[2\]](#page-14-3)). They describe the behavior of a [CanTrcv](#page-12-14) in the respective

If the [CanTrcv](#page-12-14) has a stored wake-up event pending for the addressed Can-Network, the notification is executed within or immediately after the function

No notifications for wake-up events for the addressed CanNetwork are passed through the [CanTrcv](#page-12-14). The transceiver device and the underlying communication driver has to buffer detected wake-up events and raise the event(s), when the wake-up noti-

If notification of wake-up events is disabled (see description of mode CANIF\_TRCV\_WU\_DISABLE), detected wake-up events are buffered. Calling [CanIf\\_SetTrcvWakeupMode\(\)](#page-93-1) with parameter CANIF\_TRCV\_WU\_CLEAR clears these bufferd events. Clearing of wake-up events has to be used, when the wake-up notification is disabled to clear all stored wake-up events under control of the higher

**[SWS\_CANIF\_00535]** d If parameter TransceiverId of [CanIf\\_SetTrcvWakeupMode\(\)](#page-93-1) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when [CanIf\\_SetTrcvWakeupMode\(\)](#page-93-1) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

<span id="page-94-2"></span>**[SWS\_CANIF\_00536]** d If parameter TrcvWakeupMode of [CanIf\\_SetTrcvWakeupMode\(\)](#page-93-1) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCVWAKEUPMODE to the Det\_ReportError service of the DET module, when [CanIf\\_SetTrcvWakeupMode\(\)](#page-93-1) is called. c

**[SWS\_CANIF\_00373]** d Configuration of [CanIf\\_SetTrcvWakeupMode\(\)](#page-93-1): The number of supported transceiver types for each network is set up in the configuration phase (see CanInterfaceTransceiverConfiguration *ECUC\_CanIf\_00587* and CanInterfaceTransceiverDriverConfiguration *ECUC\_CanIf\_00273*). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB

EcuM\_WakeupSourceType WakeupSource

— AUTOSAR CONFIDENTIAL —

<span id="page-94-3"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

transceiver wake-up mode, which is requested in parameter TrcvWakeupMode.

CanTrcv\_SetTrcvWakeupMode() (depending on the implementation).

CANIF\_TRCV\_WU\_ENABLE:

CANIF\_TRCV\_WU\_DISABLE:

fication is enabled again.

CANIF\_TRCV\_WU\_CLEAR:

<span id="page-94-1"></span>layers of the [CanTrcv](#page-12-14).

*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

class the API shall return with E\_NOT\_OK. c*()*

*Service name:* CanIf\_CheckWakeup

)

*Syntax:* Std\_ReturnType CanIf\_CheckWakeup(

<span id="page-94-0"></span>**8.3.19 CanIf\_CheckWakeup**

**[SWS\_CANIF\_00219]** d

*Service ID[hex]:* 0x11

**Parameters (inout):** None **Parameters (out):** None

c*()*

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

Note: *Integration Code* calls this function

<span id="page-95-2"></span>mode) or on task level (polling mode).

[CanIf\\_CheckWakeup\(\)](#page-94-3) only, if

<span id="page-95-0"></span>**8.3.20 CanIf\_CheckValidation**

*Service name:* CanIf\_CheckValidation

**[SWS\_CANIF\_00178]** d

figuration.

c*()*

96 of 212

**Parameters (in):** WakeupSource Source device, which initiated the wake up event:

**Return value:** Std\_ReturnType E\_OK: Will be returned, if the check wake up re-

*Description:* This service checks, whether an underlying CAN driver or a CAN transceiver driver already signals a wakeup event.

**Table 8.23: CanIf\_CheckWakeup**

<span id="page-95-1"></span>**[SWS\_CANIF\_00398]** d If parameter WakeupSource of [CanIf\\_CheckWakeup\(\)](#page-94-3) has an invalid value, CanIf shall report development error code CANIF\_E\_PARAM\_WAKEUPSOURCE to the Det\_ReportError service of the

Note: The call context of [CanIf\\_CheckWakeup\(\)](#page-94-3) is either on interrupt level (interrupt

**[SWS\_CANIF\_00180]** d [CanIf](#page-12-1) shall provide wake-up service

• underlying [CAN Controller](#page-12-2) provides *wake-up support* and wake-up is enabled by the parameter [CanIfCtrlWakeupSupport](#page-194-0) and by [CanDrv](#page-12-5) configuration.

• and/or underlying [CAN Transceiver](#page-12-14) provides *wake-up support* and wake-up is enabled by the parameter [CanIfTrcvWakeupSupport](#page-199-0) and by [CanTrcv](#page-12-14) con-

**[SWS\_CANIF\_00892]** d Configuration of [CanIf\\_CheckWakeup\(\)](#page-94-3): If no wake-up shall be used, this API can be omitted by disabling of [CanIfWakeupSupport](#page-162-0). c*()*

— AUTOSAR CONFIDENTIAL —

<span id="page-95-3"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

DET, when [CanIf\\_CheckWakeup\(\)](#page-94-3) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

• and configuration parameter [CanIfWakeupSupport](#page-162-0) is enabled.

CAN controller or CAN transceiver

E\_NOT\_OK: Will be returned, if the check wake up

quest has been accepted

request has not been accepted

which has to be validated: CAN controller or CAN

E\_NOT\_OK: Will be returned, if the check validation

<span id="page-96-2"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

*Syntax:* Std\_ReturnType CanIf\_CheckValidation(

)

<span id="page-96-1"></span>Note: *Integration Code* calls this function

(interrupt mode) or on task level (polling mode).

sponding mode indications must have been called.

*Service ID[hex]:* 0x12

**Parameters (inout):** None **Parameters (out):** None

*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

(see *ECUC\_CanIf\_00611*). c*()*

**[SWS\_CANIF\_00734]** d

97 of 212

<span id="page-96-0"></span>**8.3.21 CanIf\_GetTxConfirmationState**

*Service name:* CanIf\_GetTxConfirmationState

)

uint8 ControllerId

c*()*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

EcuM\_WakeupSourceType WakeupSource

**Parameters (in):** WakeupSource Source device which initiated the wake-up event and

**Return value:** Std\_ReturnType E\_OK: Will be returned, if the check validation re-

**Table 8.24: CanIf\_CheckValidation**

**[SWS\_CANIF\_00404]** d If parameter WakeupSource of [CanIf\\_CheckValidation\(\)](#page-95-3) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_WAKEUPSOURCE to the Det\_ReportError service of the DET module, when [CanIf\\_CheckValidation\(\)](#page-95-3) is called. c

Note: The call context of [CanIf\\_CheckValidation\(\)](#page-95-3) is either on interrupt level

Caveat: The corresponding CAN controller and transceiver must be switched on via CanTrcv\_SetOpMode(Transceiver, CANTRCV\_TRCVMODE\_NORMAL) and Can\_SetControllerMode(Controller, CAN\_CS\_STARTED) and the corre-

**[SWS\_CANIF\_00408]** d Configuration of [CanIf\\_CheckValidation\(\)](#page-95-3): If no validation is needed, this API can be omitted by disabling of CANIF\_PUBLIC\_WAKEUP\_CHECK\_VALIDATION\_SUPPORT

*Syntax:* CanIf\_NotifStatusType CanIf\_GetTxConfirmationState(

— AUTOSAR CONFIDENTIAL —

*Description:* This service is performed to validate a previous wakeup event.

transceiver

quest has been accepted.

request has not been accepted.

Combined TX confirmation status for all TX PDUs of

*Service ID[hex]:* 0x19

**Parameters (inout):** None **Parameters (out):** None

c*()*

(polling mode).

[firmPollingSupport](#page-159-1). c*()*

**[SWS\_CANIF\_00760]** d

*Service ID[hex]:* 0x1e

**Parameters (inout):** None **Parameters (out):** None

98 of 212

*Sync/Async:* Asynchronous

<span id="page-97-0"></span>**8.3.22 CanIf\_ClearTrcvWufFlag**

*Service name:* CanIf\_ClearTrcvWufFlag

)

*Syntax:* Std\_ReturnType CanIf\_ClearTrcvWufFlag( uint8 TransceiverId

**Return value:** Std\_ReturnType E\_OK: Request has been accepted

*Reentrancy:* Reentrant for different CAN transceivers

transceiver.

*Sync/Async:* Synchronous

**Return value:** [CanIf\\_NotifStatus](#page-75-2)

[Type](#page-75-2)

[CanIf\\_GetTxConfirmationState\(\)](#page-96-2) is called. c*()*

*Reentrancy:* Reentrant (Not for the same controller)

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

*Description:* This service reports, if any TX confirmation has been done for the whole CAN controller since the last CAN controller start.

**Table 8.25: CanIf\_GetTxConfirmationState**

**[SWS\_CANIF\_00736]** d If parameter ControllerId of [CanIf\\_GetTxConfirmationState\(\)](#page-96-2) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET module, when

Note: The call context of [CanIf\\_GetTxConfirmationState\(\)](#page-96-2) is on task level

**[SWS\_CANIF\_00738]** d Configuration of [CanIf\\_GetTxConfirmationState\(\)](#page-96-2): If BusOff Recovery of CanSm doesn't need the status of the Tx confirmations (see [\[SWS\\_CANIF\\_00740\]](#page-48-1)), this API can be omitted by disabling of [CanIfPublicTxCon-](#page-159-1)

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to

*Description:* Requests the CanIf module to clear the WUF flag of the designated CAN

**Table 8.26: CanIf\_ClearTrcvWufFlag**

— AUTOSAR CONFIDENTIAL —

<span id="page-97-1"></span>the designated CAN transceiver.

E\_NOT\_OK: Request has not been accepted

Document ID 012: AUTOSAR\_SWS\_CANInterface

CAN controller

the CAN controller

**[SWS\_CANIF\_00766]** d Within [CanIf\\_ClearTrcvWufFlag\(\)](#page-97-1) the function

**[SWS\_CANIF\_00769]** d If parameter TransceiverId of [CanIf\\_ClearTrcvWufFlag\(\)](#page-97-1) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service

**[SWS\_CANIF\_00771]** d Configuration of [CanIf\\_ClearTrcvWufFlag\(\)](#page-97-1): Whether the CanIf supports this function shall be pre compile time configurable On/Off by the configuration parameter CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*). c

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to

*Description:* Requests the CanIf module to check the Wake flag of the designated

**Table 8.27: CanIf\_CheckTrcvWakeFlag**

**[SWS\_CANIF\_00765]** d Within [CanIf\\_CheckTrcvWakeFlag\(\)](#page-98-1) the function

**[SWS\_CANIF\_00770]** d If parameter TransceiverId of [CanIf\\_CheckTrcvWakeFlag\(\)](#page-98-1) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service

**[SWS\_CANIF\_00813]** d Configuration of [CanIf\\_CheckTrcvWakeFlag\(\)](#page-98-1): Whether the CanIf supports this function shall be pre compile time configurable On/Off by the configuration parameter CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*). c

— AUTOSAR CONFIDENTIAL —

<span id="page-98-1"></span>the designated CAN transceiver.

E\_NOT\_OK: Request has not been accepted

Document ID 012: AUTOSAR\_SWS\_CANInterface

of the DET module, when [CanIf\\_ClearTrcvWufFlag\(\)](#page-97-1) is caled. c*()*

*Syntax:* Std\_ReturnType CanIf\_CheckTrcvWakeFlag( uint8 TransceiverId

**Return value:** Std\_ReturnType E\_OK: Request has been accepted

of the DET module, when [CanIf\\_CheckTrcvWakeFlag\(\)](#page-98-1) is caled. c*()*

*Reentrancy:* Reentrant for different CAN transceivers

CAN transceiver.

CanTrcv\_CheckWakeFlag() shall be called. c*()*

CanTrcv\_ClearTrcvWufFlag() shall be called. c*()*

<span id="page-98-0"></span>**8.3.23 CanIf\_CheckTrcvWakeFlag**

*Service name:* CanIf\_CheckTrcvWakeFlag

)

**[SWS\_CANIF\_00761]** d

*Service ID[hex]:* 0x1f

**Parameters (inout):** None **Parameters (out):** None

*Sync/Async:* Asynchronous

c*()*

*()*

c*()*

*()*

<span id="page-99-0"></span>**8.3.24 CanIf\_SetBaudrate**

*Service ID[hex]:* 0x27

**Parameters (inout):** None **Parameters (out):** None

[CAN Controller](#page-12-2). c*()*

DET module. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

(see *ECUC\_CanIf\_00838*). c*()*

**[SWS\_CANIF\_00861]** d

100 of 212

<span id="page-99-1"></span>**8.3.25 CanIf\_SetIcomConfiguration**

c*()*

*Sync/Async:* Synchronous

*Service name:* CanIf\_SetBaudrate

<span id="page-99-3"></span>)

trollerId.

have to reset.

*Syntax:* Std\_ReturnType CanIf\_SetBaudrate( uint8 ControllerId, uint16 BaudRateConfigID

*Reentrancy:* Reentrant for different ControllerIds. Non reentrant for the same Con-

**Parameters (in):** ControllerId Abstract CanIf ControllerId which is assigned to a

**Return value:** Std\_ReturnType E\_OK: Service request accepted, setting of (new)

*Description:* This service shall set the baud rate configuration of the CAN controller.

**Table 8.28: CanIf\_SetBaudrate**

**[SWS\_CANIF\_00868]** d The service [CanIf\\_SetBaudrate\(\)](#page-99-3) shall call Can\_SetBaudrate(Controller, BaudRateConfigID) for the requested

<span id="page-99-2"></span>**[SWS\_CANIF\_00869]** d If [CanIf\\_SetBaudrate\(\)](#page-99-3) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the

Note: The parameter BaudRateConfigID of [CanIf\\_SetBaudrate\(\)](#page-99-3) is not

**[SWS\_CANIF\_00871]** d If [CanIf](#page-12-1) supports changing baud rate and thus [CanIf\\_SetBaudrate\(\)](#page-99-3), shall be configurable via CANIF\_SET\_BAUDRATE\_API

— AUTOSAR CONFIDENTIAL —

Note: The call context of [CanIf\\_SetBaudrate\(\)](#page-99-3) is on task level (polling mode).

checked by [CanIf](#page-12-1). This has to be done by responsible [CanDrv](#page-12-5).

baud rate started

Depending on necessary baud rate modifications the controller might

CAN controller, whose baud rate shall be set.

E\_NOT\_OK: Service request not accepted

Document ID 012: AUTOSAR\_SWS\_CANInterface

BaudRateConfigID references a baud rate configuration by ID (see CanControllerBaudRateConfigID)

**[SWS\_CANIF\_00867]** d

*Service name:* CanIf\_SetIcomConfiguration

)

*Service ID[hex]:* 0x25

**Parameters (inout):** None **Parameters (out):** None

c*()*

[Driver](#page-12-5).

*Sync/Async:* Asynchronous

DET module. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

<span id="page-100-0"></span>**8.4 Callback notifications**

<span id="page-100-1"></span>**8.4.1 CanIf\_TriggerTransmit**

*Service name:* CanIf\_TriggerTransmit

**[SWS\_CANIF\_00883]** d

101 of 212

*Syntax:* Std\_ReturnType CanIf\_SetIcomConfiguration(

IcomConfigIdType ConfigurationId

**Parameters (in):** ControllerId Abstracted CanIf Controller Id which is assigned to

ConfigurationId Requested Configuration

*Description:* This service shall change the Icom Configuration of a CAN controller to

**Table 8.29: CanIf\_SetIcomConfiguration**

Note: The interface [CanIf\\_SetIcomConfiguration\(\)](#page-100-4) is called by [CanSm](#page-12-9) to activate *Pretended Networking* and load the requested *ICOM* configuration via [CAN](#page-12-5)

**[SWS\_CANIF\_00838]** d The service [CanIf\\_SetIcomConfiguration\(\)](#page-100-4) shall call Can\_SetIcomConfiguration(Controller, ConfigurationId) for the re-

<span id="page-100-2"></span>**[SWS\_CANIF\_00872]** d If [CanIf\\_SetIcomConfiguration\(\)](#page-100-4) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the

**[SWS\_CANIF\_00875]** d CanIf\_SetIcomConfiguration() shall be pre compile time configurable ON/OFF by the configuration parameter

— AUTOSAR CONFIDENTIAL —

<span id="page-100-3"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-100-4"></span>a CAN controller.

E\_NOT\_OK: Request denied

uint8 ControllerId,

**Return value:** Std\_ReturnType E\_OK: Request accepted

the requested one.

quested [CanDrv](#page-12-5) to set the requested *ICOM configuration*. c*()*

CANIF\_PUBLIC\_ICOM\_SUPPORT (see *ECUC\_CanIf\_00839*). c*()*

This is a list of functions provided for other modules.

*Reentrancy:* Reentrant only for different controller Ids

the SDU data shall be copied, and the available

On return, the service will indicate the length of the

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL

Document ID 012: AUTOSAR\_SWS\_CANInterface

*Syntax:* Std\_ReturnType CanIf\_TriggerTransmit( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

**Parameters (in):** TxPduId ID of the SDU that is requested to be transmitted. **Parameters (inout):** PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where

**Return value:** Std\_ReturnType E\_OK: SDU has been copied and SduLength indi-

*Description:* Within this API, the upper layer module (called module) shall check

**Table 8.30: CanIf\_TriggerTransmit**

**[SWS\_CANIF\_00884]** d [CanIf](#page-12-1) shall only provide the API function [CanIf\\_TriggerTransmit\(\)](#page-100-3) if TriggerTransmit support is enabled ([CanIfTrig-](#page-161-0)

**[SWS\_CANIF\_00885]** d The function [CanIf\\_TriggerTransmit\(\)](#page-100-3) shall call the corresponding [<User\\_TriggerTransmit>\(\)](#page-113-2) function, passing the translated TxPduId and the pointer to the PduInfo structure (PduInfoPtr). Upon return, [CanIf\\_TriggerTransmit\(\)](#page-100-3) shall return the return value of its

— AUTOSAR CONFIDENTIAL —

buffer size in SduLengh.

copied SDU data in SduLength.

cates the number of copied bytes.

pointer or point to invalid data.

whether the available data fits into the buffer size reported by PduInfoPtr- >SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing

)

PduInfoPtr.

[gerTransmitSupport](#page-161-0) = TRUE). c*()*

[<User\\_TriggerTransmit>\(\)](#page-113-2). c*()*

*Service name:* CanIf\_TxConfirmation

)

*Syntax:* void CanIf\_TxConfirmation(

<span id="page-101-2"></span>PduIdType CanTxPduId

<span id="page-101-0"></span>**8.4.2 CanIf\_TxConfirmation**

<span id="page-101-1"></span>**[SWS\_CANIF\_00007]** d

*Service ID[hex]:* 0x13

102 of 212

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service ID[hex]:* 0x41

**Parameters (out):** None

c*()*

*Sync/Async:* Synchronous

This ID specifies the corresponding CAN L-PDU ID and implicitly the CAN Driver instance as well as the

corresponding CAN controller device.

**Parameters (in):** CanTxPduId L-PDU handle of CAN L-PDU successfully transmitted.

*Description:* This service confirms a previously successfully processed transmission

**Table 8.31: CanIf\_TxConfirmation**

Note: The service [CanIf\\_TxConfirmation\(\)](#page-101-2) is implemented in [CanIf](#page-12-1) and called

Note: Due to the fact [CanDrv](#page-12-5) does not support the HandleId concept as described in [\[14,](#page-14-15) Specification of ECU Configuration]: Within the service [CanIf\\_TxConfirmation\(\)](#page-101-2), [CanDrv](#page-12-5) uses PduInfo->swPduHandle as CanTx-

<span id="page-102-2"></span>**[SWS\_CANIF\_00391]** d If configuration parameters CANIF\_PUBLIC\_READTXPDU\_NOTIFY\_STATUS\_API (*ECUC\_CanIf\_00609*) and CANIF\_TXPDU\_READ\_NOTIFYSTATUS (*ECUC\_CanIf\_00589*) for the [Transmitted](#page-13-5) [L-PDU](#page-13-5) are set to TRUE, and if [CanIf\\_TxConfirmation\(\)](#page-101-2) is called, CanIf shall set

<span id="page-102-0"></span>**[SWS\_CANIF\_00410]** d If parameter CanTxPduId of [CanIf\\_TxConfirmation\(\)](#page-101-2) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_LPDU to the Det\_ReportError service of the DET module,

**[SWS\_CANIF\_00412]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_TxConfirmation\(\)](#page-101-2), [CanIf](#page-12-1) shall not call the service [<User\\_TxConfirmation>\(\)](#page-115-1) and shall not set the Tx confirmation status, when

Note: The call context of [CanIf\\_TxConfirmation\(\)](#page-101-2) is either on interrupt level (in-

**[SWS\_CANIF\_00414]** d Configuration of [CanIf\\_TxConfirmation\(\)](#page-101-2): Each [Tx L-](#page-13-5)[PDU](#page-13-5) (see *ECUC\_CanIf\_00248*) has to be configured with a corresponding transmit confirmation service of an upper layer module (see [\[SWS\\_CANIF\\_00011\]](#page-115-2)) which is

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

by the [CanDrv](#page-12-5) after the [CAN L-PDU](#page-12-4) has been transmitted on the CAN network.

PduId, which was preserved from Can\_Write(Hth, \*PduInfo).

when [CanIf\\_TxConfirmation\(\)](#page-101-2) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

the notification status for the [Transmitted L-PDU](#page-13-5). c*()*

[CanIf\\_TxConfirmation\(\)](#page-101-2) is called. c*()*

<span id="page-102-1"></span>terrupt mode) or on task level (polling mode).

called in [CanIf\\_TxConfirmation\(\)](#page-101-2). c*()*

103 of 212

of a CAN TxPDU.

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*[\(SRS\\_Can\\_01009\)](#page-28-17)*

<span id="page-103-0"></span>**8.4.3 CanIf\_RxIndication**

*Service ID[hex]:* 0x14

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

<span id="page-103-4"></span>[\[SWS\\_CANIF\\_00168\]](#page-64-3)).

104 of 212

c*()*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* CanIf\_RxIndication

)

[CanDrv](#page-12-5) after a [CAN L-PDU](#page-12-4) has been received.

set the notification status for the [Received L-PDU](#page-13-1). c*()*

<span id="page-103-3"></span>when [CanIf\\_RxIndication\(\)](#page-103-5) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

module, when [CanIf\\_RxIndication\(\)](#page-103-5) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

*Syntax:* void CanIf\_RxIndication(

<span id="page-103-5"></span>const Can\_HwType\* Mailbox, const PduInfoType\* PduInfoPtr

**Parameters (in):** Mailbox Identifies the HRH and its corresponding CAN Controller PduInfoPtr Pointer to the received L-PDU

*Description:* This service indicates a successful reception of a received CAN Rx L-

**Table 8.32: CanIf\_RxIndication**

Note: The service [CanIf\\_RxIndication\(\)](#page-103-5) is implemented in [CanIf](#page-12-1) and called by

**[SWS\_CANIF\_00415]** d Within the service [CanIf\\_RxIndication\(\)](#page-103-5) the [CanIf](#page-12-1)

<span id="page-103-6"></span>**[SWS\_CANIF\_00392]** d If configuration parameters CANIF\_PUBLIC\_READRXPDU\_NOTIFY\_STATUS\_API (*ECUC\_CanIf\_00608*) and CANIF\_RXPDU\_READ\_NOTIFYSTATUS (*ECUC\_CanIf\_00595*) for the [Received](#page-13-1) [L-PDU](#page-13-1) are set to TRUE, and if [CanIf\\_RxIndication\(\)](#page-103-5) is called, the [CanIf](#page-12-1) shall

<span id="page-103-2"></span>**[SWS\_CANIF\_00416]** d If parameter Mailbox->Hoh of [CanIf\\_RxIndication\(\)](#page-103-5) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_HOH to the Det\_ReportError service of the DET module,

**[SWS\_CANIF\_00417]** d If parameter Mailbox->CanId of [CanIf\\_RxIndication\(\)](#page-103-5) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CANID to the Det\_ReportError service of the DET

Note: If [CanIf\\_RxIndication\(\)](#page-103-5) is called with invalid PduInfoPtr- >SduLength, runtime error CANIF\_E\_INVALID\_DATA\_LENGTH is reported (see

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

routes this indication to the configured upper layer target service(s). c*()*

PDU to the CanIf after passing all filters and validation checks.

<span id="page-103-1"></span>**[SWS\_CANIF\_00006]** d

**[SWS\_CANIF\_00419]** d If parameter PduInfoPtr or Mailbox of [CanIf\\_RxIndication\(\)](#page-103-5) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET

**[SWS\_CANIF\_00421]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_RxIndication\(\)](#page-103-5), [CanIf](#page-12-1) shall not execute *Rx indication handling*, when

Note: The call context of [CanIf\\_RxIndication\(\)](#page-103-5) is either on interrupt level (inter-

**[SWS\_CANIF\_00423]** d Configuration of [CanIf\\_RxIndication\(\)](#page-103-5): Each [Rx L-PDU](#page-13-1) (see *ECUC\_CanIf\_00249*) has to be configured with a corresponding receive indication service of an upper layer module (see [\[SWS\\_CANIF\\_00012\]](#page-116-1)) which is called in

**Parameters (in):** ControllerId Abstract CanIf ControllerId which is assigned to a

*Description:* This service indicates a Controller BusOff event referring to the corre-

**Table 8.33: CanIf\_ControllerBusOff**

Note: The callback service [CanIf\\_ControllerBusOff\(\)](#page-104-3) is called by [CanDrv](#page-12-5) and implemented in [CanIf](#page-12-1). It is called in case of a mode change notification of the [CanDrv](#page-12-5).

<span id="page-104-2"></span>**[SWS\_CANIF\_00429]** d If parameter ControllerId of [CanIf\\_ControllerBusOff\(\)](#page-104-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET module, when [CanIf\\_ControllerBusOff\(\)](#page-104-3) is called. c

— AUTOSAR CONFIDENTIAL —

sponding CAN Controller with the abstract CanIf ControllerId.

<span id="page-104-3"></span>CAN controller, where a BusOff occured.

Document ID 012: AUTOSAR\_SWS\_CANInterface

module, when [CanIf\\_RxIndication\(\)](#page-103-5) is called. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

[CanIf\\_RxIndication\(\)](#page-103-5), is called. c*()*

rupt mode) or on task level (polling mode).

*Service name:* CanIf\_ControllerBusOff

)

*Syntax:* void CanIf\_ControllerBusOff(

uint8 ControllerId

[CanIf\\_RxIndication\(\)](#page-103-5). c*()*

<span id="page-104-0"></span>**8.4.4 CanIf\_ControllerBusOff**

<span id="page-104-1"></span>**[SWS\_CANIF\_00218]** d

*Service ID[hex]:* 0x16

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

105 of 212

c*()*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**[SWS\_CANIF\_00431]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_ControllerBusOff\(\)](#page-104-3), [CanIf](#page-12-1) shall not execute *BusOff notification*,

Note: The call context of [CanIf\\_ControllerBusOff\(\)](#page-104-3) is either on interrupt level

**[SWS\_CANIF\_00433]** d Configuration of [CanIf\\_ControllerBusOff\(\)](#page-104-3): ID of the [CAN Controller](#page-12-2) is published inside the configuration description of the [CanIf](#page-12-1)

Note: This service always has to be available, so there does not exist an appropriate

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to a

ability.

*Description:* This service indicates that the transceiver is running in PN communica-

**Table 8.34: CanIf\_ConfirmPnAvailability**

<span id="page-105-2"></span>**[SWS\_CANIF\_00753]** d If [CanIf\\_ConfirmPnAvailability\(\)](#page-105-1) is called, [CanIf](#page-12-1)

Note: [CanIf](#page-12-1) passes the delivered parameter TransceiverId to the upper layer mod-

**[SWS\_CANIF\_00816]** d If parameter TransceiverId of [CanIf\\_ConfirmPnAvailability\(\)](#page-105-1) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service

— AUTOSAR CONFIDENTIAL —

of the DET module, when [CanIf\\_ConfirmPnAvailability\(\)](#page-105-1) is called. c*()*

tion mode referring to the corresponding CAN transceiver with the ab-

<span id="page-105-1"></span>CAN transceiver, which was checked for PN avail-

Document ID 012: AUTOSAR\_SWS\_CANInterface

when [CanIf\\_ControllerBusOff\(\)](#page-104-3), is called. c*()*

(interrupt mode) or on task level (polling mode).

(see *ECUC\_CanIf\_00546*). c*()*

<span id="page-105-0"></span>**8.4.5 CanIf\_ConfirmPnAvailability**

*Service name:* CanIf\_ConfirmPnAvailability

)

*Syntax:* void CanIf\_ConfirmPnAvailability( uint8 TransceiverId

stract CanIf TransceiverId.

calls <User\_ConfirmPnAvailability>(). c*()*

configuration parameter.

**[SWS\_CANIF\_00815]** d

*Service ID[hex]:* 0x1a

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

ule.

106 of 212

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**[SWS\_CANIF\_00817]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_ConfirmPnAvailability\(\)](#page-105-1), [CanIf](#page-12-1) shall not execute notification, when

Note: The call context of [CanIf\\_ConfirmPnAvailability\(\)](#page-105-1) is either on interrupt

**[SWS\_CANIF\_00754]** d Configuration of [CanIf\\_ConfirmPnAvailability\(\)](#page-105-1): This function shall be pre compile time configurable ON/OFF by the configuration parameter

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to a

*Description:* This service indicates that the transceiver has cleared the WufFlag re-

**Table 8.35: CanIf\_ClearTrcvWufFlagIndication**

<span id="page-106-2"></span>**[SWS\_CANIF\_00757]** d If [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-106-1) is called,

Note: [CanIf](#page-12-1) passes the delivered parameter TransceiverId to the upper layer mod-

**[SWS\_CANIF\_00805]** d If parameter TransceiverId of [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-106-1) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-106-1) is

**[SWS\_CANIF\_00806]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-106-1), [CanIf](#page-12-1) shall not execute notifica-

— AUTOSAR CONFIDENTIAL —

tion, when [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-106-1) is called. c*()*

ferring to the corresponding CAN transceiver with the abstract CanIf

<span id="page-106-1"></span>CAN transceiver, for which this function was called.

Document ID 012: AUTOSAR\_SWS\_CANInterface

[CanIf\\_ConfirmPnAvailability\(\)](#page-105-1) is called. c*()*

level (interrupt mode) or on task level (polling mode).

<span id="page-106-0"></span>**8.4.6 CanIf\_ClearTrcvWufFlagIndication**

)

*Service name:* CanIf\_ClearTrcvWufFlagIndication

TransceiverId.

[CanIf](#page-12-1) calls [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-122-1). c*()*

**[SWS\_CANIF\_00762]** d

*Service ID[hex]:* 0x20

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

ule.

called. c*()*

107 of 212

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*). c*()*

*Syntax:* void CanIf\_ClearTrcvWufFlagIndication( uint8 TransceiverId

Note: The call context of [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-106-1) is either on

**[SWS\_CANIF\_00808]** d Configuration of [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-106-1): This function shall be pre compile time configurable ON/OFF by the configuration pa-

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to a

*Description:* This service indicates that the check of the transceiver's wake-up flag

**Table 8.36: CanIf\_CheckTrcvWakeFlagIndication**

<span id="page-107-2"></span>**[SWS\_CANIF\_00759]** d If [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-107-1) is called,

Note: [CanIf](#page-12-1) passes the delivered parameter TransceiverId to the upper layer mod-

**[SWS\_CANIF\_00809]** d If parameter TransceiverId of [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-107-1) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-107-1) is

**[SWS\_CANIF\_00810]** d If the CanIf was not initialized before calling [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-107-1), [CanIf](#page-12-1) shall not execute notification,

Note: The call context of [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-107-1) is either on

— AUTOSAR CONFIDENTIAL —

chronous transceiver communication.

[CanIf](#page-12-1) calls [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-123-1). c*()*

when [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-107-1) is called. c*()*

interrupt level (interrupt mode) or on task level (polling mode).

has been finished by the corresponding CAN transceiver with the abstract CanIf TransceiverId. This indication is used to cope with the asyn-

<span id="page-107-1"></span>CAN transceiver, for which this function was called.

Document ID 012: AUTOSAR\_SWS\_CANInterface

interrupt level (interrupt mode) or on task level (polling mode).

<span id="page-107-0"></span>**8.4.7 CanIf\_CheckTrcvWakeFlagIndication**

)

*Service name:* CanIf\_CheckTrcvWakeFlagIndication

**[SWS\_CANIF\_00763]** d

*Service ID[hex]:* 0x21

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

ule.

called. c*()*

108 of 212

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

rameter CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*). c*()*

*Syntax:* void CanIf\_CheckTrcvWakeFlagIndication( uint8 TransceiverId

**[SWS\_CANIF\_00812]** d Configuration of [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-107-1): This function shall be pre compile time configurable ON/OFF by the configuration pa-

Can\_ControllerStateType ControllerMode

**Parameters (in):** ControllerId Abstract CanIf ControllerId which is assigned to a

*Description:* This service indicates a controller state transition referring to the corre-

**Table 8.37: CanIf\_ControllerModeIndication**

Note: The callback service [CanIf\\_ControllerModeIndication\(\)](#page-108-2) is called by [CanDrv](#page-12-5) and implemented in [CanIf](#page-12-1). It is called in case of a state transition notification

**[SWS\_CANIF\_00700]** d If parameter ControllerId of [CanIf\\_ControllerModeIndication\(\)](#page-108-2) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00702]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_ControllerModeIndication\(\)](#page-108-2), [CanIf](#page-12-1) shall not execute state transition notification, when [CanIf\\_ControllerModeIndication\(\)](#page-108-2) is called. c

Note: The call context of [CanIf\\_ControllerModeIndication\(\)](#page-108-2) is either on inter-

— AUTOSAR CONFIDENTIAL —

[CanIf\\_ControllerModeIndication\(\)](#page-108-2) is called. c*()*

rupt level (interrupt mode) or on task level (polling mode).

sponding CAN controller with the abstract CanIf ControllerId.

ControllerMode Mode to which the CAN controller transitioned

<span id="page-108-2"></span>CAN controller, which state has been transitioned.

Document ID 012: AUTOSAR\_SWS\_CANInterface

rameter CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*). c*()*

*Syntax:* void CanIf\_ControllerModeIndication( uint8 ControllerId,

<span id="page-108-0"></span>**8.4.8 CanIf\_ControllerModeIndication**

*Service name:* CanIf\_ControllerModeIndication

)

<span id="page-108-1"></span>**[SWS\_CANIF\_00699]** d

*Service ID[hex]:* 0x17

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

*()*

109 of 212

of the [CanDrv](#page-12-5).

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-109-1"></span>CAN transceiver, which state has been transitioned.

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-109-0"></span>**8.4.9 CanIf\_TrcvModeIndication**

*Service name:* CanIf\_TrcvModeIndication

)

*Syntax:* void CanIf\_TrcvModeIndication(

uint8 TransceiverId,

CanTrcv\_TrcvModeType TransceiverMode

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to a

*Description:* This service indicates a transceiver state transition referring to the corre-

**Table 8.38: CanIf\_TrcvModeIndication**

Note: The callback service [CanIf\\_TrcvModeIndication\(\)](#page-109-1) is called by [CanDrv](#page-12-5) and implemented in [CanIf](#page-12-1). It is called in case of a state transition notification of the

**[SWS\_CANIF\_00706]** d If parameter TransceiverId of [CanIf\\_TrcvModeIndication\(\)](#page-109-1) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of

**[SWS\_CANIF\_00708]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_TrcvModeIndication\(\)](#page-109-1), [CanIf](#page-12-1) shall not execute state transition no-

Note: The call context of [CanIf\\_TrcvModeIndication\(\)](#page-109-1) is either on interrupt level

**[SWS\_CANIF\_00710]** d Configuration of [CanIf\\_TrcvModeIndication\(\)](#page-109-1): ID of the [CAN Transceiver](#page-12-14) is published inside the configuration description of [CanIf](#page-12-1) via

**[SWS\_CANIF\_00730]** d Configuration of [CanIf\\_TrcvModeIndication\(\)](#page-109-1): If transceivers are not supported (CanIfTrcvDrvCfg is not configured, see *ECUC\_CanIf\_00273*), [CanIf\\_TrcvModeIndication\(\)](#page-109-1) shall not be provided by

— AUTOSAR CONFIDENTIAL —

the DET module, when [CanIf\\_TrcvModeIndication\(\)](#page-109-1) is called. c*()*

tification, when [CanIf\\_TrcvModeIndication\(\)](#page-109-1) is called. c*()*

parameter CANIF\_TRCV\_ID (see *ECUC\_CanIf\_00654*). c*()*

(interrupt mode) or on task level (polling mode).

TransceiverMode Mode to which the CAN transceiver transitioned

sponding CAN transceiver with the abstract CanIf TransceiverId.

**[SWS\_CANIF\_00764]** d

*Service ID[hex]:* 0x22

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

[CanDrv](#page-12-5).

[CanIf](#page-12-1). c*()*

110 of 212

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-110-3"></span>CAN controller, which informs about the Configura-

ICOM\_SWITCH\_E\_FAILED: Switch to requested

Document ID 012: AUTOSAR\_SWS\_CANInterface

Configuration failed. Severe Error.

<span id="page-110-0"></span>**8.4.10 CanIf\_CurrentIcomConfiguration**

)

*Service name:* CanIf\_CurrentIcomConfiguration

*Syntax:* void CanIf\_CurrentIcomConfiguration( uint8 ControllerId,

*Reentrancy:* Reentrant only for different controller Ids

IcomConfigIdType ConfigurationId,

**Parameters (in):** ControllerId Abstract CanIf ControllerId which is assigned to a

tion Id. ConfigurationId Active Configuration Id.

*Description:* This service shall inform about the change of the Icom Configuration of a CAN controller using the abstract CanIf ControllerId.

**Table 8.39: CanIf\_CurrentIcomConfiguration**

Note: The interface [CanIf\\_CurrentIcomConfiguration\(\)](#page-110-3) is used by the [CanDrv](#page-12-5) to inform [CanIf](#page-12-1) about the status of activation or deactivation of *Pretended Networking*

**[SWS\_CANIF\_00839]** d If [CanIf\\_CurrentIcomConfiguration\(\)](#page-110-3) is called, [CanIf](#page-12-1) shall call CanSM\_CurrentIcomConfiguration(ControllerId, Con-

<span id="page-110-2"></span>**[SWS\_CANIF\_00873]** d If [CanIf\\_CurrentIcomConfiguration\(\)](#page-110-3) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the

**[SWS\_CANIF\_00876]** d CanIf\_CurrentIcomConfiguration() shall be pre compile time configurable ON/OFF by the configuration parameter

— AUTOSAR CONFIDENTIAL —

figurationId, Error) to inform [CanSM](#page-12-9) about current status of *ICOM*. c*()*

CANIF\_PUBLIC\_ICOM\_SUPPORT (see *ECUC\_CanIf\_00839*). c*()*

Note: [CanIf](#page-12-1) does not have scheduled functions or needs some.

Error ICOM\_SWITCH\_E\_OK: No Error

IcomSwitch\_ErrorType Error

**[SWS\_CANIF\_00862]** d

*Service ID[hex]:* 0x26

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

for a given channel.

DET module. c*[\(SRS\\_BSW\\_00323\)](#page-26-3)*

<span id="page-110-1"></span>**8.5 Scheduled functions**

111 of 212

c*()*

*Sync/Async:* Synchronous

<span id="page-111-0"></span>**8.6 Expected interfaces**

<span id="page-111-1"></span>**8.6.1 Mandatory interfaces**

SchM\_Enter\_CanIf\_<Exclusive

<span id="page-111-2"></span>**8.6.2 Optional interfaces**

**[SWS\_CANIF\_00294]** d

CanSM\_CheckTransceiverWake

FlagIndication

112 of 212

*API function Description*

*API function Description*

ality of the module.

Area>

of the module.

c*()*

**[SWS\_CANIF\_00040]** d

In this chapter all interfaces required from other modules are listed.

Note: This section defines all interfaces, which are required to fulfill the core function-

Can\_SetControllerMode This function performs software triggered state transi-

Can\_Write This function is called by CanIf to pass a CAN message

Det\_ReportRuntimeError Service to report runtime errors. If a callout has been

exclusive area. SchM\_Exit\_CanIf\_<ExclusiveArea> Invokes the SchM\_Exit function to exit an exclusive area.

**Table 8.40: CanIf Mandatory Interfaces**

This section defines all interfaces, which are required to fulfill an optional functionality

Can\_CheckWakeup This function checks if a wakeup has occurred for the given controller. Can\_SetBaudrate This service shall set the baud rate configuration of the

Can\_SetIcomConfiguration This service shall change the Icom Configuration of a

CanNm\_RxIndication Indication of a received PDU from a lower layer commu-

CanNm\_TxConfirmation The lower layer communication interface module con-

— AUTOSAR CONFIDENTIAL —

a PDU.

Transceiver.

nication interface module.

to CanDrv for transmission.

tions of the CAN controller State machine.

configured then this callout shall be called.

Invokes the SchM\_Enter function to enter a module local

CAN controller. Depending on necessary baud rate mod-

firms the transmission of a PDU, or the failure to transmit

This callback function indicates the CanIf\_CheckTrcvWakeFlag API process end for the notified CAN

Document ID 012: AUTOSAR\_SWS\_CANInterface

ifications the controller might have to reset.

CAN controller to the requested one.

This callback function shall indicate the CanIf\_ClearTrcvWufFlag API process end for the notified CAN

off event on a certain CAN controller, which needs to be considered with the specified bus-off recovery handling

firms the transmission of a PDU, or the failure to transmit

Transceiver according to TrcvWakeupMode.

cess during the WAKEUP VALIDATION state/sequence to wait for validation of the wakeup event.This API service is used to indicate to the ECU Manager module that the wakeup events indicated in the sources parameter have

firms the transmission of a PDU, or the failure to transmit

firms the transmission of a PDU, or the failure to transmit

firms the transmission of a PDU, or the failure to transmit

Document ID 012: AUTOSAR\_SWS\_CANInterface

running in PN communication mode.

for the impacted CAN network.

Configuration of a CAN network.

transceiver mode change.

nication interface module.

Transceiver. CanSM\_ConfirmPnAvailability This callback function indicates that the transceiver is

CanSM\_ControllerBusOff This callback function notifies the CanSM about a bus-

CanSM\_ControllerModeIndication This callback shall notify the CanSM module about a CAN controller mode change. CanSM\_CurrentIcomConfiguration This service shall inform about the change of the Icom

CanSM\_TransceiverModeIndication This callback shall notify the CanSM module about a CAN

CanTp\_RxIndication Indication of a received PDU from a lower layer commu-

CanTp\_TxConfirmation The lower layer communication interface module con-

CanTrcv\_CheckWakeFlag Requests to check the status of the wakeup flag from the transceiver hardware. CanTrcv\_CheckWakeup Service is called by underlying CANIF in case a wake up interrupt is detected. CanTrcv\_GetBusWuReason Gets the wakeup reason for the Transceiver and returns it in parameter Reason. CanTrcv\_GetOpMode Gets the mode of the Transceiver and returns it in Op-

CanTrcv\_SetOpMode Sets the mode of the Transceiver to the value OpMode. CanTrcv\_SetWakeupMode Enables, disables or clears wake-up events of the

EcuM\_ValidateWakeupEvent After wakeup, the ECU State Manager will stop the pro-

been validated. J1939Nm\_RxIndication Indication of a received PDU from a lower layer commu-

J1939Nm\_TxConfirmation The lower layer communication interface module con-

J1939Tp\_RxIndication Indication of a received PDU from a lower layer commu-

J1939Tp\_TxConfirmation The lower layer communication interface module con-

PduR\_CanIfRxIndication Indication of a received PDU from a lower layer commu-

PduR\_CanIfTxConfirmation The lower layer communication interface module con-

— AUTOSAR CONFIDENTIAL —

a PDU.

a PDU.

a PDU.

nication interface module.

nication interface module.

nication interface module.

a PDU.

Mode.

Det\_ReportError Service to report development errors.

CanSM\_ClearTrcvWufFlagIndica-

tion

Xcp\_CanIfRxIndication Indication of a received PDU from a lower layer commu-

Xcp\_CanIfTxConfirmation The lower layer communication interface module con-

**Table 8.41: CanIf Optional Interfaces**

In this section all interfaces are listed, where the target function of any upper layer to be called has to be set up by configuration. These callback services are specified and implemented in the upper communication modules, which use [CanIf](#page-12-1) according to the AUTOSAR BSW architecture. The specific callback notification is specified in the

As far the interface name is not specified to be mandatory, no callback is performed, if no API name is configured. This section describes only the content of notification of

<User\_NotificationName> - This condition is applied for such interface services which will be implemented in the upper layer and called by [CanIf](#page-12-1). This condition displays the symbolic name of the functional group in a callback service in the corresponding upper layer module. Each upper layer module can define no, one or several callback services for the same functionality (i.e. *transmit confirmation*). The dispatch

corresponding SWS document (see [chapter](#page-14-0) [3](#page-14-0) ["Related documentation"](#page-14-0)).

the callback, the call context inside [CanIf](#page-12-1) and exact time by the call event.

The upper layer module provides the *Service ID* of the following functions.

*Syntax:* Std\_ReturnType <User\_TriggerTransmit>( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

**Parameters (in):** TxPduId ID of the SDU that is requested to be transmitted. **Parameters (inout):** PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where

— AUTOSAR CONFIDENTIAL —

buffer size in SduLengh.

copied SDU data in SduLength.

<span id="page-113-2"></span>the SDU data shall be copied, and the available

On return, the service will indicate the length of the

Document ID 012: AUTOSAR\_SWS\_CANInterface

a PDU.

c*()*

<span id="page-113-0"></span>**8.6.3 Configurable interfaces**

is ensured by the [L-SDU](#page-12-3) ID.

**[SWS\_CANIF\_00886]** d

114 of 212

<span id="page-113-1"></span>**8.6.3.1 <User\_TriggerTransmit>**

*Sync/Async:* Synchronous

*Service name:* <User\_TriggerTransmit>

)

nication interface module.

firms the transmission of a PDU, or the failure to transmit

**Parameters (out):** None

c*()*

for that PDU. c*()*

figured.

115 of 212

PduInfoPtr.

(interrupt mode) or on task level (polling mode).

(see [CanIfTxPduUserTriggerTransmitName](#page-172-0)). c*()*

[TransmitName](#page-172-0) must be PduR\_CanIfTriggerTransmit. c*()*

[UserTriggerTransmitName](#page-172-0). c*()*

**Return value:** Std\_ReturnType E\_OK: SDU has been copied and SduLength indi-

*Description:* Within this API, the upper layer module (called module) shall check

**Table 8.42: <User\_TriggerTransmit>**

Note: This callback service is called by [CanIf](#page-12-1) and implemented in the corresponding

Note: The call context of [<User\\_TriggerTransmit>\(\)](#page-113-2) is either on interrupt level

**[SWS\_CANIF\_00888]** d Configuration of [<User\\_TriggerTransmit>\(\)](#page-113-2): The upper layer module, which provides the TriggerTransmit callback service, has to be configured by [CanIfTxPduUserTxConfirmationUL](#page-173-0) (see [CanIfTxPduUserTxCon](#page-173-0)[firmationUL](#page-173-0)). If no upper layer modules are configured, no TriggerTransmit callback service is executed and therefore *Trigger Transmit* functionality is not supported

**[SWS\_CANIF\_00889]** d Configuration of [<User\\_TriggerTransmit>\(\)](#page-113-2): The name of the API [<User\\_TriggerTransmit>\(\)](#page-113-2) which is called by [CanIf](#page-12-1) shall be configured for [CanIf](#page-12-1) by parameter [CanIfTxPduUserTriggerTransmitName](#page-172-0)

Note: If [CanIfTxPduTriggerTransmit](#page-171-1) is not specified or FALSE, no upper layer modules have to be configured for *Trigger Transmit*. Therefore, [<User\\_TriggerTransmit>\(\)](#page-113-2) will not be called and [CanIfTxPduUserTxConfir](#page-173-0)[mationUL](#page-173-0) as well as [CanIfTxPduUserTriggerTransmitName](#page-172-0) need not to be con-

**[SWS\_CANIF\_00890]** d Configuration of [<User\\_TriggerTransmit>\(\)](#page-113-2): If [CanI](#page-173-0)[fTxPduUserTxConfirmationUL](#page-173-0) is set to PDUR, [CanIfTxPduUserTrigger-](#page-172-0)

**[SWS\_CANIF\_00891]** d Configuration of [<User\\_TriggerTransmit>\(\)](#page-113-2): If [CanIfTxPduUserTxConfirmationUL](#page-173-0) is set to CDD, the name of the API [<User\\_TriggerTransmit>\(\)](#page-113-2) has to be configured via parameter [CanIfTxPdu-](#page-172-0)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

upper layer module. It is called in case of a *Trigger Transmit* request of [CanDrv](#page-12-5).

cates the number of copied bytes.

pointer or point to invalid data.

whether the available data fits into the buffer size reported by PduInfoPtr- >SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL

<span id="page-115-0"></span>**8.6.3.2 <User\_TxConfirmation>**

*Sync/Async:* Synchronous

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

and [CanTp](#page-12-8), but not exclusive.

c*()*

*Service name:* <User\_TxConfirmation>

)

*Syntax:* void <User\_TxConfirmation>(

<span id="page-115-1"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. **Parameters (in):** TxPduId ID of the PDU that has been transmitted.

result E\_OK: The PDU was transmitted.

*Description:* The lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

**Table 8.43: <User\_TxConfirmation>**

Note: This callback service is called by [CanIf](#page-12-1) and implemented in the corresponding

Note: This type of confirmation callback service is mainly designed for [PduR](#page-12-6), [CanNm](#page-12-7),

Note: The call context of [<User\\_TxConfirmation>\(\)](#page-115-1) is either on interrupt level

**[SWS\_CANIF\_00438]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-115-1): The upper layer module, which provides this callback service, has to be configured by [CanI](#page-173-0)[fTxPduUserTxConfirmationUL](#page-173-0) (see *ECUC\_CanIf\_00527*). If no upper layer modules are configured for *transmit confirmation* using [<User\\_TxConfirmation>\(\)](#page-115-1), no

**[SWS\_CANIF\_00542]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-115-1): The name of the API [<User\\_TxConfirmation>\(\)](#page-115-1) which is called by [CanIf](#page-12-1) shall be configured for [CanIf](#page-12-1) by parameter [CanIfTxPduUserTxConfirmationName](#page-172-1)

Note: If *transmit confirmations* are not necessary or no upper layer modules are configured for *transmit confirmations* and thus [<User\\_TxConfirmation>\(\)](#page-115-1) shall not be called, [CanIfTxPduUserTxConfirmationUL](#page-173-0) and [CanIfTxPduUserTxConfir-](#page-172-1)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

upper layer module. It is called in case of a *transmit confirmation* of [CanDrv](#page-12-5).

Note: Parameter TxPduId is derived from <User> configuration.

(interrupt mode) or on task level (polling mode).

*transmit confirmation* is executed. c*()*

[mationName](#page-172-1) need not to be configured.

(see *ECUC\_CanIf\_00528*). c*()*

116 of 212

E\_NOT\_OK: Transmission of the PDU failed.

<span id="page-115-2"></span>**[SWS\_CANIF\_00011]** d

**[SWS\_CANIF\_00439]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-115-1): If [CanIfTx-](#page-173-0)[PduUserTxConfirmationUL](#page-173-0) is set to PDUR, [CanIfTxPduUserTxConfirmation-](#page-172-1)

**[SWS\_CANIF\_00543]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-115-1): If [CanIfTx-](#page-173-0)[PduUserTxConfirmationUL](#page-173-0) is set to CAN\_NM, [CanIfTxPduUserTxConfirma-](#page-172-1)

If at least one [CanIf](#page-12-1) Tx [L-SDU](#page-12-3) is configured with CanNm\_TxConfirmation(), which means [CanIfTxPduUserTxConfirmationUL](#page-173-0) equals CAN\_NM, the [CanNm](#page-12-7) configuration parameter CANNM\_IMMEDIATE\_TXCONF\_ENABLED must be set to FALSE (for [CanNm](#page-12-7) related details see [\[4,](#page-14-5) Specification of CAN Network Management],

**[SWS\_CANIF\_00858]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-115-1): If [CanIfTx-](#page-173-0)[PduUserTxConfirmationUL](#page-173-0) is set to J1939NM, [CanIfTxPduUserTxConfirma-](#page-172-1)

**[SWS\_CANIF\_00544]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-115-1): If [CanIfTx-](#page-173-0)[PduUserTxConfirmationUL](#page-173-0) is set to J1939TP, [CanIfTxPduUserTxConfirma-](#page-172-1)

**[SWS\_CANIF\_00550]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-115-1): If [CanIfTx-](#page-173-0)[PduUserTxConfirmationUL](#page-173-0) is set to CAN\_TP, [CanIfTxPduUserTxConfirma-](#page-172-1)

**[SWS\_CANIF\_00556]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-115-1): If [CanIfTx-](#page-173-0)[PduUserTxConfirmationUL](#page-173-0) is set to XCP, [CanIfTxPduUserTxConfirmation-](#page-172-1)

**[SWS\_CANIF\_00551]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-115-1): If [CanIfTxPduUserTxConfirmationUL](#page-173-0) is set to CDD, the name of the API [<User\\_TxConfirmation>\(\)](#page-115-1) has to be configured via parameter [CanIfTxP-](#page-172-1)

**[SWS\_CANIF\_00879]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-115-1): If [CanIfTx-](#page-173-0)[PduUserTxConfirmationUL](#page-173-0) is set to CAN\_TSYN, [CanIfTxPduUserTxConfirma-](#page-172-1)

[Name](#page-172-1) must be PduR\_CanIfTxConfirmation. c*()*

[tionName](#page-172-1) must be CanNm\_TxConfirmation. c*()*

[tionName](#page-172-1) must be J1939Nm\_TxConfirmation. c*()*

[tionName](#page-172-1) must be J1939Tp\_TxConfirmation. c*()*

[tionName](#page-172-1) must be CanTp\_TxConfirmation. c*()*

[Name](#page-172-1) must be Xcp\_CanIfTxConfirmation. c*()*

[tionName](#page-172-1) must be CanTSyn\_CanIfTxConfirmation. c*()*

<span id="page-116-2"></span>PduIdType RxPduId,

const PduInfoType\* PduInfoPtr

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[duUserTxConfirmationName](#page-172-1). c*()*

<span id="page-116-0"></span>**8.6.3.3 <User\_RxIndication>**

*Service name:* <User\_RxIndication>

)

*Sync/Async:* Synchronous

*Syntax:* void <User\_RxIndication>(

<span id="page-116-1"></span>**[SWS\_CANIF\_00012]** d

117 of 212

Hint (Dependency to another module):

[SWS\_CANNM\_00284]).

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

*Description:* Indication of a received PDU from a lower layer communication interface

**Table 8.44: <User\_RxIndication>**

Note: This service indicates a successful *reception* of an *L-SDU* to the upper layer

Note: This callback service is called by [CanIf](#page-12-1) and implemented in the configured upper layer module (e.g. [PduR](#page-12-6), [CanNm](#page-12-7), [CanTp](#page-12-8), etc.) if configured accordingly

Note: Until [<User\\_RxIndication>\(\)](#page-116-2) returns, [CanIf](#page-12-1) will not access <PduInfoPtr>. The <PduInfoPtr> is only valid and can be used by upper layers, until the indication returns. [CanIf](#page-12-1) guarantees that the number of configured bytes for this

Note: The call context of [<User\\_RxIndication>\(\)](#page-116-2) is either on interrupt level (*inter-*

**[SWS\_CANIF\_00441]** d Configuration of [<User\\_RxIndication>\(\)](#page-116-2): The upper layer module, which provides this callback service, has to be configured by

**[SWS\_CANIF\_00552]** d Configuration of [<User\\_RxIndication>\(\)](#page-116-2): The name of the API [<User\\_RxIndication>\(\)](#page-116-2) which will be called by [CanIf](#page-12-1) shall be configured for [CanIf](#page-12-1) by parameter CANIF\_RXPDU\_USERRXINDICATION\_NAME

Note: If *receive indications* are not necessary or no upper layer modules are configured for *receive indications* and thus [<User\\_RxIndication>\(\)](#page-116-2) shall not be called, CANIF\_RXPDU\_USERRXINDICATION\_UL and

**[SWS\_CANIF\_00442]** d Configuration of [<User\\_RxIndication>\(\)](#page-116-2): If CANIF\_RXPDU\_USERRXINDICATION\_UL is set to PDUR, CANIF\_RXPDU\_USERRXINDICATION\_NAME must be PduR\_CanIfRxIndication.

**[SWS\_CANIF\_00445]** d Configuration of [<User\\_RxIndication>\(\)](#page-116-2): If CANIF\_RXPDU\_USERRXINDICATION\_UL is set to CAN\_NM,

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

CANIF\_RXPDU\_USERRXINDICATION\_UL (see *ECUC\_CanIf\_00529*). c*()*

CANIF\_RXPDU\_USERRXINDICATION\_NAME need not to be configured.

PduInfoPtr Contains the length (SduLength) of the received

PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this PDU.

**Parameters (in):** RxPduId ID of the received PDU.

module.

module after passing all filters and validation checks.

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*[\(SRS\\_Can\\_01003\)](#page-28-18)*

(see *ECUC\_CanIf\_00529*).

<PduInfoPtr> is valid.

(see *ECUC\_CanIf\_00530*). c*()*

c*()*

118 of 212

*rupt mode*) or on task level (*polling mode*).

CANIF\_RXPDU\_USERRXINDICATION\_NAME must be CanNm\_RxIndication. c

The value passed to CanNm via the API parameter CanNmRxPduId refers to the CanNm channel handle within the CanNm module (for [CanNm](#page-12-7) related details see [\[4,](#page-14-5) Specifica-

**[SWS\_CANIF\_00859]** d Configuration of [<User\\_RxIndication>\(\)](#page-116-2): If CANIF\_RXPDU\_USERRXINDICATION\_UL is set to J1939NM, CANIF\_RXPDU\_USERRXINDICATION\_NAME must be J1939Nm\_RxIndication.

**[SWS\_CANIF\_00448]** d Configuration of [<User\\_RxIndication>\(\)](#page-116-2): If CANIF\_RXPDU\_USERRXINDICATION\_UL is set to CAN\_TP, CANIF\_RXPDU\_USERRXINDICATION\_NAME must be CanTp\_RxIndication. c

**[SWS\_CANIF\_00554]** d Configuration of [<User\\_RxIndication>\(\)](#page-116-2): If CANIF\_RXPDU\_USERRXINDICATION\_UL is set to J1939TP, CANIF\_RXPDU\_USERRXINDICATION\_NAME must be J1939Tp\_RxIndication.

**[SWS\_CANIF\_00555]** d Configuration of [<User\\_RxIndication>\(\)](#page-116-2): If CANIF\_RXPDU\_USERRXINDICATION\_UL is set to XCP, CANIF\_RXPDU\_USERRXINDICATION\_NAME must be Xcp\_CanIfRxIndication. c

**[SWS\_CANIF\_00557]** d Configuration of [<User\\_RxIndication>\(\)](#page-116-2): If CANIF\_RXPDU\_USERRXINDICATION\_UL is set to CDD the name of the API has

**[SWS\_CANIF\_00880]** d Configuration of [<User\\_RxIndication>\(\)](#page-116-2): If CANIF\_RXPDU\_USERRXINDICATION\_UL is set to CAN\_TSYN, CANIF\_RXPDU\_USERRXINDICATION\_NAME must be

to be configured via parameter CANIF\_RXPDU\_USERRXINDICATION\_NAME. c*()*

*()*

c*()*

*()*

c*()*

*()*

tion of CAN Network Management]).

CanTSyn\_CanIfRxIndication. c*()*

**[SWS\_CANIF\_00532]** d

**Parameters (inout):** None

119 of 212

<span id="page-118-0"></span>**8.6.3.4 <User\_ValidateWakeupEvent>**

*Service name:* <User\_ValidateWakeupEvent>

)

*Syntax:* void <User\_ValidateWakeupEvent>(

*Sync/Async:* (defined within providing upper layer module) *Reentrancy:* (defined within providing upper layer module)

EcuM\_WakeupSourceType sources

**Parameters (in):** sources Validated CAN wakeup events. Every CAN con-

— AUTOSAR CONFIDENTIAL —

source.

troller or CAN transceiver can be a separate wakeup

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Parameters (out):** None **Return value:** None

corresponding [CAN Controller](#page-12-2).

(see *ECUC\_CanIf\_00611*). c*()*

configured.

configurable.

c*()*

c*()*

120 of 212

c*()*

*Description:* This service indicates if a wake up event initiated from the wake up

Driver or CAN Transceiver Driver module is valid.

**Table 8.45: User\_ValidateWakeupEvent**

Note: This callback service is mainly implemented in and used by the *ECU State Man-*

Note: The [CanIf](#page-12-1) calls this callback service. It is implemented by the configured upper layer module. It is called only during the call of [CanIf\\_CheckValidation\(\)](#page-95-3) if a first CAN L-PDU reception event after a wake up event has been occurred at the

Note: The call context of <User\_ValidateWakeupEvent>() is either on interrupt

Note: The callback service <User\_ValidateWakeupEvent>() is in general re-

**[SWS\_CANIF\_00659]** d Configuration of <User\_ValidateWakeupEvent>(): If no validation is needed, this API can be omitted by disabling CANIF\_PUBLIC\_WAKEUP\_CHECK\_VALIDATION\_SUPPORT

**[SWS\_CANIF\_00456]** d Configuration of <User\_ValidateWakeupEvent>(): The upper layer module which provides this callback service has to be configured by [Can-](#page-191-0)

• If no upper layer modules are configured for wake up notification using <User\_ValidateWakeupEvent>(), no wake up notification needs to be configured. [CanIfDispatchUserValidateWakeupEventUL](#page-191-0) needs not to be

• If wake up is not supported (CANIF\_CTRL\_WAKEUP\_SUPPORT and CANIF\_TRCV\_WAKEUP\_SUPPORT equal FALSE, see *ECUC\_CanIf\_00637*, *ECUC\_CanIf\_00606*), [CanIfDispatchUserValidateWakeupEventUL](#page-191-0) is not

**[SWS\_CANIF\_00563]** d Configuration of <User\_ValidateWakeupEvent>(): If [CanIfDispatchUserValidateWakeupEventUL](#page-191-0) is set to ECUM, [CanIfDis](#page-191-1)[patchUserValidateWakeupEventName](#page-191-1) must be EcuM\_ValidateWakeupEvent.

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[IfDispatchUserValidateWakeupEventUL](#page-191-0) (see *ECUC\_CanIf\_00549*), but:

entrant for multiple CAN Controller usage, but not for the same CAN Controller

*ager* module (see [\[13,](#page-14-14) Specification of ECU State Manager]).

level (interrupt mode) or on task level (polling mode).

source (CAN controller or transceiver) after a former request to the CAN

**[SWS\_CANIF\_00564]** d Configuration of <User\_ValidateWakeupEvent>(): If [CanIfDispatchUserValidateWakeupEventUL](#page-191-0) is set to CDD the name of the API has to be configured via parameter [CanIfDispatchUserValidateWakeupEvent-](#page-191-1)

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

*Description:* This service indicates a bus-off event to the corresponding upper layer module (mainly the CAN State Manager module).

**Table 8.46: User\_ControllerBusOff**

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: This callback service is called by [CanIf](#page-12-1) and implemented by the configured upper layer module. It is called in case of a *BusOff notification* via [CanIf\\_ControllerBusOff\(\)](#page-104-3) of the [CanDrv](#page-12-5). The delivered parameter ControllerId of the service [CanIf\\_ControllerBusOff\(\)](#page-104-3) is passed to the upper layer

Note: The call context of <User\_ControllerBusOff>() is either on interrupt level

Note: The callback service <User\_ControllerBusOff>() is in general re-entrant

Note: Before re-initialization/restart during *BusOff recovery* is executed <User\_ControllerBusOff>() is performed only once in case of multiple *Bu-*

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

for multiple [CAN Controller](#page-12-2) usage, but not for the same [CAN Controller](#page-12-2).

CAN controller, at which a BusOff occurred.

[Name](#page-191-1). c*()*

<span id="page-120-0"></span>**8.6.3.5 <User\_ControllerBusOff>**

*Service name:* <User\_ControllerBusOff>

)

*Syntax:* void <User\_ControllerBusOff>(

uint8 ControllerId

*Sync/Async:* (defined within providing upper layer module) *Reentrancy:* (defined within providing upper layer module)

<span id="page-120-1"></span>**[SWS\_CANIF\_00014]** d

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*[\(SRS\\_Can\\_01029\)](#page-28-19)*

module.

121 of 212

Specification of CAN State Manager]).

*sOff events* at [CAN Controller](#page-12-2).

(*interrupt mode*) or on task level (*polling mode*).

**Configuration of <User\_ControllerBusOff>()**

[sOffName](#page-187-0) must be CanSM\_ControllerBusOff. c*()*

ured via parameter [CanIfDispatchUserCtrlBusOffName](#page-187-0). c*()*

*Syntax:* void <User\_ConfirmPnAvailability>( uint8 TransceiverId

*Sync/Async:* (defined within providing upper layer module) *Reentrancy:* (defined within providing upper layer module)

nication mode.

(see *ECUC\_CanIf\_00525*). c*()*

[CanIf\\_ControllerBusOff\(\)](#page-104-3). c*()*

<span id="page-121-0"></span>**8.6.3.6 <User\_ConfirmPnAvailability>**

*Service name:* <User\_ConfirmPnAvailability>

)

**[SWS\_CANIF\_00821]** d

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

Specification of CAN State Manager]).

c*()*

122 of 212

[IfDispatchUserCtrlBusOffUL](#page-188-0) (see *ECUC\_CanIf\_00547*). c*()*

**[SWS\_CANIF\_00450]** d Configuration of <User\_ControllerBusOff>(): The upper layer module which provides this callback service has to be configured by [Can-](#page-188-0)

**[SWS\_CANIF\_00558]** d Configuration of <User\_ControllerBusOff>(): The name of the API <User\_ControllerBusOff>() which will be called by CanIf shall be configured for CanIf by parameter [CanIfDispatchUserCtrlBusOffName](#page-187-0)

**[SWS\_CANIF\_00524]** d Configuration of <User\_ControllerBusOff>(): At least one upper layer module and hence an API of <User\_ControllerBusOff>() has mandatorily to be configured, which CanIf can call in case of an occurred call of

<span id="page-121-1"></span>**[SWS\_CANIF\_00559]** d Configuration of <User\_ControllerBusOff>(): If [Can-](#page-188-0)[IfDispatchUserCtrlBusOffUL](#page-188-0) is set to CAN\_SM, [CanIfDispatchUserCtrlBu-](#page-187-0)

<span id="page-121-2"></span>**[SWS\_CANIF\_00560]** d Configuration of <User\_ControllerBusOff>(): If [Can-](#page-188-0)[IfDispatchUserCtrlBusOffUL](#page-188-0) is set to CDD the name of the API has to be config-

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to a

ability.

*Description:* This service indicates that the CAN transceiver is running in PN commu-

**Table 8.47: User\_ConfirmPnAvailability**

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

— AUTOSAR CONFIDENTIAL —

CAN transceiver, which was checked for PN avail-

Document ID 012: AUTOSAR\_SWS\_CANInterface

Note: The call context of <User\_ConfirmPnAvailability>() is either on interrupt

Note: The callback service <User\_ConfirmPnAvailability>() is in general re-

**[SWS\_CANIF\_00823]** d Configuration of <User\_ConfirmPnAvailability>(): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00753\]](#page-105-2)), has to be configurable by [CanIfDispatchUserConfirmPnAvailabilityUL](#page-187-1) (see *ECUC\_CanIf\_00820*) if CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*)

**[SWS\_CANIF\_00824]** d Configuration of <User\_ConfirmPnAvailability>(): The name of <User\_ConfirmPnAvailability>() shall be configurable by [CanIfDispatchUserConfirmPnAvailabilityName](#page-186-0) (see *ECUC\_CanIf\_00819*) if

**[SWS\_CANIF\_00825]** d Configuration of <User\_ConfirmPnAvailability>(): It shall be configurable by CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*), if

**[SWS\_CANIF\_00826]** d Configuration of <User\_ConfirmPnAvailability>(): If [CanIfDispatchUserConfirmPnAvailabilityUL](#page-187-1) is set to CAN\_SM, [CanIfDispatchUserConfirmPnAvailabilityName](#page-186-0) must be

**[SWS\_CANIF\_00827]** d Configuration of <User\_ConfirmPnAvailability>(): If [CanIfDispatchUserConfirmPnAvailabilityUL](#page-187-1) is set to CDD, the name of the service has to be configurable via parameter [CanIfDispatchUserConfirmP-](#page-186-0)

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId, for which this func-

*Description:* This service indicates that the CAN transceiver has cleared the WufFlag.

**Table 8.48: <User\_ClearTrcvWufFlagIndication>**

— AUTOSAR CONFIDENTIAL —

<span id="page-122-1"></span>tion was called.

This function is called in CanIf\_ClearTrcvWufFlagIndication.

Document ID 012: AUTOSAR\_SWS\_CANInterface

CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*) equals True. c*()*

[CanIf](#page-12-1) supports this service (False: not supported, True: supported) c*()*

entrant for multiple CAN Controller usage, but not for the same CAN Controller

level (interrupt mode) or on task level (polling mode).

CanSM\_ConfirmPnAvailability. c*()*

<span id="page-122-0"></span>**8.6.3.7 <User\_ClearTrcvWufFlagIndication>**

)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

123 of 212

*Service name:* <User\_ClearTrcvWufFlagIndication>

*Syntax:* void <User\_ClearTrcvWufFlagIndication>( uint8 TransceiverId

[nAvailabilityName](#page-186-0). c*()*

**[SWS\_CANIF\_00788]** d

equals True. c*()*

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: The call context of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-122-1) is either on

Note: The callback service [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-122-1) is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

**[SWS\_CANIF\_00794]** d Configuration of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-122-1): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00757\]](#page-106-2)), has to be configurable by [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-186-1) (see *ECUC\_CanIf\_00790*) if CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*)

**[SWS\_CANIF\_00795]** d Configuration of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-122-1): The name of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-122-1) shall be configurable by [CanIfDispatchUserClearTrcvWufFlagIndicationName](#page-185-0) (see *ECUC\_CanIf\_00789*) if CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*)

**[SWS\_CANIF\_00796]** d Configuration of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-122-1): It shall be configurable by CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*),

**[SWS\_CANIF\_00797]** d Configuration of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-122-1): If [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-186-1) is set to CAN\_SM, [CanIfDispatchUserClearTrcvWufFlagIndicationName](#page-185-0) must be

**[SWS\_CANIF\_00798]** d Configuration of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-122-1): If [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-186-1) is set to CDD, the name of the service has to be configurable via parameter [CanIfDispatchUserClearTr-](#page-185-0)

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId, for which this func-

— AUTOSAR CONFIDENTIAL —

<span id="page-123-1"></span>tion was called.

Document ID 012: AUTOSAR\_SWS\_CANInterface

if [CanIf](#page-12-1) supports this service (False: not supported, True: supported) c*()*

CanSM\_ClearTrcvWufFlagIndication. c*()*

<span id="page-123-0"></span>**8.6.3.8 <User\_CheckTrcvWakeFlagIndication>**

)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Parameters (inout):** None

124 of 212

*Service name:* <User\_CheckTrcvWakeFlagIndication>

*Syntax:* void <User\_CheckTrcvWakeFlagIndication>( uint8 TransceiverId

[cvWufFlagIndicationName](#page-185-0). c*()*

**[SWS\_CANIF\_00814]** d

interrupt level (interrupt mode) or on task level (polling mode).

c*()*

equals True. c*()*

equals True. c*()*

Specification of CAN State Manager]).

**Parameters (out):** None **Return value:** None

Specification of CAN State Manager]).

c*()*

equals True. c*()*

equals True. c*()*

*Description:* This service indicates that the wake up flag in the CAN transceiver is set.

**Table 8.49: <User\_CheckTrcvWakeFlagIndication>**

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: The call context of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-123-1) is either on

Note: The callback service [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-123-1) is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

**[SWS\_CANIF\_00800]** d Configuration of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-123-1): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00759\]](#page-107-2)), has to be configurable by [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-184-0) (see *ECUC\_CanIf\_00792*) if CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*)

**[SWS\_CANIF\_00801]** d Configuration of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-123-1): The name of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-123-1) shall be configurable by [CanIfDispatchUserCheckTrcvWakeFlagIndicationName](#page-184-1) (see *ECUC\_CanIf\_00791*) if CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*)

**[SWS\_CANIF\_00802]** d Configuration of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-123-1): It shall be configurable by CANIF\_PUBLIC\_PN\_SUPPORT (see *ECUC\_CanIf\_00772*),

**[SWS\_CANIF\_00803]** d Configuration of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-123-1): If [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-184-0) is set to CAN\_SM, [CanIfDispatchUserCheckTrcvWakeFlagIndicationName](#page-184-1) must

**[SWS\_CANIF\_00804]** d Configuration of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-123-1): If [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-184-0) is set to CDD, the name of the service has to be configurable via parameter [CanIfDis-](#page-184-1)

— AUTOSAR CONFIDENTIAL —

<span id="page-124-1"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

if [CanIf](#page-12-1) supports this service (False: not supported, True: supported) c*()*

be CanSM\_CheckTrcvWakeFlagIndication. c*()*

<span id="page-124-0"></span>**8.6.3.9 <User\_ControllerModeIndication>**

*Service name:* <User\_ControllerModeIndication>

**[SWS\_CANIF\_00687]** d

125 of 212

[patchUserCheckTrcvWakeFlagIndicationName](#page-184-1). c*()*

interrupt level (interrupt mode) or on task level (polling mode).

This function is called in CanIf\_CheckTrcvWakeFlagIndication.

CAN controller, at which a controller state transition

*Syntax:* void <User\_ControllerModeIndication>( uint8 ControllerId,

)

Note: The upper layer module provides the Service ID.

ControllerMode of [<User\\_ControllerModeIndication>\(\)](#page-124-1).

Note: For different upper layer users different service names shall be used.

Specification of CAN State Manager]).

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

(polling mode).

<span id="page-125-0"></span>126 of 212

Can\_ControllerStateType ControllerMode

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

*Description:* This service indicates a CAN controller state transition to the correspond-

**Table 8.50: <User\_ControllerModeIndication>**

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: The [CanIf](#page-12-1) calls this callback service. It is implemented by the configured upper layer module. It is called in case of a *state transition notification* via [CanIf\\_ControllerModeIndication\(\)](#page-108-2) of the [CanDrv](#page-12-5). The delivered parameter ControllerId of the service [CanIf\\_ControllerModeIndication\(\)](#page-108-2) is passed to the upper layer module. The delivered parameter ControllerMode of the service [CanIf\\_ControllerModeIndication\(\)](#page-108-2) is mapped to the appropriate parameter

Note: The call context of [<User\\_ControllerModeIndication>\(\)](#page-124-1) is on task level

Note: The callback service [<User\\_ControllerModeIndication>\(\)](#page-124-1) is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

**[SWS\_CANIF\_00689]** d Configuration of [<User\\_ControllerModeIndication>\(\)](#page-124-1): The upper layer module which provides this callback service has to be configured by CANIF\_USERCONTROLLERMODEINDICATION\_UL (see *ECUC\_CanIf\_00684*). c*()*

**[SWS\_CANIF\_00690]** d Configuration of [<User\\_ControllerModeIndication>\(\)](#page-124-1): The name of [<User\\_ControllerModeIndication>\(\)](#page-124-1) which is called by [CanIf](#page-12-1) shall be configured for [CanIf](#page-12-1) by parameter [CanIfDispatchUserCtrlModeIndi](#page-188-1)[cationName](#page-188-1) (see *ECUC\_CanIf\_00683*). This is only necessary if *state transition notifications* are configured via [CanIfDispatchUserCtrlModeIndicationUL](#page-189-0). c*()*

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

occurred. ControllerMode Notified CAN controller mode

ing upper layer module (mainly the CAN State Manager module).

**[SWS\_CANIF\_00691]** d Configuration of [<User\\_ControllerModeIndication>\(\)](#page-124-1): If [CanIfDispatchUserCtrlModeIndicationUL](#page-189-0) is set to CAN\_SM, [CanIfDispatchUserCtrlModeIndicationName](#page-188-1) must be

<span id="page-126-1"></span>**[SWS\_CANIF\_00692]** d Configuration of [<User\\_ControllerModeIndication>\(\)](#page-124-1): If [CanIfDispatchUserCtrlModeIndicationUL](#page-189-0) is set to CDD the name of the function has to be configured via parameter [CanIfDispatchUserCtrlModeIndi-](#page-188-1)

CanTrcv\_TrcvModeType TransceiverMode

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId which is assigned to

TransceiverMode Notified CAN transceiver mode

*Description:* This service indicates a CAN transceiver state transition to the corre-

**Table 8.51: <User\_TrcvModeIndication>**

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: The [CanIf](#page-12-1) calls this callback service. It is implemented by the configured upper layer module. It is called in case of a *state transition notification* via [CanIf\\_TrcvModeIndication\(\)](#page-109-1) of the [CanTrcv](#page-12-14). The delivered parameter Transceiver of the service [CanIf\\_TrcvModeIndication\(\)](#page-109-1) is mapped (as configured) to the appropriate parameter TransceiverId which will be passed to the upper layer module. The delivered parameter TransceiverMode of the service [CanIf\\_TrcvModeIndication\(\)](#page-109-1) is mapped to the appropriate parameter

— AUTOSAR CONFIDENTIAL —

sition occurred.

sponding upper layer module (mainly the CAN State Manager module).

<span id="page-126-2"></span>a CAN transceiver, at which a transceiver state tran-

Document ID 012: AUTOSAR\_SWS\_CANInterface

CanSM\_ControllerModeIndication. c*()*

<span id="page-126-0"></span>**8.6.3.10 <User\_TrcvModeIndication>**

*Service name:* <User\_TrcvModeIndication>

)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

127 of 212

*Syntax:* void <User\_TrcvModeIndication>(

Note: The upper layer module provides the Service ID.

TransceiverMode of [<User\\_TrcvModeIndication>\(\)](#page-126-2).

Note: For different upper layer users different service names shall be used.

Specification of CAN State Manager]).

uint8 TransceiverId,

[cationName](#page-188-1). c*()*

**[SWS\_CANIF\_00693]** d

**[SWS\_CANIF\_00694]** d Caveats of [<User\\_TrcvModeIndication>\(\)](#page-126-2):

• This callback service is in general re-entrant for multiple [CAN Transceiver](#page-12-14) us-

**[SWS\_CANIF\_00695]** d Configuration of [<User\\_TrcvModeIndication>\(\)](#page-126-2): The upper layer module which provides this callback service has to be configured by [Can-](#page-190-0)

• If no upper layer modules are configured for *transceiver mode indications* using [<User\\_TrcvModeIndication>\(\)](#page-126-2), no *transceiver mode indication* needs to be configured. [CanIfDispatchUserTrcvModeIndicationUL](#page-190-0) needs not to be

is not configured, see *ECUC\_CanIf\_00273*), [CanIfDispatchUserTrcvMod-](#page-190-0)

If no upper layer modules are configured for *state transition notifications* using [<User\\_TrcvModeIndication>\(\)](#page-126-2), no *state transition notification* needs to be con-

**[SWS\_CANIF\_00696]** d Configuration of [<User\\_TrcvModeIndication>\(\)](#page-126-2): The name of [<User\\_TrcvModeIndication>\(\)](#page-126-2) which will be called by [CanIf](#page-12-1) shall be configured for [CanIf](#page-12-1) by parameter [CanIfDispatchUserTrcvModeIndication-](#page-189-1)[Name](#page-189-1) (see *ECUC\_CanIf\_00685*). This is only necessary if *state transition notifications*

<span id="page-127-0"></span>**[SWS\_CANIF\_00697]** d Configuration of [<User\\_TrcvModeIndication>\(\)](#page-126-2): If [CanIfDispatchUserTrcvModeIndicationUL](#page-190-0) is set to CAN\_SM, [CanIfDispatchUserTrcvModeIndicationName](#page-189-1) must be

<span id="page-127-1"></span>**[SWS\_CANIF\_00698]** d Configuration of [<User\\_TrcvModeIndication>\(\)](#page-126-2): If [Can-](#page-190-0)[IfDispatchUserTrcvModeIndicationUL](#page-190-0) is set to CDD the name of the API has to be configured via parameter [CanIfDispatchUserTrcvModeIndicationName](#page-189-1).

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

are configured via [CanIfDispatchUserTrcvModeIndicationUL](#page-190-0). c*()*

• If transceivers are not supported (CanInterfaceTransceiverDriverConfiguration

[IfDispatchUserTrcvModeIndicationUL](#page-190-0) (see *ECUC\_CanIf\_00686*), but:

• The [CanTrcv](#page-12-14) must be initialized after *Power ON*.

age, but not for the same [CAN Transceiver](#page-12-14).

[eIndicationUL](#page-190-0) is not configurable.

CanSM\_TransceiverModeIndication. c*()*

c*()*

c*()*

c*()*

128 of 212

figured.

configured.

• The call context is either on task level (*polling mode*).

> «Peripheral» CanController

Copy L-PDU into CAN Hardware() Copy L-PDU into CAN Hardware()

<span id="page-128-0"></span>**9 Sequence diagrams**

CanIf User «module»

[CAN controller hardware object is free]

[CAN controller hardware object is busy]

**E\_OK from Can\_Write**

**CAN\_BUSY from Can\_Write**

**service**

**service**

129 of 212

alt CAN Controller

SchM

CanIf\_Transmit()

**Activity Description**

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

<span id="page-128-1"></span>**9.1 Transmit request (single CAN Driver)**

The following sequence diagrams show the interactions between [CanIf](#page-12-1) and [CanDrv](#page-12-5).

«module» CanIf

const Can\_PduType\*)

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Can\_Write()

Can\_Write()

**Figure 9.1: Transmission request with a single CAN Driver**

**Transmission request** The upper layer initiates a transmit request via the service

**Start transmission** [CanIf\\_Transmit\(\)](#page-80-3) requests a transmission and calls the

**Hardware request** Can\_Write() writes all [L-PDU](#page-12-4) data in the [CAN Hardware](#page-12-22) (if it is

returns CAN\_BUSY to [CanIf](#page-12-1). **Copying into the buffer** The [L-PDU](#page-12-4) of the rejected transmit request will be inserted in the

— AUTOSAR CONFIDENTIAL —

**E\_OK from [CanIf](#page-12-1)** [CanIf\\_Transmit\(\)](#page-80-3) returns E\_OK to the upper layer.

\*SduDataPtr.

the [HTH](#page-12-17).

Insert L-PDU in transmit buffer()

[CanIf\\_Transmit\(\)](#page-80-3). The parameter CanTxPduId identifies the

The second parameter \*PduInfoPtr is a pointer on the structure

[CanDrv](#page-12-5) service Can\_Write() with corresponding processing of

If [CanDrv](#page-12-5) detects, there are no free hardware objects available, it

Document ID 012: AUTOSAR\_SWS\_CANInterface

transmit buffer of [CanIf](#page-12-1) until the next transmit confirmation.

requested [L-SDU](#page-12-3). The service performs following steps:

• definition of the [CAN Controller](#page-12-2) to be used

with transmit [L-SDU](#page-12-3) related data such as SduLength and

free) and sets the hardware request for transmission.

Can\_Write() returns E\_OK to [CanIf\\_Transmit\(\)](#page-80-3).

• validation of the input parameter

«module» Can

> Can\_99\_Ext2 :Can

«Peripheral» CanController B :CanController

Copy L-PDU in CAN Hardware B() Copy L-PDU in CAN Hardware B()

<span id="page-129-0"></span>**9.2 Transmit request (multiple CAN Drivers)**

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const Can\_PduType\*)

CanIf

const Can\_PduType\*)

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Can\_Write()

Can\_Write()

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Can\_Write()

Can\_Write()

Insert L-PDU in transmit buffer()

**Figure 9.2: Transmission request with multiple CAN Drivers**

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

Can\_99\_Ext1 :Can

Insert L-PDU in transmit buffer()

«Peripheral» CanController A :CanController

Copy L-PDU in CAN Hardware A() Copy L-PDU in CAN Hardware A()

CanIf User «module»

«module» SchM

alt CAN Controller A/B [CAN Controller A used]

> alt CAN Controller A hardware status [CAN controller hardware object is free]

[CAN controller hardware object in busy]

CanIf\_Transmit()

[CAN Controller B used]

alt CAN Controller B hardware status [CAN Conroller hardware object is free]

[CAN controller hardware object is busy]

First transmit request:

130 of 212

CanIf\_Transmit()

**Activity Description**

**E\_OK from Can\_Write**

**CAN\_BUSY from Can\_Write**

Second transmit request:

**E\_OK from Can\_Write**

**CAN\_BUSY from Can\_Write**

**service**

**service**

131 of 212

**Activity Description**

**service**

**service**

**Transmission request A** The upper layer initiates a transmit request via the service

Can\_99\_Ext1)

**Start transmission** [CanIf\\_Transmit\(\)](#page-80-3) requests a transmission and calls the

**Hardware request** Can\_Write\_99\_Ext1() writes all [L-PDU](#page-12-4) data in the [CAN](#page-12-22)

request for transmission.

**E\_OK from [CanIf](#page-12-1)** [CanIf\\_Transmit\(\)](#page-80-3) returns E\_OK to the upper layer.

**Transmission request B** The upper layer initiates a transmit request via the service

Can\_99\_Ext2)

**Start transmission** [CanIf\\_Transmit\(\)](#page-80-3) starts a transmission and calls the [CanDrv](#page-12-5)

**Copying into the buffer** The [L-PDU](#page-12-4) of the rejected transmit request will be inserted in the

— AUTOSAR CONFIDENTIAL —

**Hardware request** Can\_Write\_99\_Ext2() writes all [L-PDU](#page-12-4) data in the [CAN](#page-12-22)

request for transmission.

**E\_OK from [CanIf](#page-12-1)** [CanIf\\_Transmit\(\)](#page-80-3) returns E\_OK to the upper layer.

corresponding processing of the [HTH](#page-12-17).

\*SduDataPtr.

**Copying into the buffer** The [L-PDU](#page-12-4) of the rejected transmit request will be inserted in the

corresponding processing of the [HTH](#page-12-17).

\*SduDataPtr.

[CanIf\\_Transmit\(\)](#page-80-3). The parameter CanTxPduId identifies the

• definition of the [CAN Controller](#page-12-2) to be used (here:

with transmit [L-SDU](#page-12-3) related data such as SduLength and

[CanDrv](#page-12-5) Can\_99\_Ext1 service Can\_Write\_99\_Ext1() with

[Hardware](#page-12-22) of Controller A (if it is free) and sets the hardware

If [CanDrv](#page-12-5) Can\_99\_Ext1 detects, there are no free hardware

transmit buffers of [CanIf](#page-12-1) until the next transmit confirmation.

[CanIf\\_Transmit\(\)](#page-80-3). The parameter CanTxPduId identifies the

• definition of the [CAN Controller](#page-12-2) to be used (here:

with transmit [L-SDU](#page-12-3) related data such as SduLength and

[Hardware](#page-12-22) of Controller B (if it is free) and sets the hardware

If [CanDrv](#page-12-5) Can\_99\_Ext2 detects, there are no free hardware

transmit buffers of [CanIf](#page-12-1) until the next transmit confirmation.

Document ID 012: AUTOSAR\_SWS\_CANInterface

objects available, it returns CAN\_BUSY to [CanIf](#page-12-1).

Can\_Write\_99\_Ext2() returns E\_OK to [CanIf\\_Transmit\(\)](#page-80-3).

Can\_99\_Ext2 service Can\_Write\_99\_Ext2() with

The second parameter \*PduInfoPtr is a pointer on the structure

requested [L-SDU](#page-12-3). The service performs following steps:

• validation of the input parameter

objects available, it returns CAN\_BUSY to [CanIf](#page-12-1).

Can\_Write\_99\_Ext1() returns E\_OK to [CanIf\\_Transmit\(\)](#page-80-3).

The second parameter \*PduInfoPtr is a pointer on the structure

requested [L-SDU](#page-12-3). The service performs following steps:

• validation of the input parameter

CanController

«module» Can

the receiving [CAN Controller](#page-12-2) and triggers the transmit interrupt.

parameter CanTxPduId specifies the [L-PDU](#page-12-4) previously sent by

[CanDrv](#page-12-5) must store the all in [HTH](#page-12-17)s pending [L-PDU](#page-12-4) Ids in an array organized per [HTH](#page-12-17) to avoid new search of the [L-PDU](#page-12-4) ID for call of

[<User\\_TxConfirmation>\(id, E\\_OK\)](#page-115-1). It signals a successful

Transmit Interrupt()

Transmit Interrupt()

<span id="page-131-0"></span>**9.3 Transmit confirmation (interrupt mode)**

<User\_TxConfirmation>(PduIdType, Std\_ReturnType)

<User\_TxConfirmation>()

**Activity Description**

132 of 212

«module» CanIf

CanIf User «Peripheral»

CanIf\_TxConfirmation(PduIdType)

CanIf\_TxConfirmation()

**Figure 9.3: Transmit confirmation interrupt driven**

**Transmit interrupt** The acknowledged CAN frame signals a successful transmission to

**Confirmation to [CanIf](#page-12-1)** [CanDrv](#page-12-5) calls the service [CanIf\\_TxConfirmation\(\)](#page-101-2). The

[CanIf\\_TxConfirmation\(\)](#page-101-2). **Confirmation to upper layer** Calling of the corresponding upper layer confirmation service

[L-SDU](#page-12-3) transmission to the upper layer.

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

Can\_Write().

> Check for pending TX confirmations() Check for pending TX confirmations()

«Peripheral» CanController

«module» Can

CanIf\_TxConfirmation(PduIdType)

CanIf\_TxConfirmation()

Can\_MainFunction\_Write() checks the underlying [CAN](#page-12-2) [Controller](#page-12-2)(s) about pending transmit confirmations of

parameter CanTxPduId specifies the [L-PDU](#page-12-4) previously sent by

[CanDrv](#page-12-5) must store the all in [HTH](#page-12-17)s pending [L-PDU](#page-12-4) Ids in an array organized per [HTH](#page-12-17) to avoid new search of the [L-PDU](#page-12-4) ID for call of

[<User\\_TxConfirmation>\(id, E\\_OK\)](#page-115-1). It signals a successful

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-132-0"></span>**9.4 Transmit confirmation (polling mode)**

Can\_MainFunction\_Write()

<User\_TxConfirmation>(PduIdType, Std\_ReturnType)

<User\_TxConfirmation>()

Can\_MainFunction\_Write()

Scheduler.

Can\_Write().

**Figure 9.4: Transmit confirmation polling driven**

**Cyclic Task [CanDrv](#page-12-5)** The service Can\_MainFunction\_Write() is called by the BSW

[CanIf\\_TxConfirmation\(\)](#page-101-2). **Confirmation to upper layer** Calling of the corresponding upper layer confirmation service

[L-SDU](#page-12-3) transmission to the upper layer.

— AUTOSAR CONFIDENTIAL —

previously succeeded transmit events. **Transmit Confirmation** The acknowledged CAN frame signals a successful transmission to the sending [CAN Controller](#page-12-2). **Confirmation to [CanIf](#page-12-1)** [CanDrv](#page-12-5) calls the service [CanIf\\_TxConfirmation\(\)](#page-101-2). The

«module» CanIf

CanIf User

alt Pending Tx confirmation [Tx confirmation is pending ]

[No Tx confirmation is pending]

**Activity Description**

**Check for pending transmit**

**confirmations**

133 of 212

BSW Scheduler

loop Cyclic Task of Interface

«module» Can

Interrupt() CanIf\_TxConfirmation(PduIdType)

Can\_HwHandleType, const Can\_PduType\*) Write L-PDU into CAN

Remove L-PDU successfully requested for transmission from transmit buffer()

CanIf\_TxConfirmation()

**Figure 9.5: Transmit confirmation with buffering**

**Transmit interrupt** Acknowledged CAN frame signals successful transmission to

**Confirmation to [CanIf](#page-12-1)** [CanDrv](#page-12-5) calls service [CanIf\\_TxConfirmation\(\)](#page-101-2). Parameter

**Check of transmit buffers** The transmit buffers of [CanIf](#page-12-1) checked, whether a pending [L-PDU](#page-12-4)

transmission buffers by [CanIf](#page-12-1).

[L-SDU](#page-12-3) transmission to the upper layer.

— AUTOSAR CONFIDENTIAL —

is stored or not.

Hardware() Can\_Write()

receiving [CAN Controller](#page-12-2) and triggers transmit interrupt.

CanTxPduId specifies the [L-PDU](#page-12-4) previously transmitted by Can\_Write(). [CanDrv](#page-12-5) must store the all in [HTH](#page-12-17)s pending [L-PDU](#page-12-4) Ids in an array organized per [HTH](#page-12-17) to avoid new search of the

In case of pending [L-PDU](#page-12-4)s in the transmit buffers the highest priority order the latest [L-PDU](#page-12-4) is requested for transmission by Can\_Write(). It signals a successful [L-PDU](#page-12-4) transmission to the upper layer. Thus Can\_Write() can be called re-entrant.

The [L-PDU](#page-12-4) pending for transmission is removed from the

Calling of the corresponding upper layer confirmation service [<User\\_TxConfirmation>\(id, E\\_OK\)](#page-115-1). It signals a successful

Document ID 012: AUTOSAR\_SWS\_CANInterface

[L-PDU](#page-12-4) ID for call of [CanIf\\_TxConfirmation\(\)](#page-101-2).

check transmit buffers for other pending L-PDU() Transmit Confirmation

Transmit Confirmation Interrupt()

Hardware() Write L-PDU into CAN

«Peripheral» CanController

<span id="page-133-0"></span>**9.5 Transmit confirmation (with buffering)**

«module» SchM

alt Transmit Buffering [Buffer is filled]

[Buffer is empty]

<User\_TxConfirmation>(PduIdType, Std\_ReturnType) <User\_TxConfirmation>()

**Activity Description**

**Transmit request passed to**

**Remove transmitted [L-PDU](#page-12-4) from transmit buffers**

**Confirmation to the upper**

**[CanDrv](#page-12-5)**

**layer**

134 of 212

CanIf User

«module» CanIf

Can\_Write(Std\_ReturnType,

Copy L-PDU into CAN Hardware()

Transmit Interrupt()

«module» Can

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

const Can\_PduType\*)

Can\_Write()

Can\_Write()

CanIf\_TxConfirmation(PduIdType)

Dummy API: Can\_CancelTransmit()

Document ID 012: AUTOSAR\_SWS\_CANInterface

Insert L-PDU in transmit buffer()

«module» CanIf

[CAN controller hardware object is free]

[CAN controller hardware object is busy]

alt CAN controller

const PduInfoType\*)

PduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

CanIf\_Transmit(Std\_ReturnType, PduIdType,

«module» PduR

PduR\_ComTransmit(Std\_ReturnType, PduIdType,

const PduInfoType\*)

«Peripheral» CanController

<span id="page-134-0"></span>**9.6 Transmit Cancelation**

Com\_MainFunctionTx()

alt Transmission [Successful]

[Pending - Timeout Occured]

[TRUE]

[TRUE]

[TRUE]

[FALSE]

135 of 212

[FALSE]

[FALSE]

opt Pre-Compile Switch [Com\_CancelTransmitSupport]

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

opt Pre-Compile Switch [PduR\_CancelTransmitSupport]

opt Pre-Compile Switch [CanIf\_CancelTransmitSupport]

Tcom: Timer expired()

Std\_ReturnType)

PduR\_ComCancelTransmit(PduIdType,

Tcom: Activate timeout supervision()

Tcom: Stop timeout supervision()

If TURNED OFF, no code is compiled. Same timeout handling as in OSEK COM

**Figure 9.6: Transmit Cancelation**

— AUTOSAR CONFIDENTIAL —

CanIf\_CancelTransmit(PduIdType,

Std\_ReturnType)

«module» SchM

«module» Com

**Activity Description**

**Transmission request to**

**Transmission request to**

**Transmission request to**

**Transmission request to**

**CAN\_BUSY from Can\_Write**

Transmit confirmation interrupt driven:

Cancellation confirmation notification:

136 of 212

**Activity Description**

**E\_OK from Can\_Write**

**[PduR](#page-12-6)**

**[CanIf](#page-12-1)**

**[CanDrv](#page-12-5)**

**service**

**service**

**the hardware**

**Starting Timeout supervision**

**Call of scheduled Function** Com\_MainFunctionTx() will be called cyclic by [SchM](#page-12-15).

\*SduDataPtr.

**E\_OK from [CanIf](#page-12-1)** [CanIf\\_Transmit\(\)](#page-80-3) returns E\_OK to the PduR. **E\_OK from [PduR](#page-12-6)** PduR\_ComTransmit() returns E\_OK to COM.

**E\_OK from COM** The Com\_MainFunctionTx() returns E\_OK to [SchM](#page-12-15).

transmit interrupt.

COM, is stopped.

**Transmit interrupt** If it appears, the acknowledged CAN frame signals a successful

**Confirmation to [CanIf](#page-12-1)** [CanDrv](#page-12-5) calls service [CanIf\\_TxConfirmation\(\)](#page-101-2). Parameter

**Confirmation to [PduR](#page-12-6)** [CanIf](#page-12-1) calls the service PduR\_CanIfTxConfirmation(id,

corresponding ComTxPduId.

**Confirmation to COM** [PduR](#page-12-6) informs COM about the successful [L-PDU](#page-12-4) transmission via

— AUTOSAR CONFIDENTIAL —

returns CAN\_BUSY to [CanIf](#page-12-1). **Copying into the buffer** The [L-PDU](#page-12-4) of the rejected transmit request will be inserted in the

for the successful transmission will arrive.

the [HTH](#page-12-17).

Within cyclic called Com\_MainFunctionTx() a transmission

[PduR](#page-12-6) passes the transmit request via [CanIf\\_Transmit\(\)](#page-80-3) to [CanIf](#page-12-1). The parameter CanTxPduId identifies the requested

request through [PduR](#page-12-6) arises: PduR\_ComTransmit()

• definition of the [CAN Controller](#page-12-2) to be used

with transmit [L-SDU](#page-12-3) related data such as SduLength and

[CanIf\\_Transmit\(\)](#page-80-3) requests a transmission and calls the [CanDrv](#page-12-5) service Can\_Write() with corresponding processing of

free) and sets the hardware request for transmission.

Can\_Write() returns E\_OK to [CanIf\\_Transmit\(\)](#page-80-3).

The second parameter \*PduInfoPtr is a pointer on the structure

Can\_Write() writes all [L-PDU](#page-12-4) data in the [CAN Hardware](#page-12-22) (if it is

If [CanDrv](#page-12-5) detects, there are no free hardware objects available, it

[PduR](#page-12-6) starts a timeout supervision which checks if a confirmation

transmission to the receiving [CAN Controller](#page-12-2) and triggers the

Can\_Write(). [CanDrv](#page-12-5) must store the all in [HTH](#page-12-17)s pending [L-PDU](#page-12-4) Ids in an array organized per [HTH](#page-12-17) to avoid new search of the

If this happened, the timeout supervision, which has been started after the successful request for transmission has been signaled to

Document ID 012: AUTOSAR\_SWS\_CANInterface

CanTxPduId specifies the [L-PDU](#page-12-4) previously sent by

[L-PDU](#page-12-4) ID for call of [CanIf\\_TxConfirmation\(\)](#page-101-2).

the API Com\_TxConfirmation(id, E\_OK) with the

E\_OK) with the corresponding CanTxPduId.

transmit buffer of [CanIf](#page-12-1) until the next transmit confirmation.

[L-SDU](#page-12-3). The service performs following steps: • validation of the input parameter

> «module» Can

Pass pointer to HW object

Can\_HwHandleType, const Can\_PduType\*)

CanIf\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

Queue transmit request

Document ID 012: AUTOSAR\_SWS\_CANInterface

Can\_Write()

CanIf\_TriggerTransmit() Can\_Write()

**Activity Description**

If Com\_CancelTransmitSupport, PduR\_CancelTransmitSupport and

PduR returns E\_NOT\_OK to COM.

expired.

E\_NOT\_OK to [PduR](#page-12-6).

CanIfUser «module»

CanIf\_Transmit(Std\_ReturnType,

alt Controller HW Status [Controller HW object free]

<CainIfUser>\_CanIfTriggerTransmit(Std\_ReturnType,

PduIdType, PduInfoType\*)

[Controller HW object busy]

CanIf\_Transmit()

**Figure 9.7: Trigger Transmit Request**

— AUTOSAR CONFIDENTIAL —

CanIf\_CancelTransmitSupport are activated, the API PduR\_ComCancelTransmit() is called by COM with the

If [PduR](#page-12-6) passes the transmit cancellation via the service [CanIf\\_CancelTransmit\(\)](#page-82-4) to [CanIf](#page-12-1). The parameter

CanIf

PduIdType, const PduInfoType\*) Can\_Write(Std\_ReturnType,

The dummy function [CanIf\\_CancelTransmit\(\)](#page-82-4) returns

CanTxPduId identifies the requested [L-PDU](#page-12-4).

corresponding parameter ComTxPduId e.g. after a timer has been

**Transmit cancellation to**

**Transmit cancellation to**

**[CanIf\\_CancelTransmit](#page-82-4)**

**PduR\_ComCancelTransmit**

<span id="page-136-0"></span>**9.7 Trigger Transmit Request**

Copy L-Pdu into CAN hardware Copy L-PDU into CAN hardware

**[PduR](#page-12-6)**

**[CanIf](#page-12-1)**

**E\_NOT\_OK from**

**E\_NOT\_OK from**

«peripheral» CanController

**Activity Description**

**E\_OK from Can\_Write()**

**Queuing of transmission**

**service**

**request**

138 of 212

**CAN\_BUSY from Can\_Write() service**

**Transmission request** The upper layer initiates a transmit request via the service

**Start transmission** [CanIf\\_Transmit\(\)](#page-80-3) requests a transmission and calls the

**Trigger transmission** If the CAN hardware is free Can\_Write() requests the SDU data

returns CAN\_BUSY to [CanIf](#page-12-1).

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

confirmation.

**E\_OK from [CanIf](#page-12-1)** [CanIf\\_Transmit\(\)](#page-80-3) returns E\_OK to the upper layer.

the [HTH](#page-12-17).

[CanIf\\_Transmit\(\)](#page-80-3). The parameter CanTxPduId identifies the

The second parameter \*PduInfoPtr is a pointer to the structure with the size (SduLength) of the [L-SDU](#page-12-3) to be transmitted. The actual SDU data has not been passed by the upper layer. Hence,

[CanDrv](#page-12-5) service Can\_Write() with corresponding processing of

from [CanIf](#page-12-1) by its service [CanIf\\_TriggerTransmit\(\)](#page-100-3) passing the [L-SDU](#page-12-3)s corresponding ID and a pointer to the CAN hardware's

corresponding upper layer (CanIfUser). [CanIf](#page-12-1) passes the buffer pointer received by [CanDrv](#page-12-5). The CanIfUser finally copies the SDU data to the buffer provided by [CanIf](#page-12-1) (the CAN hardware buffer) and returns status and number of bytes effectively written.

If [CanDrv](#page-12-5) detects, there are no free hardware objects available, it

The [Transmit Request](#page-13-0) for the [L-PDU](#page-12-4), which has been rejected

buffer. [CanIf](#page-12-1) forwards the trigger transmit request to the

Can\_Write() returns E\_OK to [CanIf\\_Transmit\(\)](#page-80-3).

by [CanDrv](#page-12-5), is queued by [CanIf](#page-12-1) until the next transmit

requested [L-SDU](#page-12-3). The service performs following steps:

• definition of the [CAN Controller](#page-12-2) to be used

• validation of the input parameter

the pointer \*SduDataPtr points to NULL.

CanController

Receive Interrupt() Invalidation of hardware object() Invalidation of hardware object()

Validation of hardware object()

Validation of hardware object()

Document ID 012: AUTOSAR\_SWS\_CANInterface

Receive Interrupt()

The CPU ([CanDrv](#page-12-5)) get exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data

Copy received L-PDU into temporary buffer() Copy received L-PDU into temporary buffer()

<span id="page-138-0"></span>**9.8 Receive indication (interrupt mode)**

Data Length Check and software filtering are only performed, if enabled (configuration)

<User\_RxIndication>(PduIdType, const PduInfoType\*)

alt Temporary buffer usage

**Invalidation of CAN hardware object, provide CPU access to CAN**

**mailbox**

139 of 212

[Temp. buffer used = Data normalization necessary]

[Temp. buffer not used = Data normalization not necessary]

<User\_RxIndication>()

**Activity Description**

«module» CanIf

CanIf User «Peripheral»

alt Temporary buffer usage

Exemplary call: parameters differ for User=CanTp

> Copy Data() Copy Data()

CanIf\_RxIndication()

**Figure 9.8: Receive indication interrupt driven**

— AUTOSAR CONFIDENTIAL —

**Receive Interrupt** The [CAN Controller](#page-12-2) indicates a successful reception and triggers a receive interrupt.

were received.

CanIf\_RxIndication(const Can\_HwType\*,

Software filtering (optional) and L-PDU assignment [CAN L-PDU ID was found]: Data Length Check (optional)

const PduInfoType\*)

Copy Data() Copy Data()

[Temp. buffer used = Data normalization necessary]

[Temp. buffer not used = Data normalization not necessary]

«module» Can

**Buffering, normalizing** The [L-PDU](#page-12-4) is normalized and is buffered in the temporary buffer

**Software Filtering** The Software Filtering checks, whether the received [L-PDU](#page-12-4) will be

**Data Length Check** If the [L-PDU](#page-12-4) is found, the Data Length of the received [L-PDU](#page-12-4) is

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

received [L-PDU](#page-12-4).

[L-SDU](#page-12-3).

buffer.

**Receive Indication to the**

**Validation of CAN hardware object, allow access of [CAN](#page-12-2)**

**[Controller](#page-12-2) to CAN**

**upper layer**

**mailbox**

140 of 212

necessary. **Indication to [CanIf](#page-12-1)** The reception is indicated to [CanIf](#page-12-1) by calling of

located in [CanDrv](#page-12-5). Each [CanDrv](#page-12-5) owns such a temporary buffer for every [Physical Channel](#page-13-6) only if normalizing of the data is

[CanIf\\_RxIndication\(\)](#page-103-5). The [HRH](#page-12-18) specifies the CAN RAM [Hardware Object](#page-13-2) and the corresponding [CAN Controller](#page-12-2), which contains the received [L-PDU](#page-12-4). The temporary buffer is referenced to [CanIf](#page-12-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-12-4) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-12-3), the second parameter is the reference on the temporary buffer within the

During is execution of this service the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-12-2) access.

The [CAN Controller](#page-12-2) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

> Check for pending Rx indication()

Invalidation of hardware

Copy received L-PDU into temporary buffer()

Validation of hardware

object()

Document ID 012: AUTOSAR\_SWS\_CANInterface

object()

«module» Can

«Peripheral» CanController

<span id="page-140-0"></span>**9.9 Receive indication (polling mode)**

«module» CanIf

alt Temporary buffer usage

Can\_MainFunction\_Read()

Data Length Check and software filtering are only performed, if enabled (configuration)

<User\_RxIndication>(PduIdType, const PduInfoType\*)

[Temp. buffer used = Data normalization necessary]

<User\_RxIndication>()

[Temp. buffer not used = Data normalization not necessary]

Can\_MainFunction\_Read()

alt Temporary buffer usage

[Temp. buffer used = Data normalization necessary]

[Temp. buffer not used = Data normalization not necessary]

const PduInfoType\*)

Copy data()

Copy data()

CanIf\_RxIndication()

**Figure 9.9: Receive indication polling driven**

— AUTOSAR CONFIDENTIAL —

CanIf\_RxIndication(const Can\_HwType\*,

Software filtering (optional) and L-PDU assignment

[CAN L-PDU ID was found]: Data Length Check (optional)

> Exemplary call: parameters differ for User=CanTp

CanIf User

alt Pending Rx indication [Rx indication pending]

[No Rx indication pending]

141 of 212

BSW Scheduler

loop Cyclic Task of Interface

**Activity Description**

**Check for new received**

**Receive Indication to the**

**Validation of CAN hardware object, allow access of [CAN](#page-12-2)**

**[Controller](#page-12-2) to CAN**

**upper layer**

**mailbox**

142 of 212

**Invalidation of CAN hardware object, provide CPU access to CAN**

**[L-PDU](#page-12-4)**

**mailbox**

**Cyclic Task [CanDrv](#page-12-5)** The service Can\_MainFunction\_Read() is called by the BSW

**Buffering, normalizing** In case of a new receive event the [L-PDU](#page-12-4) is normalized and is

if normalizing of the data is necessary.

**Software Filtering** The Software Filtering checks, whether the received [L-PDU](#page-12-4) will be

**Data Length Check** If the [L-PDU](#page-12-4) is found, the Data Length of the received [L-PDU](#page-12-4) is

— AUTOSAR CONFIDENTIAL —

Can\_MainFunction\_Read() checks the underlying [CAN](#page-12-2)

In case of a new receive event the CPU ([CanDrv](#page-12-5)) get exclusive access rights to the CAN mailbox or at least to the corresponding

buffered in the temporary buffer located in [CanDrv](#page-12-5). Each [CanDrv](#page-12-5) owns such a temporary buffer for every [Physical Channel](#page-13-6) only

[CanIf\\_RxIndication\(\)](#page-103-5). The [HRH](#page-12-18) specifies the CAN RAM [Hardware Object](#page-13-2) and the corresponding [CAN Controller](#page-12-2), which contains the received [L-PDU](#page-12-4). The temporary buffer is referenced to [CanIf](#page-12-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-12-4) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

If configured, the corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-12-3), the second parameter is the reference on the temporary buffer

During is execution of this service the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-12-2) access.

Document ID 012: AUTOSAR\_SWS\_CANInterface

The [CAN Controller](#page-12-2) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

[Controller](#page-12-2)(s) about new received [L-PDU](#page-12-4)s.

hardware object, where new data were received.

Scheduler.

**Indication to [CanIf](#page-12-1)** The reception is indicated to [CanIf](#page-12-1) by calling of

received [L-PDU](#page-12-4).

within the [L-SDU](#page-12-3).

buffer.

> «Peripheral» CanController

«module» Can

> Receive Interrupt() Invalidation of hardware

Invalidation of hardware

Validation of hardware

Validation of hardware

object()

object() Receive Interrupt()

object()

object()

<span id="page-142-0"></span>**9.10 Read received data**

CanIf User «module»

Notification is only performed, if enabled (configured)

<User\_RxIndication>()

CanIf\_ReadRxNotifStatus(CanIf\_NotifStatusType, PduIdType)

CanIf\_ReadRxNotifStatus()

CanIf\_ReadRxPduData(Std\_ReturnType, PduIdType,

CanIf\_ReadRxPduData()

**Activity Description**

<User\_RxIndication>(PduIdType, const PduInfoType\*)

Here no temporary buffer in CAN driver is used.

For transmit CAN L-PDUs, the service CanIf\_ReadNotifStatus returns the Confirmation flag status

PduInfoType\*)

**Invalidation of CAN hardware object, provide CPU access to CAN**

**mailbox**

143 of 212

Exemplary call: parameters differ for User=CanTp

«module» SchM

CanIf

CanIf\_RxIndication(const Can\_HwType\*,

[L-PDU reception in BasicCAN]: Software filtering and L-PDU

[CAN L-PDU ID was found]: Data Length Check()

buffer()

buffer()

CanIf\_RxIndication()

Read Indication flag()

Reset Indication flag()

Read data from CANIF Rx buffer()

The CPU ([CanDrv](#page-12-5)) get exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Figure 9.10: Read received data**

— AUTOSAR CONFIDENTIAL —

**Receive Interrupt** The [CAN Controller](#page-12-2) indicates a successful reception and triggers a receive interrupt.

were received.

Set Indication Flag()

Copy data to CANIF receive L-PDU

Copy data to CANIF receive L-PDU

const PduInfoType\*)

assignment()

**Buffering, normalizing** The [L-PDU](#page-12-4) is normalized and is buffered in the temporary buffer

**Software Filtering** The Software Filtering checks, whether the received [L-PDU](#page-12-4) will be

**Data Length Check** If the [L-PDU](#page-12-4) is found, the Data Length of the received [L-PDU](#page-12-4) is

**Copy data** The data is copied out of the CAN hardware into the receive [CAN](#page-12-4)

**Read indication status** Times later the upper layer can read the indication status by call of

**Reset indication status** Before [CanIf\\_ReadRxNotifStatus\(\)](#page-85-4) returns, the indication

**Read received data** Times later the upper layer can read the received data by call of [CanIf\\_ReadRxPduData\(\)](#page-83-2). **Read CanIf Rx buffer** [CanIf\\_ReadRxPduData\(\)](#page-83-2) reads the data from [CanIf](#page-12-1) Rx buffer. **E\_OK from [CanIf](#page-12-1)** If [CanIf\\_ReadRxPduData\(\)](#page-83-2) was successful, the request returns E\_OK with valid PduInfoPtr.

— AUTOSAR CONFIDENTIAL —

**Indication Flag** Set indication status flag for the received [L-PDU](#page-12-4) in [CanIf](#page-12-1).

received [L-PDU](#page-12-4).

access.

[L-SDU](#page-12-3).

buffer.

status is reset.

**Receive Indication to the**

**Validation of CAN hardware object, allow access of [CAN](#page-12-2)**

**[Controller](#page-12-2) to CAN**

**upper layer**

**mailbox**

144 of 212

necessary. **Indication to [CanIf](#page-12-1)** The reception is indicated to [CanIf](#page-12-1) by calling of

located in [CanDrv](#page-12-5). Each [CanDrv](#page-12-5) owns such a temporary buffer for every [Physical Channel](#page-13-6) only if normalizing of the data is

[CanIf\\_RxIndication\(\)](#page-103-5). The [HRH](#page-12-18) specifies the CAN RAM [Hardware Object](#page-13-2) and the corresponding [CAN Controller](#page-12-2), which contains the received [L-PDU](#page-12-4). The temporary buffer is referenced to [CanIf](#page-12-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-12-4) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

[L-PDU](#page-12-4) buffers in [CanIf](#page-12-1). During access the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-12-2)

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-12-3), the second parameter is the reference on the temporary buffer within the

The [CAN Controller](#page-12-2) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

[CanIf\\_ReadRxNotifStatus\(\)](#page-85-4). This service can also be used for transmit [L-PDU](#page-12-4)s. Then it return the confirmation status.

Document ID 012: AUTOSAR\_SWS\_CANInterface

> «Peripheral» CanController

CAN controller mode changes to START

Can\_MainFunction\_Mode() detects the successful mode transition to STARTED

request CAN controller mode transition to START()

CanIf\_ControllerModeIndication is called during Can\_SetControllerMode(). This happens if CAN controller transitions fast

CAN Driver module not even requests CAN controller to transition to START mode

Document ID 012: AUTOSAR\_SWS\_CANInterface

which results in a call of CanIf\_ControllerModeIndication()

enough.

«module» Can

Can\_MainFunction\_Mode()

Disable Wakeup interrupt, if supported()

<span id="page-144-0"></span>**9.11 Start CAN network**

alt CAN Controller Mode [STOPPED]

[STOPPED with direct indication]

Can\_ControllerStateType)

Can\_ControllerStateType)

[STARTED]

[SLEEP]

145 of 212

CanIf User «module»

CanIf\_SetControllerMode returns with E\_OK()

<User\_ControllerModeIndication>()

<User\_ControllerModeIndication>()

CanIf\_ControllerMode returns with E\_OK()

CanIf\_SetControllerMode returns with E\_OK()

CanIf\_SetControllerMode returns with E\_NOT\_OK()

Can\_ControllerStateType) <User\_ControllerModeIndication>()

CanIf

loop Requesting CAN controller mode consecutively. If mode changed -> CanIf\_ControllerModeIndication()

CanIf\_SetControllerMode(Std\_ReturnType, uint8, Can\_ControllerStateType)

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

CAN\_CS\_STARTED() <User\_ControllerModeIndication>(uint8,

<User\_ControllerModeIndication>(uint8, CAN\_CS\_STARTED()

CAN\_CS\_STARTED() <User\_ControllerModeIndication>(uint8,

Can\_SetControllerMode(Std\_ReturnType, uint8,

Can\_SetControllerMode returns with E\_OK()

Change to

Change to

Change to

CanIf\_ControllerModeIndication(Controller, ControllerMode)

CanIf\_ControllerModeIndication()

CanIf\_ControllerModeIndication() Can\_SetControllerMode returns with E\_OK()

CanIf\_ControllerModeIndication() Can\_SetControllerMode returns with E\_OK()

Can\_SetControllerMode returns with E\_NOT\_OK()

**Figure 9.11: Start CAN network**

— AUTOSAR CONFIDENTIAL —

This sequence diagram resembles "Stop CAN network" or "Sleep CAN network".

Can\_ControllerStateType)

The Can\_MainFunction\_Mode() is triggered consecutively. It checks the HW if a controller mode has changed. If so, it is notified

[CAN\\_CS\\_STARTED\)](#page-77-2) to request STARTED mode for the requested

During function call Can\_SetControllerMode(Controller, Can\_ControllerStateType), the CanDrv enters the request into the hardware of the CAN controller. This may mean that the controller mode transitions directly, but it could mean that it takes a few milliseconds until the controller changes its state. It depends

The former request Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request [CanIf\\_SetControllerMode\(\)](#page-77-2). The Can\_MainFunction\_Mode() detects the successful mode

transition of the CAN controller and inform the CanIf

[CanIf\\_ControllerModeIndication\(Controller,](#page-108-2)

[CanIf\\_ControllerModeIndication\(Controller,](#page-108-2)

During the former request Can\_SetControllerMode() the function [CanIf\\_ControllerModeIndication\(Controller,](#page-108-2) [CAN\\_CS\\_STARTED\)](#page-108-2) is called to inform the CanIf directly about the

Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request

During the former request Can\_SetControllerMode() the function [CanIf\\_ControllerModeIndication\(Controller,](#page-108-2) [CAN\\_CS\\_STARTED\)](#page-108-2) is called to inform the CanIf directly about the successful mode transition (because the mode was already

[CanIf\\_ControllerModeIndication\(Controller,](#page-108-2)

Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request

Document ID 012: AUTOSAR\_SWS\_CANInterface

This is only done in case of requesting "STARTED" mode. If "SLEEP" mode of CAN controller is requested, here the wake up interrupts are enabled. In case of "STOPPED", nothing happens.

[CanIf\\_ControllerModeIndication\(Controller,](#page-108-2)

[CanIf\\_SetControllerMode\(ControllerId,](#page-77-2)

**Activity Description**

via a function call of

[ControllerMode\)](#page-108-2).

The upper layer calls

CAN controller.

on the controllers. The following reaction depends on the controller and its current operation mode

asynchronously via

[CAN\\_CS\\_STARTED\)](#page-108-2).

started). When

successful mode transition. When

[CanIf\\_SetControllerMode\(\)](#page-77-2).

[CAN\\_CS\\_STARTED\)](#page-108-2) returned, the request

[CAN\\_CS\\_STARTED\)](#page-108-2) returned, the request

This transition is not allowed -> E\_NOT\_OK.

[CanIf\\_SetControllerMode\(\)](#page-77-2).

— AUTOSAR CONFIDENTIAL —

**Loop requesting CAN controller mode consecutively.**

**The upper layer requests "STARTED" mode of the desired CAN controller**

**CanDrv disables wake up interrupts, if supported**

**CanDrv requests the CAN controller to transition into**

**the requested mode (CAN\_CS\_STARTED).**

**CAN controller was in STOPPED mode**

**CAN controller was in STOPPED mode and the CAN controller transitions very fast so that mode indication is called during**

**transition request**

**CAN controller was in STARTED mode**

**CAN controller was in**

**SLEEP mode**

Transmit queues being reset to avoid transmission of old L-PDUs after CAN controller restart

BusOff Detection()

Document ID 012: AUTOSAR\_SWS\_CANInterface

BusOff Detection()

Set CAN Controller to STOPPED mode, if

Set CAN Controller to STOPPED mode, if

«Peripheral» CanController

<span id="page-146-0"></span>**9.12 BusOff notification**

«interface» CanIf\_User\_Cbk «module» CanIf

<User\_ControllerBusOff>(uint8) queue()

<User\_ControllerBusOff>()

**Activity Description**

**BusOff indication to CAN**

**BusOff indication to upper**

**Interface**

147 of 212

**layer (CanSM)**

«module» Can

CanIf\_ControllerBusOff(uint8)

CanIf\_ControllerBusOff()

**Stop CAN controller** CAN controller is set to STOPPED mode by the CAN Driver, if

[CanIf\\_ControllerBusOff\(\)](#page-104-3)

<User\_ControllerBusOff>()

— AUTOSAR CONFIDENTIAL —

**Figure 9.12: BusOff notification**

BusOff is notified to the CanIf by calling of

BusOff is notified to the upper layer by calling of

Change to CAN\_CS\_STOPPED()

Reset transmit

**BusOff detection interrupt** The CAN controller signals a BusOff event.

necessary.

necessary()

necessary()

> «Peripheral» CanController

<span id="page-147-0"></span>**9.13 BusOff recovery**

«interface» CanIf\_User\_Cbk

opt CAN controller [BUSSOFF]

[STOPPED]

<User\_ControllerBusOff>(uint8) <User\_ControllerBusOff>()

CanIf\_SetControllerMode()

<User\_ControllerModeIndication>()

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

148 of 212

«module» CanIf

loop Requesting CAN controller mode consecutively. If mode changed -> CanIf\_ControllerModeIndication().

CanIf\_SetControllerMode(Std\_ReturnType, uint8, Can\_ControllerStateType)

CanIf\_ControllerBusOff(uint8)

CanIf\_ControllerBusOff()

Can\_SetControllerMode(Std\_ReturnType, uint8,

Can\_SetContollerMode()

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType) Change to CAN\_CS\_STARTED()

CanIf\_ControllerModeIndication()

**Figure 9.13: BusOff recovery**

— AUTOSAR CONFIDENTIAL —

Can\_ControllerStateType)

Change to CAN\_CS\_STOPPED() Reset transmit queue()

«module» Can

> Transmit qeues being reset to avoid transmission of old L-PDUs after CAN

BusOff Detection() Set CAN controller to STOPPED mode, if necessary() Set CAN controller to STOPPED mode, if necessary()

> Processing of CAN controller reset depends on the used CAN controller

device.

Reset CAN controller, if necessary()

request CAN controller mode transition to START()

Document ID 012: AUTOSAR\_SWS\_CANInterface

BusOff Detection()

controller restart

Can\_MainFunction\_Mode()

**Activity Description**

**BusOff indication to upper**

**Upper Layer (CanSM) initiates BusOff Recovery**

**layer**

149 of 212

**BusOff detection interrupt** The CAN controller signals a BusOff event.

necessary **BusOff indication to [CanIf](#page-12-1)** BusOff is notified to the [CanIf](#page-12-1) by calling of

**Stop CAN controller** CAN controller is set to STOPPED mode by the [CanDrv](#page-12-5), if

[CanIf](#page-12-1) will be reset.

[CAN\\_CS\\_STARTED\)](#page-77-2). **Restart of CAN controller** The driver restarts the CAN controller by call of

CAN\_CS\_STARTED). **CAN controller started** [CanDrv](#page-12-5) informs [CanIf](#page-12-1) about the successful start by calling

the mode change.

[CanIf\\_ControllerBusOff\(\)](#page-104-3). The transmit buffers inside

After a time specified by the BusOff Recovery algorithm the

[CanIf\\_ControllerModeIndication\(\)](#page-108-2). [CanIf](#page-12-1) changes mode to CAN\_CS\_STARTED and informs in turn upper layers about

BusOff is notified to the upper layer by calling of

[CanIf\\_SetControllerMode\(ControllerId,](#page-77-2)

Can\_SetControllerMode(Controller,

<User\_ControllerBusOff>()

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

Recovery process itself in initiated by

<span id="page-149-0"></span>**10 Configuration specification**

SWS\_BSWGeneral].

[specification"](#page-74-0).

150 of 212

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the [\[9,](#page-14-10) chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe [chapter](#page-30-0) [7](#page-30-0) ["Functional specification"](#page-30-0) and [chapter](#page-74-0) [8](#page-74-0) ["API](#page-74-0)

<span id="page-149-2"></span>**[SWS\_CANIF\_00104]** d The listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configuration tool shall extract all information to configure the [CanIf](#page-12-1). c*[\(SRS\\_Can\\_01015\)](#page-28-20)*

**[SWS\_CANIF\_00066]** d The CanIf has access to the [CanDrv](#page-12-5) configuration data. All public CanDrv configuration data are described in [\[1,](#page-14-2) Specification of CAN Driver]. c*()*

**[SWS\_CANIF\_00132]** d These dependencies between CanDrv and CanIf configura-

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

tion must be provided at configuration time by the configuration tools. c*()*

[section](#page-149-1) [10.1](#page-149-1) specifies the structure (containers) and the parameters of the CanIf.

<span id="page-149-1"></span>**10.1 Containers and configuration parameters**

+subContainer

+subContainer

CanIfHthCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhRangeCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfCtrlCfg :EcucParamConfContainerDef

+subContainer +subContainer

upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+subContainer

**Figure 10.1: Overview about CAN Interface configuration containers**

[ECUC\_CanIf\_00244] belongs to the table below. The generated Artifact is faulty.

**Module Description** This container includes all necessary configuration sub-containers

[CanIfCtrlDrvCfg](#page-196-1) 1..\* Configuration parameters for all the underlying CAN

— AUTOSAR CONFIDENTIAL —

according the CAN Interface configuration structure.

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

this container has to be provided.

Driver modules are aggregated under this container. For each CAN Driver module a seperate instance of

Document ID 012: AUTOSAR\_SWS\_CANInterface

+subContainer

+subContainer

CanIfInitHohCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfRxPduCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTxPduCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTrcvCfg : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanIf :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> CanIfDispatchCfg : EcucParamConfContainerDef

CanIfCtrlDrvCfg : EcucParamConfContainerDef

CanIfTrcvDrvCfg : EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-150-1"></span>lowerMultiplicity = 0 upperMultiplicity = \*

**Module SWS Item** ECUC\_CanIf\_00244

true

COMPILE

**Container Name Multiplicity Scope / Dependency**

+container

**Module Name** CanIf

<span id="page-150-0"></span>**10.1.1 CanIf**

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

151 of 212

+container

+container

+container

+container

+container

CanIfInitCfg :EcucParamConfContainerDef

CanIfPublicCfg : EcucParamConfContainerDef

CanIfPrivateCfg : EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

upperMultiplicity = 1 lowerMultiplicity = 1

the CanIf. The callback functions defined in this container are common to all configured CAN Driver /

of all addressed CAN transceivers by each underlying CAN Transceiver Driver module. For each CAN

transceiver Driver a seperate instance of this container

CanIfPrivateCfg : EcucParamConfContainerDef

CanIfCtrlCfg : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> CanIfInitHohCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfRxPduCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfBufferCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTxPduCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+container

+container

+subContainer

Document ID 012: AUTOSAR\_SWS\_CANInterface

+subContainer

CanIfTrcvDrvCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CAN Transceiver Driver modules.

(parameters) of the CAN Interface.

(parameters) of the CAN Interface.

**Container Name Multiplicity Scope / Dependency**

+container

+container

+container

+container

CanIf :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

152 of 212

[CanIfDispatchCfg](#page-183-3) 1 Callback functions provided by upper layer modules of

[CanIfInitCfg](#page-163-1) 1 This container contains the init parameters of the CAN Interface. [CanIfPrivateCfg](#page-152-2) 1 This container contains the private configuration

[CanIfTrcvDrvCfg](#page-197-1) 0..\* This container contains the configuration (parameters)

shall be provided.

[CanIfPublicCfg](#page-154-1) 1 This container contains the public configuration

CanIfPublicCfg : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

CanIfCtrlDrvCfg : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanIfInitCfg :EcucParamConfContainerDef

**Figure 10.2: AR\_EcucDef\_CanIf**

— AUTOSAR CONFIDENTIAL —

lowerMultiplicity = 1 upperMultiplicity = 1

CanIfDispatchCfg : EcucParamConfContainerDef

<span id="page-152-0"></span>**10.1.2 CanIfPrivateCfg**

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfPrivateCfg](#page-152-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

153 of 212

**Default Value** true

**Scope / Dependency** scope: local

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**SWS Item** [ECUC\_CanIf\_00245] **Container Name** CanIfPrivateCfg

**Parent Container** [CanIfPrivateCfg](#page-152-2)

**Type** EcucBooleanParamDef

false

false

<span id="page-152-2"></span>CAN Interface.

**Name** CanIfFixedBuffer [ECUC\_CanIf\_00827]

**Description** This container contains the private configuration (parameters) of the

**Description** This parameter defines if the buffer element length shall be fixed to 8

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** CanIfPrivateDataLengthCheck [ECUC\_CanIf\_00617]

<span id="page-152-1"></span>True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Description** Selects whether Data Length Check is supported.

Bytes for buffers to which only PDUs < 8 Bytes are assigned.

TRUE: Minimum buffer element length is fixed to 8 Bytes. FALSE: Buffer element length depends on the size of the referencing PDUs.

**Name** CanIfPrivateSoftwareFilterType [ECUC\_CanIf\_00619]

**Range** BINARY Selects Binary Filter method.

**Link time** – **Post-build time** –

normal CAN communication is possible.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

CanIfTTGeneral 0..1 CanIfTTGeneral is specified in the SWS TTCAN

supported.

— AUTOSAR CONFIDENTIAL —

number.

**Type** EcucEnumerationParamDef

false

**Name** CanIfSupportTTCAN [ECUC\_CanIf\_00675]

**Description** Defines whether TTCAN is supported.

**Description** Selects the desired software filter mechanism for reception only. Each

Range: Types implemented software filtering methods

INDEX Selects Index Filter method. LINEAR Selects Linear Filter method. TABLE Selects Table Filter method.

dependency: BasicCAN reception must be enabled by referenced parameter CAN\_HANDLE\_TYPE of the CAN Driver module via CANIF\_HRH\_HANDLETYPE\_REF for at least one HRH.

TRUE: TTCAN is supported. FALSE: TTCAN is not supported, only

Interface and defines if and in which way TTCAN is

This container is only included and valid if TTCAN is

CanIfSupportTTCAN, ECUC\_CanIf\_00675), and used.

Document ID 012: AUTOSAR\_SWS\_CANInterface

supported by the controller, enabled (see

**Pre-compile time** X All Variants

<span id="page-153-0"></span>implemented software filtering method is identified by this enumeration

**Parent Container** [CanIfPrivateCfg](#page-152-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [CanIfPrivateCfg](#page-152-2)

**Type** EcucBooleanParamDef

false

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Value**

**Class**

154 of 212

**Default Value** false

**Scope / Dependency** scope: ECU

**Value**

> BINARY : EcucEnumerationLiteralDef

Document ID 012: AUTOSAR\_SWS\_CANInterface

INDEX : EcucEnumerationLiteralDef

+literal

+literal

CanIfPrivateCfg : EcucParamConfContainerDef

+container

<span id="page-154-0"></span>**10.1.3 CanIfPublicCfg**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value**

155 of 212

**Default Value** false

**SWS Item** [ECUC\_CanIf\_00246]

**Container Name** CanIfPublicCfg

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

CanIf :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> CanIfPrivateDataLengthCheck : EcucBooleanParamDef defaultValue = True

TABLE : EcucEnumerationLiteralDef

+literal

CanIfFixedBuffer : EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: AR\_EcucDef\_CanIfPrivateCfg**

**Description** This container contains the public configuration (parameters) of the

**Description** Switches the development error detection and notification on or off.

— AUTOSAR CONFIDENTIAL —

• true: detection and notification is enabled. • false: detection and notification is disabled.

LINEAR : EcucEnumerationLiteralDef

+parameter

+parameter

+literal

+parameter

<span id="page-154-1"></span>CAN Interface.

**Name** CanIfDevErrorDetect [ECUC\_CanIf\_00614]

CanIfPrivateSoftwareFilterType : EcucEnumerationParamDef

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Enable support for dynamic ID handling using L-SDU MetaData.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** CanIfPublicCancelTransmitSupport [ECUC\_CanIf\_00522]

**Link time** – **Post-build time** –

**Description** Defines header files for callback functions which shall be included in case of CDDs. Range of characters is 1.. 32.

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Name** CanIfPublicCddHeaderFile [ECUC\_CanIf\_00671]

**Description** Configuration parameter to enable/disable dummy API for upper layer

**Pre-compile time** X All Variants

modules which allows to request the cancellation of an I-PDU.

**Name** CanIfMetaDataSupport [ECUC\_CanIf\_00824]

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

false

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucStringParamDef

**Multiplicity** 0..\*

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value**

156 of 212

**Value Configuration**

**Value**

**Class**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Length** 1–32

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucEnumerationParamDef

UINT8

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** UINT16

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

157 of 212

**Default Value** false

**Scope / Dependency** scope: ECU

false

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** This parameter is used to configure the Can\_HwHandleType. The

the extended range shall be used (UINT16).

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

dependency: Can\_HwHandleType

**Description** Selects support of Pretended Network features in CanIf. True: Enabled

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** – **Post-build time** –

**Name** CanIfPublicIcomSupport [ECUC\_CanIf\_00839]

False: Disabled

Can\_HwHandleType represents the hardware object handles of a CAN hardware unit. For CAN hardware units with more than 255 HW objects

**Name** CanIfPublicHandleTypeEnum [ECUC\_CanIf\_00742]

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Name** CanIfPublicMultipleDrvSupport [ECUC\_CanIf\_00612]

<span id="page-157-0"></span>True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Name** CanIfPublicPnSupport [ECUC\_CanIf\_00772]

**Description** Selects support of Partial Network features in CanIf. True: Enabled False: Disabled

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** – **Post-build time** –

**Description** Enables / Disables the API CanIf\_ReadRxPduData() for reading

True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Name** CanIfPublicReadRxPduDataApi [ECUC\_CanIf\_00607]

received L-SDU data.

**Description** Selects support for multiple CAN Drivers.

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

158 of 212

**Default Value** false

**Scope / Dependency** scope: ECU

**Name** CanIfPublicReadRxPduNotifyStatusApi [ECUC\_CanIf\_00608]

True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Name** CanIfPublicReadTxPduNotifyStatusApi [ECUC\_CanIf\_00609]

True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Name** CanIfPublicSetDynamicTxIdApi [ECUC\_CanIf\_00610]

for each Transmit L-PDU.

True: Enabled False: Disabled

**Link time** – **Post-build time** –

transmit L-PDUs.

**Description** Enables and disables the API for reading the notification status of

**Pre-compile time** X All Variants

**Description** Enables and disables the API for reconfiguration of the CAN Identifier

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

receive L-PDUs.

**Description** Enables and disables the API for reading the notification status of

**Pre-compile time** X All Variants

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

159 of 212

**Default Value** false

**Scope / Dependency** scope: ECU

**Name** CanIfPublicTxBuffering [ECUC\_CanIf\_00618]

**Description** Enables and disables the buffering of transmit L-PDUs (rejected by the CanDrv) within the CAN Interface module.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-159-2"></span>dependency: CAN State Manager module

**Description** If enabled, only NM messages shall validate a detected wake-up event

shall only be configurable, if it is enabled.

— AUTOSAR CONFIDENTIAL —

in CanIf. If disabled, all received messages corresponding to a configured Rx PDU shall validate such a wake-up event. This parameter depends on CanIfPublicWakeupCheckValidSupport and

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-159-0"></span>True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Name** CanIfPublicTxConfirmPollingSupport [ECUC\_CanIf\_00733]

<span id="page-159-1"></span>Confirmation state.

**Description** Configuration parameter to enable/disable the API to poll for Tx

**Link time** – **Post-build time** –

**Name** CanIfPublicWakeupCheckValidByNM [ECUC\_CanIf\_00741]

True: Enabled False: Disabled

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Scope / Dependency** scope: local

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

false

**Multiplicity** 0..1

**Default Value** false

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

160 of 212

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Configuration parameter to enable/disable the CanIf\_SetBaudrate API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

to change the baud rate of a CAN Controller. If this parameter is set to true the CanIf\_SetBaudrate API shall be supported. Otherwise the API

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-160-0"></span>dependency: CanIfPublicWakeupCheckValidSupport

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** CanIfPublicWakeupCheckValidSupport [ECUC\_CanIf\_00611]

True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

false

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: ECU

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

161 of 212

**Description** Selects support for wake up validation

false

**Name** CanIfSetBaudrateApi [ECUC\_CanIf\_00838]

is not supported.

**Name** CanIfTriggerTransmitSupport [ECUC\_CanIf\_00844]

**Description** Enables the CanIf\_TriggerTransmit API at Pre-Compile-Time.

**Link time** – **Post-build time** –

**Name** CanIfTxOfflineActiveSupport [ECUC\_CanIf\_00837]

<span id="page-161-0"></span>Therefore, this parameter defines if there shall be support for trigger

transmit transmissions. TRUE: Enabled FALSE: Disabled

**Pre-compile time** X All Variants

**Description** Determines wether TxOffLineActive feature (see SWS\_CANIF\_00072)

**Pre-compile time** X All Variants

**Description** Enables and disables the API for reading the version information about

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** – **Post-build time** –

True: Enabled False: Disabled

**Link time** – **Post-build time** –

is supported by CanIf. True: Enabled False: Disabled

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Default Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

**Name** CanIfVersionInfoApi [ECUC\_CanIf\_00613]

the CAN Interface.

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

162 of 212

**Default Value** false

**Scope / Dependency** scope: local

**Name** CanIfWakeupSupport [ECUC\_CanIf\_00843]

**Description** Enables the CanIf\_CheckWakeup API at Pre-Compile-Time.

TRUE: Enabled FALSE: Disabled

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-162-0"></span>Therefore, this parameter defines if there shall be support for wake-up.

**Parent Container** [CanIfPublicCfg](#page-154-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

163 of 212

**Default Value** true

**Scope / Dependency** scope: ECU

EcucBooleanParamDef

CanIfPublicSetDynamicTxIdApi : EcucBooleanParamDef defaultValue = False

CanIfDevErrorDetect : EcucBooleanParamDef defaultValue = false

> CanIfPublicTxBuffering : EcucBooleanParamDef defaultValue = False

CanIfTxOfflineActiveSupport : EcucBooleanParamDef defaultValue = False

> CanIfSetBaudrateApi : EcucBooleanParamDef defaultValue = False lowerMultiplicity = 0 upperMultiplicity = 1

CanIfPublicIcomSupport : EcucBooleanParamDef defaultValue = false

UINT16 : EcucEnumerationLiteralDef

UINT8 : EcucEnumerationLiteralDef

CanIfWakeupSupport : EcucBooleanParamDef defaultValue = true

+parameter

CanIfTriggerTransmitSupport : EcucBooleanParamDef defaultValue = true

<span id="page-163-1"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

+literal

+literal

+parameter

+parameter

CanIfPublicMultipleDrvSupport : EcucBooleanParamDef defaultValue = True

defaultValue = False

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 1 CanIfPublicReadRxPduNotifyStatusApi :

CanIfPublicReadTxPduNotifyStatusApi : EcucBooleanParamDef

CanIfPublicReadRxPduDataApi : EcucBooleanParamDef defaultValue = False

CanIfPublicWakeupCheckValidSupport : EcucBooleanParamDef

defaultValue = False

defaultValue = False

CanIfVersionInfoApi : EcucBooleanParamDef defaultValue = false

CanIfPublicCancelTransmitSupport : EcucBooleanParamDef

CanIfPublicTxConfirmPollingSupport : EcucBooleanParamDef

CanIfPublicCddHeaderFile : EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = \* minLength = 1 maxLength = 32

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**SWS Item** [ECUC\_CanIf\_00247]

<span id="page-163-0"></span>**10.1.4 CanIfInitCfg**

164 of 212

+parameter

+parameter

+parameter

+parameter

+parameter

CanIfPublicWakeupCheckValidByNM : EcucBooleanParamDef

CanIfPublicPnSupport : EcucBooleanParamDef defaultValue = false

CanIfMetaDataSupport : EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = False

CanIfPublicHandleTypeEnum : EcucEnumerationParamDef

**Figure 10.4: AR\_EcucDef\_CanIfPublicCfg**

— AUTOSAR CONFIDENTIAL —

CanIfPublicCfg : EcucParamConfContainerDef upperMultiplicity = 1

**Container Name** CanIfInitCfg

**Parent Container** [CanIfInitCfg](#page-163-1)

**Type** EcucStringParamDef

true

**Name** CanIfMaxBufferSize [ECUC\_CanIf\_00828]

allocation.

false

false

18446744073709551615

**Post-build time** –

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Configuration Parameters**

**Multiplicity** 1

**Length** 1–32

**Scope / Dependency** scope: local

**Parent Container** [CanIfInitCfg](#page-163-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 ..

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

165 of 212

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Description** This container contains the init parameters of the CAN Interface.

**Description** Selects the CAN Interface specific configuration setup. This type of the

constant to CanIf\_ConfigType

the CAN Interface for all underlying CAN Dirvers.

external data structure shall contain the post build initialization data for

**Pre-compile time** X VARIANT-PRE-COMPILE

case of post-build loadable implementation using static memory

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Maximum total size of all Tx buffers. This parameter is needed only in

**Name** CanIfInitCfgSet [ECUC\_CanIf\_00623]

**Name** CanIfMaxRxPduCfg [ECUC\_CanIf\_00830]

18446744073709551615

**Post-build time** –

**Post-build time** –

18446744073709551615

**Post-build time** –

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Description** Maximum number of Pdus. This parameter is needed only in case of

**Name** CanIfMaxTxPduCfg [ECUC\_CanIf\_00829]

**Description** Maximum number of Pdus. This parameter is needed only in case of

post-build loadable implementation using static memory allocation.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

post-build loadable implementation using static memory allocation.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [CanIfInitCfg](#page-163-1)

**Type** EcucIntegerParamDef

false

false

**Multiplicity** 0..1

**Range** 0 ..

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [CanIfInitCfg](#page-163-1)

**Type** EcucIntegerParamDef

false

false

**Multiplicity** 0..1

**Range** 0 ..

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

166 of 212

**Multiplicity**

**Multiplicity**

**Value**

Multiple buffers with different sizes could be configured. If CanIfBufferSize (ECUC\_CanIf\_00834) equals 0, the CanIf Tx L-PDU only refers via this CanIfBufferCfg the

configuration setup of each underlying CAN Driver.

The SHORT-NAME of "CanIfRxPduConfig" container itself represents the symolic name of Receive L-PDU.

of a transmit CAN L-PDU. It has to be configured as

The SHORT-NAME of "CanIfTxPduConfig" container represents the symolic name of Transmit L-PDU.

Document ID 012: AUTOSAR\_SWS\_CANInterface

This L-SDU consumes a meta data item of type

This L-SDU produces a meta data item of type

often as a transmit CAN L-PDU is needed.

**Included Containers**

167 of 212

**Container Name Multiplicity Scope / Dependency**

[CanIfBufferCfg](#page-208-1) 0..\* This container contains the Txbuffer configuration.

[CanIfInitHohCfg](#page-200-1) 0..\* This container contains the references to the

[CanIfRxPduCfg](#page-176-2) 0..\* This container contains the configuration (parameters)

CAN\_ID\_32. [CanIfTxPduCfg](#page-167-1) 0..\* This container contains the configuration (parameters)

CAN\_ID\_32.

— AUTOSAR CONFIDENTIAL —

corresponding CanIfHthCfg.

of each receive CAN L-PDU.

CanIfInitCfgSet :EcucStringParamDef

CanIfRxPduCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTxPduCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfMaxBufferSize : EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CanIfMaxTxPduCfg : EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CanIfMaxRxPduCfg : EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-167-1"></span>CAN L-PDU. It has to be configured as often as a transmit CAN L-PDU

The SHORT-NAME of "CanIfTxPduConfig" container represents the

Document ID 012: AUTOSAR\_SWS\_CANInterface

This L-SDU consumes a meta data item of type CAN\_ID\_32.

CanIfInitHohCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

minLength = 1 maxLength = 32

+subContainer

+parameter

+subContainer

+subContainer

+parameter

+parameter

+parameter

**Figure 10.5: AR\_EcucDef\_CanIfInitCfg**

**Description** This container contains the configuration (parameters) of a transmit

symolic name of Transmit L-PDU.

— AUTOSAR CONFIDENTIAL —

CanIfInitCfg :EcucParamConfContainerDef

CanIf :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-167-0"></span>**10.1.5 CanIfTxPduCfg**

**Post-Build Variant**

**Multiplicity**

168 of 212

**SWS Item** [ECUC\_CanIf\_00248] **Container Name** CanIfTxPduCfg

is needed.

true

+container

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-168-0"></span>CAN L-PDU transmission. Range: 11 Bit For Standard CAN Identifier

The CAN Identifier may be omitted for dynamic transmit L-PDUs.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-168-1"></span>parameter may be used to keep parts of the CAN Identifier of dynamic transmit L-PDUs static. Range: 11 bits for Standard CAN Identifier, 29

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Identifier mask which denotes relevant bits in the CAN Identifier. This

bits for Extended CAN Identifier.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** CAN Identifier of transmit CAN L-PDUs used by the CAN Driver for

... 29 Bit For Extended CAN identifier

**Multiplicity**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Type** EcucIntegerParamDef

true

true

**Name** CanIfTxPduCanIdMask [ECUC\_CanIf\_00823]

**Range** 0 .. 536870911

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Type** EcucIntegerParamDef

true

true

**Range** 0 .. 536870911 **Default Value** 536870911

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

169 of 212

**Name** CanIfTxPduCanId [ECUC\_CanIf\_00592]

**Pre-compile time** X VARIANT-PRE-COMPILE

bits) EXTENDED\_FD\_CAN CAN FD frame with extended identifier (29 bits) STANDARD\_CAN CAN frame with standard identifier (11 bits) STANDARD\_FD\_CAN CAN FD frame with standard identifier (11 bits)

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-169-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-169-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Type** EcucEnumerationParamDef

true

**Name** CanIfTxPduId [ECUC\_CanIf\_00591]

false

**Description** ECU wide unique, symbolic handle for transmit CAN L-SDU.

**Link time** – **Post-build time** –

Range: 0..max. number of CantTxPduIds

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

170 of 212

**Value**

**Class**

**Name** CanIfTxPduCanIdType [ECUC\_CanIf\_00590]

**Description** Type of CAN Identifier of the transmit CAN L-PDU used by the CAN Driver module for CAN L-PDU transmission.

**Range** EXTENDED\_CAN CAN frame with extended identifier (29

**Name** CanIfTxPduPnFilterPdu [ECUC\_CanIf\_00773]

**Description** If CanIfPublicPnFilterSupport is enabled, by this parameter PDUs

could be configured which will pass the CanIfPnFilter.

the corresponding controller applies no CanIfPnFilter.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: This parameter shall only be configurable if

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: CANIF\_READTXPDU\_NOTIFY\_STATUS\_API must be

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

CanIfPublicPnSupport equals True.

**Description** Enables and disables transmit confirmation for each transmit CAN L-SDU for reading its notification status.

True: Enabled False: Disabled

**Name** CanIfTxPduReadNotifyStatus [ECUC\_CanIf\_00589]

If there is no CanIfTxPduPnFilterPdu configured per controller,

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Type** EcucBooleanParamDef

true

true

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Type** EcucBooleanParamDef

true

enabled.

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

171 of 212

**Default Value** false

**Scope / Dependency** scope: local

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Name** CanIfTxPduTriggerTransmit [ECUC\_CanIf\_00840]

<span id="page-171-1"></span>PDU.

true

**Name** CanIfTxPduTruncation [ECUC\_CanIf\_00845]

**Description** Determines if or if not CanIf shall use the trigger transmit API for this

**Description** Enables/disables truncation of PDUs that exceed the configured size.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: If CanIfTxPduTriggerTransmit is TRUE then

**Pre-compile time** X VARIANT-PRE-COMPILE

STATIC CAN ID is defined at compile-time.

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

<span id="page-171-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

CanIfTxPduUserTxConfirmationUL has to be either PDUR or CDD and CanIfTxPduUserTriggerTransmitName has to be specified accordingly.

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Scope / Dependency** scope: ECU

**Type** EcucEnumerationParamDef

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

172 of 212

**Type** EcucBooleanParamDef

true

**Name** CanIfTxPduType [ECUC\_CanIf\_00593]

**Description** Defines the type of each transmit CAN L-PDU.

**Range** DYNAMIC CAN ID is defined at runtime.

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** true

**Post-Build Variant**

**Value Configuration**

**Value**

**Name** CanIfTxPduUserTriggerTransmitName [ECUC\_CanIf\_00842]

layer is responsible for that PDU.

**Post-build time** –

**Post-build time** –

**Name** CanIfTxPduUserTxConfirmationName [ECUC\_CanIf\_00528]

**Description** This parameter defines the name of the <User\_TxConfirmation>. This parameter depends on the parameter CanIfTxPduUserTxConfirmationUL. If

— AUTOSAR CONFIDENTIAL —

**Description** This parameter defines the name of the <User\_TriggerTransmit>. This parameter depends on the parameter CanIfTxPduUserTxConfirmationUL. If

<span id="page-172-0"></span>CanIfTxPduUserTxConfirmationUL equals CAN\_TP, CAN\_NM, PDUR,

<User\_TriggerTransmit> is fixed. If CanIfTxPduUserTxConfirmationUL equals CDD, the name of the <User\_TxConfirmation> is selectable.

Please be aware that this parameter depends on the same parameter as CanIfTxPduUserTxConfirmationName. It shall be clear which upper

XCP, CAN\_TSYN, J1939NM or J1939TP, the name of the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: CanIfTxPduUserTriggerTransmitName requires CanIfTxPduUserTxConfirmationUL to be either PDUR or CDD.

CanIfTxPduUserTxConfirmationUL equals CAN\_TP, CAN\_NM, PDUR,

<User\_TxConfirmation> is fixed. If CanIfTxPduUserTxConfirmationUL equals CDD, the name of the <User\_TxConfirmation> is selectable.

XCP, CAN\_TSYN, J1939NM or J1939TP, the name of the

VARIANT-POST-BUILD

<span id="page-172-1"></span>VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Multiplicity** 0..1

**Length** 1–32

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Type** EcucFunctionNameDef

false

**Multiplicity** 0..1

**Length** 1–32

**Default Value**

**Multiplicity**

173 of 212

**Regular Expression Post-Build Variant**

**Type** EcucFunctionNameDef

false

false

VARIANT-POST-BUILD

<span id="page-173-0"></span>VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

confirmation of the successfully transmitted CANTXPDUID has to be routed via the <User\_TxConfirmation>. This <User\_TxConfirmation>

CANTXPDUID will be received by a Tx confirmation event from the CAN Driver module. If no upper layer (UL) module is configured, no <User\_TxConfirmation> has to be called in case of a Tx confirmation

CAN\_TSYN Global Time Synchronization over CAN

has to be invoked when the confirmation of the configured

event of the CANTXPDUID from the CAN Driver module.

XCP Extended Calibration Protocol

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Name** CanIfTxPduUserTxConfirmationUL [ECUC\_CanIf\_00527]

**Description** This parameter defines the upper layer (UL) module to which the

CAN\_TP CAN TP

**Post-build time** –

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

CDD Complex Driver J1939NM J1939Nm J1939TP J1939Tp PDUR PDU Router

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Type** EcucEnumerationParamDef

**Range** CAN\_NM CAN NM

false

false

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Value**

**Class**

174 of 212

false

**Value**

**Class**

**Multiplicity**

**Name** CanIfTxPduBufferRef [ECUC\_CanIf\_00831]

**Description** Configurable reference to a CanIf buffer configuration.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

0..1 CanIfTTTxFrameTriggering is specified in the SWS

supported by the controller, enabled (see

TTCAN Interface and defines Frame trigger for TTCAN

This container is only included and valid if TTCAN is

CanIfSupportTTCAN, ECUC\_CanIf\_00675), and a

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

transmission.

joblist is used.

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-167-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

CanIfTTTxFrame Triggering

175 of 212

**Value**

**Class**

**Type** Reference to CanIfBufferCfg

<span id="page-174-0"></span>true

**Name** CanIfTxPduRef [ECUC\_CanIf\_00603]

true

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

> Pdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

PDUR :EcucEnumerationLiteralDef CAN\_NM :EcucEnumerationLiteralDef

J1939TP :EcucEnumerationLiteralDef

XCP :EcucEnumerationLiteralDef

CDD :EcucEnumerationLiteralDef

J1939NM :EcucEnumerationLiteralDef

CAN\_TSYN :EcucEnumerationLiteralDef

CanIfTxPduUserTxConfirmationName : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

STANDARD\_FD\_CAN :EcucEnumerationLiteralDef EXTENDED\_FD\_CAN :EcucEnumerationLiteralDef

STANDARD\_CAN :EcucEnumerationLiteralDef EXTENDED\_CAN :EcucEnumerationLiteralDef

CanIfTxPduPnFilterPdu : EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxPduTruncation : EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

CanIfBufferCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CAN\_TP :EcucEnumerationLiteralDef

+destination

CanIfTxPduCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> CanIfTxPduId : EcucIntegerParamDef symbolicNameValue = true

CanIfTxPduCanIdMask : EcucIntegerParamDef

CanIfTxPduCanIdType : EcucEnumerationParamDef

CanIfTxPduReadNotifyStatus : EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

CanIfTxPduUserTxConfirmationUL : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = False CanIfTxPduRef :

+reference

EcucReferenceDef

+literal

+literal

+literal

+literal +literal

+literal +literal +literal

CanIfTxPduCanId : EcucIntegerParamDef

CanIfTxPduType : EcucEnumerationParamDef

CanIfTxPduTriggerTransmit : EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxPduBufferRef : EcucReferenceDef

> STATIC :EcucEnumerationLiteralDef DYNAMIC :EcucEnumerationLiteralDef

+destination

+literal +literal

**Figure 10.6: AR\_EcucDef\_CanIfTxPduCfg**

— AUTOSAR CONFIDENTIAL —

+parameter

+parameter

+parameter

+literal

+literal

+literal +literal

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

CanIfTxPduUserTriggerTransmitName : EcucFunctionNameDef

Document ID 012: AUTOSAR\_SWS\_CANInterface

min = 0 max = 4294967295

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 536870911

+parameter

+parameter

+parameter

+reference

+parameter

176 of 212

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-176-0"></span>**10.1.6 CanIfRxPduCfg**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

177 of 212

**Parent Container** [CanIfRxPduCfg](#page-176-2)

**Type** EcucIntegerParamDef

**Range** 0 .. 536870911

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_CanIf\_00249] **Container Name** CanIfRxPduCfg

<span id="page-176-2"></span>CAN L-PDU.

**Name** CanIfRxPduCanId [ECUC\_CanIf\_00598]

identifier

true

true

true

**Description** This container contains the configuration (parameters) of each receive

the symolic name of Receive L-PDU.

**Description** CAN Identifier of Receive CAN L-PDUs used by the CAN Interface.

CanIfRxPduCanIdRange parameter shall be used.

The SHORT-NAME of "CanIfRxPduConfig" container itself represents

This L-SDU produces a meta data item of type CAN\_ID\_32.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-176-1"></span>Exa: Software Filtering. This parameter is used if exactly one Can Identifier is assigned to the Pdu. If a range is assigned then the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

Range: 11 Bit For Standard CAN Identifier ... 29 Bit For Extended CAN

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** CanIfRxPduCanIdMask [ECUC\_CanIf\_00822]

**Description** Identifier mask which denotes relevant bits in the CAN Identifier. This

<span id="page-177-0"></span>parameter defines a CAN Identifier range in an alternative way to CanIfRxPduCanIdRange. It identifies the bits of the configured CAN Identifier that must match the received CAN Identifier. Range: 11 bits for Standard CAN Identifier, 29 bits for Extended CAN Identifier.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-177-1"></span>extended identifier (29 bits)

standard identifier (11 bits)

CAN 2.0 frame with extended identifier

CAN 2.0 frame with standard identifier

Document ID 012: AUTOSAR\_SWS\_CANInterface

EXTENDED\_FD\_CAN CAN FD frame with extended identifier (29 bits)

(29 bits) STANDARD\_CAN CAN 2.0 or CAN FD frame with

STANDARD\_FD\_CAN CAN FD frame with standard identifier (11 bits)

(11 bits)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [CanIfRxPduCfg](#page-176-2)

**Type** EcucIntegerParamDef

true

true

**Name** CanIfRxPduCanIdType [ECUC\_CanIf\_00596]

CAN L-PDU reception.

EXTENDED\_NO\_FD\_CA

STANDARD\_NO\_FD\_CA

**Description** CAN Identifier of receive CAN L-PDUs used by the CAN Driver for

**Range** EXTENDED\_CAN CAN 2.0 or CAN FD frame with

**Range** 0 .. 536870911 **Default Value** 536870911

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-176-2)

**Type** EcucEnumerationParamDef

N

N

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Value**

**Class**

178 of 212

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Name** CanIfRxPduDataLength [ECUC\_CanIf\_00599]

8 bytes.

bytes.

true

**Name** CanIfRxPduId [ECUC\_CanIf\_00597]

false

<span id="page-178-2"></span>data.

**Type** EcucIntegerParamDef

**Description** Data length of the received CAN L-PDUs used by the CAN Interface.

<span id="page-178-1"></span>This information is used for Data Length Check. Additionally it might specify the valid bits in case of the discrete DLC for CAN FD L-PDUs >

The data area size of a CAN L-PDU can have a range from 0 to 64

**Pre-compile time** X VARIANT-PRE-COMPILE

CanIfRxPduCanIdType must not be STANDARD\_NO\_FD\_CAN or

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: If CanIfRxPduDataLength > 8 then

fulfill ANSI/AUTOSAR definitions for constant defines.

Range: 0..max. number of defined CanRxPduIds

<span id="page-178-0"></span>EXTENDED\_NO\_FD\_CAN

**Description** ECU wide unique, symbolic handle for receive CAN L-SDU. It shall

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

True: Enabled False: Disabled

**Description** Enables and disables the Rx buffering for reading of received L-SDU

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Name** CanIfRxPduReadData [ECUC\_CanIf\_00600]

**Parent Container** [CanIfRxPduCfg](#page-176-2)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 64

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-176-2)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-176-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default Value** false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: CANIF\_READRXPDU\_NOTIFY\_STATUS\_API must be

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: CANIF\_CANPDUID\_READDATA\_API must be enabled.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-176-2)

**Type** EcucBooleanParamDef

true

enabled.

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfRxPduCfg](#page-176-2)

**Type** EcucFunctionNameDef

false

false

**Multiplicity** 0..1

**Length** 1–32

**Default Value**

**Multiplicity**

**Value**

180 of 212

**Regular Expression Post-Build Variant**

**Post-Build Variant**

true

**Name** CanIfRxPduReadNotifyStatus [ECUC\_CanIf\_00595]

**Description** Enables and disables receive indication for each receive CAN L-SDU

for reading its notification status.

True: Enabled False: Disabled

**Name** CanIfRxPduUserRxIndicationName [ECUC\_CanIf\_00530]

**Description** This parameter defines the name of the <User\_RxIndication>. This parameter depends on the parameter

of the <User\_RxIndication> is fixed. If

the <User\_RxIndication> is selectable.

— AUTOSAR CONFIDENTIAL —

CANIF\_RXPDU\_USERRXINDICATION\_UL. If

CANIF\_RXPDU\_USERRXINDICATION\_UL equals CAN\_TP,

CAN\_NM, PDUR, XCP, CAN\_TSYN, J1939NM or J1939TP, the name

CANIF\_RXPDU\_USERRXINDICATION\_UL equals CDD, the name of

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Value**

VARIANT-POST-BUILD

<span id="page-180-0"></span>VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

indication of the successfully received CANRXPDUID has to be routed via <User\_RxIndication>. This <User\_RxIndication> has to be invoked when the indication of the configured CANRXPDUID will be received by an Rx indication event from the CAN Driver module. If no upper layer (UL) module is configured, no <User\_RxIndication> has to be called in case of an Rx indication event of the CANRXPDUID from the

CAN\_TSYN Global Time Synchronization over CAN

XCP Extended Calibration Protocol

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Description** This parameter defines the upper layer (UL) module to which the

CAN\_TP CAN TP

**Post-build time** –

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

CDD Complex Driver J1939NM J1939Nm J1939TP J1939Tp PDUR PDU Router

**Name** CanIfRxPduUserRxIndicationUL [ECUC\_CanIf\_00529]

CAN Driver module.

**Type** EcucEnumerationParamDef

**Range** CAN\_NM CAN NM

false

false

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-176-2)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** CanIfRxPduHrhIdRef [ECUC\_CanIf\_00602]

parameter.

configuration.

**Name** CanIfRxPduRef [ECUC\_CanIf\_00601]

true

**Container Name Multiplicity Scope / Dependency**

**Description** The HRH to which Rx L-PDU belongs to, is referred through this

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

[CanIfRxPduCanIdRange](#page-183-2) 0..1 Optional container that allows to map a range of CAN Ids to one PduId.

reception.

— AUTOSAR CONFIDENTIAL —

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

0..1 CanIfTTRxFrameTriggering is specified in the SWS

supported by the controller, enabled (see

joblist is used for reception.

TTCAN Interface and defines Frame trigger for TTCAN

This container is only included and valid if TTCAN is

CanIfSupportTTCAN, ECUC\_CanIf\_00675), and a

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: This information has to be derived from the CAN Driver

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [CanIfRxPduCfg](#page-176-2)

**Scope / Dependency** scope: local

**Parent Container** [CanIfRxPduCfg](#page-176-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

CanIfTTRxFrame

Triggering

182 of 212

**Value**

**Class**

**Type** Reference to CanIfHrhCfg

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

> CanIfHrhIdSymRef : EcucSymbolicNameReferenceDef

CanIfRxPduUserRxIndicationName : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

CanIfRxPduCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

CanIfInitCfg :EcucParamConfContainerDef

CanIfRxPduId : EcucIntegerParamDef symbolicNameValue = true upperMultiplicity = 1 lowerMultiplicity = 1 min = 0 max = 4294967295

CanIfRxPduCanIdType : EcucEnumerationParamDef

> CanIfRxPduReadData : EcucBooleanParamDef defaultValue = False

> > CanIfRxPduCanIdRange : EcucParamConfContainerDef

CanIfRxPduHrhIdRef : EcucReferenceDef

of Receive L-PDU.

+reference

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

183 of 212

The SHORT-NAME of "CanIfRxPduConfig" container itself represents the symolic name

CanIfRxPduReadNotifyStatus : EcucBooleanParamDef defaultValue = False

> CanIfRxPduRef : EcucReferenceDef

CanIfRxPduUserRxIndicationUL : EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+destination

+destination

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+parameter

**Figure 10.7: AR\_EcucDef\_CanIfRxPduCfg**

— AUTOSAR CONFIDENTIAL —

+parameter

CanIfRxPduCanId : EcucIntegerParamDef

CanIfRxPduCanIdRangeUpperCanId :

Document ID 012: AUTOSAR\_SWS\_CANInterface

CanIfRxPduDataLength : EcucIntegerParamDef

STANDARD\_CAN :EcucEnumerationLiteralDef EXTENDED\_CAN :EcucEnumerationLiteralDef

STANDARD\_FD\_CAN :EcucEnumerationLiteralDef EXTENDED\_FD\_CAN :EcucEnumerationLiteralDef

STANDARD\_NO\_FD\_CAN :EcucEnumerationLiteralDef EXTENDED\_NO\_FD\_CAN :EcucEnumerationLiteralDef

CanIfHrhCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Pdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

+parameter

+reference

PDUR :EcucEnumerationLiteralDef

XCP :EcucEnumerationLiteralDef

J1939NM :EcucEnumerationLiteralDef

CAN\_TSYN :EcucEnumerationLiteralDef

CAN\_NM :EcucEnumerationLiteralDef

J1939TP :EcucEnumerationLiteralDef

CAN\_TP :EcucEnumerationLiteralDef CDD :EcucEnumerationLiteralDef

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 64

<span id="page-183-0"></span>**10.1.7 CanIfRxPduCanIdRange**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**SWS Item** [ECUC\_CanIf\_00743] **Container Name** CanIfRxPduCanIdRange

**Parent Container** [CanIfRxPduCanIdRange](#page-183-2)

**Type** EcucIntegerParamDef

true

**Range** 0 .. 536870911

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-183-1"></span>**10.1.8 CanIfDispatchCfg**

**Value**

**Class**

184 of 212

**Parent Container** [CanIfRxPduCanIdRange](#page-183-2)

**Type** EcucIntegerParamDef

true

**Range** 0 .. 536870911

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanIf\_00250] **Container Name** CanIfDispatchCfg

**Description** Optional container that allows to map a range of CAN Ids to one PduId.

**Name** CanIfRxPduCanIdRangeLowerCanId [ECUC\_CanIf\_00745]

**Name** CanIfRxPduCanIdRangeUpperCanId [ECUC\_CanIf\_00744]

**Description** Upper CAN Identifier of a receive CAN L-PDU for identifier range

**Description** Lower CAN Identifier of a receive CAN L-PDU for identifier range

<span id="page-183-2"></span>definition, in which all CAN Ids are mapped to one PduId.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

definition, in which all CAN Ids are mapped to one PduId.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

<span id="page-183-3"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

**Description** Callback functions provided by upper layer modules of the CanIf. The

<span id="page-184-1"></span><User\_CheckTrcvWakeFlagIndication>. If

this parameter shall not be configurable.

**Post-build time** –

**Post-build time** –

<span id="page-184-0"></span>CANIF\_PUBLIC\_PN\_SUPPORT

**Description** This parameter defines the upper layer module to which the

parameter shall not be configurable.

CDD Complex Driver

— AUTOSAR CONFIDENTIAL —

**Name** CanIfDispatchUserCheckTrcvWakeFlagIndicationUL [ECUC\_CanIf\_00792]

**Range** CAN\_SM CAN State Manager

dependency:

**Name** CanIfDispatchUserCheckTrcvWakeFlagIndicationName [ECUC\_CanIf\_00791]

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucEnumerationParamDef

false

**Multiplicity** 0..1

**Post-Build Variant**

**Multiplicity**

185 of 212

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucFunctionNameDef

false

false

**Description** This parameter defines the name of

callback functions defined in this container are common to all configured CAN Driver / CAN Transceiver Driver modules.

CanIfDispatchUserCheckTrcvWakeFlagIndicationUL equals CAN\_SM the name of <User\_CheckTrcvWakeFlagIndication> is fixed. If it equals CDD, the name is selectable. If CanIfPublicPnSupport equals False,

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

CANIF\_DISPATCH\_USERCHECKTRCVWAKEFLAGINDICATION\_UL,

CheckTrcvWakeFlagIndication from the Driver modules have to be routed. If CANIF\_PUBLIC\_PN\_SUPPORT equals False, this

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

CanIfDispatchUserClearTrcvWufFlagIndicationUL equals CAN\_SM the name of <User\_ClearTrcvWufFlagIndication> is fixed. If it equals CDD, the name is selectable. If CANIF\_PUBLIC\_PN\_SUPPORT equals

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: CanIfDispatchUserClearTrcvWufFlagIndicationUL,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

<span id="page-185-0"></span>dependency: CANIF\_PUBLIC\_PN\_SUPPORT

<User\_ClearTrcvWufFlagIndication>. If

**Post-build time** –

**Post-build time** –

CANIF\_PUBLIC\_PN\_SUPPORT

— AUTOSAR CONFIDENTIAL —

False, this parameter shall not be configurable.

**Post-build time** –

**Post-build time** –

**Name** CanIfDispatchUserClearTrcvWufFlagIndicationName [ECUC\_CanIf\_00789]

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucFunctionNameDef

false

false

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

186 of 212

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Description** This parameter defines the name of

false

**Value**

**Class**

**Multiplicity**

**Name** CanIfDispatchUserClearTrcvWufFlagIndicationUL [ECUC\_CanIf\_00790]

not be configurable.

**Range** CAN\_SM CAN State Manager

**Description** This parameter defines the upper layer module to which the

**Post-build time** –

**Post-build time** –

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

CanIfDispatchUserConfirmPnAvailabilityUL equals CAN\_SM the name of <User\_ConfirmPnAvailability> is fixed. If it equals CDD, the name is selectable. If CANIF\_PUBLIC\_PN\_SUPPORT equals False, this

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-186-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

dependency: CANIF\_PUBLIC\_PN\_SUPPORT

**Name** CanIfDispatchUserConfirmPnAvailabilityName [ECUC\_CanIf\_00819]

**Description** This parameter defines the name of <User\_ConfirmPnAvailability>. If

parameter shall not be configurable.

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

<span id="page-186-1"></span>ClearTrcvWufFlagIndication from the Driver modules have to be routed. If CANIF\_PUBLIC\_PN\_SUPPORT equals False, this parameter shall

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucEnumerationParamDef

false

false

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucFunctionNameDef

false

false

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

187 of 212

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

<span id="page-187-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-187-0"></span>VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

dependency: CanIfDispatchUserConfirmPnAvailabilityUL,

ConfirmPnAvailability notification from the Driver modules have to be

routed. If CANIF\_PUBLIC\_PN\_SUPPORT equals False, this

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

CANIF\_USERCTRLBUSOFF\_UL. If CANIF\_USERCTRLBUSOFF\_UL equals CAN\_SM the name of <User\_ControllerBusOff> is fixed. If CANIF\_USERCTRLBUSOFF\_UL equals CDD, the name of

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

dependency: CANIF\_PUBLIC\_PN\_SUPPORT

**Post-build time** –

CANIF\_PUBLIC\_PN\_SUPPORT

**Description** This parameter defines the upper layer module to which the

**Post-build time** –

**Post-build time** –

**Name** CanIfDispatchUserCtrlBusOffName [ECUC\_CanIf\_00525]

**Description** This parameter defines the name of <User\_ControllerBusOff>. This parameter depends on the parameter

<User\_ControllerBusOff> is selectable.

— AUTOSAR CONFIDENTIAL —

**Range** CAN\_SM CAN State Manager

**Name** CanIfDispatchUserConfirmPnAvailabilityUL [ECUC\_CanIf\_00820]

parameter shall not be configurable.

CDD Complex Driver

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucEnumerationParamDef

false

false

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Length** 1–32

**Default Value**

188 of 212

**Regular Expression**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

VARIANT-POST-BUILD

<span id="page-188-0"></span>VARIANT-POST-BUILD

<span id="page-188-1"></span>VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucEnumerationParamDef

false

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Length** 1–32

**Default Value**

189 of 212

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucFunctionNameDef

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

false

false

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

notifications of all ControllerBusOff events from the CAN Driver modules have to be routed via <User\_ControllerBusOff>. There is no possibility to configure no upper layer (UL) module as the provider of

**Pre-compile time** X VARIANT-PRE-COMPILE

CANIF\_USERCTRLMODEINDICATION\_UL equals CAN\_SM the

CANIF\_USERCTRLMODEINDICATION\_UL equals CDD, the name of

name of <User\_ControllerModeIndication> is fixed. If

<User\_ControllerModeIndication> is selectable.

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

dependency: CanIfDispatchUserCtrlBusOffUL

CDD Complex Driver

**Post-build time** –

**Post-build time** –

**Name** CanIfDispatchUserCtrlBusOffUL [ECUC\_CanIf\_00547]

<User\_ControllerBusOff>.

**Post-build time** –

**Name** CanIfDispatchUserCtrlModeIndicationName [ECUC\_CanIf\_00683]

**Description** This parameter defines the name of <User\_ControllerModeIndication>. This parameter depends on the parameter CANIF\_USERCTRLMODEINDICATION\_UL. If

**Range** CAN\_SM CAN State Manager

**Description** This parameter defines the upper layer (UL) module to which the

**Multiplicity**

**Multiplicity**

**Value**

VARIANT-POST-BUILD

<span id="page-189-0"></span>VARIANT-POST-BUILD

<span id="page-189-1"></span>VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Length** 1–32

**Default Value**

190 of 212

**Regular Expression**

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucFunctionNameDef

**Type** EcucEnumerationParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

false

false

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

dependency: CanIfDispatchUserCtrlModeIndicationUL

notifications of all ControllerTransition events from the CAN Driver modules have to be routed via <User\_ControllerModeIndication>.

**Pre-compile time** X VARIANT-PRE-COMPILE

CANIF\_USERTRCVMODEINDICATION\_UL equals CAN\_SM the

CANIF\_USERTRCVMODEINDICATION\_UL equals CDD, the name of

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Name** CanIfDispatchUserCtrlModeIndicationUL [ECUC\_CanIf\_00684]

**Description** This parameter defines the upper layer (UL) module to which the

CDD Complex Driver

**Range** CAN\_SM CAN State Manager

**Post-build time** –

**Name** CanIfDispatchUserTrcvModeIndicationName [ECUC\_CanIf\_00685]

**Description** This parameter defines the name of <User\_TrcvModeIndication>. This parameter depends on the parameter

<User\_TrcvModeIndication> is selectable.

— AUTOSAR CONFIDENTIAL —

CANIF\_USERTRCVMODEINDICATION\_UL. If

name of <User\_TrcvModeIndication> is fixed. If

**Multiplicity**

**Multiplicity**

**Value**

VARIANT-POST-BUILD

<span id="page-190-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucEnumerationParamDef

false

false

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Value**

**Class**

191 of 212

false

false

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

dependency: CanIfDispatchUserTrcvModeIndicationUL

notifications of all TransceiverTransition events from the CAN

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

<User\_TrcvModeIndication>. If no UL module is configured, no upper

Transceiver Driver modules have to be routed via

CDD Complex Driver

**Post-build time** –

**Post-build time** –

**Name** CanIfDispatchUserTrcvModeIndicationUL [ECUC\_CanIf\_00686]

**Description** This parameter defines the upper layer (UL) module to which the

layer callback function will be called.

**Post-build time** –

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Range** CAN\_SM CAN State Manager

**Multiplicity**

**Multiplicity**

**Value**

**Name** CanIfDispatchUserValidateWakeupEventName [ECUC\_CanIf\_00531]

**Description** This parameter defines the name of <User\_ValidateWakeupEvent>. This parameter depends on the parameter CANIF\_USERVALIDATEWAKEUPEVENT\_UL.

of <User\_ValidateWakeupEvent> is fixed.

<span id="page-191-1"></span>CANIF\_USERVALIDATEWAKEUPEVENT\_UL equals ECUM the name

CANIF\_USERVALIDATEWAKEUPEVENT\_UL equals CDD, the name

of <User\_ValidateWakeupEvent> is selectable. If parameter CANIF\_WAKEUP\_CHECK\_VALIDATION\_API is disabled, no <User\_ValidateWakeupEvent> API can be configured.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: CANIF\_WAKEUP\_CHECK\_VALIDATION\_API,

be routed via <User\_ValidateWakeupEvent>. If parameter CANIF\_WAKEUP\_CHECK\_VALIDATION\_API is disabled, this

ECUM ECU State Manager

— AUTOSAR CONFIDENTIAL —

notifications about positive former requested wake up sources have to

VARIANT-POST-BUILD

<span id="page-191-0"></span>VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

CanIfDispatchUserValidateWakeupEventUL

**Name** CanIfDispatchUserValidateWakeupEventUL [ECUC\_CanIf\_00549]

**Description** This parameter defines the upper layer (UL) module to which the

parameter cannot be configured.

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucFunctionNameDef

false

false

**Multiplicity** 0..1

**Length** 1–32

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucEnumerationParamDef

false

false

**Range** CDD Complex Driver

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: CANIF\_WAKEUP\_CHECK\_VALIDATION\_API

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Multiplicity**

**Class**

193 of 212

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: ECU

> CanIfDispatchUserValidateWakeupEventName : EcucFunctionNameDef

> > CAN\_SM :EcucEnumerationLiteralDef CDD :EcucEnumerationLiteralDef

ECUM :EcucEnumerationLiteralDef CDD :EcucEnumerationLiteralDef

CDD :EcucEnumerationLiteralDef

CAN\_SM :EcucEnumerationLiteralDef CDD :EcucEnumerationLiteralDef

CanIfDispatchUserConfirmPnAvailabilityName : EcucFunctionNameDef

CAN\_SM :EcucEnumerationLiteralDef

CanIfDispatchUserCheckTrcvWakeFlagIndicationName : EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal +literal

+parameter

+parameter

+literal

+literal

+parameter

+literal

+literal

+literal

+literal

<span id="page-193-1"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

CDD :EcucEnumerationLiteralDef

CAN\_SM :EcucEnumerationLiteralDef

CDD :EcucEnumerationLiteralDef

CAN\_SM :EcucEnumerationLiteralDef

CDD :EcucEnumerationLiteralDef

CAN\_SM :EcucEnumerationLiteralDef

CanIfDispatchUserTrcvModeIndicationName : EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

+parameter

+literal +literal

+literal +literal

CanIfDispatchCfg : EcucParamConfContainerDef CanIfDispatchUserCtrlBusOffName : EcucFunctionNameDef

CanIfDispatchUserCtrlBusOffUL : EcucEnumerationParamDef

CanIfDispatchUserValidateWakeupEventUL : EcucEnumerationParamDef

CanIfDispatchUserCtrlModeIndicationName : EcucFunctionNameDef

CanIfDispatchUserCtrlModeIndicationUL : EcucEnumerationParamDef

CanIfDispatchUserTrcvModeIndicationUL : EcucEnumerationParamDef

CanIfDispatchUserClearTrcvWufFlagIndicationName : EcucFunctionNameDef

CanIfDispatchUserClearTrcvWufFlagIndicationUL : EcucEnumerationParamDef

CanIfDispatchUserCheckTrcvWakeFlagIndicationUL : EcucEnumerationParamDef

**Figure 10.8: AR\_EcucDef\_CanIfDispatchCfg**

— AUTOSAR CONFIDENTIAL —

lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

**SWS Item** [ECUC\_CanIf\_00546]

<span id="page-193-0"></span>**10.1.9 CanIfCtrlCfg**

194 of 212

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

CanIfDispatchUserConfirmPnAvailabilityUL : EcucEnumerationParamDef

**Container Name** CanIfCtrlCfg

**Parent Container** [CanIfCtrlCfg](#page-193-1)

false

**Name** CanIfCtrlId [ECUC\_CanIf\_00647]

false

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfCtrlCfg](#page-193-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

195 of 212

**Default Value** false

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Description** This container contains the configuration (parameters) of an adressed

configurable per CAN controller.

**Link time** – **Post-build time** –

**Description** This parameter abstracts from the CAN Driver specific parameter

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Description** This parameter defines if a respective controller of the referenced CAN Driver modules is queriable for wake up events.

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

<span id="page-194-0"></span>**Link time** – **Post-build time** –

True: Enabled False: Disabled

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Name** CanIfCtrlWakeupSupport [ECUC\_CanIf\_00637]

CAN controller by an underlying CAN Driver module. This container is

Controller. Each controller of all connected CAN Driver modules shall

be assigned to one specific ControllerId of the CanIf. Range: 0..number of configured controllers of all CAN Driver modules

VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Name** CanIfCtrlCanCtrlRef [ECUC\_CanIf\_00636]

**Type** Symbolic name reference to CanController

false

CanWakeupSourceRef

**Post-build time** –

dependency: amount of CAN controllers

**Description** This parameter references to the logical handle of the underlying CAN

controller from the CAN Driver module to be served by the CAN Interface module. The following parameters of CanController config

Range: 0..max. number of underlying supported CAN controllers

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

CanController : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from CanDrv)

> CanControllerId : EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true

> > (from CanDrv)

min = 0 max = 255

Document ID 012: AUTOSAR\_SWS\_CANInterface

+parameter

+destination

**Link time** X VARIANT-LINK-TIME,

CanIfCtrlCanCtrlRef : EcucSymbolicNameReferenceDef

CanIfCtrlId :EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 255

**Figure 10.9: AR\_EcucDef\_CanIfCtrlCfg**

— AUTOSAR CONFIDENTIAL —

+parameter

+parameter

+reference

CanIfCtrlWakeupSupport : EcucBooleanParamDef defaultValue = False

container shall be referenced by this link: CanControllerId,

**Parent Container** [CanIfCtrlCfg](#page-193-1)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

+container

CanIfCtrlDrvCfg : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanIf :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIfCtrlCfg : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

196 of 212

**Value**

<span id="page-196-0"></span>**10.1.10 CanIfCtrlDrvCfg**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [CanIfCtrlDrvCfg](#page-196-1)

**Scope / Dependency** scope: local

**Parent Container** [CanIfCtrlDrvCfg](#page-196-1)

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

197 of 212

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_CanIf\_00253] **Container Name** CanIfCtrlDrvCfg

false

**Description** Configuration parameters for all the underlying CAN Driver modules

**Link time** – **Post-build time** –

**Post-build time** –

Vendor ID) from the CAN driver.

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

**Name** CanIfCtrlDrvNameRef [ECUC\_CanIf\_00638]

driver module.

**Description** CAN Interface Driver Reference.

**Type** Reference to CanGeneral

false

**Name** CanIfCtrlDrvInitHohConfigRef [ECUC\_CanIf\_00642]

**Description** Reference to the Init Hoh Configuration

**Type** Reference to CanIfInitHohCfg

false

<span id="page-196-1"></span>are aggregated under this container. For each CAN Driver module a

VARIANT-LINK-TIME, VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

seperate instance of this container has to be provided.

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Pre-compile time** X VARIANT-PRE-COMPILE

This reference can be used to get any information (Ex. Driver Name,

The CAN Driver name can be derived from the ShortName of the CAN

**Link time** X VARIANT-LINK-TIME,

> CanGeneral : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1 (from CanDrv)

CanIfInitHohCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

of an adressed CAN controller by an underlying CAN Driver module. This container is configurable per CAN

+destination

<span id="page-197-1"></span>CAN transceivers by each underlying CAN Transceiver Driver module. For each CAN transceiver Driver a seperate instance of this container

> VARIANT-LINK-TIME, VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE,

+destination

**Included Containers**

CanIfCtrlDrvCfg : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

<span id="page-197-0"></span>**10.1.11 CanIfTrcvDrvCfg**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

198 of 212

**SWS Item** [ECUC\_CanIf\_00273] **Container Name** CanIfTrcvDrvCfg

CanIf :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Container Name Multiplicity Scope / Dependency**

The values for "CanIfDriverName" and "CanIfDriverVendorId" can be found in the "CommonPublishedInformation" of the corresponding CAN driver's configuration description.

+reference

+reference

shall be provided.

**Link time** – **Post-build time** –

false

[CanIfCtrlCfg](#page-193-1) 1..\* This container contains the configuration (parameters)

controller.

CanIfCtrlDrvNameRef : EcucReferenceDef

CanIfCtrlDrvInitHohConfigRef : EcucReferenceDef

**Figure 10.10: AR\_EcucDef\_CanIfCtrlDrvCfg**

**Description** This container contains the configuration (parameters) of all addressed

— AUTOSAR CONFIDENTIAL —

one addressed CAN transceiver by the underlying CAN Transceiver Driver module. For each CAN transceiver a seperate instance of this container has to be provided.

> CanIfTrcvCfg : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-198-1"></span>addressed CAN transceiver by the underlying CAN Transceiver Driver

VARIANT-LINK-TIME, VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

module. For each CAN transceiver a seperate instance of this

**Pre-compile time** X VARIANT-PRE-COMPILE,

parameter Transceiver. Each transceiver of all connected CAN Transceiver Driver modules shall be assigned to one specific

Range: 0..number of configured transceivers of all CAN Transceiver

**Included Containers**

<span id="page-198-0"></span>**10.1.12 CanIfTrcvCfg**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

199 of 212

**Range** 0 .. 255

**Multiplicity**

**Multiplicity**

**Container Name Multiplicity Scope / Dependency**

CanIfTrcvDrvCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

**SWS Item** [ECUC\_CanIf\_00587]

false

**Name** CanIfTrcvId [ECUC\_CanIf\_00654]

**Container Name** CanIfTrcvCfg

**Parent Container** [CanIfTrcvCfg](#page-198-1)

CanIf :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

[CanIfTrcvCfg](#page-198-1) 1..\* This container contains the configuration (parameters) of

+subContainer

**Figure 10.11: AR\_EcucDef\_CanIfTrcvDrvCfg**

**Description** This container contains the configuration (parameters) of one

container has to be provided.

**Link time** – **Post-build time** –

**Description** This parameter abstracts from the CAN Transceiver Driver specific

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

— AUTOSAR CONFIDENTIAL —

TransceiverId of the CanIf.

Driver modules

**Default Value Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTrcvCfg](#page-198-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTrcvCfg](#page-198-1)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

200 of 212

false

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This parameter defines if a respective transceiver of the referenced

True: Enabled False: Disabled

**Post-build time** –

**Description** This parameter references to the logical handle of the underlying CAN

**Name** CanIfTrcvCanTrcvRef [ECUC\_CanIf\_00605]

CAN Interface module.

**Post-build time** –

dependency: amount of CAN transceivers

— AUTOSAR CONFIDENTIAL —

**Type** Symbolic name reference to CanTrcvChannel

false

<span id="page-199-0"></span>CAN Transceiver Driver modules is queriable for wake up events.

**Pre-compile time** X VARIANT-PRE-COMPILE

transceiver from the CAN transceiver driver module to be served by the

Range: 0..max. number of underlying supported CAN transceivers

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Name** CanIfTrcvWakeupSupport [ECUC\_CanIf\_00606]

**Value**

CanTrcvChannel :EcucParamConfContainerDef

(from CanTrcv)

CanTrcvChannelId : EcucIntegerParamDef symbolicNameValue = true

max = 255 (from CanTrcv)

+parameter

upperMultiplicity = \* lowerMultiplicity = 1

VARIANT-LINK-TIME, VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

CanTrcvWakeupSourceRef : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 (from CanTrcv)

+reference

CanIfTrcvCfg : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-200-0"></span>**10.1.13 CanIfInitHohCfg**

**Post-Build Variant**

**Configuration Class**

**Included Containers**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

201 of 212

**SWS Item** [ECUC\_CanIf\_00257] **Container Name** CanIfInitHohCfg

false

**Container Name Multiplicity Scope / Dependency**

CanIfTrcvWakeupSupport : EcucBooleanParamDef defaultValue = False

CanIfTrcvId :EcucIntegerParamDef

min = 0 max = 255

+parameter

+parameter

CanIfTrcvCanTrcvRef : EcucSymbolicNameReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference +destination

**Figure 10.12: AR\_EcucDef\_CanIfTrcvCfg**

**Description** This container contains the references to the configuration setup of

**Pre-compile time** X VARIANT-PRE-COMPILE,

each hardware receive object (HRH).

<span id="page-200-1"></span>each underlying CAN Driver.

**Link time** – **Post-build time** –

[CanIfHrhCfg](#page-203-0) 0..\* This container contains configuration parameters for

[CanIfHthCfg](#page-201-1) 0..\* This container contains parameters related to each HTH.

— AUTOSAR CONFIDENTIAL —

symbolicNameValue = true

CanIfTrcvDrvCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

+subContainer

CanIf :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIfHrhCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHthCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Figure 10.13: AR\_EcucDef\_CanIfInitHohCfg**

**Description** This container contains parameters related to each HTH.

**Description** Reference to controller Id to which the HTH belongs to. A controller can contain one or more HTHs.

+subContainer

CanIfInitCfg :EcucParamConfContainerDef

CanIfInitHohCfg : EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item** [ECUC\_CanIf\_00258]

<span id="page-201-1"></span>true

**Name** CanIfHthCanCtrlIdRef [ECUC\_CanIf\_00625]

**Container Name** CanIfHthCfg

**Parent Container** [CanIfHthCfg](#page-201-1)

**Scope / Dependency** scope: ECU

**Type** Reference to CanIfCtrlCfg

true

<span id="page-201-0"></span>**10.1.14 CanIfHthCfg**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

202 of 212

**Multiplicity**

**Multiplicity**

+subContainer

**Name** CanIfHthIdSymRef [ECUC\_CanIf\_00627]

this reference:

**Type** Symbolic name reference to CanHardwareObject

**Post-build time** –

CanIfHthIdSymRef : EcucSymbolicNameReferenceDef

CanIfHthCanCtrlIdRef : EcucReferenceDef

false

+reference

+reference

**Description** The parameter refers to a particular HTH object in the CanDrv

<span id="page-202-1"></span>configuration (see CanHardwareObject ECUC\_Can\_00324).

**Pre-compile time** X VARIANT-PRE-COMPILE

CanObjectId :EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true

+parameter

+destination

+destination

(from CanDrv)

min = 0 max = 65535

**Figure 10.14: AR\_EcucDef\_CanIfHthCfg**

— AUTOSAR CONFIDENTIAL —

VARIANT-POST-BUILD

CanHardwareObject : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from CanDrv)

+parameter

Document ID 012: AUTOSAR\_SWS\_CANInterface

CanHandleType : EcucEnumerationParamDef (from CanDrv)

CanIfCtrlCfg : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Link time** X VARIANT-LINK-TIME,

• CanHandleType (see ECUC\_Can\_00323) • CanObjectId (see ECUC\_Can\_00326)

CanIf receives the following information of the CanDrv module by

**Parent Container** [CanIfHthCfg](#page-201-1)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

CanIfHthCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-202-0"></span>**10.1.15 CanIfHrhCfg**

203 of 212

CanIfInitHohCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Value**

**SWS Item** [ECUC\_CanIf\_00259]

true

**Description** This container contains configuration parameters for each hardware

**Description** Selects the hardware receive objects by using the HRH range/list from

**Post-build time** –

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Description** Reference to controller Id to which the HRH belongs to. A controller can contain one or more HRHs.

**Name** CanIfHrhCanCtrlIdRef [ECUC\_CanIf\_00631]

has to be performed at during receive processing.

**Pre-compile time** X VARIANT-PRE-COMPILE

CAN Driver configuration to define, for which HRH a software filtering

True: Software filtering is enabled False: Software filtering is enabled

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-203-0"></span>receive object (HRH).

**Name** CanIfHrhSoftwareFilter [ECUC\_CanIf\_00632]

**Container Name** CanIfHrhCfg

**Parent Container** [CanIfHrhCfg](#page-203-0)

**Type** EcucBooleanParamDef

false

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** true

**Scope / Dependency** scope: local

**Parent Container** [CanIfHrhCfg](#page-203-0)

**Scope / Dependency** scope: ECU

**Type** Reference to CanIfCtrlCfg

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

204 of 212

**Multiplicity**

**Multiplicity**

**Name** CanIfHrhIdSymRef [ECUC\_CanIf\_00634]

this reference:

**Type** Symbolic name reference to CanHardwareObject

true

**Container Name Multiplicity Scope / Dependency**

**Description** The parameter refers to a particular HRH object in the CanDrv

[CanIfHrhRangeCfg](#page-205-1) 0..\* Defines the parameters required for configurating

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-204-0"></span>configuration (see CanHardwareObject ECUC\_Can\_00324).

**Pre-compile time** X VARIANT-PRE-COMPILE

multiple CANID ranges for a given same HRH.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

• CanHandleType (see ECUC\_Can\_00323) • CanObjectId (see ECUC\_Can\_00326)

CanIf receives the following information of the CanDrv module by

**Parent Container** [CanIfHrhCfg](#page-203-0)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Value**

**Class**

> CanHardwareObject : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanIfCtrlCfg : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

(from CanDrv)

+parameter

CanHandleType : EcucEnumerationParamDef (from CanDrv)

CanObjectId :EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true

(from CanDrv)

Document ID 012: AUTOSAR\_SWS\_CANInterface

min = 0 max = 65535

+parameter

+destination

+destination

CanIfHrhIdSymRef : EcucSymbolicNameReferenceDef

CanIfHrhSoftwareFilter : EcucBooleanParamDef defaultValue = True

+reference

+reference

+subContainer

+parameter

CanIfHrhRangeCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.15: AR\_EcucDef\_CanIfHrhCfg**

**Description** Defines the parameters required for configurating multiple CANID ranges for a given same HRH.

— AUTOSAR CONFIDENTIAL —

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

CanIfHrhCanCtrlIdRef : EcucReferenceDef

CanIfHrhCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-205-0"></span>**10.1.16 CanIfHrhRangeCfg**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

206 of 212

**SWS Item** [ECUC\_CanIf\_00628] **Container Name** CanIfHrhRangeCfg

<span id="page-205-1"></span>true

+subContainer

CanIfInitHohCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Name** CanIfHrhRangeBaseId [ECUC\_CanIf\_00825]

**Description** CAN Identifier used as base value in combination with

CanIfHrhRangeRxPduRangeCanIdType.

CanIfHrhRangeMask for a masked ID range in which all CAN Ids shall pass the software filtering. The size of this parameter is limited by

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

masked ID range in which all CAN Ids shall pass the software filtering.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Used as mask value in combination with CanIfHrhRangeBaseId for a

The size of this parameter is limited by CanIfHrhRangeRxPduRangeCanIdType.

**Parent Container** [CanIfHrhRangeCfg](#page-205-1)

**Type** EcucIntegerParamDef

true

true

**Name** CanIfHrhRangeMask [ECUC\_CanIf\_00826]

**Range** 0 .. 536870911

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

207 of 212

**Parent Container** [CanIfHrhRangeCfg](#page-205-1)

**Type** EcucIntegerParamDef

true

true

**Range** 0 .. 536870911

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Name** CanIfHrhRangeRxPduLowerCanId [ECUC\_CanIf\_00629]

**Description** Lower CAN Identifier of a receive CAN L-PDU for identifier range

**Name** CanIfHrhRangeRxPduRangeCanIdType [ECUC\_CanIf\_00644]

**Description** Specifies whether a configured Range of CAN Ids shall only consider standard CAN Ids or extended CAN Ids.

**Range** EXTENDED All the CANIDs are of type extended

**Name** CanIfHrhRangeRxPduUpperCanId [ECUC\_CanIf\_00630]

**Description** Upper CAN Identifier of a receive CAN L-PDU for identifier range

— AUTOSAR CONFIDENTIAL —

definition, in which all CAN Ids shall pass the software filtering.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

only (29 bit). STANDARD All the CANIDs are of type standard only (11bit).

**Pre-compile time** X VARIANT-PRE-COMPILE

definition, in which all CAN Ids shall pass the software filtering.

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [CanIfHrhRangeCfg](#page-205-1)

**Type** EcucIntegerParamDef

true

true

**Range** 0 .. 536870911

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Multiplicity**

208 of 212

**Parent Container** [CanIfHrhRangeCfg](#page-205-1)

**Type** EcucIntegerParamDef

true

**Range** 0 .. 536870911

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [CanIfHrhRangeCfg](#page-205-1)

**Type** EcucEnumerationParamDef

true

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

> STANDARD : EcucEnumerationLiteralDef

> EXTENDED : EcucEnumerationLiteralDef

+literal

<span id="page-208-1"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

+literal

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

> CanIfHrhRangeRxPduLowerCanId : EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 536870911

CanIfHrhRangeRxPduRangeCanIdType : EcucEnumerationParamDef

> CanIfHrhRangeBaseId : EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 536870911 CanIfHrhRangeMask : EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 536870911

**Figure 10.16: AR\_EcucDef\_CanIfHrhRangeCfg**

— AUTOSAR CONFIDENTIAL —

CanIfHrhRangeRxPduUpperCanId : EcucIntegerParamDef

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

CanIfHrhCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhRangeCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-208-0"></span>**10.1.17 CanIfBufferCfg**

209 of 212

**SWS Item** [ECUC\_CanIf\_00832]

**Container Name** CanIfBufferCfg

true

**Value**

**Class**

**Multiplicity**

**Description** This container contains the Txbuffer configuration. Multiple buffers with

**Description** This parameter defines the number of CanIf Tx L-PDUs which can be

FULL, this parameter equals 0 for this TxBuffer.

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255 **Default Value** 0

**Scope / Dependency** scope: local

**Parent Container** [CanIfBufferCfg](#page-208-1)

**Type** Reference to CanIfHthCfg

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

210 of 212

**Parent Container** [CanIfBufferCfg](#page-208-1)

**Type** EcucIntegerParamDef

true

**Name** CanIfBufferHthRef [ECUC\_CanIf\_00833]

true

**Name** CanIfBufferSize [ECUC\_CanIf\_00834]

**Multiplicity**

**Multiplicity**

different sizes could be configured. If CanIfBufferSize

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-209-1"></span>buffered in one Txbuffer. If this value equals 0, the CanIf does not perform Txbuffering for the CanIf Tx L-PDUs which are assigned to this Txbuffer. If CanIfPublicTxBuffering equals False, this parameter equals 0 for all TxBuffer. If the CanHandleType of the referred HTH equals

**Pre-compile time** X VARIANT-PRE-COMPILE

hardware objects configured for transmission. All the CanIf Tx L-PDUs

refer via the CanIfBufferCfg and this parameter to the HTHs if

Each HTH shall not be assigned to more than one buffer.

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-209-0"></span>dependency: CanIfPublicTxBuffering, CanHandleType

**Description** Reference to HTH, that defines the hardware object or the pool of

TxBuffering is enabled, or not.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

CanIfBufferCfg the corresponding CanIfHthCfg.

(ECUC\_CanIf\_00834) equals 0, the CanIf Tx L-PDU only refers via this

> CanIfHthCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

**Scope / Dependency** scope: local

CanIfBufferSize : EcucIntegerParamDef

**Figure 10.17: AR\_EcucDef\_CanIfBufferCfg**

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

CanIfBufferHthRef : EcucReferenceDef

min = 0 max = 255 defaultValue = 0

+parameter

+reference

CanIfBufferCfg : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**No Included Containers**

<span id="page-211-0"></span>**A Not applicable requirements**

212 of 212

<span id="page-211-1"></span>**[SWS\_CANIF\_00999]** d These requirements are not applicable to this specification. c*[\(SRS\\_BSW\\_00159,](#page-25-3) [SRS\\_BSW\\_00167,](#page-25-4) [SRS\\_BSW\\_00170,](#page-25-5) [SRS\\_BSW\\_00416,](#page-27-8) [SRS\\_BSW\\_00168,](#page-25-6) [SRS\\_BSW\\_00423,](#page-27-9) [SRS\\_BSW\\_00424,](#page-27-10) [SRS\\_BSW\\_00425,](#page-27-11) [SRS\\_BSW\\_00426,](#page-27-12) [SRS\\_BSW\\_00427,](#page-27-13) [SRS\\_BSW\\_00428,](#page-27-14) [SRS\\_BSW\\_00429,](#page-27-15) [SRS\\_BSW\\_00432,](#page-27-16) [SRS\\_BSW\\_00433,](#page-27-17) [SRS\\_BSW\\_00336,](#page-26-2) [SRS\\_BSW\\_00417,](#page-27-18) [SRS\\_BSW\\_00164,](#page-25-7) [SRS\\_BSW\\_00007,](#page-25-8) [SRS\\_BSW\\_00307,](#page-25-9) [SRS\\_BSW\\_00373,](#page-27-19) [SRS\\_BSW\\_00328,](#page-26-4) [SRS\\_BSW\\_00378,](#page-27-20) [SRS\\_BSW\\_00306,](#page-25-10) [SRS\\_BSW\\_00308,](#page-25-11) [SRS\\_BSW\\_00309,](#page-25-12) [SRS\\_BSW\\_00330,](#page-26-5) [SRS\\_BSW\\_00172,](#page-25-13) [SRS\\_BSW\\_00010,](#page-25-14)*

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

*[SRS\\_BSW\\_00341,](#page-26-6) [SRS\\_BSW\\_00334,](#page-26-7) [SRS\\_Can\\_01139,](#page-29-6) [SRS\\_Can\\_01014\)](#page-28-21)*