**Document Title** Specification of CAN Interface

**Document Change History**

• BusMirroring (CONC\_634)

Cancel Transmit APIs • Header File Cleanup

• Minor corrections • Editorial changes

• Remove CCMSM

and variants

CAN • Removed

— AUTOSAR CONFIDENTIAL —

• Editorial changes

• Full CAN FD Support

• Small improvements

• Introduction of Runtime errors • Replace Can\_ReturnType with Std\_ReturnType overlay

• Rework MetaData handling • Reliable TxConfirmation

• Removed deprecated APIs

• Error Active/Passive State API

• Clarified wakeup, buffering, transmit,

• Global Time Synchronization over

CanIf\_CancelTxConfirmation

Document ID 012: AUTOSAR\_SWS\_CANInterface

• Receive Data Length Check per Pdu • Remove dummy implementations for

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

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

• Removed BSW Exclusive areas • Set ICOM support to optional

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

description in [chapter](#page-129-0) [9](#page-129-0)

• Small improvements

wake-up

Information"

via NM PDUs

BusOff Recovery

• WakeupSourceRefIn and WakeupSourceRefOut

and Can\_HwHandleType • Transceiver types of chapter 8. shifted to transceiver SWS

• PduInfoPtr instead of SduDataPtr • Introduction of Can\_GeneralTypes.h

Document ID 012: AUTOSAR\_SWS\_CANInterface

• Can\_IdType handling • Small improvements

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2 of 212

AUTOSAR Release Management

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

[6 Requirements Tracing](#page-22-0) 23

[7 Functional specification](#page-27-0) 28

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[7.1 General Functionality](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2 Hardware object handles](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3 Static L-PDUs](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4 Dynamic L-PDUs](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.4.1 Dynamic Transmit L-PDUs](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [7.4.2 Dynamic receive L-PDUs](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [7.5 Physical channel view](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.6 CAN Hardware Unit](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.7 BasicCAN and FullCAN reception](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [7.8 Initialization](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.9 Transmit request](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.10 Transmit data flow](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.11 Transmit buffering](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.11.1 General behavior](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.11.2 Buffer characteristics](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [7.11.2.1 Storage of L-PDUs in the transmit L-PDU buffer](#page-42-1) . . . 43 [7.11.2.2 Clearance of transmit L-PDU buffers](#page-43-0) . . . . . . . . . 44 [7.11.2.3 Initialization of transmit L-PDU buffers](#page-44-0) . . . . . . . . 45 [7.11.3 Data integrity of transmit L-PDU buffers](#page-44-1) . . . . . . . . . . . . 45

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . 15 [3.2 Related specification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Limitations](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2 Applicability to car domains](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17

[5.1 Upper Protocol Layers](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2 Initialization: Ecu State Manager](#page-18-1) . . . . . . . . . . . . . . . . . . . . . 19 [5.3 Mode Control: CAN State Manager](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19 [5.4 Lower layers: CAN Driver](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.5 Lower layers: CAN Transceiver Driver](#page-19-0) . . . . . . . . . . . . . . . . . . 20 [5.6 Configuration](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.7 File structure](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.7.1 Code file structure](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.7.2 Header file structure](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . 22

[7.12 Transmit confirmation](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.13 Receive data flow](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.14 Receive indication](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.15 Read received data](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.16 Read Tx/Rx notification status](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51 [7.17 Data integrity](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.18 CAN Controller Mode](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.18.1 General Functionality](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . 52 [7.18.2 CAN Controller Operation Modes](#page-52-0) . . . . . . . . . . . . . . . 53 [7.18.3 Controller Mode Transitions](#page-53-0) . . . . . . . . . . . . . . . . . . . 54 [7.18.4 Wake-up](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.18.4.1 Wake-up detection](#page-54-1) . . . . . . . . . . . . . . . . . . . 55 [7.18.4.2 Wake-up Validation](#page-54-2) . . . . . . . . . . . . . . . . . . . 55

[7.19 PDU channel mode control](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.19.1 PDU channel groups](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . 57 [7.19.2 PDU channel modes](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . 58 [7.19.2.1 CANIF\\_OFFLINE](#page-57-1) . . . . . . . . . . . . . . . . . . . . 58 [7.19.2.2 CANIF\\_ONLINE](#page-59-0) . . . . . . . . . . . . . . . . . . . . 60 [7.19.2.3 CANIF\\_OFFLINE\\_ACTIVE](#page-59-1) . . . . . . . . . . . . . . 60

[7.20 Software receive filter](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.20.1 Software filtering concept](#page-60-0) . . . . . . . . . . . . . . . . . . . . 61 [7.20.2 Software filter algorithms](#page-61-0) . . . . . . . . . . . . . . . . . . . . 62 [7.21 Data Length Check](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.22 L-SDU dispatcher to upper layers](#page-62-0) . . . . . . . . . . . . . . . . . . . . . 63 [7.23 Polling mode](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.24 Multiple CAN Driver support](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.24.1 Transmit requests by using multiple CAN Drivers](#page-63-1) . . . . . . . 64 [7.24.2 Notification mechanism using multiple CAN Drivers](#page-65-0) . . . . . 66 [7.25 Partial Networking](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.26 CAN FD Support](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.27 Error classification](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.27.1 Development Errors](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . 70 [7.27.2 Runtime Errors](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.27.3 Transient Faults](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.27.4 Production Errors](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.27.5 Extended Production Errors](#page-70-2) . . . . . . . . . . . . . . . . . . . 71 [7.28 Error detection](#page-70-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.29 Error notification](#page-70-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71

[8 API specification](#page-71-0) 72

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

7 of 212

[8.1 Imported types](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.2 Type definitions](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.2.1 CanIf\\_ConfigType](#page-71-3) . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.2.2 CanIf\\_PduModeType](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . 73 [8.2.3 CanIf\\_NotifStatusType](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . 73 [8.3 Function definitions](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74

[8.3.1 CanIf\\_Init](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.3.2 CanIf\\_DeInit](#page-73-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.3.3 CanIf\\_SetControllerMode](#page-74-0) . . . . . . . . . . . . . . . . . . . . 75 [8.3.4 CanIf\\_GetControllerMode](#page-75-0) . . . . . . . . . . . . . . . . . . . . 76 [8.3.5 CanIf\\_GetControllerErrorState](#page-76-0) . . . . . . . . . . . . . . . . . 77 [8.3.6 CanIf\\_Transmit](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.3.7 CanIf\\_ReadRxPduData](#page-79-0) . . . . . . . . . . . . . . . . . . . . . 80 [8.3.8 CanIf\\_ReadTxNotifStatus](#page-80-0) . . . . . . . . . . . . . . . . . . . . 81 [8.3.9 CanIf\\_ReadRxNotifStatus](#page-81-0) . . . . . . . . . . . . . . . . . . . . 82 [8.3.10 CanIf\\_SetPduMode](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . 83 [8.3.11 CanIf\\_GetPduMode](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . 84 [8.3.12 CanIf\\_GetVersionInfo](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . 85 [8.3.13 CanIf\\_SetDynamicTxId](#page-84-1) . . . . . . . . . . . . . . . . . . . . . 85 [8.3.14 CanIf\\_SetTrcvMode](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . 86 [8.3.15 CanIf\\_GetTrcvMode](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88 [8.3.16 CanIf\\_GetTrcvWakeupReason](#page-88-0) . . . . . . . . . . . . . . . . . 89 [8.3.17 CanIf\\_SetTrcvWakeupMode](#page-89-0) . . . . . . . . . . . . . . . . . . 90 [8.3.18 CanIf\\_CheckWakeup](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . 92 [8.3.19 CanIf\\_CheckValidation](#page-92-0) . . . . . . . . . . . . . . . . . . . . . 93 [8.3.20 CanIf\\_GetTxConfirmationState](#page-93-0) . . . . . . . . . . . . . . . . . 94 [8.3.21 CanIf\\_ClearTrcvWufFlag](#page-94-0) . . . . . . . . . . . . . . . . . . . . 95 [8.3.22 CanIf\\_CheckTrcvWakeFlag](#page-95-0) . . . . . . . . . . . . . . . . . . . 96 [8.3.23 CanIf\\_SetBaudrate](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . 96 [8.3.24 CanIf\\_SetIcomConfiguration](#page-96-0) . . . . . . . . . . . . . . . . . . 97 [8.3.25 CanIf\\_GetControllerRxErrorCounter](#page-97-0) . . . . . . . . . . . . . . 98 [8.3.26 CanIf\\_GetControllerTxErrorCounter](#page-98-0) . . . . . . . . . . . . . . 99 [8.3.27 CanIf\\_EnableBusMirroring](#page-99-0) . . . . . . . . . . . . . . . . . . . 100 [8.4 Callback notifications](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [8.4.1 CanIf\\_TriggerTransmit](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . 101 [8.4.2 CanIf\\_TxConfirmation](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . 102 [8.4.3 CanIf\\_RxIndication](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . 103 [8.4.4 CanIf\\_ControllerBusOff](#page-103-0) . . . . . . . . . . . . . . . . . . . . . 104 [8.4.5 CanIf\\_ConfirmPnAvailability](#page-104-0) . . . . . . . . . . . . . . . . . . 105 [8.4.6 CanIf\\_ClearTrcvWufFlagIndication](#page-105-0) . . . . . . . . . . . . . . . 106 [8.4.7 CanIf\\_CheckTrcvWakeFlagIndication](#page-106-0) . . . . . . . . . . . . . 107 [8.4.8 CanIf\\_ControllerModeIndication](#page-107-0) . . . . . . . . . . . . . . . . 108 [8.4.9 CanIf\\_TrcvModeIndication](#page-108-0) . . . . . . . . . . . . . . . . . . . 109 [8.4.10 CanIf\\_CurrentIcomConfiguration](#page-109-0) . . . . . . . . . . . . . . . . 110 [8.5 Scheduled functions](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.6 Expected interfaces](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.6.1 Mandatory interfaces](#page-110-2) . . . . . . . . . . . . . . . . . . . . . . 111 [8.6.2 Optional interfaces](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.6.3 Configurable interfaces](#page-114-0) . . . . . . . . . . . . . . . . . . . . . 115 [8.6.3.1 <User\\_TriggerTransmit>](#page-114-1) . . . . . . . . . . . . . . . . 115 [8.6.3.2 <User\\_TxConfirmation>](#page-116-0) . . . . . . . . . . . . . . . . 117 [8.6.3.3 <User\\_RxIndication>](#page-117-0) . . . . . . . . . . . . . . . . . . 118

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[8.6.3.4 <User\\_ValidateWakeupEvent>](#page-119-0) . . . . . . . . . . . . 120 [8.6.3.5 <User\\_ControllerBusOff>](#page-120-0) . . . . . . . . . . . . . . . 121 [8.6.3.6 <User\\_ConfirmPnAvailability>](#page-122-0) . . . . . . . . . . . . . 123 [8.6.3.7 <User\\_ClearTrcvWufFlagIndication>](#page-123-0) . . . . . . . . . 124 [8.6.3.8 <User\\_CheckTrcvWakeFlagIndication>](#page-124-0) . . . . . . . . 125 [8.6.3.9 <User\\_ControllerModeIndication>](#page-125-0) . . . . . . . . . . 126 [8.6.3.10 <User\\_TrcvModeIndication>](#page-126-0) . . . . . . . . . . . . . . 127

[9 Sequence diagrams](#page-129-0) 130

[10 Configuration specification](#page-148-0) 149

[A Not applicable requirements](#page-211-0) 212

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

9 of 212

[10.1 Containers and configuration parameters](#page-148-1) . . . . . . . . . . . . . . . . . 149 [10.1.1 CanIf](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [10.1.2 CanIfPrivateCfg](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . 152 [10.1.3 CanIfPublicCfg](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 154 [10.1.4 CanIfInitCfg](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [10.1.5 CanIfTxPduCfg](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [10.1.6 CanIfRxPduCfg](#page-175-0) . . . . . . . . . . . . . . . . . . . . . . . . . 176 [10.1.7 CanIfRxPduCanIdRange](#page-183-0) . . . . . . . . . . . . . . . . . . . . 184 [10.1.8 CanIfDispatchCfg](#page-183-1) . . . . . . . . . . . . . . . . . . . . . . . . 184 [10.1.9 CanIfCtrlCfg](#page-193-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 194 [10.1.10 CanIfCtrlDrvCfg](#page-196-0) . . . . . . . . . . . . . . . . . . . . . . . . . 197 [10.1.11 CanIfTrcvDrvCfg](#page-197-0) . . . . . . . . . . . . . . . . . . . . . . . . . 198 [10.1.12 CanIfTrcvCfg](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 199 [10.1.13 CanIfInitHohCfg](#page-200-0) . . . . . . . . . . . . . . . . . . . . . . . . . 201 [10.1.14 CanIfHthCfg](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 202 [10.1.15 CanIfHrhCfg](#page-202-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 203 [10.1.16 CanIfHrhRangeCfg](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . 206 [10.1.17 CanIfBufferCfg](#page-208-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 209

[9.1 Transmit request \(single CAN Driver\)](#page-129-1) . . . . . . . . . . . . . . . . . . . 130 [9.2 Transmit request \(multiple CAN Drivers\)](#page-130-0) . . . . . . . . . . . . . . . . . 131 [9.3 Transmit confirmation \(interrupt mode\)](#page-132-0) . . . . . . . . . . . . . . . . . . 133 [9.4 Transmit confirmation \(polling mode\)](#page-133-0) . . . . . . . . . . . . . . . . . . . 134 [9.5 Transmit confirmation \(with buffering\)](#page-134-0) . . . . . . . . . . . . . . . . . . . 135 [9.6 Trigger Transmit Request](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [9.7 Receive indication \(interrupt mode\)](#page-137-0) . . . . . . . . . . . . . . . . . . . . 138 [9.8 Receive indication \(polling mode\)](#page-139-0) . . . . . . . . . . . . . . . . . . . . . 140 [9.9 Read received data](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [9.10 Start CAN network](#page-143-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [9.11 BusOff notification](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [9.12 BusOff recovery](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147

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

[CanIf](#page-12-1) fulfils main control flow and data flow requirements of the PDU Router and upper layer communication modules of the AUTOSAR COM stack: *transmit request processing*, *transmit confirmation* / *receive indication* / *error notification* and *start* / *stop* of a [CAN Controller](#page-12-2) and thus *waking up* / *participating on a network*. Its data processing and notification API is based on [CAN L-SDUs](#page-12-3), whereas APIs for control

In case of [Transmit Requests](#page-13-0) [CanIf](#page-12-1) completes the [L-PDU](#page-12-4) transmission with corresponding parameters and relays the [CAN L-PDU](#page-12-4) via the appropriate [CanDrv](#page-12-5) to the

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

and mode handling provides a [CAN Controller](#page-12-2) related view.

hardware device.

[CAN Controller](#page-12-2). At reception [CanIf](#page-12-1) distributes the [Received L-PDUs](#page-13-1) as [L-](#page-12-3)[SDUs](#page-12-3) to the upper layer. The assignment between Receive [L-SDU](#page-12-3) and upper layer is statically configured. At transmit confirmation [CanIf](#page-12-1) is responsible for the notifica-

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

**References**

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

(see [Figure](#page-17-1) [5.1\)](#page-17-1).

18 of 212

This section describes the relations to other modules within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information and services, which are required by the CAN Interface Layer from other modules

<span id="page-17-1"></span>**Figure 5.1: CANIF dependencies in AUTOSAR BSW**

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-18-0"></span>**5.1 Upper Protocol Layers**

module (Abbr.: [J1939Nm](#page-12-13)).

[tion](#page-50-1) [7.17](#page-50-1) ["Data integrity"](#page-50-1).

refer directly to the CAN Hardware.

Controllers and CAN Transceivers.

19 of 212

<span id="page-18-3"></span>**5.4 Lower layers: CAN Driver**

content of received and transmitted frames.

<span id="page-18-1"></span>**5.2 Initialization: Ecu State Manager**

<span id="page-18-2"></span>**5.3 Mode Control: CAN State Manager**

position in the AUTOSAR Basic Software Architecture.

control of operation modes is done in CanSm only.

Inside the AUTOSAR BSW architecture the upper layers of the CAN Interface module (Abbr.: [CanIf](#page-12-1)) are represented by the PDU Router module (Abbr.: [PduR](#page-12-6)), CAN Network Management module (Abbr.: [CanNm](#page-12-7)), CAN Transport Layer module (Abbr.: [CanTp](#page-12-8)), CAN State Manager module (Abbr.: [CanSm](#page-12-9)), ECU State Manager module (Abbr.: [EcuM](#page-12-10)), Complex Driver modules (Abbr.: *CDD*), Universal Calibration Protocol module (Abbr.: *XCP*), Global Time Synchronization over CAN (Abbr.: [CanTSyn](#page-12-11)), J1939 Transport Layer module (Abbr.: [J1939Tp](#page-12-12)) and J1939 Network Management

The AUTOSAR BSW architecture indicates that the application data buffers are located in the upper layer, to which they belong. Direct access to these buffers is prohibited. The buffer location is passed by the CanIf from or to the CAN Driver module (Abbr.: [CanDrv](#page-12-5)) during transmission and reception. During execution of these transmission/reception indication services buffer location is passed. Data integrity is guaranteed by use of lock mechanisms each time the buffer has been accessed. See [sec-](#page-50-1)

The API used by the CanIf consists of notification services as basic agents for the transfer of CAN related data (i.e. Data Length) to the target upper layer. The call parameters of these services points to the information buffered in the CanDrv or they

In addition, the CanIf supports a callout to the Bus Mirroring module, to report the

The EcuM initializes the CanIf (refer to [\[3,](#page-14-4) Specification of ECU State Manager]).

The CanSm module is responsible for mode control management of all supported CAN

The main lower layer CAN device driver is represented by the CanDrv (see [\[1,](#page-14-2) Specification of CAN Driver]). The CanIf has a close relation to the CanDrv as a result of its

The CanDrv provides a hardware abstracted access to the CAN Controller only, but

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

The CanDrv detects and processes events of the CAN Controllers and notifies those

The CanIf passes operation mode requests of the CanSm to the corresponding under-

[CanDrv](#page-12-5) provides a normalized L-PDU to ensure hardware independence of [CanIf](#page-12-1). The pointer to this normalized L-PDU points either to a temporary buffer (for e.g. data normalizing) or to the CAN hardware dependent [CanDrv](#page-12-5). For [CanIf](#page-12-1) the kind of L-PDU

The CanIf provides notification services used by the CanDrv in all notifications scenarios, for example: *transmit confirmation* [\(subsection](#page-101-0) [8.4.2](#page-101-0) ["CanIf\\_TxConfirmation"](#page-101-0), see [\[SWS\\_CANIF\\_00007\]](#page-101-1)), *receive indication* [\(subsection](#page-102-0) [8.4.3](#page-102-0) ["CanIf\\_RxIndication"](#page-102-0), see [\[SWS\\_CANIF\\_00006\]](#page-102-1)) and *notification of a controller mode change* [\(subsec-](#page-107-0)

In case of using multiple CanDrv serving different interrupt vectors these callback services mentioned above must be re-entrant, refer to [section](#page-63-0) [7.24](#page-63-0) ["Multiple CAN Driver](#page-63-0)

The callback services called by the CanDrv are declared and implemented inside the CanIf. The callback services called by the CanIf are declared and placed inside the appropriate upper communication service layer, for example PduR, CanNm, CanTp.

The number of configured CAN Controllers does not necessarily belong to the number of used CAN Transceivers. In case multiple CAN Controllers of a different types operate on the same CAN network, one CAN Transceiver and [CanTrcv](#page-12-14) is sufficient, whereas dependent to the type of the CAN Controller devices one or two different CanDrv are

The second available lower layer CAN device driver is represented by the CanTrcv

Each CanTrcv itself does operation mode control of the CAN Transceiver device. The CanIf just maps all APIs of several underlying CanTrcvs to a unique one, thus CanSm is able to trigger a transition of the corresponding CAN Transceiver modes. No control

The CanIf maps the following services of all underlying CanTrcvs to one unique interface. These are further described in the CAN Transceiver Driver SWS (see [\[2,](#page-14-3) Specifi-

• Unique CanTrcv mode request and read services to manage the operation modes

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

or handling functionality belonging to CanTrcv is done inside the CanIf.

[support"](#page-63-0). Reentrancy of callback functions is specified in [section](#page-100-0) [8.4.](#page-100-0)

The CanIf structure is specified in [section](#page-21-0) [5.7](#page-21-0) ["File structure"](#page-21-0).

needed (see [section](#page-33-1) [7.5](#page-33-1) ["Physical channel view"](#page-33-1)).

(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver]).

cation of CAN Transceiver Driver]):

20 of 212

<span id="page-19-0"></span>**5.5 Lower layers: CAN Transceiver Driver**

of each underlying CAN Transceiver device.

to the CanIf.

lying CAN Controllers.

[tion](#page-107-0) [8.4.8,](#page-107-0) see [\[SWS\\_CANIF\\_00699\]](#page-107-1)).

buffer is invisible.

• Read service for CAN Transceiver *wake up reason* support.

This section gives a summary of the retrieved information, e.g.:

the available CAN Drivers (see [CanIfCtrlDrvCfg](#page-196-1)).

[Filter](#page-203-0), [CanIfHrhCanCtrlIdRef](#page-203-1), [CanIfHrhIdSymRef](#page-204-0))

=> Used for dispatching of transmit confirmation services

=> Used for [L-SDU](#page-12-3) dispatching during receive indication

for integration of [CanIf](#page-12-1) inside the AUTOSAR COM stack:

<span id="page-20-0"></span>**5.6 Configuration**

dling of the used underlying CAN Controller.

[CanIfHthIdSymRef](#page-202-1)).

(see [CanIfTxPduId](#page-168-0)).

(see [CanIfRxPduId](#page-177-0)).

21 of 212

tion (see [CanIfTxPduCfg](#page-166-1), [CanIfRxPduCfg](#page-175-1)):

• Mode request service to *enable*/*disable*/*clear* wake up event state of each used

CAN transceiver ([CanIf\\_SetTrcvMode\(\)](#page-85-1), see [\[SWS\\_CANIF\\_00287\]](#page-85-2)).

The [CanIf](#page-12-1) design is optimized to manage CAN protocol specific capabilities and han-

The CanIf is capable to change the CAN configuration without a *re-build*. Therefore, the function [CanIf\\_Init\(\)](#page-73-3) (see [\[SWS\\_CANIF\\_00001\]](#page-73-4)) retrieves the required CAN configuration information from configuration containers and parameters, which are specified (linked as references, or additional parameters) in [chapter](#page-148-0) [10,](#page-148-0) see [Figure](#page-149-1) [10.1.](#page-149-1)

• Number of CAN Controllers. The number of CAN Controllers is necessary for dispatching of transmit and receive L-PDUs and for the control of the status of

• Number of Hardware Object Handles. To supervise transmit requests the CAN Interface needs to know the number of HTHs and the assignments between each HTH and the corresponding CAN Controller (see [CanIfHthCanCtrlIdRef](#page-201-1);

• Range of received CAN IDs passing hardware acceptance filter for each hardware object. The CAN Interface uses fixed assignments between HRHs and L-PDUs to be received in the corresponding hardware object to conduct a search algorithm (see [section](#page-59-2) [7.20](#page-59-2) ["Software receive filter"](#page-59-2), see [CanIfHrhSoftware-](#page-203-0)

[CanIf](#page-12-1) needs information about all used upper communication service layers and [L-](#page-12-3)[SDUs](#page-12-3) to be dispatched. The following information has to be set up at configuration time

• Transmitting upper layer module and transmit *I-PDU* for each transmit [L-SDU](#page-12-3).

• Receiving upper layer module and receive *I-PDU* for each receive [L-SDU](#page-12-3).

The CanIf needs the description of the controller and the own ECU, which is connected to one or multiple CAN networks. The following information is therefore retrieved from the CAN communication matrix, part of the AUTOSAR system configura-

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

• All L-PDUs received on each physical channel of this ECU. => Used for software filtering and receive [L-SDU](#page-12-3) dispatch

• Properties of these L-PDUs (ID, Data Length).

=> Used for the transmit confirmation services

=> Used for the L-PDU dispatch

• Symbolic [L-PDU](#page-12-4)/[L-SDU](#page-12-3) name.

<span id="page-21-0"></span>**5.7 File structure**

c*()*

22 of 212

<span id="page-21-1"></span>**5.7.1 Code file structure**

<span id="page-21-2"></span>**5.7.2 Header file structure**

<span id="page-21-3"></span>declared within CanIf.c.

=> Used for the transmit request and Transmit L-PDU dispatch

• Transmitter for each transmitted [L-SDU](#page-12-3) (i.e. PduR, CanNm, CanTp).

• Receiver for each receive [L-SDU](#page-12-3) (i.e. PduR, CanNm, CanTp)

=> Used for the representation of Rx/Tx data buffer addresses

The values for the function pointers for each [CanDrv](#page-12-5) are given at link time.

constants, global data and services that are specified in [CanIf](#page-12-1). c*()*

• All [L-SDUs](#page-12-3) that shall be transmitted by each physical channel on this ECU.

=> Used for software filtering, receive indication services, Data Length Check

**[SWS\_CANIF\_00378]** d [CanIf](#page-12-1) shall access the location of the API of all used underlying [CanDrvs](#page-12-5) for link time configuration by a set of function pointers for each [CanDrv](#page-12-5).

**[SWS\_CANIF\_00672]** d The header file CanIf.h only contains extern declarations of

Constants, global data types and functions that are only used by [CanIf](#page-12-1) internally, are

**[SWS\_CANIF\_00903]** d [CanIf](#page-12-1) shall include the header file Mirror\_Cbk.h if Bus

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

Mirroring is enabled (see [CanIfBusMirroringSupport](#page-153-1)). c*[\(SRS\\_Can\\_01172\)](#page-26-0)*

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00001\]](#page-73-4)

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

<span id="page-22-0"></span>**6 Requirements Tracing**

The following tables references the requirements specified in [\[10\]](#page-14-11) as well as [\[11\]](#page-14-12) and links to the fulfillment of these. Please note that if column 'Satisfied by' is empty for a specific requirement this means that this requirement is not fulfilled by this document.

shall conform to the MISRA C 2012 Standard.

initialize variables and hardware in a separate

shall be done by the Operating System, complex

provide configuration rules and constraints to

defined in a common API in the Basis-SW

information about their dependency from faults,

Basic Software Modules shall be compatible

<span id="page-22-9"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_CANIF\\_00999\]](#page-211-1)

define global data in their header files, but in the

indicate all global data with read-only purposes by explicitly assigning the const keyword

<span id="page-22-1"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_CANIF\\_00064\]](#page-50-2)

— AUTOSAR CONFIDENTIAL —

shall support a tool based configuration

Modules shall be documented for a defined configuration for all supported platforms.

**Requirement Description Satisfied by**

<span id="page-22-8"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C language

<span id="page-22-14"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic SW

<span id="page-22-2"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be able to

initialization function

<span id="page-22-3"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic Software

drivers or modules

<span id="page-22-4"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software Modules shall

<span id="page-22-6"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a function

<span id="page-22-5"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components shall provide

<span id="page-22-13"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built inside the

<span id="page-22-10"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules shall be

<span id="page-22-11"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules shall not

<span id="page-22-12"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software Modules shall

C file

23 of 212

<span id="page-22-7"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt service routines

enable plausibility checks

signal qualities, driver demands

with the strategy used in the system

compiler and platform independent

> [\[SWS\\_CANIF\\_00311\]](#page-75-1) [\[SWS\\_CANIF\\_00313\]](#page-76-1) [\[SWS\\_CANIF\\_00319\]](#page-78-0) [\[SWS\\_CANIF\\_00320\]](#page-78-1) [\[SWS\\_CANIF\\_00325\]](#page-80-1) [\[SWS\\_CANIF\\_00326\]](#page-80-2) [\[SWS\\_CANIF\\_00331\]](#page-81-1) [\[SWS\\_CANIF\\_00336\]](#page-82-1) [\[SWS\\_CANIF\\_00341\]](#page-83-1) [\[SWS\\_CANIF\\_00346\]](#page-83-2) [\[SWS\\_CANIF\\_00352\]](#page-85-3) [\[SWS\\_CANIF\\_00353\]](#page-85-4) [\[SWS\\_CANIF\\_00364\]](#page-87-1) [\[SWS\\_CANIF\\_00398\]](#page-92-1) [\[SWS\\_CANIF\\_00404\]](#page-93-1) [\[SWS\\_CANIF\\_00410\]](#page-101-2) [\[SWS\\_CANIF\\_00416\]](#page-102-2) [\[SWS\\_CANIF\\_00417\]](#page-102-3) [\[SWS\\_CANIF\\_00419\]](#page-103-1) [\[SWS\\_CANIF\\_00429\]](#page-103-2) [\[SWS\\_CANIF\\_00535\]](#page-91-1) [\[SWS\\_CANIF\\_00536\]](#page-91-2) [\[SWS\\_CANIF\\_00537\]](#page-89-1) [\[SWS\\_CANIF\\_00538\]](#page-86-0) [\[SWS\\_CANIF\\_00648\]](#page-86-1) [\[SWS\\_CANIF\\_00649\]](#page-89-2) [\[SWS\\_CANIF\\_00650\]](#page-88-1) [\[SWS\\_CANIF\\_00656\]](#page-76-2) [\[SWS\\_CANIF\\_00657\]](#page-83-3) [\[SWS\\_CANIF\\_00774\]](#page-75-2) [\[SWS\\_CANIF\\_00860\]](#page-83-4) [\[SWS\\_CANIF\\_00869\]](#page-96-1) [\[SWS\\_CANIF\\_00872\]](#page-97-1) [\[SWS\\_CANIF\\_00873\]](#page-109-1) [\[SWS\\_CANIF\\_00898\]](#page-76-3) [\[SWS\\_CANIF\\_00899\]](#page-76-4) [\[SWS\\_CANIF\\_00907\]](#page-98-1) [\[SWS\\_CANIF\\_00908\]](#page-98-2) [\[SWS\\_CANIF\\_00909\]](#page-98-3) [\[SWS\\_CANIF\\_00910\]](#page-98-4) [\[SWS\\_CANIF\\_00912\]](#page-99-1)

> [\[SWS\\_CANIF\\_00135\]](#page-48-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_91002\]](#page-73-5)

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-23-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software Modules shall

<span id="page-23-0"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service routines and

shall be kept short

<span id="page-23-3"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software Modules shall

<span id="page-23-4"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros instead of

runtime is critical

24 of 212

<span id="page-23-5"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall provide an

avoid the duplication of code

functions that are running in interrupt context

functions where source code is used and

<span id="page-23-1"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown [\[SWS\\_CANIF\\_00999\]](#page-211-1)

— AUTOSAR CONFIDENTIAL —

XML file that contains the meta data

check passed API parameters for validity

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00142\]](#page-71-4)

[\[SWS\\_CANIF\\_00142\]](#page-71-4)

[\[SWS\\_CANIF\\_00001\]](#page-73-4)

[\[SWS\\_CANIF\\_00142\]](#page-71-4)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00001\]](#page-73-4)

[\[SWS\\_CANIF\\_00158\]](#page-84-2)

[\[SWS\\_CANIF\\_00158\]](#page-84-2)

[\[SWS\\_CANIF\\_00001\]](#page-73-4)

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

<span id="page-24-20"></span>**[SRS\_BSW\_00341]** Module documentation shall contains all needed

<span id="page-24-1"></span>**[SRS\_BSW\_00353]** All integer type definitions of target and compiler

a single type header

<span id="page-24-4"></span>**[SRS\_BSW\_00358]** The return type of init() functions implemented

<span id="page-24-2"></span>**[SRS\_BSW\_00361]** All mappings of not standardized keywords of

<span id="page-24-6"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a function to

<span id="page-24-7"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software Modules shall

existence of the API

<span id="page-24-8"></span>**[SRS\_BSW\_00416]** The sequence of modules to be initialized shall be configurable

<span id="page-24-17"></span>**[SRS\_BSW\_00417]** Software which is not part of the SW-C shall

<span id="page-24-9"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR interfaces shall

<span id="page-24-10"></span>**[SRS\_BSW\_00424]** BSW module main processing functions shall

<span id="page-24-11"></span>**[SRS\_BSW\_00425]** The BSW module description template shall

<span id="page-24-12"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data consistency of

<span id="page-24-13"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and documented

<span id="page-24-14"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main processing

<span id="page-24-16"></span>**[SRS\_BSW\_00432]** Modules should have separate main processing

or sequence

data path

25 of 212

<span id="page-24-5"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

operational.

Template

module implementation

keyword header

<span id="page-24-18"></span>**[SRS\_BSW\_00373]** The main processing function of each

<span id="page-24-3"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

shall be placed and organized in a standard

specific scope shall be placed and organized in

by AUTOSAR Basic Software Modules shall be

compiler specific scope shall be placed and organized in a compiler specific type and

AUTOSAR Basic Software Module shall be named according the defined convention

<span id="page-24-19"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type [\[SWS\\_CANIF\\_00999\]](#page-211-1)

read out the version information of a dedicated

apply a naming rule for enabling/disabling the

configuration structure as single parameter

report error events only after the DEM is fully

be describable with the means of the SW-C

provide means to model the defined trigger

data which is shared between BSW modules

function(s) has to be executed in a specific order

<span id="page-24-15"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_CANIF\\_00999\]](#page-211-1)

— AUTOSAR CONFIDENTIAL —

functions for read/receive and write/transmit

in the BSW module description template

not be allowed to enter a wait state

conditions of schedulable objects

<span id="page-24-0"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and constants

type header file

void

informations

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00023\]](#page-28-1)

[\[SWS\\_CANIF\\_00012\]](#page-117-1)

[\[SWS\\_CANIF\\_00026\]](#page-61-2)

[\[SWS\\_CANIF\\_00005\]](#page-77-1)

[\[SWS\\_CANIF\\_00007\]](#page-101-1)

[\[SWS\\_CANIF\\_00068\]](#page-43-1)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00104\]](#page-148-2)

[\[SWS\\_CANIF\\_00030\]](#page-60-1)

[\[SWS\\_CANIF\\_00001\]](#page-73-4)

[\[SWS\\_CANIF\\_00001\]](#page-73-4)

[\[SWS\\_CANIF\\_00003\]](#page-74-1)

[\[SWS\\_CANIF\\_00229\]](#page-75-3)

[\[SWS\\_CANIF\\_00014\]](#page-120-1)

[\[SWS\\_CANIF\\_00033\]](#page-44-2)

[\[SWS\\_CANIF\\_00194\]](#page-79-1)

[\[SWS\\_CANIF\\_00381\]](#page-42-3) [\[SWS\\_CANIF\\_00382\]](#page-38-2) [\[SWS\\_CANIF\\_00881\]](#page-42-4)

[\[SWS\\_CANIF\\_00194\]](#page-79-1)

[\[SWS\\_CANIF\\_00230\]](#page-81-2)

[\[SWS\\_CANIF\\_00230\]](#page-81-2)

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-25-20"></span>**[SRS\_BSW\_00433]** Main processing functions are only allowed to

<span id="page-25-0"></span>**[SRS\_Can\_01001]** The CAN Interface implementation and interface

<span id="page-25-17"></span>**[SRS\_Can\_01003]** The appropriate higher communication stack

occurred reception

<span id="page-25-6"></span>**[SRS\_Can\_01005]** The CAN Interface shall perform a check for

<span id="page-25-11"></span>**[SRS\_Can\_01008]** The CAN Interface shall provide a transmission request service

<span id="page-25-16"></span>**[SRS\_Can\_01009]** The CAN Interface shall provide a transmission confirmation dispatcher

<span id="page-25-3"></span>**[SRS\_Can\_01011]** The CAN Interface shall provide a transmit

<span id="page-25-21"></span>**[SRS\_Can\_01014]** The CAN State Manager shall offer a network

<span id="page-25-19"></span>**[SRS\_Can\_01015]** The CAN Interface configuration shall be able to

<span id="page-25-5"></span>**[SRS\_Can\_01018]** The CAN Interface shall allow the configuration

<span id="page-25-7"></span>**[SRS\_Can\_01021]** CAN The CAN Interface shall implement an interface for initialization

<span id="page-25-9"></span>**[SRS\_Can\_01027]** The CAN Interface shall provide a service to

<span id="page-25-10"></span>**[SRS\_Can\_01028]** The CAN Interface shall provide a service to

<span id="page-25-18"></span>**[SRS\_Can\_01029]** The CAN Interface shall report bus-off state of a device to an upper layer

<span id="page-25-4"></span>**[SRS\_Can\_01114]** Data Consistency of L-PDUs to transmit shall be

<span id="page-25-1"></span>**[SRS\_Can\_01126]** The CAN stack shall be able to produce 100%

<span id="page-25-13"></span>**[SRS\_Can\_01129]** The CAN Interface module shall provide a

<span id="page-25-15"></span>**[SRS\_Can\_01131]** The CAN Interface module shall provide the

mechanism)

26 of 212

guaranteed

bus load

<span id="page-25-12"></span>**[SRS\_Can\_01125]** The CAN stack shall ensure not to lose

<span id="page-25-8"></span>**[SRS\_Can\_01022]** The CAN Interface shall support the selection of configuration sets

change the CAN Controller mode.

query the CAN controller state

messages in receive direction

procedural interface to read out data of single CAN messages by upper layers (Polling

<span id="page-25-14"></span>**[SRS\_Can\_01130]** Receive Status Interface of CAN Interface [\[SWS\\_CANIF\\_00202\]](#page-80-3)

— AUTOSAR CONFIDENTIAL —

possibility to have polling and callback notification mechanism in parallel

buffer

layers

matrix.

Controller and CAN Transceiver

correct DLC of received PDUs

Scheduler

be called from task bodies provided by the BSW

shall be independent from underlying CAN

shall be notified by the CAN Interface about an

configuration independent interface for upper

import information from CAN communication

of its software reception filter Pre-Compile-Time as well as Link-Time and Post-Build-Time

<span id="page-25-2"></span>**[SRS\_Can\_01020]** The TX-Buffer shall be statically configurable [\[SWS\\_CANIF\\_00063\]](#page-42-2)

[\[SWS\\_CANIF\\_00179\]](#page-55-0)

[\[SWS\\_CANIF\\_00999\]](#page-211-1)

[\[SWS\\_CANIF\\_00281\]](#page-37-0) [\[SWS\\_CANIF\\_00877\]](#page-37-1)

[\[SWS\\_CANIF\\_00243\]](#page-78-2) [\[SWS\\_CANIF\\_00877\]](#page-37-1)

[\[SWS\\_CANIF\\_00286\]](#page-55-1)

[\[SWS\\_CANIF\\_00877\]](#page-37-1)

[\[SWS\\_CANIF\\_91002\]](#page-73-5)

[\[SWS\\_CANIF\\_91001\]](#page-76-5)

[\[SWS\\_CANIF\\_00903\]](#page-21-3) [\[SWS\\_CANIF\\_00904\]](#page-40-0) [\[SWS\\_CANIF\\_00905\]](#page-45-2) [\[SWS\\_CANIF\\_00906\]](#page-48-2) [\[SWS\\_CANIF\\_00911\]](#page-99-2)

<span id="page-26-5"></span>**[SRS\_Can\_01136]** The CAN Interface module shall provide a

<span id="page-26-8"></span>**[SRS\_Can\_01139]** The CAN Interface and Driver shall offer a CAN

<span id="page-26-1"></span>**[SRS\_Can\_01140]** The CAN Interface shall support both Standard

<span id="page-26-2"></span>**[SRS\_Can\_01141]** The CAN Interface shall support both Standard

time on one network

<span id="page-26-4"></span>**[SRS\_Can\_01151]** The CAN Interface shall provide a service to

<span id="page-26-3"></span>**[SRS\_Can\_01162]** The CAN Interface shall support classic CAN and CAN FD frames

<span id="page-26-7"></span>**[SRS\_Can\_01169]** The CAN interface shall provide a function to

<span id="page-26-0"></span>**[SRS\_Can\_01172]** The CAN Interface shall provide a function to

Bus Mirroring

27 of 212

<span id="page-26-6"></span>**[SRS\_Can\_01168]** The CAN Interface shall implement an interface for de-initialization

event

service to check for validation of a CAN wake-up

Controller specific interface for initialization

(11bit) and Extended (29bit) Identifiers at same

return the current CAN controller error state

provide received and transmitted frames to the

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

(11bit) and Extended (29bit) Identifiers

check for a CAN Wake-up event.

<span id="page-27-0"></span>**7 Functional specification**

The services of [CanIf](#page-12-1) can be divided into the following main groups:

services are called within the corresponding *ISRs* in [CanDrv](#page-12-5).

[CanDrv](#page-12-5) processes interrupts triggered by the [CAN Controller](#page-12-2). [CanIf](#page-12-1), which is event based, is notified when an event occurs. In this case the relevant [CanIf](#page-12-1)

[CanDrv](#page-12-5) is triggered by the [SchM](#page-12-15) and performs subsequent processes (*Polling Mode*). In this case Can\_MainFunction\_<Write/Read/BusOff/Wakeup/ Transceiver>() must be called periodically within a defined time interval. [CanIf](#page-12-1) is notified by [CanDrv](#page-12-5) about events (*Reception*, *Transmission*, *BusOff*, *Timeout*), that occurred in one of the [CAN Controllers](#page-12-2), equally to the interrupt driven operation. [CanDrv](#page-12-5) is responsible for the update of the corresponding information which belongs to the occurred event in the [CAN Controller](#page-12-2), for example

The functionality can be divided between *interrupt driven* and *polling driven* opera-

Examples: Polling driven *FullCAN* reception and interrupt driven *BasicCAN* recep-

This specification describes a unique interface, which is valid for all three types of operation modes. Summarized, [CanIf](#page-12-1) works in the same way, either if any events are processed on interrupt, task level or mixed. The only difference is the call context and probably the way of interruption of the notifications: *pre-emptive* or *co-operative*. All

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-27-1"></span>**7.1 General Functionality**

• Transmit request services

• Transmit confirmation services

• Reception indication services

• PDU mode control services

Possible applications of [CanIf](#page-12-1):

reception of a [L-PDU](#page-12-4).

iii. Mixed Mode: interrupt and polling driven [CanDrv](#page-12-5)

tion mode depending on the used [CAN Controllers](#page-12-2).

services are performed in accordance with the configuration.

The following paragraphs describe the functionality of [CanIf](#page-12-1).

tion, polling driven transmit and interrupt driven reception, etc.

• Controller mode control services

• Initialization

i. Interrupt Mode

ii. Polling Mode

<span id="page-28-0"></span>**7.2 Hardware object handles**

concrete CAN hardware buffer properties.

• [Hardware Transmit Handle](#page-13-3) ([HTH](#page-12-17)) and

*reception*, software filtering shall be enabled in [CanIf](#page-12-1). c*()*

single or fixed group of Rx [L-SDU](#page-12-3) (CanRxPduIds). c*()*

• [Hardware Receive Handle](#page-13-4) ([HRH](#page-12-18)).

a target upper layer module. c*()*

<span id="page-28-1"></span>of hardware.

[Drv](#page-12-5):

c*()*

29 of 212

*[\(SRS\\_Can\\_01001\)](#page-25-0)*

identifier for communication buffers of the CAN mailbox.

[Hardware Object Handles](#page-12-16) ([HOH](#page-12-16)) for transmission ([HTH](#page-12-17)) as well as for reception ([HRH](#page-12-18)) represent an abstract reference to a *CAN mailbox structure*, that contains CAN related parameters such as CanId, DLC and data. Based on the CAN hardware buffer abstraction each [Hardware Object](#page-13-2) is referenced in [CanIf](#page-12-1) independent of the CAN hardware buffer layout. The [HOH](#page-12-16) is used as a parameter in the calls of [CanDrv](#page-12-5)'s interface services and is provided by [CanDrv](#page-12-5)'s configuration and used by [CanDrv](#page-12-5) as

[CanIf](#page-12-1) acts only as user of the [Hardware Object Handle](#page-12-16), but does not interpret it on the basis of hardware specific information. [CanIf](#page-12-1) therefore remains independent

**[SWS\_CANIF\_00023]** d [CanIf](#page-12-1) shall avoid direct access to hardware specific communication buffers and shall access it exclusively via [CanDrv](#page-12-5) interface services. c

Rationale for [\[SWS\\_CANIF\\_00023\]](#page-28-1): [CanIf](#page-12-1) remains independent of hardware, because [CanDrv](#page-12-5) interfaces are called with [HOH](#page-12-16) parameters, which abstract from the

Each [CAN Controller](#page-12-2) can provide multiple [CAN Transmit Hardware Objects](#page-13-2) in the CAN mailbox. These can be logically linked to one entire pool of [Hardware](#page-13-2)

**[SWS\_CANIF\_00662]** d [CanIf](#page-12-1) shall use two types of [HOHs](#page-12-16) to enable access to [Can-](#page-12-5)

**[SWS\_CANIF\_00291]** d Definition of [HRH](#page-12-18): The [HRH](#page-12-18) shall be a handle referencing a

**[SWS\_CANIF\_00665]** d The [HRH](#page-12-18) shall enable [CanIf](#page-12-1) to use *BasicCAN* or a *FullCAN* reception method of the referenced reception unit and to indicate a Received [L-SDU](#page-12-3) to

**[SWS\_CANIF\_00663]** d If the [HRH](#page-12-18) references a reception unit configured for *BasicCAN*

**[SWS\_CANIF\_00664]** d If multiple [HRHs](#page-12-18) are used, each [HRH](#page-12-18) shall belong at least to a

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

logical [Hardware Receive Object](#page-13-2) of the CAN Controller mailbox. c*()*

[Objects](#page-13-2) (multiplexed [Hardware Objects](#page-13-2)) and thus addressed by one [HTH](#page-12-17).

The [HRH](#page-12-18) can be configured to receive

• one single CanId (*FullCAN*)

• all CanIds.

30 of 212

• a group of single CanIds (*BasicCAN*)

• a range/area of CanIds (*BasicCAN*) or

**Figure 7.1: Mapping between PDU Ids and HW object handles**

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**[SWS\_CANIF\_00292]** d Definition of [HTH](#page-12-17): The [HTH](#page-12-17) shall be a handle referencing a

**[SWS\_CANIF\_00666]** d The [HTH](#page-12-17) shall enable [CanIf](#page-12-1) to use *BasicCAN* or *FullCAN* transmission method of the referenced transmission unit and to confirm a transmitted

<span id="page-30-1"></span>**[SWS\_CANIF\_00466]** d Each [CanIf Tx L-PDU](#page-13-5) shall statically be assigned to one [CanIfBufferCfg](#page-208-1) configuration container at configuration time (see [CanIfTxP-](#page-173-0)

Rationale for [\[SWS\\_CANIF\\_00466\]](#page-30-1): [CanIf Tx L-PDUs](#page-13-5) do not refer [HTHs](#page-12-17), but [Can-](#page-208-1)

**[SWS\_CANIF\_00667]** d If multiple [HTHs](#page-12-17) are used, each [HTH](#page-12-17) shall belong to a single

**[SWS\_CANIF\_00115]** d [CanIf](#page-12-1) shall be able to use all [HRHs](#page-12-18) and [HTHs](#page-12-17) of one [CanDrv](#page-12-5)

The dedicated [HRHs](#page-12-18) and [HTHs](#page-12-17) are derived from the configuration set of [CanDrv](#page-12-5). The definition of [HTH](#page-12-17)/[HRH](#page-12-18) inside the numbering area and [Hardware Objects](#page-13-2) is up to

[CanIf](#page-12-1) offers general access to the [CAN L-SDU](#page-12-3) related data for upper layers. Attributes of the following table are represented as configuration parameters and are

[CAN Identifier](#page-12-19) ([CanId](#page-12-19))

[CanIfRxPduDataLength](#page-177-1)

Reference to the PDU data (see [\[1,](#page-14-2) Specification of CAN Driver])

(see [CanIfRxPduCanIdRange](#page-183-2)),

[CanIfTxPduCanId](#page-167-0), range of [CanIds](#page-12-19) per *PDU*

CanIfRxPduCanId, [CanIfRxPduCanIdMask](#page-176-0)

Document ID 012: AUTOSAR\_SWS\_CANInterface

Type of [CAN Identifier](#page-12-19) (*StandardCAN*, *ExtendedCAN*) referenced from [CanDrv](#page-12-5) via [CanIfHthIdSymRef](#page-202-1), [CanIfHrhIdSymRef](#page-204-0)

**CAN Interface specific attributes CAN Protocol Control Information (PCI)**

[HTH](#page-12-17)/[HRH](#page-12-18) of the [CAN Controller](#page-12-2) Data Length and Data Length Code (*DLC*)

— AUTOSAR CONFIDENTIAL —

logical [Hardware Transmit Object](#page-13-2) of the CAN Controller mailbox. c*()*

[L-SDU](#page-12-3) to a target upper layer module. c*()*

[IfBufferCfg](#page-208-1), which in turn do refer [HTHs](#page-12-17).

or fixed group of [Tx L-PDU](#page-13-5) (CanTxPduIds). c*()*

as common, single numbering area starting with zero. c*()*

[duBufferRef](#page-173-0)). c*()*

[CanDrv](#page-12-5).

<span id="page-30-0"></span>**7.3 Static L-PDUs**

specified in [chapter](#page-148-0) [10:](#page-148-0)

Method of SW filtering

[CanIfRxPduId](#page-177-0))

[CanIfTxPduType](#page-170-0)

31 of 212

[CanIfPrivateSoftwareFilterType](#page-152-0)

Direction of [L-PDU](#page-12-4) (Tx, Rx) [CanIfTxPduId](#page-168-0),

Target ID for the corresponding upper layer [CanIfTxPduUserTxConfirmationUL](#page-172-0), [CanIfRxPduUserRxIndicationUL](#page-179-0)

Type of [Transmit L-PDU](#page-13-5) (STATIC, DYNAMIC)

<span id="page-30-2"></span>Type of [Tx/Rx L-PDU](#page-13-1) (*FullCAN*, *BasicCAN*) [CanIfHthIdSymRef](#page-202-1), [CanIfHrhIdSymRef](#page-204-0)

**[SWS\_CANIF\_00046]** d [CanIf](#page-12-1) shall assign each [L-PDU](#page-12-4) to one [CAN Controller](#page-12-2) only. Thus, the assignment of single [L-PDUs](#page-12-4) to more than one [CAN Controller](#page-12-2) is

Rationale for [\[SWS\\_CANIF\\_00046\]](#page-30-2): This relation is used in order to ensure correct *L-SDU* dispatching at transmission confirmation and reception indication events. In this

[CanIf](#page-12-1) supports activation and deactivation of all [L-PDUs](#page-12-4) belonging to one [CAN Controller](#page-12-2) for transmission as well as for reception (see [7.19.2,](#page-57-0) see [CanIf\\_SetPduMode\(\)](#page-82-2), [\[SWS\\_CANIF\\_00008\]](#page-82-3)). For [L-PDU](#page-12-4) mode control refer

Each [L-PDU](#page-12-4) is associated with an upper layer module in order to ensure correct dispatching during reception, transmission confirmation, and data access. Each upper layer module can use the [L-PDUs](#page-12-4) to serve different [CAN Controllers](#page-12-2) simultane-

According to the *PDU* architecture defined for the entire AUTOSAR communication stack (see [\[7,](#page-14-8) Layered Software Architecture]), the usage of [L-PDUs](#page-12-4) is split in two

• For transmission request and transmission/reception polling API the upper layer module uses the [L-SDU](#page-12-3) ID (CanTxPduId/CanRxPduId) defined by [CanIf](#page-12-1) as

• For all callback APIs, which are invoked by [CanIf](#page-12-1) at upper layer modules, [CanIf](#page-12-1) passes the target PduId defined by each upper layer module as parameter.

The principle is that the caller must use the defined target [L-PDU](#page-12-4)/[L-SDU](#page-12-3) Id of the

If power on initialization is not performed and upper layer performs transmit requests to [CanIf](#page-12-1), no [L-SDUs](#page-12-3) are transmitted to lower layer and *DET* shall be invoked. Thus, no un-initialized data can be transmitted on the network. Behavior of [L-PDU](#page-12-4)/[L-SDU](#page-12-3)

[CanIf](#page-12-1) shall support the ability to filter incoming messages using the CanIfRxPdu-CanIdMask. The filtering shall be done by comparing the incoming [CanId](#page-12-19) with the stored [CanIfRxPduCanId](#page-175-2) after applying the [CanIfRxPduCanIdMask](#page-176-0) to both IDs. This should be done after the filtering of regular [CanIds](#page-12-19) without mask, to allow for separate handling of some of the [CanIds](#page-12-19) that fall into the range defined by the mask

Additionally, DYNAMIC Tx and Rx [L-SDUs](#page-12-3) shall be supported, where the [CanId](#page-12-19) resides

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

transmitting function is specified in detail in [subsection](#page-77-0) [8.3.6.](#page-77-0)

manner [CanIf](#page-12-1) is able to identify the [CAN Controller](#page-12-2) from the [L-PDU](#page-12-4).

prohibited. c*()*

to [section](#page-56-0) [7.19.](#page-56-0)

different ways:

parameter.

<span id="page-31-0"></span>**7.4 Dynamic L-PDUs**

or a [CanId](#page-12-19) based range.

32 of 212

in the MetaData of the [L-SDU](#page-12-3).

ously.

callee.

During transmission of dynamic [L-SDUs](#page-12-3), when a [CanIfTxPduCanIdMask](#page-167-1) is defined, the variable parts of the [CanId](#page-12-19) provided via the MetaData must be merged with the [CanId](#page-12-19) by using this mask. When no [CanIfTxPduCanIdMask](#page-167-1) and no [CanIfTxPdu-](#page-167-0)

During reception of dynamic [L-SDUs](#page-12-3), the received [CanId](#page-12-19) shall be placed in the [L-SDU](#page-12-3) MetaData. The content of the MetaData is independent of the [CanIfRxPduCanId-](#page-176-0)

**[SWS\_CANIF\_00844]** d [CanIf](#page-12-1) shall support dynamic [L-PDUs](#page-12-4), where the [CanId](#page-12-19) or

Definition of dynamic [Transmit L-PDUs](#page-13-5): [L-PDUs](#page-12-4) which allow reconfiguration of the [CanId](#page-12-19) during runtime ([CanIfTxPduType](#page-170-0)) or where the ID or parts thereof are pro-

The usage of all other [L-PDU](#page-12-4) elements are equal to normal static [Transmit L-PDUs](#page-13-5):

• The transmit confirmation notification [CanIfTxPduUserTxConfirmationUL](#page-172-0)

• The Data Length and the pointer to the data buffer are both determined by the

The function [CanIf\\_SetDynamicTxId\(\)](#page-84-3) (see [\[SWS\\_CANIF\\_00189\]](#page-84-4)) reconfigures

**[SWS\_CANIF\_00188]** d [CanIf](#page-12-1) shall process the two most significant bits of the CanId (see [\[1,](#page-14-2) Specification of CAN Driver], definition of Can\_IdType [*SWS\_Can\_00416*]) to determine which type of CanId is used and thus how the dynamic [Transmit L-PDU](#page-13-5)

**[SWS\_CANIF\_00673]** d The CanIf shall guarantee data consistency of the [CanId](#page-12-19) in case of running function [CanIf\\_SetDynamicTxId\(\)](#page-84-3). This service may be interrupted by a *pre-emptive* call of [CanIf\\_Transmit\(\)](#page-77-2) affecting the same L-PDU,

**[SWS\_CANIF\_00855]** d If CanIfTxPduCanIdMask and CanIfTxPduCanId are

**[SWS\_CANIF\_00856]** d CanIfTxPduCanIdMask shall be ignored when meta data

**[SWS\_CANIF\_00854]** d If the MetaDataItem CAN\_ID\_32, CanIfTxPduCanIdMask and CanIfTxPduCanId are available, CanIfTxPduCanIdMask defines the bits in CanIfTxPduCanId and the bits of the Can\_IdType derived from CanIfTxPdu-CanIdType that shall appear in the actual [CanId](#page-12-19), the other bits are taken from the

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[CanId](#page-167-0) are configured, the MetaData shall be used directly as [CanId](#page-12-19).

relevant parts of the [CanId](#page-12-19) are placed in the MetaData of a [L-SDU](#page-12-3). c*()*

cannot be reconfigured as it belongs to the [L-PDU](#page-12-4).

upper layer module at call of [CanIf\\_Transmit\(\)](#page-77-2).

the [CanId](#page-12-19) of a dynamic [L-PDU](#page-12-4) with [CanIfTxPduType](#page-170-0).

omitted, the [CanId](#page-12-19) is directly taken from the MetaData. c*()*

configuration does not contain CAN\_ID\_32 for this [L-SDU](#page-12-3). c*()*

[Mask](#page-176-0) parameter.

<span id="page-32-0"></span>**7.4.1 Dynamic Transmit L-PDUs**

vided as MetaData of the [L-SDU](#page-12-3).

shall be transmitted. c*()*

MetaData. c*()*

33 of 212

see [\[SWS\\_CANIF\\_00064\]](#page-50-2). c*()*

Note: The resulting ID could be calculated in the following way: (CanIfTxPduCanId & CanIfTxPduCanIdMask) | (<dynamic ID parts> & ∼CanIfTxPduCanIdMask)

**[SWS\_CANIF\_00857]** d [CanIf\\_Init\(\)](#page-73-3) (see [\[SWS\\_CANIF\\_00085\]](#page-73-6)) initializes the [CanIds](#page-12-19) of the dynamic [Transmit L-PDUs](#page-13-5) with [CanIfTxPduType](#page-170-0) to the value con-

Definition of dynamic [Receive L-PDUs](#page-13-1): L-PDUs that correspond to a set of [CanIds](#page-12-19), where the actually received [CanId](#page-12-19) is provided to upper layers as part of the PDU data.

**[SWS\_CANIF\_00847]** d Configuration shall ensure that dynamic [Receive L-PDUs](#page-13-1) use an ID range or a mask and that the MetaDataItem CAN\_ID\_32 is configured for the [L-SDU](#page-12-3). Besides, the software filtering must be enabled for these [L-SDUs](#page-12-3). c*()*

**[SWS\_CANIF\_00848]** d Upon reception of a dynamic [L-SDU](#page-12-3), [CanIf](#page-12-1) shall place the

A physical channel is linked with one CAN Controller and one CAN Transceiver, whereas one or multiple physical channels may be connected to a single network.

The CanIf provides services to control all CAN devices like CAN Controllers and CAN Transceivers of all supported ECU's CAN channel. Those APIs are used by the CanSm to provide a network view to the [ComM](#page-12-20) (see [\[3\]](#page-14-4)) used to perform *wake up* and *sleep*

The CanIf passes status information provided by the CanDrv and CanTrcv separately for each physical channel as status information for the CanSm

**[SWS\_CANIF\_00653]** d The CanIf shall provide a ControllerId, which abstracts from the different Controllers of the different CanDrv instances. The range of the ControllerIds within the CanIf shall start with '0'. It shall be configurable via [CanIfC-](#page-194-0)

**CanIf CanDrv A CanDrv B**

ControllerId 2 Controller 0

**[SWS\_CANIF\_00655]** d The CanIf shall provide a TransceiverId, which abstracts from the different Transceivers of the different CanTrcv instances. The range of the

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

figured via CanIfTxPduCanId. c*()*

<span id="page-33-0"></span>**7.4.2 Dynamic receive L-PDUs**

<span id="page-33-1"></span>**7.5 Physical channel view**

[trlId](#page-194-0). c*()*

Example:

34 of 212

[CanId](#page-12-19) in the MetaDataItem of type CAN\_ID\_32. c*()*

request for all physical channels connected to a single network.

(<User\_ControllerBusOff>(), refer to [\[SWS\\_CANIF\\_00014\]](#page-120-1)).

ControllerId 0 Controller 0 ControllerId 1 Controller 1

TransceiverIds within the CanIf shall start with '0'. It shall be configurable via

**CanIf CanDrv A CanDrv B**

TransceiverId 2 Transceiver 0

During the notification process the CanIf maps the original CAN Controller or CAN Transceiver parameter from the Driver module to the CanSm. This mapping is done as the referenced CAN Controller or CAN Transceiver parameters are configured with the

**Figure 7.2: Physical channel view definition example A**

The CanIf supports multiple physical CAN channels. These have to be distinguished by the CanSm for network control. The CanIf API provides request and read control

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

for multiple underlying physical CAN channels.

35 of 212

TransceiverId 0 Transceiver 0 TransceiverId 1 Transceiver 1

abstracted CanIf parameters ControllerId or TransceiverId.

[CanIfTrcvId](#page-198-1). c*()*

Example:

Moreover the CanIf does not distinguish between dedicated types of CAN physical layers (i.e. *Low-Speed CAN* or *High-Speed CAN*), to which one or multiple CAN Con-

**Figure 7.3: Physical channel view definition example B**

The CAN Hardware Unit combines one or multiple CAN Controller modules of the same type, which may be located on-chip or as external standalone devices. Each

If different types of [CAN Controllers](#page-12-2) are used, also different types of [CanDrvs](#page-12-5) have to be applied with a unified API to [CanIf](#page-12-1). [CanIf](#page-12-1) collects information about number and types of [CAN Controllers](#page-12-2) and their [Hardware Objects](#page-13-2) at configuration time. This allows transparent and hardware independent access to the [CAN Controllers](#page-12-2) from upper layer modules using [HOHs](#page-12-16) (refer to [section](#page-28-0) [7.2](#page-28-0) ["Hardware object handles"](#page-28-0)

[Figure](#page-36-1) [7.4](#page-36-1) shows a CAN Hardware Unit consisting of two CAN Controllers of the same

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

CAN Hardware Unit is served by the corresponding [CanDrv](#page-12-5).

and [section](#page-63-0) [7.24](#page-63-0) ["Multiple CAN Driver support"](#page-63-0)).

type connected to two physical channels:

36 of 212

trollers are connected.

<span id="page-35-0"></span>**7.6 CAN Hardware Unit**

<span id="page-36-1"></span>**Figure 7.4: Typical CAN Hardware Unit**

[CanIf](#page-12-1) distinguishes between *BasicCAN* and *FullCAN* handling for activation of soft-

A CAN mailbox ([Hardware Object](#page-13-2)) for *FullCAN* operation only enables transmission or reception of single [CanIds](#page-12-19). Accordingly, *BasicCAN* operation of one [Hardware](#page-13-2)

A [Hardware Receive Object](#page-13-2) for configured *BasicCAN* reception is able to receive a range of [CanIds](#page-12-19), which pass its hardware acceptance filter. This range may exceed the list of predefined [Rx L-PDUs](#page-13-1) to be received by this [HRH](#page-12-18). Therefore, [CanIf](#page-12-1) subsequently shall execute software filtering to pass only the predefined list of [Rx L-](#page-13-1)[PDUs](#page-13-1) to the corresponding upper layer modules. For more details please refer to [sec-](#page-59-2)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-36-0"></span>**7.7 BasicCAN and FullCAN reception**

[Object](#page-13-2) enables to transmit or receive a range of [CanIds](#page-12-19).

ware acceptance filtering.

[tion](#page-59-2) [7.20](#page-59-2) ["Software receive filter"](#page-59-2).

**[SWS\_CANIF\_00467]** d [CanIf](#page-12-1) shall configure and store an order on [HTHs](#page-12-17) and [HRHs](#page-12-18) for all [HOHs](#page-12-16) derived from the configuration containers [CanIfHthCfg](#page-201-2) and [Can-](#page-203-2)

**[SWS\_CANIF\_00468]** d [CanIf](#page-12-1) shall reference a hardware acceptance filter for each [HOH](#page-12-16) derived from the configuration parameters [CanIfHthIdSymRef](#page-202-1) and [Can-](#page-204-0)

The main difference between *BasicCAN* and *FullCAN* operation is in the need of a software acceptance filtering mechanism (see [section](#page-59-2) [7.20](#page-59-2) ["Software receive filter"](#page-59-2)).

<span id="page-37-2"></span>**[SWS\_CANIF\_00469]** d [CanIf](#page-12-1) shall give the possibility to configure and store a software acceptance filter for each [HRH](#page-12-18) of type *BasicCAN* configured by parameter [Can-](#page-203-0)

**[SWS\_CANIF\_00211]** d [CanIf](#page-12-1) shall execute the software acceptance filter from [\[SWS\\_CANIF\\_00469\]](#page-37-2) for the [HRH](#page-12-18) passed by callback function

*BasicCAN* and *FullCAN* objects may coexist in a single configuration setup. Multiple *BasicCAN* and *FullCAN* receive objects can be used, if provided by the underlying [CAN](#page-12-2)

**[SWS\_CANIF\_00877]** d If [CanIf](#page-12-1) receives a [L-PDU](#page-12-4) (see [CanIf\\_RxIndication\(\)](#page-102-4)), it shall perform the following comparisons to select the correct reception [L-SDU](#page-12-3) con-

• compare [CanIfRxPduCanId](#page-175-2) with the passed Mailbox->CanId

• compare CanIfRxPduCanIdType with the two most significant bits of the

Basically, [CanIf](#page-12-1) supports reception either of *Standard CAN IDs* or *Extended CAN IDs* on one [Physical CAN Channel](#page-13-6) by the parameters [CanIfTxPduCanIdType](#page-168-1) and

**[SWS\_CANIF\_00281]** d [CanIf](#page-12-1) shall accept and handle *StandardCAN IDs* and *ExtendedCAN IDs* on the same [Physical Channel](#page-13-6) (= mixed mode operation). c

In a mixed mode operation *Standard CAN IDs* and *Extended CAN IDs* can be used mixed at the same time on the same CAN network. Mixed mode operation can be accomplished, if the *BasicCAN*/*FullCAN* [Hardware Objects](#page-13-2) have been configured separately for either *StandardCAN* or *ExtendedCAN* operation using configuration parameters [CanIfTxPduCanIdType](#page-168-1) and [CanIfRxPduCanIdType](#page-176-1). In case of mixed mode operation the software acceptance filter algorithm (see [section](#page-59-2) [7.20](#page-59-2) ["Software](#page-59-2)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

(Can\_IdType) excluding the two most significant bits

passed Mailbox->CanId (Can\_IdType)

c*[\(SRS\\_Can\\_01140,](#page-26-1) [SRS\\_Can\\_01141,](#page-26-2) [SRS\\_Can\\_01162\)](#page-26-3)*

[receive filter"](#page-59-2)) must be able to deal with both type of [CanIds](#page-12-19).

[IfHrhCfg](#page-203-2). c*()*

<span id="page-37-1"></span>[Controllers](#page-12-2).

[IfHrhIdSymRef](#page-204-0). c*()*

[IfHrhSoftwareFilter](#page-203-0). c*()*

[CanIf\\_RxIndication\(\)](#page-102-4). c*()*

figured in CanIfRxPduCfg:

<span id="page-37-0"></span>[CanIfRxPduCanIdType](#page-176-1).

*[\(SRS\\_Can\\_01140\)](#page-26-1)*

[\[SWS\\_CANIF\\_00281\]](#page-37-0) is an optional feature. This feature can be realized by different

The [EcuM](#page-12-10) calls the CanIf's function [CanIf\\_Init\(\)](#page-73-3) for initialization of the entire CanIf (see [\[SWS\\_CANIF\\_00001\]](#page-73-4)). All global variables and data structures are initialized including flags and buffers during the initialization process. The EcuM executes initialization of [CanDrvs](#page-12-5) and CanTrcvs separately by call of their corresponding initialization

The CanIf expects that the CAN Controller remains in *STOPPED* mode like after power-on reset after the initialization process has been completed. In this mode the CanIf and CanDrv are neither able to transmit nor receive [CAN L-PDUs](#page-12-4)

If re-initialization of the entire CAN modules during runtime is required, the [EcuM](#page-12-10) shall invoke the CanSm (see [\[3\]](#page-14-4)) to initiate the required state transitions of the CAN Controller by call of CAN Interface module's API service [CanIf\\_SetControllerMode\(\)](#page-74-2). The CanIf maps the calls from CanSm to calls of the respective [CanDrvs](#page-12-5) (see [sub-](#page-114-0)

[CanIf](#page-12-1)'s transmit request function [CanIf\\_Transmit\(\)](#page-77-2) ([\[SWS\\_CANIF\\_00005\]](#page-77-1)) is a common interface for upper layers to transmit [L-PDUs](#page-12-4) on the CAN network. The upper communication layer modules initiate the transmission only via [CanIf](#page-12-1)'s services without direct access to [CanDrv](#page-12-5). The initiated [Transmit Request](#page-13-0) is successfully completed, if [CanDrv](#page-12-5) could write the [L-PDU](#page-12-4) data into the CAN hardware transmit ob-

Upper layer modules use the API service [CanIf\\_Transmit\(\)](#page-77-2) to initiate a transmit

[CanIf](#page-12-1) performs following actions for [L-PDU](#page-12-4) transmission at call of the service

The transmission is successfully completed, if the transmit request service

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

variants of implementations, no configuration options are available.

services (refer to [\[1\]](#page-14-2) and [\[2,](#page-14-3) Specification of CAN Transceiver Driver]).

<span id="page-38-0"></span>**7.8 Initialization**

(see [\[SWS\\_CANIF\\_00001\]](#page-73-4)).

<span id="page-38-1"></span>**7.9 Transmit request**

[CanIf\\_Transmit\(\)](#page-77-2):

request (refer to [subsection](#page-77-0) [8.3.6](#page-77-0) ["CanIf\\_Transmit"](#page-77-0)).

• Identify [CanDrv](#page-12-5) (only if multiple [CanDrvs](#page-12-5) are used)

• Determine [HTH](#page-12-17) for access to the CAN hardware transmit object

• Check, initialization status of [CanIf](#page-12-1)

• Call Can\_Write() of [CanDrv](#page-12-5)

<span id="page-38-2"></span>[CanIf\\_Transmit\(\)](#page-77-2) returns E\_OK.

[section](#page-114-0) [8.6.3\)](#page-114-0).

ject.

**[SWS\_CANIF\_00382]** d If an L-PDU is requested to be transmitted via a PDU channel mode (refer to [subsection](#page-57-0) [7.19.2](#page-57-0) ["PDU channel modes"](#page-57-0)), which equals CANIF\_OFFLINE, the CanIf shall report the runtime error code CANIF\_E\_STOPPED to the Det\_ReportRuntimeError() service of the *DET* and [CanIf\\_Transmit\(\)](#page-77-2)

If the call of Can\_Write() returns with CAN\_BUSY, please refer to [section](#page-45-0) [7.12](#page-45-0) ["Trans-](#page-45-0)

The [Transmit Request](#page-13-0) service [CanIf\\_Transmit\(\)](#page-77-2) is based on [L-PDUs](#page-12-4). The

• Reference to a data structure, which contains [L-SDU](#page-12-3) related data: Pointer to the

The reference to the [L-SDU](#page-12-3) data structure is used as a parameter in several [CanIf](#page-12-1)'s API services, e.g. [CanIf\\_Transmit\(\)](#page-77-2) or the callback service [<User\\_RxIndication>\(\)](#page-117-2). In case the [L-PDU](#page-12-4) is configured for triggered transmis-

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

access to the [L-SDU](#page-12-3) specific data is organized by the following parameters:

[L-SDU](#page-12-3), pointer to the MetaData and [L-SDU](#page-12-3) length.

shall return E\_NOT\_OK. c*[\(SRS\\_Can\\_01126\)](#page-25-1)*

• [Transmit L-PDU](#page-13-5) => [L-SDU](#page-12-3) ID

sion, the [L-SDU](#page-12-3) pointer is a null pointer.

40 of 212

[mit confirmation"](#page-45-0) for further details.

<span id="page-39-0"></span>**7.10 Transmit data flow**

Upper layers call CanIf\_Transmit()

 

 - 

c*[\(SRS\\_Can\\_01172\)](#page-26-0)*

41 of 212

CAN Hardware is free?

 

Call of Can\_Write()

[No]

«datastore» Copy data into CAN hardware

[Yes]

Set transmit request in CAN controller

CanIf\_Transmit() returns with E\_OK

**Figure 7.5: Transmit data flow**

[CanIf](#page-12-1) stores information about the available hardware objects configured for transmission purposes. The function [CanIf\\_Transmit\(\)](#page-77-2) maps the CanTxPduId to the corresponding [HTH](#page-12-17) and calls the function Can\_Write() (see [\[SWS\\_CANIF\\_00318\]](#page-77-3)).

<span id="page-40-0"></span>**[SWS\_CANIF\_00904]** d If Bus Mirroring is enabled globally (see [Can-](#page-153-1)[IfBusMirroringSupport](#page-153-1)) and has been activated with a call to [CanIf\\_EnableBusMirroring\(\)](#page-99-3) for a [CAN Controller](#page-12-2), the [CanIf](#page-12-1) shall store the content of each frame before it is transmitted on that controller with Can\_Write().

Note: The frame content should only be provided to the Bus Mirroring module when it was actually sent. Therefore, the content has to be stored so that it can be provided to

— AUTOSAR CONFIDENTIAL —

the Bus Mirroring module from within the [CanIf\\_TxConfirmation\(\)](#page-101-3).

 

«datastore» Copy data into transmit buffer

-

Trigger-transmit PDU?

[No] [Yes]

 - 

Document ID 012: AUTOSAR\_SWS\_CANInterface

«datastore» Queue transmit request

<span id="page-41-0"></span>**7.11 Transmit buffering**

At the scope of [CanIf](#page-12-1) the transmit process starts with the call of [CanIf\\_Transmit\(\)](#page-77-2) and it ends with invocation of upper layer module's callback service [<User\\_TxConfirmation>\(\)](#page-116-1). During the transmit process [CanIf](#page-12-1), [CanDrv](#page-12-5) and the CAN Mailbox altogether shall store the [L-PDU](#page-12-4) to be transmitted only once at a

• The [Transmit L-PDU Buffer](#page-13-7) inside [CanIf](#page-12-1), if transmit buffering is enabled.

For triggered transmission, [CanIf](#page-12-1) only has to store the transmit request for the given [L-PDU](#page-12-4) but not its data. The data is fetched just in time by means of the trigger transmit function when the [HTH](#page-12-17) is free (again). A single [Tx L-PDU](#page-13-5), requested for transmission, shall never be stored twice. This behavior corresponds to the usual way of periodic

If transmit buffering is enabled, [CanIf](#page-12-1) will store a [Tx L-PDU](#page-13-5) in a [CanIf Trans](#page-13-7)[mit L-PDU Buffer](#page-13-7) ([CanIfBufferCfg](#page-208-1)), if it is rejected by [CanDrv](#page-12-5) at [Transmit](#page-13-0)

Basically, the overall buffer in [CanIf](#page-12-1) for buffering [Tx L-PDUs](#page-13-5) consits of one or multiple [CanIfBufferCfg](#page-208-1) (see [CanIfBufferCfg](#page-208-1)). Whereas each [CanIfBufferCfg](#page-208-1) is assigned to one or multiple dedicated [CanIfBufferHthRef](#page-209-0) (see [CanIfBuffer-](#page-209-0)[HthRef](#page-209-0)) and can be configured to buffer one or multiple [Tx L-PDUs](#page-13-5). But as already mentioned above only one instance per [Tx L-PDU](#page-13-5) can be buffered in the overall

The behavior of [CanIf](#page-12-1) during [L-PDU](#page-12-4) transmission differs whether transmit buffering is enabled in the configuration setup for the corresponding [Tx L-PDU](#page-13-5), or not. If transmit buffering is disabled and a transmit request to [CanDrv](#page-12-5) fails ([CAN Controller](#page-12-2) mailbox is in use, *BasicCAN*), the [L-PDU](#page-12-4) is not copied to the [CAN Controller](#page-12-2)'s mailbox and [CanIf\\_Transmit\(\)](#page-77-2) returns the value E\_NOT\_OK. If transmit buffering is enabled and a transmit request to [CanDrv](#page-12-5) fails, depending on the CanIfTxBuffer configuration the [L-PDU](#page-12-4) can be stored in a CanIfTxBuffer. In this case the API [CanIf\\_Transmit\(\)](#page-77-2) returns the value E\_OK although the transmission could not be performed. In this case [CanIf](#page-12-1) takes care of the outstanding transmission of the [L-PDU](#page-12-4) via [CanIf\\_TxConfirmation\(\)](#page-101-3) callback and the upper layer doesn't have to retry the

The number of available transmit [CanIf Tx L-PDU Buffers](#page-13-7) can be configured completely independent from the number of used [Transmit L-PDUs](#page-13-5) defined in the

As per [\[SWS\\_CANIF\\_00835\]](#page-42-5) a [Tx L-PDU](#page-13-5) refers [HTHs](#page-12-17) via the [CanIfBufferCfg](#page-208-1) configuration container (see [CanIfBufferCfg](#page-208-1)). This is valid if transmit buffering is not

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

single location. Depending on the transmit method, these are:

• The CAN hardware transmit object or

communication on the CAN network.

amount of [CanIfBufferCfg](#page-208-1).

CAN network description file for this ECU.

transmit request.

42 of 212

[Request](#page-13-0).

<span id="page-41-1"></span>**7.11.1 General behavior**

needed as well. In this case, the buffer size (see [CanIfBufferSize](#page-209-1)) of the [Can-](#page-208-1)[IfBufferCfg](#page-208-1) has to be set to 0. Then [CanIfBufferCfg](#page-208-1) configuration container is

[CanIfTxPduBufferRef](#page-173-0), [CanIfBufferCfg](#page-208-1), [CanIfBufferHthRef](#page-209-0) and [CanIf-](#page-209-1)

[CanIf](#page-12-1) tries to store a new [Transmit L-PDU](#page-13-5) or its [Transmit Request](#page-13-0) in the [Transmit L-PDU Buffer](#page-13-7) only, if [CanDrv](#page-12-5) return CAN\_BUSY during a call of

<span id="page-42-2"></span>**[SWS\_CANIF\_00063]** d The [CanIf](#page-12-1) shall support buffering of a CAN L-PDU for *Basic-CAN* transmission in the [CanIf](#page-12-1), if parameter [CanIfPublicTxBuffering](#page-158-0) (see [Can-](#page-158-0)

**[SWS\_CANIF\_00849]** d For dynamic [Transmit L-PDUs](#page-13-5), also the CanId has to be

<span id="page-42-3"></span>**[SWS\_CANIF\_00381]** d If transmit buffering is enabled (see [\[SWS\\_CANIF\\_00063\]](#page-42-2)) and if the call of Can\_Write() for a PDU configured for direct transmission returns with CAN\_BUSY, [CanIf](#page-12-1) shall check if it is possible to buffer the [CanIf Tx L-PDU](#page-13-5), which was requested to be transmitted via Can\_Write() in a CanIfTxBuffer. c

When the call of Can\_Write() returns with CAN\_BUSY, [CanDrv](#page-12-5) has rejected the requested transmission of the [L-PDU](#page-12-4) (see [\[1\]](#page-14-2)) because there is no free hardware object

**[SWS\_CANIF\_00895]** d If the rejected data length exceeds the configured size, [CanIf](#page-12-1)

• and report runtime error code CANIF\_E\_DATA\_LENGTH\_MISMATCH to the

<span id="page-42-4"></span>**[SWS\_CANIF\_00881]** d If transmit buffering is enabled (see [\[SWS\\_CANIF\\_00063\]](#page-42-2)) and if the call of Can\_Write() for a PDU configured for triggered transmission returns with CAN\_BUSY, [CanIf](#page-12-1) shall check if it is possible to buffer the [Transmit Request](#page-13-0), which was requested to be transmitted via Can\_Write() in a CanIfTxBuffer. c

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[BufferSize](#page-209-1) describe the possible [CanIfBufferCfg](#page-208-1) configurations.

<span id="page-42-1"></span>**7.11.2.1 Storage of L-PDUs in the transmit L-PDU buffer**

[IfPublicTxBuffering](#page-158-0)) is enabled. c*[\(SRS\\_Can\\_01020\)](#page-25-2)*

available at time of the transmit request ([Tx request](#page-13-0)).

• buffer the configured amount of data and discard the rest

Det\_ReportRuntimeError() service of the DET.

Can\_Write() (see [\[SWS\\_CANIF\\_00381\]](#page-42-3)).

stored in the CanIfTxBuffer. c*()*

*[\(SRS\\_Can\\_01126\)](#page-25-1)*

<span id="page-42-5"></span>*[\(SRS\\_Can\\_01126\)](#page-25-1)*

43 of 212

shall:

c*()*

only used to refer a [HTH](#page-12-17).

<span id="page-42-0"></span>**7.11.2 Buffer characteristics**

**[SWS\_CANIF\_00835]** d When [CanIf](#page-12-1) checks whether it is possible to buffer a [CanIf Tx L-PDU](#page-13-5) or a [Transmit Request](#page-13-0) (see [\[SWS\\_CANIF\\_00381\]](#page-42-3), [\[SWS\\_CANIF\\_00881\]](#page-42-4)), this shall only be possible, if the [CanIf Tx L-PDU](#page-13-5) is assigned (see [CanIfTxPduBufferRef](#page-173-0)) to a [CanIfBufferCfg](#page-208-1) (see [CanIfBuffer-](#page-208-1)[Cfg](#page-208-1)), which is configured with a buffer size (see [CanIfBufferSize](#page-209-1)) bigger than zero.

The buffer size of any CanIfTxBuffer is only configurable bigger than zero, if transmit buffering is enabled. Additionally the buffer size of a single CanIfTxBuffer is only configurable bigger than zero if the CanIfTxBuffer is not assigned to a FullCAN [HTH](#page-12-17)

**[SWS\_CANIF\_00836]** d If it is possible to buffer a [CanIf Tx L-PDU](#page-13-5) or a [Transmit](#page-13-0) [Request](#page-13-0), because the buffer size of the assigned CanIfTxBuffer is bigger than zero (see [\[SWS\\_CANIF\\_00835\]](#page-42-5)), [CanIf](#page-12-1) shall buffer a [CanIf Tx L-PDU](#page-13-5) or the [Transmit](#page-13-0) [Request](#page-13-0) in a free buffer element of the assigned CanIfTxBuffer, if the [CanIf Tx](#page-13-5) [L-PDU](#page-13-5) or the [Transmit Request](#page-13-0) is not already buffered in the CanIfTxBuffer. c

**[SWS\_CANIF\_00068]** d If it is possible to buffer a [CanIf Tx L-PDU](#page-13-5) or a [Transmit](#page-13-0) [Request](#page-13-0), because the buffer size of the assigned CanIfTxBuffer is bigger than zero (see [\[SWS\\_CANIF\\_00835\]](#page-42-5)), [CanIf](#page-12-1) shall overwrite direct transmitted [CanIf Tx](#page-13-5) [L-PDU](#page-13-5) in the assigned CanIfTxBuffer, if the [CanIf Tx L-PDU](#page-13-5) is already buffered in the CanIfTxBuffer when Can\_Write() returns CAN\_BUSY. c*[\(SRS\\_Can\\_01011\)](#page-25-3)*

Note: There is nothing to do for already stored [Transmit Requests](#page-13-0) (see [\[SWS\\_CANIF\\_00068\]](#page-43-1)) due to the fact the data will be catched by [CanDrv](#page-12-5) directly (using [CanIf\\_TriggerTransmit\(\)](#page-100-2)). Therefore, the latest data will be sent

If the order of various transmit requests of different [L-PDUs](#page-12-4) shall be kept, transmit requests of upper layer modules must be connected to previous transmit confirmation notifications. This means that a subsequent [L-PDU](#page-12-4) is requested for transmission by the upper layer modules only, if the transmit confirmation of the previous one was notified

Note: Additionally the order of transmit requests can differ depending on the number

**[SWS\_CANIF\_00837]** d If the buffer size is greater zero, all buffer elements are busy and [CanIf\\_Transmit\(\)](#page-77-2) is called with a new [L-PDU](#page-12-4) (no other instance of the same [L-PDU](#page-12-4) is already stored in the buffer), then the new [L-PDU](#page-12-4) or its [Transmit Request](#page-13-0)

<span id="page-43-2"></span>**[SWS\_CANIF\_00386]** d [CanIf](#page-12-1) shall evaluate during transmit confirmation [\(](#page-13-0)see [\[SWS\\_CANIF\\_00007\]](#page-101-1)), whether pending [CanIf Tx L-PDUs](#page-13-5) or [Transmit](#page-13-0)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

shall not be stored and [CanIf\\_Transmit\(\)](#page-77-2) shall return E\_NOT\_OK. c*()*

c*()*

<span id="page-43-1"></span>*()*

automatically.

by [CanIf](#page-12-1).

44 of 212

of configured hardware transmit objects.

<span id="page-43-0"></span>**7.11.2.2 Clearance of transmit L-PDU buffers**

(see [CanIfBufferSize](#page-209-1)).

[Requests](#page-13-0) are stored within the CanIfTxBuffers, which are assigned to the new

**[SWS\_CANIF\_00668]** d If pending [CanIf Tx L-PDUs](#page-13-5) or [Transmit Requests](#page-13-0) are available in the CanIfTxBuffers as per [\[SWS\\_CANIF\\_00386\]](#page-43-2), then [CanIf](#page-12-1) shall call Can\_Write() for that pending [CanIf Tx L-PDU](#page-13-5) or [Transmit Requests](#page-13-0) (of the one assigned to the new [Hardware Transmit Object](#page-13-2)) with the highest priority

<span id="page-44-3"></span>**[SWS\_CANIF\_00070]** d [CanIf](#page-12-1) shall transmit [L-PDUs](#page-12-4) or [Transmit Requests](#page-13-0) stored in the [Transmit L-PDU Buffers](#page-13-7) in priority order (see [\[12\]](#page-14-13)) per each [HTH](#page-12-17).

<span id="page-44-4"></span>**[SWS\_CANIF\_00183]** d When [CanIf](#page-12-1) calls the function Can\_Write() for prioritized [L-PDUs](#page-12-4) and [Transmit Requests](#page-13-0) stored in CanIfTxBuffer and the return value of Can\_Write() is E\_OK, then [CanIf](#page-12-1) shall remove this [L-PDU](#page-12-4) or [Transmit Request](#page-13-0) from the [Transmit L-PDU Buffer](#page-13-7) immediately, before the transmit confirmation re-

The behavior specified in [\[SWS\\_CANIF\\_00183\]](#page-44-4) simplifies the choice of the new trans-

<span id="page-44-5"></span>**[SWS\_CANIF\_00387]** d When function [CanIf\\_Init\(\)](#page-73-3) is called, [CanIf](#page-12-1) shall initialize

The requirement [\[SWS\\_CANIF\\_00387\]](#page-44-5) is necessary to prevent transmission of old

<span id="page-44-2"></span>**[SWS\_CANIF\_00033]** d [CanIf](#page-12-1) shall protect against concurrent access to [Trans](#page-13-7)[mit L-PDU Buffers](#page-13-7) for transmit [L-PDUs](#page-12-4) and [Transmit Requests](#page-13-0). c

This may be realized by using exclusive areas defined within the *BSW Scheduler*. These exclusive areas can e.g. configured, that all interrupts will be disabled while the exclusive area is entered. The corresponding services from the *BSW Scheduler*

Rationale: for [\[SWS\\_CANIF\\_00033\]](#page-44-2): pre-emptive accesses to the [Transmit L-PDU](#page-13-7) [Buffer](#page-13-7) cannot always be avoided. Such [Transmit L-PDU Buffer](#page-13-7) access like

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

storing a new [L-PDU](#page-12-4) or removing transmitted [L-PDU](#page-12-4) may occur preemptively.

mit [L-PDU](#page-12-4) stored in the [Transmit L-PDU Buffer](#page-13-7).

<span id="page-44-0"></span>**7.11.2.3 Initialization of transmit L-PDU buffers**

<span id="page-44-1"></span>**7.11.3 Data integrity of transmit L-PDU buffers**

data after restart of the [CAN Controller](#page-12-2).

every [Transmit L-PDU Buffer](#page-13-7) assigned to [CanIf](#page-12-1). c*()*

module are SchM\_Enter\_CanIf() and SchM\_Exit\_CanIf().

[CanIf](#page-12-1) shall not differentiate between [L-PDUs](#page-12-4) and [Transmit Requests](#page-13-0). c*()*

free [Hardware Transmit Object](#page-13-2) (see [\[SWS\\_CANIF\\_00466\]](#page-30-1)). c*()*

(see [\[SWS\\_CANIF\\_00070\]](#page-44-3)). c*()*

turns. c*()*

*[\(SRS\\_Can\\_01114\)](#page-25-4)*

<span id="page-45-0"></span>**7.12 Transmit confirmation**

actual CAN ID. c*[\(SRS\\_Can\\_01172\)](#page-26-0)*

[confirmation"](#page-45-0)). c*()*

upper layer module.

<span id="page-45-1"></span>**7.13 Receive data flow**

46 of 212

If a previous transmit request is completed successfully, [CanDrv](#page-12-5) notifies it to [CanIf](#page-12-1)

<span id="page-45-2"></span>**[SWS\_CANIF\_00905]** d If Bus Mirroring is enabled globally (see [Can-](#page-153-1)[IfBusMirroringSupport](#page-153-1)) and has been activated with a call to [CanIf\\_EnableBusMirroring\(\)](#page-99-3) for a [CAN Controller](#page-12-2), the [CanIf](#page-12-1) shall call Mirror\_ReportCanFrame() for each frame transmission on that controller that is confirmed with [CanIf\\_TxConfirmation\(\)](#page-101-3), providing the stored content and the

**[SWS\_CANIF\_00383]** d When callback notification [CanIf\\_TxConfirmation\(\)](#page-101-3) is called, [CanIf](#page-12-1) shall identify the upper layer communication layer (see [\[SWS\\_CANIF\\_00414\]](#page-101-4)), which is linked to the successfully transmitted [L-PDU](#page-12-4), and shall notify it about the performed transmission by call of [CanIf](#page-12-1)'s transmit confirmation service [<User\\_TxConfirmation>\(E\\_OK\)](#page-116-1) (refer to [section](#page-45-0) [7.12](#page-45-0) ["Transmit](#page-45-0)

The callback service [<User\\_TxConfirmation>\(\)](#page-116-1) is implemented by the notified

An upper communication layer module can be designed or configured in a way, that transmit confirmations can be processed with single or multiple callback services for different [L-PDUs](#page-12-4) or groups of [L-PDUs](#page-12-4). All that services are called by [CanIf](#page-12-1) at transmit confirmation of the corresponding L-PDU transmission request. The Transmit L-PDU enables to dispatch different confirmation services associated to the target upper layer

One transmit L-PDU can only be assigned to one single transmit confirmation callback

**[SWS\_CANIF\_00740]** d If [CanIfPublicTxConfirmPollingSupport](#page-158-1) is enabled, [CanIf](#page-12-1) shall buffer the information about a received TxConfirmation per [CAN Con](#page-12-2)[troller](#page-12-2), if the controller mode of that controller is in state CAN\_CS\_STARTED. c*()*

According to the AUTOSAR Basic Software Architecture the received data will be evaluated and processed in the upper layer communication stacks (i.e. AUTOSAR COM, [CanNm](#page-12-7), [CanTp](#page-12-8), [DCM](#page-12-21)). This means, upper layer modules may neither work with (i.e. change) buffers of [CanDrv](#page-12-5) (Rx) nor do they have access to buffers of [CanIf](#page-12-1) (Tx).

[CanIf](#page-12-1) provides internal buffering in the receive path only if [CanIfPublicReadRx-](#page-156-0)[PduDataApi](#page-156-0) is set to TRUE (refer to [section](#page-49-0) [7.15\)](#page-49-0). Tx buffering is addressed in [sec-](#page-41-0)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

module. This assignment is made statically during configuration.

[tion](#page-41-0) [7.11](#page-41-0) and dynamic [L-PDUs](#page-12-4) are concerned in [section](#page-31-0) [7.4.](#page-31-0)

<span id="page-45-3"></span>service. Please refer to [subsubsection](#page-116-0) [8.6.3.2](#page-116-0) ["<User\\_TxConfirmation>"](#page-116-0).

by the call of [CanIf\\_TxConfirmation\(\)](#page-101-3) ([\[SWS\\_CANIF\\_00007\]](#page-101-1)).

In case of a new reception of an [L-PDU](#page-12-4) [CanDrv](#page-12-5) calls [CanIf\\_RxIndication\(\)](#page-102-4) (refer to [\[SWS\\_CANIF\\_00006\]](#page-102-1)) of [CanIf](#page-12-1). The access to the [L-PDU](#page-12-4) specific data is orga-

The [Received L-PDU](#page-13-1) is hardware dependent (nibble and byte ordering, access type) and allocated to the lowest layer in the communication system - to [CanDrv](#page-12-5). [HRH](#page-12-18) serves as a link between [CanDrv](#page-12-5) and the upper layer module using the [L-PDU](#page-12-4). The [HRH](#page-12-18) identifies one CAN hardware receive object, where a new [CAN L-PDU](#page-12-4) was received.

After the indication of a received [L-PDU](#page-12-4) by [CanDrv](#page-12-5) ([CanIf\\_RxIndication\(\)](#page-102-4) is called) the [CanIf](#page-12-1) shall proceed as described in [7.14](#page-48-0) [Receive indication.](#page-48-0) [CanIf](#page-12-1) is not able to recognize, whether [CanDrv](#page-12-5) uses temporary buffering or a direct hardware access. It expects normalized [L-PDU](#page-12-4) data in calls of the [CanIf\\_RxIndication\(\)](#page-102-4).

The CAN hardware receive object is locked until the end of the copy process to the temporary or upper layer module buffer. The hardware object will be immediately released

[CanDrv](#page-12-5), [CanIf](#page-12-1) and the upper layer module, which belongs to the received [L-PDU](#page-12-4), access the same temporary intermediate buffer, which can be located either in the CAN hardware receive object of the [CAN Controller](#page-12-2) or as temporary buffer in [CanDrv](#page-12-5).

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

after [CanIf\\_RxIndication\(\)](#page-102-4) of [CanIf](#page-12-1) returns to avoid loss of data.

nized by these parameters:

• Received Data Length

47 of 212

• Hardware Receive Handle ([HRH](#page-12-18))

• Received CAN Identifier (CanId)

• Reference to [Received L-PDU](#page-13-1)

> «datastore» Temporary buffer in CAN Driver

> > Software filtering

[L-PDU not passed]

Receive Interrupt

[Yes]

[Yes]

Call CanIf\_RxIndication()

Rx L-PDU received in BasicCAN ?

[No]

Data Length Check enabled?

[No]

[Yes]

[No]

Call <User\_RxIndication>() to upper layers

> «datastore» Copy data to L-PDU buffer

**Figure 7.6: Receive data flow**

— AUTOSAR CONFIDENTIAL —

<User\_RxIndication>() returns CanIf\_RxIndication() returns

Document ID 012: AUTOSAR\_SWS\_CANInterface

[L-PDU passed]

Data Length Check failed ?

-

-

-

 

 

 

48 of 212

Call Det\_ReportRuntimeError() with error code CANIF\_E\_INVALID\_DATA\_LENGTH

[Yes]

Data normalization necessary?

[No]

<span id="page-48-0"></span>**7.14 Receive indication**

[CanIf\\_RxIndication\(\)](#page-102-4). c*()*

DataItem of type CAN\_ID\_32. c*()*

49 of 212

<span id="page-48-2"></span>detailed requirements for this behavior follow here.

indicated with [CanIf\\_RxIndication\(\)](#page-102-4). c*[\(SRS\\_Can\\_01172\)](#page-26-0)*

A call of [CanIf\\_RxIndication\(\)](#page-102-4) (see [\[SWS\\_CANIF\\_00006\]](#page-102-1)) references in its parameters a newly received CAN L-PDU. If the function [CanIf\\_RxIndication\(\)](#page-102-4) is called, the CanIf evaluates the CAN L-PDU for acceptance and prepares the [L-SDU](#page-12-3) for later access by the upper communication layers. The CanIf notifies upper layer modules about this asynchronous event using [<User\\_RxIndication>\(\)](#page-117-2) (see [sub](#page-117-0)[subsection](#page-117-0) [8.6.3.3](#page-117-0) ["<User\\_RxIndication>"](#page-117-0), [\[SWS\\_CANIF\\_00012\]](#page-117-1)), if configured and if this CAN L-PDU is successfully detected and accepted for further processing. The

**[SWS\_CANIF\_00906]** d If Bus Mirroring is enabled globally (see [Can-](#page-153-1)[IfBusMirroringSupport](#page-153-1)) and has been activated with a call to [CanIf\\_EnableBusMirroring\(\)](#page-99-3) for a [CAN Controller](#page-12-2), the [CanIf](#page-12-1) shall call Mirror\_ReportCanFrame() for each frame reception on that controller that is

<span id="page-48-3"></span>**[SWS\_CANIF\_00389]** d If the function [CanIf\\_RxIndication\(\)](#page-102-4) is called, the [CanIf](#page-12-1) shall process the Software Filtering on the received L-PDU as specified in [7.20,](#page-59-2) if configured (see multiplicity of [CanIfHrhRangeCfg](#page-205-1) equals 0..∗). If Software Filtering rejects the received L-PDU, the CanIf shall end the receive indication for that call of

<span id="page-48-4"></span>**[SWS\_CANIF\_00390]** d If [CanIf](#page-12-1) accepts an L-PDU received via [CanIf\\_RxIndication\(\)](#page-102-4) during Software Filtering (see [\[SWS\\_CANIF\\_00389\]](#page-48-3)), [CanIf](#page-12-1) shall process the Data Length check afterwards, if configured (see [CanIf-](#page-151-1)

**[SWS\_CANIF\_00297]** d If [CanIf](#page-12-1) has accepted a [L-PDU](#page-12-4) received via [CanIf\\_RxIndication\(\)](#page-102-4) during Data Length Check (see [\[SWS\\_CANIF\\_00390\]](#page-48-4)), [CanIf](#page-12-1) shall copy the number of bytes according to the configured Data Length (see [ECUC\\_CanIf\\_00599\)](#page-177-1) to the static receive buffer, if configured for that L-PDU

**[SWS\_CANIF\_00851]** d If MetaData is configured for a received [L-SDU](#page-12-3), [CanIf](#page-12-1) shall copy the PDU payload to the static receive buffer and the CAN ID to the Meta-

<span id="page-48-5"></span>**[SWS\_CANIF\_00056]** d If [CanIf](#page-12-1) accepts a [L-PDU](#page-12-4) received via [CanIf\\_RxIndication\(\)](#page-102-4) during Data Length Check (see [\[SWS\\_CANIF\\_00390\]](#page-48-4), [\[SWS\\_CANIF\\_00026\]](#page-61-2)), [CanIf](#page-12-1) shall identify if a target upper layer module was configured (see configuration descrption of [\[SWS\\_CANIF\\_00012\]](#page-117-1), [CanIfRxPdu-](#page-179-0)[UserRxIndicationUL](#page-179-0), [CanIfRxPduUserRxIndicationName](#page-179-1)) to be called with

<span id="page-48-1"></span>**[SWS\_CANIF\_00135]** d If a target upper layer module was configured to be called with its providing receive indication service (see [\[SWS\\_CANIF\\_00056\]](#page-48-5)), the CanIf

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[PrivateDataLengthCheck](#page-151-1) and [CanIfRxPduDataLengthCheck](#page-177-2)). c*()*

For further details, please refer to [section](#page-61-1) [7.21](#page-61-1) ["Data Length Check"](#page-61-1).

its providing receive indication service for the received [L-SDU](#page-12-3). c*()*

(see [\[SWS\\_CANIF\\_00198\]](#page-49-1), [ECUC\\_CanIf\\_00600\)](#page-178-0). c*()*

shall call this configured receive indication callback service (see [CanIfRxPduUser-](#page-179-1)[RxIndicationName](#page-179-1)) and shall provide the parameters required for upper layer notification callback functions (see [\[SWS\\_CANIF\\_00012\]](#page-117-1)) based on the parameters of

Note: A single receive L-PDU can only be assigned to a single receive indication call-

Overview: CanIf performs the following steps at a call of [CanIf\\_RxIndication\(\)](#page-102-4):

The read received data API [CanIf\\_ReadRxPduData\(\)](#page-79-2) (see [\[SWS\\_CANIF\\_00194\]](#page-79-1)) is a common interface for upper layer modules to read [CAN L-SDUs](#page-12-3) recently received from the CAN network. The upper layer modules initiate the receive request only via [CanIf](#page-12-1) services without direct access to [CanDrv](#page-12-5). The initiated receive request is successfully completed, if [CanIf](#page-12-1) wrote the received [L-SDU](#page-12-3) into the upper layer module

The function [CanIf\\_ReadRxPduData\(\)](#page-79-2) makes reading out data without dependence of reception event (RxIndication) possible. When it is enabled at configuration time (see [CanIfPublicReadRxPduDataApi](#page-156-0)), not necessarily a receive indication service for the same [L-SDU](#page-12-3) has to be configured (see [CanIfRxPduUserRxIndicationUL](#page-179-0)).

By this way the type of mechanism to receive [L-SDUs](#page-12-3) (in the upper layer modules of [CanIf](#page-12-1)) can be chosen at configuration time by the parameter [CanIfRxPduUser-](#page-179-0)[RxIndicationUL](#page-179-0) and parameter [CanIfRxPduReadData](#page-178-0) according to the needs of the upper layer module, to which the corresponding receive [L-SDU](#page-12-3) belongs to. For

**[SWS\_CANIF\_00198]** d If the configuration parameter [CanIfPublicReadRxPdu-](#page-156-0)[DataApi](#page-156-0) is set to TRUE, [CanIf](#page-12-1) shall store each received [L-SDU](#page-12-3), at which [CanI](#page-178-0)[fRxPduReadData](#page-178-0) is enabled, into a receive [L-SDU](#page-12-3) buffer. This means that if the configuration parameter [CanIfRxPduReadData](#page-178-0) is set to TRUE, [CanIf](#page-12-1) has to allocate a

**[SWS\_CANIF\_00199]** d After call of [CanIf\\_RxIndication\(\)](#page-102-4) and passing of software filtering and Data Length Check, [CanIf](#page-12-1) shall store the received [L-SDU](#page-12-3) in this receive [L-SDU](#page-12-3) buffer. During the call of [CanIf\\_ReadRxPduData\(\)](#page-79-2) the assigned

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

back service (refer to multiplicity of [CanIfRxPduUserRxIndicationName](#page-179-1)).

• call upper layer receive indication callback service, if configured.

[CanIf\\_RxIndication\(\)](#page-102-4). c*[\(SRS\\_BSW\\_00325\)](#page-23-0)*

• Data Length Check, if configured

<span id="page-49-0"></span>**7.15 Read received data**

I-PDU buffer.

50 of 212

• buffer received [L-SDU](#page-12-3) if configured

• Software Filtering (only BasicCAN), if configured

If needed, the receive indication can be enabled, too.

<span id="page-49-1"></span>details please refer to [section](#page-141-0) [9.9](#page-141-0) ["Read received data"](#page-141-0).

receive [L-SDU](#page-12-3) buffer for this receive [L-SDU](#page-12-3). c*()*

receive [L-SDU](#page-12-3) buffer containing a recently received [L-SDU](#page-12-3), [CanIf](#page-12-1) shall avoid preemptive receive [L-SDU](#page-12-3) buffer access events (refer to [\[SWS\\_CANIF\\_00064\]](#page-50-2)) to that

In addition to the notification callback functions [CanIf](#page-12-1) provides the API service [CanIf\\_ReadTxNotifStatus\(\)](#page-80-4) (see [\[SWS\\_CANIF\\_00202\]](#page-80-3)) to read the transmit confirmation status of any transmit [L-SDU](#page-12-3) and the API service [CanIf\\_ReadRxNotifStatus\(\)](#page-81-3) is provided to read the receive indication status of

[CanIf](#page-12-1)'s API services [CanIf\\_ReadTxNotifStatus\(\)](#page-80-4) (see [\[SWS\\_CANIF\\_00202\]](#page-80-3)) and [CanIf\\_ReadRxNotifStatus\(\)](#page-81-3) (see [\[SWS\\_CANIF\\_00230\]](#page-81-2)) can be enabled/disabled globally or per [L-SDU](#page-12-3) at pre-compile time configuration using the configuration parameters [CanIfPublicReadTxPduNotifyStatusApi](#page-157-0), [CanIfPubli](#page-157-1)[cReadRxPduNotifyStatusApi](#page-157-1), [CanIfTxPduReadNotifyStatus](#page-169-0), and [CanI-](#page-178-1)

**[SWS\_CANIF\_00472]** d If configuration parameter [CanIfPublicReadTxPduNoti](#page-157-0)[fyStatusApi](#page-157-0) is set to TRUE, [CanIf](#page-12-1) shall store the current notification status for each

**[SWS\_CANIF\_00473]** d If configuration parameter [CanIfPublicReadRxPduNoti](#page-157-1)[fyStatusApi](#page-157-1) is set to TRUE, [CanIf](#page-12-1) shall store the current notification status for each

Rationale for [\[SWS\\_CANIF\\_00391\]](#page-101-5) and [\[SWS\\_CANIF\\_00393\]](#page-81-4) respectively [\[SWS\\_CANIF\\_00392\]](#page-102-5) and [\[SWS\\_CANIF\\_00394\]](#page-82-4): This 'read-and-consume' behavior ensures, that at least one successful transmit or receive event occurred after

<span id="page-50-2"></span>**[SWS\_CANIF\_00064] Shared code shall be reentrant** d [CanIf](#page-12-1) shall protect preemptive events, which access shared resources, that could be changed during [CanIf](#page-12-1)'s

Rationale: An attempt to update the data in the upper layer module buffers as well as in [CanIf](#page-12-1)'s internal buffers has to be done with respect to possible changes done in the context of an interrupt service routine or other preemptive events. Preemptive events probably occur either from preemptive tasks, multiple CAN interrupts, if multiple physical channels i.e. for gateways are used, or in case of other peripherals or network systems interrupts, which have the needs to transmit and receive [L-PDUs](#page-12-4) on the

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

event handling, against each other. c*[\(SRS\\_BSW\\_00312\)](#page-22-1)*

receive [L-SDU](#page-12-3) buffer. c*()*

any receive [L-SDU](#page-12-3).

transmit [L-SDU](#page-12-3). c*()*

receive [L-SDU](#page-12-3). c*()*

last call of this service.

<span id="page-50-1"></span>**7.17 Data integrity**

network.

51 of 212

[fRxPduReadNotifyStatus](#page-178-1).

<span id="page-50-0"></span>**7.16 Read Tx/Rx notification status**

**[SWS\_CANIF\_00058]** d If [CanIf](#page-12-1)'s environment reads data from [CanIf](#page-12-1) controlled memory areas initiated by calling one of the functions [CanIf\\_Transmit\(\)](#page-77-2), [CanIf\\_TxConfirmation\(\)](#page-101-3), and [CanIf\\_ReadRxPduData\(\)](#page-79-2), [CanIf](#page-12-1) shall guaran-

Hint: The functions [CanIf\\_Transmit\(\)](#page-77-2), [CanIf\\_TxConfirmation\(\)](#page-101-3), and [CanIf\\_ReadRxPduData\(\)](#page-79-2) access data from [CanIf](#page-12-1) controlled memory areas only, if

Handling of shared transmit and receive [L-PDU](#page-12-4)/[L-SDU](#page-12-3) buffers are critical issues for the implementation of [CanIf](#page-12-1). Therefore [CanIf](#page-12-1) shall ensure data integrity and thus use appropriate mechanisms for access to shared resources like transmission/reception [L-PDU](#page-12-4)/[L-SDU](#page-12-3) buffers. Preemptive events, i.e. transmission and reception event from other [CAN Controllers](#page-12-2) could compromise data integrity by writing into the same

[CanIf](#page-12-1) can e.g. use [CanDrv](#page-12-5) services to enable (Can\_EnableControllerInterrupts()) and disable (Can\_Disable-ControllerInterrupts()) CAN interrupts and its notifications at entry and exit of the critical sections separately for each [CAN Controller](#page-12-2). If there are common resources for multiple [CAN Controllers](#page-12-2), the entire CAN Interrupts must be locked. These sections must not take a long time in order to prevent serious performance degradation. Thus copying of data, change of static variables, counters and semaphores should be carried out inside these critical sections. It is up to the implementation to use appropriate mechanisms to guarantee data integrity, interrupt

The transmit request API [CanIf\\_Transmit\(\)](#page-77-2) must be able to operate re-entrant to allow multiple transmit request calls caused by different preemptive events of different [L-PDUs](#page-12-4)/[L-SDUs](#page-12-3). [CanDrv](#page-12-5)'s transmit request API Can\_Write() operates re-entrant

[CanIf](#page-12-1) provides services for controlling the communication mode of all supported [CAN](#page-12-2) [Controllers](#page-12-2) represented by the underlying [CanDrv](#page-12-5). This means that all [CAN Con](#page-12-2)[trollers](#page-12-2) are controlled by the corresponding provided API services to request and

The [CAN Controller](#page-12-2) status may be changed at request of the upper layer by the calling of [CanIf\\_SetControllerMode\(\)](#page-74-2) service. The request is passed by [CanIf](#page-12-1)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

tee that the provided values are the most recently acquired values. c*()*

[CanIf](#page-12-1) is configured to use transmit buffers or receive buffers.

[L-PDU](#page-12-4)/[L-SDU](#page-12-3) buffer.

ability and reentrancy.

<span id="page-51-0"></span>**7.18 CAN Controller Mode**

<span id="page-51-1"></span>**7.18.1 General Functionality**

read the current controller mode.

via the [CanDrv](#page-12-5) API to the addressed [CAN Controller](#page-12-2).

as well.

The consistent management of all [CAN Controllers](#page-12-2) connected at one CAN network is the task of [CanSm](#page-12-9). By this way [CanSm](#page-12-9) is responsible to set all [CAN Controllers](#page-12-2)

[CanIf](#page-12-1) accepts every state transition request by calling the function [CanIf\\_SetControllerMode\(\)](#page-74-2) or [CanIf\\_ControllerBusOff\(\)](#page-103-3). [CanIf](#page-12-1) does not decide if a requested mode transition of the [CAN Controller](#page-12-2) is valid or not. [CanIf](#page-12-1) only interacts with [CanDrv](#page-12-5) by fetching the current mode and execution of

This network related state machine is implemented in [CanSm](#page-12-9). Refer to [\[3\]](#page-14-4). [CanIf](#page-12-1) only

Hint: As optimisation to avoid frequent requests to [CanDrv](#page-12-5) for internal use the last state indicated by [CanIf\\_ControllerModeIndication\(\)](#page-107-2) and

Hint: It has to be regarded that not only [CanSm](#page-12-9) is able to request CAN Controller Mode

According to the requested operation mode by [CanSm](#page-12-9), [CanIf](#page-12-1) forwards request [Can-](#page-12-5)

**[SWS\_CANIF\_00677]** d If a controller mode referenced by ControllerId is in state CAN\_CS\_STOPPED and if the PduIdType parameter in a call of [CanIf\\_Transmit\(\)](#page-77-2) is assigned to that [CAN Controller](#page-12-2), then the call of [CanIf\\_Transmit\(\)](#page-77-2) does not result in a call of Can\_Write() (see [\[SWS\\_CANIF\\_00317\]](#page-77-4)) and returns E\_NOT\_OK. c

**[SWS\_CANIF\_00485]** d If a controller mode referenced by ControllerId enters state CAN\_CS\_STOPPED, then [CanIf](#page-12-1) shall clear the CanIf transmit buffers assigned to

**[SWS\_CANIF\_00739]** d If a controller mode referenced by ControllerId enters state CAN\_CS\_STOPPED, then [CanIf](#page-12-1) shall inform corresponding upper layer modules about failed transmission by calling [<User\\_TxConfirmation>\(id, E\\_NOT\\_OK\)](#page-116-1) for every outstanding TxConfirmation assigned to that CAN Controller. If [CanIfPub](#page-158-1)[licTxConfirmPollingSupport](#page-158-1) is enabled, [CanIf](#page-12-1) shall also clear the information

Note: This ensures, that for each PDU, which shall be transmitted via [CanIf\\_Transmit\(\)](#page-77-2), either a positive or negative [<User\\_TxConfirmation>\(\)](#page-116-1) is

**[SWS\_CANIF\_00724]** d When callback [CanIf\\_ControllerBusOff\(ControllerId\)](#page-103-3) is called, the [CanIf](#page-12-1) shall call CanSM\_ControllerBusOff(ControllerId) of

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

of one CAN network sequentially to sleep mode or to wake them up.

stores the requested mode and executes the requested transition.

Can\_GetControllerMode() could be stored per controller.

<span id="page-52-0"></span>**7.18.2 CAN Controller Operation Modes**

the [CAN Controller](#page-12-2) corresponding. c*()*

about a TxConfirmation (see [\[SWS\\_CANIF\\_00740\]](#page-45-3)). c*()*

requested mode transitions.

changes.

[Drvs](#page-12-5).

*()*

called.

the [CanSm](#page-12-9) (see [subsubsection](#page-125-0) [8.6.3.9](#page-125-0) or a *CDD* (see [\[SWS\\_CANIF\\_00559\]](#page-122-1),

**[SWS\_CANIF\_00711]** d When callback [CanIf\\_ControllerModeIndication](#page-107-2) [\(ControllerId, ControllerMode\)](#page-107-2) is called, [CanIf](#page-12-1) shall call CanSm\_ControllerModeIndication(ControllerId, ControllerMode) of the [CanSm](#page-12-9) (see [subsubsection](#page-125-0) [8.6.3.9](#page-125-0) ["<User\\_ControllerModeIndication>"](#page-125-0)) or a

**[SWS\_CANIF\_00712]** d When callback [CanIf\\_TrcvModeIndication\(Transceive](#page-108-1)r, [TransceiverMode\)](#page-108-1) is called, [CanIf](#page-12-1) shall call

CanSM\_TransceiverModeIndication(TransceiverId, Transceiver-

Mode) of the [CanSm](#page-12-9) (see [subsubsection](#page-125-0) [8.6.3.9](#page-125-0) ["<User\\_ControllerModeIndication>"](#page-125-0))

The API for state change requests to the [CAN Controller](#page-12-2) behaves in an asyn-

The real transition to the requested mode occurs asynchronously based on setting of transition requests in the CAN controller hardware, e.g. request for sleep transition CAN\_CS\_SLEEP. After successful change to e.g. CAN\_CS\_SLEEP mode [CanDrv](#page-12-5) calls function [CanIf\\_ControllerModeIndication\(\)](#page-107-2) and [CanIf](#page-12-1) in turn calls function [<User\\_ControllerModeIndication>\(\)](#page-125-1). If CAN transitions very fast, [CanIf\\_ControllerModeIndication\(\)](#page-107-2) can be called during

Unsuccessful or no mode transitions of the [CAN Controllers](#page-12-2) have to be tracked by upper layer modules. Mode transitions CAN\_CS\_STARTED and CAN\_CS\_STOPPED are

Upper layer modules of [CanIf](#page-12-1) can poll the current Controller Mode by

Not all types of [CAN Controllers](#page-12-2) support *Sleep* and *Wake-Up Mode*. These modes are then encapsulated by [CanDrv](#page-12-5) by providing hardware independent oper-

Note: It is possible that during transition from CAN\_CS\_STOPPED to CAN\_CS\_SLEEP [CAN Controller](#page-12-2) may indicate a wake-up interrupt to the ECU Integration Code.

[CanIf](#page-12-1) distinguishes between internal initiated CAN controller wake-up request (internal request) and network wake-up request (external request). The internal request is initiated by call of [CanIf](#page-12-1)'s function [CanIf\\_SetControllerMode\(ControllerId,](#page-74-2) [CAN\\_CS\\_STARTED\)](#page-74-2) and it is an internal asynchronous request. The external request is a CAN controller event, which is notified by [CanDrv](#page-12-5) or [CanTrcv](#page-12-14) to the ECU Integration Code. For details see respective UML diagram in the chapter "CAN Wakeup

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

*CDD* (see [\[SWS\\_CANIF\\_00691\]](#page-126-1), [\[SWS\\_CANIF\\_00692\]](#page-126-2)). c*()*

or a *CDD* (see [\[SWS\\_CANIF\\_00697\]](#page-128-0), [\[SWS\\_CANIF\\_00698\]](#page-128-1)). c*()*

chronous manner with asynchronous notification via callback services.

[CanIf\\_SetControllerMode\(\)](#page-74-2). This is implementation specific.

ation modes via its interface, which has to be managed by [CanIf](#page-12-1).

[\[SWS\\_CANIF\\_00560\]](#page-122-2)). c*()*

<span id="page-53-0"></span>**7.18.3 Controller Mode Transitions**

[CanIf\\_GetControllerMode\(\)](#page-75-4).

Sequences" of document [\[13\]](#page-14-14).

54 of 212

treated similar.

The ECU supports wake-up over CAN network, regardless of the used wake-up method (directly about [CAN Controller](#page-12-2) or [CAN Transceiver](#page-12-14)), only if the [CAN](#page-12-2) [Controller](#page-12-2) and [CAN Transceiver](#page-12-14) are set to some kind of "listen for wake-up" mode. This is usually a *Sleep Mode*, where the usual communication is disabled. Only this mode ensures that the [CAN Controller](#page-12-2) is stopped. Thus, the wake-up interrupt

If *wake-up support* is enabled (see [\[SWS\\_CANIF\\_00180\]](#page-92-2)) [CanIf](#page-12-1) is notified by the Integration Code about a detected CAN wake-up by the service

In case of a CAN bus "*wake-up*" event the function [CanIf\\_CheckWakeup\(WakeupSource\)](#page-91-3) may be called during execution of EcuM\_CheckWakeup(WakeupSource) (see wake-up sequence diagrams of [EcuM](#page-12-10)). [CanIf](#page-12-1) in turn checks by configured input reference to EcuMWakeupSource in [CanDrvs](#page-12-5), which [CanDrvs](#page-12-5) have to be checked. [CanIf](#page-12-1) gets this information via

The Communication Service, which is called, belongs to the service defined during configuration (see [CanIfDispatchCfg](#page-183-3)). In this way [EcuM](#page-12-10) as well as [CanSm](#page-12-9) are able to change CAN Controller States and to control the system behavior concerning the

**[SWS\_CANIF\_00395]** d When [CanIf\\_CheckWakeup\(EcuM\\_WakeupSourceType](#page-91-3) [WakeupSource\)](#page-91-3) is invoked, [CanIf](#page-12-1) shall query [CanDrvs](#page-12-5) / [CanTrcvs](#page-12-14) via CanTrcv\_CheckWakeup() or Can\_CheckWakeup(), which exact CAN hardware

Note: It is implementation specific, which controllers and transceivers are queried.

**[SWS\_CANIF\_00720]** d If at least one function call of Can\_CheckWakeup() or CanTrcv\_CheckWakeup() returns E\_OK to [CanIf](#page-12-1), then [CanIf\\_CheckWakeup\(\)](#page-91-3)

**[SWS\_CANIF\_00678]** d If all calls of Can\_CheckWakeup() or CanTrcv\_CheckWakeup() return E\_NOT\_OK to [CanIf](#page-12-1), then

Note: When a [CAN Controller](#page-12-2) / [CAN Transceiver](#page-12-14) detects a bus wake-up event, then this will be notified to the *ECU State Manager* directly. If such a *wake-up*

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[CanIf\\_CheckWakeup\(\)](#page-91-3) (see CAN Wakeup Sequences of [\[13\]](#page-14-14)).

<span id="page-54-0"></span>**7.18.4 Wake-up**

can be enabled.

<span id="page-54-1"></span>**7.18.4.1 Wake-up detection**

reference [CanIfCtrlCanCtrlRef](#page-195-0).

*BusOff recovery* or *wake-up procedure*.

device caused the bus wake-up. c*()*

shall return E\_OK. c*()*

55 of 212

<span id="page-54-2"></span>**7.18.4.2 Wake-up Validation**

[CanIf](#page-12-1) just has to find out the exact CAN hardware device.

[CanIf\\_CheckWakeup\(\)](#page-91-3) shall return E\_NOT\_OK. c*()*

*event* needs to be validated, the [EcuM](#page-12-10) (or a *CDD*) switches on the corresponding [CAN Controller](#page-12-2) ([CanIf\\_SetControllerMode\(\)](#page-74-2)) and [CAN Transceiver](#page-12-14)

Attention: [CanIf](#page-12-1) notifies the upper layer modules about received messages after the *PDU Channel Mode* has been set to CANIF\_ONLINE or CANIF\_TX\_OFFLINE. Thus, it is necessary that the *PDU Channel Mode* is not set to CANIF\_ONLINE or

Note: As per [SWS\_CAN\_00411] and *CAN Controller State Diagram* (see [\[1\]](#page-14-2)) a direct

**[SWS\_CANIF\_00226]** d [CanIf](#page-12-1) shall provide wake-up service

• underlying [CAN Controller](#page-12-2) provides *wake-up support* and wake-up is enabled by the parameter [CanIfCtrlWakeupSupport](#page-194-1) and by [CanDrv](#page-12-5) configuration

• and/or underlying [CAN Transceiver](#page-12-14) provides wake-up support and wake-up is enabled by the parameter [CanIfTrcvWakeupSupport](#page-199-0) and by [CanTrcv](#page-12-14) con-

• and configuration parameter [CanIfPublicWakeupCheckValidSupport](#page-159-0) is

<span id="page-55-1"></span>**[SWS\_CANIF\_00286]** d If [CanIfPublicWakeupCheckValidSupport](#page-159-0) equals TRUE, [CanIf](#page-12-1) enables the detection for CAN wake-up validation. Therefore, [CanIf](#page-12-1) stores the event of the first valid call of [CanIf\\_RxIndication\(\)](#page-102-4) of a [CAN Controller](#page-12-2) which has been set to CAN\_CS\_STARTED. The first call of

• only for received NM messages if [CanIfPublicWakeupCheckValidByNM](#page-158-2) is

• for all received messages corresponding to a configured Rx PDU if [CanIfPub-](#page-158-2)

<span id="page-55-0"></span>**[SWS\_CANIF\_00179]** d <User\_ValidateWakeupEvent>(sources) shall be called during [CanIf\\_CheckValidation\(WakeupSource\)](#page-92-3), whereas sources is set to WakeupSource, if the event of the first called [CanIf\\_RxIndication\(\)](#page-102-4) is

Note: If there is no *wake-up event* stored in [CanIf](#page-12-1), [CanIf\\_CheckValidation\(\)](#page-92-3)

Note: The parameter of the function <User\_ValidateWakeupEvent>() is of type:

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

stored in [CanIf](#page-12-1) at the corresponding [CAN Controller](#page-12-2). c*[\(SRS\\_Can\\_01136\)](#page-26-5)*

transition from mode CAN\_CS\_SLEEP to CAN\_CS\_STARTED is not allowed.

([CanIf\\_SetTrcvMode\(\)](#page-85-1)) (For more details see chapter 9 of [\[13\]](#page-14-14)).

CANIF\_TX\_OFFLINE if wake-up validation is required.

[CanIf\\_CheckValidation\(\)](#page-92-3) only, if

[CanIf\\_RxIndication\(\)](#page-102-4) is valid:

[licWakeupCheckValidByNM](#page-158-2) is FALSE.

should not call <User\_ValidateWakeupEvent>().

• sources: EcuM\_WakeupSourceType (see [\[13\]](#page-14-14))

figuration

enabled.

TRUE

c*[\(SRS\\_Can\\_01151\)](#page-26-4)*

56 of 212

c*()*

**[SWS\_CANIF\_00756]** d When controller mode is set to CAN\_CS\_SLEEP the stored event from previous wake-up (first call of [CanIf\\_RxIndication](#page-102-4)) shall be cleared

Each [L-PDU](#page-12-4) is assigned to one dedicated physical CAN channel connected to one [CAN Controller](#page-12-2) and one CAN network. By this way all [L-PDUs](#page-12-4) belonging to one [Physical Channel](#page-13-6) can be controlled on the view of handling logically single [L-PDU](#page-12-4) channel groups. Those logical groups represent all [L-PDUs](#page-12-4) of one ECU connected to

[Figure](#page-56-2) [7.7](#page-56-2) below shows one possible usage of [L-PDU](#page-12-4) channel group and its relation to

Typical users like [PduR](#page-12-6) or the Network Management are responsible for controlling the

<span id="page-56-2"></span>**Figure 7.7: Channel PDU groups**

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

(see [\[SWS\\_CANIF\\_00179\]](#page-55-0)). c*()*

<span id="page-56-1"></span>**7.19.1 PDU channel groups**

one underlying CAN network.

PDU operation modes.

57 of 212

the upper layers and/or networks.

An [L-PDU](#page-12-4) can only be assigned to one channel group.

<span id="page-56-0"></span>**7.19 PDU channel mode control**

<span id="page-57-0"></span>**7.19.2 PDU channel modes**

able/disable transmission path seperately.

prevent the processing of

[CanIf\\_GetPduMode\(\)](#page-83-5).

<span id="page-57-1"></span>**7.19.2.1 CANIF\_OFFLINE**

CANIF\_OFFLINE. c*()*

58 of 212

[CanIf](#page-12-1) provides the services [CanIf\\_SetPduMode\(\)](#page-82-2) and [CanIf\\_GetPduMode\(\)](#page-83-5) to

• all [Transmit L-PDUs](#page-13-5) and [Receive L-PDUs](#page-13-1) belonging to one logical channel.

Changing the PDU channel mode is only allowed in case corresponding controller

While CANIF\_ONLINE and CANIF\_OFFLINE affecting the whole communicatoin the PDU channel modes CANIF\_TX\_OFFLINE and CANIF\_TX\_OFFLINE\_ACTIVE en-

[CanIf](#page-12-1) provides information about the current PDU channel mode via the service

<span id="page-57-2"></span>**Figure 7.8: PDU channel mode control**

[Figure](#page-57-2) [7.8](#page-57-2) shows a diagram with possible PDU channel modes. Each [L-PDU](#page-12-4) channel can be in CANIF\_OFFLINE (no communication), CANIF\_TX\_OFFLINE (passive mode => listen without sending), CANIF\_TX\_OFFLINE\_ACTIVE (simulated transmission without listening (see [\[SWS\\_CANIF\\_00072\]](#page-59-3)), and CANIF\_ONLINE (full communi-

**[SWS\_CANIF\_00864]** d During initialization [CanIf](#page-12-1) shall switch every channel to

**[SWS\_CANIF\_00865]** d If [CanIf\\_SetControllerMode\(ControllerId,](#page-74-2) [CAN\\_CS\\_SLEEP\)](#page-74-2) is called, [CanIf](#page-12-1) shall set the PDU channel mode of the cor-

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

cation). The default state is the CANIF\_OFFLINE mode.

responding channel to CANIF\_OFFLINE. c*()*

• all [Transmit L-PDUs](#page-13-5) belonging to one logical channel,

mode equals CAN\_CS\_STARTED (refer to [\[SWS\\_CANIF\\_00874\]](#page-83-6)).

**[SWS\_CANIF\_00073]** d For [Physical Channels](#page-13-6) switching to CANIF\_OFFLINE

[PDUs](#page-12-4) to [CanDrv](#page-12-5) (return E\_NOT\_OK to the calling upper layer modules),

• clear the corresponding [CanIf](#page-12-1) transmit buffers,

• clear the corresponding CanIf transmit buffers,

tion <User\_ControllerBusOff>(ControllerId). c*()*

• prevent forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-77-2) of associated [L-](#page-12-4)

• prevent invocation of receive indication callback services of the upper layer mod-

• prevent invocation of transmit confirmation callback services of the upper layer

**[SWS\_CANIF\_00866]** d If [CanIf\\_SetControllerMode\(ControllerId,](#page-74-2) [CAN\\_CS\\_STOPPED\)](#page-74-2) or [CanIf\\_ControllerBusOff\(ControllerId\)](#page-103-3) is called, [CanIf](#page-12-1) shall set the PDU channel mode of the corresponding channel to

**[SWS\_CANIF\_00489]** d For [Physical Channels](#page-13-6) switching to CANIF\_TX\_OFFLINE

[PDUs](#page-12-4) to [CanDrv](#page-12-5) (return E\_NOT\_OK to the calling upper layer modules),

• prevent forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-77-2) of associated [L-](#page-12-4)

• prevent invocation of transmit confirmation callback services of the upper layer

• enable invocation of receive indication callback services of the upper layer mod-

The *BusOff* notification is implicitly suppressed in case of CANIF\_OFFLINE and CANIF\_TX\_OFFLINE due to the fact, that no [L-PDUs](#page-12-4) can be transmitted and thus the [CAN Controller](#page-12-2) is not able to go in *BusOff* mode by newly requested [L-PDUs](#page-12-4)

**[SWS\_CANIF\_00118]** d If those [Transmit L-PDUs](#page-13-5), which are already waiting for transmission in the [CAN Transmit Hardware Object](#page-13-2), will be transmitted immediately after change to CANIF\_TX\_OFFLINE or CANIF\_OFFLINE mode and a subsequent *BusOff* event occurs, [CanIf](#page-12-1) does not prohibit execution of the *BusOff* notifica-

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

59 of 212

c*()*

<span id="page-59-0"></span>**7.19.2.2 CANIF\_ONLINE**

[PDUs](#page-12-4) to [CanDrv](#page-12-5),

<span id="page-59-1"></span>**7.19.2.3 CANIF\_OFFLINE\_ACTIVE**

<span id="page-59-3"></span>and only affects the transmission path.

mode is typically used for diagnostic usage.

[L-PDUs](#page-12-4) and prohibits further software processing.

<span id="page-59-2"></span>**7.20 Software receive filter**

60 of 212

mode [CanIf](#page-12-1) shall:

ules,

c*()*

modules.

**[SWS\_CANIF\_00075]** d For [Physical Channels](#page-13-6) switching to CANIF\_ONLINE

• enable forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-77-2) of associated [L-](#page-12-4)

• enable invocation of receive indication callback services of the upper layer mod-

• enable invocation of transmit confirmation callback services of the upper layer

If CanIfTxOfflineActiveSupport = TRUE [CanIf](#page-12-1) provides simulation of successful transmission by CANIF\_TX\_OFFLINE\_ACTIVE mode. This mode is enabled by call of [CanIf\\_SetPduMode\(ControllerId, CANIF\\_TX\\_OFFLINE\\_ACTIVE\)](#page-82-2)

**[SWS\_CANIF\_00072]** d For every [L-PDU](#page-12-4) assigned to a channel which is in CANIF\_TX\_OFFLINE\_ACTIVE mode [CanIf](#page-12-1) shall call the transmit confirmation callback services of the upper layer modules immediately instead of buffering or forwarding

Note: During CANIF\_TX\_OFFLINE\_ACTIVE mode the upper layer has to handle the execution of the transmit confirmations. The transmit confirmation handling is executed

Rational: This functionality is useful to realize special operating modes (i.e. diagnosis passive mode) to avoid bus traffic without impact to the notification mechanism. This

Not all [L-PDUs](#page-12-4), which may pass the hardware acceptance filter and therefore are successful received in *BasicCAN* [Hardware Objects](#page-13-2), are defined as [Receive L-](#page-13-1)[PDUs](#page-13-1) and thus needed from the corresponding ECU. [CanIf](#page-12-1) optionally filters out these

Certain software filter algorithms are provided to optimize software filter runtime. The approach of software filter mechanisms is to find out the corresponding [L-PDU](#page-12-4) from the [HRH](#page-12-18) and [CanId](#page-12-19) currently being processed. After the [L-PDU](#page-12-4) is found, [CanIf](#page-12-1) accepts

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

the reception and enables upper layers to access [L-SDU](#page-12-3) information directly.

of the [L-PDUs](#page-12-4) to [CanDrv](#page-12-5) during the call of [CanIf\\_Transmit\(\)](#page-77-2). c*()*

immediately at the end of the transmit request (see [\[SWS\\_CANIF\\_00072\]](#page-59-3)).

<span id="page-60-0"></span>**7.20.1 Software filtering concept**

• a list of [Receive L-PDUs](#page-13-1) or

ID (see [CanIfHrhRangeMask](#page-206-1)). c*()*

[IfHrhRangeRxPduRangeCanIdType](#page-207-2). c*()*

<span id="page-60-1"></span>[Receive L-PDU](#page-13-1) is derived from the found [CanId](#page-12-19).

[IfHrhRangeCfg](#page-205-1)).

*[\(SRS\\_Can\\_01018\)](#page-25-5)*

61 of 212

The configuration tool handles the information about hardware acceptance filter settings. The most important settings are the number of the L-PDU hardware objects and their range. The outlet range defines, which [Receive L-PDUs](#page-13-1) belongs to each

• one or multiple ranges of [Receive L-PDUs](#page-13-1) can be linked to a [Hardware Re-](#page-13-2)

For definition of range reception it is necessary to define at least one [Rx L-PDU](#page-13-1) where

<span id="page-60-2"></span>**[SWS\_CANIF\_00645]** d A range of [CanIds](#page-12-19) which shall pass the software receive filter shall either be defined by its upper limit (see [CanIfHrhRangeRxPduUpperCanId](#page-207-0)) and lower limit (see [CanIfHrhRangeRxPduLowerCanId](#page-207-1)) [CanId](#page-12-19), or by a base ID (see [CanIfHrhRangeBaseId](#page-206-0)) and a mask that defines the relevant bits of the base

Note: Software receive filtering is optional (see multiplicity of 0..∗ in [Can-](#page-205-1)

**[SWS\_CANIF\_00646]** d Each configurable range of [CanIds](#page-12-19) (see [\[SWS\\_CANIF\\_00645\]](#page-60-2)), which shall pass the software receive filter, shall be configurable either for *Standard CAN IDs* or *Extended CAN IDs* via [Can-](#page-207-2)

[Receive L-PDUs](#page-13-1) are provided as constant structures statically generated from the communication matrix. They are arranged according to the corresponding hardware acceptance filter, so that there is one single list of receive [CanIds](#page-12-19) for every [Hardware](#page-13-2) [Receive Object](#page-13-2) ([HRH](#page-12-18)). The corresponding list can be derived by the [HRH](#page-12-18), if multiple *BasicCAN* objects are used. The subsequent filtering is the search through one list of multiple [CanIds](#page-12-19) by comparing them with the new received [CanId](#page-12-19). In case of a hit the

**[SWS\_CANIF\_00030]** d If the [CanId](#page-12-19) of the received [L-PDU](#page-12-4) in the [HRH](#page-12-18) is configured to be received, then [CanIf](#page-12-1) shall accept this [L-PDU](#page-12-4) and the software filtering algorithm shall derive the corresponding [Receive L-PDU](#page-13-1) from the found [CanId](#page-12-19). c

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[Hardware Receive Object](#page-13-2). The following definitions are possible:

• a single [Receive L-PDU](#page-13-1) (*FullCAN* reception),

the [CanId](#page-12-19) or the complete ID range is inside the defined range.

[ceive Object](#page-13-2) (*BasicCAN* reception).

**Figure 7.9: Software filtering example**

**[SWS\_CANIF\_00852]** d If a range is (partly) contained in another range, or a single [CanId](#page-12-19) is contained in a range, the software filter shall select the [L-PDU](#page-12-4) based on the

The choice of suitable software search algorithms it is up to the implementation of [CanIf](#page-12-1). According to the wide range of possible receive *BasicCAN* operations provided by the [CAN Controller](#page-12-2) it is recommended to offer several search algorithms like linear search, table search and/or hash search variants to provide the most optimal

The received Data Length value is compared with the configured Data Length value of the received L-PDU. The configured Data Length value shall be derived from the size of used bytes inside this L-PDU. The configured Data Length value may not be necessarily that Data Length value defined in the CAN communication matrix and used

<span id="page-61-2"></span>**[SWS\_CANIF\_00026]** d [CanIf](#page-12-1) shall accept all received L-PDUs (see [\[SWS\\_CANIF\\_00390\]](#page-48-4)) with a Data Length value equal or greater then the configured Data Length value (see [CanIfRxPduDataLength](#page-177-1)). c*[\(SRS\\_Can\\_01005\)](#page-25-6)*

**[SWS\_CANIF\_00902]** d The Data Length Check shall be processed if it is enabled globally (see [CanIfPrivateDataLengthCheck](#page-151-1)) and not disabled individually per

Hint: If the Data Length Check is disabled globally, it can't be enabled individually per

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

• A single [CanId](#page-12-19) is always more relevant than a range.

• A smaller range is more relevant than a larger range.

following assumptions:

<span id="page-61-0"></span>**7.20.2 Software filter algorithms**

solution for most use cases.

<span id="page-61-1"></span>**7.21 Data Length Check**

by the sender of this CAN L-PDU.

PDU (see [CanIfRxPduDataLengthCheck](#page-177-2)). c*()*

c*()*

<span id="page-61-3"></span>PDU.

**[SWS\_CANIF\_00168]** d If the Data Length Check rejects a received L-PDU (see [\[SWS\\_CANIF\\_00026\]](#page-61-2)), [CanIf](#page-12-1) shall report runtime error code CANIF\_E\_INVALID\_DATA\_LENGTH to the Det\_ReportRuntimeError() ser-

**[SWS\_CANIF\_00829]** d [CanIf](#page-12-1) shall pass the received (see [\[SWS\\_CANIF\\_00006\]](#page-102-1)) length value to the target upper layer module (see [\[SWS\\_CANIF\\_00135\]](#page-48-1)), if the Data

**[SWS\_CANIF\_00830]** d [CanIf](#page-12-1) shall pass the received (see [\[SWS\\_CANIF\\_00006\]](#page-102-1)) length value to the target upper layer module (see [\[SWS\\_CANIF\\_00135\]](#page-48-1)), if the Data Length Check is not configured (see [CanIfPrivateDataLengthCheck](#page-151-1) and [CanI-](#page-177-2)

Rationale: At transmission side the [L-SDU](#page-12-3) dispatcher has to find out the corresponding Tx confirmation callback service of the target upper layer module. At reception side each [L-SDU](#page-12-3) belongs to one single upper layer module as destination. This relation is assigned statically at configuration time. The task of the [L-SDU](#page-12-3) dispatcher inside of [CanIf](#page-12-1) is to find out the customer for a received [L-SDU](#page-12-3) and to dispatch the indications towards the found upper layer. These transmit confirmation as well as receive indication notification services may exist several times with different names defined in the notified upper layer modules. Those notification services are statically configured,

The polling mode provides handling of transmit, receive and error events occurred in the CAN hardware without the usage of hardware interrupts. Thus the CanIf and the CanDrv provides notification services for detection and execution corresponding hardware events. In polling mode the behavior of these CanIf notification services does not change. By this way upper layer modules are abstracted from the strategy to detect hardware events. If different CanDrvs are in use, the calling frequency has to

These notification services are able to detect new events that occurred in the CAN hardware objects since its last execution. The CanIf's notification services for forwarding of detected events by the CanDrv are the same like for interrupt operation

The user has to consider, that the CanIf has to be able to perform notification services triggered by interrupt on interrupt level as well as to perform invoked notification services on task level. If any access to the CAN controller's mailbox is blocked, subse-

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

quent transmit buffering takes place (refer [section](#page-41-0) [7.11](#page-41-0) ["Transmit buffering"](#page-41-0)).

be harmonized during configuration setup and system integration.

vice of the DET module. c*()*

Length Check is passed. c*()*

[fRxPduDataLengthCheck](#page-177-2)) c*()*

<span id="page-62-1"></span>**7.23 Polling mode**

63 of 212

<span id="page-62-0"></span>**7.22 L-SDU dispatcher to upper layers**

depending on the layers that have to be served.

(see [section](#page-100-0) [8.4](#page-100-0) ["Callback notifications"](#page-100-0)).

The Polling and Interrupt mode can be configured for each underlying CAN controller.

[CanIf](#page-12-1) needs a specific mapping to cover multiple [CanDrv](#page-12-5) to provide a common interface to upper layers. Thus, [CanIf](#page-12-1) must dispatch all actions up-down to the APIs of the corresponding [CanDrv](#page-12-5) and underlying [CAN Controller](#page-12-2)(s). For the way down-up [CanIf](#page-12-1) has to provide adequate callback notifications to differentiate between multiple

Each [CanDrv](#page-12-5) supports a certain number of underlying [CAN Controllers](#page-12-2) and a fixed number of [HTHs](#page-12-17)/[HRHs](#page-12-18). Each [CanDrv](#page-12-5) has an own numbering area, which starts always at zero for [CAN Controllers](#page-12-2) and [HTHs](#page-12-17). [CanIf](#page-12-1) has to derive the corresponding [CanDrv](#page-12-5) from the [L-SDU](#page-12-3) passed in the APIs. The parameters have to be translated

The support for multiple [CanDrvs](#page-12-5) can be enabled and disabled by the configuration

Each [Transmit L-PDU](#page-13-5) enables [CanIf](#page-12-1) to derive the corresponding [CAN Con](#page-12-2)[troller](#page-12-2) and implicitly [CanDrv](#page-12-5) serving the affected [Hardware Unit](#page-12-22). Resolving of these dependencies is possible because of the construction of the *CAN Controller Handle*: it combines *CanDrv Handle* and the corresponding [CAN Controller](#page-12-2) in the

At configuration time a CAN Controller Handle will be mapped to each [CAN Con](#page-12-2)[troller](#page-12-2). The sequence diagram [Figure](#page-64-0) [7.10](#page-64-0) below demonstrates two transmit requests directed to different [CanDrvs](#page-12-5). [CanIf](#page-12-1) needs only to select the corresponding

Note: [Figure](#page-64-0) [7.10](#page-64-0) and the following table serve only as an example. Finally, it is up to

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

the implementation to access the correct APIs of underlying [CanDrvs](#page-12-5).

<span id="page-63-0"></span>**7.24 Multiple CAN Driver support**

accordingly: i.e. L-SDU => HTH/HRH, CanId, Data Length."

<span id="page-63-1"></span>**7.24.1 Transmit requests by using multiple CAN Drivers**

parameter [CanIfPublicMultipleDrvSupport](#page-156-1).

[CanDrv](#page-12-5) in order to call the correct API service.

[CanDrvs](#page-12-5).

[Hardware Unit](#page-12-22).

> Copy L-PDU in CAN Hardware B()

> Copy L-PDU in CAN Hardware B()

«Peripheral» CanController B: CanController

Can

«Peripheral» CanController A: CanController

Copy L-PDU in CAN Hardware A()

Copy L-PDU in CAN Hardware A()

CanIf User Can\_99\_Ext2:

Can\_99\_Ext1: Can

«mod... CanIf

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const Can\_PduType\*)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const Can\_PduType\*)

Can\_Write()

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Can\_Write()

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

alt CAN Controller A/B [CAN Controller A used]

[CAN Controller B used]

<span id="page-64-0"></span>CanIf\_Transmit()

[CanIf\\_Transmit\(PduId\\_1,](#page-77-2)

[PduInfoPtr\\_1\)](#page-77-2)

Can\_Write (Hth, PduInfoPtr)

[PduInfoPtr\\_2\)](#page-77-2)

65 of 212

[CanIf\\_Transmit\(PduId\\_2,](#page-77-2)

**Operations called Description**

CanIf\_Transmit()

The number of the [Hardware Unit](#page-12-22) is relevant for the dispatch as it is used as index for the array with pointer to functions. At first the number of the PDU channel group will be extracted from the PduId\_2. Each PDU channel group refers to a CAN channel and

The *Hardware Unit Number* points on an instance of [CanDrv](#page-12-5) and

thus as well to the *Hardware Unit Number* and to the *CAN*

therefore refers all API services configured for the used [Hardware Unit](#page-12-22)(s). One of these services is the requested

Request for transmission to the corresponding CAN\_Driver serving i.e. [CAN Controller](#page-12-2) #1 within the "B" Hardware Unit.

[Controller](#page-12-2) #1 within Hardware Unit "B" and the transmit

*Controller Number*.

transmit service.

Hardware request All [L-PDU](#page-12-4) data will be set in the Hardware of i.e. [CAN](#page-12-2)

Even if multiple [CanDrvs](#page-12-5) are used in a single ECU Every notification callback service invoked by [CanDrvs](#page-12-5) at the [CanIf](#page-12-1) exists only once. This means, that [CanIf](#page-12-1) has to identify calling [CanDrv](#page-12-5) using the passed parameters. [CanIf](#page-12-1) identifies the calling

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[CanDrv](#page-12-5) from the ControllerId within the Mailbox (Can\_HwType) structure.

request enabled.

<span id="page-65-0"></span>**7.24.2 Notification mechanism using multiple CAN Drivers**

Can\_Write (Hth, PduInfoPtr\_2)

> «Peripheral» CanController

CanIf User «module»

<User\_RxIndication>(PduIdType, const PduInfoType\*)

<User\_RxIndication>()

<User\_RxIndication>()

**Operations called Description**

[CanIf\\_RxIndication\(Mail](#page-102-4)box\_1,

[PduInfoPtr\\_1\)](#page-102-4)

67 of 212

Validation check (SW Filtering, Data Length Check)

<User\_RxIndication>(PduIdType, const PduInfoType\*)

CanIf

Can\_99\_Ext1: Can

CanIf\_RxIndication(const Can\_HwType\*,

Received L-PDU validation check (SW Filtering, Data Length

const PduInfoType\*)

Copy Data()

Check)

Copy Data()

CanIf\_RxIndication()

Copy data()

**Figure 7.11: Receive interrupt with multiple [CanDrvs](#page-12-5) - simplified**

Receive Interrupt [CAN Controller](#page-12-2) 1 signals a successful reception and triggers a

— AUTOSAR CONFIDENTIAL —

received [L-PDU](#page-12-4).

Copy data()

const PduInfoType\*)

Received L-PDU validation check (SW Filtering, Data Length Check)

CanIf\_RxIndication()

*receive interrupt*. The *ISR* of [CanDrv](#page-12-5) A is invoked.

[CanIf\\_RxIndication\(\)](#page-102-4). The pointer Mailbox\_1 identifies the [HRH](#page-12-18) and its corresponding CAN Controller, which contains

The Software Filtering checks, whether the [Received L-PDU](#page-13-1) will be processed on a local ECU. If not, the Received [L-SDU](#page-12-3) is not indicated to upper layers and further processing is suppressed. If the [L-PDU](#page-12-4) is found, the Data Length of the [Received L-PDU](#page-13-1) is compared with the expected, statically configured one for the

Document ID 012: AUTOSAR\_SWS\_CANInterface

The reception is indicated to [CanIf](#page-12-1) by calling of

the received [L-PDU](#page-12-4) specified by PduInfoPtr\_1.

CanIf\_RxIndication(const Can\_HwType\*,

Can\_99\_Ext2: Can

> Receive Interrupt()

> > Receive Interrupt()

Receive Interrupt()

Receive Interrupt()

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter CanRxPduId\_1 specifies the ID of the received [L-SDU](#page-12-3). The second parameter is the reference on PduInfoType which provides access to the buffer containing the

triggers a *receive interrupt*. The *ISR* of [CanDrv](#page-12-5) B is invoked.

[CanIf\\_RxIndication\(\)](#page-102-4). The pointer Mailbox\_2 identifies the [HRH](#page-12-18) and its corresponding CAN Controller, which contains

The Software Filtering checks, whether the [Received L-PDU](#page-13-1) will be processed on a local ECU. If not, the Received [L-SDU](#page-12-3) is not indicated to upper layers and further processing is suppressed. If the [L-PDU](#page-12-4) is found, the Data Length of the [Received L-PDU](#page-13-1) is compared with the expected, statically configured one for the

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter CanRxPduId\_2 specifies the ID of the received [L-SDU](#page-12-3). The second parameter is the reference on PduInfoType which provides access to the buffer containing the

The reception is indicated to [CanIf](#page-12-1) by calling of

the received [L-PDU](#page-12-4) specified by PduInfoPtr\_2.

<User\_RxIndication> (CanRxPduId\_1, CanPduInfoPtr\_1)

[PduInfoPtr\\_2\)](#page-102-4)

Validation check (SW Filtering, Data Length Check)

<User\_RxIndication> (CanRxPduId\_2, CanPduInfoPtr\_2)

<span id="page-67-0"></span>**7.25 Partial Networking**

the *PDU channel modes*. c*()*

[PduPnFilterPdu](#page-169-1)). c*()*

c*()*

68 of 212

[CanIf\\_RxIndication\(Mail](#page-102-4)box\_2,

[L-SDU](#page-12-3).

received [L-PDU](#page-12-4).

<span id="page-67-1"></span>**[SWS\_CANIF\_00747]** d If *Partial Networking* (PN) is enabled (see [CanIfPublicPn-](#page-156-2)[Support](#page-156-2)), [CanIf](#page-12-1) shall support a PnTxFilter per [CAN Controller](#page-12-2) which overlays

<span id="page-67-2"></span>**[SWS\_CANIF\_00748]** d The PnTxFilter of [\[SWS\\_CANIF\\_00747\]](#page-67-1) shall only have an effect and transition its modes (enabled/disabled) if more than zero [Tx L-PDUs](#page-13-5) per [CAN Controller](#page-12-2) are configured as CanIfTxPduPnFilterPdu (see [CanIfTx-](#page-169-1)

**[SWS\_CANIF\_00863]** d PnTxFilter shall be enabled during initialization (ref. to

**[SWS\_CANIF\_00749]** d If [CanIf\\_SetControllerMode\(ControllerId,](#page-74-2) [CAN\\_CS\\_SLEEP\)](#page-74-2) is called the PnTxFilter of the corresponding [CAN Con](#page-12-2)[troller](#page-12-2) shall be enabled (ref. to [\[SWS\\_CANIF\\_00748\]](#page-67-2) and [\[SWS\\_CANIF\\_00747\]](#page-67-1)).

**[SWS\_CANIF\_00750]** d If the PnTxFilter of a [CAN Controller](#page-12-2) is enabled, [CanIf](#page-12-1) shall block all Tx requests to that [CAN Controller](#page-12-2) (return E\_NOT\_OK when [CanIf\\_Transmit\(\)](#page-77-2) is called), except if the requested [Tx L-PDUs](#page-13-5) is one of the configured CanIfTxPduPnFilterPdus of that [CAN Controller](#page-12-2). These CanIfTx-PduPnFilterPdus shall always be passed to the corresponding [CAN Driver](#page-12-5). c*()*

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[L-SDU](#page-12-3).

[\[SWS\\_CANIF\\_00747\]](#page-67-1) and [\[SWS\\_CANIF\\_00748\]](#page-67-2)). c*()*

Receive Interrupt The [CAN Controller](#page-12-2) 2 signals a successful reception and

**[SWS\_CANIF\_00751]** d If [CanIf\\_TxConfirmation\(\)](#page-101-3) is called, the corresponding PnTxFilter shall be disabled (ref. to [\[SWS\\_CANIF\\_00747\]](#page-67-1) and

**[SWS\_CANIF\_00896]** d If [CanIf\\_RxIndication\(\)](#page-102-4) is called and PnTxFilter is enabled, the corresponding PnTxFilter shall be disabled (ref. to [\[SWS\\_CANIF\\_00747\]](#page-67-1)

**[SWS\_CANIF\_00752]** d If the PnTxFilter of a [CAN Controller](#page-12-2) is disabled, [CanIf](#page-12-1) shall behave as requested via [CanIf\\_SetPduMode\(\)](#page-82-2) (see [\[SWS\\_CANIF\\_00008\]](#page-82-3)). c

**[SWS\_CANIF\_00878]** d If [CanIf\\_SetPduMode\(ControllerId,](#page-82-2) [CANIF\\_TX\\_OFFLINE\)](#page-82-2) is called and Partial Networking is enabled (ref. to [Can-](#page-156-2)[IfPublicPnSupport](#page-156-2)) the PnTxFilter of the corresponding [CAN Controller](#page-12-2)

For performance reasons some [CAN Controllers](#page-12-2) allow to use a Flexible Data-Rate feature called [CAN FD](#page-12-23) (see [\[12,](#page-14-13) ISO 11898-1:2015]). Besides, the higher baud rate for the payload [CAN FD](#page-12-23) also supports an extended payload which allows the transmission of up to 64 bytes. If these features are available depends on the general [CAN FD](#page-12-23) support by the [CAN Controller](#page-12-2) and if the [CAN Controller](#page-12-2) is in [CAN FD](#page-12-23) mode

If an [L-SDU](#page-12-3) shall be sent as [CAN FD](#page-12-23) or conventional CAN 2.0 frame depends on the configured [CanIfTxPduCanIdType](#page-168-1). [CanIf](#page-12-1) indicates this to [CanDrv](#page-12-5) utilizing the second most significant bit of PduInfo->id (Can\_IdType) passed while calling

Note: If [CanDrv](#page-12-5) is not in [CAN FD](#page-12-23) mode (no CanControllerFdBaudrateConfig, the [L-PDU](#page-12-4) will be sent as conventional CAN 2.0 frame as long as the SduLength <=

Note: The arbitration phase of conventional CAN 2.0 frames and [CAN FD](#page-12-23) frames does not differ if the same [CanId](#page-12-19) is used. Therefore, even when using [CAN FD](#page-12-23) frames each

Which kind of frame was received by [CanDrv](#page-12-5) is also indicated utilizing the second most significant bit of the Can\_IdType passed with [CanIf\\_RxIndication\(\)](#page-102-4) (Mailbox- >CanId). Based on this information [CanIf](#page-12-1) decides how to map to the configured

Note: If upper layers don't care if a message was received by conventional CAN 2.0 frame or [CAN FD](#page-12-23) frame, it is possible to use only one [CanIfRxPduCfg](#page-175-1) for both types (see [CanIfRxPduCanIdType](#page-176-1)). This might allow local optimization. However, from a

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[L-SDU](#page-12-3) (CanIfRxPduCfg) as described in [\[SWS\\_CANIF\\_00877\]](#page-37-1).

shall be enabled (ref. to [\[SWS\\_CANIF\\_00748\]](#page-67-2) and [\[SWS\\_CANIF\\_00747\]](#page-67-1)). c*()*

[\[SWS\\_CANIF\\_00748\]](#page-67-2)). c*()*

*()*

and [\[SWS\\_CANIF\\_00748\]](#page-67-2)). c*()*

<span id="page-68-0"></span>**7.26 CAN FD Support**

Can\_Write().

8 bytes.

69 of 212

(valid CanControllerFdBaudrateConfig).

[CanId](#page-12-19) must not be used more than once.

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

<span id="page-69-0"></span>**7.27 Error classification**

<span id="page-69-1"></span>**7.27.1 Development Errors**

*DET*, if configured.

API service called with

API service used without module initialization

CAN Interface initialisation

<span id="page-69-2"></span>**7.27.2 Runtime Errors**

Transmit requested on offline PDU channel

Message length was exceeding the maximum

invalid pointer

failed

length

<span id="page-70-0"></span>**7.27.3 Transient Faults**

There are no transient faults.

<span id="page-70-1"></span>**7.27.4 Production Errors**

<span id="page-70-3"></span>**7.28 Error detection**

<span id="page-70-4"></span>**7.29 Error notification**

events) occurs. Any status has not to be reported. c*()*

above can be extended with incremented enumerations. c*()*

[CanIf\\_Init\(\)](#page-73-3). c*()*

71 of 212

There are no production errors.

<span id="page-70-2"></span>**7.27.5 Extended Production Errors**

There are no extended production errors.

**[SWS\_CANIF\_00661]** d All CanIf API services other than [CanIf\\_Init\(\)](#page-73-3) and [CanIf\\_GetVersionInfo\(\)](#page-84-5) shall not execute their normal operation and return E\_NOT\_OK unless the [CanIf](#page-12-1) has been initialized with a preceding call of

**[SWS\_CANIF\_00223]** d For all defined production errors it is only required to report the event, when an error or diagnostic relevant event (e.g. state changes, no L-PDU

**[SWS\_CANIF\_00119]** d Additional errors that are detected because of specific implementation and/or specific hardware properties shall be added in the [CanIf](#page-12-1) specific implementation specification. For doing that, the classification and enumeration listed

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

> The contents of the initialization data structure are CAN interface specific

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-71-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed.

Can\_GeneralTypes.h CanTrcv\_TrcvWakeupModeType Can\_GeneralTypes.h CanTrcv\_TrcvWakeupReasonType

Can\_GeneralTypes.h Can\_ControllerStateType Can\_GeneralTypes.h Can\_ErrorStateType Can\_GeneralTypes.h Can\_HwHandleType Can\_GeneralTypes.h Can\_HwType Can\_GeneralTypes.h Can\_IdType Can\_GeneralTypes.h Can\_PduType

ComStackTypes.h IcomSwitch\_ErrorType

StandardTypes.h Std\_VersionInfoType

**Table 8.1: CanIf\_ImportedTypes**

specific

interface for all underlying CAN drivers. At initialization the CanIf gets a pointer to a structure of this type to get access to its configuration data, which

**Table 8.2: CanIf\_ConfigType**

— AUTOSAR CONFIDENTIAL —

*Description:* This type defines a data structure for the post build parameters of the CAN

ComStackTypes.h PduIdType ComStackTypes.h PduInfoType

EcuM EcuM.h EcuM\_WakeupSourceType

*Module Header File Imported Type*

ComStack\_Types ComStackTypes.h IcomConfigIdType

Std\_Types StandardTypes.h Std\_ReturnType

c*[\(SRS\\_BSW\\_00348,](#page-24-0) [SRS\\_BSW\\_00353,](#page-24-1) [SRS\\_BSW\\_00361\)](#page-24-2)*

*Element:* implementation

is necessary for initialization.

Can\_GeneralTypes Can\_GeneralTypes.h CanTrcv\_TrcvModeType

<span id="page-71-1"></span>**8.1 Imported types**

<span id="page-71-4"></span>**[SWS\_CANIF\_00142]** d

<span id="page-71-2"></span>**8.2 Type definitions**

<span id="page-71-3"></span>**8.2.1 CanIf\_ConfigType**

*Name:* CanIf\_ConfigType

CanIf.h

**[SWS\_CANIF\_00144]** d

*Type:* Structure

*Available via:*

the corresponding channel are disabled => no communication

channel is disabled. The receive

channel is in offline active mode (see SWS\_CANIF\_00072). The

CanIfTxOfflineActiveSupport =

was successfully transmitted or

received.

<span id="page-72-2"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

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

**[SWS\_CANIF\_00523]** d The initialization data structure for a specific CanIf\_ConfigType shall include the definition of [CanIf](#page-12-1) public parameters

Note: The definition of [CanIf](#page-12-1) public parameters and the definition for each [L-PDU](#page-12-4)/[L-](#page-12-3)

*Range:* CANIF\_OFFLINE 0x00 = 0 Transmit and receive path of

*Description:* The PduMode of a channel defines its transmit or receive activity.

be controlled separately or together by upper layers.

and the definition for each [L-PDU](#page-12-4)/[L-SDU](#page-12-3). c*()*

[SDU](#page-12-3) are specified in [chapter](#page-148-0) [10.](#page-148-0)

<span id="page-72-0"></span>**8.2.2 CanIf\_PduModeType**

*Type:* Enumeration

*Name:* CanIf\_PduModeType

CanIf.h

<span id="page-72-1"></span>**8.2.3 CanIf\_NotifStatusType**

*Name:* CanIf\_NotifStatusType

**[SWS\_CANIF\_00201]** d

*Type:* Enumeration

**[SWS\_CANIF\_00137]** d

*Available via:*

c*()*

73 of 212

c*()*

occurred for the requested L-PDU.

CANIF\_NO\_NOTIFICATION 0x00 No transmit or receive event

**Table 8.4: CanIf\_NotifStatusType**

<span id="page-73-3"></span>const CanIf\_ConfigType\* ConfigPtr

**Parameters (in):** ConfigPtr Pointer to configuration parameter set, used e.g. for

*Description:* This service Initializes internal and external interfaces of the CAN Inter-

**Table 8.5: CanIf\_Init**

c*[\(SRS\\_BSW\\_00405,](#page-24-3) [SRS\\_BSW\\_00101,](#page-22-2) [SRS\\_BSW\\_00358,](#page-24-4) [SRS\\_BSW\\_00414,](#page-24-5)*

**[SWS\_CANIF\_00085]** d The service [CanIf\\_Init\(\)](#page-73-3) shall initialize the global vari-

<span id="page-73-7"></span>— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

Note: All underlying CAN controllers and transceivers still remain not operational.

face for the further processing.

<span id="page-73-6"></span>Note: The service [CanIf\\_Init\(\)](#page-73-3) is called only by the [EcuM](#page-12-10).

ables and data structures of the [CanIf](#page-12-1) including flags and buffers. c*()*

post build parameters

*Description:* Return value of CAN L-PDU notification status.

CanIf.h

<span id="page-73-0"></span>**8.3 Function definitions**

<span id="page-73-1"></span>**8.3.1 CanIf\_Init**

<span id="page-73-4"></span>**[SWS\_CANIF\_00001]** d

*Service name:* CanIf\_Init

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x01

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

*Available via:* CanIf.h

<span id="page-73-2"></span>**8.3.2 CanIf\_DeInit**

74 of 212

<span id="page-73-5"></span>**[SWS\_CANIF\_91002]** d

*Service name:* CanIf\_DeInit

*[SRS\\_Can\\_01021,](#page-25-7) [SRS\\_Can\\_01022\)](#page-25-8)*

*Syntax:* void CanIf\_Init(

)

*Available via:*

c*()*

*Syntax:* void CanIf\_DeInit( void )

*Description:* De-initializes the CanIf module.

c*[\(SRS\\_Can\\_01168,](#page-26-6) [SRS\\_BSW\\_00336\)](#page-23-1)*

<span id="page-74-0"></span>**8.3.3 CanIf\_SetControllerMode**

*Service name:* CanIf\_SetControllerMode

)

*Reentrancy:* Reentrant (Not for the same controller)

the CAN controller mode.

<span id="page-74-1"></span>**[SWS\_CANIF\_00003]** d

*Service ID[hex]:* 0x03

**Parameters (inout):** None **Parameters (out):** None

*Available via:* CanIf.h

c*[\(SRS\\_Can\\_01027\)](#page-25-9)*

75 of 212

*Sync/Async:* Asynchronous

**Table 8.6: CanIf\_DeInit**

Note: General behavior and constraints on de-initialization functions are specified by *[SWS\_BSW\_00152]*, *[SWS\_BSW\_00072]*, *[SWS\_BSW\_00232]*, *[SWS\_BSW\_00233]*.

Caveat: Caller of the [CanIf\\_DeInit\(\)](#page-73-7) function has to be sure there are no on-going

Can\_ControllerStateType ControllerMode

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

tion. ControllerMode Requested mode transition

**Return value:** Std\_ReturnType E\_OK: Controller mode request has been accepted

*Description:* This service calls the corresponding CAN Driver service for changing of

**Table 8.7: CanIf\_SetControllerMode**

— AUTOSAR CONFIDENTIAL —

accepted

<span id="page-74-2"></span>CAN controller, which is requested for mode transi-

E\_NOT\_OK: Controller mode request has not been

Document ID 012: AUTOSAR\_SWS\_CANInterface

transmissions/receptions, nor any pending transmission confirmations.

*Syntax:* Std\_ReturnType CanIf\_SetControllerMode( uint8 ControllerId,

*Service ID[hex]:* 0x02

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

*Available via:* CanIf.h

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Note: The service [CanIf\\_SetControllerMode\(\)](#page-74-2) initiates a transition to the requested CAN controller mode ControllerMode of the CAN controller which is as-

**[SWS\_CANIF\_00308]** d The service [CanIf\\_SetControllerMode\(\)](#page-74-2) shall call Can\_SetControllerMode(Controller, Transition) for the requested CAN

<span id="page-75-1"></span>**[SWS\_CANIF\_00311]** d If parameter ControllerId of [CanIf\\_SetControllerMode\(\)](#page-74-2) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET module, when [CanIf\\_SetControllerMode\(\)](#page-74-2) is called. c

<span id="page-75-2"></span>**[SWS\_CANIF\_00774]** d If parameter ControllerMode of [CanIf\\_SetControllerMode\(\)](#page-74-2) has an invalid value (not CAN\_CS\_STARTED, CAN\_CS\_SLEEP or CAN\_CS\_STOPPED), the CanIfshall report development error code CANIF\_E\_PARAM\_CTRLMODE to the Det\_ReportError service of the DET

Note: The ID of the CAN controller is published inside the configuration description of

Can\_ControllerStateType\* ControllerModePtr

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

**Parameters (out):** ControllerModePtr Pointer to a memory location, where the current

**Return value:** Std\_ReturnType E\_OK: Controller mode request has been accepted.

*Description:* This service calls the corresponding CAN Driver service for obtaining the

**Table 8.8: CanIf\_GetControllerMode**

— AUTOSAR CONFIDENTIAL —

current status of the CAN controller.

accepted.

ation mode.

<span id="page-75-4"></span>CAN controller, which is requested for current oper-

E\_NOT\_OK: Controller mode request has not been

Document ID 012: AUTOSAR\_SWS\_CANInterface

mode of the CAN controller will be stored.

module, when [CanIf\\_SetControllerMode\(\)](#page-74-2) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

signed by parameter ControllerId.

<span id="page-75-0"></span>**8.3.4 CanIf\_GetControllerMode**

*Service name:* CanIf\_GetControllerMode

)

*Syntax:* Std\_ReturnType CanIf\_GetControllerMode( uint8 ControllerId,

<span id="page-75-3"></span>**[SWS\_CANIF\_00229]** d

*Service ID[hex]:* 0x04

**Parameters (inout):** None

*Available via:* CanIf.h

76 of 212

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

controller. c*()*

the CanIf.

*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-76-1"></span>**[SWS\_CANIF\_00313]** d If parameter ControllerId of [CanIf\\_GetControllerMode\(\)](#page-75-4) has an invalid, the CanIf shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerMode\(\)](#page-75-4) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-76-2"></span>**[SWS\_CANIF\_00656]** d If parameter ControllerModePtr of [CanIf\\_GetControllerMode\(\)](#page-75-4) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of

Note: The ID of the CAN controller module is published inside the configuration de-

the DET, when [CanIf\\_GetControllerMode\(\)](#page-75-4) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

*Syntax:* Std\_ReturnType CanIf\_GetControllerErrorState(

Can\_ErrorStateType\* ErrorStatePtr

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

**Parameters (out):** ErrorStatePtr Pointer to a memory location, where the error state

cepted. *Description:* This service calls the corresponding CAN Driver service for obtaining the

**Table 8.9: CanIf\_GetControllerErrorState**

<span id="page-76-3"></span>**[SWS\_CANIF\_00898]** d If parameter ControllerId of [CanIf\\_GetControllerErrorState\(\)](#page-76-6) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when

— AUTOSAR CONFIDENTIAL —

**Return value:** Std\_ReturnType E\_OK: Error state request has been accepted.

error state of the CAN controller.

<span id="page-76-4"></span>[CanIf\\_GetControllerErrorState\(\)](#page-76-6) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-76-6"></span>CAN controller, which is requested for ErrorState.

E\_NOT\_OK: Error state request has not been ac-

Document ID 012: AUTOSAR\_SWS\_CANInterface

of the CAN controller will be stored.

uint8 ControllerId,

*Reentrancy:* Non Reentrant for the same ControllerId

c*[\(SRS\\_Can\\_01028\)](#page-25-10)*

scription of the CanIf.

<span id="page-76-5"></span>**[SWS\_CANIF\_91001]** d

*Service ID[hex]:* 0x4b

**Parameters (inout):** None

*Available via:* CanIf.h

c*[\(SRS\\_Can\\_01169\)](#page-26-7)*

77 of 212

*Sync/Async:* Synchronous

<span id="page-76-0"></span>**8.3.5 CanIf\_GetControllerErrorState**

*Service name:* CanIf\_GetControllerErrorState

)

**[SWS\_CANIF\_00899]** d If parameter ErrorStatePtr of [CanIf\\_GetControllerErrorState\(\)](#page-76-6) is a null pointer, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerErrorState\(\)](#page-76-6) is called. c

*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-77-0"></span>**8.3.6 CanIf\_Transmit**

<span id="page-77-1"></span>**[SWS\_CANIF\_00005]** d

*Service ID[hex]:* 0x49

**Parameters (inout):** None **Parameters (out):** None

*Available via:* CanIf.h

c*[\(SRS\\_Can\\_01008\)](#page-25-11)*

or offline active. c*()*

structure where:

78 of 212

<span id="page-77-4"></span>PduId.

*Service name:* CanIf\_Transmit

*Sync/Async:* Synchronous

)

*Description:* Requests transmission of a PDU.

[CanIf\\_TxConfirmation\(\)](#page-101-3) call

reduced according to [\[SWS\\_CANIF\\_00894\]](#page-79-3)

*Syntax:* Std\_ReturnType CanIf\_Transmit( PduIdType TxPduId,

<span id="page-77-2"></span>const PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. **Parameters (in):** TxPduId Identifier of the PDU to be transmitted

**Return value:** Std\_ReturnType E\_OK: Transmit request has been accepted.

PduInfoPtr Length of and pointer to the PDU data and pointer

E\_NOT\_OK: Transmit request has not been ac-

Document ID 012: AUTOSAR\_SWS\_CANInterface

to MetaData.

cepted.

**Table 8.10: CanIf\_Transmit**

Note: The corresponding [CAN Controller](#page-12-2) and [HTH](#page-12-17) have to be resolved by the Tx-

**[SWS\_CANIF\_00317]** d The service [CanIf\\_Transmit\(\)](#page-77-2) shall not accept a transmit request, if the controller mode referenced by ControllerId is different to CAN\_CS\_STARTED and the channel mode at least for the transmit path is not online

<span id="page-77-3"></span>**[SWS\_CANIF\_00318]** d [CanIf\\_Transmit\(\)](#page-77-2) shall call Can\_Write() with the hardware transmit handle corresponding to the provided TxPduId and a Can\_PduType

• swPduHandle is set to the CanTxPduId used in the corresponding

• length is set to the value provided as PduInfoPtr->SduLength, possibly

— AUTOSAR CONFIDENTIAL —

• id is set to the CAN ID associated with the TxPduId

<span id="page-78-2"></span>dle and Data Length (see [\[1,](#page-14-2) Specification of CAN Driver]).

CanIfTxPduTriggerTransmit = TRUE. c*()*

to repeat the transmit request.

is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

79 of 212

service [CanIf\\_Transmit\(\)](#page-77-2) shall return E\_OK. c*()*

[CanIdType](#page-168-1), refer to [CanIfTxPduCanIdType](#page-168-1). c*[\(SRS\\_Can\\_01141\)](#page-26-2)*

c*()*

• sdu is set to the pointer provided as PduInfoPtr->SduDataPtr

Note: PduInfoPtr is a pointer to a [L-SDU](#page-12-3) user memory, *CAN Identifier*, [L-SDU](#page-12-3) han-

**[SWS\_CANIF\_00243]** d [CanIf](#page-12-1) shall set the two most significant bits ('IDentifier Extension flag' (see [\[12,](#page-14-13) ISO11898 (CAN)]) and 'CAN FD flag') of the *CanId* (PduInfoPtr- >id) before [CanIf](#page-12-1) passes the predefined *CanId* to [CanDrv](#page-12-5) at call of Can\_Write() (see [\[1,](#page-14-2) Specification of CAN Driver], definition of Can\_IdType [SWS\_Can\_00416]). The *CanId* format type of each [CAN L-PDU](#page-12-4) can be configured by [CanIfTxPdu-](#page-168-1)

**[SWS\_CANIF\_00882]** d [CanIf\\_Transmit\(\)](#page-77-2) shall accept a NULL pointer as PduInfoPtr->SduDataPtr, if the PDU is configured for triggered transmission:

**[SWS\_CANIF\_00162]** d If the call of Can\_Write() returns E\_OK the transmit request

Note: If the call of Can\_Write() returns E\_NOT\_OK, then the transmit request service [CanIf\\_Transmit\(\)](#page-77-2) shall return E\_NOT\_OK. If the transmit request service [CanIf\\_Transmit\(\)](#page-77-2) returns E\_NOT\_OK, then the upper layer module is responsible

<span id="page-78-0"></span>**[SWS\_CANIF\_00319]** d If parameter TxPduId of [CanIf\\_Transmit\(\)](#page-77-2) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_TXPDUID to the Det\_ReportError service of the DET, when [CanIf\\_Transmit\(\)](#page-77-2) is called.

<span id="page-78-1"></span>**[SWS\_CANIF\_00320]** d If parameter PduInfoPtr of [CanIf\\_Transmit\(\)](#page-77-2) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when [CanIf\\_Transmit\(\)](#page-77-2)

<span id="page-78-3"></span>**[SWS\_CANIF\_00893]** d When [CanIf\\_Transmit\(\)](#page-77-2) is called with PduInfoPtr- >SduLength exceeding the maximum length of the PDU referenced by TxPduId:

[CanIf](#page-12-1) shall report runtime error code CANIF\_E\_DATA\_LENGTH\_MISMATCH to the

Note: Besides static configured transmissions there are dynamic transmissions, too. Therefore, the valid data length is always passed by PduInfoPtr->SduLength. Furthermore, even the frame type might change via [CanIf\\_SetDynamicTxId\(\)](#page-84-3).

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

• SduLength > 8 if the Can\_IdType indicates a classic CAN frame

• SduLength > 64 if the Can\_IdType indicates a CAN FD frame

Det\_ReportRuntimeError() service of the *DET*. c*()*

[\[SWS\\_CANIF\\_00893\]](#page-78-3) ensures that not matching transmit requests can be detected

**[SWS\_CANIF\_00894]** d When [CanIf\\_Transmit\(\)](#page-77-2) is called with PduInfoPtr- >SduLength exceeding the maximum length of the PDU referenced by TxPduId and CanIfTxPduTruncation is enabled, [CanIf](#page-12-1) shall transmit as much data as possible

**[SWS\_CANIF\_00900]** d When [CanIf\\_Transmit\(\)](#page-77-2) is called with PduInfoPtr- >SduLength exceeding the maximum length of the PDU referenced by TxPduId and CanIfTxPduTruncation is disabled, [CanIf](#page-12-1) shall report the runtime error CANIF\_E\_TXPDU\_LENGTH\_EXCEEDED and return E\_NOT\_OK without further actions.

Note: During the call of [CanIf\\_Transmit\(\)](#page-77-2) the buffer of PduInfoPtr is controlled by [CanIf](#page-12-1) and this buffer should not be accessed for read/write from another call con-

**Parameters (in):** CanIfRxSduId Receive L-SDU handle specifying the correspond-

device.

**Parameters (out):** CanIfRxInfoPtr Contains the length (SduLength) of the received

**Return value:** Std\_ReturnType E\_OK: Request for L-SDU data has been accepted

**Table 8.11: CanIf\_ReadRxPduData**

— AUTOSAR CONFIDENTIAL —

*Description:* This service provides the Data Length and the received data of the requested CanIfRxSduId to the calling upper layer.

<span id="page-79-2"></span>ing CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller

PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this PDU.

Document ID 012: AUTOSAR\_SWS\_CANInterface

E\_NOT\_OK: No valid data has been received

text. After return of this call the ownership changes to the upper layer.

*Syntax:* Std\_ReturnType CanIf\_ReadRxPduData( PduIdType CanIfRxSduId, PduInfoType\* CanIfRxInfoPtr

<span id="page-79-3"></span>via DET.

c*()*

and discard the rest. c*()*

<span id="page-79-0"></span>**8.3.7 CanIf\_ReadRxPduData**

*Service name:* CanIf\_ReadRxPduData

)

<span id="page-79-1"></span>**[SWS\_CANIF\_00194]** d

*Service ID[hex]:* 0x06

**Parameters (inout):** None

*Available via:* CanIf.h

80 of 212

c*[\(SRS\\_Can\\_01125,](#page-25-12) [SRS\\_Can\\_01129\)](#page-25-13)*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**[SWS\_CANIF\_00324]** d The function [CanIf\\_ReadRxPduData\(\)](#page-79-2) shall not accept a request and return E\_NOT\_OK, if the corresponding controller mode refrenced by ControllerId is different to CAN\_CS\_STARTED and the channel mode is in the receive

<span id="page-80-1"></span>**[SWS\_CANIF\_00325]** d If parameter CanIfRxSduId of [CanIf\\_ReadRxPduData\(\)](#page-79-2) has an invalid value, e.g. not configured to be stored within [CanIf](#page-12-1) via [CanIfRxPduReadData](#page-178-0), [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_RXPDUID to the Det\_ReportError service of the DET,

<span id="page-80-2"></span>**[SWS\_CANIF\_00326]** d If parameter CanIfRxInfoPtr of [CanIf\\_ReadRxPduData\(\)](#page-79-2) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when [CanIf\\_ReadRxPduData\(\)](#page-79-2) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

**[SWS\_CANIF\_00329]** d [CanIf\\_ReadRxPduData\(\)](#page-79-2) shall not be used for CanIfRxS-

Note: During the call of [CanIf\\_ReadRxPduData\(\)](#page-79-2) the buffer of CanIfRxInfoPtr is controlled by [CanIf](#page-12-1) and this buffer should not be accessed for read/write from another

**[SWS\_CANIF\_00330]** d Configuration of [CanIf\\_ReadRxPduData\(\)](#page-79-2): This API can be enabled or disabled at pre-compile time configuration by the configuration parameter

> <span id="page-80-4"></span>This handle specifies the corresponding CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller device.

> Current confirmation status of the corresponding

Document ID 012: AUTOSAR\_SWS\_CANInterface

CAN Tx L-PDU.

not) of a specific static or dynamic CAN Tx L-PDU, requested by the

*Description:* This service returns the confirmation status (confirmation occurred or

— AUTOSAR CONFIDENTIAL —

duId, which are defined to receive multiple CAN-Ids (range reception). c*()*

call context. After return of this call the ownership changes to the upper layer.

*Syntax:* CanIf\_NotifStatusType CanIf\_ReadTxNotifStatus(

PduIdType CanIfTxSduId

**Parameters (in):** CanIfTxSduId L-SDU handle to be transmitted.

[CanIfPublicReadRxPduDataApi](#page-156-0). c*()*

*Service name:* CanIf\_ReadTxNotifStatus

)

<span id="page-80-0"></span>**8.3.8 CanIf\_ReadTxNotifStatus**

<span id="page-80-3"></span>**[SWS\_CANIF\_00202]** d

*Service ID[hex]:* 0x07

**Parameters (inout):** None **Parameters (out):** None

*Available via:* CanIf.h

81 of 212

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Return value:** [CanIf\\_NotifStatus](#page-72-2)

[Type](#page-72-2)

CanIfTxSduId.

when [CanIf\\_ReadRxPduData\(\)](#page-79-2) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

path online. c*()*

**Table 8.12: CanIf\_ReadTxNotifStatus**

Note: This function notifies the upper layer about any transmit confirmation event to

**[SWS\_CANIF\_00393]** d If configuration parameters [CanIfPublicReadTxPduNoti](#page-157-0)[fyStatusApi](#page-157-0) and [CanIfTxPduReadNotifyStatus](#page-169-0) for the transmitted [L-SDU](#page-12-3) are set to TRUE, and if [CanIf\\_ReadTxNotifStatus\(\)](#page-80-4) is called, the [CanIf](#page-12-1) shall reset

<span id="page-81-1"></span>**[SWS\_CANIF\_00331]** d If parameter CanIfTxSduId of [CanIf\\_ReadTxNotifStatus\(\)](#page-80-4) is out of range or if no status information was configured for this CAN Tx [L-SDU](#page-12-3), [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_TXPDUID to the Det\_ReportError service of the DET

**[SWS\_CANIF\_00335]** d Configuration of CanIf\_ReadTxNotifyStatus(): This API can be enabled or disabled at pre-compile time configuration globally by the parameter

when [CanIf\\_ReadTxNotifStatus\(\)](#page-80-4) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

*Syntax:* CanIf\_NotifStatusType CanIf\_ReadRxNotifStatus(

**Parameters (in):** CanIfRxSduId Receive L-SDU handle specifying the correspond-

device.

Rx L-PDU.

specific CAN Rx L-PDU, requested by the CanIfRxSduId.

**Table 8.13: CanIf\_ReadRxNotifStatus**

— AUTOSAR CONFIDENTIAL —

*Description:* This service returns the indication status (indication occurred or not) of a

<span id="page-81-3"></span>ing CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller

Current indication status of the corresponding CAN

Document ID 012: AUTOSAR\_SWS\_CANInterface

PduIdType CanIfRxSduId

c*[\(SRS\\_Can\\_01130\)](#page-25-14)*

<span id="page-81-4"></span>the corresponding requested [L-SDU](#page-12-3).

the notification status for the transmitted [L-SDU](#page-12-3). c*()*

[CanIfPublicReadTxPduNotifyStatusApi](#page-157-0). c*()*

<span id="page-81-0"></span>**8.3.9 CanIf\_ReadRxNotifStatus**

*Service name:* CanIf\_ReadRxNotifStatus

)

<span id="page-81-2"></span>**[SWS\_CANIF\_00230]** d

*Service ID[hex]:* 0x08

**Parameters (inout):** None **Parameters (out):** None

*Available via:* CanIf.h

82 of 212

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Return value:** [CanIf\\_NotifStatus](#page-72-2)

c*[\(SRS\\_Can\\_01130,](#page-25-14) [SRS\\_Can\\_01131\)](#page-25-15)*

[Type](#page-72-2)

Note: This function notifies the upper layer about any receive indication event to the

<span id="page-82-4"></span>**[SWS\_CANIF\_00394]** d If configuration parameters [CanIfPublicReadRxPduNo](#page-157-1)[tifyStatusApi](#page-157-1) and [CanIfRxPduReadNotifyStatus](#page-178-1) are set to TRUE, and if [CanIf\\_ReadRxNotifStatus\(\)](#page-81-3) is called, then [CanIf](#page-12-1) shall reset the notification sta-

<span id="page-82-1"></span>**[SWS\_CANIF\_00336]** d If parameter CanIfRxSduId of [CanIf\\_ReadRxNotifStatus\(\)](#page-81-3) is out of range or if status for CanRxPduId was requested whereas [CanIfRxPduReadData](#page-178-0) is disabled or if no status information was configured for this CAN Rx [L-SDU](#page-12-3), [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_RXPDUID to the Det\_ReportError service of the DET,

Note: The function [CanIf\\_ReadRxNotifStatus\(\)](#page-81-3) must not be used for CanI-

**[SWS\_CANIF\_00340]** d Configuration of [CanIf\\_ReadRxNotifStatus\(\)](#page-81-3): This API can be enabled or disabled at pre-compile time configuration globally by the parameter

when [CanIf\\_ReadRxNotifStatus\(\)](#page-81-3) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

[CanIfPublicReadRxPduNotifyStatusApi](#page-157-1). c*()*

*Syntax:* Std\_ReturnType CanIf\_SetPduMode( uint8 ControllerId,

logical PDU channel.

fRxSduIds, which are defined to receive multiple CAN-Ids (range reception).

<span id="page-82-2"></span>CanIf\_PduModeType PduModeRequest

**Parameters (in):** ControllerId All PDUs of the own ECU connected to the corre-

PduModeRequest Requested PDU mode change

**Return value:** Std\_ReturnType E\_OK: Request for mode transition has been accepted.

*Description:* This service sets the requested mode at the L-PDUs of a predefined

**Table 8.14: CanIf\_SetPduMode**

— AUTOSAR CONFIDENTIAL —

been accepted.

sponding CanIf ControllerId, which is assigned to a

E\_NOT\_OK: Request for mode transition has not

Document ID 012: AUTOSAR\_SWS\_CANInterface

physical CAN controller are addressed.

corresponding requested [L-SDU](#page-12-3).

tus for the received [L-SDU](#page-12-3). c*()*

<span id="page-82-0"></span>**8.3.10 CanIf\_SetPduMode**

*Service name:* CanIf\_SetPduMode

)

<span id="page-82-3"></span>**[SWS\_CANIF\_00008]** d

*Service ID[hex]:* 0x09

**Parameters (inout):** None **Parameters (out):** None

*Available via:* CanIf.h

c*()*

83 of 212

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Note: The channel parameter denoting the predefined logical PDU channel can be

<span id="page-83-1"></span>**[SWS\_CANIF\_00341]** d If [CanIf\\_SetPduMode\(\)](#page-82-2) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the

<span id="page-83-4"></span>**[SWS\_CANIF\_00860]** d If [CanIf\\_SetPduMode\(\)](#page-82-2) is called with invalid PduModeRequest, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_PDU\_MODE

<span id="page-83-6"></span>**[SWS\_CANIF\_00874]** d The service [CanIf\\_SetPduMode\(\)](#page-82-2) shall not accept any request and shall return E\_NOT\_OK, if the controller mode referenced by ControllerId

to the Det\_ReportError service of the *DET* module. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

derived from parameter ControllerId of function [CanIf\\_SetPduMode\(\)](#page-82-2).

DET module. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

is not in state CAN\_CS\_STARTED. c*()*

*Service name:* CanIf\_GetPduMode

)

*Syntax:* Std\_ReturnType CanIf\_GetPduMode( uint8 ControllerId,

*Reentrancy:* Reentrant (Not for the same channel)

<span id="page-83-5"></span>CanIf\_PduModeType\* PduModePtr

**Parameters (in):** ControllerId All PDUs of the own ECU connected to the corre-

**Parameters (out):** PduModePtr Pointer to a memory location, where the current

cepted

**Table 8.15: CanIf\_GetPduMode**

<span id="page-83-2"></span>**[SWS\_CANIF\_00346]** d If [CanIf\\_GetPduMode\(\)](#page-83-5) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the

— AUTOSAR CONFIDENTIAL —

**Return value:** Std\_ReturnType E\_OK: PDU mode request has been accepted

*Description:* This service reports the current mode of a requested PDU channel.

sponding CanIf ControllerId, which is assigned to a

mode of the logical PDU channel will be stored.

E\_NOT\_OK: PDU mode request has not been ac-

Document ID 012: AUTOSAR\_SWS\_CANInterface

physical CAN controller are addressed.

<span id="page-83-0"></span>**8.3.11 CanIf\_GetPduMode**

**[SWS\_CANIF\_00009]** d

*Service ID[hex]:* 0x0a

**Parameters (inout):** None

*Available via:* CanIf.h

<span id="page-83-3"></span>DET module. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

c*()*

84 of 212

*Sync/Async:* Synchronous

**[SWS\_CANIF\_00657]** d If [CanIf\\_GetPduMode\(\)](#page-83-5) is called with invalid PduModePtr, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the

Det\_ReportError service of the DET module. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-84-5"></span>Std\_VersionInfoType\* VersionInfo

**Parameters (out):** VersionInfo Pointer to where to store the version information of

*Description:* This service returns the version information of the called CAN Interface

**Table 8.16: CanIf\_GetVersionInfo**

this module.

<span id="page-84-0"></span>**8.3.12 CanIf\_GetVersionInfo**

*Service name:* CanIf\_GetVersionInfo

)

*Syntax:* void CanIf\_GetVersionInfo(

module.

c*[\(SRS\\_BSW\\_00407,](#page-24-6) [SRS\\_BSW\\_00411\)](#page-24-7)*

*Service name:* CanIf\_SetDynamicTxId

)

*Syntax:* void CanIf\_SetDynamicTxId(

<span id="page-84-3"></span>PduIdType CanIfTxSduId,

**Parameters (in):** CanIfTxSduId L-SDU handle to be transmitted.

This handle specifies the corresponding CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller device.

shall be transmitted as FD or conventional CAN

Document ID 012: AUTOSAR\_SWS\_CANInterface

CanId Standard/Extended CAN ID of CAN L-SDU that

frame.

— AUTOSAR CONFIDENTIAL —

Can\_IdType CanId

<span id="page-84-1"></span>**8.3.13 CanIf\_SetDynamicTxId**

<span id="page-84-4"></span>**[SWS\_CANIF\_00189]** d

*Service ID[hex]:* 0x0c

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

85 of 212

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-84-2"></span>**[SWS\_CANIF\_00158]** d

*Service ID[hex]:* 0x0b

**Return value:** None

*Available via:* CanIf.h

*Sync/Async:* Synchronous *Reentrancy:* Reentrant **Parameters (in):** None **Parameters (inout):** None

*Description:* This service reconfigures the corresponding CAN identifier of the re-

**Table 8.17: CanIf\_SetDynamicTxId**

<span id="page-85-3"></span>**[SWS\_CANIF\_00352]** d If parameter CanIfTxSduId of [CanIf\\_SetDynamicTxId\(\)](#page-84-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_TXPDUID to the Det\_ReportError service of the DET module, when [CanIf\\_SetDynamicTxId\(\)](#page-84-3) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-85-4"></span>**[SWS\_CANIF\_00353]** d If parameter CanId of [CanIf\\_SetDynamicTxId\(\)](#page-84-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CANID to the Det\_ReportError service of the DET module,

**[SWS\_CANIF\_00355]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_SetDynamicTxId\(\)](#page-84-3), then the function [CanIf\\_SetDynamicTxId\(\)](#page-84-3)

**[SWS\_CANIF\_00356]** d [CanIf\\_SetDynamicTxId\(\)](#page-84-3) shall not be interrupted by

**[SWS\_CANIF\_00357]** d Configuration of [CanIf\\_SetDynamicTxId\(\)](#page-84-3): This function shall be pre compile time configurable On/Off by the configuration parameter [CanIf-](#page-157-2)

<span id="page-85-1"></span>CanTrcv\_TrcvModeType TransceiverMode

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId, which is assigned

transition TransceiverMode Requested mode transition

— AUTOSAR CONFIDENTIAL —

to a CAN transceiver, which is requested for mode

Document ID 012: AUTOSAR\_SWS\_CANInterface

when [CanIf\\_SetDynamicTxId\(\)](#page-84-3) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

shall not execute a reconfiguration of Tx CanId. c*()*

[PublicSetDynamicTxIdApi](#page-157-2). c*()*

*Service name:* CanIf\_SetTrcvMode

)

<span id="page-85-0"></span>**8.3.14 CanIf\_SetTrcvMode**

<span id="page-85-2"></span>**[SWS\_CANIF\_00287]** d

*Service ID[hex]:* 0x0d

**Parameters (inout):** None **Parameters (out):** None

86 of 212

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

[CanIf\\_Transmit\(\)](#page-77-2), if the same [L-SDU](#page-12-3) ID is handled. c*()*

*Syntax:* Std\_ReturnType CanIf\_SetTrcvMode( uint8 TransceiverId,

quested CAN L-PDU.

*Available via:* CanIf.h

c*()*

E\_NOT\_OK: Transceiver mode request has not

**Return value:** Std\_ReturnType E\_OK: Transceiver mode request has been accepted.

*Description:* This service changes the operation mode of the tansceiver TransceiverId,

**Table 8.18: CanIf\_SetTrcvMode**

Note: For more details, please refer to the [\[2,](#page-14-3) Specification of CAN Transceiver Driver].

**[SWS\_CANIF\_00358]** d The function [CanIf\\_SetTrcvMode\(\)](#page-85-1) shall call the function CanTrcv\_SetOpMode(Transceiver, OpMode) on the corresponding requested

• Transceiver: uint8 (Transceiver to which function call has to be applied)

<span id="page-86-0"></span>**[SWS\_CANIF\_00538]** d If parameter TransceiverId of [CanIf\\_SetTrcvMode\(\)](#page-85-1) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET, when

Note: The mode of a transceiver can only be changed to CANTRCV\_TRCVMODE\_STANDBY, when the former mode of the transceiver has been CANTRCV\_TRCVMODE\_NORMAL (see [\[2\]](#page-14-3)). But this is not checked by the CanIf.

Note: The mode of a transceiver can only be changed to CANTRCV\_TRCVMODE\_SLEEP, when the former mode of the transceiver has been

**[SWS\_CANIF\_00648]** d If parameter TransceiverMode of [CanIf\\_SetTrcvMode\(\)](#page-85-1) has an invalid value (not CANTRCV\_TRCVMODE\_STANDBY, CANTRCV\_TRCVMODE\_SLEEP or CANTRCV\_TRCVMODE\_NORMAL), the CanIf shall report development error code CANIF\_E\_PARAM\_TRCVMODE to the Det\_ReportError service of the DET module, when [CanIf\\_SetTrcvMode\(\)](#page-85-1) is called. c

Note: The function [CanIf\\_SetTrcvMode\(\)](#page-85-1) should be applicable to all CAN transceivers with all values of TransceiverMode independent, if the transceiver hardware supports these modes or not. This is to ease up the view of the CanIf to the

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-86-1"></span>CANTRCV\_TRCVMODE\_STANDBY (see [\[2\]](#page-14-3)). But this is not checked by the CanIf.

Note: The parameters of the service CanTrcv\_SetOpMode() are of type:

• OpMode: CanTrcv\_TrcvModeType(desired operation mode)

*Available via:* CanIf.h

CAN Transceiver Driver module. c*()*

*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

87 of 212

assigned physical CAN channel.

(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver])

[CanIf\\_SetTrcvMode\(\)](#page-85-1) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

c*()*

been accepted.

via calling the corresponding CAN Transceiver Driver service.

**[SWS\_CANIF\_00362]** d Configuration of [CanIf\\_SetTrcvMode\(\)](#page-85-1): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-198-2) and [CanIfTrcvDrvCfg](#page-197-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class the

<span id="page-87-2"></span>CanTrcv\_TrcvModeType\* TransceiverModePtr

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId, which is assigned

**Parameters (out):** TransceiverModePtr Requested mode of requested network the

**Return value:** Std\_ReturnType E\_OK: Transceiver mode request has been accepted.

*Description:* This function invokes CanTrcv\_GetOpMode and updates the parameter

**Table 8.19: CanIf\_GetTrcvMode**

Note: For more details, please refer to the [\[2,](#page-14-3) Specification of CAN Transceiver Driver].

**[SWS\_CANIF\_00363]** d The function [CanIf\\_GetTrcvMode\(\)](#page-87-2) shall call the function CanTrcv\_GetOpMode(Transceiver, OpMode) on the corresponding requested

Note: The parameters of the function CanTrcv\_GetOpMode are of type:

• OpMode: CanTrcv\_TrcvModeType (desired operation mode)

• Transceiver: uint8 (Transceiver to which API call has to be applied)

**[SWS\_CANIF\_00364]** d If parameter TransceiverId of [CanIf\\_GetTrcvMode\(\)](#page-87-2) has an invalid value, the CanIf shall report development error code

— AUTOSAR CONFIDENTIAL —

operation mode.

been accepted.

TransceiverModePtr with the value OpMode provided by CanTrcv.

Transceiver is connected to.

to a CAN transceiver, which is requested for current

E\_NOT\_OK: Transceiver mode request has not

Document ID 012: AUTOSAR\_SWS\_CANInterface

API shall return with E\_NOT\_OK. c*()*

*Service name:* CanIf\_GetTrcvMode

)

*Syntax:* Std\_ReturnType CanIf\_GetTrcvMode( uint8 TransceiverId,

<span id="page-87-0"></span>**8.3.15 CanIf\_GetTrcvMode**

**[SWS\_CANIF\_00288]** d

*Service ID[hex]:* 0x0e

**Parameters (inout):** None

*Available via:* CanIf.h

CAN Transceiver Driver module. c*()*

<span id="page-87-1"></span>(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver])

c*()*

88 of 212

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET mod-

<span id="page-88-1"></span>**[SWS\_CANIF\_00650]** d If parameter TransceiverModePtr of [CanIf\\_GetTrcvMode\(\)](#page-87-2) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when [CanIf\\_GetTrcvMode\(\)](#page-87-2) was called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

**[SWS\_CANIF\_00367]** d Configuration of [CanIf\\_GetTrcvMode\(\)](#page-87-2): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-198-2) and [CanIfTrcvDrvCfg](#page-197-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class the

CanTrcv\_TrcvWakeupReasonType\* TrcvWuReasonPtr

<span id="page-88-2"></span>to a CAN transceiver, which is requested for wake

E\_NOT\_OK: Transceiver wake up reason request

Document ID 012: AUTOSAR\_SWS\_CANInterface

wake up reason shall be returned

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId, which is assigned

**Parameters (out):** TrcvWuReasonPtr provided pointer to where the requested transceiver

**Return value:** Std\_ReturnType E\_OK: Transceiver wake up reason request has

*Description:* This service returns the reason for the wake up of the transceiver

**Table 8.20: CanIf\_GetTrcvWakeupReason**

Note: The ability to detect and differentiate the possible wake up reasons depends strongly on the CAN transceiver hardware. For more details, please refer to the [\[2,](#page-14-3)

— AUTOSAR CONFIDENTIAL —

up reason.

been accepted.

has not been accepted.

TransceiverId, via calling the corresponding CAN Transceiver Driver ser-

ule, when [CanIf\\_GetTrcvMode\(\)](#page-87-2) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

*Syntax:* Std\_ReturnType CanIf\_GetTrcvWakeupReason( uint8 TransceiverId,

API shall return with E\_NOT\_OK. c*()*

**[SWS\_CANIF\_00289]** d

*Service ID[hex]:* 0x0f

**Parameters (inout):** None

*Available via:* CanIf.h

c*()*

89 of 212

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-88-0"></span>**8.3.16 CanIf\_GetTrcvWakeupReason**

*Service name:* CanIf\_GetTrcvWakeupReason

)

vice.

Specification of CAN Transceiver Driver].

**[SWS\_CANIF\_00368]** d The function [CanIf\\_GetTrcvWakeupReason\(\)](#page-88-2) shall call CanTrcv\_GetBusWuReason(Transceiver, Reason) on the corresponding re-

Note: The parameters of the function CanTrcv\_GetBusWuReason() are of type:

• Transceiver: uint8 (Transceiver to which API call has to be applied)

**[SWS\_CANIF\_00537]** d If parameter TransceiverId of [CanIf\\_GetTrcvWakeupReason\(\)](#page-88-2) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when [CanIf\\_GetTrcvWakeupReason\(\)](#page-88-2) is called. c

**[SWS\_CANIF\_00649]** d If parameter TrcvWuReasonPtr of [CanIf\\_GetTrcvWakeupReason\(\)](#page-88-2) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when [CanIf\\_GetTrcvWakeupReason\(\)](#page-88-2) is called. c

Note: Please be aware, that if more than one network is available, each network may report a different wake-up reason. E.g. if an ECU uses CAN, a wake-up by CAN may occur and the incoming data may cause an internal wake-up for another CAN network.

The service [CanIf\\_GetTrcvWakeupReason\(\)](#page-88-2) has a "per network" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver controls the power supply and the other is just powered or unpowered. Then one may be able to return CANIF\_TRCV\_WU\_POWER\_ON, whereas the other may state e.g. CANIF\_TRCV\_WU\_RESET. It is up to the calling module to decide,

**[SWS\_CANIF\_00371]** d Configuration of [CanIf\\_GetTrcvWakeupReason\(\)](#page-88-2): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-198-2) and [CanIfTrcvDrvCfg](#page-197-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB

CanTrcv\_TrcvWakeupModeType TrcvWakeupMode

— AUTOSAR CONFIDENTIAL —

<span id="page-89-3"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

• Reason: CanTrcv\_TrcvWakeupReasonType

<span id="page-89-1"></span>(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver])

quested [CanTrcv](#page-12-14). c*()*

<span id="page-89-2"></span>*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

how to handle the wake-up information.

class the API shall return with E\_NOT\_OK. c*()*

*Service name:* CanIf\_SetTrcvWakeupMode

)

*Syntax:* Std\_ReturnType CanIf\_SetTrcvWakeupMode( uint8 TransceiverId,

<span id="page-89-0"></span>**8.3.17 CanIf\_SetTrcvWakeupMode**

**[SWS\_CANIF\_00290]** d

to a CAN transceiver, which is requested for wake

state has been changed to the requested mode. E\_NOT\_OK: Will be returned, if the wake up notifications state change has failed or the parameter is out of the allowed range. The previous state has not

up notification mode transition. TrcvWakeupMode Requested transceiver wake up notification mode

*Service ID[hex]:* 0x10

**Parameters (inout):** None **Parameters (out):** None

*Available via:* CanIf.h

sponding requested [CanTrcv](#page-12-14). c*()*

CAN Transceiver Driver])

CANIF\_TRCV\_WU\_ENABLE:

CANIF\_TRCV\_WU\_DISABLE:

fication is enabled again.

91 of 212

(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver])

c*()*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId, which is assigned

**Return value:** Std\_ReturnType E\_OK: Will be returned, if the wake up notifications

**Table 8.21: CanIf\_SetTrcvWakeupMode**

Note: For more details, please refer to [\[2,](#page-14-3) Specification of CAN Transceiver Driver].

Info: The parameters of the function CanTrcv\_SetWakeupMode() are of type:

• Transceiver: uint8 (Transceiver to which API call has to be applied)

transceiver wake-up mode, which is requested in parameter TrcvWakeupMode.

CanTrcv\_SetTrcvWakeupMode() (depending on the implementation).

Note: The following three paragraphs are already described in the Specification of CanTrcv (see [\[2\]](#page-14-3)). They describe the behavior of a [CanTrcv](#page-12-14) in the respective

If the [CanTrcv](#page-12-14) has a stored wake-up event pending for the addressed Can-Network, the notification is executed within or immediately after the function

No notifications for wake-up events for the addressed CanNetwork are passed through the [CanTrcv](#page-12-14). The transceiver device and the underlying communication driver has to buffer detected wake-up events and raise the event(s), when the wake-up noti-

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**[SWS\_CANIF\_00372]** d The function [CanIf\\_SetTrcvWakeupMode\(\)](#page-89-3) shall call CanTrcv\_SetWakeupMode(Transceiver, TrcvWakeupMode) on the corre-

• TrcvWakeupMode: CanTrcv\_TrcvWakeupModeType (see [\[2,](#page-14-3) Specification of

*Description:* This function shall call CanTrcv\_SetTrcvWakeupMode.

been changed.

CANIF\_TRCV\_WU\_CLEAR:

layers of the [CanTrcv](#page-12-14).

*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

shall return with E\_NOT\_OK. c*()*

<span id="page-91-0"></span>**8.3.18 CanIf\_CheckWakeup**

*Service name:* CanIf\_CheckWakeup

)

*Syntax:* Std\_ReturnType CanIf\_CheckWakeup(

**[SWS\_CANIF\_00219]** d

*Service ID[hex]:* 0x11

**Parameters (inout):** None **Parameters (out):** None

*Available via:* CanIf.h

92 of 212

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

If notification of wake-up events is disabled (see description of mode CANIF\_TRCV\_WU\_DISABLE), detected wake-up events are buffered. Calling [CanIf\\_SetTrcvWakeupMode\(\)](#page-89-3) with parameter CANIF\_TRCV\_WU\_CLEAR clears these bufferd events. Clearing of wake-up events has to be used, when the wake-up notification is disabled to clear all stored wake-up events under control of the higher

<span id="page-91-1"></span>**[SWS\_CANIF\_00535]** d If parameter TransceiverId of [CanIf\\_SetTrcvWakeupMode\(\)](#page-89-3) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when [CanIf\\_SetTrcvWakeupMode\(\)](#page-89-3) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-91-2"></span>**[SWS\_CANIF\_00536]** d If parameter TrcvWakeupMode of [CanIf\\_SetTrcvWakeupMode\(\)](#page-89-3) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCVWAKEUPMODE to the Det\_ReportError service of the DET module, when [CanIf\\_SetTrcvWakeupMode\(\)](#page-89-3) is called. c

**[SWS\_CANIF\_00373]** d Configuration of [CanIf\\_SetTrcvWakeupMode\(\)](#page-89-3): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-198-2) and [CanIfTrcvDrvCfg](#page-197-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class the API

<span id="page-91-3"></span>EcuM\_WakeupSourceType WakeupSource

**Parameters (in):** WakeupSource Source device, which initiated the wake up event:

**Return value:** Std\_ReturnType E\_OK: Will be returned, if the check wake up re-

*Description:* This service checks, whether an underlying CAN driver or a CAN transceiver driver already signals a wakeup event.

**Table 8.22: CanIf\_CheckWakeup**

— AUTOSAR CONFIDENTIAL —

CAN controller or CAN transceiver

E\_NOT\_OK: Will be returned, if the check wake up

Document ID 012: AUTOSAR\_SWS\_CANInterface

quest has been accepted

request has not been accepted

c*()*

Note: *Integration Code* calls this function

<span id="page-92-2"></span>mode) or on task level (polling mode).

[CanIf\\_CheckWakeup\(\)](#page-91-3) only, if

<span id="page-92-0"></span>**8.3.19 CanIf\_CheckValidation**

*Service name:* CanIf\_CheckValidation

)

**[SWS\_CANIF\_00178]** d

*Service ID[hex]:* 0x12

**Parameters (inout):** None **Parameters (out):** None

*Available via:* CanIf.h

93 of 212

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

figuration.

c*()*

<span id="page-92-1"></span>**[SWS\_CANIF\_00398]** d If parameter WakeupSource of [CanIf\\_CheckWakeup\(\)](#page-91-3) has an invalid value, CanIf shall report development error code CANIF\_E\_PARAM\_WAKEUPSOURCE to the Det\_ReportError service of the

Note: The call context of [CanIf\\_CheckWakeup\(\)](#page-91-3) is either on interrupt level (interrupt

**[SWS\_CANIF\_00180]** d [CanIf](#page-12-1) shall provide wake-up service

• underlying [CAN Controller](#page-12-2) provides *wake-up support* and wake-up is enabled by the parameter [CanIfCtrlWakeupSupport](#page-194-1) and by [CanDrv](#page-12-5) configuration.

• and/or underlying [CAN Transceiver](#page-12-14) provides *wake-up support* and wake-up is enabled by the parameter [CanIfTrcvWakeupSupport](#page-199-0) and by [CanTrcv](#page-12-14) con-

**[SWS\_CANIF\_00892]** d Configuration of [CanIf\\_CheckWakeup\(\)](#page-91-3): If no wake-up shall be used, this API can be omitted by disabling of [CanIfWakeupSupport](#page-161-0). c*()*

EcuM\_WakeupSourceType WakeupSource

**Parameters (in):** WakeupSource Source device which initiated the wake-up event and

**Return value:** Std\_ReturnType E\_OK: Will be returned, if the check validation re-

**Table 8.23: CanIf\_CheckValidation**

— AUTOSAR CONFIDENTIAL —

*Description:* This service is performed to validate a previous wakeup event.

transceiver

quest has been accepted.

request has not been accepted.

<span id="page-92-3"></span>which has to be validated: CAN controller or CAN

E\_NOT\_OK: Will be returned, if the check validation

Document ID 012: AUTOSAR\_SWS\_CANInterface

DET, when [CanIf\\_CheckWakeup\(\)](#page-91-3) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

• and configuration parameter [CanIfWakeupSupport](#page-161-0) is enabled.

*Syntax:* Std\_ReturnType CanIf\_CheckValidation(

c*()*

*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

[ValidSupport](#page-159-0). c*()*

**[SWS\_CANIF\_00734]** d

*Service ID[hex]:* 0x19

**Parameters (inout):** None **Parameters (out):** None

*Available via:* CanIf.h

c*()*

94 of 212

*Sync/Async:* Synchronous

**Return value:** [CanIf\\_NotifStatus](#page-72-2)

[Type](#page-72-2)

Note: *Integration Code* calls this function

(interrupt mode) or on task level (polling mode).

sponding mode indications must have been called.

<span id="page-93-0"></span>**8.3.20 CanIf\_GetTxConfirmationState**

*Service name:* CanIf\_GetTxConfirmationState

)

uint8 ControllerId

*Reentrancy:* Reentrant (Not for the same controller)

<span id="page-93-1"></span>**[SWS\_CANIF\_00404]** d If parameter WakeupSource of [CanIf\\_CheckValidation\(\)](#page-92-3) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_WAKEUPSOURCE to the Det\_ReportError service of the DET module, when [CanIf\\_CheckValidation\(\)](#page-92-3) is called. c

Note: The call context of [CanIf\\_CheckValidation\(\)](#page-92-3) is either on interrupt level

Caveat: The corresponding CAN controller and transceiver must be switched on via CanTrcv\_SetOpMode(Transceiver, CANTRCV\_TRCVMODE\_NORMAL) and Can\_SetControllerMode(Controller, CAN\_CS\_STARTED) and the corre-

**[SWS\_CANIF\_00408]** d Configuration of [CanIf\\_CheckValidation\(\)](#page-92-3): If no validation is needed, this API can be omitted by disabling of [CanIfPublicWakeupCheck-](#page-159-0)

*Syntax:* CanIf\_NotifStatusType CanIf\_GetTxConfirmationState(

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

*Description:* This service reports, if any TX confirmation has been done for the whole CAN controller since the last CAN controller start.

**Table 8.24: CanIf\_GetTxConfirmationState**

**[SWS\_CANIF\_00736]** d If parameter ControllerId of [CanIf\\_GetTxConfirmationState\(\)](#page-93-2) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_CONTROLLERID

— AUTOSAR CONFIDENTIAL —

<span id="page-93-2"></span>CAN controller

the CAN controller

Combined TX confirmation status for all TX PDUs of

Document ID 012: AUTOSAR\_SWS\_CANInterface

to the Det\_ReportError service of the DET module, when

Note: The call context of [CanIf\\_GetTxConfirmationState\(\)](#page-93-2) is on task level

**[SWS\_CANIF\_00738]** d Configuration of [CanIf\\_GetTxConfirmationState\(\)](#page-93-2): If BusOff Recovery of CanSm doesn't need the status of the Tx confirmations (see [\[SWS\\_CANIF\\_00740\]](#page-45-3)), this API can be omitted by disabling of [CanIfPublic-](#page-158-1)

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to

*Description:* Requests the CanIf module to clear the WUF flag of the designated CAN

**Table 8.25: CanIf\_ClearTrcvWufFlag**

**[SWS\_CANIF\_00766]** d Within [CanIf\\_ClearTrcvWufFlag\(\)](#page-94-1) the function

**[SWS\_CANIF\_00769]** d If parameter TransceiverId of [CanIf\\_ClearTrcvWufFlag\(\)](#page-94-1) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service

**[SWS\_CANIF\_00771]** d Configuration of [CanIf\\_ClearTrcvWufFlag\(\)](#page-94-1): Whether the CanIf supports this function shall be pre compile time configurable On/Off by the

— AUTOSAR CONFIDENTIAL —

<span id="page-94-1"></span>the designated CAN transceiver.

E\_NOT\_OK: Request has not been accepted

Document ID 012: AUTOSAR\_SWS\_CANInterface

[CanIf\\_GetTxConfirmationState\(\)](#page-93-2) is called. c*()*

(polling mode).

[TxConfirmPollingSupport](#page-158-1). c*()*

<span id="page-94-0"></span>**8.3.21 CanIf\_ClearTrcvWufFlag**

*Service name:* CanIf\_ClearTrcvWufFlag

)

*Syntax:* Std\_ReturnType CanIf\_ClearTrcvWufFlag( uint8 TransceiverId

**Return value:** Std\_ReturnType E\_OK: Request has been accepted

of the DET module, when [CanIf\\_ClearTrcvWufFlag\(\)](#page-94-1) is caled. c*()*

*Reentrancy:* Reentrant for different CAN transceivers

transceiver.

CanTrcv\_ClearTrcvWufFlag() shall be called. c*()*

configuration parameter [CanIfPublicPnSupport](#page-156-2). c*()*

**[SWS\_CANIF\_00760]** d

*Service ID[hex]:* 0x1e

**Parameters (inout):** None **Parameters (out):** None

*Available via:* CanIf.h

c*()*

95 of 212

*Sync/Async:* Asynchronous

<span id="page-95-0"></span>**8.3.22 CanIf\_CheckTrcvWakeFlag**

*Service name:* CanIf\_CheckTrcvWakeFlag

)

*Syntax:* Std\_ReturnType CanIf\_CheckTrcvWakeFlag( uint8 TransceiverId

**Return value:** Std\_ReturnType E\_OK: Request has been accepted

of the DET module, when [CanIf\\_CheckTrcvWakeFlag\(\)](#page-95-2) is caled. c*()*

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to

*Description:* Requests the CanIf module to check the Wake flag of the designated

**Table 8.26: CanIf\_CheckTrcvWakeFlag**

**[SWS\_CANIF\_00765]** d Within [CanIf\\_CheckTrcvWakeFlag\(\)](#page-95-2) the function

**[SWS\_CANIF\_00770]** d If parameter TransceiverId of [CanIf\\_CheckTrcvWakeFlag\(\)](#page-95-2) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service

**[SWS\_CANIF\_00813]** d Configuration of [CanIf\\_CheckTrcvWakeFlag\(\)](#page-95-2): Whether the CanIf supports this function shall be pre compile time configurable On/Off by the

*Reentrancy:* Reentrant for different ControllerIds. Non reentrant for the same Con-

**Parameters (in):** ControllerId Abstract CanIf ControllerId which is assigned to a

— AUTOSAR CONFIDENTIAL —

CAN controller, whose baud rate shall be set.

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-95-2"></span>the designated CAN transceiver.

E\_NOT\_OK: Request has not been accepted

*Reentrancy:* Reentrant for different CAN transceivers

CAN transceiver.

CanTrcv\_CheckWakeFlag() shall be called. c*()*

configuration parameter [CanIfPublicPnSupport](#page-156-2). c*()*

*Syntax:* Std\_ReturnType CanIf\_SetBaudrate( uint8 ControllerId, uint16 BaudRateConfigID

**[SWS\_CANIF\_00761]** d

*Service ID[hex]:* 0x1f

**Parameters (inout):** None **Parameters (out):** None

*Available via:* CanIf.h

<span id="page-95-1"></span>**8.3.23 CanIf\_SetBaudrate**

*Service name:* CanIf\_SetBaudrate

<span id="page-95-3"></span>)

trollerId.

**[SWS\_CANIF\_00867]** d

*Service ID[hex]:* 0x27

96 of 212

*Sync/Async:* Synchronous

c*()*

*Sync/Async:* Asynchronous

BaudRateConfigID references a baud rate configuration by ID (see CanControllerBaudRateConfigID)

E\_NOT\_OK: Service request not accepted

**Return value:** Std\_ReturnType E\_OK: Service request accepted, setting of (new)

*Description:* This service shall set the baud rate configuration of the CAN controller.

**Table 8.27: CanIf\_SetBaudrate**

**[SWS\_CANIF\_00868]** d The service [CanIf\\_SetBaudrate\(\)](#page-95-3) shall call Can\_SetBaudrate(Controller, BaudRateConfigID) for the requested

<span id="page-96-1"></span>**[SWS\_CANIF\_00869]** d If [CanIf\\_SetBaudrate\(\)](#page-95-3) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the

Note: The parameter BaudRateConfigID of [CanIf\\_SetBaudrate\(\)](#page-95-3) is not

**[SWS\_CANIF\_00871]** d If [CanIf](#page-12-1) supports changing baud rate and thus [CanIf\\_SetBaudrate\(\)](#page-95-3), shall be configurable via [CanIfSetBaudrateApi](#page-159-1). c*()*

Note: The call context of [CanIf\\_SetBaudrate\(\)](#page-95-3) is on task level (polling mode).

checked by [CanIf](#page-12-1). This has to be done by responsible [CanDrv](#page-12-5).

*Syntax:* Std\_ReturnType CanIf\_SetIcomConfiguration(

IcomConfigIdType ConfigurationId

**Parameters (in):** ControllerId Abstracted CanIf Controller Id which is assigned to

— AUTOSAR CONFIDENTIAL —

ConfigurationId Requested Configuration

<span id="page-96-2"></span>a CAN controller.

E\_NOT\_OK: Request denied

Document ID 012: AUTOSAR\_SWS\_CANInterface

uint8 ControllerId,

**Return value:** Std\_ReturnType E\_OK: Request accepted

*Reentrancy:* Reentrant only for different controller Ids

have to reset.

baud rate started

Depending on necessary baud rate modifications the controller might

**Parameters (inout):** None **Parameters (out):** None

*Available via:* CanIf.h

[CAN Controller](#page-12-2). c*()*

DET module. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-96-0"></span>**8.3.24 CanIf\_SetIcomConfiguration**

*Service name:* CanIf\_SetIcomConfiguration

)

**[SWS\_CANIF\_00861]** d

*Service ID[hex]:* 0x25

**Parameters (inout):** None **Parameters (out):** None

97 of 212

*Sync/Async:* Asynchronous

c*()*

*Description:* This service shall change the Icom Configuration of a CAN controller to

**Table 8.28: CanIf\_SetIcomConfiguration**

Note: The interface [CanIf\\_SetIcomConfiguration\(\)](#page-96-2) is called by [CanSm](#page-12-9) to activate *Pretended Networking* and load the requested *ICOM* configuration via [CAN](#page-12-5)

**[SWS\_CANIF\_00838]** d The service [CanIf\\_SetIcomConfiguration\(\)](#page-96-2) shall call Can\_SetIcomConfiguration(Controller, ConfigurationId) for the re-

<span id="page-97-1"></span>**[SWS\_CANIF\_00872]** d If [CanIf\\_SetIcomConfiguration\(\)](#page-96-2) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the

**[SWS\_CANIF\_00875]** d CanIf\_SetIcomConfiguration() shall be pre compile time configurable ON/OFF by the configuration parameter [CanIfPublicIcomSup-](#page-155-0)

*Syntax:* Std\_ReturnType CanIf\_GetControllerRxErrorCounter(

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

**Parameters (out):** RxErrorCounterPtr Pointer to a memory location, where the current Rx

*Description:* This service calls the corresponding CAN Driver service for obtaining the

**Table 8.29: CanIf\_GetControllerRxErrorCounter**

— AUTOSAR CONFIDENTIAL —

**Return value:** Std\_ReturnType E\_OK: Rx error counter available.

Rx error counter of the CAN controller.

<span id="page-97-2"></span>CAN controller.

counter not available.

error counter of the CAN controller will be stored.

E\_NOT\_OK: Wrong ControllerId, or Rx error

Document ID 012: AUTOSAR\_SWS\_CANInterface

the requested one.

quested [CanDrv](#page-12-5) to set the requested *ICOM configuration*. c*()*

*Available via:* CanIf.h

DET module. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-97-0"></span>**8.3.25 CanIf\_GetControllerRxErrorCounter**

)

*Service name:* CanIf\_GetControllerRxErrorCounter

*Reentrancy:* Non Reentrant for the same ControllerId

uint8 ControllerId, uint8\* RxErrorCounterPtr

c*()*

[Driver](#page-12-5).

[port](#page-155-0). c*()*

**[SWS\_CANIF\_91003]** d

*Service ID[hex]:* 0x4d

**Parameters (inout):** None

*Available via:* CanIf.h

98 of 212

*Sync/Async:* Synchronous

<span id="page-98-1"></span>**[SWS\_CANIF\_00907]** d If parameter ControllerId of [CanIf\\_GetControllerRxErrorCounter\(\)](#page-97-2) has an invalid value, the [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when

<span id="page-98-2"></span>**[SWS\_CANIF\_00908]** d If parameter RxErrorCounterPtr of [CanIf\\_GetControllerRxErrorCounter\(\)](#page-97-2) is a null pointer, the [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerRxErrorCounter\(\)](#page-97-2) is called.

[CanIf\\_GetControllerRxErrorCounter\(\)](#page-97-2) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

*Syntax:* Std\_ReturnType CanIf\_GetControllerTxErrorCounter(

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

**Parameters (out):** TxErrorCounterPtr Pointer to a memory location, where the current Tx

*Description:* This service calls the corresponding CAN Driver service for obtaining the

**Table 8.30: CanIf\_GetControllerTxErrorCounter**

<span id="page-98-3"></span>**[SWS\_CANIF\_00909]** d If parameter ControllerId of [CanIf\\_GetControllerTxErrorCounter\(\)](#page-98-5) has an invalid value, the [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when

— AUTOSAR CONFIDENTIAL —

<span id="page-98-4"></span>[CanIf\\_GetControllerTxErrorCounter\(\)](#page-98-5) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-98-5"></span>CAN controller.

not available.

error counter of the CAN controller will be stored.

E\_NOT\_OK: Wrong ControllerId, or Tx error counter

Document ID 012: AUTOSAR\_SWS\_CANInterface

c*()*

c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

**[SWS\_CANIF\_91004]** d

*Service ID[hex]:* 0x4e

**Parameters (inout):** None

*Available via:* CanIf.h

c*()*

99 of 212

*Sync/Async:* Synchronous

<span id="page-98-0"></span>**8.3.26 CanIf\_GetControllerTxErrorCounter**

)

*Service name:* CanIf\_GetControllerTxErrorCounter

*Reentrancy:* Non Reentrant for the same ControllerId

uint8 ControllerId, uint8\* TxErrorCounterPtr

**Return value:** Std\_ReturnType E\_OK: Tx error counter available.

Tx error counter of the CAN controller.

**[SWS\_CANIF\_00910]** d If parameter TxErrorCounterPtr of [CanIf\\_GetControllerTxErrorCounter\(\)](#page-98-5) is a null pointer, the [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerTxErrorCounter\(\)](#page-98-5) is called.

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

<span id="page-99-3"></span>CAN controller.

controller.

**Table 8.31: CanIf\_EnableBusMirroring**

<span id="page-99-2"></span>**[SWS\_CANIF\_00911]** d If Bus Mirroring is not enabled (see [CanIfBusMirror](#page-153-1)[ingSupport](#page-153-1)), the API [CanIf\\_EnableBusMirroring\(\)](#page-99-3) can be omitted. c

**[SWS\_CANIF\_00912]** d If parameter ControllerId of [CanIf\\_EnableBusMirroring\(\)](#page-99-3) has an invalid value, the [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when [CanIf\\_EnableBusMirroring\(\)](#page-99-3) is called. c

— AUTOSAR CONFIDENTIAL —

MirroringActive TRUE: Mirror\_ReportCanFrame will be called for

for the given controller.

each frame received or transmitted on the given

FALSE: Mirror\_ReportCanFrame will not be called

E\_NOT\_OK: Wrong ControllerId, or mirroring globally disabled (see CanIfBusMirroringSupport).

Document ID 012: AUTOSAR\_SWS\_CANInterface

c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

**[SWS\_CANIF\_91005]** d

*Service ID[hex]:* 0x4c

**Parameters (inout):** None **Parameters (out):** None

*Available via:* CanIf.h

<span id="page-99-1"></span>*[\(SRS\\_Can\\_01172\)](#page-26-0)*

*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

100 of 212

c*()*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-99-0"></span>**8.3.27 CanIf\_EnableBusMirroring**

*Service name:* CanIf\_EnableBusMirroring

)

*Syntax:* Std\_ReturnType CanIf\_EnableBusMirroring( uint8 ControllerId, boolean MirroringActive

**Return value:** Std\_ReturnType E\_OK: Mirroring mode was changed.

*Description:* Enables or disables mirroring for a CAN controller.

the SDU data shall be copied, and the available

On return, the service will indicate the length of the

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-100-0"></span>**8.4 Callback notifications**

<span id="page-100-1"></span>**8.4.1 CanIf\_TriggerTransmit**

*Service name:* CanIf\_TriggerTransmit

<span id="page-100-2"></span>)

PduInfoPtr.

**[SWS\_CANIF\_00883]** d

*Service ID[hex]:* 0x41

**Parameters (out):** None

*Available via:* CanIf.h

[gerTransmitSupport](#page-160-0) = TRUE). c*()*

[<User\\_TriggerTransmit>\(\)](#page-114-2). c*()*

c*()*

101 of 212

*Sync/Async:* Synchronous

This is a list of functions provided for other modules.

*Syntax:* Std\_ReturnType CanIf\_TriggerTransmit( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

**Parameters (in):** TxPduId ID of the SDU that is requested to be transmitted. **Parameters (inout):** PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where

**Return value:** Std\_ReturnType E\_OK: SDU has been copied and SduLength indi-

*Description:* Within this API, the upper layer module (called module) shall check

**Table 8.32: CanIf\_TriggerTransmit**

**[SWS\_CANIF\_00884]** d [CanIf](#page-12-1) shall only provide the API function [CanIf\\_TriggerTransmit\(\)](#page-100-2) if TriggerTransmit support is enabled ([CanIfTrig-](#page-160-0)

**[SWS\_CANIF\_00885]** d The function [CanIf\\_TriggerTransmit\(\)](#page-100-2) shall call the corresponding [<User\\_TriggerTransmit>\(\)](#page-114-2) function, passing the translated TxPduId and the pointer to the PduInfo structure (PduInfoPtr). Upon return, [CanIf\\_TriggerTransmit\(\)](#page-100-2) shall return the return value of its

— AUTOSAR CONFIDENTIAL —

buffer size in SduLengh.

copied SDU data in SduLength.

cates the number of copied bytes.

pointer or point to invalid data.

whether the available data fits into the buffer size reported by PduInfoPtr- >SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing

This ID specifies the corresponding CAN L-PDU ID and implicitly the CAN Driver instance as well as the

corresponding CAN controller device.

<span id="page-101-0"></span>**8.4.2 CanIf\_TxConfirmation**

*Service name:* CanIf\_TxConfirmation

)

*Syntax:* void CanIf\_TxConfirmation(

of a CAN TxPDU.

<span id="page-101-3"></span>PduIdType CanTxPduId

**Parameters (in):** CanTxPduId L-PDU handle of CAN L-PDU successfully transmitted.

*Description:* This service confirms a previously successfully processed transmission

**Table 8.33: CanIf\_TxConfirmation**

Note: The service [CanIf\\_TxConfirmation\(\)](#page-101-3) is implemented in [CanIf](#page-12-1) and called

Note: Due to the fact [CanDrv](#page-12-5) does not support the HandleId concept as described in [\[14,](#page-14-15) Specification of ECU Configuration]: Within the service [CanIf\\_TxConfirmation\(\)](#page-101-3), [CanDrv](#page-12-5) uses PduInfo->swPduHandle as CanTx-

**[SWS\_CANIF\_00391]** d If configuration parameters [CanIfPublicReadTxPduNoti](#page-157-0)[fyStatusApi](#page-157-0) and [CanIfTxPduReadNotifyStatus](#page-169-0) for the [Transmitted L-PDU](#page-13-5) are set to TRUE, and if [CanIf\\_TxConfirmation\(\)](#page-101-3) is called, CanIf shall set the

**[SWS\_CANIF\_00410]** d If parameter CanTxPduId of [CanIf\\_TxConfirmation\(\)](#page-101-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_LPDU to the Det\_ReportError service of the DET module,

**[SWS\_CANIF\_00412]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_TxConfirmation\(\)](#page-101-3), [CanIf](#page-12-1) shall not call the service [<User\\_TxConfirmation>\(\)](#page-116-1) and shall not set the Tx confirmation status, when

Note: The call context of [CanIf\\_TxConfirmation\(\)](#page-101-3) is either on interrupt level (in-

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

by the [CanDrv](#page-12-5) after the [CAN L-PDU](#page-12-4) has been transmitted on the CAN network.

<span id="page-101-5"></span>PduId, which was preserved from Can\_Write(Hth, \*PduInfo).

when [CanIf\\_TxConfirmation\(\)](#page-101-3) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-101-2"></span>notification status for the [Transmitted L-PDU](#page-13-5). c*()*

[CanIf\\_TxConfirmation\(\)](#page-101-3) is called. c*()*

<span id="page-101-4"></span>terrupt mode) or on task level (polling mode).

102 of 212

<span id="page-101-1"></span>**[SWS\_CANIF\_00007]** d

*Service ID[hex]:* 0x13

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*[\(SRS\\_Can\\_01009\)](#page-25-16)*

*Available via:* CanIf\_Can.h

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**[SWS\_CANIF\_00414]** d Configuration of [CanIf\\_TxConfirmation\(\)](#page-101-3): Each [Tx L-](#page-13-5)[PDU](#page-13-5) (see [CanIfTxPduCfg](#page-166-1)) has to be configured with a corresponding transmit confirmation service of an upper layer module (see [\[SWS\\_CANIF\\_00011\]](#page-116-2)) which is called in

[CanIf\\_TxConfirmation\(\)](#page-101-3). c*()*

*Service name:* CanIf\_RxIndication

)

*Syntax:* void CanIf\_RxIndication(

<span id="page-102-4"></span>const Can\_HwType\* Mailbox, const PduInfoType\* PduInfoPtr

**Parameters (in):** Mailbox Identifies the HRH and its corresponding CAN Controller PduInfoPtr Pointer to the received L-PDU

*Description:* This service indicates a successful reception of a received CAN Rx L-

**Table 8.34: CanIf\_RxIndication**

Note: The service [CanIf\\_RxIndication\(\)](#page-102-4) is implemented in [CanIf](#page-12-1) and called by

**[SWS\_CANIF\_00415]** d Within the service [CanIf\\_RxIndication\(\)](#page-102-4) the [CanIf](#page-12-1)

<span id="page-102-5"></span>**[SWS\_CANIF\_00392]** d If configuration parameters [CanIfPublicReadRxPduNoti](#page-157-1)[fyStatusApi](#page-157-1) and [CanIfRxPduReadNotifyStatus](#page-178-1) for the [Received L-PDU](#page-13-1) are set to TRUE, and if [CanIf\\_RxIndication\(\)](#page-102-4) is called, the [CanIf](#page-12-1) shall set the notifi-

<span id="page-102-2"></span>**[SWS\_CANIF\_00416]** d If parameter Mailbox->Hoh of [CanIf\\_RxIndication\(\)](#page-102-4) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_HOH to the Det\_ReportError service of the DET module,

<span id="page-102-3"></span>**[SWS\_CANIF\_00417]** d If parameter Mailbox->CanId of [CanIf\\_RxIndication\(\)](#page-102-4) has an invalid value, [CanIf](#page-12-1) shall report development

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

routes this indication to the configured upper layer target service(s). c*()*

when [CanIf\\_RxIndication\(\)](#page-102-4) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

PDU to the CanIf after passing all filters and validation checks.

<span id="page-102-0"></span>**8.4.3 CanIf\_RxIndication**

<span id="page-102-1"></span>**[SWS\_CANIF\_00006]** d

*Service ID[hex]:* 0x14

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

103 of 212

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* CanIf\_Can.h

[CanDrv](#page-12-5) after a [CAN L-PDU](#page-12-4) has been received.

cation status for the [Received L-PDU](#page-13-1). c*()*

error code CANIF\_E\_PARAM\_CANID to the Det\_ReportError service of the DET

Note: If [CanIf\\_RxIndication\(\)](#page-102-4) is called with invalid PduInfoPtr- >SduLength, runtime error CANIF\_E\_INVALID\_DATA\_LENGTH is reported

**[SWS\_CANIF\_00419]** d If parameter PduInfoPtr or Mailbox of [CanIf\\_RxIndication\(\)](#page-102-4) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET

**[SWS\_CANIF\_00421]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_RxIndication\(\)](#page-102-4), [CanIf](#page-12-1) shall not execute *Rx indication handling*, when

Note: The call context of [CanIf\\_RxIndication\(\)](#page-102-4) is either on interrupt level (inter-

**[SWS\_CANIF\_00423]** d Configuration of [CanIf\\_RxIndication\(\)](#page-102-4): Each [Rx L-PDU](#page-13-1) (see [CanIfRxPduCfg](#page-175-1)) has to be configured with a corresponding receive indication service of an upper layer module (see [\[SWS\\_CANIF\\_00012\]](#page-117-1)) which is called in

**Parameters (in):** ControllerId Abstract CanIf ControllerId which is assigned to a

*Description:* This service indicates a Controller BusOff event referring to the corre-

**Table 8.35: CanIf\_ControllerBusOff**

<span id="page-103-2"></span>Note: The callback service [CanIf\\_ControllerBusOff\(\)](#page-103-3) is called by [CanDrv](#page-12-5) and implemented in [CanIf](#page-12-1). It is called in case of a mode change notification of the [CanDrv](#page-12-5).

— AUTOSAR CONFIDENTIAL —

sponding CAN Controller with the abstract CanIf ControllerId.

<span id="page-103-3"></span>CAN controller, where a BusOff occured.

Document ID 012: AUTOSAR\_SWS\_CANInterface

module, when [CanIf\\_RxIndication\(\)](#page-102-4) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

module, when [CanIf\\_RxIndication\(\)](#page-102-4) is called. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-103-1"></span>(see [\[SWS\\_CANIF\\_00168\]](#page-61-3)).

[CanIf\\_RxIndication\(\)](#page-102-4), is called. c*()*

rupt mode) or on task level (polling mode).

*Service name:* CanIf\_ControllerBusOff

)

*Syntax:* void CanIf\_ControllerBusOff(

uint8 ControllerId

[CanIf\\_RxIndication\(\)](#page-102-4). c*()*

<span id="page-103-0"></span>**8.4.4 CanIf\_ControllerBusOff**

**[SWS\_CANIF\_00218]** d

*Service ID[hex]:* 0x16

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

104 of 212

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* CanIf\_Can.h

**[SWS\_CANIF\_00429]** d If parameter ControllerId of [CanIf\\_ControllerBusOff\(\)](#page-103-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET module, when [CanIf\\_ControllerBusOff\(\)](#page-103-3) is called. c

**[SWS\_CANIF\_00431]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_ControllerBusOff\(\)](#page-103-3), [CanIf](#page-12-1) shall not execute *BusOff notification*,

Note: The call context of [CanIf\\_ControllerBusOff\(\)](#page-103-3) is either on interrupt level

**[SWS\_CANIF\_00433]** d Configuration of [CanIf\\_ControllerBusOff\(\)](#page-103-3): ID of the [CAN Controller](#page-12-2) is published inside the configuration description of the [CanIf](#page-12-1)

Note: This service always has to be available, so there does not exist an appropriate

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to a

ability.

*Description:* This service indicates that the transceiver is running in PN communica-

**Table 8.36: CanIf\_ConfirmPnAvailability**

<span id="page-104-2"></span>**[SWS\_CANIF\_00753]** d If [CanIf\\_ConfirmPnAvailability\(\)](#page-104-1) is called, [CanIf](#page-12-1)

Note: [CanIf](#page-12-1) passes the delivered parameter TransceiverId to the upper layer mod-

— AUTOSAR CONFIDENTIAL —

tion mode referring to the corresponding CAN transceiver with the ab-

<span id="page-104-1"></span>CAN transceiver, which was checked for PN avail-

Document ID 012: AUTOSAR\_SWS\_CANInterface

*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

(see [CanIfCtrlCfg](#page-193-1)). c*()*

configuration parameter.

**[SWS\_CANIF\_00815]** d

*Service ID[hex]:* 0x1a

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

ule.

105 of 212

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* CanIf\_CanTrcv.h

calls <User\_ConfirmPnAvailability>(). c*()*

<span id="page-104-0"></span>**8.4.5 CanIf\_ConfirmPnAvailability**

*Service name:* CanIf\_ConfirmPnAvailability

)

*Syntax:* void CanIf\_ConfirmPnAvailability( uint8 TransceiverId

stract CanIf TransceiverId.

when [CanIf\\_ControllerBusOff\(\)](#page-103-3), is called. c*()*

(interrupt mode) or on task level (polling mode).

**[SWS\_CANIF\_00816]** d If parameter TransceiverId of [CanIf\\_ConfirmPnAvailability\(\)](#page-104-1) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service

**[SWS\_CANIF\_00817]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_ConfirmPnAvailability\(\)](#page-104-1), [CanIf](#page-12-1) shall not execute notification, when

Note: The call context of [CanIf\\_ConfirmPnAvailability\(\)](#page-104-1) is either on interrupt

**[SWS\_CANIF\_00754]** d Configuration of [CanIf\\_ConfirmPnAvailability\(\)](#page-104-1): This function shall be pre compile time configurable ON/OFF by the configuration parameter

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to a

*Description:* This service indicates that the transceiver has cleared the WufFlag re-

**Table 8.37: CanIf\_ClearTrcvWufFlagIndication**

<span id="page-105-2"></span>**[SWS\_CANIF\_00757]** d If [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-105-1) is called,

Note: [CanIf](#page-12-1) passes the delivered parameter TransceiverId to the upper layer mod-

**[SWS\_CANIF\_00805]** d If parameter TransceiverId of [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-105-1) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError

— AUTOSAR CONFIDENTIAL —

ferring to the corresponding CAN transceiver with the abstract CanIf

<span id="page-105-1"></span>CAN transceiver, for which this function was called.

Document ID 012: AUTOSAR\_SWS\_CANInterface

of the DET module, when [CanIf\\_ConfirmPnAvailability\(\)](#page-104-1) is called. c*()*

[CanIf\\_ConfirmPnAvailability\(\)](#page-104-1) is called. c*()*

level (interrupt mode) or on task level (polling mode).

<span id="page-105-0"></span>**8.4.6 CanIf\_ClearTrcvWufFlagIndication**

)

*Service name:* CanIf\_ClearTrcvWufFlagIndication

TransceiverId.

[CanIf](#page-12-1) calls [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-123-1). c*()*

*Syntax:* void CanIf\_ClearTrcvWufFlagIndication( uint8 TransceiverId

[CanIfPublicPnSupport](#page-156-2). c*()*

**[SWS\_CANIF\_00762]** d

*Service ID[hex]:* 0x20

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

ule.

106 of 212

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* CanIf\_CanTrcv.h

service of the DET module, when [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-105-1) is

**[SWS\_CANIF\_00806]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-105-1), [CanIf](#page-12-1) shall not execute notifica-

Note: The call context of [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-105-1) is either on

**[SWS\_CANIF\_00808]** d Configuration of [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-105-1): This function shall be pre compile time configurable ON/OFF by the configuration pa-

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to a

*Description:* This service indicates that the check of the transceiver's wake-up flag

**Table 8.38: CanIf\_CheckTrcvWakeFlagIndication**

**[SWS\_CANIF\_00759]** d If [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-106-1) is called,

Note: [CanIf](#page-12-1) passes the delivered parameter TransceiverId to the upper layer mod-

**[SWS\_CANIF\_00809]** d If parameter TransceiverId of [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-106-1) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-106-1) is

— AUTOSAR CONFIDENTIAL —

chronous transceiver communication.

[CanIf](#page-12-1) calls [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-124-1). c*()*

has been finished by the corresponding CAN transceiver with the abstract CanIf TransceiverId. This indication is used to cope with the asyn-

<span id="page-106-1"></span>CAN transceiver, for which this function was called.

Document ID 012: AUTOSAR\_SWS\_CANInterface

tion, when [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-105-1) is called. c*()*

interrupt level (interrupt mode) or on task level (polling mode).

rameter [CanIfPublicPnSupport](#page-156-2). c*()*

**[SWS\_CANIF\_00763]** d

*Service ID[hex]:* 0x21

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

<span id="page-106-2"></span>c*()*

ule.

called. c*()*

107 of 212

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* CanIf\_CanTrcv.h

<span id="page-106-0"></span>**8.4.7 CanIf\_CheckTrcvWakeFlagIndication**

)

*Service name:* CanIf\_CheckTrcvWakeFlagIndication

*Syntax:* void CanIf\_CheckTrcvWakeFlagIndication( uint8 TransceiverId

called. c*()*

**[SWS\_CANIF\_00810]** d If the CanIf was not initialized before calling [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-106-1), [CanIf](#page-12-1) shall not execute notification,

Note: The call context of [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-106-1) is either on

Can\_ControllerStateType ControllerMode

**Parameters (in):** ControllerId Abstract CanIf ControllerId which is assigned to a

*Description:* This service indicates a controller state transition referring to the corre-

**Table 8.39: CanIf\_ControllerModeIndication**

Note: The callback service [CanIf\\_ControllerModeIndication\(\)](#page-107-2) is called by [CanDrv](#page-12-5) and implemented in [CanIf](#page-12-1). It is called in case of a state transition notification

**[SWS\_CANIF\_00700]** d If parameter ControllerId of [CanIf\\_ControllerModeIndication\(\)](#page-107-2) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET module, when

— AUTOSAR CONFIDENTIAL —

[CanIf\\_ControllerModeIndication\(\)](#page-107-2) is called. c*()*

sponding CAN controller with the abstract CanIf ControllerId.

ControllerMode Mode to which the CAN controller transitioned

<span id="page-107-2"></span>CAN controller, which state has been transitioned.

Document ID 012: AUTOSAR\_SWS\_CANInterface

**[SWS\_CANIF\_00812]** d Configuration of [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-106-1): This function shall be pre compile time configurable ON/OFF by the configuration pa-

when [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-106-1) is called. c*()*

interrupt level (interrupt mode) or on task level (polling mode).

*Syntax:* void CanIf\_ControllerModeIndication( uint8 ControllerId,

rameter [CanIfPublicPnSupport](#page-156-2). c*()*

<span id="page-107-0"></span>**8.4.8 CanIf\_ControllerModeIndication**

)

*Service name:* CanIf\_ControllerModeIndication

<span id="page-107-1"></span>**[SWS\_CANIF\_00699]** d

*Service ID[hex]:* 0x17

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

of the [CanDrv](#page-12-5).

108 of 212

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* CanIf\_Can.h

**[SWS\_CANIF\_00702]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_ControllerModeIndication\(\)](#page-107-2), [CanIf](#page-12-1) shall not execute state transition notification, when [CanIf\\_ControllerModeIndication\(\)](#page-107-2) is called. c

Note: The call context of [CanIf\\_ControllerModeIndication\(\)](#page-107-2) is either on inter-

CanTrcv\_TrcvModeType TransceiverMode

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to a

*Description:* This service indicates a transceiver state transition referring to the corre-

**Table 8.40: CanIf\_TrcvModeIndication**

Note: The callback service [CanIf\\_TrcvModeIndication\(\)](#page-108-1) is called by [CanDrv](#page-12-5) and implemented in [CanIf](#page-12-1). It is called in case of a state transition notification of the

**[SWS\_CANIF\_00706]** d If parameter TransceiverId of [CanIf\\_TrcvModeIndication\(\)](#page-108-1) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of

**[SWS\_CANIF\_00708]** d If [CanIf](#page-12-1) was not initialized before calling [CanIf\\_TrcvModeIndication\(\)](#page-108-1), [CanIf](#page-12-1) shall not execute state transition no-

Note: The call context of [CanIf\\_TrcvModeIndication\(\)](#page-108-1) is either on interrupt level

— AUTOSAR CONFIDENTIAL —

the DET module, when [CanIf\\_TrcvModeIndication\(\)](#page-108-1) is called. c*()*

tification, when [CanIf\\_TrcvModeIndication\(\)](#page-108-1) is called. c*()*

(interrupt mode) or on task level (polling mode).

TransceiverMode Mode to which the CAN transceiver transitioned

sponding CAN transceiver with the abstract CanIf TransceiverId.

<span id="page-108-1"></span>CAN transceiver, which state has been transitioned.

Document ID 012: AUTOSAR\_SWS\_CANInterface

rupt level (interrupt mode) or on task level (polling mode).

*Syntax:* void CanIf\_TrcvModeIndication(

uint8 TransceiverId,

<span id="page-108-0"></span>**8.4.9 CanIf\_TrcvModeIndication**

*Service name:* CanIf\_TrcvModeIndication

)

**[SWS\_CANIF\_00764]** d

*Service ID[hex]:* 0x22

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* CanIf\_CanTrcv.h

*()*

c*()*

[CanDrv](#page-12-5).

**[SWS\_CANIF\_00710]** d Configuration of [CanIf\\_TrcvModeIndication\(\)](#page-108-1): ID of the [CAN Transceiver](#page-12-14) is published inside the configuration description of [CanIf](#page-12-1) via

**[SWS\_CANIF\_00730]** d Configuration of [CanIf\\_TrcvModeIndication\(\)](#page-108-1): If transceivers are not supported (CanIfTrcvDrvCfg is not configured, see [CanIfTr](#page-197-1)[cvDrvCfg](#page-197-1)), [CanIf\\_TrcvModeIndication\(\)](#page-108-1) shall not be provided by [CanIf](#page-12-1). c*()*

parameter [CanIfTrcvId](#page-198-1). c*()*

**[SWS\_CANIF\_00862]** d

*Service ID[hex]:* 0x26

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

for a given channel.

c*()*

110 of 212

*Available via:* CanIf\_Can.h

DET module. c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

*Sync/Async:* Synchronous

<span id="page-109-0"></span>**8.4.10 CanIf\_CurrentIcomConfiguration**

)

*Service name:* CanIf\_CurrentIcomConfiguration

*Syntax:* void CanIf\_CurrentIcomConfiguration( uint8 ControllerId,

*Reentrancy:* Reentrant only for different controller Ids

IcomConfigIdType ConfigurationId,

**Parameters (in):** ControllerId Abstract CanIf ControllerId which is assigned to a

tion Id. ConfigurationId Active Configuration Id.

*Description:* This service shall inform about the change of the Icom Configuration of a CAN controller using the abstract CanIf ControllerId.

**Table 8.41: CanIf\_CurrentIcomConfiguration**

Note: The interface [CanIf\\_CurrentIcomConfiguration\(\)](#page-109-2) is used by the [CanDrv](#page-12-5) to inform [CanIf](#page-12-1) about the status of activation or deactivation of *Pretended Networking*

**[SWS\_CANIF\_00839]** d If [CanIf\\_CurrentIcomConfiguration\(\)](#page-109-2) is called, [CanIf](#page-12-1) shall call CanSM\_CurrentIcomConfiguration(ControllerId, Con-

<span id="page-109-1"></span>**[SWS\_CANIF\_00873]** d If [CanIf\\_CurrentIcomConfiguration\(\)](#page-109-2) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the

— AUTOSAR CONFIDENTIAL —

figurationId, Error) to inform [CanSM](#page-12-9) about current status of *ICOM*. c*()*

Error ICOM\_SWITCH\_E\_OK: No Error

<span id="page-109-2"></span>CAN controller, which informs about the Configura-

ICOM\_SWITCH\_E\_FAILED: Switch to requested

Document ID 012: AUTOSAR\_SWS\_CANInterface

Configuration failed. Severe Error.

IcomSwitch\_ErrorType Error

**[SWS\_CANIF\_00876]** d CanIf\_CurrentIcomConfiguration() shall be pre compile time configurable ON/OFF by the configuration parameter [CanIfPublicIcom-](#page-155-0)

Note: This section defines all interfaces, which are required to fulfill the core function-

Can\_GetControllerErrorState Can.h This service obtains the error state

Can\_GetControllerRxErrorCounter Can.h Returns the Rx error counter for a

— AUTOSAR CONFIDENTIAL —

of the CAN controller.

returned.

current bus state.

Document ID 012: AUTOSAR\_SWS\_CANInterface

CAN controller. This value might not be available for all CAN controllers, in which case E\_NOT\_OK would be

Please note that the value of the counter might not be correct at the moment the API returns it, because the Rx counter is handled asynchronously in hardware. Applications should not trust this value for any assumption about the

Note: [CanIf](#page-12-1) does not have scheduled functions or needs some.

In this chapter all interfaces required from other modules are listed.

*API function Header File Description*

[Support](#page-155-0). c*()*

<span id="page-110-0"></span>**8.5 Scheduled functions**

<span id="page-110-1"></span>**8.6 Expected interfaces**

<span id="page-110-2"></span>**8.6.1 Mandatory interfaces**

ality of the module.

111 of 212

**[SWS\_CANIF\_00040]** d

CAN controller. This value might not be available for all CAN controllers, in which case E\_NOT\_OK would be

Please note that the value of the counter might not be correct at the moment the API returns it, because the Tx counter is handled asynchronously in hardware. Applications should not trust this value for any assumption about the

gered state transitions of the CAN

pass a CAN message to CanDrv for

a callout has been configured then

enter a module local exclusive area.

occurred for the given controller.

have to reset.

the requested one.

Document ID 012: AUTOSAR\_SWS\_CANInterface

configuration of the CAN controller. Depending on necessary baud rate modifications the controller might

Configuration of a CAN controller to

returned.

current bus state.

transmission.

SchM\_<Mip>.h Invokes the SchM\_Enter function to

controller State machine.

this callout shall be called.

exit an exclusive area.

Can\_GetControllerTxErrorCounter Can.h Returns the Tx error counter for a

Can\_SetControllerMode Can.h This function performs software trig-

Can\_Write Can.h This function is called by CanIf to

Det\_ReportRuntimeError Det.h Service to report runtime errors. If

SchM\_Exit\_CanIf\_<ExclusiveArea> SchM\_<Mip>.h Invokes the SchM\_Exit function to

**Table 8.42: CanIf Mandatory Interfaces**

This section defines all interfaces, which are required to fulfill an optional functionality

Can\_CheckWakeup Can.h This function checks if a wakeup has

Can\_SetBaudrate Can.h This service shall set the baud rate

Can\_SetIcomConfiguration Can.h This service shall change the Icom

— AUTOSAR CONFIDENTIAL —

*API function Header File Description*

SchM\_Enter\_CanIf\_<Exclusive

<span id="page-111-0"></span>**8.6.2 Optional interfaces**

**[SWS\_CANIF\_00294]** d

of the module.

112 of 212

Area>

c*()*

lower layer communication interface

terface module confirms the transmission of a PDU, or the failure to

CanIf\_CheckTrcvWakeFlag API process end for the notified CAN

cate the CanIf\_ClearTrcvWufFlag API process end for the notified

the transceiver is running in PN

CanSM about a bus-off event on a certain CAN controller, which needs to be considered with the specified bus-off recovery handling for the im-

module about a CAN controller

change of the Icom Configuration of

module about a CAN transceiver

lower layer communication interface

terface module confirms the transmission of a PDU, or the failure to

wakeup flag from the transceiver

CANIF in case a wake up interrupt

Transceiver and returns it in param-

and returns it in OpMode.

Document ID 012: AUTOSAR\_SWS\_CANInterface

the value OpMode.

module.

transmit a PDU.

CanSM\_CanIf.h This callback function indicates the

Transceiver.

CanSM\_CanIf.h This callback function shall indi-

CAN Transceiver.

communication mode.

pacted CAN network.

mode change.

a CAN network.

mode change.

transmit a PDU.

hardware.

is detected.

eter Reason.

module.

CanNm\_RxIndication J1939Nm.h Indication of a received PDU from a

CanNm\_TxConfirmation J1939Nm.h The lower layer communication in-

CanSM\_ConfirmPnAvailability CanSM\_CanIf.h This callback function indicates that

CanSM\_ControllerBusOff CanSM\_CanIf.h This callback function notifies the

CanSM\_ControllerModeIndication CanSM\_CanIf.h This callback shall notify the CanSM

CanSM\_CurrentIcomConfiguration CanSM.h This service shall inform about the

CanSM\_TransceiverModeIndication CanSM\_CanIf.h This callback shall notify the CanSM

CanTp\_RxIndication J1939Nm.h Indication of a received PDU from a

CanTp\_TxConfirmation J1939Nm.h The lower layer communication in-

CanTrcv\_CheckWakeFlag CanTrcv.h Requests to check the status of the

CanTrcv\_CheckWakeup CanTrcv.h Service is called by underlying

CanTrcv\_GetBusWuReason CanTrcv.h Gets the wakeup reason for the

CanTrcv\_GetOpMode CanTrcv.h Gets the mode of the Transceiver

CanTrcv\_SetOpMode CanTrcv.h Sets the mode of the Transceiver to

— AUTOSAR CONFIDENTIAL —

CanSM\_CheckTransceiverWake

CanSM\_ClearTrcvWufFlagIndica-

FlagIndication

tion

events of the Transceiver according

lower layer communication interface

terface module confirms the transmission of a PDU, or the failure to

ager will stop the process during the WAKEUP VALIDATION state/sequence to wait for validation of the wakeup event.This API service is used to indicate to the ECU Manager module that the wakeup events indicated in the sources parameter

lower layer communication interface

terface module confirms the transmission of a PDU, or the failure to

lower layer communication interface

terface module confirms the transmission of a PDU, or the failure to

CAN frame. All received CAN frames that pass the hardware acceptance filter are reported, independent of the software filter configuration. Transmitted CAN frames are reported when the transmission

lower layer communication interface

terface module confirms the transmission of a PDU, or the failure to

lower layer communication interface

Document ID 012: AUTOSAR\_SWS\_CANInterface

to TrcvWakeupMode.

module.

rors.

transmit a PDU.

have been validated.

module.

module.

transmit a PDU.

transmit a PDU.

is confirmed.

transmit a PDU.

module.

module.

CanTrcv\_SetWakeupMode CanTrcv.h Enables, disables or clears wake-up

CanTSyn\_RxIndication CanTSyn.h Indication of a received PDU from a

CanTSyn\_TxConfirmation CanTSyn.h The lower layer communication in-

Det\_ReportError Det.h Service to report development er-

EcuM\_ValidateWakeupEvent EcuM.h After wakeup, the ECU State Man-

J1939Nm\_RxIndication J1939Nm.h Indication of a received PDU from a

J1939Nm\_TxConfirmation J1939Nm.h The lower layer communication in-

J1939Tp\_RxIndication J1939Nm.h Indication of a received PDU from a

J1939Tp\_TxConfirmation J1939Nm.h The lower layer communication in-

Mirror\_ReportCanFrame Mirror.h Reports a received or transmitted

PduR\_CanIfRxIndication PduR\_CanIf.h Indication of a received PDU from a

PduR\_CanIfTxConfirmation PduR\_CanIf.h The lower layer communication in-

Xcp\_CanIfRxIndication Xcp.h Indication of a received PDU from a

— AUTOSAR CONFIDENTIAL —

terface module confirms the transmission of a PDU, or the failure to

transmit a PDU.

Xcp\_CanIfTxConfirmation Xcp.h The lower layer communication in-

**Table 8.43: CanIf Optional Interfaces**

In this section all interfaces are listed, where the target function of any upper layer to be called has to be set up by configuration. These callback services are specified and implemented in the upper communication modules, which use [CanIf](#page-12-1) according to the AUTOSAR BSW architecture. The specific callback notification is specified in the

As far the interface name is not specified to be mandatory, no callback is performed, if no API name is configured. This section describes only the content of notification of

<User\_NotificationName> - This condition is applied for such interface services which will be implemented in the upper layer and called by [CanIf](#page-12-1). This condition displays the symbolic name of the functional group in a callback service in the corresponding upper layer module. Each upper layer module can define no, one or several callback services for the same functionality (i.e. *transmit confirmation*). The dispatch

corresponding SWS document (see [chapter](#page-14-0) [3](#page-14-0) ["Related documentation"](#page-14-0)).

the callback, the call context inside [CanIf](#page-12-1) and exact time by the call event.

The upper layer module provides the *Service ID* of the following functions.

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

**Parameters (in):** TxPduId ID of the SDU that is requested to be transmitted. **Parameters (inout):** PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where

— AUTOSAR CONFIDENTIAL —

buffer size in SduLengh.

copied SDU data in SduLength.

<span id="page-114-2"></span>the SDU data shall be copied, and the available

On return, the service will indicate the length of the

Document ID 012: AUTOSAR\_SWS\_CANInterface

*Syntax:* Std\_ReturnType <User\_TriggerTransmit>( PduIdType TxPduId, PduInfoType\* PduInfoPtr

c*()*

<span id="page-114-0"></span>**8.6.3 Configurable interfaces**

is ensured by the [L-SDU](#page-12-3) ID.

**[SWS\_CANIF\_00886]** d

<span id="page-114-1"></span>**8.6.3.1 <User\_TriggerTransmit>**

*Sync/Async:* Synchronous

**Parameters (out):** None

115 of 212

*Service name:* <User\_TriggerTransmit>

)

**Return value:** Std\_ReturnType E\_OK: SDU has been copied and SduLength indi-

*Description:* Within this API, the upper layer module (called module) shall check

**Table 8.44: <User\_TriggerTransmit>**

Note: This callback service is called by [CanIf](#page-12-1) and implemented in the corresponding

Note: The call context of [<User\\_TriggerTransmit>\(\)](#page-114-2) is either on interrupt level

**[SWS\_CANIF\_00888]** d Configuration of [<User\\_TriggerTransmit>\(\)](#page-114-2): The upper layer module, which provides the TriggerTransmit callback service, has to be configured by [CanIfTxPduUserTxConfirmationUL](#page-172-0) (see [CanIfTxPduUserTxCon](#page-172-0)[firmationUL](#page-172-0)). If no upper layer modules are configured, no TriggerTransmit callback service is executed and therefore *Trigger Transmit* functionality is not supported

**[SWS\_CANIF\_00889]** d Configuration of [<User\\_TriggerTransmit>\(\)](#page-114-2): The name of the API [<User\\_TriggerTransmit>\(\)](#page-114-2) which is called by [CanIf](#page-12-1) shall be configured for [CanIf](#page-12-1) by parameter [CanIfTxPduUserTriggerTransmitName](#page-171-0)

Note: If [CanIfTxPduTriggerTransmit](#page-169-2) is not specified or FALSE, no upper layer modules have to be configured for *Trigger Transmit*. Therefore, [<User\\_TriggerTransmit>\(\)](#page-114-2) will not be called and [CanIfTxPduUserTxConfir](#page-172-0)[mationUL](#page-172-0) as well as [CanIfTxPduUserTriggerTransmitName](#page-171-0) need not to be con-

**[SWS\_CANIF\_00890]** d Configuration of [<User\\_TriggerTransmit>\(\)](#page-114-2): If [CanI](#page-172-0)[fTxPduUserTxConfirmationUL](#page-172-0) is set to PDUR, [CanIfTxPduUserTrigger-](#page-171-0)

**[SWS\_CANIF\_00891]** d Configuration of [<User\\_TriggerTransmit>\(\)](#page-114-2): If [CanIfTxPduUserTxConfirmationUL](#page-172-0) is set to CDD, the name of the API [<User\\_TriggerTransmit>\(\)](#page-114-2) has to be configured via parameter [CanIfTxPdu-](#page-171-0)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

upper layer module. It is called in case of a *Trigger Transmit* request of [CanDrv](#page-12-5).

PduInfoPtr.

(interrupt mode) or on task level (polling mode).

(see [CanIfTxPduUserTriggerTransmitName](#page-171-0)). c*()*

[TransmitName](#page-171-0) must be PduR\_CanIfTriggerTransmit. c*()*

[UserTriggerTransmitName](#page-171-0). c*()*

*Available via:* configurable

c*()*

for that PDU. c*()*

figured.

116 of 212

cates the number of copied bytes.

pointer or point to invalid data.

whether the available data fits into the buffer size reported by PduInfoPtr- >SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL

<span id="page-116-0"></span>**8.6.3.2 <User\_TxConfirmation>**

*Sync/Async:* Synchronous

*Available via:* configurable

and [CanTp](#page-12-8), but not exclusive.

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

ecuted. c*()*

117 of 212

*Service name:* <User\_TxConfirmation>

)

*Syntax:* void <User\_TxConfirmation>(

<span id="page-116-1"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. **Parameters (in):** TxPduId ID of the PDU that has been transmitted.

result E\_OK: The PDU was transmitted.

*Description:* The lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

**Table 8.45: <User\_TxConfirmation>**

Note: This callback service is called by [CanIf](#page-12-1) and implemented in the corresponding

Note: This type of confirmation callback service is mainly designed for [PduR](#page-12-6), [CanNm](#page-12-7),

Note: The call context of [<User\\_TxConfirmation>\(\)](#page-116-1) is either on interrupt level

**[SWS\_CANIF\_00438]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-116-1): The upper layer module, which provides this callback service, has to be configured by [CanIfTx-](#page-172-0)[PduUserTxConfirmationUL](#page-172-0). If no upper layer modules are configured for *transmit confirmation* using [<User\\_TxConfirmation>\(\)](#page-116-1), no *transmit confirmation* is ex-

**[SWS\_CANIF\_00542]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-116-1): The name of the API [<User\\_TxConfirmation>\(\)](#page-116-1) which is called by [CanIf](#page-12-1) shall be configured

Note: If *transmit confirmations* are not necessary or no upper layer modules are configured for *transmit confirmations* and thus [<User\\_TxConfirmation>\(\)](#page-116-1) shall not be called, [CanIfTxPduUserTxConfirmationUL](#page-172-0) and [CanIfTxPduUserTxConfir-](#page-171-1)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

for [CanIf](#page-12-1) by parameter [CanIfTxPduUserTxConfirmationName](#page-171-1). c*()*

upper layer module. It is called in case of a *transmit confirmation* of [CanDrv](#page-12-5).

Note: Parameter TxPduId is derived from <User> configuration.

(interrupt mode) or on task level (polling mode).

[mationName](#page-171-1) need not to be configured.

E\_NOT\_OK: Transmission of the PDU failed.

<span id="page-116-2"></span>**[SWS\_CANIF\_00011]** d

**[SWS\_CANIF\_00439]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-116-1): If [CanIfTx-](#page-172-0)[PduUserTxConfirmationUL](#page-172-0) is set to PDUR, [CanIfTxPduUserTxConfirmation-](#page-171-1)

**[SWS\_CANIF\_00543]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-116-1): If [CanIfTx-](#page-172-0)[PduUserTxConfirmationUL](#page-172-0) is set to CAN\_NM, [CanIfTxPduUserTxConfirma-](#page-171-1)

If at least one [CanIf](#page-12-1) Tx [L-SDU](#page-12-3) is configured with CanNm\_TxConfirmation(), which means [CanIfTxPduUserTxConfirmationUL](#page-172-0) equals CAN\_NM, the [CanNm](#page-12-7) configuration parameter CANNM\_IMMEDIATE\_TXCONF\_ENABLED must be set to FALSE (for [CanNm](#page-12-7) related details see [\[4,](#page-14-5) Specification of CAN Network Management],

**[SWS\_CANIF\_00858]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-116-1): If [CanIfTx-](#page-172-0)[PduUserTxConfirmationUL](#page-172-0) is set to J1939NM, [CanIfTxPduUserTxConfirma-](#page-171-1)

**[SWS\_CANIF\_00544]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-116-1): If [CanIfTx-](#page-172-0)[PduUserTxConfirmationUL](#page-172-0) is set to J1939TP, [CanIfTxPduUserTxConfirma-](#page-171-1)

**[SWS\_CANIF\_00550]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-116-1): If [CanIfTx-](#page-172-0)[PduUserTxConfirmationUL](#page-172-0) is set to CAN\_TP, [CanIfTxPduUserTxConfirma-](#page-171-1)

**[SWS\_CANIF\_00556]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-116-1): If [CanIfTx-](#page-172-0)[PduUserTxConfirmationUL](#page-172-0) is set to XCP, [CanIfTxPduUserTxConfirmation-](#page-171-1)

**[SWS\_CANIF\_00551]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-116-1): If [CanIfTxPduUserTxConfirmationUL](#page-172-0) is set to CDD, the name of the API [<User\\_TxConfirmation>\(\)](#page-116-1) has to be configured via parameter [CanIfTxP-](#page-171-1)

**[SWS\_CANIF\_00879]** d Configuration of [<User\\_TxConfirmation>\(\)](#page-116-1): If [CanIfTx-](#page-172-0)[PduUserTxConfirmationUL](#page-172-0) is set to CAN\_TSYN, [CanIfTxPduUserTxConfirma-](#page-171-1)

[Name](#page-171-1) must be PduR\_CanIfTxConfirmation. c*()*

[tionName](#page-171-1) must be CanNm\_TxConfirmation. c*()*

[tionName](#page-171-1) must be J1939Nm\_TxConfirmation. c*()*

[tionName](#page-171-1) must be J1939Tp\_TxConfirmation. c*()*

[tionName](#page-171-1) must be CanTp\_TxConfirmation. c*()*

[Name](#page-171-1) must be Xcp\_CanIfTxConfirmation. c*()*

[tionName](#page-171-1) must be CanTSyn\_TxConfirmation. c*()*

[duUserTxConfirmationName](#page-171-1). c*()*

<span id="page-117-0"></span>**8.6.3.3 <User\_RxIndication>**

*Sync/Async:* Synchronous

*Service name:* <User\_RxIndication>

)

*Syntax:* void <User\_RxIndication>(

<span id="page-117-2"></span>PduIdType RxPduId,

const PduInfoType\* PduInfoPtr

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-117-1"></span>**[SWS\_CANIF\_00012]** d

118 of 212

Hint (Dependency to another module):

[SWS\_CANNM\_00284]).

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

*Description:* Indication of a received PDU from a lower layer communication interface

**Table 8.46: <User\_RxIndication>**

Note: This service indicates a successful *reception* of an *L-SDU* to the upper layer

Note: This callback service is called by [CanIf](#page-12-1) and implemented in the configured upper layer module (e.g. [PduR](#page-12-6), [CanNm](#page-12-7), [CanTp](#page-12-8), etc.) if configured accordingly (see [Can-](#page-179-0)

Note: Until [<User\\_RxIndication>\(\)](#page-117-2) returns, [CanIf](#page-12-1) will not access <PduInfoPtr>. The <PduInfoPtr> is only valid and can be used by upper layers, until the indication returns. [CanIf](#page-12-1) guarantees that the number of configured bytes for this

Note: The call context of [<User\\_RxIndication>\(\)](#page-117-2) is either on interrupt level (*inter-*

**[SWS\_CANIF\_00441]** d Configuration of [<User\\_RxIndication>\(\)](#page-117-2): The upper layer module, which provides this callback service, has to be configured by [CanI-](#page-179-0)

**[SWS\_CANIF\_00552]** d Configuration of [<User\\_RxIndication>\(\)](#page-117-2): The name of the API [<User\\_RxIndication>\(\)](#page-117-2) which will be called by [CanIf](#page-12-1) shall be configured

Note: If *receive indications* are not necessary or no upper layer modules are configured for *receive indications* and thus [<User\\_RxIndication>\(\)](#page-117-2) shall not be called, [Can-](#page-179-0)[IfRxPduUserRxIndicationUL](#page-179-0) and [CanIfRxPduUserRxIndicationName](#page-179-1) need

**[SWS\_CANIF\_00442]** d Configuration of [<User\\_RxIndication>\(\)](#page-117-2): If [CanIfRx-](#page-179-0)[PduUserRxIndicationUL](#page-179-0) is set to PDUR, [CanIfRxPduUserRxIndicationName](#page-179-1)

**[SWS\_CANIF\_00445]** d Configuration of [<User\\_RxIndication>\(\)](#page-117-2): If [CanIfRxP](#page-179-0)[duUserRxIndicationUL](#page-179-0) is set to CAN\_NM, [CanIfRxPduUserRxIndicationName](#page-179-1)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

for [CanIf](#page-12-1) by parameter [CanIfRxPduUserRxIndicationName](#page-179-1). c*()*

PduInfoPtr Contains the length (SduLength) of the received

PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this PDU.

**Parameters (in):** RxPduId ID of the received PDU.

module.

module after passing all filters and validation checks.

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*[\(SRS\\_Can\\_01003\)](#page-25-17)*

*Available via:* configurable

[IfRxPduUserRxIndicationUL](#page-179-0)).

*rupt mode*) or on task level (*polling mode*).

must be PduR\_CanIfRxIndication. c*()*

must be CanNm\_RxIndication. c*()*

[fRxPduUserRxIndicationUL](#page-179-0). c*()*

<PduInfoPtr> is valid.

not to be configured.

The value passed to CanNm via the API parameter CanNmRxPduId refers to the CanNm channel handle within the CanNm module (for [CanNm](#page-12-7) related details see [\[4,](#page-14-5) Specifica-

**[SWS\_CANIF\_00859]** d Configuration of [<User\\_RxIndication>\(\)](#page-117-2): If [CanIfRx-](#page-179-0)[PduUserRxIndicationUL](#page-179-0) is set to J1939NM, [CanIfRxPduUserRxIndication-](#page-179-1)

**[SWS\_CANIF\_00448]** d Configuration of [<User\\_RxIndication>\(\)](#page-117-2): If [CanIfRxP](#page-179-0)[duUserRxIndicationUL](#page-179-0) is set to CAN\_TP, [CanIfRxPduUserRxIndicationName](#page-179-1)

**[SWS\_CANIF\_00554]** d Configuration of [<User\\_RxIndication>\(\)](#page-117-2): If [CanIfRx-](#page-179-0)[PduUserRxIndicationUL](#page-179-0) is set to J1939TP, [CanIfRxPduUserRxIndication-](#page-179-1)

**[SWS\_CANIF\_00555]** d Configuration of [<User\\_RxIndication>\(\)](#page-117-2): If [CanIfRx-](#page-179-0)[PduUserRxIndicationUL](#page-179-0) is set to XCP, [CanIfRxPduUserRxIndicationName](#page-179-1)

**[SWS\_CANIF\_00557]** d Configuration of [<User\\_RxIndication>\(\)](#page-117-2): If [CanIfRxP](#page-179-0)[duUserRxIndicationUL](#page-179-0) is set to CDD the name of the API has to be configured via

**[SWS\_CANIF\_00880]** d Configuration of [<User\\_RxIndication>\(\)](#page-117-2): If [CanIfRxP](#page-179-0)[duUserRxIndicationUL](#page-179-0) is set to CAN\_TSYN, [CanIfRxPduUserRxIndication-](#page-179-1)

tion of CAN Network Management]).

must be CanTp\_RxIndication. c*()*

[Name](#page-179-1) must be J1939Nm\_RxIndication. c*()*

[Name](#page-179-1) must be J1939Tp\_RxIndication. c*()*

[Name](#page-179-1) must be CanTSyn\_RxIndication. c*()*

*Service name:* <User\_ValidateWakeupEvent>

)

*Syntax:* void <User\_ValidateWakeupEvent>(

*Sync/Async:* (defined within providing upper layer module) *Reentrancy:* (defined within providing upper layer module)

EcuM\_WakeupSourceType sources

**Parameters (in):** sources Validated CAN wakeup events. Every CAN con-

*Description:* This service indicates if a wake up event initiated from the wake up

Driver or CAN Transceiver Driver module is valid.

**Table 8.47: User\_ValidateWakeupEvent**

— AUTOSAR CONFIDENTIAL —

source.

source (CAN controller or transceiver) after a former request to the CAN

troller or CAN transceiver can be a separate wakeup

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-119-0"></span>**8.6.3.4 <User\_ValidateWakeupEvent>**

**[SWS\_CANIF\_00532]** d

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

120 of 212

*Available via:* configurable

parameter [CanIfRxPduUserRxIndicationName](#page-179-1). c*()*

must be Xcp\_CanIfRxIndication. c*()*

Note: This callback service is mainly implemented in and used by the *ECU State Man-*

Note: The [CanIf](#page-12-1) calls this callback service. It is implemented by the configured upper layer module. It is called only during the call of [CanIf\\_CheckValidation\(\)](#page-92-3) if a first CAN L-PDU reception event after a wake up event has been occurred at the

Note: The call context of <User\_ValidateWakeupEvent>() is either on interrupt

Note: The callback service <User\_ValidateWakeupEvent>() is in general re-

**[SWS\_CANIF\_00659]** d Configuration of <User\_ValidateWakeupEvent>(): If no validation is needed, this API can be omitted by disabling [CanIfPublicWake-](#page-159-0)

**[SWS\_CANIF\_00456]** d Configuration of <User\_ValidateWakeupEvent>(): The upper layer module which provides this callback service has to be configured by [Can-](#page-191-0)

• If no upper layer modules are configured for wake up notification using <User\_ValidateWakeupEvent>(), no wake up notification needs to be configured. [CanIfDispatchUserValidateWakeupEventUL](#page-191-0) needs not to be

• If wake up is not supported ([CanIfCtrlWakeupSupport](#page-194-1) and [CanIfTr](#page-199-0)[cvWakeupSupport](#page-199-0) equal FALSE, [CanIfDispatchUserValidateWakeu-](#page-191-0)

**[SWS\_CANIF\_00563]** d Configuration of <User\_ValidateWakeupEvent>(): If [CanIfDispatchUserValidateWakeupEventUL](#page-191-0) is set to ECUM, [CanIfDis](#page-191-1)[patchUserValidateWakeupEventName](#page-191-1) must be EcuM\_ValidateWakeupEvent.

**[SWS\_CANIF\_00564]** d Configuration of <User\_ValidateWakeupEvent>(): If [CanIfDispatchUserValidateWakeupEventUL](#page-191-0) is set to CDD the name of the API has to be configured via parameter [CanIfDispatchUserValidateWakeupEvent-](#page-191-1)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

entrant for multiple CAN Controller usage, but not for the same CAN Controller

*ager* module (see [\[13,](#page-14-14) Specification of ECU State Manager]).

level (interrupt mode) or on task level (polling mode).

[IfDispatchUserValidateWakeupEventUL](#page-191-0), but:

[pEventUL](#page-191-0) is not configurable.

<span id="page-120-0"></span>**8.6.3.5 <User\_ControllerBusOff>**

*Service name:* <User\_ControllerBusOff>

<span id="page-120-1"></span>**[SWS\_CANIF\_00014]** d

corresponding [CAN Controller](#page-12-2).

[upCheckValidSupport](#page-159-0). c*()*

configured.

c*()*

c*()*

[Name](#page-191-1). c*()*

121 of 212

c*()*

*Syntax:* void <User\_ControllerBusOff>(

)

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*[\(SRS\\_Can\\_01029\)](#page-25-18)*

module.

122 of 212

*Available via:* configurable

Specification of CAN State Manager]).

*sOff events* at [CAN Controller](#page-12-2).

[IfDispatchUserCtrlBusOffUL](#page-188-0). c*()*

(*interrupt mode*) or on task level (*polling mode*).

**Configuration of <User\_ControllerBusOff>()**

uint8 ControllerId

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

*Description:* This service indicates a bus-off event to the corresponding upper layer module (mainly the CAN State Manager module).

**Table 8.48: User\_ControllerBusOff**

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: This callback service is called by [CanIf](#page-12-1) and implemented by the configured upper layer module. It is called in case of a *BusOff notification* via [CanIf\\_ControllerBusOff\(\)](#page-103-3) of the [CanDrv](#page-12-5). The delivered parameter ControllerId of the service [CanIf\\_ControllerBusOff\(\)](#page-103-3) is passed to the upper layer

Note: The call context of <User\_ControllerBusOff>() is either on interrupt level

Note: The callback service <User\_ControllerBusOff>() is in general re-entrant

Note: Before re-initialization/restart during *BusOff recovery* is executed <User\_ControllerBusOff>() is performed only once in case of multiple *Bu-*

**[SWS\_CANIF\_00450]** d Configuration of <User\_ControllerBusOff>(): The upper layer module which provides this callback service has to be configured by [Can-](#page-188-0)

**[SWS\_CANIF\_00558]** d Configuration of <User\_ControllerBusOff>(): The name of the API <User\_ControllerBusOff>() which will be called by CanIf shall be configured for CanIf by parameter [CanIfDispatchUserCtrlBusOffName](#page-187-0). c*()*

**[SWS\_CANIF\_00524]** d Configuration of <User\_ControllerBusOff>(): At least one upper layer module and hence an API of <User\_ControllerBusOff>() has

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

for multiple [CAN Controller](#page-12-2) usage, but not for the same [CAN Controller](#page-12-2).

CAN controller, at which a BusOff occurred.

*Sync/Async:* (defined within providing upper layer module) *Reentrancy:* (defined within providing upper layer module)

mandatorily to be configured, which CanIf can call in case of an occurred call of

<span id="page-122-1"></span>**[SWS\_CANIF\_00559]** d Configuration of <User\_ControllerBusOff>(): If [Can-](#page-188-0)[IfDispatchUserCtrlBusOffUL](#page-188-0) is set to CAN\_SM, [CanIfDispatchUserCtrlBu-](#page-187-0)

<span id="page-122-2"></span>**[SWS\_CANIF\_00560]** d Configuration of <User\_ControllerBusOff>(): If [Can-](#page-188-0)[IfDispatchUserCtrlBusOffUL](#page-188-0) is set to CDD the name of the API has to be config-

**Parameters (in):** TransceiverId Abstract CanIf TransceiverId, which is assigned to a

ability.

*Description:* This service indicates that the CAN transceiver is running in PN commu-

**Table 8.49: User\_ConfirmPnAvailability**

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: The call context of <User\_ConfirmPnAvailability>() is either on interrupt

Note: The callback service <User\_ConfirmPnAvailability>() is in general re-

**[SWS\_CANIF\_00823]** d Configuration of <User\_ConfirmPnAvailability>(): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00753\]](#page-104-2)), has to be configurable by [CanIfDispatchUserConfirmPnAvailabilityUL](#page-187-1) if [CanIfPublicPn-](#page-156-2)

— AUTOSAR CONFIDENTIAL —

entrant for multiple CAN Controller usage, but not for the same CAN Controller

CAN transceiver, which was checked for PN avail-

Document ID 012: AUTOSAR\_SWS\_CANInterface

[CanIf\\_ControllerBusOff\(\)](#page-103-3). c*()*

<span id="page-122-0"></span>**8.6.3.6 <User\_ConfirmPnAvailability>**

*Service name:* <User\_ConfirmPnAvailability>

)

**[SWS\_CANIF\_00821]** d

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

*Available via:* configurable

Specification of CAN State Manager]).

[Support](#page-156-2) equals True. c*()*

123 of 212

[sOffName](#page-187-0) must be CanSM\_ControllerBusOff. c*()*

ured via parameter [CanIfDispatchUserCtrlBusOffName](#page-187-0). c*()*

*Syntax:* void <User\_ConfirmPnAvailability>( uint8 TransceiverId

*Sync/Async:* (defined within providing upper layer module) *Reentrancy:* (defined within providing upper layer module)

nication mode.

level (interrupt mode) or on task level (polling mode).

**[SWS\_CANIF\_00824]** d Configuration of <User\_ConfirmPnAvailability>(): The name of <User\_ConfirmPnAvailability>() shall be configurable by [Can-](#page-186-0)[IfDispatchUserConfirmPnAvailabilityName](#page-186-0) if [CanIfPublicPnSupport](#page-156-2)

**[SWS\_CANIF\_00825]** d Configuration of <User\_ConfirmPnAvailability>(): It shall be configurable by [CanIfPublicPnSupport](#page-156-2), if [CanIf](#page-12-1) supports this service

**[SWS\_CANIF\_00826]** d Configuration of <User\_ConfirmPnAvailability>(): If [CanIfDispatchUserConfirmPnAvailabilityUL](#page-187-1) is set to CAN\_SM, [CanIfDispatchUserConfirmPnAvailabilityName](#page-186-0) must be

**[SWS\_CANIF\_00827]** d Configuration of <User\_ConfirmPnAvailability>(): If [CanIfDispatchUserConfirmPnAvailabilityUL](#page-187-1) is set to CDD, the name of the service has to be configurable via parameter [CanIfDispatchUserConfirmP-](#page-186-0)

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId, for which this func-

*Description:* This service indicates that the CAN transceiver has cleared the WufFlag.

**Table 8.50: <User\_ClearTrcvWufFlagIndication>**

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: The call context of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-123-1) is either on

Note: The callback service [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-123-1) is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

interrupt level (interrupt mode) or on task level (polling mode).

<span id="page-123-1"></span>tion was called.

This function is called in CanIf\_ClearTrcvWufFlagIndication.

equals True. c*()*

(False: not supported, True: supported) c*()*

CanSM\_ConfirmPnAvailability. c*()*

<span id="page-123-0"></span>**8.6.3.7 <User\_ClearTrcvWufFlagIndication>**

)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* configurable

Specification of CAN State Manager]).

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

124 of 212

*Service name:* <User\_ClearTrcvWufFlagIndication>

*Syntax:* void <User\_ClearTrcvWufFlagIndication>( uint8 TransceiverId

[nAvailabilityName](#page-186-0). c*()*

**[SWS\_CANIF\_00788]** d

**[SWS\_CANIF\_00794]** d Configuration of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-123-1): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00757\]](#page-105-2)), has to be configurable by [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-186-1) if

**[SWS\_CANIF\_00795]** d Configuration of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-123-1): The name of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-123-1) shall be configurable by [CanIfDispatchUserClearTrcvWufFlagIndicationName](#page-185-0) if [CanIfPublicPn-](#page-156-2)

**[SWS\_CANIF\_00796]** d Configuration of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-123-1): It shall be configurable by [CanIfPublicPnSupport](#page-156-2), if [CanIf](#page-12-1) supports this service

**[SWS\_CANIF\_00797]** d Configuration of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-123-1): If [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-186-1) is set to CAN\_SM, [CanIfDispatchUserClearTrcvWufFlagIndicationName](#page-185-0) must be

**[SWS\_CANIF\_00798]** d Configuration of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-123-1): If [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-186-1) is set to CDD, the name of the service has to be configurable via parameter [CanIfDispatchUserClearTr-](#page-185-0)

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId, for which this func-

*Description:* This service indicates that the wake up flag in the CAN transceiver is set.

**Table 8.51: <User\_CheckTrcvWakeFlagIndication>**

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-124-1"></span>tion was called.

This function is called in CanIf\_CheckTrcvWakeFlagIndication.

[CanIfPublicPnSupport](#page-156-2) equals True. c*()*

(False: not supported, True: supported) c*()*

CanSM\_ClearTrcvWufFlagIndication. c*()*

<span id="page-124-0"></span>**8.6.3.8 <User\_CheckTrcvWakeFlagIndication>**

)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* configurable

Specification of CAN State Manager]).

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

125 of 212

*Service name:* <User\_CheckTrcvWakeFlagIndication>

*Syntax:* void <User\_CheckTrcvWakeFlagIndication>( uint8 TransceiverId

[cvWufFlagIndicationName](#page-185-0). c*()*

**[SWS\_CANIF\_00814]** d

[Support](#page-156-2) equals True. c*()*

Note: The call context of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-124-1) is either on

Note: The callback service [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-124-1) is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

**[SWS\_CANIF\_00800]** d Configuration of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-124-1): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00759\]](#page-106-2)), has to be configurable by [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-184-0) if

**[SWS\_CANIF\_00801]** d Configuration of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-124-1): The name of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-124-1) shall be configurable by [CanIfDispatchUserCheckTrcvWakeFlagIndicationName](#page-184-1) if [CanIfPub-](#page-156-2)

**[SWS\_CANIF\_00802]** d Configuration of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-124-1): It shall be configurable by [CanIfPublicPnSupport](#page-156-2), if [CanIf](#page-12-1) supports this service

**[SWS\_CANIF\_00803]** d Configuration of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-124-1): If [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-184-0) is set to CAN\_SM, [CanIfDispatchUserCheckTrcvWakeFlagIndicationName](#page-184-1) must

**[SWS\_CANIF\_00804]** d Configuration of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-124-1): If [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-184-0) is set to CDD, the name of the service has to be configurable via parameter [CanIfDis-](#page-184-1)

Can\_ControllerStateType ControllerMode

**Parameters (in):** ControllerId Abstracted CanIf ControllerId which is assigned to a

*Description:* This service indicates a CAN controller state transition to the correspond-

— AUTOSAR CONFIDENTIAL —

occurred. ControllerMode Notified CAN controller mode

ing upper layer module (mainly the CAN State Manager module).

<span id="page-125-1"></span>CAN controller, at which a controller state transition

Document ID 012: AUTOSAR\_SWS\_CANInterface

interrupt level (interrupt mode) or on task level (polling mode).

[CanIfPublicPnSupport](#page-156-2) equals True. c*()*

(False: not supported, True: supported) c*()*

<span id="page-125-0"></span>**8.6.3.9 <User\_ControllerModeIndication>**

)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

126 of 212

*Available via:* configurable

*Service name:* <User\_ControllerModeIndication>

**[SWS\_CANIF\_00687]** d

be CanSM\_CheckTrcvWakeFlagIndication. c*()*

[patchUserCheckTrcvWakeFlagIndicationName](#page-184-1). c*()*

*Syntax:* void <User\_ControllerModeIndication>( uint8 ControllerId,

[licPnSupport](#page-156-2) equals True. c*()*

**Table 8.52: <User\_ControllerModeIndication>**

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: The [CanIf](#page-12-1) calls this callback service. It is implemented by the configured upper layer module. It is called in case of a *state transition notification* via [CanIf\\_ControllerModeIndication\(\)](#page-107-2) of the [CanDrv](#page-12-5). The delivered parameter ControllerId of the service [CanIf\\_ControllerModeIndication\(\)](#page-107-2) is passed to the upper layer module. The delivered parameter ControllerMode of the service [CanIf\\_ControllerModeIndication\(\)](#page-107-2) is mapped to the appropriate parameter

Note: The call context of [<User\\_ControllerModeIndication>\(\)](#page-125-1) is on task level

Note: The callback service [<User\\_ControllerModeIndication>\(\)](#page-125-1) is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

**[SWS\_CANIF\_00689]** d Configuration of [<User\\_ControllerModeIndication>\(\)](#page-125-1): The upper layer module which provides this callback service has to be configured by

**[SWS\_CANIF\_00690]** d Configuration of [<User\\_ControllerModeIndication>\(\)](#page-125-1): The name of [<User\\_ControllerModeIndication>\(\)](#page-125-1) which is called by [CanIf](#page-12-1) shall be configured for [CanIf](#page-12-1) by parameter [CanIfDispatchUserCtrlModeIndi](#page-188-1)[cationName](#page-188-1). This is only necessary if *state transition notifications* are configured via

<span id="page-126-1"></span>**[SWS\_CANIF\_00691]** d Configuration of [<User\\_ControllerModeIndication>\(\)](#page-125-1): If [CanIfDispatchUserCtrlModeIndicationUL](#page-189-0) is set to CAN\_SM, [CanIfDispatchUserCtrlModeIndicationName](#page-188-1) must be

<span id="page-126-2"></span>**[SWS\_CANIF\_00692]** d Configuration of [<User\\_ControllerModeIndication>\(\)](#page-125-1): If [CanIfDispatchUserCtrlModeIndicationUL](#page-189-0) is set to CDD the name of the function has to be configured via parameter [CanIfDispatchUserCtrlModeIndi-](#page-188-1)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

Note: The upper layer module provides the Service ID.

[CanIfDispatchUserCtrlModeIndicationUL](#page-189-0). c*()*

[CanIfDispatchUserCtrlModeIndicationUL](#page-189-0). c*()*

CanSM\_ControllerModeIndication. c*()*

<span id="page-126-0"></span>**8.6.3.10 <User\_TrcvModeIndication>**

ControllerMode of [<User\\_ControllerModeIndication>\(\)](#page-125-1).

Note: For different upper layer users different service names shall be used.

Specification of CAN State Manager]).

c*()*

(polling mode).

[cationName](#page-188-1). c*()*

127 of 212

**[SWS\_CANIF\_00693]** d

<span id="page-127-0"></span>a CAN transceiver, at which a transceiver state tran-

*Service name:* <User\_TrcvModeIndication>

)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

c*()*

c*()*

128 of 212

*Available via:* configurable

Specification of CAN State Manager]).

*Syntax:* void <User\_TrcvModeIndication>(

Note: The upper layer module provides the Service ID.

TransceiverMode of [<User\\_TrcvModeIndication>\(\)](#page-127-0).

• The [CanTrcv](#page-12-14) must be initialized after *Power ON*.

age, but not for the same [CAN Transceiver](#page-12-14).

[IfDispatchUserTrcvModeIndicationUL](#page-190-0), but:

• The call context is either on task level (*polling mode*).

Note: For different upper layer users different service names shall be used.

**[SWS\_CANIF\_00694]** d Caveats of [<User\\_TrcvModeIndication>\(\)](#page-127-0):

uint8 TransceiverId,

CanTrcv\_TrcvModeType TransceiverMode

**Parameters (in):** TransceiverId Abstracted CanIf TransceiverId which is assigned to

TransceiverMode Notified CAN transceiver mode

*Description:* This service indicates a CAN transceiver state transition to the corre-

**Table 8.53: <User\_TrcvModeIndication>**

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: The [CanIf](#page-12-1) calls this callback service. It is implemented by the configured upper layer module. It is called in case of a *state transition notification* via [CanIf\\_TrcvModeIndication\(\)](#page-108-1) of the [CanTrcv](#page-12-14). The delivered parameter Transceiver of the service [CanIf\\_TrcvModeIndication\(\)](#page-108-1) is mapped (as configured) to the appropriate parameter TransceiverId which will be passed to the upper layer module. The delivered parameter TransceiverMode of the service [CanIf\\_TrcvModeIndication\(\)](#page-108-1) is mapped to the appropriate parameter

• This callback service is in general re-entrant for multiple [CAN Transceiver](#page-12-14) us-

**[SWS\_CANIF\_00695]** d Configuration of [<User\\_TrcvModeIndication>\(\)](#page-127-0): The upper layer module which provides this callback service has to be configured by [Can-](#page-190-0)

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

sition occurred.

sponding upper layer module (mainly the CAN State Manager module).

• If no upper layer modules are configured for *transceiver mode indications* using [<User\\_TrcvModeIndication>\(\)](#page-127-0), no *transceiver mode indication* needs to be configured. [CanIfDispatchUserTrcvModeIndicationUL](#page-190-0) needs not to be

• If transceivers are not supported ([CanIfTrcvDrvCfg](#page-197-1) is not configured, [Can-](#page-190-0)

If no upper layer modules are configured for *state transition notifications* using [<User\\_TrcvModeIndication>\(\)](#page-127-0), no *state transition notification* needs to be con-

**[SWS\_CANIF\_00696]** d Configuration of [<User\\_TrcvModeIndication>\(\)](#page-127-0): The name of [<User\\_TrcvModeIndication>\(\)](#page-127-0) which will be called by [CanIf](#page-12-1) shall be configured for [CanIf](#page-12-1) by parameter [CanIfDispatchUserTrcvModeIndication-](#page-189-1)[Name](#page-189-1). This is only necessary if *state transition notifications* are configured via [Can-](#page-190-0)

<span id="page-128-0"></span>**[SWS\_CANIF\_00697]** d Configuration of [<User\\_TrcvModeIndication>\(\)](#page-127-0): If [CanIfDispatchUserTrcvModeIndicationUL](#page-190-0) is set to CAN\_SM, [CanIfDispatchUserTrcvModeIndicationName](#page-189-1) must be

<span id="page-128-1"></span>**[SWS\_CANIF\_00698]** d Configuration of [<User\\_TrcvModeIndication>\(\)](#page-127-0): If [Can-](#page-190-0)[IfDispatchUserTrcvModeIndicationUL](#page-190-0) is set to CDD the name of the API has to be configured via parameter [CanIfDispatchUserTrcvModeIndicationName](#page-189-1).

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

[IfDispatchUserTrcvModeIndicationUL](#page-190-0) is not configurable.

[IfDispatchUserTrcvModeIndicationUL](#page-190-0). c*()*

CanSM\_TransceiverModeIndication. c*()*

configured.

c*()*

c*()*

129 of 212

figured.

> «Peripheral» CanController

Copy L-PDU into CAN Hardware() Copy L-PDU into CAN Hardware()

<span id="page-129-0"></span>**9 Sequence diagrams**

CanIf User «module»

[CAN controller hardware object is free]

[CAN controller hardware object is busy]

**E\_OK from Can\_Write**

**CAN\_BUSY from Can\_Write**

**service**

**service**

130 of 212

alt CAN Controller

SchM

CanIf\_Transmit()

**Activity Description**

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

<span id="page-129-1"></span>**9.1 Transmit request (single CAN Driver)**

The following sequence diagrams show the interactions between [CanIf](#page-12-1) and [CanDrv](#page-12-5).

«module» CanIf

const Can\_PduType\*)

Can\_Write()

Can\_Write()

**Figure 9.1: Transmission request with a single CAN Driver**

**Transmission request** The upper layer initiates a transmit request via the service

**Start transmission** [CanIf\\_Transmit\(\)](#page-77-2) requests a transmission and calls the

**Hardware request** Can\_Write() writes all [L-PDU](#page-12-4) data in the [CAN Hardware](#page-12-22) (if it is

returns CAN\_BUSY to [CanIf](#page-12-1). **Copying into the buffer** The [L-PDU](#page-12-4) of the rejected transmit request will be inserted in the

— AUTOSAR CONFIDENTIAL —

**E\_OK from [CanIf](#page-12-1)** [CanIf\\_Transmit\(\)](#page-77-2) returns E\_OK to the upper layer.

\*SduDataPtr.

the [HTH](#page-12-17).

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Insert L-PDU in transmit buffer()

[CanIf\\_Transmit\(\)](#page-77-2). The parameter CanTxPduId identifies the

The second parameter \*PduInfoPtr is a pointer on the structure

[CanDrv](#page-12-5) service Can\_Write() with corresponding processing of

If [CanDrv](#page-12-5) detects, there are no free hardware objects available, it

Document ID 012: AUTOSAR\_SWS\_CANInterface

transmit buffer of [CanIf](#page-12-1) until the next transmit confirmation.

requested [L-SDU](#page-12-3). The service performs following steps:

• definition of the [CAN Controller](#page-12-2) to be used

with transmit [L-SDU](#page-12-3) related data such as SduLength and

free) and sets the hardware request for transmission.

Can\_Write() returns E\_OK to [CanIf\\_Transmit\(\)](#page-77-2).

• validation of the input parameter

«module» Can

> Can\_99\_Ext2: Can

«Peripheral» CanController B: CanController

Copy L-PDU in CAN Hardware B()

Copy L-PDU in CAN Hardware B()

<span id="page-130-0"></span>**9.2 Transmit request (multiple CAN Drivers)**

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const Can\_PduType\*)

Can\_Write()

Can\_Write()

CanIf

const Can\_PduType\*)

Can\_Write()

Can\_Write()

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Insert L-PDU in transmit buffer()

**Figure 9.2: Transmission request with multiple CAN Drivers**

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Can\_99\_Ext1: Can

Insert L-PDU in transmit buffer()

«Peripheral» CanController A: CanController

Copy L-PDU in CAN Hardware A()

Copy L-PDU in CAN Hardware A()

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

131 of 212

CanIf\_Transmit()

**Activity Description**

**E\_OK from Can\_Write**

**CAN\_BUSY from Can\_Write**

Second transmit request:

**E\_OK from Can\_Write**

**CAN\_BUSY from Can\_Write**

**service**

**service**

132 of 212

**Activity Description**

**service**

**service**

**Transmission request A** The upper layer initiates a transmit request via the service

Can\_99\_Ext1)

**Start transmission** [CanIf\\_Transmit\(\)](#page-77-2) requests a transmission and calls the

**Hardware request** Can\_Write\_99\_Ext1() writes all [L-PDU](#page-12-4) data in the [CAN](#page-12-22)

request for transmission.

**E\_OK from [CanIf](#page-12-1)** [CanIf\\_Transmit\(\)](#page-77-2) returns E\_OK to the upper layer.

**Transmission request B** The upper layer initiates a transmit request via the service

Can\_99\_Ext2)

**Start transmission** [CanIf\\_Transmit\(\)](#page-77-2) starts a transmission and calls the [CanDrv](#page-12-5)

**Copying into the buffer** The [L-PDU](#page-12-4) of the rejected transmit request will be inserted in the

— AUTOSAR CONFIDENTIAL —

**Hardware request** Can\_Write\_99\_Ext2() writes all [L-PDU](#page-12-4) data in the [CAN](#page-12-22)

request for transmission.

**E\_OK from [CanIf](#page-12-1)** [CanIf\\_Transmit\(\)](#page-77-2) returns E\_OK to the upper layer.

corresponding processing of the [HTH](#page-12-17).

\*SduDataPtr.

**Copying into the buffer** The [L-PDU](#page-12-4) of the rejected transmit request will be inserted in the

corresponding processing of the [HTH](#page-12-17).

\*SduDataPtr.

[CanIf\\_Transmit\(\)](#page-77-2). The parameter CanTxPduId identifies the

• definition of the [CAN Controller](#page-12-2) to be used (here:

with transmit [L-SDU](#page-12-3) related data such as SduLength and

[CanDrv](#page-12-5) Can\_99\_Ext1 service Can\_Write\_99\_Ext1() with

[Hardware](#page-12-22) of Controller A (if it is free) and sets the hardware

If [CanDrv](#page-12-5) Can\_99\_Ext1 detects, there are no free hardware

transmit buffers of [CanIf](#page-12-1) until the next transmit confirmation.

[CanIf\\_Transmit\(\)](#page-77-2). The parameter CanTxPduId identifies the

• definition of the [CAN Controller](#page-12-2) to be used (here:

with transmit [L-SDU](#page-12-3) related data such as SduLength and

[Hardware](#page-12-22) of Controller B (if it is free) and sets the hardware

If [CanDrv](#page-12-5) Can\_99\_Ext2 detects, there are no free hardware

transmit buffers of [CanIf](#page-12-1) until the next transmit confirmation.

Document ID 012: AUTOSAR\_SWS\_CANInterface

objects available, it returns CAN\_BUSY to [CanIf](#page-12-1).

Can\_Write\_99\_Ext2() returns E\_OK to [CanIf\\_Transmit\(\)](#page-77-2).

Can\_99\_Ext2 service Can\_Write\_99\_Ext2() with

The second parameter \*PduInfoPtr is a pointer on the structure

requested [L-SDU](#page-12-3). The service performs following steps:

• validation of the input parameter

objects available, it returns CAN\_BUSY to [CanIf](#page-12-1).

Can\_Write\_99\_Ext1() returns E\_OK to [CanIf\\_Transmit\(\)](#page-77-2).

The second parameter \*PduInfoPtr is a pointer on the structure

requested [L-SDU](#page-12-3). The service performs following steps:

• validation of the input parameter

Transmit Interrupt()

Transmit Interrupt

()

CanController

«module» Can

the receiving [CAN Controller](#page-12-2) and triggers the transmit interrupt.

parameter CanTxPduId specifies the [L-PDU](#page-12-4) previously sent by

[CanDrv](#page-12-5) must store the all in [HTHs](#page-12-17) pending [L-PDU](#page-12-4) Ids in an array organized per [HTH](#page-12-17) to avoid new search of the [L-PDU](#page-12-4) ID for call of

[<User\\_TxConfirmation>\(id, E\\_OK\)](#page-116-1). It signals a successful

<span id="page-132-0"></span>**9.3 Transmit confirmation (interrupt mode)**

<User\_TxConfirmation>(PduIdType, Std\_ReturnType)

<User\_TxConfirmation>()

**Activity Description**

133 of 212

«module» CanIf

CanIf User «Peripheral»

CanIf\_TxConfirmation()

**Figure 9.3: Transmit confirmation interrupt driven**

**Transmit interrupt** The acknowledged CAN frame signals a successful transmission to

**Confirmation to [CanIf](#page-12-1)** [CanDrv](#page-12-5) calls the service [CanIf\\_TxConfirmation\(\)](#page-101-3). The

[CanIf\\_TxConfirmation\(\)](#page-101-3). **Confirmation to upper layer** Calling of the corresponding upper layer confirmation service

[L-SDU](#page-12-3) transmission to the upper layer.

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

Can\_Write().

CanIf\_TxConfirmation(PduIdType)

> Check for pending TX confirmations()

Check for pending TX confirmations()

«Peripheral» CanController

«module» Can

CanIf\_TxConfirmation()

Can\_MainFunction\_Write() checks the underlying [CAN](#page-12-2) [Controller](#page-12-2)(s) about pending transmit confirmations of

parameter CanTxPduId specifies the [L-PDU](#page-12-4) previously sent by

[CanDrv](#page-12-5) must store the all in [HTHs](#page-12-17) pending [L-PDU](#page-12-4) Ids in an array organized per [HTH](#page-12-17) to avoid new search of the [L-PDU](#page-12-4) ID for call of

[<User\\_TxConfirmation>\(id, E\\_OK\)](#page-116-1). It signals a successful

Document ID 012: AUTOSAR\_SWS\_CANInterface

CanIf\_TxConfirmation(PduIdType)

<span id="page-133-0"></span>**9.4 Transmit confirmation (polling mode)**

<User\_TxConfirmation>()

<User\_TxConfirmation>(PduIdType, Std\_ReturnType)

Can\_MainFunction\_Write()

Can\_MainFunction\_Write()

Scheduler.

Can\_Write().

**Figure 9.4: Transmit confirmation polling driven**

**Cyclic Task [CanDrv](#page-12-5)** The service Can\_MainFunction\_Write() is called by the BSW

[CanIf\\_TxConfirmation\(\)](#page-101-3). **Confirmation to upper layer** Calling of the corresponding upper layer confirmation service

[L-SDU](#page-12-3) transmission to the upper layer.

— AUTOSAR CONFIDENTIAL —

previously succeeded transmit events. **Transmit Confirmation** The acknowledged CAN frame signals a successful transmission to the sending [CAN Controller](#page-12-2). **Confirmation to [CanIf](#page-12-1)** [CanDrv](#page-12-5) calls the service [CanIf\\_TxConfirmation\(\)](#page-101-3). The

«module» CanIf

CanIf User

alt Pending Tx confirmation [Tx confirmation is pending ]

[No Tx confirmation is pending]

**Activity Description**

**Check for pending transmit**

**confirmations**

134 of 212

BSW Scheduler

loop Cyclic Task of Interface

«module» Can

> Write L-PDU into CAN Hardware()

Transmit Confirmation Interrupt()

Write L-PDU into CAN Hardware()

Transmit Confirmation Interrupt()

CanIf\_TxConfirmation()

receiving [CAN Controller](#page-12-2) and triggers transmit interrupt.

CanTxPduId specifies the [L-PDU](#page-12-4) previously transmitted by Can\_Write(). [CanDrv](#page-12-5) must store the all in [HTHs](#page-12-17) pending [L-PDU](#page-12-4) Ids in an array organized per [HTH](#page-12-17) to avoid new search of the

In case of pending [L-PDUs](#page-12-4) in the transmit buffers the highest priority order the latest [L-PDU](#page-12-4) is requested for transmission by Can\_Write(). It signals a successful [L-PDU](#page-12-4) transmission to the upper layer. Thus Can\_Write() can be called re-entrant.

The [L-PDU](#page-12-4) pending for transmission is removed from the

Calling of the corresponding upper layer confirmation service [<User\\_TxConfirmation>\(id, E\\_OK\)](#page-116-1). It signals a successful

Document ID 012: AUTOSAR\_SWS\_CANInterface

[L-PDU](#page-12-4) ID for call of [CanIf\\_TxConfirmation\(\)](#page-101-3).

**Figure 9.5: Transmit confirmation with buffering**

**Transmit interrupt** Acknowledged CAN frame signals successful transmission to

**Confirmation to [CanIf](#page-12-1)** [CanDrv](#page-12-5) calls service [CanIf\\_TxConfirmation\(\)](#page-101-3). Parameter

**Check of transmit buffers** The transmit buffers of [CanIf](#page-12-1) checked, whether a pending [L-PDU](#page-12-4)

transmission buffers by [CanIf](#page-12-1).

[L-SDU](#page-12-3) transmission to the upper layer.

— AUTOSAR CONFIDENTIAL —

is stored or not.

Remove L-PDU successfully requested for transmission from transmit buffer()

Can\_Write()

check transmit buffers for other pending L-PDU()

CanIf\_TxConfirmation(PduIdType)

«Peripheral» CanController

<span id="page-134-0"></span>**9.5 Transmit confirmation (with buffering)**

«module» SchM

alt Transmit Buffering [Buffer is filled]

[Buffer is empty]

<User\_TxConfirmation>()

**Activity Description**

**Transmit request passed to**

**Remove transmitted [L-PDU](#page-12-4) from transmit buffers**

**Confirmation to the upper**

**[CanDrv](#page-12-5)**

**layer**

135 of 212

<User\_TxConfirmation>(PduIdType, Std\_ReturnType)

CanIf User

«module» CanIf

Can\_Write(Std\_ReturnType,

Can\_HwHandleType, const Can\_PduType\*)

> «module» Can

 

<span id="page-135-0"></span>**9.6 Trigger Transmit Request**

Copy L-Pdu into CAN hardware

Copy L-PDU into CAN hardware

CanIfUser «module»

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

> alt Controller HW Status [Controller HW object free]

<CanIfUser>\_CanIfTriggerTransmit(Std\_ReturnType,

PduIdType, PduInfoType\*)

[Controller HW object busy]

CanIf\_Transmit()

**Figure 9.6: Trigger Transmit Request**

— AUTOSAR CONFIDENTIAL —

CanIf

- 

Can\_Write(Std\_ReturnType,

Can\_HwHandleType, const Can\_PduType\*)

CanIf\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

> -

 

Can\_Write()

CanIf\_TriggerTransmit()

Can\_Write()

Document ID 012: AUTOSAR\_SWS\_CANInterface

«peripheral» CanController

**Activity Description**

**E\_OK from Can\_Write()**

**Queuing of transmission**

**service**

**request**

137 of 212

**CAN\_BUSY from Can\_Write() service**

**Transmission request** The upper layer initiates a transmit request via the service

**Start transmission** [CanIf\\_Transmit\(\)](#page-77-2) requests a transmission and calls the

**Trigger transmission** If the CAN hardware is free Can\_Write() requests the SDU data

returns CAN\_BUSY to [CanIf](#page-12-1).

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

confirmation.

**E\_OK from [CanIf](#page-12-1)** [CanIf\\_Transmit\(\)](#page-77-2) returns E\_OK to the upper layer.

the [HTH](#page-12-17).

[CanIf\\_Transmit\(\)](#page-77-2). The parameter CanTxPduId identifies the

The second parameter \*PduInfoPtr is a pointer to the structure with the size (SduLength) of the [L-SDU](#page-12-3) to be transmitted. The actual SDU data has not been passed by the upper layer. Hence,

[CanDrv](#page-12-5) service Can\_Write() with corresponding processing of

from [CanIf](#page-12-1) by its service [CanIf\\_TriggerTransmit\(\)](#page-100-2) passing the [L-SDUs](#page-12-3) corresponding ID and a pointer to the CAN hardware's

corresponding upper layer (CanIfUser). [CanIf](#page-12-1) passes the buffer pointer received by [CanDrv](#page-12-5). The CanIfUser finally copies the SDU data to the buffer provided by [CanIf](#page-12-1) (the CAN hardware buffer) and returns status and number of bytes effectively written.

If [CanDrv](#page-12-5) detects, there are no free hardware objects available, it

The [Transmit Request](#page-13-0) for the [L-PDU](#page-12-4), which has been rejected

buffer. [CanIf](#page-12-1) forwards the trigger transmit request to the

Can\_Write() returns E\_OK to [CanIf\\_Transmit\(\)](#page-77-2).

by [CanDrv](#page-12-5), is queued by [CanIf](#page-12-1) until the next transmit

requested [L-SDU](#page-12-3). The service performs following steps:

• definition of the [CAN Controller](#page-12-2) to be used

• validation of the input parameter

the pointer \*SduDataPtr points to NULL.

CanController

Invalidation of hardware object()

Receive Interrupt()

Invalidation of hardware object()

Copy received L-PDU into temporary buffer() Copy received L-PDU into temporary buffer()

> Receive Interrupt()

The CPU ([CanDrv](#page-12-5)) get exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data

Validation of hardware object()

Validation of hardware object()

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-137-0"></span>**9.7 Receive indication (interrupt mode)**

--

alt Temporary buffer usage

**Invalidation of CAN hardware object, provide CPU access to CAN**

**mailbox**

138 of 212

-

-

[Temp. buffer used = Data normalization necessary]

[Temp. buffer not used = Data normalization not necessary]

<User\_RxIndication>()

**Activity Description**

  -

<User\_RxIndication>(PduIdType, const PduInfoType\*)

-

-

«module» CanIf

CanIf User «Peripheral»

alt Temporary buffer usage

-

 ! -

const PduInfoType\*)

Copy Data()

Copy Data()

 - --

Copy Data()

Copy Data()

CanIf\_RxIndication()

**Figure 9.7: Receive indication interrupt driven**

— AUTOSAR CONFIDENTIAL —

**Receive Interrupt** The [CAN Controller](#page-12-2) indicates a successful reception and triggers a receive interrupt.

were received.

"

[CAN L-PDU ID was found]: Data Length Check (optional)

CanIf\_RxIndication(const Can\_HwType\*,

Software filtering (optional) and L-PDU assignment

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

139 of 212

necessary. **Indication to [CanIf](#page-12-1)** The reception is indicated to [CanIf](#page-12-1) by calling of

located in [CanDrv](#page-12-5). Each [CanDrv](#page-12-5) owns such a temporary buffer for every [Physical Channel](#page-13-6) only if normalizing of the data is

[CanIf\\_RxIndication\(\)](#page-102-4). The [HRH](#page-12-18) specifies the CAN RAM [Hardware Object](#page-13-2) and the corresponding [CAN Controller](#page-12-2), which contains the received [L-PDU](#page-12-4). The temporary buffer is referenced to [CanIf](#page-12-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-12-4) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-12-3), the second parameter is the reference on the temporary buffer within the

During is execution of this service the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-12-2) access.

The [CAN Controller](#page-12-2) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

> Check for pending Rx indication()

Invalidation of hardware

object()

Copy received L-PDU into temporary buffer()

«module» Can

«Peripheral» CanController

<span id="page-139-0"></span>**9.8 Receive indication (polling mode)**

«module» CanIf

alt Temporary buffer usage

Can\_MainFunction\_Read()

[Temp. buffer used = Data normalization necessary]

[Temp. buffer not used = Data normalization not necessary]

const PduInfoType\*)

-

[CAN L-PDU ID was found]: Data Length Check (optional)

Software filtering (optional) and L-PDU assignment

CanIf\_RxIndication(const Can\_HwType\*,

Copy data()

CanIf\_RxIndication()

**Figure 9.8: Receive indication polling driven**

— AUTOSAR CONFIDENTIAL —

Copy data()

!

 - --

-

Validation of hardware

object()

Document ID 012: AUTOSAR\_SWS\_CANInterface

"

CanIf User

alt Pending Rx indication [Rx indication pending]

> --

-

-

alt Temporary buffer usage

  -

<User\_RxIndication>(PduIdType, const PduInfoType\*)

-

-

[Temp. buffer used = Data normalization necessary]

<User\_RxIndication>()

[Temp. buffer not used = Data normalization not necessary]

Can\_MainFunction\_Read()

[No Rx indication pending]

140 of 212

BSW Scheduler

loop Cyclic Task of Interface

**Activity Description**

**Check for new received**

**Receive Indication to the**

**Validation of CAN hardware object, allow access of [CAN](#page-12-2)**

**[Controller](#page-12-2) to CAN**

**upper layer**

**mailbox**

141 of 212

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

[CanIf\\_RxIndication\(\)](#page-102-4). The [HRH](#page-12-18) specifies the CAN RAM [Hardware Object](#page-13-2) and the corresponding [CAN Controller](#page-12-2), which contains the received [L-PDU](#page-12-4). The temporary buffer is referenced to [CanIf](#page-12-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-12-4) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

If configured, the corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-12-3), the second parameter is the reference on the temporary buffer

During is execution of this service the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-12-2) access.

Document ID 012: AUTOSAR\_SWS\_CANInterface

The [CAN Controller](#page-12-2) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

[Controller](#page-12-2)(s) about new received [L-PDUs](#page-12-4).

hardware object, where new data were received.

Scheduler.

**Indication to [CanIf](#page-12-1)** The reception is indicated to [CanIf](#page-12-1) by calling of

received [L-PDU](#page-12-4).

within the [L-SDU](#page-12-3).

buffer.

Invalidation of hardware

Invalidation of hardware

Receive Interrupt()

Validation of hardware

Validation of hardware

object()

object()

Receive Interrupt()

object()

object()

«Peripheral» CanController

«module» Can

<span id="page-141-0"></span>**9.9 Read received data**

CanIf User «module»

«module» SchM

> --

-

<User\_RxIndication>(PduIdType, const PduInfoType\*)

-

--

"#\$-

 

%

PduInfoType\*\*)

**Invalidation of CAN hardware object, provide CPU access to CAN**

**mailbox**

142 of 212

()
 \* 

 -

+,

 !

CanIf\_ReadRxPduData()

**Activity Description**

CanIf\_ReadRxNotifStatus(CanIf\_NotifStatusType, PduIdType)

CanIf\_ReadRxPduData(Std\_ReturnType, PduIdType,

CanIf\_ReadRxNotifStatus()

-

<User\_RxIndication>()

 - 

& -

 !

[L-PDU reception in BasicCAN]: Software filtering and L-PDU

CanIf\_RxIndication(const Can\_HwType\*,

[CAN L-PDU ID was found]: Data Length Check()

Copy data to CANIF receive L-PDU

Copy data to CANIF receive L-PDU

assignment()

const PduInfoType\*)

Read Indication flag()

Reset Indication flag()

Read data from CANIF Rx buffer()

The CPU ([CanDrv](#page-12-5)) get exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Figure 9.9: Read received data**

— AUTOSAR CONFIDENTIAL —

**Receive Interrupt** The [CAN Controller](#page-12-2) indicates a successful reception and triggers a receive interrupt.

were received.

CanIf\_RxIndication()

buffer()

buffer()

Set Indication Flag()

-

 ' CanIf

**Buffering, normalizing** The [L-PDU](#page-12-4) is normalized and is buffered in the temporary buffer

**Software Filtering** The Software Filtering checks, whether the received [L-PDU](#page-12-4) will be

**Data Length Check** If the [L-PDU](#page-12-4) is found, the Data Length of the received [L-PDU](#page-12-4) is

**Copy data** The data is copied out of the CAN hardware into the receive [CAN](#page-12-4)

**Read indication status** Times later the upper layer can read the indication status by call of

**Reset indication status** Before [CanIf\\_ReadRxNotifStatus\(\)](#page-81-3) returns, the indication

**Read received data** Times later the upper layer can read the received data by call of [CanIf\\_ReadRxPduData\(\)](#page-79-2). **Read CanIf Rx buffer** [CanIf\\_ReadRxPduData\(\)](#page-79-2) reads the data from [CanIf](#page-12-1) Rx buffer. **E\_OK from [CanIf](#page-12-1)** If [CanIf\\_ReadRxPduData\(\)](#page-79-2) was successful, the request returns E\_OK with valid PduInfoPtr.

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

143 of 212

necessary. **Indication to [CanIf](#page-12-1)** The reception is indicated to [CanIf](#page-12-1) by calling of

located in [CanDrv](#page-12-5). Each [CanDrv](#page-12-5) owns such a temporary buffer for every [Physical Channel](#page-13-6) only if normalizing of the data is

[CanIf\\_RxIndication\(\)](#page-102-4). The [HRH](#page-12-18) specifies the CAN RAM [Hardware Object](#page-13-2) and the corresponding [CAN Controller](#page-12-2), which contains the received [L-PDU](#page-12-4). The temporary buffer is referenced to [CanIf](#page-12-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-12-4) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

[L-PDU](#page-12-4) buffers in [CanIf](#page-12-1). During access the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-12-2)

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-12-3), the second parameter is the reference on the temporary buffer within the

The [CAN Controller](#page-12-2) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

[CanIf\\_ReadRxNotifStatus\(\)](#page-81-3). This service can also be used for transmit [L-PDUs](#page-12-4). Then it return the confirmation status.

Document ID 012: AUTOSAR\_SWS\_CANInterface

> «Peripheral» CanController

CAN controller mode changes to START

 

 -

 -

# \$

 

 

"

 

 - - 


 -

request CAN controller mode transition to START()


 -

!! " -

" # 

 -

Document ID 012: AUTOSAR\_SWS\_CANInterface

 

Can\_SetControllerMode returns with E\_NOT\_OK()

CanIf\_ControllerModeIndication()

Can\_SetControllerMode returns with E\_OK()

**Figure 9.10: Start CAN network**

— AUTOSAR CONFIDENTIAL —

This sequence diagram resembles "Stop CAN network" or "Sleep CAN network".

CanIf\_ControllerModeIndication()

CanIf\_ControllerModeIndication()

Can\_SetControllerMode returns with E\_OK()

Change to CAN\_CS\_STARTED()

Change to CAN\_CS\_STARTED()

Change to CAN\_CS\_STARTED()

Can\_SetControllerMode returns with E\_OK()

Can\_SetControllerMode(Std\_ReturnType, uint8,

Can\_ControllerStateType)

CanIf\_ControllerModeIndication(Controller, ControllerMode)

 -

 

Disable Wakeup interrupt, if supported()

Can\_MainFunction\_Mode()

 - 

«module» Can

> --

-

-

-

<span id="page-143-0"></span>**9.10 Start CAN network**

alt CAN Controller Mode [STOPPED]

[STOPPED with direct indication]

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

CanIf\_SetControllerMode returns with E\_OK()

<User\_ControllerModeIndication>()

CanIf\_SetControllerMode returns with E\_NOT\_OK()

CanIf\_ControllerMode returns with E\_OK()

<User\_ControllerModeIndication>()

[STARTED]

[SLEEP]

144 of 212

CanIf User «module»

CanIf\_SetControllerMode returns with E\_OK()

<User\_ControllerModeIndication>()

CanIf

loop Requesting CAN controller mode consecutively. If mode changed -> CanIf\_ControllerModeIndication()

CanIf\_SetControllerMode(Std\_ReturnType, uint8, Can\_ControllerStateType)

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

The Can\_MainFunction\_Mode() is triggered consecutively. It checks the HW if a controller mode has changed. If so, it is notified

[CAN\\_CS\\_STARTED\)](#page-74-2) to request STARTED mode for the requested

During function call Can\_SetControllerMode(Controller, Can\_ControllerStateType), the CanDrv enters the request into the hardware of the CAN controller. This may mean that the controller mode transitions directly, but it could mean that it takes a few milliseconds until the controller changes its state. It depends

The former request Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request [CanIf\\_SetControllerMode\(\)](#page-74-2). The Can\_MainFunction\_Mode() detects the successful mode

transition of the CAN controller and inform the CanIf

[CanIf\\_ControllerModeIndication\(Controller,](#page-107-2)

[CanIf\\_ControllerModeIndication\(Controller,](#page-107-2)

During the former request Can\_SetControllerMode() the function [CanIf\\_ControllerModeIndication\(Controller,](#page-107-2) [CAN\\_CS\\_STARTED\)](#page-107-2) is called to inform the CanIf directly about the

Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request

During the former request Can\_SetControllerMode() the function [CanIf\\_ControllerModeIndication\(Controller,](#page-107-2) [CAN\\_CS\\_STARTED\)](#page-107-2) is called to inform the CanIf directly about the successful mode transition (because the mode was already

[CanIf\\_ControllerModeIndication\(Controller,](#page-107-2)

Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request

Document ID 012: AUTOSAR\_SWS\_CANInterface

This is only done in case of requesting "STARTED" mode. If "SLEEP" mode of CAN controller is requested, here the wake up interrupts are enabled. In case of "STOPPED", nothing happens.

[CanIf\\_ControllerModeIndication\(Controller,](#page-107-2)

[CanIf\\_SetControllerMode\(ControllerId,](#page-74-2)

**Activity Description**

via a function call of

[ControllerMode\)](#page-107-2).

The upper layer calls

CAN controller.

on the controllers. The following reaction depends on the controller and its current operation mode

asynchronously via

[CAN\\_CS\\_STARTED\)](#page-107-2).

started). When

successful mode transition. When

[CanIf\\_SetControllerMode\(\)](#page-74-2).

[CAN\\_CS\\_STARTED\)](#page-107-2) returned, the request

[CAN\\_CS\\_STARTED\)](#page-107-2) returned, the request

This transition is not allowed -> E\_NOT\_OK.

[CanIf\\_SetControllerMode\(\)](#page-74-2).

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

> «Peripheral» CanController

<span id="page-145-0"></span>**9.11 BusOff notification**

<User\_ControllerBusOff>(uint8)

<User\_ControllerBusOff>()

**Activity Description**

**BusOff indication to CAN**

**BusOff indication to upper**

**Interface**

146 of 212

**layer (CanSM)**

CanIf\_User\_Cbk

«module» CanIf

CanIf\_ControllerBusOff()

**Stop CAN controller** CAN controller is set to STOPPED mode by the CAN Driver, if

[CanIf\\_ControllerBusOff\(\)](#page-103-3)

<User\_ControllerBusOff>()

— AUTOSAR CONFIDENTIAL —

**Figure 9.11: BusOff notification**

BusOff is notified to the CanIf by calling of

BusOff is notified to the upper layer by calling of

CanIf\_ControllerBusOff(uint8)

Reset transmit queue()

**BusOff detection interrupt** The CAN controller signals a BusOff event.

necessary.

Change to CAN\_CS\_STOPPED() «module» Can

necessary()

necessary()

-

-

-

-- --

 

 

-

BusOff Detection()

Document ID 012: AUTOSAR\_SWS\_CANInterface

Set CAN Controller to STOPPED mode, if

Set CAN Controller to STOPPED mode, if

BusOff Detection()

 

> «Peripheral» CanController

<span id="page-146-0"></span>**9.12 BusOff recovery**

CanIf\_User\_Cbk

opt CAN controller [BUSSOFF]

[STOPPED]

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

147 of 212

<User\_ControllerBusOff>()

<User\_ControllerBusOff>(uint8)

CanIf\_SetControllerMode()

<User\_ControllerModeIndication>()

«module» CanIf

loop Requesting CAN controller mode consecutively. If mode changed -> CanIf\_ControllerModeIndication().

«module» Can

-

-

CanIf\_ControllerModeIndication()

**Figure 9.12: BusOff recovery**

— AUTOSAR CONFIDENTIAL —

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

> Change to CAN\_CS\_STARTED()

Can\_SetContollerMode()

Can\_SetControllerMode(Std\_ReturnType, uint8,

Can\_ControllerStateType)

CanIf\_SetControllerMode(Std\_ReturnType, uint8, Can\_ControllerStateType)

CanIf\_ControllerBusOff(uint8)

Reset transmit queue()

Change to CAN\_CS\_STOPPED()

CanIf\_ControllerBusOff()

-- --

Can\_MainFunction\_Mode()

 -

Set CAN controller to STOPPED mode, if necessary()

BusOff Detection()

Set CAN controller to STOPPED mode, if necessary()

-

BusOff Detection()

Reset CAN controller, if necessary()

request CAN controller mode transition to START()

Document ID 012: AUTOSAR\_SWS\_CANInterface

-

 ---

 -

-

**Activity Description**

**BusOff indication to upper**

**Upper Layer (CanSM) initiates BusOff Recovery**

**layer**

148 of 212

**BusOff detection interrupt** The CAN controller signals a BusOff event.

necessary **BusOff indication to [CanIf](#page-12-1)** BusOff is notified to the [CanIf](#page-12-1) by calling of

**Stop CAN controller** CAN controller is set to STOPPED mode by the [CanDrv](#page-12-5), if

[CanIf](#page-12-1) will be reset.

[CAN\\_CS\\_STARTED\)](#page-74-2). **Restart of CAN controller** The driver restarts the CAN controller by call of

CAN\_CS\_STARTED). **CAN controller started** [CanDrv](#page-12-5) informs [CanIf](#page-12-1) about the successful start by calling

the mode change.

[CanIf\\_ControllerBusOff\(\)](#page-103-3). The transmit buffers inside

After a time specified by the BusOff Recovery algorithm the

[CanIf\\_ControllerModeIndication\(\)](#page-107-2). [CanIf](#page-12-1) changes mode to CAN\_CS\_STARTED and informs in turn upper layers about

BusOff is notified to the upper layer by calling of

[CanIf\\_SetControllerMode\(ControllerId,](#page-74-2)

Can\_SetControllerMode(Controller,

<User\_ControllerBusOff>()

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

Recovery process itself in initiated by

<span id="page-148-0"></span>**10 Configuration specification**

SWS\_BSWGeneral].

[specification"](#page-71-0).

149 of 212

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the [\[9,](#page-14-10) chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe [chapter](#page-27-0) [7](#page-27-0) ["Functional specification"](#page-27-0) and [chapter](#page-71-0) [8](#page-71-0) ["API](#page-71-0)

<span id="page-148-2"></span>**[SWS\_CANIF\_00104]** d The listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configuration tool shall extract all information to configure the [CanIf](#page-12-1). c*[\(SRS\\_Can\\_01015\)](#page-25-19)*

**[SWS\_CANIF\_00066]** d The CanIf has access to the [CanDrv](#page-12-5) configuration data. All public CanDrv configuration data are described in [\[1,](#page-14-2) Specification of CAN Driver]. c*()*

**[SWS\_CANIF\_00132]** d These dependencies between CanDrv and CanIf configura-

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

tion must be provided at configuration time by the configuration tools. c*()*

[section](#page-148-1) [10.1](#page-148-1) specifies the structure (containers) and the parameters of the CanIf.

<span id="page-148-1"></span>**10.1 Containers and configuration parameters**

+subContainer

+subContainer

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhRangeCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

CanIfCtrlCfg: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 1

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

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

CanIfTrcvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> CanIfDispatchCfg: EcucParamConfContainerDef

CanIfCtrlDrvCfg: EcucParamConfContainerDef

CanIfTrcvDrvCfg: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-149-1"></span>lowerMultiplicity = 0 upperMultiplicity = \*

**Module SWS Item** ECUC\_CanIf\_00244

true

COMPILE

**Container Name Multiplicity Scope / Dependency**

**Module Name** CanIf

CanIfInitCfg: EcucParamConfContainerDef

CanIfPublicCfg: EcucParamConfContainerDef

CanIfPrivateCfg: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

upperMultiplicity = 1 lowerMultiplicity = 1

+container

+container

+container

+container

+container

<span id="page-149-0"></span>**10.1.1 CanIf**

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

150 of 212

+container

the CanIf. The callback functions defined in this container are common to all configured CAN Driver /

of all addressed CAN transceivers by each underlying CAN Transceiver Driver module. For each CAN

transceiver Driver a seperate instance of this container

CanIfPrivateCfg: EcucParamConfContainerDef

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+container

+container

+subContainer

+subContainer

+subContainer

+subContainer

Document ID 012: AUTOSAR\_SWS\_CANInterface

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfBufferCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTrcvDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CAN Transceiver Driver modules.

(parameters) of the CAN Interface.

(parameters) of the CAN Interface.

**Container Name Multiplicity Scope / Dependency**

+container

+container

+container

+container

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

151 of 212

[CanIfDispatchCfg](#page-183-3) 1 Callback functions provided by upper layer modules of

[CanIfInitCfg](#page-163-0) 1 This container contains the init parameters of the CAN Interface. [CanIfPrivateCfg](#page-151-2) 1 This container contains the private configuration

[CanIfTrcvDrvCfg](#page-197-1) 0..\* This container contains the configuration (parameters)

shall be provided.

[CanIfPublicCfg](#page-153-2) 1 This container contains the public configuration

CanIfPublicCfg: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

CanIfCtrlDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanIfInitCfg: EcucParamConfContainerDef

**Figure 10.2: AR\_EcucDef\_CanIf**

— AUTOSAR CONFIDENTIAL —

lowerMultiplicity = 1 upperMultiplicity = 1

CanIfDispatchCfg: EcucParamConfContainerDef

<span id="page-151-0"></span>**10.1.2 CanIfPrivateCfg**

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfPrivateCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

152 of 212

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

**Parent Container** [CanIfPrivateCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

false

<span id="page-151-2"></span>CAN Interface.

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

<span id="page-151-1"></span>True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Description** Selects whether Data Length Check is supported.

Bytes for buffers to which only PDUs < 8 Bytes are assigned.

TRUE: Minimum buffer element length is fixed to 8 Bytes. FALSE: Buffer element length depends on the size of the referencing PDUs.

**Name** CanIfPrivateSoftwareFilterType [ECUC\_CanIf\_00619]

**Range** BINARY Selects Binary Filter method.

**Link time** – **Post-build time** –

number.

**Type** EcucEnumerationParamDef

false

**Name** CanIfSupportTTCAN [ECUC\_CanIf\_00675]

**Description** Defines whether TTCAN is supported.

**Description** Selects the desired software filter mechanism for reception only. Each

Range: Types implemented software filtering methods

INDEX Selects Index Filter method. LINEAR Selects Linear Filter method. TABLE Selects Table Filter method.

dependency: BasicCAN reception must be enabled by referenced

TRUE: TTCAN is supported. FALSE: TTCAN is not supported, only

Interface and defines if and in which way TTCAN is

This container is only included and valid if TTCAN is

CanIfSupportTTCAN, ECUC\_CanIf\_00675), and used.

Document ID 012: AUTOSAR\_SWS\_CANInterface

supported by the controller, enabled (see

parameter CanHandleType of the CAN Driver module via

**Pre-compile time** X All Variants

CanIfHrhIdSymRef for at least one HRH.

normal CAN communication is possible.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

CanIfTTGeneral 0..1 CanIfTTGeneral is specified in the SWS TTCAN

supported.

— AUTOSAR CONFIDENTIAL —

<span id="page-152-0"></span>implemented software filtering method is identified by this enumeration

**Parent Container** [CanIfPrivateCfg](#page-151-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [CanIfPrivateCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Value**

**Class**

153 of 212

**Default Value** false

**Scope / Dependency** scope: ECU

**Value**

> BINARY: EcucEnumerationLiteralDef

Document ID 012: AUTOSAR\_SWS\_CANInterface

INDEX: EcucEnumerationLiteralDef

+literal

CanIfPrivateCfg: EcucParamConfContainerDef

+container

<span id="page-153-0"></span>**10.1.3 CanIfPublicCfg**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

154 of 212

**Default Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CanIf\_00246]

**Container Name** CanIfPublicCfg

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> CanIfPrivateDataLengthCheck: EcucBooleanParamDef defaultValue = True

TABLE: EcucEnumerationLiteralDef

> CanIfFixedBuffer: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: AR\_EcucDef\_CanIfPrivateCfg**

**Description** This container contains the public configuration (parameters) of the

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

LINEAR: EcucEnumerationLiteralDef

+parameter

<span id="page-153-2"></span><span id="page-153-1"></span>CAN Interface.

**Description** Enable support for Bus Mirroring.

false

**Name** CanIfBusMirroringSupport [ECUC\_CanIf\_00847]

+literal

+parameter

+parameter

CanIfPrivateSoftwareFilterType: EcucEnumerationParamDef

+literal +literal

**Name** CanIfDevErrorDetect [ECUC\_CanIf\_00614]

**Description** Switches the development error detection and notification on or off.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Enable support for dynamic ID handling using L-SDU MetaData.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Defines header files for callback functions which shall be included in case of CDDs. Range of characters is 1.. 32.

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Name** CanIfPublicCddHeaderFile [ECUC\_CanIf\_00671]

**Name** CanIfMetaDataSupport [ECUC\_CanIf\_00824]

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

false

false

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucStringParamDef

false

**Multiplicity** 0..\*

**Length** 1–32

**Default Value**

**Multiplicity**

155 of 212

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-153-2)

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

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

156 of 212

**Default Value** false

**Scope / Dependency** scope: ECU

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** This parameter is used to configure the Can\_HwHandleType. The

the extended range shall be used (UINT16).

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

<span id="page-155-0"></span>dependency: Can\_HwHandleType

**Description** Selects support of Pretended Network features in CanIf. True: Enabled

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** – **Post-build time** –

**Name** CanIfPublicIcomSupport [ECUC\_CanIf\_00839]

False: Disabled

Can\_HwHandleType represents the hardware object handles of a CAN hardware unit. For CAN hardware units with more than 255 HW objects

**Name** CanIfPublicHandleTypeEnum [ECUC\_CanIf\_00742]

**Value**

**Class**

**Multiplicity**

**Name** CanIfPublicMultipleDrvSupport [ECUC\_CanIf\_00612]

<span id="page-156-1"></span>True: Enabled False: Disabled

<span id="page-156-2"></span>**Link time** – **Post-build time** –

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

<span id="page-156-0"></span>received L-SDU data.

**Description** Selects support for multiple CAN Drivers.

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-153-2)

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

**Name** CanIfPublicReadRxPduNotifyStatusApi [ECUC\_CanIf\_00608]

True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Name** CanIfPublicReadTxPduNotifyStatusApi [ECUC\_CanIf\_00609]

True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Name** CanIfPublicSetDynamicTxIdApi [ECUC\_CanIf\_00610]

<span id="page-157-2"></span>for each Transmit L-PDU.

True: Enabled False: Disabled

**Link time** – **Post-build time** –

<span id="page-157-0"></span>transmit L-PDUs.

**Description** Enables and disables the API for reading the notification status of

**Pre-compile time** X All Variants

**Description** Enables and disables the API for reconfiguration of the CAN Identifier

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-157-1"></span>receive L-PDUs.

**Description** Enables and disables the API for reading the notification status of

**Pre-compile time** X All Variants

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-153-2)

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

**Name** CanIfPublicTxBuffering [ECUC\_CanIf\_00618]

**Description** Enables and disables the buffering of transmit L-PDUs (rejected by the CanDrv) within the CAN Interface module.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-158-2"></span>dependency: CAN State Manager module

**Description** If enabled, only NM messages shall validate a detected wake-up event

shall only be configurable, if it is enabled.

— AUTOSAR CONFIDENTIAL —

in CanIf. If disabled, all received messages corresponding to a configured Rx PDU shall validate such a wake-up event. This parameter depends on CanIfPublicWakeupCheckValidSupport and

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-158-0"></span>True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Name** CanIfPublicTxConfirmPollingSupport [ECUC\_CanIf\_00733]

<span id="page-158-1"></span>Confirmation state.

**Description** Configuration parameter to enable/disable the API to poll for Tx

**Link time** – **Post-build time** –

**Name** CanIfPublicWakeupCheckValidByNM [ECUC\_CanIf\_00741]

True: Enabled False: Disabled

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Scope / Dependency** scope: local

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

false

false

**Multiplicity** 0..1

**Default Value** false

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

159 of 212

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

<span id="page-159-1"></span>to change the baud rate of a CAN Controller. If this parameter is set to true the CanIf\_SetBaudrate API shall be supported. Otherwise the API

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-159-0"></span>dependency: CanIfPublicWakeupCheckValidSupport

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

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-153-2)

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

160 of 212

**Description** Selects support for wake up validation

false

**Name** CanIfSetBaudrateApi [ECUC\_CanIf\_00838]

is not supported.

**Name** CanIfTriggerTransmitSupport [ECUC\_CanIf\_00844]

**Description** Enables the CanIf\_TriggerTransmit API at Pre-Compile-Time.

**Link time** – **Post-build time** –

**Name** CanIfTxOfflineActiveSupport [ECUC\_CanIf\_00837]

<span id="page-160-0"></span>Therefore, this parameter defines if there shall be support for trigger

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

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Default Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-153-2)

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

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

161 of 212

**Default Value** false

**Scope / Dependency** scope: local

**Name** CanIfWakeupSupport [ECUC\_CanIf\_00843]

**Description** Enables the CanIf\_CheckWakeup API at Pre-Compile-Time.

TRUE: Enabled FALSE: Disabled

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-161-0"></span>Therefore, this parameter defines if there shall be support for wake-up.

**Parent Container** [CanIfPublicCfg](#page-153-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

162 of 212

**Default Value** true

**Scope / Dependency** scope: ECU

> CanIfPublicReadRxPduNotifyStatusApi: EcucBooleanParamDef defaultValue = False

+parameter

+parameter

+parameter

+parameter

+parameter

CanIfPublicSetDynamicTxIdApi: EcucBooleanParamDef defaultValue = False

CanIfDevErrorDetect: EcucBooleanParamDef defaultValue = false

> CanIfPublicTxBuffering: EcucBooleanParamDef defaultValue = False

CanIfPublicWakeupCheckValidByNM: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxOfflineActiveSupport: EcucBooleanParamDef

UINT16: EcucEnumerationLiteralDef

+literal

Document ID 012: AUTOSAR\_SWS\_CANInterface

+literal

UINT8: EcucEnumerationLiteralDef

CanIfWakeupSupport: EcucBooleanParamDef defaultValue = true

CanIfPublicCddHeaderFile: EcucStringParamDef minLength = 1 maxLength = 32 lowerMultiplicity = 0 upperMultiplicity = \*

CanIfPublicMultipleDrvSupport: EcucBooleanParamDef defaultValue = True

CanIfPublicCfg: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> CanIfVersionInfoApi: EcucBooleanParamDef defaultValue = false

CanIfPublicTxConfirmPollingSupport: EcucBooleanParamDef

> EcucBooleanParamDef defaultValue = False lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTriggerTransmitSupport: EcucBooleanParamDef defaultValue = true

CanIfPublicIcomSupport: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-162-0"></span>**10.1.4 CanIfInitCfg**

163 of 212

CanIfPublicHandleTypeEnum: EcucEnumerationParamDef

+parameter

**Figure 10.4: AR\_EcucDef\_CanIfPublicCfg**

— AUTOSAR CONFIDENTIAL —

CanIfPublicPnSupport: EcucBooleanParamDef defaultValue = false

CanIfSetBaudrateApi: defaultValue = False

+parameter

+parameter

+parameter

+parameter

CanIfBusMirroringSupport: EcucBooleanParamDef defaultValue = false

CanIfMetaDataSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanIfPublicReadTxPduNotifyStatusApi: EcucBooleanParamDef defaultValue = False

CanIfPublicReadRxPduDataApi: EcucBooleanParamDef defaultValue = False

CanIfPublicWakeupCheckValidSupport: EcucBooleanParamDef defaultValue = False

**SWS Item** [ECUC\_CanIf\_00247]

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

**Name** CanIfInitCfgSet [ECUC\_CanIf\_00623]

**Description** This container contains the init parameters of the CAN Interface.

**Description** Selects the CAN Interface specific configuration setup. This type of the

constant to CanIf\_ConfigType

the CAN Interface for all underlying CAN Dirvers.

<span id="page-163-0"></span>external data structure shall contain the post build initialization data for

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

**Container Name** CanIfInitCfg

**Parent Container** [CanIfInitCfg](#page-163-0)

**Configuration Parameters**

**Multiplicity** 1

**Length** 1–32

**Scope / Dependency** scope: local

**Parent Container** [CanIfInitCfg](#page-163-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 ..

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

164 of 212

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [CanIfInitCfg](#page-163-0)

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

**Parent Container** [CanIfInitCfg](#page-163-0)

**Type** EcucIntegerParamDef

false

false

**Multiplicity** 0..1

**Range** 0 ..

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

165 of 212

**Multiplicity**

**Multiplicity**

**Value**

**Class**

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

Multiple buffers with different sizes could be configured. If CanIfBufferSize (ECUC\_CanIf\_00834) equals 0, the CanIf Tx L-PDU only refers via this CanIfBufferCfg the

configuration setup of each underlying CAN Driver.

The SHORT-NAME of "CanIfRxPduConfig" container itself represents the symolic name of Receive L-PDU.

of a transmit CAN L-PDU. It has to be configured as

The SHORT-NAME of "CanIfTxPduConfig" container represents the symolic name of Transmit L-PDU.

Document ID 012: AUTOSAR\_SWS\_CANInterface

This L-SDU consumes a meta data item of type

This L-SDU produces a meta data item of type

often as a transmit CAN L-PDU is needed.

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

[CanIfBufferCfg](#page-208-1) 0..\* This container contains the Txbuffer configuration.

[CanIfInitHohCfg](#page-200-1) 0..\* This container contains the references to the

[CanIfRxPduCfg](#page-175-1) 0..\* This container contains the configuration (parameters)

CAN\_ID\_32. [CanIfTxPduCfg](#page-166-1) 0..\* This container contains the configuration (parameters)

CAN\_ID\_32.

— AUTOSAR CONFIDENTIAL —

corresponding CanIfHthCfg.

of each receive CAN L-PDU.

**Included Containers**

CanIfInitCfgSet: EcucStringParamDef

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfMaxBufferSize: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CanIfMaxTxPduCfg: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+subContainer

+subContainer

+subContainer

+parameter

+parameter

**Figure 10.5: AR\_EcucDef\_CanIfInitCfg**

**Description** This container contains the configuration (parameters) of a transmit

symolic name of Transmit L-PDU.

— AUTOSAR CONFIDENTIAL —

CanIfMaxRxPduCfg: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-166-1"></span>CAN L-PDU. It has to be configured as often as a transmit CAN L-PDU

The SHORT-NAME of "CanIfTxPduConfig" container represents the

Document ID 012: AUTOSAR\_SWS\_CANInterface

This L-SDU consumes a meta data item of type CAN\_ID\_32.

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

minLength = 1 maxLength = 32

CanIfInitCfg: EcucParamConfContainerDef

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-166-0"></span>**10.1.5 CanIfTxPduCfg**

**Post-Build Variant**

**Multiplicity**

167 of 212

**SWS Item** [ECUC\_CanIf\_00248] **Container Name** CanIfTxPduCfg

is needed.

true

+container

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-167-0"></span>CAN L-PDU transmission. Range: 11 Bit For Standard CAN Identifier

The CAN Identifier may be omitted for dynamic transmit L-PDUs.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-167-1"></span>parameter may be used to keep parts of the CAN Identifier of dynamic transmit L-PDUs static. Range: 11 bits for Standard CAN Identifier, 29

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

**Parent Container** [CanIfTxPduCfg](#page-166-1)

**Type** EcucIntegerParamDef

true

true

**Name** CanIfTxPduCanIdMask [ECUC\_CanIf\_00823]

**Range** 0 .. 536870911

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-166-1)

**Type** EcucIntegerParamDef **Range** 0 .. 3758096383 **Default Value** 3758096383

true

true

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

168 of 212

**Name** CanIfTxPduCanId [ECUC\_CanIf\_00592]

**Pre-compile time** X VARIANT-PRE-COMPILE

bits) EXTENDED\_FD\_CAN CAN FD frame with extended identifier (29 bits) STANDARD\_CAN CAN frame with standard identifier (11 bits) STANDARD\_FD\_CAN CAN FD frame with standard identifier (11 bits)

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-168-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-168-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-166-1)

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

**Parent Container** [CanIfTxPduCfg](#page-166-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

169 of 212

**Value**

**Class**

**Name** CanIfTxPduCanIdType [ECUC\_CanIf\_00590]

**Description** Type of CAN Identifier of the transmit CAN L-PDU used by the CAN Driver module for CAN L-PDU transmission.

**Range** EXTENDED\_CAN CAN frame with extended identifier (29

**Name** CanIfTxPduPnFilterPdu [ECUC\_CanIf\_00773]

**Description** If CanIfPublicPnFilterSupport is enabled, by this parameter PDUs

<span id="page-169-1"></span>could be configured which will pass the CanIfPnFilter.

the corresponding controller applies no CanIfPnFilter.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: This parameter shall only be configurable if

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: CanIfPublicReadTxPduNotifyStatusApi must be enabled.

<span id="page-169-2"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-169-0"></span>CanIfPublicPnSupport equals True.

**Description** Enables and disables transmit confirmation for each transmit CAN L-SDU for reading its notification status.

True: Enabled False: Disabled

**Name** CanIfTxPduReadNotifyStatus [ECUC\_CanIf\_00589]

**Name** CanIfTxPduTriggerTransmit [ECUC\_CanIf\_00840]

**Description** Determines if or if not CanIf shall use the trigger transmit API for this

— AUTOSAR CONFIDENTIAL —

If there is no CanIfTxPduPnFilterPdu configured per controller,

**Parent Container** [CanIfTxPduCfg](#page-166-1)

**Type** EcucBooleanParamDef

true

true

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfTxPduCfg](#page-166-1)

**Type** EcucBooleanParamDef

true

PDU.

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

170 of 212

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfTxPduCfg](#page-166-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default Value** false

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: If CanIfTxPduTriggerTransmit is TRUE then

**Pre-compile time** X VARIANT-PRE-COMPILE

STATIC CAN ID is defined at compile-time.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

<span id="page-170-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Enables/disables truncation of PDUs that exceed the configured size.

CanIfTxPduUserTxConfirmationUL has to be either PDUR or CDD and CanIfTxPduUserTriggerTransmitName has to be specified accordingly.

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-166-1)

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-166-1)

**Scope / Dependency** scope: ECU

**Type** EcucEnumerationParamDef

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

171 of 212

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

true

**Name** CanIfTxPduTruncation [ECUC\_CanIf\_00845]

**Value**

**Name** CanIfTxPduUserTriggerTransmitName [ECUC\_CanIf\_00842]

layer is responsible for that PDU.

**Post-build time** –

**Post-build time** –

**Name** CanIfTxPduUserTxConfirmationName [ECUC\_CanIf\_00528]

**Description** This parameter defines the name of the <User\_TxConfirmation>. This parameter depends on the parameter CanIfTxPduUserTxConfirmationUL. If

— AUTOSAR CONFIDENTIAL —

**Description** This parameter defines the name of the <User\_TriggerTransmit>. This parameter depends on the parameter CanIfTxPduUserTxConfirmationUL. If

<span id="page-171-0"></span>CanIfTxPduUserTxConfirmationUL equals CAN\_TP, CAN\_NM, PDUR,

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

<span id="page-171-1"></span>VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [CanIfTxPduCfg](#page-166-1)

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

**Parent Container** [CanIfTxPduCfg](#page-166-1)

**Type** EcucFunctionNameDef

false

**Multiplicity** 0..1

**Length** 1–32

**Default Value**

**Multiplicity**

172 of 212

**Regular Expression Post-Build Variant**

**Type** EcucFunctionNameDef

false

false

VARIANT-POST-BUILD

<span id="page-172-0"></span>VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

confirmation of the successfully transmitted CanTxPduId has to be routed via the <User\_TxConfirmation>. This <User\_TxConfirmation> has to be invoked when the confirmation of the configured CanTxPduId

will be received by a Tx confirmation event from the CAN Driver

<User\_TxConfirmation> has to be called in case of a Tx confirmation

CAN\_TSYN Global Time Synchronization over CAN

XCP Extended Calibration Protocol

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

module. If no upper layer (UL) module is configured, no

event of the CanTxPduId from the CAN Driver module.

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

**Parent Container** [CanIfTxPduCfg](#page-166-1)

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

173 of 212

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

**Parent Container** [CanIfTxPduCfg](#page-166-1)

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-166-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

CanIfTTTxFrame Triggering

174 of 212

**Value**

**Class**

**Type** Reference to CanIfBufferCfg

<span id="page-173-0"></span>true

**Name** CanIfTxPduRef [ECUC\_CanIf\_00603]

true

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

PDUR: EcucEnumerationLiteralDef CAN\_NM: EcucEnumerationLiteralDef

J1939TP: EcucEnumerationLiteralDef

XCP: EcucEnumerationLiteralDef

CDD: EcucEnumerationLiteralDef

J1939NM: EcucEnumerationLiteralDef

CAN\_TSYN: EcucEnumerationLiteralDef

CanIfTxPduUserTxConfirmationName: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

STANDARD\_FD\_CAN: EcucEnumerationLiteralDef EXTENDED\_FD\_CAN: EcucEnumerationLiteralDef

STANDARD\_CAN: EcucEnumerationLiteralDef EXTENDED\_CAN: EcucEnumerationLiteralDef

CanIfTxPduPnFilterPdu: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxPduTruncation: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

CanIfBufferCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CAN\_TP: EcucEnumerationLiteralDef

+destination

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> CanIfTxPduId: EcucIntegerParamDef symbolicNameValue = true

CanIfTxPduCanIdMask: EcucIntegerParamDef

CanIfTxPduCanIdType: EcucEnumerationParamDef

CanIfTxPduReadNotifyStatus: EcucBooleanParamDef

+parameter

CanIfTxPduUserTxConfirmationUL: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false CanIfTxPduRef:

+reference

EcucReferenceDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CanIfTxPduCanId: EcucIntegerParamDef

CanIfTxPduType: EcucEnumerationParamDef +literal

+parameter

+parameter

+parameter

+destination

+literal

**Figure 10.6: AR\_EcucDef\_CanIfTxPduCfg**

— AUTOSAR CONFIDENTIAL —

+parameter

CanIfTxPduTriggerTransmit: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxPduBufferRef: EcucReferenceDef

> STATIC: EcucEnumerationLiteralDef DYNAMIC: EcucEnumerationLiteralDef

> > CanIfTxPduUserTriggerTransmitName: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

Document ID 012: AUTOSAR\_SWS\_CANInterface

min = 0 max = 4294967295

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

175 of 212

+parameter

+parameter

min = 0 max = 3758096383 defaultValue = 3758096383 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-175-0"></span>**10.1.6 CanIfRxPduCfg**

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

176 of 212

**Parent Container** [CanIfRxPduCfg](#page-175-1)

**Type** EcucIntegerParamDef

**Range** 0 .. 536870911

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_CanIf\_00249] **Container Name** CanIfRxPduCfg

<span id="page-175-1"></span>CAN L-PDU.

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

<span id="page-175-2"></span>Exa: Software Filtering. This parameter is used if exactly one Can Identifier is assigned to the Pdu. If a range is assigned then the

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

<span id="page-176-0"></span>parameter defines a CAN Identifier range in an alternative way to CanIfRxPduCanIdRange. It identifies the bits of the configured CAN Identifier that must match the received CAN Identifier. Range: 11 bits for Standard CAN Identifier, 29 bits for Extended CAN Identifier.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-176-1"></span>extended identifier (29 bits)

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

**Parent Container** [CanIfRxPduCfg](#page-175-1)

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

**Parent Container** [CanIfRxPduCfg](#page-175-1)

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

177 of 212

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

**Type** EcucIntegerParamDef

**Description** Data length of the received CAN L-PDUs used by the CAN Interface.

<span id="page-177-1"></span>This information is used for Data Length Check. Additionally it might specify the valid bits in case of the discrete DLC for CAN FD L-PDUs >

The data area size of a CAN L-PDU can have a range from 0 to 64

**Pre-compile time** X VARIANT-PRE-COMPILE

CanIfRxPduCanIdType must not be STANDARD\_NO\_FD\_CAN or

Data length check will be executed during the reception of this PDU. False: No data length check will be executed during the reception of

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-177-0"></span>fulfill ANSI/AUTOSAR definitions for constant defines.

Document ID 012: AUTOSAR\_SWS\_CANInterface

Range: 0..max. number of defined CanRxPduIds

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: If CanIfRxPduDataLength > 8 then

**Description** This parameter switches the message specific data length check. True:

**Description** ECU wide unique, symbolic handle for receive CAN L-SDU. It shall

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

— AUTOSAR CONFIDENTIAL —

<span id="page-177-2"></span>EXTENDED\_NO\_FD\_CAN

**Name** CanIfRxPduDataLengthCheck [ECUC\_CanIf\_00846]

this PDU.

true

**Name** CanIfRxPduId [ECUC\_CanIf\_00597]

**Parent Container** [CanIfRxPduCfg](#page-175-1)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 64

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-175-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** true

**Scope / Dependency** scope: local

**Parent Container** [CanIfRxPduCfg](#page-175-1)

**Range** 0 .. 4294967295

**Multiplicity** 1

**Default Value**

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-175-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-175-1)

**Type** EcucBooleanParamDef

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

179 of 212

**Default Value** false

**Scope / Dependency** scope: local

false

<span id="page-178-0"></span>data.

true

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

True: Enabled False: Disabled

**Name** CanIfRxPduReadNotifyStatus [ECUC\_CanIf\_00595]

**Description** Enables and disables receive indication for each receive CAN L-SDU

<span id="page-178-1"></span>for reading its notification status.

True: Enabled False: Disabled

**Description** Enables and disables the Rx buffering for reading of received L-SDU

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: CanIfPublicReadRxPduNotifyStatusApi must be enabled.

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** CanIfRxPduReadData [ECUC\_CanIf\_00600]

**Value**

**Name** CanIfRxPduUserRxIndicationName [ECUC\_CanIf\_00530]

**Post-build time** –

**Post-build time** –

**Description** This parameter defines the upper layer (UL) module to which the

CAN\_TP CAN TP

CDD Complex Driver J1939NM J1939Nm J1939TP J1939Tp PDUR PDU Router

— AUTOSAR CONFIDENTIAL —

**Name** CanIfRxPduUserRxIndicationUL [ECUC\_CanIf\_00529]

CAN Driver module.

**Type** EcucEnumerationParamDef

**Range** CAN\_NM CAN NM

false

**Description** This parameter defines the name of the <User\_RxIndication>. This

<span id="page-179-1"></span>parameter depends on the parameter CanIfRxPduUserRxIndicationUL. If CanIfRxPduUserRxIndicationUL equals CAN\_TP, CAN\_NM, PDUR,

XCP, CAN\_TSYN, J1939NM or J1939TP, the name of the <User\_RxIndication> is fixed. If CanIfRxPduUserRxIndicationUL equals CDD, the name of the <User\_RxIndication> is selectable.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

indication of the successfully received CANRXPDUID has to be routed via <User\_RxIndication>. This <User\_RxIndication> has to be invoked when the indication of the configured CANRXPDUID will be received by an Rx indication event from the CAN Driver module. If no upper layer (UL) module is configured, no <User\_RxIndication> has to be called in case of an Rx indication event of the CANRXPDUID from the

CAN\_TSYN Global Time Synchronization over CAN

XCP Extended Calibration Protocol

VARIANT-POST-BUILD

<span id="page-179-0"></span>VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [CanIfRxPduCfg](#page-175-1)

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

**Parent Container** [CanIfRxPduCfg](#page-175-1)

**Multiplicity** 0..1

**Post-Build Variant**

**Multiplicity**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

dependency: This information has to be derived from the CAN Driver

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Description** The HRH to which Rx L-PDU belongs to, is referred through this

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

**Name** CanIfRxPduHrhIdRef [ECUC\_CanIf\_00602]

parameter.

configuration.

**Name** CanIfRxPduRef [ECUC\_CanIf\_00601]

true

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-175-1)

**Scope / Dependency** scope: local

**Parent Container** [CanIfRxPduCfg](#page-175-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

181 of 212

**Type** Reference to CanIfHrhCfg

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

false

**Value**

**Class**

**Multiplicity**

**Included Containers**

CanIfTTRxFrame

Triggering

182 of 212

**Container Name Multiplicity Scope / Dependency**

[CanIfRxPduCanIdRange](#page-183-2) 0..1 Optional container that allows to map a range of CAN Ids to one PduId.

reception.

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

0..1 CanIfTTRxFrameTriggering is specified in the SWS

supported by the controller, enabled (see

joblist is used for reception.

TTCAN Interface and defines Frame trigger for TTCAN

This container is only included and valid if TTCAN is

CanIfSupportTTCAN, ECUC\_CanIf\_00675), and a

> CanIfHrhIdSymRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

+parameter

CanIfRxPduUserRxIndicationName: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

CanIfInitCfg: EcucParamConfContainerDef

CanIfRxPduId: EcucIntegerParamDef symbolicNameValue = true upperMultiplicity = 1 lowerMultiplicity = 1 min = 0 max = 4294967295

CanIfRxPduCanIdType: EcucEnumerationParamDef

> CanIfRxPduReadData: EcucBooleanParamDef defaultValue = false

+parameter

183 of 212

+parameter

+parameter

CanIfRxPduCanIdRange: EcucParamConfContainerDef

CanIfRxPduHrhIdRef: EcucReferenceDef

-

# \$ %&'

 

!" "

+destination

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+destination

+literal +literal

+literal

+parameter

+literal

+literal

+literal

+parameter

+parameter

**Figure 10.7: AR\_EcucDef\_CanIfRxPduCfg**

— AUTOSAR CONFIDENTIAL —

- 

+reference

+parameter

+reference

CanIfRxPduReadNotifyStatus: EcucBooleanParamDef defaultValue = False

> CanIfRxPduRef: EcucReferenceDef

CanIfRxPduUserRxIndicationUL: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

+literal +parameter

CanIfRxPduCanId: EcucIntegerParamDef

CanIfRxPduCanIdRangeUpperCanId:

Document ID 012: AUTOSAR\_SWS\_CANInterface

CanIfRxPduDataLength: EcucIntegerParamDef

CanIfRxPduDataLengthCheck: EcucBooleanParamDef defaultValue = true

STANDARD\_CAN: EcucEnumerationLiteralDef EXTENDED\_CAN: EcucEnumerationLiteralDef

STANDARD\_FD\_CAN: EcucEnumerationLiteralDef EXTENDED\_FD\_CAN: EcucEnumerationLiteralDef

STANDARD\_NO\_FD\_CAN: EcucEnumerationLiteralDef EXTENDED\_NO\_FD\_CAN: EcucEnumerationLiteralDef

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PDUR: EcucEnumerationLiteralDef

XCP: EcucEnumerationLiteralDef

J1939NM: EcucEnumerationLiteralDef

CAN\_TSYN: EcucEnumerationLiteralDef

CAN\_NM: EcucEnumerationLiteralDef

J1939TP: EcucEnumerationLiteralDef

CAN\_TP: EcucEnumerationLiteralDef CDD: EcucEnumerationLiteralDef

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

**Description** This parameter defines the upper layer module to which the

CDD Complex Driver

— AUTOSAR CONFIDENTIAL —

<span id="page-184-0"></span>CanIfPublicPnSupport

**Name** CanIfDispatchUserCheckTrcvWakeFlagIndicationUL [ECUC\_CanIf\_00792]

be configurable.

**Range** CAN\_SM CAN State Manager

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

dependency: CanIfDispatchUserCheckTrcvWakeFlagIndicationUL,

CheckTrcvWakeFlagIndication from the Driver modules have to be routed. If CanIfPublicPnSupport equals False, this parameter shall not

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

CanIfDispatchUserClearTrcvWufFlagIndicationUL equals CAN\_SM the name of <User\_ClearTrcvWufFlagIndication> is fixed. If it equals CDD, the name is selectable. If CanIfPublicPnSupport equals False, this

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: CanIfDispatchUserClearTrcvWufFlagIndicationUL,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Name** CanIfDispatchUserClearTrcvWufFlagIndicationName [ECUC\_CanIf\_00789]

<span id="page-185-0"></span>dependency: CanIfPublicPnSupport

<User\_ClearTrcvWufFlagIndication>. If

parameter shall not be configurable.

**Post-build time** –

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

CanIfPublicPnSupport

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

**Range** CAN\_SM CAN State Manager

configurable.

**Type** EcucEnumerationParamDef

false

false

**Description** This parameter defines the upper layer module to which the

**Post-build time** –

**Post-build time** –

not be configurable.

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

dependency: CanIfPublicPnSupport

**Name** CanIfDispatchUserConfirmPnAvailabilityName [ECUC\_CanIf\_00819]

**Description** This parameter defines the name of <User\_ConfirmPnAvailability>. If

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

CanIfDispatchUserConfirmPnAvailabilityUL equals CAN\_SM the name of <User\_ConfirmPnAvailability> is fixed. If it equals CDD, the name is selectable. If CanIfPublicPnSupport equals False, this parameter shall

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-186-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

<span id="page-186-1"></span>ClearTrcvWufFlagIndication from the Driver modules have to be routed. If CanIfPublicPnSupport equals False, this parameter shall not be

**Parent Container** [CanIfDispatchCfg](#page-183-3)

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

ConfirmPnAvailability notification from the Driver modules have to be routed. If CanIfPublicPnSupport equals False, this parameter shall not

**Post-build time** –

**Name** CanIfDispatchUserConfirmPnAvailabilityUL [ECUC\_CanIf\_00820]

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

parameter depends on the parameter CanIfDispatchUserCtrlBusOffUL. If CanIfDispatchUserCtrlBusOffUL equals CAN\_SM the name of <User\_ControllerBusOff> is fixed. If CanIfDispatchUserCtrlBusOffUL equals CDD, the name of <User\_ControllerBusOff> is selectable.

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Description** This parameter defines the upper layer module to which the

**Post-build time** –

**Post-build time** –

**Name** CanIfDispatchUserCtrlBusOffName [ECUC\_CanIf\_00525]

dependency: CanIfPublicPnSupport

**Description** This parameter defines the name of <User\_ControllerBusOff>. This

— AUTOSAR CONFIDENTIAL —

CanIfPublicPnSupport

be configurable.

**Range** CAN\_SM CAN State Manager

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

false

**Multiplicity** 0..1

**Length** 1–32

**Default Value**

**Multiplicity**

188 of 212

**Regular Expression Post-Build Variant**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

VARIANT-POST-BUILD

<span id="page-188-0"></span>VARIANT-POST-BUILD

<span id="page-188-1"></span>VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

notifications of all ControllerBusOff events from the CAN Driver modules have to be routed via <User\_ControllerBusOff>. There is no possibility to configure no upper layer (UL) module as the provider of

**Pre-compile time** X VARIANT-PRE-COMPILE

CanIfDispatchUserCtrlModeIndicationUL equals CAN\_SM the name of

CanIfDispatchUserCtrlModeIndicationUL equals CDD, the name of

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

**Description** This parameter defines the name of <User\_ControllerModeIndication>. This parameter depends on the parameter CanIfDispatchUserCtrlModeIndicationUL. If

<User\_ControllerModeIndication> is fixed. If

— AUTOSAR CONFIDENTIAL —

<User\_ControllerModeIndication> is selectable.

**Range** CAN\_SM CAN State Manager

**Description** This parameter defines the upper layer (UL) module to which the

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

**Regular Expression**

**Parent Container** [CanIfDispatchCfg](#page-183-3)

**Type** EcucFunctionNameDef

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

false

**Value**

**Class**

**Multiplicity**

VARIANT-POST-BUILD

<span id="page-189-0"></span>VARIANT-POST-BUILD

<span id="page-189-1"></span>VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Post-Build Variant**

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

CanIfDispatchUserTrcvModeIndicationUL equals CAN\_SM the name

CanIfDispatchUserTrcvModeIndicationUL equals CDD, the name of

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Name** CanIfDispatchUserCtrlModeIndicationUL [ECUC\_CanIf\_00684]

**Description** This parameter defines the upper layer (UL) module to which the

CDD Complex Driver

**Range** CAN\_SM CAN State Manager

**Post-build time** –

**Name** CanIfDispatchUserTrcvModeIndicationName [ECUC\_CanIf\_00685]

**Description** This parameter defines the name of <User\_TrcvModeIndication>. This parameter depends on the parameter CanIfDispatchUserTrcvModeIndicationUL. If

of <User\_TrcvModeIndication> is fixed. If

<User\_TrcvModeIndication> is selectable.

— AUTOSAR CONFIDENTIAL —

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

**Description** This parameter defines the name of <User\_ValidateWakeupEvent>. This parameter depends on the parameter CanIfDispatchUserValidateWakeupEventUL. If

of <User\_ValidateWakeupEvent> is fixed. If

<User\_ValidateWakeupEvent> is selectable.

<span id="page-191-1"></span>CanIfDispatchUserValidateWakeupEventUL equals ECUM, the name

CanIfDispatchUserValidateWakeupEventUL equals CDD, the name of

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

<span id="page-191-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

dependency: CanIfDispatchUserValidateWakeupEventUL

notifications about positive former requested wake up sources have to

**Post-build time** –

**Post-build time** –

**Name** CanIfDispatchUserValidateWakeupEventUL [ECUC\_CanIf\_00549]

**Description** This parameter defines the upper layer (UL) module to which the

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

be routed via <User\_ValidateWakeupEvent>.

ECUM ECU State Manager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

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

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: ECU

**Class**

> CanIfDispatchUserValidateWakeupEventName: EcucFunctionNameDef

> > CAN\_SM: EcucEnumerationLiteralDef CDD: EcucEnumerationLiteralDef

ECUM: EcucEnumerationLiteralDef CDD: EcucEnumerationLiteralDef

CAN\_SM: EcucEnumerationLiteralDef

CAN\_SM: EcucEnumerationLiteralDef CDD: EcucEnumerationLiteralDef

CanIfDispatchUserConfirmPnAvailabilityName: EcucFunctionNameDef

CAN\_SM: EcucEnumerationLiteralDef

CanIfDispatchUserCheckTrcvWakeFlagIndicationName: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal

+literal

+literal

+literal

<span id="page-193-1"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

+literal

+literal

+literal

+literal

+parameter

+literal

+literal

+literal

+literal

CDD: EcucEnumerationLiteralDef

CAN\_SM: EcucEnumerationLiteralDef

CDD: EcucEnumerationLiteralDef

CAN\_SM: EcucEnumerationLiteralDef

CDD: EcucEnumerationLiteralDef

CanIfDispatchUserTrcvModeIndicationName: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

+parameter

CanIfDispatchCfg: EcucParamConfContainerDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**SWS Item** [ECUC\_CanIf\_00546]

<span id="page-193-0"></span>**10.1.9 CanIfCtrlCfg**

194 of 212

CanIfDispatchUserCtrlBusOffName: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

CanIfDispatchUserCtrlBusOffUL: EcucEnumerationParamDef

CanIfDispatchUserValidateWakeupEventUL: EcucEnumerationParamDef

CanIfDispatchUserCtrlModeIndicationName: EcucFunctionNameDef

CanIfDispatchUserCtrlModeIndicationUL: EcucEnumerationParamDef

CanIfDispatchUserTrcvModeIndicationUL: EcucEnumerationParamDef

CanIfDispatchUserClearTrcvWufFlagIndicationName: EcucFunctionNameDef

CanIfDispatchUserClearTrcvWufFlagIndicationUL: EcucEnumerationParamDef

CanIfDispatchUserCheckTrcvWakeFlagIndicationUL: EcucEnumerationParamDef

**Figure 10.8: AR\_EcucDef\_CanIfDispatchCfg**

— AUTOSAR CONFIDENTIAL —

CanIfDispatchUserConfirmPnAvailabilityUL: EcucEnumerationParamDef

upperMultiplicity = 1 CDD: EcucEnumerationLiteralDef

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

lowerMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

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

<span id="page-194-1"></span>**Link time** – **Post-build time** –

True: Enabled False: Disabled

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Name** CanIfCtrlWakeupSupport [ECUC\_CanIf\_00637]

CAN controller by an underlying CAN Driver module. This container is

<span id="page-194-0"></span>Controller. Each controller of all connected CAN Driver modules shall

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

<span id="page-195-0"></span>controller from the CAN Driver module to be served by the CAN Interface module. The following parameters of CanController config

Range: 0..max. number of underlying supported CAN controllers

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

CanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

CanControllerId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true

min = 0 max = 255

Document ID 012: AUTOSAR\_SWS\_CANInterface

+parameter

**Link time** X VARIANT-LINK-TIME,

CanIfCtrlCanCtrlRef: EcucReferenceDef requiresSymbolicNameValue = true

CanIfCtrlId: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 255

**Figure 10.9: AR\_EcucDef\_CanIfCtrlCfg**

— AUTOSAR CONFIDENTIAL —

+parameter

+parameter

+reference

CanIfCtrlWakeupSupport: EcucBooleanParamDef defaultValue = False

container shall be referenced by this link: CanControllerId,

**Parent Container** [CanIfCtrlCfg](#page-193-1)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

+container

+subContainer

196 of 212

CanIfCtrlDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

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

> CanGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

of an adressed CAN controller by an underlying CAN Driver module. This container is configurable per CAN

+destination

<span id="page-197-1"></span>CAN transceivers by each underlying CAN Transceiver Driver module. For each CAN transceiver Driver a seperate instance of this container

> VARIANT-LINK-TIME, VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE,

+destination

**Included Containers**

-

 

 -

<span id="page-197-0"></span>**10.1.11 CanIfTrcvDrvCfg**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

198 of 212

 

 -

**SWS Item** [ECUC\_CanIf\_00273] **Container Name** CanIfTrcvDrvCfg

 

 

+reference

shall be provided.

**Link time** – **Post-build time** –

false

+reference

 -

**Figure 10.10: AR\_EcucDef\_CanIfCtrlDrvCfg**

**Description** This container contains the configuration (parameters) of all addressed

— AUTOSAR CONFIDENTIAL —

CanIfCtrlDrvInitHohConfigRef: EcucReferenceDef

CanIfCtrlDrvNameRef: EcucReferenceDef

 

CanIfCtrlDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Container Name Multiplicity Scope / Dependency**

[CanIfCtrlCfg](#page-193-1) 1..\* This container contains the configuration (parameters)

controller.

one addressed CAN transceiver by the underlying CAN Transceiver Driver module. For each CAN transceiver a seperate instance of this container has to be provided.

> CanIfTrcvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-198-2"></span>addressed CAN transceiver by the underlying CAN Transceiver Driver

VARIANT-LINK-TIME, VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

module. For each CAN transceiver a seperate instance of this

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-198-1"></span>parameter Transceiver. Each transceiver of all connected CAN Transceiver Driver modules shall be assigned to one specific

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

CanIfTrcvDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

**SWS Item** [ECUC\_CanIf\_00587]

false

**Name** CanIfTrcvId [ECUC\_CanIf\_00654]

**Container Name** CanIfTrcvCfg

**Parent Container** [CanIfTrcvCfg](#page-198-2)

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

[CanIfTrcvCfg](#page-198-2) 1..\* This container contains the configuration (parameters) of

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

**Parent Container** [CanIfTrcvCfg](#page-198-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTrcvCfg](#page-198-2)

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

CanTrcvChannel: EcucParamConfContainerDef

CanTrcvChannelId: EcucIntegerParamDef symbolicNameValue = true

max = 255

+parameter

upperMultiplicity = \* lowerMultiplicity = 1

VARIANT-LINK-TIME, VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

CanTrcvWakeupSourceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

CanIfTrcvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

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

+subContainer

CanIfTrcvWakeupSupport: EcucBooleanParamDef defaultValue = false

CanIfTrcvId: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 255

+parameter

+parameter

CanIfTrcvCanTrcvRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

**Figure 10.12: AR\_EcucDef\_CanIfTrcvCfg**

**Description** This container contains the references to the configuration setup of

**Pre-compile time** X VARIANT-PRE-COMPILE,

each hardware receive object (HRH).

<span id="page-200-1"></span>each underlying CAN Driver.

**Link time** – **Post-build time** –

[CanIfHrhCfg](#page-203-2) 0..\* This container contains configuration parameters for

[CanIfHthCfg](#page-201-2) 0..\* This container contains parameters related to each HTH.

— AUTOSAR CONFIDENTIAL —

CanIfTrcvDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

<span id="page-201-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Figure 10.13: AR\_EcucDef\_CanIfInitHohCfg**

**Description** This container contains parameters related to each HTH.

**Description** Reference to controller Id to which the HTH belongs to. A controller can contain one or more HTHs.

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfInitCfg: EcucParamConfContainerDef

CanIfInitHohCfg: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item** [ECUC\_CanIf\_00258]

<span id="page-201-2"></span>true

**Name** CanIfHthCanCtrlIdRef [ECUC\_CanIf\_00625]

**Container Name** CanIfHthCfg

**Parent Container** [CanIfHthCfg](#page-201-2)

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

reference:

false

+reference

+reference

**Type** Symbolic name reference to CanHardwareObject

**Post-build time** –

CanIfHthIdSymRef: EcucReferenceDef requiresSymbolicNameValue = true

CanIfHthCanCtrlIdRef: EcucReferenceDef

**Description** The parameter refers to a particular HTH object in the CanDrv

<span id="page-202-1"></span>configuration (see CanHardwareObject ECUC\_Can\_00324).

**Pre-compile time** X VARIANT-PRE-COMPILE

CanObjectId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true

+destination

+destination

min = 0 max = 65535

**Figure 10.14: AR\_EcucDef\_CanIfHthCfg**

— AUTOSAR CONFIDENTIAL —

VARIANT-POST-BUILD

CanHardwareObject: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

Document ID 012: AUTOSAR\_SWS\_CANInterface

+parameter +parameter

CanHandleType: EcucEnumerationParamDef

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Link time** X VARIANT-LINK-TIME,

• CanHandleType (see ECUC\_Can\_00323) • CanObjectId (see ECUC\_Can\_00326)

CanIf receives the following information of the CanDrv module by this

**Parent Container** [CanIfHthCfg](#page-201-2)

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-202-0"></span>**10.1.15 CanIfHrhCfg**

203 of 212

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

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

<span id="page-203-0"></span>CAN Driver configuration to define, for which HRH a software filtering

True: Software filtering is enabled False: Software filtering is enabled

<span id="page-203-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-203-2"></span>receive object (HRH).

**Name** CanIfHrhSoftwareFilter [ECUC\_CanIf\_00632]

**Container Name** CanIfHrhCfg

**Parent Container** [CanIfHrhCfg](#page-203-2)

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

**Parent Container** [CanIfHrhCfg](#page-203-2)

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

reference:

true

**Container Name Multiplicity Scope / Dependency**

**Type** Symbolic name reference to CanHardwareObject

**Description** The parameter refers to a particular HRH object in the CanDrv

[CanIfHrhRangeCfg](#page-205-1) 0..\* Defines the parameters required for configurating

— AUTOSAR CONFIDENTIAL —

<span id="page-204-0"></span>configuration (see CanHardwareObject ECUC\_Can\_00324).

**Pre-compile time** X VARIANT-PRE-COMPILE

multiple CANID ranges for a given same HRH.

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

• CanHandleType (see ECUC\_Can\_00323) • CanObjectId (see ECUC\_Can\_00326)

CanIf receives the following information of the CanDrv module by this

**Parent Container** [CanIfHrhCfg](#page-203-2)

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Value**

**Class**

> CanHardwareObject: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> CanHandleType: EcucEnumerationParamDef

+parameter

CanObjectId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true

Document ID 012: AUTOSAR\_SWS\_CANInterface

min = 0 max = 65535

+parameter

+destination

+destination

CanIfHrhIdSymRef: EcucReferenceDef requiresSymbolicNameValue = true

CanIfHrhSoftwareFilter: EcucBooleanParamDef defaultValue = True

CanIfHrhRangeCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.15: AR\_EcucDef\_CanIfHrhCfg**

**Description** Defines the parameters required for configurating multiple CANID ranges for a given same HRH.

— AUTOSAR CONFIDENTIAL —

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

CanIfHrhCanCtrlIdRef: EcucReferenceDef

+reference

+reference

+subContainer

+parameter

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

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

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Name** CanIfHrhRangeBaseId [ECUC\_CanIf\_00825]

**Description** CAN Identifier used as base value in combination with

CanIfHrhRangeRxPduRangeCanIdType.

<span id="page-206-0"></span>CanIfHrhRangeMask for a masked ID range in which all CAN Ids shall pass the software filtering. The size of this parameter is limited by

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-206-1"></span>masked ID range in which all CAN Ids shall pass the software filtering.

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

<span id="page-207-1"></span>definition, in which all CAN Ids shall pass the software filtering.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

only (29 bit). STANDARD All the CANIDs are of type standard only (11bit).

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-207-0"></span>definition, in which all CAN Ids shall pass the software filtering.

Document ID 012: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-207-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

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

> STANDARD: EcucEnumerationLiteralDef

> EXTENDED: EcucEnumerationLiteralDef

+literal

<span id="page-208-1"></span>Document ID 012: AUTOSAR\_SWS\_CANInterface

+literal

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

> CanIfHrhRangeRxPduLowerCanId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 536870911

CanIfHrhRangeRxPduRangeCanIdType: EcucEnumerationParamDef

> CanIfHrhRangeBaseId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 536870911

CanIfHrhRangeMask: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 536870911

**Figure 10.16: AR\_EcucDef\_CanIfHrhRangeCfg**

— AUTOSAR CONFIDENTIAL —

CanIfHrhRangeRxPduUpperCanId: EcucIntegerParamDef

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

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhRangeCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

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

> CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

**Scope / Dependency** scope: local

CanIfBufferSize: EcucIntegerParamDef

**Figure 10.17: AR\_EcucDef\_CanIfBufferCfg**

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

CanIfBufferHthRef: EcucReferenceDef

min = 0 max = 255 defaultValue = 0

+reference

+parameter

CanIfBufferCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**No Included Containers**

<span id="page-211-0"></span>**A Not applicable requirements**

212 of 212

<span id="page-211-1"></span>**[SWS\_CANIF\_00999]** d These requirements are not applicable to this specification. c*[\(SRS\\_BSW\\_00159,](#page-22-3) [SRS\\_BSW\\_00167,](#page-22-4) [SRS\\_BSW\\_00170,](#page-22-5) [SRS\\_BSW\\_00416,](#page-24-8) [SRS\\_BSW\\_00168,](#page-22-6) [SRS\\_BSW\\_00423,](#page-24-9) [SRS\\_BSW\\_00424,](#page-24-10) [SRS\\_BSW\\_00425,](#page-24-11) [SRS\\_BSW\\_00426,](#page-24-12) [SRS\\_BSW\\_00427,](#page-24-13) [SRS\\_BSW\\_00428,](#page-24-14) [SRS\\_BSW\\_00429,](#page-24-15) [SRS\\_BSW\\_00432,](#page-24-16) [SRS\\_BSW\\_00433,](#page-25-20) [SRS\\_BSW\\_00336,](#page-23-1) [SRS\\_BSW\\_00417,](#page-24-17) [SRS\\_BSW\\_00164,](#page-22-7) [SRS\\_BSW\\_00007,](#page-22-8) [SRS\\_BSW\\_00307,](#page-22-9) [SRS\\_BSW\\_00373,](#page-24-18) [SRS\\_BSW\\_00328,](#page-23-3) [SRS\\_BSW\\_00378,](#page-24-19) [SRS\\_BSW\\_00306,](#page-22-10) [SRS\\_BSW\\_00308,](#page-22-11) [SRS\\_BSW\\_00309,](#page-22-12) [SRS\\_BSW\\_00330,](#page-23-4) [SRS\\_BSW\\_00172,](#page-22-13) [SRS\\_BSW\\_00010,](#page-22-14)*

— AUTOSAR CONFIDENTIAL —

Document ID 012: AUTOSAR\_SWS\_CANInterface

*[SRS\\_BSW\\_00341,](#page-24-20) [SRS\\_BSW\\_00334,](#page-23-5) [SRS\\_Can\\_01139,](#page-26-8) [SRS\\_Can\\_01014\)](#page-25-21)*