**Document Title** Specification of CAN Interface

**Document Change History**

• Update reference to ISO

• Changed Document Status from

• Receive Data Length Check per Pdu • Remove dummy implementations for

• BusMirroring (CONC\_634)

Cancel Transmit APIs • Header File Cleanup

• Minor corrections • Editorial changes

• Remove CCMSM

and variants

— AUTOSAR CONFIDENTIAL —

• Editorial changes

• Introduction of Runtime errors • Replace Can\_ReturnType with Std\_ReturnType overlay

• Rework MetaData handling • Reliable TxConfirmation

• Removed deprecated APIs

• Error Active/Passive State API

• Clarified wakeup, buffering, transmit,

Document ID 12: AUTOSAR\_SWS\_CANInterface

11898-1:2015 • Minor corrections • Editorial changes

Final to published

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

1 of 210

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 12

• Full CAN FD Support

• Small improvements

• Can\_IdType handling • Small improvements

CAN • Removed

• Global Time Synchronization over

CanIf\_CancelTxConfirmation

• Removed BSW Exclusive areas • Set ICOM support to optional

• Restricted PDU mode changes • Removed critical section handling

• Set CanIfInitRefCfgSet oboslete • Pretended Networking section

• CAN FD (without DLC extension) • Pretended Networking (ICOM)

• Relation between PDUs & HOHs

Document ID 12: AUTOSAR\_SWS\_CANInterface

• Post-build loadable concept

• Partial Networking Support • Improved Transmit Buffering • Improved Error Detection

• Heavy Duty Vehicle (J1939) support • PduModes and PnTxFilter for clean

description in [chapter](#page-127-0) [9](#page-127-0)

• Small improvements

wake-up

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2 of 210

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

— AUTOSAR CONFIDENTIAL —

• Updated chapters "Version Checking" and "Published

assigned to one I-PDU

• Multiple CAN IDs could optionally be

• Wake-up validation optionally only

• Asynch. mode indication call-backs instead of synch. mode changes • No automatic PDU channel mode change when CC mode changes • TxConfirmation state entered for

Information"

via NM PDUs

BusOff Recovery

• HOH definition

TransceiverId

L-PDU

Administration Legal disclaimer revised

— AUTOSAR CONFIDENTIAL —

MetaModel.

• WakeupSourceRefIn and WakeupSourceRefOut

and Can\_HwHandleType • Transceiver types of chapter 8. shifted to transceiver SWS

• abstracted ControllerId and

and CanIf\_ControllerInit

controller/transceiver;

• Legal disclaimer revised

wakeupSource)

• No changing of baudrate via CanIf

• Wake up mechanism adapted to environment behavior (network ->

• Mode changes made asynchronous • no complete state machine in CanIf, just buffered states per controller

• Replaced chapter 10 content with generated tables from AUTOSAR

Document ID 12: AUTOSAR\_SWS\_CANInterface

• Dispatcher adapted because of CDD • TxBuffering: only one buffer per

• PduInfoPtr instead of SduDataPtr • Introduction of Can\_GeneralTypes.h

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

3 of 210

Administration

Administration

Administration

• Interface abstraction: network related interface changed into a

• Wakeup mechanism completely

• Scheduled main functions skipped due to changed BSW Scheduler

reworked, APIs added & changed for

controller related one

• Initialization changed (flat

• Document meta information

• Small layout adaptations made

• Header file structure changed • Support of mixed mode operation (Standard CAN & Extended CAN in parallel on one network) added • Support of CAN Transceiver API

<User>\_DlcErrorNotification deleted

• Pre-compile/Link-Time/Post-Built definition for configuration parameters partly changed

• Re-entrant interface call allowed for

• Support of memory mapping added • Configuration container structure

• Various of clarification extensions

Document ID 12: AUTOSAR\_SWS\_CANInterface

• Support of AUTOSAR BSW

Wakeup

initialization)

responsibility

certain APIs

reworked

Administration Second Release

Administration Initial Release

— AUTOSAR CONFIDENTIAL —

Scheduler added

and corrections

extended

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2006-05-16 2.0.0 AUTOSAR

2005-05-31 1.0.0 AUTOSAR

4 of 210

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

5 of 210

writing from the publisher.

**Table of Contents**

6 of 210

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-12-0) 13

[3 Related documentation](#page-14-0) 15

[4 Constraints and assumptions](#page-16-0) 17

[5 Dependencies to other modules](#page-17-0) 18

[6 Requirements Tracing](#page-22-0) 23

[7 Functional specification](#page-27-0) 28

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

[7.1 General Functionality](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2 Hardware object handles](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3 Static L-PDUs](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4 Dynamic L-PDUs](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.4.1 Dynamic Transmit L-PDUs](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [7.4.2 Dynamic receive L-PDUs](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [7.5 Physical channel view](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.6 CAN Hardware Unit](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.7 BasicCAN and FullCAN reception](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [7.8 Initialization](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.9 Transmit request](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.10 Transmit data flow](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.11 Transmit buffering](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.11.1 General behavior](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.11.2 Buffer characteristics](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [7.11.2.1 Storage of L-PDUs in the transmit L-PDU buffer](#page-42-1) . . . 43 [7.11.2.2 Clearance of transmit L-PDU buffers](#page-43-0) . . . . . . . . . 44 [7.11.2.3 Initialization of transmit L-PDU buffers](#page-44-0) . . . . . . . . 45 [7.11.3 Data integrity of transmit L-PDU buffers](#page-44-1) . . . . . . . . . . . . 45

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . 15 [3.2 Related specification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Limitations](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2 Applicability to car domains](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17

[5.1 Upper Protocol Layers](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2 Initialization: Ecu State Manager](#page-18-1) . . . . . . . . . . . . . . . . . . . . . 19 [5.3 Mode Control: CAN State Manager](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19 [5.4 Lower layers: CAN Driver](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.5 Lower layers: CAN Transceiver Driver](#page-19-0) . . . . . . . . . . . . . . . . . . 20 [5.6 Configuration](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.7 File structure](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.7.1 Code file structure](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.7.2 Header file structure](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . 22

[7.12 Transmit confirmation](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.13 Receive data flow](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.14 Receive indication](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.15 Read received data](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.16 Read Tx/Rx notification status](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51 [7.17 Data integrity](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.18 CAN Controller Mode](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.18.1 General Functionality](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . 52 [7.18.2 CAN Controller Operation Modes](#page-52-0) . . . . . . . . . . . . . . . 53 [7.18.3 Controller Mode Transitions](#page-53-0) . . . . . . . . . . . . . . . . . . . 54 [7.18.4 Wake-up](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.18.4.1 Wake-up detection](#page-54-1) . . . . . . . . . . . . . . . . . . . 55 [7.18.4.2 Wake-up Validation](#page-55-0) . . . . . . . . . . . . . . . . . . . 56

[7.19 PDU channel mode control](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.19.1 PDU channel groups](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . 57 [7.19.2 PDU channel modes](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . 58 [7.19.2.1 CANIF\\_OFFLINE](#page-58-0) . . . . . . . . . . . . . . . . . . . . 59 [7.19.2.2 CANIF\\_ONLINE](#page-59-0) . . . . . . . . . . . . . . . . . . . . 60 [7.19.2.3 CANIF\\_OFFLINE\\_ACTIVE](#page-60-0) . . . . . . . . . . . . . . 61

[7.20 Software receive filter](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.20.1 Software filtering concept](#page-60-2) . . . . . . . . . . . . . . . . . . . . 61 [7.20.2 Software filter algorithms](#page-62-0) . . . . . . . . . . . . . . . . . . . . 63 [7.21 Data Length Check](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.22 L-SDU dispatcher to upper layers](#page-62-2) . . . . . . . . . . . . . . . . . . . . . 63 [7.23 Polling mode](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.24 Multiple CAN Driver support](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.24.1 Transmit requests by using multiple CAN Drivers](#page-64-0) . . . . . . . 65 [7.24.2 Notification mechanism using multiple CAN Drivers](#page-65-0) . . . . . 66 [7.25 Partial Networking](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.26 CAN FD Support](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.27 Error classification](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.27.1 Development Errors](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . 70 [7.27.2 Runtime Errors](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.27.3 Transient Faults](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.27.4 Production Errors](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.27.5 Extended Production Errors](#page-70-2) . . . . . . . . . . . . . . . . . . . 71 [7.28 Error detection](#page-70-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.29 Error notification](#page-70-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71

[8 API specification](#page-71-0) 72

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

7 of 210

[8.1 Imported types](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.2 Type definitions](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.2.1 CanIf\\_ConfigType](#page-71-3) . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.2.2 CanIf\\_PduModeType](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . 73 [8.2.3 CanIf\\_NotifStatusType](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . 73 [8.3 Function definitions](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74

[8.3.1 CanIf\\_Init](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.3.2 CanIf\\_DeInit](#page-73-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.3.3 CanIf\\_SetControllerMode](#page-74-0) . . . . . . . . . . . . . . . . . . . . 75 [8.3.4 CanIf\\_GetControllerMode](#page-75-0) . . . . . . . . . . . . . . . . . . . . 76 [8.3.5 CanIf\\_GetControllerErrorState](#page-76-0) . . . . . . . . . . . . . . . . . 77 [8.3.6 CanIf\\_Transmit](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.3.7 CanIf\\_ReadRxPduData](#page-79-0) . . . . . . . . . . . . . . . . . . . . . 80 [8.3.8 CanIf\\_ReadTxNotifStatus](#page-80-0) . . . . . . . . . . . . . . . . . . . . 81 [8.3.9 CanIf\\_ReadRxNotifStatus](#page-81-0) . . . . . . . . . . . . . . . . . . . . 82 [8.3.10 CanIf\\_SetPduMode](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . 82 [8.3.11 CanIf\\_GetPduMode](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . 83 [8.3.12 CanIf\\_GetVersionInfo](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . 84 [8.3.13 CanIf\\_SetDynamicTxId](#page-84-0) . . . . . . . . . . . . . . . . . . . . . 85 [8.3.14 CanIf\\_SetTrcvMode](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . 85 [8.3.15 CanIf\\_GetTrcvMode](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . 87 [8.3.16 CanIf\\_GetTrcvWakeupReason](#page-87-0) . . . . . . . . . . . . . . . . . 88 [8.3.17 CanIf\\_SetTrcvWakeupMode](#page-88-0) . . . . . . . . . . . . . . . . . . 89 [8.3.18 CanIf\\_CheckWakeup](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . 91 [8.3.19 CanIf\\_CheckValidation](#page-91-0) . . . . . . . . . . . . . . . . . . . . . 92 [8.3.20 CanIf\\_GetTxConfirmationState](#page-92-0) . . . . . . . . . . . . . . . . . 93 [8.3.21 CanIf\\_ClearTrcvWufFlag](#page-93-0) . . . . . . . . . . . . . . . . . . . . 94 [8.3.22 CanIf\\_CheckTrcvWakeFlag](#page-94-0) . . . . . . . . . . . . . . . . . . . 95 [8.3.23 CanIf\\_SetBaudrate](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . 96 [8.3.24 CanIf\\_SetIcomConfiguration](#page-96-0) . . . . . . . . . . . . . . . . . . 97 [8.3.25 CanIf\\_GetControllerRxErrorCounter](#page-96-1) . . . . . . . . . . . . . . 97 [8.3.26 CanIf\\_GetControllerTxErrorCounter](#page-97-0) . . . . . . . . . . . . . . 98 [8.3.27 CanIf\\_EnableBusMirroring](#page-98-0) . . . . . . . . . . . . . . . . . . . 99 [8.4 Callback notifications](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.4.1 CanIf\\_TriggerTransmit](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . 100 [8.4.2 CanIf\\_TxConfirmation](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . 101 [8.4.3 CanIf\\_RxIndication](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . 102 [8.4.4 CanIf\\_ControllerBusOff](#page-102-0) . . . . . . . . . . . . . . . . . . . . . 103 [8.4.5 CanIf\\_ConfirmPnAvailability](#page-103-0) . . . . . . . . . . . . . . . . . . 104 [8.4.6 CanIf\\_ClearTrcvWufFlagIndication](#page-104-0) . . . . . . . . . . . . . . . 105 [8.4.7 CanIf\\_CheckTrcvWakeFlagIndication](#page-105-0) . . . . . . . . . . . . . 106 [8.4.8 CanIf\\_ControllerModeIndication](#page-106-0) . . . . . . . . . . . . . . . . 107 [8.4.9 CanIf\\_TrcvModeIndication](#page-107-0) . . . . . . . . . . . . . . . . . . . 108 [8.4.10 CanIf\\_CurrentIcomConfiguration](#page-108-0) . . . . . . . . . . . . . . . . 109 [8.5 Scheduled functions](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [8.6 Expected interfaces](#page-109-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [8.6.1 Mandatory interfaces](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . 111 [8.6.2 Optional interfaces](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.6.3 Configurable interfaces](#page-112-0) . . . . . . . . . . . . . . . . . . . . . 113 [8.6.3.1 <User\\_TriggerTransmit>](#page-113-0) . . . . . . . . . . . . . . . . 114 [8.6.3.2 <User\\_TxConfirmation>](#page-114-0) . . . . . . . . . . . . . . . . 115 [8.6.3.3 <User\\_RxIndication>](#page-116-0) . . . . . . . . . . . . . . . . . . 117

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

8 of 210

[8.6.3.4 <User\\_ValidateWakeupEvent>](#page-118-0) . . . . . . . . . . . . 119 [8.6.3.5 <User\\_ControllerBusOff>](#page-119-0) . . . . . . . . . . . . . . . 120 [8.6.3.6 <User\\_ConfirmPnAvailability>](#page-120-0) . . . . . . . . . . . . . 121 [8.6.3.7 <User\\_ClearTrcvWufFlagIndication>](#page-121-0) . . . . . . . . . 122 [8.6.3.8 <User\\_CheckTrcvWakeFlagIndication>](#page-122-0) . . . . . . . . 123 [8.6.3.9 <User\\_ControllerModeIndication>](#page-123-0) . . . . . . . . . . 124 [8.6.3.10 <User\\_TrcvModeIndication>](#page-125-0) . . . . . . . . . . . . . . 126

[9 Sequence diagrams](#page-127-0) 128

[10 Configuration specification](#page-146-0) 147

[A Not applicable requirements](#page-209-0) 210

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

9 of 210

[10.1 Containers and configuration parameters](#page-146-1) . . . . . . . . . . . . . . . . . 147 [10.1.1 CanIf](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [10.1.2 CanIfPrivateCfg](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . 150 [10.1.3 CanIfPublicCfg](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [10.1.4 CanIfInitCfg](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 161 [10.1.5 CanIfTxPduCfg](#page-164-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 165 [10.1.6 CanIfRxPduCfg](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . . . . 174 [10.1.7 CanIfRxPduCanIdRange](#page-181-0) . . . . . . . . . . . . . . . . . . . . 182 [10.1.8 CanIfDispatchCfg](#page-181-1) . . . . . . . . . . . . . . . . . . . . . . . . 182 [10.1.9 CanIfCtrlCfg](#page-191-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 192 [10.1.10 CanIfCtrlDrvCfg](#page-194-0) . . . . . . . . . . . . . . . . . . . . . . . . . 195 [10.1.11 CanIfTrcvDrvCfg](#page-195-0) . . . . . . . . . . . . . . . . . . . . . . . . . 196 [10.1.12 CanIfTrcvCfg](#page-196-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 197 [10.1.13 CanIfInitHohCfg](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . . . 199 [10.1.14 CanIfHthCfg](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 200 [10.1.15 CanIfHrhCfg](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 202 [10.1.16 CanIfHrhRangeCfg](#page-203-0) . . . . . . . . . . . . . . . . . . . . . . . 204 [10.1.17 CanIfBufferCfg](#page-206-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 207

[9.1 Transmit request \(single CAN Driver\)](#page-127-1) . . . . . . . . . . . . . . . . . . . 128 [9.2 Transmit request \(multiple CAN Drivers\)](#page-128-0) . . . . . . . . . . . . . . . . . 129 [9.3 Transmit confirmation \(interrupt mode\)](#page-130-0) . . . . . . . . . . . . . . . . . . 131 [9.4 Transmit confirmation \(polling mode\)](#page-131-0) . . . . . . . . . . . . . . . . . . . 132 [9.5 Transmit confirmation \(with buffering\)](#page-132-0) . . . . . . . . . . . . . . . . . . . 133 [9.6 Trigger Transmit Request](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [9.7 Receive indication \(interrupt mode\)](#page-135-0) . . . . . . . . . . . . . . . . . . . . 136 [9.8 Receive indication \(polling mode\)](#page-137-0) . . . . . . . . . . . . . . . . . . . . . 138 [9.9 Read received data](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 140 [9.10 Start CAN network](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [9.11 BusOff notification](#page-143-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [9.12 BusOff recovery](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145

<span id="page-9-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module CAN Interface.

of the CAN Driver for the upper communication layers.

physical CAN channel related view.

10 of 210

This specification describes the functionality, API and the configuration for the

As depicted in [Figure](#page-10-0) [1.1](#page-10-0) the CAN Interface module is located between the low level CAN device drivers (CAN Driver [\[1\]](#page-14-2) and Transceiver Driver [\[2\]](#page-14-3)) and the upper communication service layers (i.e. CAN State Manager [\[3\]](#page-14-4), CAN Network Management [\[4\]](#page-14-5), CAN Transport Protocol [\[5\]](#page-14-6), PDU Router [\[6\]](#page-14-7)). It represents the interface to the services

The CAN Interface module provides a unique interface to manage different CAN hardware device types like CAN Controllers and CAN Transceivers used by the defined ECU hardware layout. Thus multiple underlying internal and external CAN Controllers/CAN Transceivers can be controlled by the CAN State Managers module based on a

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-10-0"></span>**Figure 1.1: AUTOSAR CAN Layer Model (see [\[7\]](#page-14-8))**

The CAN Interface module consists of all CAN hardware independent tasks, which belongs to the CAN communication device drivers of the corresponding ECU. Those functionality is implemented once in the CAN Interface module, so that underlying CAN device drivers only focus on access and control of the corresponding specific CAN

[CanIf](#page-12-1) fulfils main control flow and data flow requirements of the PDU Router and upper layer communication modules of the AUTOSAR COM stack: *transmit request processing*, *transmit confirmation* / *receive indication* / *error notification* and *start* / *stop* of a [CAN Controller](#page-12-2) and thus *waking up* / *participating on a network*. Its data processing and notification API is based on [CAN L-SDUs](#page-12-3), whereas APIs for control

In case of [Transmit Requests](#page-13-0) [CanIf](#page-12-1) completes the [L-PDU](#page-12-4) transmission with corresponding parameters and relays the [CAN L-PDU](#page-12-4) via the appropriate [CanDrv](#page-12-5) to

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

and mode handling provides a [CAN Controller](#page-12-2) related view.

hardware device.

11 of 210

the [CAN Controller](#page-12-2). At reception [CanIf](#page-12-1) distributes the [Received L-PDUs](#page-13-1) as [L-SDUs](#page-12-3) to the upper layer. The assignment between Receive [L-SDU](#page-12-3) and upper layer is statically configured. At transmit confirmation [CanIf](#page-12-1) is responsible for the notifica-

The CAN Interface module provides CAN communication abstracted access to the CAN Driver and CAN Transceiver Driver services for control and supervision of the CAN network. The CAN Interface forwards downwards the status change requests from the CAN State Manager to the lower layer CAN device drivers, and upwards the CAN Driver / CAN Transceiver Driver events are forwarded by the CAN Interface

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

tion of upper layers about successful transmission.

module to e.g. the corresponding NM module.

12 of 210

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

13 of 210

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

14 of 210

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

<span id="page-14-14"></span><span id="page-14-13"></span>[12] ISO 11898-1:2015 – Road vehicles – Controller area network (CAN)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

15 of 210

AUTOSAR\_SWS\_PDURouter

**References**

<span id="page-14-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-15-0"></span>**3.2 Related specification**

quired specification for CAN Interface.

16 of 210

General], which is also valid for CAN Interface.

AUTOSAR provides a General Specification on Basic Software modules [\[9,](#page-14-10) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-16-0"></span>**4 Constraints and assumptions**

<span id="page-16-2"></span>**4.2 Applicability to car domains**

used.

17 of 210

The CAN Interface can be used for CAN communication only and is specifically designed to operate with one or multiple underlying CAN Drivers and CAN Transceiver Drivers. Several CAN Driver modules covering different CAN Hardware Units are represented by just one generic interface as specified in the CAN Driver specification [\[1\]](#page-14-2). As well in the same manner several CAN Transceiver Driver modules covering different CAN Transceiver devices are represented by just one generic interface as specified in the CAN Transceiver Driver specification [\[2,](#page-14-3) Specification of CAN Transceiver Driver].

Please be aware that an active PnTxFilter ensures that the first messages on bus is CanIfTxPduPnFilterPdu. In case that CanIfTxPduPnFilterPdu is the NM-PDU the COM-Stack start up takes care that the PduGroups are disabled until successful transmission of that PDU. However, transmit requests for other PDUs (i.e. initially started PDUs, TP-PDUs, XCP-PDUs) will be rejected until the configured PDU was sent. Only the very first PDU which initiates the Wake-up of the Network has to be the CanIfTx-PduPnFilterPdu. In case communication is ongoing and there is an successful reception of frame with PnTxFilter enabled, PnTxFilter shall be disabled. The PnTxFilter is

in this case not needed since an Ack will be provided by an already active Node.

The CAN Interface can be used for all domain applications when the CAN protocol is

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

Other protocols than CAN (i.e. LIN or FlexRay) are not supported.

<span id="page-16-1"></span>**4.1 Limitations**

<span id="page-17-0"></span>**5 Dependencies to other modules**

[5.1\)](#page-17-1).

18 of 210

This section describes the relations to other modules within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information and services, which are required by the CAN Interface Layer from other modules (see [Figure](#page-17-1)

<span id="page-17-1"></span>**Figure 5.1: CANIF dependencies in AUTOSAR BSW**

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-18-0"></span>**5.1 Upper Protocol Layers**

(Abbr.: [J1939Nm](#page-12-13)).

[section](#page-50-1) [7.17](#page-50-1) ["Data integrity"](#page-50-1).

refer directly to the CAN Hardware.

Controllers and CAN Transceivers.

19 of 210

<span id="page-18-3"></span>**5.4 Lower layers: CAN Driver**

content of received and transmitted frames.

<span id="page-18-1"></span>**5.2 Initialization: Ecu State Manager**

<span id="page-18-2"></span>**5.3 Mode Control: CAN State Manager**

position in the AUTOSAR Basic Software Architecture.

control of operation modes is done in CanSm only.

Inside the AUTOSAR BSW architecture the upper layers of the CAN Interface module (Abbr.: [CanIf](#page-12-1)) are represented by the PDU Router module (Abbr.: [PduR](#page-12-6)), CAN Network Management module (Abbr.: [CanNm](#page-12-7)), CAN Transport Layer module (Abbr.: [CanTp](#page-12-8)), CAN State Manager module (Abbr.: [CanSm](#page-12-9)), ECU State Manager module (Abbr.: [EcuM](#page-12-10)), Complex Driver modules (Abbr.: *CDD*), Universal Calibration Protocol module (Abbr.: *XCP*), Global Time Synchronization over CAN (Abbr.: [CanTSyn](#page-12-11)), J1939 Transport Layer module (Abbr.: [J1939Tp](#page-12-12)) and J1939 Network Management module

The AUTOSAR BSW architecture indicates that the application data buffers are located in the upper layer, to which they belong. Direct access to these buffers is prohibited. The buffer location is passed by the CanIf from or to the CAN Driver module (Abbr.: [CanDrv](#page-12-5)) during transmission and reception. During execution of these transmission/reception indication services buffer location is passed. Data integrity is guaranteed by use of lock mechanisms each time the buffer has been accessed. See

The API used by the CanIf consists of notification services as basic agents for the transfer of CAN related data (i.e. Data Length) to the target upper layer. The call parameters of these services points to the information buffered in the CanDrv or they

In addition, the CanIf supports a callout to the Bus Mirroring module, to report the

The EcuM initializes the CanIf (refer to [\[3,](#page-14-4) Specification of ECU State Manager]).

The CanSm module is responsible for mode control management of all supported CAN

The main lower layer CAN device driver is represented by the CanDrv (see [\[1,](#page-14-2) Specification of CAN Driver]). The CanIf has a close relation to the CanDrv as a result of its

The CanDrv provides a hardware abstracted access to the CAN Controller only, but

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

The CanDrv detects and processes events of the CAN Controllers and notifies those

The CanIf passes operation mode requests of the CanSm to the corresponding under-

[CanDrv](#page-12-5) provides a normalized L-PDU to ensure hardware independence of [CanIf](#page-12-1). The pointer to this normalized L-PDU points either to a temporary buffer (for e.g. data normalizing) or to the CAN hardware dependent [CanDrv](#page-12-5). For [CanIf](#page-12-1) the kind of L-PDU

The CanIf provides notification services used by the CanDrv in all notifications scenarios, for example: *transmit confirmation* [\(subsection](#page-100-0) [8.4.2](#page-100-0) ["CanIf\\_TxConfirmation"](#page-100-0), see [\[SWS\\_CANIF\\_00007\]](#page-100-1)), *receive indication* [\(subsection](#page-101-0) [8.4.3](#page-101-0) ["CanIf\\_RxIndication"](#page-101-0), see [\[SWS\\_CANIF\\_00006\]](#page-101-1)) and *notification of a controller mode change* [\(subsection](#page-106-0)

In case of using multiple CanDrv serving different interrupt vectors these callback services mentioned above must be re-entrant, refer to [section](#page-63-1) [7.24](#page-63-1) ["Multiple CAN Driver](#page-63-1)

The callback services called by the CanDrv are declared and implemented inside the CanIf. The callback services called by the CanIf are declared and placed inside the appropriate upper communication service layer, for example PduR, CanNm, CanTp.

The number of configured CAN Controllers does not necessarily belong to the number of used CAN Transceivers. In case multiple CAN Controllers of a different types operate on the same CAN network, one CAN Transceiver and [CanTrcv](#page-12-14) is sufficient, whereas dependent to the type of the CAN Controller devices one or two different CanDrv are

The second available lower layer CAN device driver is represented by the CanTrcv

Each CanTrcv itself does operation mode control of the CAN Transceiver device. The CanIf just maps all APIs of several underlying CanTrcvs to a unique one, thus CanSm is able to trigger a transition of the corresponding CAN Transceiver modes. No control

The CanIf maps the following services of all underlying CanTrcvs to one unique interface. These are further described in the CAN Transceiver Driver SWS (see [\[2,](#page-14-3) Specifi-

• Unique CanTrcv mode request and read services to manage the operation modes

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

or handling functionality belonging to CanTrcv is done inside the CanIf.

[support"](#page-63-1). Reentrancy of callback functions is specified in [section](#page-99-0) [8.4.](#page-99-0)

The CanIf structure is specified in [section](#page-21-0) [5.7](#page-21-0) ["File structure"](#page-21-0).

needed (see [section](#page-33-1) [7.5](#page-33-1) ["Physical channel view"](#page-33-1)).

(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver]).

cation of CAN Transceiver Driver]):

20 of 210

<span id="page-19-0"></span>**5.5 Lower layers: CAN Transceiver Driver**

of each underlying CAN Transceiver device.

to the CanIf.

lying CAN Controllers.

[8.4.8,](#page-106-0) see [\[SWS\\_CANIF\\_00699\]](#page-106-1)).

buffer is invisible.

• Read service for CAN Transceiver *wake up reason* support.

This section gives a summary of the retrieved information, e.g.:

the available CAN Drivers (see [CanIfCtrlDrvCfg](#page-194-1)).

[Filter](#page-201-1), [CanIfHrhCanCtrlIdRef](#page-202-0), [CanIfHrhIdSymRef](#page-202-1))

time for integration of [CanIf](#page-12-1) inside the AUTOSAR COM stack:

=> Used for dispatching of transmit confirmation services

=> Used for [L-SDU](#page-12-3) dispatching during receive indication

<span id="page-20-0"></span>**5.6 Configuration**

dling of the used underlying CAN Controller.

[CanIfHthIdSymRef](#page-200-1)).

(see [CanIfTxPduId](#page-166-0)).

(see [CanIfRxPduId](#page-175-0)).

[CanIfTxPduCfg](#page-164-1), [CanIfRxPduCfg](#page-173-1)):

21 of 210

• Mode request service to *enable*/*disable*/*clear* wake up event state of each used

CAN transceiver ([CanIf\\_SetTrcvMode\(\)](#page-85-0), see [\[SWS\\_CANIF\\_00287\]](#page-84-2)).

The [CanIf](#page-12-1) design is optimized to manage CAN protocol specific capabilities and han-

The CanIf is capable to change the CAN configuration without a *re-build*. Therefore, the function [CanIf\\_Init\(\)](#page-73-3) (see [\[SWS\\_CANIF\\_00001\]](#page-73-4)) retrieves the required CAN configuration information from configuration containers and parameters, which are specified (linked as references, or additional parameters) in [chapter](#page-146-0) [10,](#page-146-0) see [Figure](#page-147-1) [10.1.](#page-147-1)

• Number of CAN Controllers. The number of CAN Controllers is necessary for dispatching of transmit and receive L-PDUs and for the control of the status of

• Number of Hardware Object Handles. To supervise transmit requests the CAN Interface needs to know the number of HTHs and the assignments between each HTH and the corresponding CAN Controller (see [CanIfHthCanCtrlIdRef](#page-200-0);

• Range of received CAN IDs passing hardware acceptance filter for each hardware object. The CAN Interface uses fixed assignments between HRHs and L-PDUs to be received in the corresponding hardware object to conduct a search algorithm (see [section](#page-60-1) [7.20](#page-60-1) ["Software receive filter"](#page-60-1), see [CanIfHrhSoftware-](#page-201-1)

[CanIf](#page-12-1) needs information about all used upper communication service layers and [L-SDUs](#page-12-3) to be dispatched. The following information has to be set up at configuration

• Transmitting upper layer module and transmit *I-PDU* for each transmit [L-SDU](#page-12-3).

• Receiving upper layer module and receive *I-PDU* for each receive [L-SDU](#page-12-3).

The CanIf needs the description of the controller and the own ECU, which is connected to one or multiple CAN networks. The following information is therefore retrieved from the CAN communication matrix, part of the AUTOSAR system configuration (see

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

• All L-PDUs received on each physical channel of this ECU. => Used for software filtering and receive [L-SDU](#page-12-3) dispatch

• Properties of these L-PDUs (ID, Data Length).

=> Used for the transmit confirmation services

=> Used for the L-PDU dispatch

• Symbolic [L-PDU](#page-12-4)/[L-SDU](#page-12-3) name.

<span id="page-21-0"></span>**5.7 File structure**

*()*

22 of 210

<span id="page-21-1"></span>**5.7.1 Code file structure**

<span id="page-21-2"></span>**5.7.2 Header file structure**

<span id="page-21-3"></span>declared within CanIf.c.

=> Used for the transmit request and Transmit L-PDU dispatch

• Transmitter for each transmitted [L-SDU](#page-12-3) (i.e. PduR, CanNm, CanTp).

• Receiver for each receive [L-SDU](#page-12-3) (i.e. PduR, CanNm, CanTp)

=> Used for the representation of Rx/Tx data buffer addresses

The values for the function pointers for each [CanDrv](#page-12-5) are given at link time.

constants, global data and services that are specified in [CanIf](#page-12-1).c*()*

is enabled (see [CanIfBusMirroringSupport](#page-151-1)).c*[\(SRS\\_Can\\_01172\)](#page-26-0)*

• All [L-SDUs](#page-12-3) that shall be transmitted by each physical channel on this ECU.

=> Used for software filtering, receive indication services, Data Length Check

**[SWS\_CANIF\_00378]** d[CanIf](#page-12-1) shall access the location of the API of all used underlying [CanDrvs](#page-12-5) for link time configuration by a set of function pointers for each [CanDrv](#page-12-5).c

**[SWS\_CANIF\_00672]** dThe header file CanIf.h only contains extern declarations of

Constants, global data types and functions that are only used by [CanIf](#page-12-1) internally, are

**[SWS\_CANIF\_00903]** d[CanIf](#page-12-1) shall include the header file Mirror.h if Bus Mirroring

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-22-0"></span>**6 Requirements Tracing**

The following tables references the requirements specified in [\[10\]](#page-14-11) as well as [\[11\]](#page-14-12) and links to the fulfillment of these. Please note that if column 'Satisfied by' is empty for a specific requirement this means that this requirement is not fulfilled by this document.

shall conform to the MISRA C 2012 Standard.

initialize variables and hardware in a separate

shall be done by the Operating System, complex

provide configuration rules and constraints to

defined in a common API in the Basis-SW

information about their dependency from faults,

Basic Software Modules shall be compatible

<span id="page-22-9"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_CANIF\\_00999\]](#page-209-1)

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

23 of 210

<span id="page-22-7"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt service routines

enable plausibility checks

signal qualities, driver demands

with the strategy used in the system

compiler and platform independent

AUTOSAR CP R19-11

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00001\]](#page-73-4)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

<span id="page-23-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software Modules shall

<span id="page-23-0"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service routines and

shall be kept short

<span id="page-23-3"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software Modules shall

<span id="page-23-4"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros instead of

runtime is critical

24 of 210

<span id="page-23-5"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall provide an

avoid the duplication of code

functions that are running in interrupt context

functions where source code is used and

<span id="page-23-1"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown [\[SWS\\_CANIF\\_00999\]](#page-209-1)

— AUTOSAR CONFIDENTIAL —

XML file that contains the meta data

check passed API parameters for validity

AUTOSAR CP R19-11

[\[SWS\\_CANIF\\_00311\]](#page-75-1) [\[SWS\\_CANIF\\_00313\]](#page-75-2) [\[SWS\\_CANIF\\_00319\]](#page-78-0) [\[SWS\\_CANIF\\_00320\]](#page-78-1) [\[SWS\\_CANIF\\_00325\]](#page-79-1) [\[SWS\\_CANIF\\_00326\]](#page-79-2) [\[SWS\\_CANIF\\_00331\]](#page-80-1) [\[SWS\\_CANIF\\_00336\]](#page-81-2) [\[SWS\\_CANIF\\_00341\]](#page-82-1) [\[SWS\\_CANIF\\_00346\]](#page-83-1) [\[SWS\\_CANIF\\_00352\]](#page-84-3) [\[SWS\\_CANIF\\_00353\]](#page-84-4) [\[SWS\\_CANIF\\_00364\]](#page-87-1) [\[SWS\\_CANIF\\_00398\]](#page-91-1) [\[SWS\\_CANIF\\_00404\]](#page-92-1) [\[SWS\\_CANIF\\_00410\]](#page-101-2) [\[SWS\\_CANIF\\_00416\]](#page-102-1) [\[SWS\\_CANIF\\_00417\]](#page-102-2) [\[SWS\\_CANIF\\_00419\]](#page-102-3) [\[SWS\\_CANIF\\_00429\]](#page-103-1) [\[SWS\\_CANIF\\_00535\]](#page-90-1) [\[SWS\\_CANIF\\_00536\]](#page-90-2) [\[SWS\\_CANIF\\_00537\]](#page-88-1) [\[SWS\\_CANIF\\_00538\]](#page-85-1) [\[SWS\\_CANIF\\_00648\]](#page-85-2) [\[SWS\\_CANIF\\_00649\]](#page-88-2) [\[SWS\\_CANIF\\_00650\]](#page-87-2) [\[SWS\\_CANIF\\_00656\]](#page-76-1) [\[SWS\\_CANIF\\_00657\]](#page-83-2) [\[SWS\\_CANIF\\_00774\]](#page-75-3) [\[SWS\\_CANIF\\_00860\]](#page-82-2) [\[SWS\\_CANIF\\_00869\]](#page-95-1) [\[SWS\\_CANIF\\_00872\]](#page-96-2) [\[SWS\\_CANIF\\_00873\]](#page-109-2) [\[SWS\\_CANIF\\_00898\]](#page-76-2) [\[SWS\\_CANIF\\_00899\]](#page-76-3) [\[SWS\\_CANIF\\_00907\]](#page-97-1) [\[SWS\\_CANIF\\_00908\]](#page-97-2) [\[SWS\\_CANIF\\_00909\]](#page-98-1) [\[SWS\\_CANIF\\_00910\]](#page-98-2) [\[SWS\\_CANIF\\_00912\]](#page-99-2)

[\[SWS\\_CANIF\\_00135\]](#page-48-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_91002\]](#page-73-5)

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

25 of 210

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

<span id="page-24-19"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type [\[SWS\\_CANIF\\_00999\]](#page-209-1)

read out the version information of a dedicated

apply a naming rule for enabling/disabling the

configuration structure as single parameter

report error events only after the DEM is fully

be describable with the means of the SW-C

provide means to model the defined trigger

data which is shared between BSW modules

function(s) has to be executed in a specific order

<span id="page-24-15"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_CANIF\\_00999\]](#page-209-1)

— AUTOSAR CONFIDENTIAL —

functions for read/receive and write/transmit

in the BSW module description template

not be allowed to enter a wait state

conditions of schedulable objects

<span id="page-24-0"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and constants

type header file

void

informations

AUTOSAR CP R19-11

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00142\]](#page-71-4)

[\[SWS\\_CANIF\\_00142\]](#page-71-4)

[\[SWS\\_CANIF\\_00001\]](#page-73-4)

[\[SWS\\_CANIF\\_00142\]](#page-71-4)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00001\]](#page-73-4)

[\[SWS\\_CANIF\\_00158\]](#page-83-3)

[\[SWS\\_CANIF\\_00158\]](#page-83-3)

[\[SWS\\_CANIF\\_00001\]](#page-73-4)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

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

26 of 210

guaranteed

bus load

<span id="page-25-12"></span>**[SRS\_Can\_01125]** The CAN stack shall ensure not to lose

<span id="page-25-8"></span>**[SRS\_Can\_01022]** The CAN Interface shall support the selection of configuration sets

change the CAN Controller mode.

query the CAN controller state

messages in receive direction

procedural interface to read out data of single CAN messages by upper layers (Polling

<span id="page-25-14"></span>**[SRS\_Can\_01130]** Receive Status Interface of CAN Interface [\[SWS\\_CANIF\\_00202\]](#page-80-2)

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

AUTOSAR CP R19-11

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00023\]](#page-28-1)

[\[SWS\\_CANIF\\_00012\]](#page-116-1)

[\[SWS\\_CANIF\\_00026\]](#page-62-3)

[\[SWS\\_CANIF\\_00005\]](#page-77-1)

[\[SWS\\_CANIF\\_00007\]](#page-100-1)

[\[SWS\\_CANIF\\_00068\]](#page-43-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00104\]](#page-146-2)

[\[SWS\\_CANIF\\_00030\]](#page-61-0)

[\[SWS\\_CANIF\\_00001\]](#page-73-4)

[\[SWS\\_CANIF\\_00001\]](#page-73-4)

[\[SWS\\_CANIF\\_00003\]](#page-74-1)

[\[SWS\\_CANIF\\_00229\]](#page-75-4)

[\[SWS\\_CANIF\\_00014\]](#page-119-1)

[\[SWS\\_CANIF\\_00033\]](#page-44-2)

[\[SWS\\_CANIF\\_00194\]](#page-79-3)

[\[SWS\\_CANIF\\_00381\]](#page-42-3) [\[SWS\\_CANIF\\_00382\]](#page-38-2) [\[SWS\\_CANIF\\_00881\]](#page-42-4)

[\[SWS\\_CANIF\\_00194\]](#page-79-3)

[\[SWS\\_CANIF\\_00230\]](#page-81-3)

[\[SWS\\_CANIF\\_00230\]](#page-81-3)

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

27 of 210

<span id="page-26-6"></span>**[SRS\_Can\_01168]** The CAN Interface shall implement an interface for de-initialization

event

service to check for validation of a CAN wake-up

Controller specific interface for initialization

(11bit) and Extended (29bit) Identifiers at same

return the current CAN controller error state

provide received and transmitted frames to the

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

(11bit) and Extended (29bit) Identifiers

check for a CAN Wake-up event.

AUTOSAR CP R19-11

[\[SWS\\_CANIF\\_00179\]](#page-55-1)

[\[SWS\\_CANIF\\_00999\]](#page-209-1)

[\[SWS\\_CANIF\\_00281\]](#page-37-0) [\[SWS\\_CANIF\\_00877\]](#page-37-1)

[\[SWS\\_CANIF\\_00243\]](#page-77-2) [\[SWS\\_CANIF\\_00877\]](#page-37-1)

[\[SWS\\_CANIF\\_00286\]](#page-55-2)

[\[SWS\\_CANIF\\_00877\]](#page-37-1)

[\[SWS\\_CANIF\\_91002\]](#page-73-5)

[\[SWS\\_CANIF\\_91001\]](#page-76-4)

[\[SWS\\_CANIF\\_00903\]](#page-21-3) [\[SWS\\_CANIF\\_00904\]](#page-40-0) [\[SWS\\_CANIF\\_00905\]](#page-45-2) [\[SWS\\_CANIF\\_00906\]](#page-48-2) [\[SWS\\_CANIF\\_00911\]](#page-99-3)

<span id="page-27-0"></span>**7 Functional specification**

The services of [CanIf](#page-12-1) can be divided into the following main groups:

services are called within the corresponding *ISRs* in [CanDrv](#page-12-5).

[CanDrv](#page-12-5) processes interrupts triggered by the [CAN Controller](#page-12-2). [CanIf](#page-12-1), which is event based, is notified when an event occurs. In this case the relevant [CanIf](#page-12-1)

[CanDrv](#page-12-5) is triggered by the [SchM](#page-12-15) and performs subsequent processes (*Polling Mode*). In this case Can\_MainFunction\_<Write/Read/BusOff/Wakeup/ Transceiver>() must be called periodically within a defined time interval. [CanIf](#page-12-1) is notified by [CanDrv](#page-12-5) about events (*Reception*, *Transmission*, *BusOff*, *Timeout*), that occurred in one of the [CAN Controllers](#page-12-2), equally to the interrupt driven operation. [CanDrv](#page-12-5) is responsible for the update of the corresponding information which belongs to the occurred event in the [CAN Controller](#page-12-2), for example

The functionality can be divided between *interrupt driven* and *polling driven* opera-

Examples: Polling driven *FullCAN* reception and interrupt driven *BasicCAN* recep-

This specification describes a unique interface, which is valid for all three types of operation modes. Summarized, [CanIf](#page-12-1) works in the same way, either if any events are processed on interrupt, task level or mixed. The only difference is the call context and probably the way of interruption of the notifications: *pre-emptive* or *co-operative*. All

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

28 of 210

<span id="page-28-0"></span>**7.2 Hardware object handles**

concrete CAN hardware buffer properties.

• [Hardware Transmit Handle](#page-13-3) ([HTH](#page-12-17)) and

*reception*, software filtering shall be enabled in [CanIf](#page-12-1).c*()*

single or fixed group of Rx [L-SDU](#page-12-3) (CanRxPduIds).c*()*

• [Hardware Receive Handle](#page-13-4) ([HRH](#page-12-18)).

a target upper layer module.c*()*

<span id="page-28-1"></span>of hardware.

*[Can\\_01001\)](#page-25-0)*

[Drv](#page-12-5):

c*()*

29 of 210

identifier for communication buffers of the CAN mailbox.

[Hardware Object Handles](#page-12-16) ([HOH](#page-12-16)) for transmission ([HTH](#page-12-17)) as well as for reception [\(](#page-12-18) [HRH](#page-12-18)) represent an abstract reference to a *CAN mailbox structure*, that contains CAN related parameters such as CanId, DLC and data. Based on the CAN hardware buffer abstraction each [Hardware Object](#page-13-2) is referenced in [CanIf](#page-12-1) independent of the CAN hardware buffer layout. The [HOH](#page-12-16) is used as a parameter in the calls of [CanDrv](#page-12-5)'s interface services and is provided by [CanDrv](#page-12-5)'s configuration and used by [CanDrv](#page-12-5) as

[CanIf](#page-12-1) acts only as user of the [Hardware Object Handle](#page-12-16), but does not interpret it on the basis of hardware specific information. [CanIf](#page-12-1) therefore remains independent

**[SWS\_CANIF\_00023]** d[CanIf](#page-12-1) shall avoid direct access to hardware specific communication buffers and shall access it exclusively via [CanDrv](#page-12-5) interface services.c*[\(SRS\\_-](#page-25-0)*

Rationale for [\[SWS\\_CANIF\\_00023\]](#page-28-1): [CanIf](#page-12-1) remains independent of hardware, because [CanDrv](#page-12-5) interfaces are called with [HOH](#page-12-16) parameters, which abstract from the

Each [CAN Controller](#page-12-2) can provide multiple [CAN Transmit Hardware Objects](#page-13-2) in the CAN mailbox. These can be logically linked to one entire pool of [Hardware](#page-13-2)

**[SWS\_CANIF\_00662]** d[CanIf](#page-12-1) shall use two types of [HOHs](#page-12-16) to enable access to [Can-](#page-12-5)

**[SWS\_CANIF\_00291]** dDefinition of [HRH](#page-12-18): The [HRH](#page-12-18) shall be a handle referencing a

**[SWS\_CANIF\_00665]** dThe [HRH](#page-12-18) shall enable [CanIf](#page-12-1) to use *BasicCAN* or a *FullCAN* reception method of the referenced reception unit and to indicate a Received [L-SDU](#page-12-3) to

**[SWS\_CANIF\_00663]** dIf the [HRH](#page-12-18) references a reception unit configured for *BasicCAN*

**[SWS\_CANIF\_00664]** dIf multiple [HRHs](#page-12-18) are used, each [HRH](#page-12-18) shall belong at least to a

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

logical [Hardware Receive Object](#page-13-2) of the CAN Controller mailbox.c*()*

[Objects](#page-13-2) (multiplexed [Hardware Objects](#page-13-2)) and thus addressed by one [HTH](#page-12-17).

The [HRH](#page-12-18) can be configured to receive

• one single CanId (*FullCAN*)

• all CanIds.

30 of 210

• a group of single CanIds (*BasicCAN*)

• a range/area of CanIds (*BasicCAN*) or

**Figure 7.1: Mapping between PDU Ids and HW object handles**

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

**[SWS\_CANIF\_00292]** dDefinition of [HTH](#page-12-17): The [HTH](#page-12-17) shall be a handle referencing a

**[SWS\_CANIF\_00666]** dThe [HTH](#page-12-17) shall enable [CanIf](#page-12-1) to use *BasicCAN* or *FullCAN* transmission method of the referenced transmission unit and to confirm a transmitted

<span id="page-30-1"></span>**[SWS\_CANIF\_00466]** dEach [CanIf Tx L-PDU](#page-13-5) shall statically be assigned to one [CanIfBufferCfg](#page-206-1) configuration container at configuration time (see [CanIfTxP-](#page-171-0)

Rationale for [\[SWS\\_CANIF\\_00466\]](#page-30-1): [CanIf Tx L-PDUs](#page-13-5) do not refer [HTHs](#page-12-17), but [Can-](#page-206-1)

**[SWS\_CANIF\_00667]** dIf multiple [HTHs](#page-12-17) are used, each [HTH](#page-12-17) shall belong to a single or

**[SWS\_CANIF\_00115]** d[CanIf](#page-12-1) shall be able to use all [HRHs](#page-12-18) and [HTHs](#page-12-17) of one [CanDrv](#page-12-5)

The dedicated [HRHs](#page-12-18) and [HTHs](#page-12-17) are derived from the configuration set of [CanDrv](#page-12-5). The definition of [HTH](#page-12-17)/[HRH](#page-12-18) inside the numbering area and [Hardware Objects](#page-13-2) is up to

[CanIf](#page-12-1) offers general access to the [CAN L-SDU](#page-12-3) related data for upper layers. Attributes of the following table are represented as configuration parameters and are

[CAN Identifier](#page-12-19) ([CanId](#page-12-19))

[CanIfRxPduDataLength](#page-175-1)

Reference to the PDU data (see [\[1,](#page-14-2) Specification of CAN Driver])

(see [CanIfRxPduCanIdRange](#page-181-2)),

[CanIfTxPduCanId](#page-165-0), range of [CanIds](#page-12-19) per *PDU*

CanIfRxPduCanId, [CanIfRxPduCanIdMask](#page-174-0)

Document ID 12: AUTOSAR\_SWS\_CANInterface

Type of [CAN Identifier](#page-12-19) (*StandardCAN*, *ExtendedCAN*) referenced from [CanDrv](#page-12-5) via [CanIfHthIdSymRef](#page-200-1), [CanIfHrhIdSymRef](#page-202-1)

**CAN Interface specific attributes CAN Protocol Control Information (PCI)**

[HTH](#page-12-17)/[HRH](#page-12-18) of the [CAN Controller](#page-12-2) Data Length and Data Length Code (*DLC*)

— AUTOSAR CONFIDENTIAL —

logical [Hardware Transmit Object](#page-13-2) of the CAN Controller mailbox.c*()*

[L-SDU](#page-12-3) to a target upper layer module.c*()*

[IfBufferCfg](#page-206-1), which in turn do refer [HTHs](#page-12-17).

fixed group of [Tx L-PDU](#page-13-5) (CanTxPduIds).c*()*

as common, single numbering area starting with zero.c*()*

[duBufferRef](#page-171-0)).c*()*

[CanDrv](#page-12-5).

<span id="page-30-0"></span>**7.3 Static L-PDUs**

specified in [chapter](#page-146-0) [10:](#page-146-0)

Method of SW filtering

[CanIfRxPduId](#page-175-0))

[CanIfTxPduType](#page-168-0)

31 of 210

[CanIfPrivateSoftwareFilterType](#page-150-0)

Direction of [L-PDU](#page-12-4) (Tx, Rx) [CanIfTxPduId](#page-166-0),

Target ID for the corresponding upper layer [CanIfTxPduUserTxConfirmationUL](#page-170-0), [CanIfRxPduUserRxIndicationUL](#page-177-0)

Type of [Transmit L-PDU](#page-13-5) (STATIC, DYNAMIC)

Type of [Tx/Rx L-PDU](#page-13-1) (*FullCAN*, *BasicCAN*) [CanIfHthIdSymRef](#page-200-1), [CanIfHrhIdSymRef](#page-202-1)

[CanIf](#page-12-1) supports activation and deactivation of all [L-PDUs](#page-12-4) belonging to one [CAN Con](#page-12-2)[troller](#page-12-2) for transmission as well as for reception (see [7.19.2,](#page-57-0) see [CanIf\\_SetPdu-](#page-82-3)

Each [L-PDU](#page-12-4) is associated with an upper layer module in order to ensure correct dispatching during reception, transmission confirmation, and data access. Each upper layer module can use the [L-PDUs](#page-12-4) to serve different [CAN Controllers](#page-12-2) simultane-

According to the *PDU* architecture defined for the entire AUTOSAR communication stack (see [\[7,](#page-14-8) Layered Software Architecture]), the usage of [L-PDUs](#page-12-4) is split in two

• For transmission request and transmission/reception polling API the upper layer module uses the [L-SDU](#page-12-3) ID (CanTxPduId/CanRxPduId) defined by [CanIf](#page-12-1) as

• For all callback APIs, which are invoked by [CanIf](#page-12-1) at upper layer modules, [CanIf](#page-12-1) passes the target PduId defined by each upper layer module as parameter.

The principle is that the caller must use the defined target [L-PDU](#page-12-4)/[L-SDU](#page-12-3) Id of the

If power on initialization is not performed and upper layer performs transmit requests to [CanIf](#page-12-1), no [L-SDUs](#page-12-3) are transmitted to lower layer and *DET* shall be invoked. Thus, no un-initialized data can be transmitted on the network. Behavior of [L-PDU](#page-12-4)/[L-SDU](#page-12-3)

[CanIf](#page-12-1) shall support the ability to filter incoming messages using the CanIfRxPdu-CanIdMask. The filtering shall be done by comparing the incoming [CanId](#page-12-19) with the stored [CanIfRxPduCanId](#page-173-2) after applying the [CanIfRxPduCanIdMask](#page-174-0) to both IDs. This should be done after the filtering of regular [CanIds](#page-12-19) without mask, to allow for separate handling of some of the [CanIds](#page-12-19) that fall into the range defined by the mask

Additionally, DYNAMIC Tx and Rx [L-SDUs](#page-12-3) shall be supported, where the [CanId](#page-12-19) resides

During transmission of dynamic [L-SDUs](#page-12-3), when a [CanIfTxPduCanIdMask](#page-165-1) is defined, the variable parts of the [CanId](#page-12-19) provided via the MetaData must be merged with the [CanId](#page-12-19) by using this mask. When no [CanIfTxPduCanIdMask](#page-165-1) and no [CanIfTxPdu-](#page-165-0)

During reception of dynamic [L-SDUs](#page-12-3), the received [CanId](#page-12-19) shall be placed in the [L-SDU](#page-12-3) MetaData. The content of the MetaData is independent of the [CanIfRxPduCanId-](#page-174-0)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

[CanId](#page-165-0) are configured, the MetaData shall be used directly as [CanId](#page-12-19).

transmitting function is specified in detail in [subsection](#page-77-0) [8.3.6.](#page-77-0)

[Mode\(\)](#page-82-3), [\[SWS\\_CANIF\\_00008\]](#page-81-4)). For [L-PDU](#page-12-4) mode control refer to [section](#page-56-0) [7.19.](#page-56-0)

ously.

callee.

different ways:

parameter.

<span id="page-31-0"></span>**7.4 Dynamic L-PDUs**

or a [CanId](#page-12-19) based range.

[Mask](#page-174-0) parameter.

32 of 210

in the MetaData of the [L-SDU](#page-12-3).

**[SWS\_CANIF\_00844]** d[CanIf](#page-12-1) shall support dynamic [L-PDUs](#page-12-4), where the [CanId](#page-12-19) or

Definition of dynamic [Transmit L-PDUs](#page-13-5): [L-PDUs](#page-12-4) which allow reconfiguration of the [CanId](#page-12-19) during runtime ([CanIfTxPduType](#page-168-0)) or where the ID or parts thereof are pro-

The usage of all other [L-PDU](#page-12-4) elements are equal to normal static [Transmit L-PDUs](#page-13-5):

• The transmit confirmation notification [CanIfTxPduUserTxConfirmationUL](#page-170-0)

• The Data Length and the pointer to the data buffer are both determined by the

The function [CanIf\\_SetDynamicTxId\(\)](#page-84-5) (see [\[SWS\\_CANIF\\_00189\]](#page-84-6)) reconfigures

**[SWS\_CANIF\_00188]** d[CanIf](#page-12-1) shall process the two most significant bits of the CanId (see [\[1,](#page-14-2) Specification of CAN Driver], definition of Can\_IdType [*SWS\_Can\_00416*]) to determine which type of CanId is used and thus how the dynamic [Transmit L-PDU](#page-13-5)

**[SWS\_CANIF\_00673]** dThe CanIf shall guarantee data consistency of the [CanId](#page-12-19) in case of running function [CanIf\\_SetDynamicTxId\(\)](#page-84-5). This service may be interrupted by a *pre-emptive* call of [CanIf\\_Transmit\(\)](#page-77-3) affecting the same L-PDU,

**[SWS\_CANIF\_00855]** dIf CanIfTxPduCanIdMask and CanIfTxPduCanId are omit-

**[SWS\_CANIF\_00856]** dCanIfTxPduCanIdMask shall be ignored when meta data

**[SWS\_CANIF\_00854]** dIf the MetaDataItem CAN\_ID\_32, CanIfTxPduCanIdMask and CanIfTxPduCanId are available, CanIfTxPduCanIdMask defines the bits in CanIfTxPduCanId and the bits of the Can\_IdType derived from CanIfTxPdu-CanIdType that shall appear in the actual [CanId](#page-12-19), the other bits are taken from the

Note: The resulting ID could be calculated in the following way: (CanIfTxPduCanId & CanIfTxPduCanIdMask) | (<dynamic ID parts> & ∼CanIfTxPduCanIdMask)

**[SWS\_CANIF\_00857]** d[CanIf\\_Init\(\)](#page-73-3) (see [\[SWS\\_CANIF\\_00085\]](#page-73-6)) initializes the [CanIds](#page-12-19) of the dynamic [Transmit L-PDUs](#page-13-5) with [CanIfTxPduType](#page-168-0) to the value con-

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

relevant parts of the [CanId](#page-12-19) are placed in the MetaData of a [L-SDU](#page-12-3).c*()*

cannot be reconfigured as it belongs to the [L-PDU](#page-12-4).

upper layer module at call of [CanIf\\_Transmit\(\)](#page-77-3).

the [CanId](#page-12-19) of a dynamic [L-PDU](#page-12-4) with [CanIfTxPduType](#page-168-0).

ted, the [CanId](#page-12-19) is directly taken from the MetaData.c*()*

configuration does not contain CAN\_ID\_32 for this [L-SDU](#page-12-3).c*()*

<span id="page-32-0"></span>**7.4.1 Dynamic Transmit L-PDUs**

vided as MetaData of the [L-SDU](#page-12-3).

shall be transmitted.c*()*

MetaData.c*()*

33 of 210

see [\[SWS\\_CANIF\\_00064\]](#page-50-2).c*()*

figured via CanIfTxPduCanId.c*()*

<span id="page-33-0"></span>**7.4.2 Dynamic receive L-PDUs**

<span id="page-33-1"></span>**7.5 Physical channel view**

BusOff>(), refer to [\[SWS\\_CANIF\\_00014\]](#page-119-1)).

[trlId](#page-192-0).c*()*

Example:

[CanIfTrcvId](#page-197-0).c*()*

Example:

34 of 210

[CanId](#page-12-19) in the MetaDataItem of type CAN\_ID\_32.c*()*

request for all physical channels connected to a single network.

Definition of dynamic [Receive L-PDUs](#page-13-1): L-PDUs that correspond to a set of [CanIds](#page-12-19), where the actually received [CanId](#page-12-19) is provided to upper layers as part of the PDU data.

**[SWS\_CANIF\_00847]** dConfiguration shall ensure that dynamic [Receive L-PDUs](#page-13-1) use an ID range or a mask and that the MetaDataItem CAN\_ID\_32 is configured for the [L-SDU](#page-12-3). Besides, the software filtering must be enabled for these [L-SDUs](#page-12-3).c*()*

**[SWS\_CANIF\_00848]** dUpon reception of a dynamic [L-SDU](#page-12-3), [CanIf](#page-12-1) shall place the

A physical channel is linked with one CAN Controller and one CAN Transceiver, whereas one or multiple physical channels may be connected to a single network.

The CanIf provides services to control all CAN devices like CAN Controllers and CAN Transceivers of all supported ECU's CAN channel. Those APIs are used by the CanSm to provide a network view to the [ComM](#page-12-20) (see [\[3\]](#page-14-4)) used to perform *wake up* and *sleep*

The CanIf passes status information provided by the CanDrv and CanTrcv separately for each physical channel as status information for the CanSm (<User\_Controller-

**[SWS\_CANIF\_00653]** dThe CanIf shall provide a ControllerId, which abstracts from the different Controllers of the different CanDrv instances. The range of the ControllerIds within the CanIf shall start with '0'. It shall be configurable via [CanIfC-](#page-192-0)

**CanIf CanDrv A CanDrv B**

ControllerId 2 Controller 0

**[SWS\_CANIF\_00655]** dThe CanIf shall provide a TransceiverId, which abstracts from the different Transceivers of the different CanTrcv instances. The range of the TransceiverIds within the CanIf shall start with '0'. It shall be configurable via

**CanIf CanDrv A CanDrv B**

TransceiverId 2 Transceiver 0

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

ControllerId 0 Controller 0 ControllerId 1 Controller 1

TransceiverId 0 Transceiver 0 TransceiverId 1 Transceiver 1

During the notification process the CanIf maps the original CAN Controller or CAN Transceiver parameter from the Driver module to the CanSm. This mapping is done as the referenced CAN Controller or CAN Transceiver parameters are configured with the

**Figure 7.2: Physical channel view definition example A**

The CanIf supports multiple physical CAN channels. These have to be distinguished by the CanSm for network control. The CanIf API provides request and read control

Moreover the CanIf does not distinguish between dedicated types of CAN physical layers (i.e. *Low-Speed CAN* or *High-Speed CAN*), to which one or multiple CAN Con-

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

for multiple underlying physical CAN channels.

trollers are connected.

35 of 210

abstracted CanIf parameters ControllerId or TransceiverId.

**Figure 7.3: Physical channel view definition example B**

The CAN Hardware Unit combines one or multiple CAN Controller modules of the same type, which may be located on-chip or as external standalone devices. Each

If different types of [CAN Controllers](#page-12-2) are used, also different types of [CanDrvs](#page-12-5) have to be applied with a unified API to [CanIf](#page-12-1). [CanIf](#page-12-1) collects information about number and types of [CAN Controllers](#page-12-2) and their [Hardware Objects](#page-13-2) at configuration time. This allows transparent and hardware independent access to the [CAN Controllers](#page-12-2) from upper layer modules using [HOHs](#page-12-16) (refer to [section](#page-28-0) [7.2](#page-28-0) ["Hardware object handles"](#page-28-0)

[Figure](#page-36-1) [7.4](#page-36-1) shows a CAN Hardware Unit consisting of two CAN Controllers of the same

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

CAN Hardware Unit is served by the corresponding [CanDrv](#page-12-5).

and [section](#page-63-1) [7.24](#page-63-1) ["Multiple CAN Driver support"](#page-63-1)).

type connected to two physical channels:

36 of 210

<span id="page-35-0"></span>**7.6 CAN Hardware Unit**

<span id="page-36-1"></span>**Figure 7.4: Typical CAN Hardware Unit**

[CanIf](#page-12-1) distinguishes between *BasicCAN* and *FullCAN* handling for activation of soft-

A CAN mailbox ([Hardware Object](#page-13-2)) for *FullCAN* operation only enables transmission or reception of single [CanIds](#page-12-19). Accordingly, *BasicCAN* operation of one [Hardware](#page-13-2)

A [Hardware Receive Object](#page-13-2) for configured *BasicCAN* reception is able to receive a range of [CanIds](#page-12-19), which pass its hardware acceptance filter. This range may exceed the list of predefined [Rx L-PDUs](#page-13-1) to be received by this [HRH](#page-12-18). Therefore, [CanIf](#page-12-1) subsequently shall execute software filtering to pass only the predefined list of [Rx L-PDUs](#page-13-1) to the corresponding upper layer modules. For more details please refer to [section](#page-60-1)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-36-0"></span>**7.7 BasicCAN and FullCAN reception**

[Object](#page-13-2) enables to transmit or receive a range of [CanIds](#page-12-19).

ware acceptance filtering.

[7.20](#page-60-1) ["Software receive filter"](#page-60-1).

37 of 210

**[SWS\_CANIF\_00467]** d[CanIf](#page-12-1) shall configure and store an order on [HTHs](#page-12-17) and [HRHs](#page-12-18) for all [HOHs](#page-12-16) derived from the configuration containers [CanIfHthCfg](#page-199-1) and [Can-](#page-201-2)

**[SWS\_CANIF\_00468]** d[CanIf](#page-12-1) shall reference a hardware acceptance filter for each [HOH](#page-12-16) derived from the configuration parameters [CanIfHthIdSymRef](#page-200-1) and [Can-](#page-202-1)

The main difference between *BasicCAN* and *FullCAN* operation is in the need of a software acceptance filtering mechanism (see [section](#page-60-1) [7.20](#page-60-1) ["Software receive filter"](#page-60-1)).

<span id="page-37-2"></span>**[SWS\_CANIF\_00469]** d[CanIf](#page-12-1) shall give the possibility to configure and store a software acceptance filter for each [HRH](#page-12-18) of type *BasicCAN* configured by parameter [Can-](#page-201-1)

**[SWS\_CANIF\_00211]** d[CanIf](#page-12-1) shall execute the software acceptance filter from [\[SWS\\_CANIF\\_00469\]](#page-37-2) for the [HRH](#page-12-18) passed by callback function [CanIf\\_RxIndica-](#page-101-3)

*BasicCAN* and *FullCAN* objects may coexist in a single configuration setup. Multiple *BasicCAN* and *FullCAN* receive objects can be used, if provided by the underlying [CAN](#page-12-2)

**[SWS\_CANIF\_00877]** dIf [CanIf](#page-12-1) receives a [L-PDU](#page-12-4) (see [CanIf\\_RxIndication\(\)](#page-101-3) [\)](#page-101-3), it shall perform the following comparisons to select the correct reception [L-SDU](#page-12-3)

• compare [CanIfRxPduCanId](#page-173-2) with the passed Mailbox->CanId (Can\_Id-

• compare CanIfRxPduCanIdType with the two most significant bits of the

Basically, [CanIf](#page-12-1) supports reception either of *Standard CAN IDs* or *Extended CAN IDs* on one [Physical CAN Channel](#page-13-6) by the parameters [CanIfTxPduCanIdType](#page-166-1) and

**[SWS\_CANIF\_00281]** d[CanIf](#page-12-1) shall accept and handle *StandardCAN IDs* and *ExtendedCAN IDs* on the same [Physical Channel](#page-13-6) (= mixed mode operation).c*[\(SRS\\_-](#page-26-1)*

In a mixed mode operation *Standard CAN IDs* and *Extended CAN IDs* can be used mixed at the same time on the same CAN network. Mixed mode operation can be accomplished, if the *BasicCAN*/*FullCAN* [Hardware Objects](#page-13-2) have been configured separately for either *StandardCAN* or *ExtendedCAN* operation using configuration parameters [CanIfTxPduCanIdType](#page-166-1) and [CanIfRxPduCanIdType](#page-174-1). In case of mixed mode operation the software acceptance filter algorithm (see [section](#page-60-1) [7.20](#page-60-1) ["Software](#page-60-1)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

[IfHrhCfg](#page-201-2).c*()*

[tion\(\)](#page-101-3).c*()*

<span id="page-37-1"></span>[Controllers](#page-12-2).

[IfHrhIdSymRef](#page-202-1).c*()*

[IfHrhSoftwareFilter](#page-201-1).c*()*

configured in CanIfRxPduCfg:

<span id="page-37-0"></span>[CanIfRxPduCanIdType](#page-174-1).

*[Can\\_01140\)](#page-26-1)*

38 of 210

Type) excluding the two most significant bits

passed Mailbox->CanId (Can\_IdType)

c*[\(SRS\\_Can\\_01140,](#page-26-1) [SRS\\_Can\\_01141,](#page-26-2) [SRS\\_Can\\_01162\)](#page-26-3)*

[receive filter"](#page-60-1)) must be able to deal with both type of [CanIds](#page-12-19).

[\[SWS\\_CANIF\\_00281\]](#page-37-0) is an optional feature. This feature can be realized by different

The [EcuM](#page-12-10) calls the CanIf's function [CanIf\\_Init\(\)](#page-73-3) for initialization of the entire CanIf (see [\[SWS\\_CANIF\\_00001\]](#page-73-4)). All global variables and data structures are initialized including flags and buffers during the initialization process. The EcuM executes initialization of [CanDrvs](#page-12-5) and CanTrcvs separately by call of their corresponding initialization

The CanIf expects that the CAN Controller remains in *STOPPED* mode like after power-on reset after the initialization process has been completed. In this mode the CanIf and CanDrv are neither able to transmit nor receive [CAN L-PDUs](#page-12-4)

If re-initialization of the entire CAN modules during runtime is required, the [EcuM](#page-12-10) shall invoke the CanSm (see [\[3\]](#page-14-4)) to initiate the required state transitions of the CAN Controller by call of CAN Interface module's API service [CanIf\\_SetControllerMode](#page-74-2) [\(\)](#page-74-2). The CanIf maps the calls from CanSm to calls of the respective [CanDrvs](#page-12-5) (see

[CanIf](#page-12-1)'s transmit request function [CanIf\\_Transmit\(\)](#page-77-3) ([\[SWS\\_CANIF\\_00005\]](#page-77-1)) is a common interface for upper layers to transmit [L-PDUs](#page-12-4) on the CAN network. The upper communication layer modules initiate the transmission only via [CanIf](#page-12-1)'s services without direct access to [CanDrv](#page-12-5). The initiated [Transmit Request](#page-13-0) is successfully completed, if [CanDrv](#page-12-5) could write the [L-PDU](#page-12-4) data into the CAN hardware transmit ob-

Upper layer modules use the API service [CanIf\\_Transmit\(\)](#page-77-3) to initiate a transmit

[CanIf](#page-12-1) performs following actions for [L-PDU](#page-12-4) transmission at call of the service

The transmission is successfully completed, if the transmit request service [CanIf\\_-](#page-77-3)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

variants of implementations, no configuration options are available.

services (refer to [\[1\]](#page-14-2) and [\[2,](#page-14-3) Specification of CAN Transceiver Driver]).

<span id="page-38-0"></span>**7.8 Initialization**

(see [\[SWS\\_CANIF\\_00001\]](#page-73-4)).

<span id="page-38-1"></span>**7.9 Transmit request**

[CanIf\\_Transmit\(\)](#page-77-3):

request (refer to [subsection](#page-77-0) [8.3.6](#page-77-0) ["CanIf\\_Transmit"](#page-77-0)).

• Identify [CanDrv](#page-12-5) (only if multiple [CanDrvs](#page-12-5) are used)

• Determine [HTH](#page-12-17) for access to the CAN hardware transmit object

• Check, initialization status of [CanIf](#page-12-1)

• Call Can\_Write() of [CanDrv](#page-12-5)

<span id="page-38-2"></span>[Transmit\(\)](#page-77-3) returns E\_OK.

[subsection](#page-112-0) [8.6.3\)](#page-112-0).

ject.

39 of 210

**[SWS\_CANIF\_00382]** dIf an L-PDU is requested to be transmitted via a PDU channel mode, which equals CANIF\_OFFLINE, the CanIf shall report the runtime error code CANIF\_E\_STOPPED to the Det\_ReportRuntimeError() service of the *DET* and

If the call of Can\_Write() returns with CAN\_BUSY, please refer to [section](#page-45-0) [7.12](#page-45-0) ["Trans-](#page-45-0)

The [Transmit Request](#page-13-0) service [CanIf\\_Transmit\(\)](#page-77-3) is based on [L-PDUs](#page-12-4). The

• Reference to a data structure, which contains [L-SDU](#page-12-3) related data: Pointer to the

The reference to the [L-SDU](#page-12-3) data structure is used as a parameter in several [CanIf](#page-12-1)'s API services, e.g. [CanIf\\_Transmit\(\)](#page-77-3) or the callback service <User\_RxIndication>(). In case the [L-PDU](#page-12-4) is configured for triggered transmission, the [L-SDU](#page-12-3)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

access to the [L-SDU](#page-12-3) specific data is organized by the following parameters:

[L-SDU](#page-12-3), pointer to the MetaData and [L-SDU](#page-12-3) length.

Note for [\[SWS\\_CANIF\\_00382\]](#page-38-2): See [subsection](#page-57-0) [7.19.2](#page-57-0) ["PDU channel modes"](#page-57-0).

[CanIf\\_Transmit\(\)](#page-77-3) shall return E\_NOT\_OK.c*[\(SRS\\_Can\\_01126\)](#page-25-1)*

[mit confirmation"](#page-45-0) for further details.

<span id="page-39-0"></span>**7.10 Transmit data flow**

pointer is a null pointer.

40 of 210

• [Transmit L-PDU](#page-13-5) => [L-SDU](#page-12-3) ID

Upper layers call CanIf\_Transmit()

 

 - 

41 of 210

CAN Hardware is free?

 

Call of Can\_Write()

[No]

«datastore» Copy data into CAN hardware

[Yes]

Set transmit request in CAN controller

CanIf\_Transmit() returns with E\_OK

**Figure 7.5: Transmit data flow**

[CanIf](#page-12-1) stores information about the available hardware objects configured for transmission purposes. The function [CanIf\\_Transmit\(\)](#page-77-3) maps the CanTxPduId to the corresponding [HTH](#page-12-17) and calls the function Can\_Write() (see [\[SWS\\_CANIF\\_00318\]](#page-77-4)).

<span id="page-40-0"></span>**[SWS\_CANIF\_00904]** dIf Bus Mirroring is enabled globally (see [CanIfBusMirror](#page-151-1)[ingSupport](#page-151-1)) and has been activated with a call to [CanIf\\_EnableBusMirroring](#page-98-3) [\(\)](#page-98-3) for a [CAN Controller](#page-12-2), the [CanIf](#page-12-1) shall store the content of each frame before it

Note: The frame content should only be provided to the Bus Mirroring module when it was actually sent. Therefore, the content has to be stored so that it can be provided to

— AUTOSAR CONFIDENTIAL —

is transmitted on that controller with Can\_Write().c*[\(SRS\\_Can\\_01172\)](#page-26-0)*

the Bus Mirroring module from within the [CanIf\\_TxConfirmation\(\)](#page-100-2).

 

«datastore» Copy data into transmit buffer

-

Trigger-transmit PDU?

[No] [Yes]

 - 

Document ID 12: AUTOSAR\_SWS\_CANInterface

«datastore» Queue transmit request

<span id="page-41-0"></span>**7.11 Transmit buffering**

pending on the transmit method, these are:

communication on the CAN network.

amount of [CanIfBufferCfg](#page-206-1).

CAN network description file for this ECU.

transmit request.

42 of 210

[Request](#page-13-0).

• The CAN hardware transmit object or

At the scope of [CanIf](#page-12-1) the transmit process starts with the call of [CanIf\\_Transmit\(\)](#page-77-3) and it ends with invocation of upper layer module's callback service <User\_TxConfirmation>(). During the transmit process [CanIf](#page-12-1), [CanDrv](#page-12-5) and the CAN Mailbox altogether shall store the [L-PDU](#page-12-4) to be transmitted only once at a single location. De-

• The [Transmit L-PDU Buffer](#page-13-7) inside [CanIf](#page-12-1), if transmit buffering is enabled.

For triggered transmission, [CanIf](#page-12-1) only has to store the transmit request for the given [L-PDU](#page-12-4) but not its data. The data is fetched just in time by means of the trigger transmit function when the [HTH](#page-12-17) is free (again). A single [Tx L-PDU](#page-13-5), requested for transmission, shall never be stored twice. This behavior corresponds to the usual way of periodic

If transmit buffering is enabled, [CanIf](#page-12-1) will store a [Tx L-PDU](#page-13-5) in a [CanIf Trans](#page-13-7)[mit L-PDU Buffer](#page-13-7) ([CanIfBufferCfg](#page-206-1)), if it is rejected by [CanDrv](#page-12-5) at [Transmit](#page-13-0)

Basically, the overall buffer in [CanIf](#page-12-1) for buffering [Tx L-PDUs](#page-13-5) consits of one or multiple [CanIfBufferCfg](#page-206-1) (see [CanIfBufferCfg](#page-206-1)). Whereas each [CanIfBufferCfg](#page-206-1) is assigned to one or multiple dedicated [CanIfBufferHthRef](#page-207-0) (see [CanIfBuffer-](#page-207-0)[HthRef](#page-207-0)) and can be configured to buffer one or multiple [Tx L-PDUs](#page-13-5). But as already mentioned above only one instance per [Tx L-PDU](#page-13-5) can be buffered in the overall

The behavior of [CanIf](#page-12-1) during [L-PDU](#page-12-4) transmission differs whether transmit buffering is enabled in the configuration setup for the corresponding [Tx L-PDU](#page-13-5), or not. If transmit buffering is disabled and a transmit request to [CanDrv](#page-12-5) fails ([CAN Controller](#page-12-2) mailbox is in use, *BasicCAN*), the [L-PDU](#page-12-4) is not copied to the [CAN Controller](#page-12-2)'s mailbox and [CanIf\\_Transmit\(\)](#page-77-3) returns the value E\_NOT\_OK. If transmit buffering is enabled and a transmit request to [CanDrv](#page-12-5) fails, depending on the CanIfTxBuffer configuration the [L-PDU](#page-12-4) can be stored in a CanIfTxBuffer. In this case the API [CanIf\\_Transmit\(\)](#page-77-3) returns the value E\_OK although the transmission could not be performed. In this case [CanIf](#page-12-1) takes care of the outstanding transmission of the [L-PDU](#page-12-4) via [CanIf\\_TxConfirmation\(\)](#page-100-2) callback and the upper layer doesn't have to retry the

The number of available transmit [CanIf Tx L-PDU Buffers](#page-13-7) can be configured completely independent from the number of used [Transmit L-PDUs](#page-13-5) defined in the

As per [\[SWS\\_CANIF\\_00835\]](#page-42-5) a [Tx L-PDU](#page-13-5) refers [HTHs](#page-12-17) via the [CanIfBufferCfg](#page-206-1) configuration container (see [CanIfBufferCfg](#page-206-1)). This is valid if transmit buffering is not

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-41-1"></span>**7.11.1 General behavior**

needed as well. In this case, the buffer size (see [CanIfBufferSize](#page-207-1)) of the [Can-](#page-206-1)[IfBufferCfg](#page-206-1) has to be set to 0. Then [CanIfBufferCfg](#page-206-1) configuration container is

[CanIfTxPduBufferRef](#page-171-0), [CanIfBufferCfg](#page-206-1), [CanIfBufferHthRef](#page-207-0) and [CanIf-](#page-207-1)

[CanIf](#page-12-1) tries to store a new [Transmit L-PDU](#page-13-5) or its [Transmit Request](#page-13-0) in the [Transmit L-PDU Buffer](#page-13-7) only, if [CanDrv](#page-12-5) return CAN\_BUSY during a call of Can\_-

<span id="page-42-2"></span>**[SWS\_CANIF\_00063]** dThe [CanIf](#page-12-1) shall support buffering of a CAN L-PDU for *BasicCAN* transmission in the [CanIf](#page-12-1), if parameter [CanIfPublicTxBuffering](#page-156-0) (see

**[SWS\_CANIF\_00849]** dFor dynamic [Transmit L-PDUs](#page-13-5), also the CanId has to be

<span id="page-42-3"></span>**[SWS\_CANIF\_00381]** dIf transmit buffering is enabled (see [\[SWS\\_CANIF\\_00063\]](#page-42-2)) and if the call of Can\_Write() for a PDU configured for direct transmission returns with CAN\_BUSY, [CanIf](#page-12-1) shall check if it is possible to buffer the [CanIf Tx L-PDU](#page-13-5), which was requested to be transmitted via Can\_Write() in a CanIfTxBuffer.c

When the call of Can\_Write() returns with CAN\_BUSY, [CanDrv](#page-12-5) has rejected the requested transmission of the [L-PDU](#page-12-4) (see [\[1\]](#page-14-2)) because there is no free hardware object

**[SWS\_CANIF\_00895]** dIf the rejected data length exceeds the configured size, [CanIf](#page-12-1)

• and report runtime error code CANIF\_E\_DATA\_LENGTH\_MISMATCH to the

<span id="page-42-4"></span>**[SWS\_CANIF\_00881]** dIf transmit buffering is enabled (see [\[SWS\\_CANIF\\_00063\]](#page-42-2)) and if the call of Can\_Write() for a PDU configured for triggered transmission returns with CAN\_BUSY, [CanIf](#page-12-1) shall check if it is possible to buffer the [Transmit Request](#page-13-0), which was requested to be transmitted via Can\_Write() in a CanIfTxBuffer.c

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

[BufferSize](#page-207-1) describe the possible [CanIfBufferCfg](#page-206-1) configurations.

<span id="page-42-1"></span>**7.11.2.1 Storage of L-PDUs in the transmit L-PDU buffer**

[CanIfPublicTxBuffering](#page-156-0)) is enabled.c*[\(SRS\\_Can\\_01020\)](#page-25-2)*

available at time of the transmit request ([Tx request](#page-13-0)).

• buffer the configured amount of data and discard the rest

Det\_ReportRuntimeError() service of the DET.

only used to refer a [HTH](#page-12-17).

<span id="page-42-0"></span>**7.11.2 Buffer characteristics**

Write() (see [\[SWS\\_CANIF\\_00381\]](#page-42-3)).

stored in the CanIfTxBuffer.c*()*

*[\(SRS\\_Can\\_01126\)](#page-25-1)*

<span id="page-42-5"></span>*[\(SRS\\_Can\\_01126\)](#page-25-1)*

43 of 210

shall:

c*()*

**[SWS\_CANIF\_00835]** dWhen [CanIf](#page-12-1) checks whether it is possible to buffer a [CanIf Tx L-PDU](#page-13-5) or a [Transmit Request](#page-13-0) (see [\[SWS\\_CANIF\\_00381\]](#page-42-3), [\[SWS\\_CANIF\\_00881\]](#page-42-4)), this shall only be possible, if the [CanIf Tx L-PDU](#page-13-5) is assigned (see [CanIfTxPduBufferRef](#page-171-0)) to a [CanIfBufferCfg](#page-206-1) (see [CanIfBuffer-](#page-206-1)[Cfg](#page-206-1)), which is configured with a buffer size (see [CanIfBufferSize](#page-207-1)) bigger than

The buffer size of any CanIfTxBuffer is only configurable bigger than zero, if transmit buffering is enabled. Additionally the buffer size of a single CanIfTxBuffer is only configurable bigger than zero if the CanIfTxBuffer is not assigned to a FullCAN [HTH](#page-12-17)

**[SWS\_CANIF\_00836]** dIf it is possible to buffer a [CanIf Tx L-PDU](#page-13-5) or a [Transmit](#page-13-0) [Request](#page-13-0), because the buffer size of the assigned CanIfTxBuffer is bigger than zero (see [\[SWS\\_CANIF\\_00835\]](#page-42-5)), [CanIf](#page-12-1) shall buffer a [CanIf Tx L-PDU](#page-13-5) or the [Transmit](#page-13-0) [Request](#page-13-0) in a free buffer element of the assigned CanIfTxBuffer, if the [CanIf Tx](#page-13-5) [L-PDU](#page-13-5) or the [Transmit Request](#page-13-0) is not already buffered in the CanIfTxBuffer.c*()*

<span id="page-43-1"></span>**[SWS\_CANIF\_00068]** dIf it is possible to buffer a [CanIf Tx L-PDU](#page-13-5) or a [Transmit](#page-13-0) [Request](#page-13-0), because the buffer size of the assigned CanIfTxBuffer is bigger than zero (see [\[SWS\\_CANIF\\_00835\]](#page-42-5)), [CanIf](#page-12-1) shall overwrite direct transmitted [CanIf Tx](#page-13-5) [L-PDU](#page-13-5) in the assigned CanIfTxBuffer, if the [CanIf Tx L-PDU](#page-13-5) is already buffered in the CanIfTxBuffer when Can\_Write() returns CAN\_BUSY.c*[\(SRS\\_Can\\_01011\)](#page-25-3)*

Note: There is nothing to do for already stored [Transmit Requests](#page-13-0) (see [\[SWS\\_CANIF\\_00068\]](#page-43-1)) due to the fact the data will be catched by [CanDrv](#page-12-5) directly (using [CanIf\\_TriggerTransmit\(\)](#page-99-4)). Therefore, the latest data will be sent

If the order of various transmit requests of different [L-PDUs](#page-12-4) shall be kept, transmit requests of upper layer modules must be connected to previous transmit confirmation notifications. This means that a subsequent [L-PDU](#page-12-4) is requested for transmission by the upper layer modules only, if the transmit confirmation of the previous one was notified

Note: Additionally the order of transmit requests can differ depending on the number

**[SWS\_CANIF\_00837]** dIf the buffer size is greater zero, all buffer elements are busy and [CanIf\\_Transmit\(\)](#page-77-3) is called with a new [L-PDU](#page-12-4) (no other instance of the same [L-PDU](#page-12-4) is already stored in the buffer), then the new [L-PDU](#page-12-4) or its [Transmit Request](#page-13-0)

<span id="page-43-2"></span>**[SWS\_CANIF\_00386]** d[CanIf](#page-12-1) shall evaluate during transmit confirmation [\(](#page-13-0)see [\[SWS\\_CANIF\\_00007\]](#page-100-1)), whether pending [CanIf Tx L-PDUs](#page-13-5) or [Transmit](#page-13-0)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

shall not be stored and [CanIf\\_Transmit\(\)](#page-77-3) shall return E\_NOT\_OK.c*()*

zero.c*()*

automatically.

by [CanIf](#page-12-1).

44 of 210

of configured hardware transmit objects.

<span id="page-43-0"></span>**7.11.2.2 Clearance of transmit L-PDU buffers**

(see [CanIfBufferSize](#page-207-1)).

[Requests](#page-13-0) are stored within the CanIfTxBuffers, which are assigned to the new

**[SWS\_CANIF\_00668]** dIf pending [CanIf Tx L-PDUs](#page-13-5) or [Transmit Requests](#page-13-0) are available in the CanIfTxBuffers as per [\[SWS\\_CANIF\\_00386\]](#page-43-2), then [CanIf](#page-12-1) shall call Can\_Write() for that pending [CanIf Tx L-PDU](#page-13-5) or [Transmit Requests](#page-13-0) (of the one assigned to the new [Hardware Transmit Object](#page-13-2)) with the highest priority

<span id="page-44-3"></span>**[SWS\_CANIF\_00070]** d[CanIf](#page-12-1) shall transmit [L-PDUs](#page-12-4) or [Transmit Requests](#page-13-0) stored in the [Transmit L-PDU Buffers](#page-13-7) in priority order (see [\[12,](#page-14-13) ISO 11898-1:2015]) per each [HTH](#page-12-17). [CanIf](#page-12-1) shall not differentiate between [L-PDUs](#page-12-4) and [Transmit Requests](#page-13-0).c

**[SWS\_CANIF\_00183]** dWhen [CanIf](#page-12-1) calls the function Can\_Write() for prioritized [L-PDUs](#page-12-4) and [Transmit Requests](#page-13-0) stored in CanIfTxBuffer and the return value of Can\_Write() is E\_OK, then [CanIf](#page-12-1) shall remove this [L-PDU](#page-12-4) or [Transmit Request](#page-13-0) from the [Transmit L-PDU Buffer](#page-13-7) immediately, before the transmit confirmation re-

The behavior specified in [\[SWS\\_CANIF\\_00183\]](#page-44-4) simplifies the choice of the new trans-

<span id="page-44-5"></span>**[SWS\_CANIF\_00387]** dWhen function [CanIf\\_Init\(\)](#page-73-3) is called, [CanIf](#page-12-1) shall initialize

The requirement [\[SWS\\_CANIF\\_00387\]](#page-44-5) is necessary to prevent transmission of old

<span id="page-44-2"></span>**[SWS\_CANIF\_00033]** d[CanIf](#page-12-1) shall protect against concurrent access to [Trans](#page-13-7)[mit L-PDU Buffers](#page-13-7) for transmit [L-PDUs](#page-12-4) and [Transmit Requests](#page-13-0).c*[\(SRS\\_Can\\_-](#page-25-4)*

This may be realized by using exclusive areas defined within the *BSW Scheduler*. These exclusive areas can e.g. configured, that all interrupts will be disabled while the exclusive area is entered. The corresponding services from the *BSW Scheduler*

Rationale: for [\[SWS\\_CANIF\\_00033\]](#page-44-2): pre-emptive accesses to the [Transmit L-PDU](#page-13-7) [Buffer](#page-13-7) cannot always be avoided. Such [Transmit L-PDU Buffer](#page-13-7) access like

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

storing a new [L-PDU](#page-12-4) or removing transmitted [L-PDU](#page-12-4) may occur preemptively.

mit [L-PDU](#page-12-4) stored in the [Transmit L-PDU Buffer](#page-13-7).

<span id="page-44-0"></span>**7.11.2.3 Initialization of transmit L-PDU buffers**

<span id="page-44-1"></span>**7.11.3 Data integrity of transmit L-PDU buffers**

module are SchM\_Enter\_CanIf() and SchM\_Exit\_CanIf().

data after restart of the [CAN Controller](#page-12-2).

every [Transmit L-PDU Buffer](#page-13-7) assigned to [CanIf](#page-12-1).c*()*

free [Hardware Transmit Object](#page-13-2) (see [\[SWS\\_CANIF\\_00466\]](#page-30-1)).c*()*

(see [\[SWS\\_CANIF\\_00070\]](#page-44-3)).c*()*

<span id="page-44-4"></span>*()*

turns.c*()*

*[01114\)](#page-25-4)*

45 of 210

<span id="page-45-0"></span>**7.12 Transmit confirmation**

upper layer module.

<span id="page-45-1"></span>**7.13 Receive data flow**

46 of 210

If a previous transmit request is completed successfully, [CanDrv](#page-12-5) notifies it to [CanIf](#page-12-1)

<span id="page-45-2"></span>**[SWS\_CANIF\_00905]** dIf Bus Mirroring is enabled globally (see [CanIfBusMirror](#page-151-1)[ingSupport](#page-151-1)) and has been activated with a call to [CanIf\\_EnableBusMirroring](#page-98-3) [\(\)](#page-98-3) for a [CAN Controller](#page-12-2), the [CanIf](#page-12-1) shall call Mirror\_ReportCanFrame() for each frame transmission on that controller that is confirmed with [CanIf\\_TxConfir](#page-100-2)[mation\(\)](#page-100-2), providing the stored content and the actual CAN ID.c*[\(SRS\\_Can\\_01172\)](#page-26-0)*

<span id="page-45-3"></span>**[SWS\_CANIF\_00383]** dWhen callback notification [CanIf\\_TxConfirma](#page-100-2)[tion\(\)](#page-100-2) is called, [CanIf](#page-12-1) shall identify the upper layer communication layer (see [\[SWS\\_CANIF\\_00414\]](#page-101-4)), which is linked to the successfully transmitted [L-PDU](#page-12-4), and shall notify it about the performed transmission by call of [CanIf](#page-12-1)'s transmit

The callback service <User\_TxConfirmation>() is implemented by the notified

An upper communication layer module can be designed or configured in a way, that transmit confirmations can be processed with single or multiple callback services for different [L-PDUs](#page-12-4) or groups of [L-PDUs](#page-12-4). All that services are called by [CanIf](#page-12-1) at transmit confirmation of the corresponding L-PDU transmission request. The Transmit L-PDU enables to dispatch different confirmation services associated to the target upper layer

One transmit L-PDU can only be assigned to one single transmit confirmation callback

**[SWS\_CANIF\_00740]** dIf [CanIfPublicTxConfirmPollingSupport](#page-156-1) is enabled, [CanIf](#page-12-1) shall buffer the information about a received TxConfirmation per [CAN Con](#page-12-2)[troller](#page-12-2), if the controller mode of that controller is in state CAN\_CS\_STARTED.c*()*

According to the AUTOSAR Basic Software Architecture the received data will be evaluated and processed in the upper layer communication stacks (i.e. AUTOSAR COM, [CanNm](#page-12-7), [CanTp](#page-12-8), [DCM](#page-12-21)). This means, upper layer modules may neither work with (i.e. change) buffers of [CanDrv](#page-12-5) (Rx) nor do they have access to buffers of [CanIf](#page-12-1) (Tx).

[CanIf](#page-12-1) provides internal buffering in the receive path only if [CanIfPublicReadRxP](#page-154-0)[duDataApi](#page-154-0) is set to TRUE (refer to [section](#page-49-0) [7.15\)](#page-49-0). Tx buffering is addressed in [section](#page-41-0)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

by the call of [CanIf\\_TxConfirmation\(\)](#page-100-2) ([\[SWS\\_CANIF\\_00007\]](#page-100-1)).

confirmation service <User\_TxConfirmation>(E\_OK).c*()*

module. This assignment is made statically during configuration.

[7.11](#page-41-0) and dynamic [L-PDUs](#page-12-4) are concerned in [section](#page-31-0) [7.4.](#page-31-0)

<span id="page-45-4"></span>service. Please refer to [subsubsection](#page-114-0) [8.6.3.2](#page-114-0) ["<User\\_TxConfirmation>"](#page-114-0).

Note for [\[SWS\\_CANIF\\_00383\]](#page-45-3): See [section](#page-45-0) [7.12](#page-45-0) ["Transmit confirmation"](#page-45-0).

In case of a new reception of an [L-PDU](#page-12-4) [CanDrv](#page-12-5) calls [CanIf\\_RxIndication\(\)](#page-101-3) (refer to [\[SWS\\_CANIF\\_00006\]](#page-101-1)) of [CanIf](#page-12-1). The access to the [L-PDU](#page-12-4) specific data is orga-

The [Received L-PDU](#page-13-1) is hardware dependent (nibble and byte ordering, access type) and allocated to the lowest layer in the communication system - to [CanDrv](#page-12-5). [HRH](#page-12-18) serves as a link between [CanDrv](#page-12-5) and the upper layer module using the [L-PDU](#page-12-4). The [HRH](#page-12-18) identifies one CAN hardware receive object, where a new [CAN L-PDU](#page-12-4) was received.

After the indication of a received [L-PDU](#page-12-4) by [CanDrv](#page-12-5) ([CanIf\\_RxIndication\(\)](#page-101-3) is called) the [CanIf](#page-12-1) shall proceed as described in [7.14](#page-48-0) [Receive indication.](#page-48-0) [CanIf](#page-12-1) is not able to recognize, whether [CanDrv](#page-12-5) uses temporary buffering or a direct hardware access. It expects normalized [L-PDU](#page-12-4) data in calls of the [CanIf\\_RxIndication\(\)](#page-101-3).

The CAN hardware receive object is locked until the end of the copy process to the temporary or upper layer module buffer. The hardware object will be immediately released

[CanDrv](#page-12-5), [CanIf](#page-12-1) and the upper layer module, which belongs to the received [L-PDU](#page-12-4), access the same temporary intermediate buffer, which can be located either in the CAN hardware receive object of the [CAN Controller](#page-12-2) or as temporary buffer in [CanDrv](#page-12-5).

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

after [CanIf\\_RxIndication\(\)](#page-101-3) of [CanIf](#page-12-1) returns to avoid loss of data.

nized by these parameters:

• Received Data Length

47 of 210

• Hardware Receive Handle ([HRH](#page-12-18))

• Received CAN Identifier (CanId)

• Reference to [Received L-PDU](#page-13-1)

«datastore» Temporary buffer in CAN Driver

Software filtering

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

[L-PDU passed]

Data Length Check failed ?

-

-

-

 

 

 

48 of 210

Call Det\_ReportRuntimeError() with error code CANIF\_E\_INVALID\_DATA\_LENGTH

[Yes]

Data normalization necessary?

[No]

<span id="page-48-0"></span>**7.14 Receive indication**

[\(\)](#page-101-3).c*[\(SRS\\_Can\\_01172\)](#page-26-0)*

[tion\(\)](#page-101-3).c*()*

49 of 210

<span id="page-48-2"></span>detailed requirements for this behavior follow here.

<span id="page-48-4"></span>Note for [\[SWS\\_CANIF\\_00389\]](#page-48-3): See [7.20.](#page-60-1)

[Check](#page-149-1) and [CanIfRxPduDataLengthCheck](#page-175-2)).c*()*

(see [\[SWS\\_CANIF\\_00198\]](#page-49-1), [ECUC\\_CanIf\\_00600\)](#page-176-0).c*()*

DataItem of type CAN\_ID\_32.c*()*

For further details, please refer to [section](#page-62-1) [7.21](#page-62-1) ["Data Length Check"](#page-62-1).

<span id="page-48-1"></span>its providing receive indication service for the received [L-SDU](#page-12-3).c*()*

A call of [CanIf\\_RxIndication\(\)](#page-101-3) (see [\[SWS\\_CANIF\\_00006\]](#page-101-1)) references in its parameters a newly received CAN L-PDU. If the function [CanIf\\_RxIndication\(\)](#page-101-3) is called, the CanIf evaluates the CAN L-PDU for acceptance and prepares the [L-SDU](#page-12-3) for later access by the upper communication layers. The CanIf notifies upper layer modules about this asynchronous event using <User\_RxIndication>() (see [sub](#page-116-0)[subsection](#page-116-0) [8.6.3.3](#page-116-0) ["<User\\_RxIndication>"](#page-116-0), [\[SWS\\_CANIF\\_00012\]](#page-116-1)), if configured and if this CAN L-PDU is successfully detected and accepted for further processing. The

**[SWS\_CANIF\_00906]** dIf Bus Mirroring is enabled globally (see [CanIfBusMirror](#page-151-1)[ingSupport](#page-151-1)) and has been activated with a call to [CanIf\\_EnableBusMirroring](#page-98-3) [\(\)](#page-98-3) for a [CAN Controller](#page-12-2), the [CanIf](#page-12-1) shall call Mirror\_ReportCanFrame() for each frame reception on that controller that is indicated with [CanIf\\_RxIndication](#page-101-3)

<span id="page-48-3"></span>**[SWS\_CANIF\_00389]** dIf the function [CanIf\\_RxIndication\(\)](#page-101-3) is called, the [CanIf](#page-12-1) shall process the Software Filtering on the received L-PDU, if configured (see multiplicity of [CanIfHrhRangeCfg](#page-203-1) equals 0..∗). If Software Filtering rejects the received L-PDU, the CanIf shall end the receive indication for that call of [CanIf\\_RxIndica-](#page-101-3)

**[SWS\_CANIF\_00390]** dIf [CanIf](#page-12-1) accepts an L-PDU received via [CanIf\\_RxIndica](#page-101-3)[tion\(\)](#page-101-3) during Software Filtering (see [\[SWS\\_CANIF\\_00389\]](#page-48-3)), [CanIf](#page-12-1) shall process the Data Length check afterwards, if configured (see [CanIfPrivateDataLength-](#page-149-1)

**[SWS\_CANIF\_00297]** dIf [CanIf](#page-12-1) has accepted a [L-PDU](#page-12-4) received via [CanIf\\_-](#page-101-3) [RxIndication\(\)](#page-101-3) during Data Length Check (see [\[SWS\\_CANIF\\_00390\]](#page-48-4)), [CanIf](#page-12-1) shall copy the number of bytes according to the configured Data Length (see [ECUC\\_CanIf\\_00599\)](#page-175-1) to the static receive buffer, if configured for that L-PDU

**[SWS\_CANIF\_00851]** dIf MetaData is configured for a received [L-SDU](#page-12-3), [CanIf](#page-12-1) shall copy the PDU payload to the static receive buffer and the CAN ID to the Meta-

<span id="page-48-5"></span>**[SWS\_CANIF\_00056]** dIf [CanIf](#page-12-1) accepts a [L-PDU](#page-12-4) received via [CanIf\\_-](#page-101-3) [RxIndication\(\)](#page-101-3) during Data Length Check (see [\[SWS\\_CANIF\\_00390\]](#page-48-4), [\[SWS\\_CANIF\\_00026\]](#page-62-3)), [CanIf](#page-12-1) shall identify if a target upper layer module was configured (see configuration descrption of [\[SWS\\_CANIF\\_00012\]](#page-116-1), [CanIfRxPdu-](#page-177-0)[UserRxIndicationUL](#page-177-0), [CanIfRxPduUserRxIndicationName](#page-177-1)) to be called with

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

**[SWS\_CANIF\_00135]** dIf a target upper layer module was configured to be called with its providing receive indication service (see [\[SWS\\_CANIF\\_00056\]](#page-48-5)), the CanIf shall call this configured receive indication callback service (see [CanIfRxPduUserRxIndi](#page-177-1)[cationName](#page-177-1)) and shall provide the parameters required for upper layer notification callback functions (see [\[SWS\\_CANIF\\_00012\]](#page-116-1)) based on the parameters of [CanIf\\_-](#page-101-3)

Note: A single receive L-PDU can only be assigned to a single receive indication call-

Overview: CanIf performs the following steps at a call of [CanIf\\_RxIndication\(\)](#page-101-3):

The read received data API [CanIf\\_ReadRxPduData\(\)](#page-79-4) (see [\[SWS\\_CANIF\\_00194\]](#page-79-3)) is a common interface for upper layer modules to read [CAN L-SDUs](#page-12-3) recently received from the CAN network. The upper layer modules initiate the receive request only via [CanIf](#page-12-1) services without direct access to [CanDrv](#page-12-5). The initiated receive request is successfully completed, if [CanIf](#page-12-1) wrote the received [L-SDU](#page-12-3) into the upper layer module

The function [CanIf\\_ReadRxPduData\(\)](#page-79-4) makes reading out data without dependence of reception event (RxIndication) possible. When it is enabled at configuration time (see [CanIfPublicReadRxPduDataApi](#page-154-0)), not necessarily a receive indication service for the same [L-SDU](#page-12-3) has to be configured (see [CanIfRxPduUserRxIndicationUL](#page-177-0)).

By this way the type of mechanism to receive [L-SDUs](#page-12-3) (in the upper layer modules of [CanIf](#page-12-1)) can be chosen at configuration time by the parameter [CanIfRxPduUser-](#page-177-0)[RxIndicationUL](#page-177-0) and parameter [CanIfRxPduReadData](#page-176-0) according to the needs of the upper layer module, to which the corresponding receive [L-SDU](#page-12-3) belongs to. For

**[SWS\_CANIF\_00198]** dIf the configuration parameter [CanIfPublicReadRxPdu-](#page-154-0)[DataApi](#page-154-0) is set to TRUE, [CanIf](#page-12-1) shall store each received [L-SDU](#page-12-3), at which [CanI](#page-176-0)[fRxPduReadData](#page-176-0) is enabled, into a receive [L-SDU](#page-12-3) buffer. This means that if the configuration parameter [CanIfRxPduReadData](#page-176-0) is set to TRUE, [CanIf](#page-12-1) has to allocate a

**[SWS\_CANIF\_00199]** dAfter call of [CanIf\\_RxIndication\(\)](#page-101-3) and passing of software filtering and Data Length Check, [CanIf](#page-12-1) shall store the received [L-SDU](#page-12-3) in this

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

back service (refer to multiplicity of [CanIfRxPduUserRxIndicationName](#page-177-1)).

• call upper layer receive indication callback service, if configured.

[RxIndication\(\)](#page-101-3).c*[\(SRS\\_BSW\\_00325\)](#page-23-0)*

• Data Length Check, if configured

<span id="page-49-0"></span>**7.15 Read received data**

I-PDU buffer.

50 of 210

• buffer received [L-SDU](#page-12-3) if configured

• Software Filtering (only BasicCAN), if configured

If needed, the receive indication can be enabled, too.

<span id="page-49-1"></span>details please refer to [section](#page-139-0) [9.9](#page-139-0) ["Read received data"](#page-139-0).

receive [L-SDU](#page-12-3) buffer for this receive [L-SDU](#page-12-3).c*()*

receive [L-SDU](#page-12-3) buffer. During the call of [CanIf\\_ReadRxPduData\(\)](#page-79-4) the assigned receive [L-SDU](#page-12-3) buffer containing a recently received [L-SDU](#page-12-3), [CanIf](#page-12-1) shall avoid preemptive receive [L-SDU](#page-12-3) buffer access events (refer to [\[SWS\\_CANIF\\_00064\]](#page-50-2)) to that

In addition to the notification callback functions [CanIf](#page-12-1) provides the API service [CanIf\\_ReadTxNotifStatus\(\)](#page-80-3) (see [\[SWS\\_CANIF\\_00202\]](#page-80-2)) to read the transmit confirmation status of any transmit [L-SDU](#page-12-3) and the API service [CanIf\\_ReadRxNo](#page-81-5)[tifStatus\(\)](#page-81-5) is provided to read the receive indication status of any receive [L-SDU](#page-12-3).

[CanIf](#page-12-1)'s API services [CanIf\\_ReadTxNotifStatus\(\)](#page-80-3) (see [\[SWS\\_CANIF\\_00202\]](#page-80-2)) and [CanIf\\_ReadRxNotifStatus\(\)](#page-81-5) (see [\[SWS\\_CANIF\\_00230\]](#page-81-3)) can be enabled/disabled globally or per [L-SDU](#page-12-3) at pre-compile time configuration using the configuration parameters [CanIfPublicReadTxPduNotifyStatusApi](#page-155-0), [CanIfPubli](#page-155-1)[cReadRxPduNotifyStatusApi](#page-155-1), [CanIfTxPduReadNotifyStatus](#page-167-0), and [CanI-](#page-176-1)

**[SWS\_CANIF\_00472]** dIf configuration parameter [CanIfPublicReadTxPduNoti](#page-155-0)[fyStatusApi](#page-155-0) is set to TRUE, [CanIf](#page-12-1) shall store the current notification status for each

**[SWS\_CANIF\_00473]** dIf configuration parameter [CanIfPublicReadRxPduNoti](#page-155-1)[fyStatusApi](#page-155-1) is set to TRUE, [CanIf](#page-12-1) shall store the current notification status for each

Rationale for [\[SWS\\_CANIF\\_00391\]](#page-100-3) and [\[SWS\\_CANIF\\_00393\]](#page-80-4) respectively [\[SWS\\_CANIF\\_00392\]](#page-102-4) and [\[SWS\\_CANIF\\_00394\]](#page-81-6): This 'read-and-consume' behavior ensures, that at least one successful transmit or receive event occurred after

<span id="page-50-2"></span>**[SWS\_CANIF\_00064] Shared code shall be reentrant** d[CanIf](#page-12-1) shall protect preemptive events, which access shared resources, that could be changed during [CanIf](#page-12-1)'s

Rationale: An attempt to update the data in the upper layer module buffers as well as in [CanIf](#page-12-1)'s internal buffers has to be done with respect to possible changes done in the context of an interrupt service routine or other preemptive events. Preemptive events probably occur either from preemptive tasks, multiple CAN interrupts, if multiple physical channels i.e. for gateways are used, or in case of other peripherals or network systems interrupts, which have the needs to transmit and receive [L-PDUs](#page-12-4) on the

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

event handling, against each other.c*[\(SRS\\_BSW\\_00312\)](#page-22-1)*

receive [L-SDU](#page-12-3) buffer.c*()*

[fRxPduReadNotifyStatus](#page-176-1).

transmit [L-SDU](#page-12-3).c*()*

receive [L-SDU](#page-12-3).c*()*

last call of this service.

<span id="page-50-1"></span>**7.17 Data integrity**

network.

51 of 210

<span id="page-50-0"></span>**7.16 Read Tx/Rx notification status**

**[SWS\_CANIF\_00058]** dIf [CanIf](#page-12-1)'s environment reads data from [CanIf](#page-12-1) controlled memory areas initiated by calling one of the functions [CanIf\\_Transmit\(\)](#page-77-3), [CanIf\\_-](#page-100-2) [TxConfirmation\(\)](#page-100-2), and [CanIf\\_ReadRxPduData\(\)](#page-79-4), [CanIf](#page-12-1) shall guarantee that

Hint: The functions [CanIf\\_Transmit\(\)](#page-77-3), [CanIf\\_TxConfirmation\(\)](#page-100-2), and [CanIf\\_ReadRxPduData\(\)](#page-79-4) access data from [CanIf](#page-12-1) controlled memory areas only, if

Handling of shared transmit and receive [L-PDU](#page-12-4)/[L-SDU](#page-12-3) buffers are critical issues for the implementation of [CanIf](#page-12-1). Therefore [CanIf](#page-12-1) shall ensure data integrity and thus use appropriate mechanisms for access to shared resources like transmission/reception [L-PDU](#page-12-4)/[L-SDU](#page-12-3) buffers. Preemptive events, i.e. transmission and reception event from other [CAN Controllers](#page-12-2) could compromise data integrity by writing into the same

[CanIf](#page-12-1) can e.g. use [CanDrv](#page-12-5) services to enable (Can\_EnableControllerInterrupts()) and disable (Can\_Disable-ControllerInterrupts()) CAN interrupts and its notifications at entry and exit of the critical sections separately for each [CAN](#page-12-2) [Controller](#page-12-2). If there are common resources for multiple [CAN Controllers](#page-12-2), the entire CAN Interrupts must be locked. These sections must not take a long time in order to prevent serious performance degradation. Thus copying of data, change of static variables, counters and semaphores should be carried out inside these critical sections. It is up to the implementation to use appropriate mechanisms to guarantee

The transmit request API [CanIf\\_Transmit\(\)](#page-77-3) must be able to operate re-entrant to allow multiple transmit request calls caused by different preemptive events of different [L-PDUs](#page-12-4)/[L-SDUs](#page-12-3). [CanDrv](#page-12-5)'s transmit request API Can\_Write() operates re-entrant

[CanIf](#page-12-1) provides services for controlling the communication mode of all supported [CAN Controllers](#page-12-2) represented by the underlying [CanDrv](#page-12-5). This means that all [CAN](#page-12-2) [Controllers](#page-12-2) are controlled by the corresponding provided API services to request

The [CAN Controller](#page-12-2) status may be changed at request of the upper layer by the calling of [CanIf\\_SetControllerMode\(\)](#page-74-2) service. The request is passed by [CanIf](#page-12-1)

The consistent management of all [CAN Controllers](#page-12-2) connected at one CAN network is the task of [CanSm](#page-12-9). By this way [CanSm](#page-12-9) is responsible to set all [CAN Controllers](#page-12-2)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

the provided values are the most recently acquired values.c*()*

[CanIf](#page-12-1) is configured to use transmit buffers or receive buffers.

[L-PDU](#page-12-4)/[L-SDU](#page-12-3) buffer.

as well.

52 of 210

data integrity, interrupt ability and reentrancy.

<span id="page-51-0"></span>**7.18 CAN Controller Mode**

and read the current controller mode.

via the [CanDrv](#page-12-5) API to the addressed [CAN Controller](#page-12-2).

of one CAN network sequentially to sleep mode or to wake them up.

<span id="page-51-1"></span>**7.18.1 General Functionality**

[CanIf](#page-12-1) accepts every state transition request by calling the function [CanIf\\_SetCon](#page-74-2)[trollerMode\(\)](#page-74-2) or [CanIf\\_ControllerBusOff\(\)](#page-103-2). [CanIf](#page-12-1) does not decide if a requested mode transition of the [CAN Controller](#page-12-2) is valid or not. [CanIf](#page-12-1) only interacts with [CanDrv](#page-12-5) by fetching the current mode and execution of requested mode transi-

This network related state machine is implemented in [CanSm](#page-12-9). Refer to [\[3\]](#page-14-4). [CanIf](#page-12-1) only

Hint: As optimisation to avoid frequent requests to [CanDrv](#page-12-5) for internal use the last state indicated by [CanIf\\_ControllerModeIndication\(\)](#page-107-1) and Can\_GetCon-

Hint: It has to be regarded that not only [CanSm](#page-12-9) is able to request CAN Controller Mode

According to the requested operation mode by [CanSm](#page-12-9), [CanIf](#page-12-1) forwards request [Can-](#page-12-5)

**[SWS\_CANIF\_00677]** dIf a controller mode referenced by ControllerId is in state CAN\_CS\_STOPPED and if the PduIdType parameter in a call of [CanIf\\_Transmit\(\)](#page-77-3) is assigned to that [CAN Controller](#page-12-2), then the call of [CanIf\\_Transmit\(\)](#page-77-3) does not result in a call of Can\_Write() (see [\[SWS\\_CANIF\\_00317\]](#page-77-5)) and returns E\_NOT\_OK.c

**[SWS\_CANIF\_00485]** dIf a controller mode referenced by ControllerId enters state CAN\_CS\_STOPPED, then [CanIf](#page-12-1) shall clear the CanIf transmit buffers assigned to the

**[SWS\_CANIF\_00739]** dIf a controller mode referenced by ControllerId enters state CAN\_CS\_STOPPED, then [CanIf](#page-12-1) shall inform corresponding upper layer modules about failed transmission by calling <User\_TxConfirmation>(id, E\_NOT\_OK) for every outstanding TxConfirmation assigned to that CAN Controller. If [CanIfPublicTx-](#page-156-1)[ConfirmPollingSupport](#page-156-1) is enabled, [CanIf](#page-12-1) shall also clear the information about

Note: This ensures, that for each PDU, which shall be transmitted via [CanIf\\_Trans-](#page-77-3)

**[SWS\_CANIF\_00724]** dWhen callback [CanIf\\_ControllerBusOff\(Control](#page-103-2)[lerId\)](#page-103-2) is called, the [CanIf](#page-12-1) shall call CanSM\_ControllerBusOff(ControllerId) of the [CanSm](#page-12-9) or a *CDD* (see [\[SWS\\_CANIF\\_00559\]](#page-120-1), [\[SWS\\_CANIF\\_00560\]](#page-120-2)).c

Note for [\[SWS\\_CANIF\\_00724\]](#page-52-1): See [subsubsection](#page-123-0) [8.6.3.9](#page-123-0) ["<User\\_ControllerMod-](#page-123-0)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-52-1"></span>[mit\(\)](#page-77-3), either a positive or negative <User\_TxConfirmation>() is called.

stores the requested mode and executes the requested transition.

trollerMode() could be stored per controller.

<span id="page-52-0"></span>**7.18.2 CAN Controller Operation Modes**

[CAN Controller](#page-12-2) corresponding.c*()*

a TxConfirmation (see [\[SWS\\_CANIF\\_00740\]](#page-45-4)).c*()*

tions.

changes.

[Drvs](#page-12-5).

*()*

*()*

<span id="page-52-2"></span>[eIndication>"](#page-123-0).

53 of 210

**[SWS\_CANIF\_00711]** dWhen callback [CanIf\\_ControllerModeIndication](#page-107-1) [\(ControllerId, ControllerMode\)](#page-107-1) is called, [CanIf](#page-12-1) shall call CanSm\_ControllerModeIndication(ControllerId, ControllerMode) of the [CanSm](#page-12-9) or

Note for [\[SWS\\_CANIF\\_00711\]](#page-52-2): See [subsubsection](#page-123-0) [8.6.3.9](#page-123-0) ["<User\\_ControllerMod-](#page-123-0)

**[SWS\_CANIF\_00712]** dWhen callback [CanIf\\_TrcvModeIndication](#page-107-2) [\(Transceiver, TransceiverMode\)](#page-107-2) is called, [CanIf](#page-12-1) shall call CanSM\_- TransceiverModeIndication(TransceiverId, TransceiverMode) of the

Note for [\[SWS\\_CANIF\\_00712\]](#page-53-1): See [subsubsection](#page-123-0) [8.6.3.9](#page-123-0) ["<User\\_ControllerMod-](#page-123-0)

The API for state change requests to the [CAN Controller](#page-12-2) behaves in an asyn-

The real transition to the requested mode occurs asynchronously based on setting of transition requests in the CAN controller hardware, e.g. request for sleep transition CAN\_CS\_SLEEP. After successful change to e.g. CAN\_CS\_SLEEP mode [CanDrv](#page-12-5) calls function [CanIf\\_ControllerModeIndication\(\)](#page-107-1) and [CanIf](#page-12-1) in turn calls function <User\_ControllerModeIndication>(). If CAN transitions very fast, [CanIf\\_-](#page-107-1) [ControllerModeIndication\(\)](#page-107-1) can be called during [CanIf\\_SetController-](#page-74-2)

Unsuccessful or no mode transitions of the [CAN Controllers](#page-12-2) have to be tracked by upper layer modules. Mode transitions CAN\_CS\_STARTED and CAN\_CS\_STOPPED are

Upper layer modules of [CanIf](#page-12-1) can poll the current Controller Mode by [CanIf\\_Get-](#page-75-5)

Not all types of [CAN Controllers](#page-12-2) support *Sleep* and *Wake-Up Mode*. These modes are then encapsulated by [CanDrv](#page-12-5) by providing hardware independent oper-

Note: It is possible that during transition from CAN\_CS\_STOPPED to CAN\_CS\_SLEEP [CAN Controller](#page-12-2) may indicate a wake-up interrupt to the ECU Integration Code.

[CanIf](#page-12-1) distinguishes between internal initiated CAN controller wake-up request (internal request) and network wake-up request (external request). The internal request is initiated by call of [CanIf](#page-12-1)'s function [CanIf\\_SetControllerMode\(ControllerId,](#page-74-2) [CAN\\_CS\\_STARTED\)](#page-74-2) and it is an internal asynchronous request. The external request

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

ation modes via its interface, which has to be managed by [CanIf](#page-12-1).

[CanSm](#page-12-9) or a *CDD* (see [\[SWS\\_CANIF\\_00697\]](#page-126-0), [\[SWS\\_CANIF\\_00698\]](#page-126-1)).c*()*

chronous manner with asynchronous notification via callback services.

a *CDD* (see [\[SWS\\_CANIF\\_00691\]](#page-124-0), [\[SWS\\_CANIF\\_00692\]](#page-125-1)).c*()*

<span id="page-53-1"></span>[eIndication>"](#page-123-0).

[eIndication>"](#page-123-0).

treated similar.

54 of 210

[ControllerMode\(\)](#page-75-5).

<span id="page-53-0"></span>**7.18.3 Controller Mode Transitions**

[Mode\(\)](#page-74-2). This is implementation specific.

is a CAN controller event, which is notified by [CanDrv](#page-12-5) or [CanTrcv](#page-12-14) to the ECU Integration Code. For details see respective UML diagram in the chapter "CAN Wakeup

The ECU supports wake-up over CAN network, regardless of the used wake-up method (directly about [CAN Controller](#page-12-2) or [CAN Transceiver](#page-12-14)), only if the [CAN](#page-12-2) [Controller](#page-12-2) and [CAN Transceiver](#page-12-14) are set to some kind of "listen for wake-up" mode. This is usually a *Sleep Mode*, where the usual communication is disabled. Only this mode ensures that the [CAN Controller](#page-12-2) is stopped. Thus, the wake-up interrupt

If *wake-up support* is enabled (see [\[SWS\\_CANIF\\_00180\]](#page-91-2)) [CanIf](#page-12-1) is notified by the Integration Code about a detected CAN wake-up by the service [CanIf\\_CheckWakeup](#page-90-3)

In case of a CAN bus "*wake-up*" event the function [CanIf\\_CheckWakeup\(Wakeup-](#page-90-3)[Source\)](#page-90-3) may be called during execution of EcuM\_CheckWakeup(WakeupSource) (see wake-up sequence diagrams of [EcuM](#page-12-10)). [CanIf](#page-12-1) in turn checks by configured input reference to EcuMWakeupSource in [CanDrvs](#page-12-5), which [CanDrvs](#page-12-5) have to be checked.

The Communication Service, which is called, belongs to the service defined during configuration (see [CanIfDispatchCfg](#page-181-3)). In this way [EcuM](#page-12-10) as well as [CanSm](#page-12-9) are able to change CAN Controller States and to control the system behavior concerning the

**[SWS\_CANIF\_00395]** dWhen [CanIf\\_CheckWakeup\(EcuM\\_WakeupSourceType](#page-90-3) [WakeupSource\)](#page-90-3) is invoked, [CanIf](#page-12-1) shall query [CanDrvs](#page-12-5) / [CanTrcvs](#page-12-14) via CanTrcv\_- CheckWakeup() or Can\_CheckWakeup(), which exact CAN hardware device

Note: It is implementation specific, which controllers and transceivers are queried.

**[SWS\_CANIF\_00720]** dIf at least one function call of Can\_CheckWakeup() or CanTrcv\_CheckWakeup() returns E\_OK to [CanIf](#page-12-1), then [CanIf\\_CheckWakeup\(\)](#page-90-3)

**[SWS\_CANIF\_00678]** dIf all calls of Can\_CheckWakeup() or CanTrcv\_Check-Wakeup() return E\_NOT\_OK to [CanIf](#page-12-1), then [CanIf\\_CheckWakeup\(\)](#page-90-3) shall return

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

[CanIf](#page-12-1) gets this information via reference [CanIfCtrlCanCtrlRef](#page-193-0).

[CanIf](#page-12-1) just has to find out the exact CAN hardware device.

Sequences" of document [\[13\]](#page-14-14).

<span id="page-54-1"></span>**7.18.4.1 Wake-up detection**

[\(\)](#page-90-3) (see CAN Wakeup Sequences of [\[13\]](#page-14-14)).

*BusOff recovery* or *wake-up procedure*.

caused the bus wake-up.c*()*

shall return E\_OK.c*()*

E\_NOT\_OK.c*()*

55 of 210

<span id="page-54-0"></span>**7.18.4 Wake-up**

can be enabled.

<span id="page-55-0"></span>**7.18.4.2 Wake-up Validation**

[tion\(\)](#page-91-3) only, if

figuration

enabled.

TRUE

c*[\(SRS\\_Can\\_01151\)](#page-26-4)*

56 of 210

c*()*

[TrcvMode\(\)](#page-85-0)) (For more details see chapter 9 of [\[13\]](#page-14-14)).

TX\_OFFLINE if wake-up validation is required.

[licWakeupCheckValidByNM](#page-156-2) is FALSE.

should not call <User\_ValidateWakeupEvent>().

Note: When a [CAN Controller](#page-12-2) / [CAN Transceiver](#page-12-14) detects a bus wake-up event, then this will be notified to the *ECU State Manager* directly. If such a *wake-up event* needs to be validated, the [EcuM](#page-12-10) (or a *CDD*) switches on the corresponding [CAN Con](#page-12-2)[troller](#page-12-2) ([CanIf\\_SetControllerMode\(\)](#page-74-2)) and [CAN Transceiver](#page-12-14) ([CanIf\\_Set-](#page-85-0)

Attention: [CanIf](#page-12-1) notifies the upper layer modules about received messages after the *PDU Channel Mode* has been set to CANIF\_ONLINE or CANIF\_TX\_OFFLINE. Thus, it is necessary that the *PDU Channel Mode* is not set to CANIF\_ONLINE or CANIF\_-

Note: As per [SWS\_CAN\_00411] and *CAN Controller State Diagram* (see [\[1\]](#page-14-2)) a direct

**[SWS\_CANIF\_00226]** d[CanIf](#page-12-1) shall provide wake-up service [CanIf\\_CheckValida-](#page-91-3)

• underlying [CAN Controller](#page-12-2) provides *wake-up support* and wake-up is enabled by the parameter [CanIfCtrlWakeupSupport](#page-192-1) and by [CanDrv](#page-12-5) configuration

• and/or underlying [CAN Transceiver](#page-12-14) provides wake-up support and wake-up is enabled by the parameter [CanIfTrcvWakeupSupport](#page-197-1) and by [CanTrcv](#page-12-14) con-

• and configuration parameter [CanIfPublicWakeupCheckValidSupport](#page-157-0) is

<span id="page-55-2"></span>**[SWS\_CANIF\_00286]** dIf [CanIfPublicWakeupCheckValidSupport](#page-157-0) equals TRUE, [CanIf](#page-12-1) enables the detection for CAN wake-up validation. Therefore, [CanIf](#page-12-1) stores the event of the first valid call of [CanIf\\_RxIndication\(\)](#page-101-3) of a [CAN Controller](#page-12-2) which has been set to CAN\_CS\_STARTED. The first call of [CanIf\\_RxIndication\(\)](#page-101-3) is valid:

• only for received NM messages if [CanIfPublicWakeupCheckValidByNM](#page-156-2) is

• for all received messages corresponding to a configured Rx PDU if [CanIfPub-](#page-156-2)

<span id="page-55-1"></span>**[SWS\_CANIF\_00179]** d<User\_ValidateWakeupEvent>(sources) shall be called during [CanIf\\_CheckValidation\(WakeupSource\)](#page-91-3), whereas sources is set to WakeupSource, if the event of the first called [CanIf\\_RxIndication\(\)](#page-101-3) is

Note: If there is no *wake-up event* stored in [CanIf](#page-12-1), [CanIf\\_CheckValidation\(\)](#page-91-3)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

stored in [CanIf](#page-12-1) at the corresponding [CAN Controller](#page-12-2).c*[\(SRS\\_Can\\_01136\)](#page-26-5)*

transition from mode CAN\_CS\_SLEEP to CAN\_CS\_STARTED is not allowed.

Note: The parameter of the function <User\_ValidateWakeupEvent>() is of type:

**[SWS\_CANIF\_00756]** dWhen controller mode is set to CAN\_CS\_SLEEP the stored event from previous wake-up (first call of [CanIf\\_RxIndication](#page-101-3)) shall be cleared

Each [L-PDU](#page-12-4) is assigned to one dedicated physical CAN channel connected to one [CAN Controller](#page-12-2) and one CAN network. By this way all [L-PDUs](#page-12-4) belonging to one [Physical Channel](#page-13-6) can be controlled on the view of handling logically single [L-PDU](#page-12-4) channel groups. Those logical groups represent all [L-PDUs](#page-12-4) of one ECU connected to

[Figure](#page-57-1) [7.7](#page-57-1) below shows one possible usage of [L-PDU](#page-12-4) channel group and its relation to

Typical users like [PduR](#page-12-6) or the Network Management are responsible for controlling the

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

• sources: EcuM\_WakeupSourceType (see [\[13\]](#page-14-14))

(see [\[SWS\\_CANIF\\_00179\]](#page-55-1)).c*()*

<span id="page-56-1"></span>**7.19.1 PDU channel groups**

one underlying CAN network.

PDU operation modes.

57 of 210

the upper layers and/or networks.

An [L-PDU](#page-12-4) can only be assigned to one channel group.

<span id="page-56-0"></span>**7.19 PDU channel mode control**

<span id="page-57-1"></span>**Figure 7.7: Channel PDU groups**

[CanIf](#page-12-1) provides the services [CanIf\\_SetPduMode\(\)](#page-82-3) and [CanIf\\_GetPduMode\(\)](#page-82-4) to

• all [Transmit L-PDUs](#page-13-5) and [Receive L-PDUs](#page-13-1) belonging to one logical channel.

Changing the PDU channel mode is only allowed in case corresponding controller

While CANIF\_ONLINE and CANIF\_OFFLINE affecting the whole communicatoin the PDU channel modes CANIF\_TX\_OFFLINE and CANIF\_TX\_OFFLINE\_ACTIVE en-

[CanIf](#page-12-1) provides information about the current PDU channel mode via the service

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

• all [Transmit L-PDUs](#page-13-5) belonging to one logical channel,

mode equals CAN\_CS\_STARTED (refer to [\[SWS\\_CANIF\\_00874\]](#page-82-5)).

<span id="page-57-0"></span>**7.19.2 PDU channel modes**

able/disable transmission path seperately.

prevent the processing of

[CanIf\\_GetPduMode\(\)](#page-82-4).

58 of 210

<span id="page-58-1"></span>**Figure 7.8: PDU channel mode control**

[Figure](#page-58-1) [7.8](#page-58-1) shows a diagram with possible PDU channel modes. Each [L-PDU](#page-12-4) channel can be in CANIF\_OFFLINE (no communication), CANIF\_TX\_OFFLINE (passive mode => listen without sending), CANIF\_TX\_OFFLINE\_ACTIVE (simulated transmission without listening (see [\[SWS\\_CANIF\\_00072\]](#page-60-3)), and CANIF\_ONLINE (full communi-

**[SWS\_CANIF\_00864]** dDuring initialization [CanIf](#page-12-1) shall switch every channel to

**[SWS\_CANIF\_00865]** dIf [CanIf\\_SetControllerMode\(ControllerId, CAN\\_-](#page-74-2) [CS\\_SLEEP\)](#page-74-2) is called, [CanIf](#page-12-1) shall set the PDU channel mode of the corresponding

**[SWS\_CANIF\_00073]** dFor [Physical Channels](#page-13-6) switching to CANIF\_OFFLINE

• prevent forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-77-3) of associated [L-PDUs](#page-12-4) to [CanDrv](#page-12-5) (return E\_NOT\_OK to the calling upper layer modules),

• prevent invocation of receive indication callback services of the upper layer mod-

• prevent invocation of transmit confirmation callback services of the upper layer

**[SWS\_CANIF\_00866]** dIf [CanIf\\_SetControllerMode\(ControllerId, CAN\\_-](#page-74-2) [CS\\_STOPPED\)](#page-74-2) or [CanIf\\_ControllerBusOff\(ControllerId\)](#page-103-2) is called, [CanIf](#page-12-1)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

cation). The default state is the CANIF\_OFFLINE mode.

• clear the corresponding [CanIf](#page-12-1) transmit buffers,

<span id="page-58-0"></span>**7.19.2.1 CANIF\_OFFLINE**

channel to CANIF\_OFFLINE.c*()*

CANIF\_OFFLINE.c*()*

mode [CanIf](#page-12-1) shall:

ules,

c*()*

59 of 210

modules.

shall set the PDU channel mode of the corresponding channel to CANIF\_TX\_OF-

**[SWS\_CANIF\_00489]** dFor [Physical Channels](#page-13-6) switching to CANIF\_TX\_OFFLINE

• prevent forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-77-3) of associated [L-PDUs](#page-12-4) to [CanDrv](#page-12-5) (return E\_NOT\_OK to the calling upper layer modules),

• prevent invocation of transmit confirmation callback services of the upper layer

• enable invocation of receive indication callback services of the upper layer mod-

The *BusOff* notification is implicitly suppressed in case of CANIF\_OFFLINE and CANIF\_TX\_OFFLINE due to the fact, that no [L-PDUs](#page-12-4) can be transmitted and thus the [CAN Controller](#page-12-2) is not able to go in *BusOff* mode by newly requested [L-PDUs](#page-12-4)

**[SWS\_CANIF\_00118]** dIf those [Transmit L-PDUs](#page-13-5), which are already waiting for transmission in the [CAN Transmit Hardware Object](#page-13-2), will be transmitted immediately after change to CANIF\_TX\_OFFLINE or CANIF\_OFFLINE mode and a subsequent *BusOff* event occurs, [CanIf](#page-12-1) does not prohibit execution of the *BusOff* notifica-

The wake-up notification is not affected concerning PDU channel mode changes.

**[SWS\_CANIF\_00075]** dFor [Physical Channels](#page-13-6) switching to CANIF\_ONLINE mode

• enable forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-77-3) of associated

• enable invocation of receive indication callback services of the upper layer mod-

• enable invocation of transmit confirmation callback services of the upper layer

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

• clear the corresponding CanIf transmit buffers,

tion <User\_ControllerBusOff>(ControllerId).c*()*

FLINE.c*()*

mode [CanIf](#page-12-1) shall:

modules.

ules.

for transmission.

<span id="page-59-0"></span>**7.19.2.2 CANIF\_ONLINE**

[L-PDUs](#page-12-4) to [CanDrv](#page-12-5),

[CanIf](#page-12-1) shall:

ules,

c*()*

60 of 210

modules.

c*()*

<span id="page-60-0"></span>**7.19.2.3 CANIF\_OFFLINE\_ACTIVE**

<span id="page-60-3"></span>and only affects the transmission path.

mode is typically used for diagnostic usage.

these [L-PDUs](#page-12-4) and prohibits further software processing.

<span id="page-60-1"></span>**7.20 Software receive filter**

<span id="page-60-2"></span>**7.20.1 Software filtering concept**

• a list of [Receive L-PDUs](#page-13-1) or

61 of 210

If CanIfTxOfflineActiveSupport = TRUE [CanIf](#page-12-1) provides simulation of successful transmission by CANIF\_TX\_OFFLINE\_ACTIVE mode. This mode is enabled by call of [CanIf\\_SetPduMode\(ControllerId, CANIF\\_TX\\_OFFLINE\\_ACTIVE\)](#page-82-3)

**[SWS\_CANIF\_00072]** dFor every [L-PDU](#page-12-4) assigned to a channel which is in CANIF\_- TX\_OFFLINE\_ACTIVE mode [CanIf](#page-12-1) shall call the transmit confirmation callback services of the upper layer modules immediately instead of buffering or forwarding of the

Note: During CANIF\_TX\_OFFLINE\_ACTIVE mode the upper layer has to handle the execution of the transmit confirmations. The transmit confirmation handling is executed

Rational: This functionality is useful to realize special operating modes (i.e. diagnosis passive mode) to avoid bus traffic without impact to the notification mechanism. This

Not all [L-PDUs](#page-12-4), which may pass the hardware acceptance filter and therefore are successful received in *BasicCAN* [Hardware Objects](#page-13-2), are defined as [Receive](#page-13-1) [L-PDUs](#page-13-1) and thus needed from the corresponding ECU. [CanIf](#page-12-1) optionally filters out

Certain software filter algorithms are provided to optimize software filter runtime. The approach of software filter mechanisms is to find out the corresponding [L-PDU](#page-12-4) from the [HRH](#page-12-18) and [CanId](#page-12-19) currently being processed. After the [L-PDU](#page-12-4) is found, [CanIf](#page-12-1) accepts

The configuration tool handles the information about hardware acceptance filter settings. The most important settings are the number of the L-PDU hardware objects and their range. The outlet range defines, which [Receive L-PDUs](#page-13-1) belongs to each

• one or multiple ranges of [Receive L-PDUs](#page-13-1) can be linked to a [Hardware Re-](#page-13-2)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

the reception and enables upper layers to access [L-SDU](#page-12-3) information directly.

[Hardware Receive Object](#page-13-2). The following definitions are possible:

• a single [Receive L-PDU](#page-13-1) (*FullCAN* reception),

[ceive Object](#page-13-2) (*BasicCAN* reception).

immediately at the end of the transmit request (see [\[SWS\\_CANIF\\_00072\]](#page-60-3)).

[L-PDUs](#page-12-4) to [CanDrv](#page-12-5) during the call of [CanIf\\_Transmit\(\)](#page-77-3).c*()*

For definition of range reception it is necessary to define at least one [Rx L-PDU](#page-13-1) where

<span id="page-61-1"></span>**[SWS\_CANIF\_00645]** dA range of [CanIds](#page-12-19) which shall pass the software receive filter shall either be defined by its upper limit (see [CanIfHrhRangeRxPduUpperCanId](#page-205-0)) and lower limit (see [CanIfHrhRangeRxPduLowerCanId](#page-205-1)) [CanId](#page-12-19), or by a base ID (see [CanIfHrhRangeBaseId](#page-204-0)) and a mask that defines the relevant bits of the base

Note: Software receive filtering is optional (see multiplicity of 0..∗ in [Can-](#page-203-1)

**[SWS\_CANIF\_00646]** dEach configurable range of [CanIds](#page-12-19) (see [\[SWS\\_CANIF\\_00645\]](#page-61-1)), which shall pass the software receive filter, shall be configurable either for *Standard CAN IDs* or *Extended CAN IDs* via [Can-](#page-205-2)

[Receive L-PDUs](#page-13-1) are provided as constant structures statically generated from the communication matrix. They are arranged according to the corresponding hardware acceptance filter, so that there is one single list of receive [CanIds](#page-12-19) for every [Hardware](#page-13-2) [Receive Object](#page-13-2) ([HRH](#page-12-18)). The corresponding list can be derived by the [HRH](#page-12-18), if multiple *BasicCAN* objects are used. The subsequent filtering is the search through one list of multiple [CanIds](#page-12-19) by comparing them with the new received [CanId](#page-12-19). In case of a hit the

**[SWS\_CANIF\_00030]** dIf the [CanId](#page-12-19) of the received [L-PDU](#page-12-4) in the [HRH](#page-12-18) is configured to be received, then [CanIf](#page-12-1) shall accept this [L-PDU](#page-12-4) and the software filtering algorithm shall derive the corresponding [Receive L-PDU](#page-13-1) from the found [CanId](#page-12-19).c*[\(SRS\\_Can\\_-](#page-25-5)*

**Figure 7.9: Software filtering example**

**[SWS\_CANIF\_00852]** dIf a range is (partly) contained in another range, or a single [CanId](#page-12-19) is contained in a range, the software filter shall select the [L-PDU](#page-12-4) based on the

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

• A single [CanId](#page-12-19) is always more relevant than a range.

• A smaller range is more relevant than a larger range.

the [CanId](#page-12-19) or the complete ID range is inside the defined range.

ID (see [CanIfHrhRangeMask](#page-204-1)).c*()*

[IfHrhRangeRxPduRangeCanIdType](#page-205-2).c*()*

<span id="page-61-0"></span>[Receive L-PDU](#page-13-1) is derived from the found [CanId](#page-12-19).

[IfHrhRangeCfg](#page-203-1)).

*[01018\)](#page-25-5)*

c*()*

62 of 210

following assumptions:

<span id="page-62-0"></span>**7.20.2 Software filter algorithms**

solution for most use cases.

<span id="page-62-1"></span>**7.21 Data Length Check**

<span id="page-62-3"></span>by the sender of this CAN L-PDU.

<span id="page-62-4"></span>PDU.

module.c*()*

63 of 210

Length Check is passed.c*()*

[fRxPduDataLengthCheck](#page-175-2))c*()*

<span id="page-62-2"></span>**7.22 L-SDU dispatcher to upper layers**

PDU (see [CanIfRxPduDataLengthCheck](#page-175-2)).c*()*

The choice of suitable software search algorithms it is up to the implementation of [CanIf](#page-12-1). According to the wide range of possible receive *BasicCAN* operations provided by the [CAN Controller](#page-12-2) it is recommended to offer several search algorithms like linear search, table search and/or hash search variants to provide the most optimal

The received Data Length value is compared with the configured Data Length value of the received L-PDU. The configured Data Length value shall be derived from the size of used bytes inside this L-PDU. The configured Data Length value may not be necessarily that Data Length value defined in the CAN communication matrix and used

**[SWS\_CANIF\_00026]** d[CanIf](#page-12-1) shall accept all received L-PDUs (see [\[SWS\\_CANIF\\_00390\]](#page-48-4)) with a Data Length value equal or greater then the configured Data Length value (see [CanIfRxPduDataLength](#page-175-1)).c*[\(SRS\\_Can\\_01005\)](#page-25-6)*

**[SWS\_CANIF\_00902]** dThe Data Length Check shall be processed if it is enabled globally (see [CanIfPrivateDataLengthCheck](#page-149-1)) and not disabled individually per

Hint: If the Data Length Check is disabled globally, it can't be enabled individually per

**[SWS\_CANIF\_00168]** dIf the Data Length Check rejects a received L-PDU (see [\[SWS\\_CANIF\\_00026\]](#page-62-3)), [CanIf](#page-12-1) shall report runtime error code CANIF\_E\_IN-VALID\_DATA\_LENGTH to the Det\_ReportRuntimeError() service of the DET

**[SWS\_CANIF\_00829]** d[CanIf](#page-12-1) shall pass the received (see [\[SWS\\_CANIF\\_00006\]](#page-101-1)) length value to the target upper layer module (see [\[SWS\\_CANIF\\_00135\]](#page-48-1)), if the Data

**[SWS\_CANIF\_00830]** d[CanIf](#page-12-1) shall pass the received (see [\[SWS\\_CANIF\\_00006\]](#page-101-1)) length value to the target upper layer module (see [\[SWS\\_CANIF\\_00135\]](#page-48-1)), if the Data Length Check is not configured (see [CanIfPrivateDataLengthCheck](#page-149-1) and [CanI-](#page-175-2)

Rationale: At transmission side the [L-SDU](#page-12-3) dispatcher has to find out the corresponding Tx confirmation callback service of the target upper layer module. At reception side each [L-SDU](#page-12-3) belongs to one single upper layer module as destination. This relation is

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

assigned statically at configuration time. The task of the [L-SDU](#page-12-3) dispatcher inside of [CanIf](#page-12-1) is to find out the customer for a received [L-SDU](#page-12-3) and to dispatch the indications towards the found upper layer. These transmit confirmation as well as receive indication notification services may exist several times with different names defined in the notified upper layer modules. Those notification services are statically configured,

The polling mode provides handling of transmit, receive and error events occurred in the CAN hardware without the usage of hardware interrupts. Thus the CanIf and the CanDrv provides notification services for detection and execution corresponding hardware events. In polling mode the behavior of these CanIf notification services does not change. By this way upper layer modules are abstracted from the strategy to detect hardware events. If different CanDrvs are in use, the calling frequency has to

These notification services are able to detect new events that occurred in the CAN hardware objects since its last execution. The CanIf's notification services for forwarding of detected events by the CanDrv are the same like for interrupt operation (see

The user has to consider, that the CanIf has to be able to perform notification services triggered by interrupt on interrupt level as well as to perform invoked notification services on task level. If any access to the CAN controller's mailbox is blocked, subse-

The Polling and Interrupt mode can be configured for each underlying CAN controller.

[CanIf](#page-12-1) needs a specific mapping to cover multiple [CanDrv](#page-12-5) to provide a common interface to upper layers. Thus, [CanIf](#page-12-1) must dispatch all actions up-down to the APIs of the corresponding [CanDrv](#page-12-5) and underlying [CAN Controller](#page-12-2)(s). For the way down-up [CanIf](#page-12-1) has to provide adequate callback notifications to differentiate between multiple

Each [CanDrv](#page-12-5) supports a certain number of underlying [CAN Controllers](#page-12-2) and a fixed number of [HTHs](#page-12-17)/[HRHs](#page-12-18). Each [CanDrv](#page-12-5) has an own numbering area, which starts always at zero for [CAN Controllers](#page-12-2) and [HTHs](#page-12-17). [CanIf](#page-12-1) has to derive the corresponding [CanDrv](#page-12-5) from the [L-SDU](#page-12-3) passed in the APIs. The parameters have to be translated

The support for multiple [CanDrvs](#page-12-5) can be enabled and disabled by the configuration

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

quent transmit buffering takes place (refer [section](#page-41-0) [7.11](#page-41-0) ["Transmit buffering"](#page-41-0)).

be harmonized during configuration setup and system integration.

depending on the layers that have to be served.

<span id="page-63-0"></span>**7.23 Polling mode**

[section](#page-99-0) [8.4](#page-99-0) ["Callback notifications"](#page-99-0)).

<span id="page-63-1"></span>**7.24 Multiple CAN Driver support**

accordingly: i.e. L-SDU => HTH/HRH, CanId, Data Length."

parameter [CanIfPublicMultipleDrvSupport](#page-154-1).

[CanDrvs](#page-12-5).

64 of 210

Can

«Peripheral» CanController A: CanController

Copy L-PDU in CAN Hardware A()

Copy L-PDU in CAN Hardware A()

<span id="page-64-0"></span>**7.24.1 Transmit requests by using multiple CAN Drivers**

[CanDrv](#page-12-5) in order to call the correct API service.

«mod... CanIf

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const Can\_PduType\*)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const Can\_PduType\*)

Can\_Write()

Can\_Write()

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

**Figure 7.10: Transmission request with multiple CAN Drivers - simplified**

— AUTOSAR CONFIDENTIAL —

[Hardware Unit](#page-12-22).

Upper layer initiates a *transmit request*. The PduId is used for tracing the requested [CAN Controller](#page-12-2) and then to serving the

Document ID 12: AUTOSAR\_SWS\_CANInterface

[Hardware Unit](#page-12-22).

alt CAN Controller A/B [CAN Controller A used]

[CAN Controller B used]

[CanIf\\_Transmit](#page-77-3) [\(PduId\\_1,](#page-77-3) [PduInfoPtr\\_1\)](#page-77-3)

65 of 210

<span id="page-64-1"></span>CanIf\_Transmit()

**Operations called Description**

CanIf\_Transmit()

Each [Transmit L-PDU](#page-13-5) enables [CanIf](#page-12-1) to derive the corresponding [CAN Con](#page-12-2)[troller](#page-12-2) and implicitly [CanDrv](#page-12-5) serving the affected [Hardware Unit](#page-12-22). Resolving of these dependencies is possible because of the construction of the *CAN Controller Handle*: it combines *CanDrv Handle* and the corresponding [CAN Controller](#page-12-2) in the

At configuration time a CAN Controller Handle will be mapped to each [CAN Con](#page-12-2)[troller](#page-12-2). The sequence diagram [Figure](#page-64-1) [7.10](#page-64-1) below demonstrates two transmit requests directed to different [CanDrvs](#page-12-5). [CanIf](#page-12-1) needs only to select the corresponding

Note: [Figure](#page-64-1) [7.10](#page-64-1) and the following table serve only as an example. Finally, it is up to

Can\_99\_Ext1: Can

the implementation to access the correct APIs of underlying [CanDrvs](#page-12-5).

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

CanIf User Can\_99\_Ext2:

AUTOSAR CP R19-11

«Peripheral» CanController B: CanController

Copy L-PDU in CAN Hardware B()

Copy L-PDU in CAN Hardware B()

The number of the [Hardware Unit](#page-12-22) is relevant for the dispatch as it is used as index for the array with pointer to functions. At first the number of the PDU channel group will be extracted from the PduId\_1. Each PDU channel group refers to a CAN channel and thus as well the *Hardware Unit Number* and the *CAN Controller*

The *Hardware Unit Number* points on an instance of [CanDrv](#page-12-5) and

therefore refers all API services configured for the used [Hardware Unit](#page-12-22)(s). One of these services is the requested

Request for transmission to the corresponding CAN\_Driver serving i.e. [CAN Controller](#page-12-2) #0 within the "A" Hardware Unit.

[Controller](#page-12-2) #0 within Hardware Unit "A" and the transmit

Upper layer initiates [Transmit Request](#page-13-0). The PduId leads to another [CAN Controller](#page-12-2) and then to another [Hardware](#page-12-22)

The number of the [Hardware Unit](#page-12-22) is relevant for the dispatch as it is used as index for the array with pointer to functions. At first the number of the PDU channel group will be extracted from the PduId\_2. Each PDU channel group refers to a CAN channel and

The *Hardware Unit Number* points on an instance of [CanDrv](#page-12-5) and

thus as well to the *Hardware Unit Number* and to the *CAN*

therefore refers all API services configured for the used [Hardware Unit](#page-12-22)(s). One of these services is the requested

Request for transmission to the corresponding CAN\_Driver serving i.e. [CAN Controller](#page-12-2) #1 within the "B" Hardware Unit.

[Controller](#page-12-2) #1 within Hardware Unit "B" and the transmit

*Number*.

Can\_Write (Hth, PduInfoPtr)

[CanIf\\_Transmit](#page-77-3) [\(PduId\\_2,](#page-77-3) [PduInfoPtr\\_2\)](#page-77-3)

Can\_Write (Hth, PduInfoPtr\_2)

66 of 210

transmit service.

Hardware request All [L-PDU](#page-12-4) data will be set in the Hardware of i.e. [CAN](#page-12-2)

request enabled.

*Controller Number*.

transmit service.

Hardware request All [L-PDU](#page-12-4) data will be set in the Hardware of i.e. [CAN](#page-12-2)

Even if multiple [CanDrvs](#page-12-5) are used in a single ECU Every notification callback service invoked by [CanDrvs](#page-12-5) at the [CanIf](#page-12-1) exists only once. This means, that [CanIf](#page-12-1) has to identify calling [CanDrv](#page-12-5) using the passed parameters. [CanIf](#page-12-1) identifies the calling

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

[CanDrv](#page-12-5) from the ControllerId within the Mailbox (Can\_HwType) structure.

request enabled.

<span id="page-65-0"></span>**7.24.2 Notification mechanism using multiple CAN Drivers**

[Unit](#page-12-22).

CanIf User «module»

<User\_RxIndication>(PduIdType, const PduInfoType\*)

<User\_RxIndication>()

<User\_RxIndication>()

**Operations called Description**

[CanIf\\_RxIndication](#page-101-3)

Validation check (SW Filtering, Data Length Check)

[\(Mailbox\\_1,](#page-101-3) [PduInfoPtr\\_1\)](#page-101-3)

67 of 210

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

[CanIf\\_RxIndication\(\)](#page-101-3). The pointer Mailbox\_1 identifies the [HRH](#page-12-18) and its corresponding CAN Controller, which contains

The Software Filtering checks, whether the [Received L-PDU](#page-13-1) will be processed on a local ECU. If not, the Received [L-SDU](#page-12-3) is not indicated to upper layers and further processing is suppressed. If the [L-PDU](#page-12-4) is found, the Data Length of the [Received L-PDU](#page-13-1) is compared with the expected, statically configured one for the

Document ID 12: AUTOSAR\_SWS\_CANInterface

The reception is indicated to [CanIf](#page-12-1) by calling of

the received [L-PDU](#page-12-4) specified by PduInfoPtr\_1.

CanIf\_RxIndication(const Can\_HwType\*,

Can\_99\_Ext2: Can

> Receive Interrupt()

> > Receive Interrupt()

Receive Interrupt()

Receive Interrupt()

AUTOSAR CP R19-11

«Peripheral» CanController

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter CanRxPduId\_1 specifies the ID of the received [L-SDU](#page-12-3). The second parameter is the reference on PduInfoType which provides access to the buffer containing the

triggers a *receive interrupt*. The *ISR* of [CanDrv](#page-12-5) B is invoked.

[CanIf\\_RxIndication\(\)](#page-101-3). The pointer Mailbox\_2 identifies the [HRH](#page-12-18) and its corresponding CAN Controller, which contains

The Software Filtering checks, whether the [Received L-PDU](#page-13-1) will be processed on a local ECU. If not, the Received [L-SDU](#page-12-3) is not indicated to upper layers and further processing is suppressed. If the [L-PDU](#page-12-4) is found, the Data Length of the [Received L-PDU](#page-13-1) is compared with the expected, statically configured one for the

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter CanRxPduId\_2 specifies the ID of the received [L-SDU](#page-12-3). The second parameter is the reference on PduInfoType which provides access to the buffer containing the

The reception is indicated to [CanIf](#page-12-1) by calling of

the received [L-PDU](#page-12-4) specified by PduInfoPtr\_2.

<User\_RxIndication> (CanRxPduId\_1, CanPduInfoPtr\_1)

[CanIf\\_RxIndication](#page-101-3)

Validation check (SW Filtering, Data Length Check)

<User\_RxIndication> (CanRxPduId\_2, CanPduInfoPtr\_2)

<span id="page-67-0"></span>**7.25 Partial Networking**

the *PDU channel modes*.c*()*

[PduPnFilterPdu](#page-167-1)).c*()*

68 of 210

[\(Mailbox\\_2,](#page-101-3) [PduInfoPtr\\_2\)](#page-101-3) [L-SDU](#page-12-3).

received [L-PDU](#page-12-4).

<span id="page-67-1"></span>**[SWS\_CANIF\_00747]** dIf *Partial Networking* (PN) is enabled (see [CanIfPublicPn-](#page-154-2)[Support](#page-154-2)), [CanIf](#page-12-1) shall support a PnTxFilter per [CAN Controller](#page-12-2) which overlays

<span id="page-67-2"></span>**[SWS\_CANIF\_00748]** dThe PnTxFilter of [\[SWS\\_CANIF\\_00747\]](#page-67-1) shall only have an effect and transition its modes (enabled/disabled) if more than zero [Tx L-PDUs](#page-13-5) per [CAN Controller](#page-12-2) are configured as CanIfTxPduPnFilterPdu (see [CanIfTx-](#page-167-1)

**[SWS\_CANIF\_00863]** dPnTxFilter shall be enabled during initialization (ref. to

**[SWS\_CANIF\_00749]** dIf [CanIf\\_SetControllerMode\(ControllerId, CAN\\_-](#page-74-2) [CS\\_SLEEP\)](#page-74-2) is called the PnTxFilter of the corresponding [CAN Controller](#page-12-2) shall

**[SWS\_CANIF\_00750]** dIf the PnTxFilter of a [CAN Controller](#page-12-2) is enabled, [CanIf](#page-12-1) shall block all Tx requests to that [CAN Controller](#page-12-2) (return E\_NOT\_OK when [CanIf\\_-](#page-77-3) [Transmit\(\)](#page-77-3) is called), except if the requested [Tx L-PDUs](#page-13-5) is one of the configured CanIfTxPduPnFilterPdus of that [CAN Controller](#page-12-2). These CanIfTxPduPnFil-

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

be enabled (ref. to [\[SWS\\_CANIF\\_00748\]](#page-67-2) and [\[SWS\\_CANIF\\_00747\]](#page-67-1)).c*()*

terPdus shall always be passed to the corresponding [CAN Driver](#page-12-5).c*()*

[L-SDU](#page-12-3).

[\[SWS\\_CANIF\\_00747\]](#page-67-1) and [\[SWS\\_CANIF\\_00748\]](#page-67-2)).c*()*

Receive Interrupt The [CAN Controller](#page-12-2) 2 signals a successful reception and

**[SWS\_CANIF\_00751]** dIf [CanIf\\_TxConfirmation\(\)](#page-100-2) is called, the corresponding PnTxFilter shall be disabled (ref. to [\[SWS\\_CANIF\\_00747\]](#page-67-1) and

**[SWS\_CANIF\_00896]** dIf [CanIf\\_RxIndication\(\)](#page-101-3) is called and PnTxFilter is enabled, the corresponding PnTxFilter shall be disabled (ref. to [\[SWS\\_CANIF\\_00747\]](#page-67-1)

**[SWS\_CANIF\_00752]** dIf the PnTxFilter of a [CAN Controller](#page-12-2) is disabled, [CanIf](#page-12-1) shall behave as requested via [CanIf\\_SetPduMode\(\)](#page-82-3) (see [\[SWS\\_CANIF\\_00008\]](#page-81-4)).c

**[SWS\_CANIF\_00878]** dIf [CanIf\\_SetPduMode\(ControllerId, CANIF\\_TX\\_OF-](#page-82-3)[FLINE\)](#page-82-3) is called and Partial Networking is enabled (ref. to [CanIfPublicPnSup](#page-154-2)[port](#page-154-2)) the PnTxFilter of the corresponding [CAN Controller](#page-12-2) shall be enabled (ref.

For performance reasons some [CAN Controllers](#page-12-2) allow to use a Flexible Data-Rate feature called [CAN FD](#page-12-23) (see [\[12,](#page-14-13) ISO 11898-1:2015]). Besides, the higher baud rate for the payload [CAN FD](#page-12-23) also supports an extended payload which allows the transmission of up to 64 bytes. If these features are available depends on the general [CAN FD](#page-12-23) support by the [CAN Controller](#page-12-2) and if the [CAN Controller](#page-12-2) is in [CAN FD](#page-12-23) mode

If an [L-SDU](#page-12-3) shall be sent as [CAN FD](#page-12-23) or conventional CAN 2.0 frame depends on the configured [CanIfTxPduCanIdType](#page-166-1). [CanIf](#page-12-1) indicates this to [CanDrv](#page-12-5) utilizing the second most significant bit of PduInfo->id (Can\_IdType) passed while calling

Note: If [CanDrv](#page-12-5) is not in [CAN FD](#page-12-23) mode (no CanControllerFdBaudrateConfig, the [L-PDU](#page-12-4) will be sent as conventional CAN 2.0 frame as long as the SduLength <=

Note: The arbitration phase of conventional CAN 2.0 frames and [CAN FD](#page-12-23) frames does not differ if the same [CanId](#page-12-19) is used. Therefore, even when using [CAN FD](#page-12-23) frames each

Which kind of frame was received by [CanDrv](#page-12-5) is also indicated utilizing the second most significant bit of the Can\_IdType passed with [CanIf\\_RxIndication\(\)](#page-101-3) (Mailbox->CanId). Based on this information [CanIf](#page-12-1) decides how to map to the configured

Note: If upper layers don't care if a message was received by conventional CAN 2.0 frame or [CAN FD](#page-12-23) frame, it is possible to use only one [CanIfRxPduCfg](#page-173-1) for both types (see [CanIfRxPduCanIdType](#page-174-1)). This might allow local optimization. However, from a

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

[L-SDU](#page-12-3) (CanIfRxPduCfg) as described in [\[SWS\\_CANIF\\_00877\]](#page-37-1).

to [\[SWS\\_CANIF\\_00748\]](#page-67-2) and [\[SWS\\_CANIF\\_00747\]](#page-67-1)).c*()*

(valid CanControllerFdBaudrateConfig).

[CanId](#page-12-19) must not be used more than once.

[\[SWS\\_CANIF\\_00748\]](#page-67-2)).c*()*

*()*

and [\[SWS\\_CANIF\\_00748\]](#page-67-2)).c*()*

<span id="page-68-0"></span>**7.26 CAN FD Support**

Can\_Write().

8 bytes.

69 of 210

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

90

Document ID 12: AUTOSAR\_SWS\_CANInterface

Runtime CANIF\_E\_TXPDU\_LENGTH\_- EXCEEDED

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

70 of 210

<span id="page-70-0"></span>**7.27.3 Transient Faults**

There are no transient faults.

<span id="page-70-1"></span>**7.27.4 Production Errors**

<span id="page-70-3"></span>**7.28 Error detection**

<span id="page-70-4"></span>**7.29 Error notification**

events) occurs. Any status has not to be reported.c*()*

above can be extended with incremented enumerations.c*()*

[\(\)](#page-73-3).c*()*

71 of 210

There are no production errors.

<span id="page-70-2"></span>**7.27.5 Extended Production Errors**

There are no extended production errors.

**[SWS\_CANIF\_00661]** dAll CanIf API services other than [CanIf\\_Init\(\)](#page-73-3) and [CanIf\\_GetVersionInfo\(\)](#page-83-4) shall not execute their normal operation and return E\_- NOT\_OK unless the [CanIf](#page-12-1) has been initialized with a preceding call of [CanIf\\_Init](#page-73-3)

**[SWS\_CANIF\_00223]** dFor all defined production errors it is only required to report the event, when an error or diagnostic relevant event (e.g. state changes, no L-PDU

**[SWS\_CANIF\_00119]** dAdditional errors that are detected because of specific implementation and/or specific hardware properties shall be added in the [CanIf](#page-12-1) specific implementation specification. For doing that, the classification and enumeration listed

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-71-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed.

Can\_GeneralTypes.h CanTrcv\_TrcvModeType

Can\_GeneralTypes.h Can\_ControllerStateType

Can\_GeneralTypes.h Can\_ErrorStateType Can\_GeneralTypes.h Can\_HwHandleType

Can\_GeneralTypes.h Can\_HwType Can\_GeneralTypes.h Can\_IdType

Can\_GeneralTypes.h Can\_PduType ComStack\_Types.h IcomConfigIdType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

EcuM EcuM.h EcuM\_WakeupSourceType

c*[\(SRS\\_BSW\\_00348,](#page-24-0) [SRS\\_BSW\\_00353,](#page-24-1) [SRS\\_BSW\\_00361\)](#page-24-2)*

Std\_Types.h Std\_ReturnType Std

ComStack\_Types.h PduLengthType

Std\_Types.h Std\_VersionInfoType

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

ComStack\_Types.h IcomSwitch\_ErrorType

Can\_GeneralTypes.h CanTrcv\_TrcvWakeupModeType Can\_GeneralTypes.h CanTrcv\_TrcvWakeupReasonType

*Module Header File Imported Type*

<span id="page-71-1"></span>**8.1 Imported types**

<span id="page-71-4"></span>**[SWS\_CANIF\_00142]** d

Can\_GeneralTypes

ComStack\_Types

<span id="page-71-2"></span>**8.2 Type definitions**

<span id="page-71-3"></span>**8.2.1 CanIf\_ConfigType**

**[SWS\_CANIF\_00144]** d

72 of 210

corresponding channel are disabled => no

CANIF\_00072). The receive path is disabled. This mode requires CanIfTxOfflineActive

corresponding channel are enabled => full

Document ID 12: AUTOSAR\_SWS\_CANInterface

disabled. The receive path is enabled.

communication mode

0x02 Transmit path of the corresponding channel is in offline active mode (see SWS\_

Support = TRUE.

operation mode

*Name* CanIf\_ConfigType

implementation specific *Type* –

*Comment* The contents of the initialization data structure are CAN interface

underlying CAN drivers. At initialization the CanIf gets a pointer to a structure of this type to get

specific *Description* This type defines a data structure for the post build parameters of the CAN interface for all

access to its configuration data, which is necessary for initialization.

**[SWS\_CANIF\_00523]** dThe initialization data structure for a specific CanIf\_Config-Type shall include the definition of [CanIf](#page-12-1) public parameters and the definition for each

Note: The definition of [CanIf](#page-12-1) public parameters and the definition for each [L-PDU](#page-12-4)[/](#page-12-3)

CANIF\_OFFLINE 0x00 = 0 Transmit and receive path of the

CANIF\_ONLINE 0x03 Transmit and receive path of the

(transmission and/or reception) of the channel can be controlled separately or together by upper

*Description* The PduMode of a channel defines its transmit or receive activity. Communication direction

— AUTOSAR CONFIDENTIAL —

CANIF\_TX\_OFFLINE 0x01 Transmit path of the corresponding channel is

*Kind* Structure

*Available via* CanIf.h

[L-SDU](#page-12-3) are specified in [chapter](#page-146-0) [10.](#page-146-0)

*Name* CanIf\_PduModeType

CANIF\_TX\_OFFLINE\_

ACTIVE

layers.

<span id="page-72-0"></span>**8.2.2 CanIf\_PduModeType**

*Kind* Enumeration

*Available via* CanIf.h

**[SWS\_CANIF\_00201]** d

<span id="page-72-1"></span>**8.2.3 CanIf\_NotifStatusType**

**[SWS\_CANIF\_00137]** d

*Range*

c*()*

73 of 210

[L-PDU](#page-12-4)/[L-SDU](#page-12-3).c*()*

*Elements*

c*()*

<span id="page-73-7"></span>– The requested Rx/Tx CAN L-PDU was

requested L-PDU.

CANIF\_NO\_NOTIFICATION 0x00 No transmit or receive event occurred for the

successfully transmitted or received.

*Name* CanIf\_NotifStatusType

CANIF\_TX\_RX\_ NOTIFICATION

*Description* Return value of CAN L-PDU notification status.

*Kind* Enumeration

*Available via* CanIf.h

<span id="page-73-1"></span>**8.3.1 CanIf\_Init**

<span id="page-73-4"></span>**[SWS\_CANIF\_00001]** d

*Service Name* CanIf\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

<span id="page-73-2"></span>**8.3.2 CanIf\_DeInit**

74 of 210

<span id="page-73-5"></span>**[SWS\_CANIF\_91002]** d

*[SRS\\_Can\\_01021,](#page-25-7) [SRS\\_Can\\_01022\)](#page-25-8)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void CanIf\_Init **(**

**)**

processing.

Note: The service [CanIf\\_Init\(\)](#page-73-3) is called only by the [EcuM](#page-12-10).

and data structures of the [CanIf](#page-12-1) including flags and buffers.c*()*

<span id="page-73-3"></span>const CanIf\_ConfigType**\*** ConfigPtr

*Parameters (in)* ConfigPtr Pointer to configuration parameter set, used e.g. for post build parameters

*Description* This service Initializes internal and external interfaces of the CAN Interface for the further

c*[\(SRS\\_BSW\\_00405,](#page-24-3) [SRS\\_BSW\\_00101,](#page-22-2) [SRS\\_BSW\\_00358,](#page-24-4) [SRS\\_BSW\\_00414,](#page-24-5)*

<span id="page-73-6"></span>**[SWS\_CANIF\_00085]** dThe service [CanIf\\_Init\(\)](#page-73-3) shall initialize the global variables

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

Note: All underlying CAN controllers and transceivers still remain not operational.

<span id="page-73-0"></span>**8.3 Function definitions**

*Range*

c*()*

*Service Name* CanIf\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

*Syntax* void CanIf\_DeInit **(**

*Description* De-initializes the CanIf module.

c*[\(SRS\\_Can\\_01168,](#page-26-6) [SRS\\_BSW\\_00336\)](#page-23-1)*

<span id="page-74-0"></span>**8.3.3 CanIf\_SetControllerMode**

*Service Name* CanIf\_SetControllerMode

**)**

*Reentrancy* Reentrant (Not for the same controller)

mode.

*Syntax* Std\_ReturnType CanIf\_SetControllerMode **(** uint8 ControllerId,

<span id="page-74-1"></span>**[SWS\_CANIF\_00003]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

c*[\(SRS\\_Can\\_01027\)](#page-25-9)*

75 of 210

*Parameters (in)*

*Sync/Async* Asynchronous

Note: General behavior and constraints on de-initialization functions are specified by *[SWS\_BSW\_00152]*, *[SWS\_BSW\_00072]*, *[SWS\_BSW\_00232]*, *[SWS\_BSW\_00233]*.

Caveat: Caller of the [CanIf\\_DeInit\(\)](#page-74-3) function has to be sure there are no on-going

<span id="page-74-2"></span>Can\_ControllerStateType ControllerMode

ControllerMode Requested mode transition

*Description* This service calls the corresponding CAN Driver service for changing of the CAN controller

— AUTOSAR CONFIDENTIAL —

*Return value* Std\_ReturnType E\_OK: Controller mode request has been accepted

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller, which is requested for mode transition.

E\_NOT\_OK: Controller mode request has not been accepted

Document ID 12: AUTOSAR\_SWS\_CANInterface

transmissions/receptions, nor any pending transmission confirmations.

<span id="page-74-3"></span>void **)**

Note: The service [CanIf\\_SetControllerMode\(\)](#page-74-2) initiates a transition to the requested CAN controller mode ControllerMode of the CAN controller which is as-

**[SWS\_CANIF\_00308]** dThe service [CanIf\\_SetControllerMode\(\)](#page-74-2) shall call Can\_SetControllerMode(Controller, Transition) for the requested CAN

<span id="page-75-1"></span>**[SWS\_CANIF\_00311]** dIf parameter ControllerId of [CanIf\\_SetController-](#page-74-2)[Mode\(\)](#page-74-2) has an invalid value, the CanIf shall report development error code CANIF\_- E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET module,

<span id="page-75-3"></span>**[SWS\_CANIF\_00774]** dIf parameter ControllerMode of [CanIf\\_SetController-](#page-74-2)[Mode\(\)](#page-74-2) has an invalid value (not CAN\_CS\_STARTED, CAN\_CS\_SLEEP or CAN\_CS\_- STOPPED), the CanIfshall report development error code CANIF\_E\_PARAM\_CTRLMODE to the Det\_ReportError service of the DET module, when [CanIf\\_SetCon-](#page-74-2)

Note: The ID of the CAN controller is published inside the configuration description of

<span id="page-75-5"></span>Can\_ControllerStateType**\*** ControllerModePtr

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Return value* Std\_ReturnType E\_OK: Controller mode request has been accepted.

*Parameters (out)* ControllerModePtr Pointer to a memory location, where the current mode of the CAN

*Description* This service calls the corresponding CAN Driver service for obtaining the current status of the

— AUTOSAR CONFIDENTIAL —

controller will be stored.

controller, which is requested for current operation mode.

E\_NOT\_OK: Controller mode request has not been accepted.

Document ID 12: AUTOSAR\_SWS\_CANInterface

when [CanIf\\_SetControllerMode\(\)](#page-74-2) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

signed by parameter ControllerId.

[trollerMode\(\)](#page-74-2) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-75-0"></span>**8.3.4 CanIf\_GetControllerMode**

*Service Name* CanIf\_GetControllerMode

**)**

*Syntax* Std\_ReturnType CanIf\_GetControllerMode **(** uint8 ControllerId,

CAN controller.

<span id="page-75-4"></span>**[SWS\_CANIF\_00229]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* CanIf.h

<span id="page-75-2"></span>c*[\(SRS\\_Can\\_01028\)](#page-25-10)*

76 of 210

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

controller.c*()*

the CanIf.

**[SWS\_CANIF\_00313]** dIf parameter ControllerId of [CanIf\\_GetController-](#page-75-5)[Mode\(\)](#page-75-5) has an invalid, the CanIf shall report development error code CANIF\_- E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when

<span id="page-76-1"></span>**[SWS\_CANIF\_00656]** dIf parameter ControllerModePtr of [CanIf\\_GetCon](#page-75-5)[trollerMode\(\)](#page-75-5) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET, when

Note: The ID of the CAN controller module is published inside the configuration de-

[CanIf\\_GetControllerMode\(\)](#page-75-5) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

[CanIf\\_GetControllerMode\(\)](#page-75-5) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

*Syntax* Std\_ReturnType CanIf\_GetControllerErrorState **(** uint8 ControllerId,

<span id="page-76-5"></span>Can\_ErrorStateType**\*** ErrorStatePtr

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Return value* Std\_ReturnType E\_OK: Error state request has been accepted.

*Parameters (out)* ErrorStatePtr Pointer to a memory location, where the error state of the CAN

*Description* This service calls the corresponding CAN Driver service for obtaining the error state of the CAN

<span id="page-76-2"></span>**[SWS\_CANIF\_00898]** dIf parameter ControllerId of [CanIf\\_GetCon](#page-76-5)[trollerErrorState\(\)](#page-76-5) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerErrorState\(\)](#page-76-5) is called.c

**[SWS\_CANIF\_00899]** dIf parameter ErrorStatePtr of [CanIf\\_GetCon](#page-76-5)[trollerErrorState\(\)](#page-76-5) is a null pointer, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerErrorState\(\)](#page-76-5) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

— AUTOSAR CONFIDENTIAL —

controller will be stored.

controller, which is requested for ErrorState.

E\_NOT\_OK: Error state request has not been accepted.

Document ID 12: AUTOSAR\_SWS\_CANInterface

scription of the CanIf.

<span id="page-76-4"></span>**[SWS\_CANIF\_91001]** d

*Service ID [hex]* 0x4b

*Parameters (inout)* None

*Available via* CanIf.h

c*[\(SRS\\_Can\\_01169\)](#page-26-7)*

<span id="page-76-3"></span>*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

77 of 210

*Sync/Async* Synchronous

<span id="page-76-0"></span>**8.3.5 CanIf\_GetControllerErrorState**

*Service Name* CanIf\_GetControllerErrorState

**)**

*Reentrancy* Non Reentrant for the same ControllerId

controller.

<span id="page-77-0"></span>**8.3.6 CanIf\_Transmit**

<span id="page-77-1"></span>**[SWS\_CANIF\_00005]** d

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

c*[\(SRS\\_Can\\_01008\)](#page-25-11)*

<span id="page-77-5"></span>PduId.

active.c*()*

c*()*

78 of 210

structure where:

[TxConfirmation\(\)](#page-100-2) call

reduced according to [\[SWS\\_CANIF\\_00894\]](#page-78-2)

• id is set to the CAN ID associated with the TxPduId

<span id="page-77-2"></span>dle and Data Length (see [\[1,](#page-14-2) Specification of CAN Driver]).

• sdu is set to the pointer provided as PduInfoPtr->SduDataPtr

*Sync/Async* Synchronous

*Service Name* CanIf\_Transmit

*Syntax* Std\_ReturnType CanIf\_Transmit **(**

**)**

*Description* Requests transmission of a PDU.

<span id="page-77-3"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

const PduInfoType**\*** PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

Note: The corresponding [CAN Controller](#page-12-2) and [HTH](#page-12-17) have to be resolved by the Tx-

**[SWS\_CANIF\_00317]** dThe service [CanIf\\_Transmit\(\)](#page-77-3) shall not accept a transmit request, if the controller mode referenced by ControllerId is different to CAN\_CS\_- STARTED and the channel mode at least for the transmit path is not online or offline

<span id="page-77-4"></span>**[SWS\_CANIF\_00318]** d[CanIf\\_Transmit\(\)](#page-77-3) shall call Can\_Write() with the hardware transmit handle corresponding to the provided TxPduId and a Can\_PduType

• swPduHandle is set to the CanTxPduId used in the corresponding [CanIf\\_-](#page-100-2)

• length is set to the value provided as PduInfoPtr->SduLength, possibly

Note: PduInfoPtr is a pointer to a [L-SDU](#page-12-3) user memory, *CAN Identifier*, [L-SDU](#page-12-3) han-

**[SWS\_CANIF\_00243]** d[CanIf](#page-12-1) shall set the two most significant bits ('IDentifier Extension flag' (see [\[12,](#page-14-13) ISO 11898-1:2015]) and 'CAN FD flag') of the *CanId* ( PduInfoPtr->id) before [CanIf](#page-12-1) passes the predefined *CanId* to [CanDrv](#page-12-5) at call

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

of Can\_Write() (see [\[1,](#page-14-2) Specification of CAN Driver], definition of Can\_IdType [SWS\_Can\_00416]). The *CanId* format type of each [CAN L-PDU](#page-12-4) can be configured by [CanIfTxPduCanIdType](#page-166-1), refer to [CanIfTxPduCanIdType](#page-166-1).c*[\(SRS\\_Can\\_01141\)](#page-26-2)*

**[SWS\_CANIF\_00882]** d[CanIf\\_Transmit\(\)](#page-77-3) shall accept a NULL pointer as PduInfoPtr->SduDataPtr, if the PDU is configured for triggered transmission: CanIfTx-

**[SWS\_CANIF\_00162]** dIf the call of Can\_Write() returns E\_OK the transmit request

Note: If the call of Can\_Write() returns E\_NOT\_OK, then the transmit request service [CanIf\\_Transmit\(\)](#page-77-3) shall return E\_NOT\_OK. If the transmit request service [CanIf\\_-](#page-77-3) [Transmit\(\)](#page-77-3) returns E\_NOT\_OK, then the upper layer module is responsible to repeat

**[SWS\_CANIF\_00319]** dIf parameter TxPduId of [CanIf\\_Transmit\(\)](#page-77-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_TXPDUID to the Det\_ReportError service of the DET, when [CanIf\\_Transmit\(\)](#page-77-3) is called.c

**[SWS\_CANIF\_00320]** dIf parameter PduInfoPtr of [CanIf\\_Transmit\(\)](#page-77-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when [CanIf\\_Transmit\(\)](#page-77-3) is

<span id="page-78-3"></span>**[SWS\_CANIF\_00893]** dWhen [CanIf\\_Transmit\(\)](#page-77-3) is called with PduInfoPtr->Sd-

[CanIf](#page-12-1) shall report runtime error code CANIF\_E\_DATA\_LENGTH\_MISMATCH to the

Note: Besides static configured transmissions there are dynamic transmissions, too. Therefore, the valid data length is always passed by PduInfoPtr->SduLength. Furthermore, even the frame type might change via [CanIf\\_SetDynamicTxId\(\)](#page-84-5). [\[SWS\\_CANIF\\_00893\]](#page-78-3) ensures that not matching transmit requests can be detected

**[SWS\_CANIF\_00894]** dWhen [CanIf\\_Transmit\(\)](#page-77-3) is called with PduInfoPtr->SduLength exceeding the maximum length of the PDU referenced by TxPduId and CanIfTxPduTruncation is enabled, [CanIf](#page-12-1) shall transmit as much data as possible

**[SWS\_CANIF\_00900]** dWhen [CanIf\\_Transmit\(\)](#page-77-3) is called with PduInfoPtr->SduLength exceeding the maximum length of the PDU referenced by TxPduId and CanIfTxPduTruncation is disabled, [CanIf](#page-12-1) shall report the runtime error CANIF\_-

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

E\_TXPDU\_LENGTH\_EXCEEDED and return E\_NOT\_OK without further actions.c*()*

uLength exceeding the maximum length of the PDU referenced by TxPduId:

• SduLength > 8 if the Can\_IdType indicates a classic CAN frame

• SduLength > 64 if the Can\_IdType indicates a CAN FD frame

Det\_ReportRuntimeError() service of the *DET*.c*()*

PduTriggerTransmit = TRUE.c*()*

<span id="page-78-0"></span>the transmit request.

<span id="page-78-1"></span>*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-78-2"></span>via DET.

79 of 210

and discard the rest.c*()*

called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

service [CanIf\\_Transmit\(\)](#page-77-3) shall return E\_OK.c*()*

Note: During the call of [CanIf\\_Transmit\(\)](#page-77-3) the buffer of PduInfoPtr is controlled by [CanIf](#page-12-1) and this buffer should not be accessed for read/write from another call con-

*Parameters (in)* CanIfRxSduId Receive L-SDU handle specifying the corresponding CAN L-SDU

*Parameters (out)* CanIfRxInfoPtr Contains the length (SduLength) of the received PDU, a pointer

*Description* This service provides the Data Length and the received data of the requested CanIfRxSduId to

**[SWS\_CANIF\_00324]** dThe function [CanIf\\_ReadRxPduData\(\)](#page-79-4) shall not accept a request and return E\_NOT\_OK, if the corresponding controller mode refrenced by ControllerId is different to CAN\_CS\_STARTED and the channel mode is in the receive

<span id="page-79-1"></span>**[SWS\_CANIF\_00325]** dIf parameter CanIfRxSduId of [CanIf\\_ReadRxPduData\(\)](#page-79-4) has an invalid value, e.g. not configured to be stored within [CanIf](#page-12-1) via [CanIfRxP](#page-176-0)[duReadData](#page-176-0), [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_RX-PDUID to the Det\_ReportError service of the DET, when [CanIf\\_ReadRxPdu-](#page-79-4)

<span id="page-79-2"></span>**[SWS\_CANIF\_00326]** dIf parameter CanIfRxInfoPtr of [CanIf\\_ReadRxPduData](#page-79-4) [\(\)](#page-79-4) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_- PARAM\_POINTER to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00329]** d[CanIf\\_ReadRxPduData\(\)](#page-79-4) shall not be used for CanIfRxS-

— AUTOSAR CONFIDENTIAL —

duId, which are defined to receive multiple CAN-Ids (range reception).c*()*

*Return value* Std\_ReturnType E\_OK: Request for L-SDU data has been accepted

related to this PDU.

ID and implicitly the CAN Driver instance as well as the

to a buffer (SduDataPtr) containing the PDU, and the MetaData

Document ID 12: AUTOSAR\_SWS\_CANInterface

corresponding CAN controller device.

E\_NOT\_OK: No valid data has been received

text. After return of this call the ownership changes to the upper layer.

<span id="page-79-4"></span>PduIdType CanIfRxSduId, PduInfoType**\*** CanIfRxInfoPtr

<span id="page-79-0"></span>**8.3.7 CanIf\_ReadRxPduData**

*Service Name* CanIf\_ReadRxPduData

**)**

*Syntax* Std\_ReturnType CanIf\_ReadRxPduData **(**

the calling upper layer.

[CanIf\\_ReadRxPduData\(\)](#page-79-4) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-79-3"></span>**[SWS\_CANIF\_00194]** d

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* CanIf.h

path online.c*()*

80 of 210

c*[\(SRS\\_Can\\_01125,](#page-25-12) [SRS\\_Can\\_01129\)](#page-25-13)*

[Data\(\)](#page-79-4) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

Note: During the call of [CanIf\\_ReadRxPduData\(\)](#page-79-4) the buffer of CanIfRxInfoPtr is controlled by [CanIf](#page-12-1) and this buffer should not be accessed for read/write from another

**[SWS\_CANIF\_00330]** dConfiguration of [CanIf\\_ReadRxPduData\(\)](#page-79-4): This API can be enabled or disabled at pre-compile time configuration by the configuration parameter

*Parameters (in)* CanIfTxSduId L-SDU handle to be transmitted. This handle specifies the

*Return value* [CanIf\\_NotifStatusType](#page-73-7) Current confirmation status of the corresponding CAN Tx L-PDU. *Description* This service returns the confirmation status (confirmation occurred or not) of a specific static or dynamic CAN Tx L-PDU, requested by the CanIfTxSduId.

Note: This function notifies the upper layer about any transmit confirmation event to

**[SWS\_CANIF\_00393]** dIf configuration parameters [CanIfPublicReadTxPduNoti](#page-155-0)[fyStatusApi](#page-155-0) and [CanIfTxPduReadNotifyStatus](#page-167-0) for the transmitted [L-SDU](#page-12-3) are set to TRUE, and if [CanIf\\_ReadTxNotifStatus\(\)](#page-80-3) is called, the [CanIf](#page-12-1) shall reset

<span id="page-80-1"></span>**[SWS\_CANIF\_00331]** dIf parameter CanIfTxSduId of [CanIf\\_ReadTxNotifSta](#page-80-3)[tus\(\)](#page-80-3) is out of range or if no status information was configured for this CAN Tx [L-SDU](#page-12-3), [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_TXPDUID to the Det\_ReportError service of the DET when [CanIf\\_ReadTxNotifStatus](#page-80-3)

**[SWS\_CANIF\_00335]** dConfiguration of CanIf\_ReadTxNotifyStatus(): This API can be enabled or disabled at pre-compile time configuration globally by the parameter

— AUTOSAR CONFIDENTIAL —

corresponding CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller device.

Document ID 12: AUTOSAR\_SWS\_CANInterface

call context. After return of this call the ownership changes to the upper layer.

*Syntax* CanIf\_NotifStatusType CanIf\_ReadTxNotifStatus **(** PduIdType CanIfTxSduId

[CanIfPublicReadRxPduDataApi](#page-154-0).c*()*

*Service Name* CanIf\_ReadTxNotifStatus

<span id="page-80-3"></span>**)**

<span id="page-80-0"></span>**8.3.8 CanIf\_ReadTxNotifStatus**

<span id="page-80-2"></span>**[SWS\_CANIF\_00202]** d

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

<span id="page-80-4"></span>the corresponding requested [L-SDU](#page-12-3).

[\(\)](#page-80-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

81 of 210

the notification status for the transmitted [L-SDU](#page-12-3).c*()*

[CanIfPublicReadTxPduNotifyStatusApi](#page-155-0).c*()*

c*[\(SRS\\_Can\\_01130\)](#page-25-14)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-81-0"></span>**8.3.9 CanIf\_ReadRxNotifStatus**

*Service Name* CanIf\_ReadRxNotifStatus

<span id="page-81-5"></span>**)**

*Syntax* CanIf\_NotifStatusType CanIf\_ReadRxNotifStatus **(** PduIdType CanIfRxSduId

L-PDU, requested by the CanIfRxSduId.

*Parameters (in)* CanIfRxSduId Receive L-SDU handle specifying the corresponding CAN L-SDU

*Return value* [CanIf\\_NotifStatusType](#page-73-7) Current indication status of the corresponding CAN Rx L-PDU. *Description* This service returns the indication status (indication occurred or not) of a specific CAN Rx

Note: This function notifies the upper layer about any receive indication event to the

<span id="page-81-6"></span>**[SWS\_CANIF\_00394]** dIf configuration parameters [CanIfPublicReadRxPduNoti](#page-155-1)[fyStatusApi](#page-155-1) and [CanIfRxPduReadNotifyStatus](#page-176-1) are set to TRUE, and if [CanIf\\_ReadRxNotifStatus\(\)](#page-81-5) is called, then [CanIf](#page-12-1) shall reset the notification sta-

<span id="page-81-2"></span>**[SWS\_CANIF\_00336]** dIf parameter CanIfRxSduId of [CanIf\\_ReadRxNotifSta](#page-81-5)[tus\(\)](#page-81-5) is out of range or if status for CanRxPduId was requested whereas [CanIfRx-](#page-176-0)[PduReadData](#page-176-0) is disabled or if no status information was configured for this CAN Rx [L-SDU](#page-12-3), [CanIf](#page-12-1) shall report development error code CANIF\_E\_INVALID\_RXPDUID to the Det\_ReportError service of the DET, when [CanIf\\_ReadRxNotifStatus](#page-81-5)

Note: The function [CanIf\\_ReadRxNotifStatus\(\)](#page-81-5) must not be used for CanI-

**[SWS\_CANIF\_00340]** dConfiguration of [CanIf\\_ReadRxNotifStatus\(\)](#page-81-5): This API can be enabled or disabled at pre-compile time configuration globally by the parameter

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

fRxSduIds, which are defined to receive multiple CAN-Ids (range reception).

ID and implicitly the CAN Driver instance as well as the

corresponding CAN controller device.

<span id="page-81-3"></span>**[SWS\_CANIF\_00230]** d

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

c*[\(SRS\\_Can\\_01130,](#page-25-14) [SRS\\_Can\\_01131\)](#page-25-15)*

corresponding requested [L-SDU](#page-12-3).

tus for the received [L-SDU](#page-12-3).c*()*

[\(\)](#page-81-5) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-81-1"></span>**8.3.10 CanIf\_SetPduMode**

<span id="page-81-4"></span>**[SWS\_CANIF\_00008]** d

82 of 210

[CanIfPublicReadRxPduNotifyStatusApi](#page-155-1).c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanIf\_SetPduMode

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

is not in state CAN\_CS\_STARTED.c*()*

*Service Name* CanIf\_GetPduMode

**)**

*Syntax* Std\_ReturnType CanIf\_GetPduMode **(**

<span id="page-82-4"></span>uint8 ControllerId,

CanIf\_PduModeType**\*** PduModePtr

<span id="page-82-0"></span>**8.3.11 CanIf\_GetPduMode**

**[SWS\_CANIF\_00009]** d

83 of 210

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**)**

*Syntax* Std\_ReturnType CanIf\_SetPduMode **(**

<span id="page-82-3"></span>uint8 ControllerId,

CanIf\_PduModeType PduModeRequest

ControllerId All PDUs of the own ECU connected to the corresponding CanIf

addressed.

PduModeRequest Requested PDU mode change

*Return value* Std\_ReturnType E\_OK: Request for mode transition has been accepted.

*Description* This service sets the requested mode at the L-PDUs of a predefined logical PDU channel.

Note: The channel parameter denoting the predefined logical PDU channel can be

**[SWS\_CANIF\_00341]** dIf [CanIf\\_SetPduMode\(\)](#page-82-3) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROL-LERID to the Det\_ReportError service of the DET module.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-82-2"></span>**[SWS\_CANIF\_00860]** dIf [CanIf\\_SetPduMode\(\)](#page-82-3) is called with invalid PduModeRequest, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_PDU\_MODE

<span id="page-82-5"></span>**[SWS\_CANIF\_00874]** dThe service [CanIf\\_SetPduMode\(\)](#page-82-3) shall not accept any request and shall return E\_NOT\_OK, if the controller mode referenced by ControllerId

5

— AUTOSAR CONFIDENTIAL —

to the Det\_ReportError service of the *DET* module.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-82-1"></span>derived from parameter ControllerId of function [CanIf\\_SetPduMode\(\)](#page-82-3).

ControllerId, which is assigned to a physical CAN controller are

E\_NOT\_OK: Request for mode transition has not been accepted.

Document ID 12: AUTOSAR\_SWS\_CANInterface

ControllerId, which is assigned to a physical CAN controller are

E\_NOT\_OK: PDU mode request has not been accepted

4

*Parameters (in)* ControllerId All PDUs of the own ECU connected to the corresponding CanIf

*Parameters (out)* PduModePtr Pointer to a memory location, where the current mode of the

<span id="page-83-1"></span>**[SWS\_CANIF\_00346]** dIf [CanIf\\_GetPduMode\(\)](#page-82-4) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROL-LERID to the Det\_ReportError service of the DET module.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-83-2"></span>**[SWS\_CANIF\_00657]** dIf [CanIf\\_GetPduMode\(\)](#page-82-4) is called with invalid PduModePtr, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_-

*Return value* Std\_ReturnType E\_OK: PDU mode request has been accepted

*Description* This service reports the current mode of a requested PDU channel.

ReportError service of the DET module.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-83-4"></span>Std\_VersionInfoType**\*** VersionInfo

*Description* This service returns the version information of the called CAN Interface module.

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

addressed.

logical PDU channel will be stored.

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Available via* CanIf.h

<span id="page-83-0"></span>**8.3.12 CanIf\_GetVersionInfo**

*Service Name* CanIf\_GetVersionInfo

*Syntax* void CanIf\_GetVersionInfo **(**

**)**

c*[\(SRS\\_BSW\\_00407,](#page-24-6) [SRS\\_BSW\\_00411\)](#page-24-7)*

<span id="page-83-3"></span>**[SWS\_CANIF\_00158]** d

*Service ID [hex]* 0x0b

*Return value* None

*Available via* CanIf.h

84 of 210

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c*()*

*Sync/Async* Synchronous

*Reentrancy* Reentrant (Not for the same channel)

<span id="page-84-0"></span>**8.3.13 CanIf\_SetDynamicTxId**

*Service Name* CanIf\_SetDynamicTxId

*Syntax* void CanIf\_SetDynamicTxId **(**

**)**

<span id="page-84-5"></span>PduIdType CanIfTxSduId, Can\_IdType CanId

[CanIf\\_SetDynamicTxId\(\)](#page-84-5) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

[CanIf\\_Transmit\(\)](#page-77-3), if the same [L-SDU](#page-12-3) ID is handled.c*()*

CanIfTxSduId L-SDU handle to be transmitted. This handle specifies the

CanId Standard/Extended CAN ID of CAN L-SDU that shall be

*Description* This service reconfigures the corresponding CAN identifier of the requested CAN L-PDU.

<span id="page-84-3"></span>**[SWS\_CANIF\_00352]** dIf parameter CanIfTxSduId of [CanIf\\_SetDynamicTxId](#page-84-5) [\(\)](#page-84-5) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_IN-VALID\_TXPDUID to the Det\_ReportError service of the DET module, when

<span id="page-84-4"></span>**[SWS\_CANIF\_00353]** dIf parameter CanId of [CanIf\\_SetDynamicTxId\(\)](#page-84-5) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CANID to the Det\_ReportError service of the DET module, when [CanIf\\_SetDynamic-](#page-84-5)

**[SWS\_CANIF\_00355]** dIf [CanIf](#page-12-1) was not initialized before calling [CanIf\\_SetDynam](#page-84-5)[icTxId\(\)](#page-84-5), then the function [CanIf\\_SetDynamicTxId\(\)](#page-84-5) shall not execute a recon-

**[SWS\_CANIF\_00356]** d[CanIf\\_SetDynamicTxId\(\)](#page-84-5) shall not be interrupted by

**[SWS\_CANIF\_00357]** dConfiguration of [CanIf\\_SetDynamicTxId\(\)](#page-84-5): This function shall be pre compile time configurable On/Off by the configuration parameter [CanIf-](#page-155-2)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

corresponding CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller device.

transmitted as FD or conventional CAN frame.

<span id="page-84-6"></span>**[SWS\_CANIF\_00189]** d

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

[TxId\(\)](#page-84-5) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

[PublicSetDynamicTxIdApi](#page-155-2).c*()*

<span id="page-84-1"></span>**8.3.14 CanIf\_SetTrcvMode**

<span id="page-84-2"></span>**[SWS\_CANIF\_00287]** d

85 of 210

figuration of Tx CanId.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanIf\_SetTrcvMode

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

CAN Transceiver Driver module.c*()*

[\(\)](#page-85-0) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-85-1"></span>(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver])

NORMAL (see [\[2\]](#page-14-3)). But this is not checked by the CanIf.

STANDBY (see [\[2\]](#page-14-3)). But this is not checked by the CanIf.

*Parameters (in)*

c*()*

86 of 210

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

**)**

*Syntax* Std\_ReturnType CanIf\_SetTrcvMode **(**

<span id="page-85-0"></span>uint8 TransceiverId,

CanTrcv\_TrcvModeType TransceiverMode

TransceiverMode Requested mode transition

*Return value* Std\_ReturnType E\_OK: Transceiver mode request has been accepted.

corresponding CAN Transceiver Driver service.

Note: The parameters of the service CanTrcv\_SetOpMode() are of type:

• OpMode: CanTrcv\_TrcvModeType(desired operation mode)

*Description* This service changes the operation mode of the tansceiver TransceiverId, via calling the

Note: For more details, please refer to the [\[2,](#page-14-3) Specification of CAN Transceiver Driver].

**[SWS\_CANIF\_00358]** dThe function [CanIf\\_SetTrcvMode\(\)](#page-85-0) shall call the function CanTrcv\_SetOpMode(Transceiver, OpMode) on the corresponding requested

• Transceiver: uint8 (Transceiver to which function call has to be applied)

**[SWS\_CANIF\_00538]** dIf parameter TransceiverId of [CanIf\\_SetTrcvMode\(\)](#page-85-0) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_- TRCV to the Det\_ReportError service of the DET, when [CanIf\\_SetTrcvMode](#page-85-0)

Note: The mode of a transceiver can only be changed to CANTRCV\_TRCVMODE\_- STANDBY, when the former mode of the transceiver has been CANTRCV\_TRCVMODE\_-

Note: The mode of a transceiver can only be changed to CANTRCV\_TRCVMODE\_- SLEEP, when the former mode of the transceiver has been CANTRCV\_TRCVMODE\_-

<span id="page-85-2"></span>**[SWS\_CANIF\_00648]** dIf parameter TransceiverMode of [CanIf\\_SetTrcvMode\(\)](#page-85-0) has an invalid value (not CANTRCV\_TRCVMODE\_STANDBY, CANTRCV\_TRCVMODE\_- SLEEP or CANTRCV\_TRCVMODE\_NORMAL), the CanIf shall report development error

— AUTOSAR CONFIDENTIAL —

TransceiverId Abstracted CanIf TransceiverId, which is assigned to a CAN

transceiver, which is requested for mode transition

E\_NOT\_OK: Transceiver mode request has not been accepted.

Document ID 12: AUTOSAR\_SWS\_CANInterface

code CANIF\_E\_PARAM\_TRCVMODE to the Det\_ReportError service of the DET

Note: The function [CanIf\\_SetTrcvMode\(\)](#page-85-0) should be applicable to all CAN transceivers with all values of TransceiverMode independent, if the transceiver hardware supports these modes or not. This is to ease up the view of the CanIf to the

**[SWS\_CANIF\_00362]** dConfiguration of [CanIf\\_SetTrcvMode\(\)](#page-85-0): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-196-1) and [CanIfTrcvDrvCfg](#page-195-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class the API shall

CanTrcv\_TrcvModeType**\*** TransceiverModePtr

*Parameters (in)* TransceiverId Abstracted CanIf TransceiverId, which is assigned to a CAN

*Parameters (out)* TransceiverModePtr Requested mode of requested network the Transceiver is

*Description* This function invokes CanTrcv\_GetOpMode and updates the parameter TransceiverModePtr

Note: For more details, please refer to the [\[2,](#page-14-3) Specification of CAN Transceiver Driver].

**[SWS\_CANIF\_00363]** dThe function [CanIf\\_GetTrcvMode\(\)](#page-86-1) shall call the function CanTrcv\_GetOpMode(Transceiver, OpMode) on the corresponding requested

*Return value* Std\_ReturnType E\_OK: Transceiver mode request has been accepted.

with the value OpMode provided by CanTrcv.

Note: The parameters of the function CanTrcv\_GetOpMode are of type:

• OpMode: CanTrcv\_TrcvModeType (desired operation mode)

• Transceiver: uint8 (Transceiver to which API call has to be applied)

— AUTOSAR CONFIDENTIAL —

connected to.

transceiver, which is requested for current operation mode.

E\_NOT\_OK: Transceiver mode request has not been accepted.

Document ID 12: AUTOSAR\_SWS\_CANInterface

module, when [CanIf\\_SetTrcvMode\(\)](#page-85-0) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

assigned physical CAN channel.

return with E\_NOT\_OK.c*()*

**[SWS\_CANIF\_00288]** d

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Available via* CanIf.h

CAN Transceiver Driver module.c*()*

c*()*

87 of 210

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-86-0"></span>**8.3.15 CanIf\_GetTrcvMode**

*Service Name* CanIf\_GetTrcvMode

**)**

*Syntax* Std\_ReturnType CanIf\_GetTrcvMode **(**

<span id="page-86-1"></span>uint8 TransceiverId,

<span id="page-87-1"></span>(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver])

[CanIf\\_GetTrcvMode\(\)](#page-86-1) was called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

*Syntax* Std\_ReturnType CanIf\_GetTrcvWakeupReason **(** uint8 TransceiverId,

[cvMode\(\)](#page-86-1) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-87-0"></span>**8.3.16 CanIf\_GetTrcvWakeupReason**

*Service Name* CanIf\_GetTrcvWakeupReason

**)**

return with E\_NOT\_OK.c*()*

**[SWS\_CANIF\_00289]** d

*Service ID [hex]* 0x0f

*Parameters (inout)* None

*Available via* CanIf.h

Specification of CAN Transceiver Driver].

c*()*

88 of 210

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[SWS\_CANIF\_00364]** dIf parameter TransceiverId of [CanIf\\_GetTrcvMode\(\)](#page-86-1) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_- TRCV to the Det\_ReportError service of the DET module, when [CanIf\\_GetTr-](#page-86-1)

<span id="page-87-2"></span>**[SWS\_CANIF\_00650]** dIf parameter TransceiverModePtr of [CanIf\\_GetTrcv-](#page-86-1)[Mode\(\)](#page-86-1) has an invalid value, the CanIf shall report development error code CANIF\_- E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00367]** dConfiguration of [CanIf\\_GetTrcvMode\(\)](#page-86-1): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-196-1) and [CanIfTrcvDrvCfg](#page-195-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class the API shall

<span id="page-87-3"></span>CanTrcv\_TrcvWakeupReasonType**\*** TrcvWuReasonPtr

*Parameters (in)* TransceiverId Abstracted CanIf TransceiverId, which is assigned to a CAN

*Parameters (out)* TrcvWuReasonPtr provided pointer to where the requested transceiver wake up

corresponding CAN Transceiver Driver service.

*Return value* Std\_ReturnType E\_OK: Transceiver wake up reason request has been accepted.

Note: The ability to detect and differentiate the possible wake up reasons depends strongly on the CAN transceiver hardware. For more details, please refer to the [\[2,](#page-14-3)

— AUTOSAR CONFIDENTIAL —

accepted. *Description* This service returns the reason for the wake up of the transceiver TransceiverId, via calling the

reason shall be returned

transceiver, which is requested for wake up reason.

E\_NOT\_OK: Transceiver wake up reason request has not been

Document ID 12: AUTOSAR\_SWS\_CANInterface

**[SWS\_CANIF\_00368]** dThe function [CanIf\\_GetTrcvWakeupReason\(\)](#page-87-3) shall call CanTrcv\_GetBusWuReason(Transceiver, Reason) on the corresponding re-

Note: The parameters of the function CanTrcv\_GetBusWuReason() are of type:

• Transceiver: uint8 (Transceiver to which API call has to be applied)

when [CanIf\\_GetTrcvWakeupReason\(\)](#page-87-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

ule, when [CanIf\\_GetTrcvWakeupReason\(\)](#page-87-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

**[SWS\_CANIF\_00537]** dIf parameter TransceiverId of [CanIf\\_GetTrcvWake](#page-87-3)[upReason\(\)](#page-87-3) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET module,

<span id="page-88-2"></span>**[SWS\_CANIF\_00649]** dIf parameter TrcvWuReasonPtr of [CanIf\\_GetTrcvWake](#page-87-3)[upReason\(\)](#page-87-3) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET mod-

Note: Please be aware, that if more than one network is available, each network may report a different wake-up reason. E.g. if an ECU uses CAN, a wake-up by CAN may occur and the incoming data may cause an internal wake-up for another CAN network.

The service [CanIf\\_GetTrcvWakeupReason\(\)](#page-87-3) has a "per network" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver controls the power supply and the other is just powered or unpowered. Then one may be able to return CANIF\_TRCV\_WU\_POWER\_ON, whereas the other may state e.g. CANIF\_TRCV\_WU\_RESET. It is up to the calling module to decide,

**[SWS\_CANIF\_00371]** dConfiguration of [CanIf\\_GetTrcvWakeupReason\(\)](#page-87-3): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-196-1) and [CanIfTrcvDrvCfg](#page-195-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

• Reason: CanTrcv\_TrcvWakeupReasonType

<span id="page-88-1"></span>(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver])

how to handle the wake-up information.

class the API shall return with E\_NOT\_OK.c*()*

<span id="page-88-0"></span>**8.3.17 CanIf\_SetTrcvWakeupMode**

**[SWS\_CANIF\_00290]** d

89 of 210

quested [CanTrcv](#page-12-14).c*()*

*Service Name* CanIf\_SetTrcvWakeupMode

**)**

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

sponding requested [CanTrcv](#page-12-14).c*()*

CAN Transceiver Driver])

CANIF\_TRCV\_WU\_ENABLE:

CANIF\_TRCV\_WU\_DISABLE:

90 of 210

(see [\[2,](#page-14-3) Specification of CAN Transceiver Driver])

cvWakeupMode() (depending on the implementation).

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_SetTrcvWakeupMode **(** uint8 TransceiverId,

*Description* This function shall call CanTrcv\_SetTrcvWakeupMode.

<span id="page-89-0"></span>CanTrcv\_TrcvWakeupModeType TrcvWakeupMode

transition.

*Return value* Std\_ReturnType E\_OK: Will be returned, if the wake up notifications state has

Note: For more details, please refer to [\[2,](#page-14-3) Specification of CAN Transceiver Driver].

Info: The parameters of the function CanTrcv\_SetWakeupMode() are of type:

• Transceiver: uint8 (Transceiver to which API call has to be applied)

transceiver wake-up mode, which is requested in parameter TrcvWakeupMode.

Note: The following three paragraphs are already described in the Specification of CanTrcv (see [\[2\]](#page-14-3)). They describe the behavior of a [CanTrcv](#page-12-14) in the respective

If the [CanTrcv](#page-12-14) has a stored wake-up event pending for the addressed CanNetwork, the notification is executed within or immediately after the function CanTrcv\_SetTr-

No notifications for wake-up events for the addressed CanNetwork are passed

— AUTOSAR CONFIDENTIAL —

**[SWS\_CANIF\_00372]** dThe function [CanIf\\_SetTrcvWakeupMode\(\)](#page-89-0) shall call CanTrcv\_SetWakeupMode(Transceiver, TrcvWakeupMode) on the corre-

• TrcvWakeupMode: CanTrcv\_TrcvWakeupModeType (see [\[2,](#page-14-3) Specification of

TrcvWakeupMode Requested transceiver wake up notification mode

TransceiverId Abstracted CanIf TransceiverId, which is assigned to a CAN

been changed to the requested mode.

The previous state has not been changed.

transceiver, which is requested for wake up notification mode

E\_NOT\_OK: Will be returned, if the wake up notifications state change has failed or the parameter is out of the allowed range.

Document ID 12: AUTOSAR\_SWS\_CANInterface

through the [CanTrcv](#page-12-14). The transceiver device and the underlying communication driver has to buffer detected wake-up events and raise the event(s), when the wake-up

If notification of wake-up events is disabled (see description of mode CANIF\_TR-CV\_WU\_DISABLE), detected wake-up events are buffered. Calling [CanIf\\_Set-](#page-89-0)[TrcvWakeupMode\(\)](#page-89-0) with parameter CANIF\_TRCV\_WU\_CLEAR clears these bufferd events. Clearing of wake-up events has to be used, when the wake-up notification is disabled to clear all stored wake-up events under control of the higher layers of the

**[SWS\_CANIF\_00535]** dIf parameter TransceiverId of [CanIf\\_SetTrcvWakeup-](#page-89-0)[Mode\(\)](#page-89-0) has an invalid value, the CanIf shall report development error code CANIF\_- E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when

<span id="page-90-2"></span>**[SWS\_CANIF\_00536]** dIf parameter TrcvWakeupMode of [CanIf\\_SetTrcvWakeup-](#page-89-0)[Mode\(\)](#page-89-0) has an invalid value, the CanIf shall report development error code CANIF\_- E\_PARAM\_TRCVWAKEUPMODE to the Det\_ReportError service of the DET mod-

**[SWS\_CANIF\_00373]** dConfiguration of [CanIf\\_SetTrcvWakeupMode\(\)](#page-89-0): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-196-1) and [CanIfTrcvDrvCfg](#page-195-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class the API

ule, when [CanIf\\_SetTrcvWakeupMode\(\)](#page-89-0) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-90-3"></span>EcuM\_WakeupSourceType WakeupSource

*Parameters (in)* WakeupSource Source device, which initiated the wake up event: CAN controller

5

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

or CAN transceiver

[CanIf\\_SetTrcvWakeupMode\(\)](#page-89-0) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

notification is enabled again.

shall return with E\_NOT\_OK.c*()*

<span id="page-90-0"></span>**8.3.18 CanIf\_CheckWakeup**

*Service Name* CanIf\_CheckWakeup

**)**

*Syntax* Std\_ReturnType CanIf\_CheckWakeup **(**

**[SWS\_CANIF\_00219]** d

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

91 of 210

*Sync/Async* Asynchronous *Reentrancy* Reentrant

CANIF\_TRCV\_WU\_CLEAR:

<span id="page-90-1"></span>[CanTrcv](#page-12-14).

E\_NOT\_OK: Will be returned, if the check wake up request has

4 *Return value* Std\_ReturnType E\_OK: Will be returned, if the check wake up request has been accepted

*Description* This service checks, whether an underlying CAN driver or a CAN transceiver driver already

**[SWS\_CANIF\_00398]** dIf parameter WakeupSource of [CanIf\\_CheckWakeup\(\)](#page-90-3) has an invalid value, CanIf shall report development error code CANIF\_E\_PARAM\_WAKE-UPSOURCE to the Det\_ReportError service of the DET, when [CanIf\\_Check-](#page-90-3)

Note: The call context of [CanIf\\_CheckWakeup\(\)](#page-90-3) is either on interrupt level (interrupt

<span id="page-91-2"></span>**[SWS\_CANIF\_00180]** d[CanIf](#page-12-1) shall provide wake-up service [CanIf\\_CheckWakeup](#page-90-3)

• underlying [CAN Controller](#page-12-2) provides *wake-up support* and wake-up is enabled by the parameter [CanIfCtrlWakeupSupport](#page-192-1) and by [CanDrv](#page-12-5) configuration.

• and/or underlying [CAN Transceiver](#page-12-14) provides *wake-up support* and wake-up is enabled by the parameter [CanIfTrcvWakeupSupport](#page-197-1) and by [CanTrcv](#page-12-14) con-

**[SWS\_CANIF\_00892]** dConfiguration of [CanIf\\_CheckWakeup\(\)](#page-90-3): If no wake-up shall

• and configuration parameter [CanIfWakeupSupport](#page-159-0) is enabled.

be used, this API can be omitted by disabling of [CanIfWakeupSupport](#page-159-0).c*()*

EcuM\_WakeupSourceType WakeupSource

<span id="page-91-3"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

signals a wakeup event.

*Available via* CanIf.h

<span id="page-91-1"></span>Note: *Integration Code* calls this function

[Wakeup\(\)](#page-90-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

mode) or on task level (polling mode).

c*()*

[\(\)](#page-90-3) only, if

c*()*

figuration.

<span id="page-91-0"></span>**8.3.19 CanIf\_CheckValidation**

*Service Name* CanIf\_CheckValidation

**)**

*Syntax* Std\_ReturnType CanIf\_CheckValidation **(**

**[SWS\_CANIF\_00178]** d

*Service ID [hex]* 0x12

92 of 210

not been accepted

4

*Parameters (in)* WakeupSource Source device which initiated the wake-up event and which has to

*Return value* Std\_ReturnType E\_OK: Will be returned, if the check validation request has been accepted.

**[SWS\_CANIF\_00404]** dIf parameter WakeupSource of [CanIf\\_CheckValidation](#page-91-3) [\(\)](#page-91-3) has an invalid value, the CanIf shall report development error code CANIF\_E\_- PARAM\_WAKEUPSOURCE to the Det\_ReportError service of the DET module,

Note: The call context of [CanIf\\_CheckValidation\(\)](#page-91-3) is either on interrupt level

Caveat: The corresponding CAN controller and transceiver must be switched on via CanTrcv\_SetOpMode(Transceiver, CANTRCV\_TRCVMODE\_NORMAL) and Can\_SetControllerMode(Controller, CAN\_CS\_STARTED) and the corre-

**[SWS\_CANIF\_00408]** dConfiguration of [CanIf\\_CheckValidation\(\)](#page-91-3): If no validation is needed, this API can be omitted by disabling of [CanIfPublicWakeupCheck-](#page-157-0)

<span id="page-92-2"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

*Description* This service is performed to validate a previous wakeup event.

when [CanIf\\_CheckValidation\(\)](#page-91-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

*Syntax* CanIf\_NotifStatusType CanIf\_GetTxConfirmationState **(**

uint8 ControllerId

not been accepted.

be validated: CAN controller or CAN transceiver

E\_NOT\_OK: Will be returned, if the check validation request has

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

[ValidSupport](#page-157-0).c*()*

**[SWS\_CANIF\_00734]** d

*Service ID [hex]* 0x19

93 of 210

*Sync/Async* Synchronous

<span id="page-92-1"></span>Note: *Integration Code* calls this function

(interrupt mode) or on task level (polling mode).

sponding mode indications must have been called.

<span id="page-92-0"></span>**8.3.20 CanIf\_GetTxConfirmationState**

*Service Name* CanIf\_GetTxConfirmationState

**)**

c*()*

4

controller

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Return value* [CanIf\\_NotifStatusType](#page-73-7) Combined TX confirmation status for all TX PDUs of the CAN controller *Description* This service reports, if any TX confirmation has been done for the whole CAN controller since

**[SWS\_CANIF\_00736]** dIf parameter ControllerId of [CanIf\\_GetTxConfirma](#page-92-2)[tionState\(\)](#page-92-2) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET

Note: The call context of [CanIf\\_GetTxConfirmationState\(\)](#page-92-2) is on task level

**[SWS\_CANIF\_00738]** dConfiguration of [CanIf\\_GetTxConfirmationState\(\)](#page-92-2): If BusOff Recovery of CanSm doesn't need the status of the Tx confirmations (see [\[SWS\\_CANIF\\_00740\]](#page-45-4)), this API can be omitted by disabling of [CanIfPublic-](#page-156-1)

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to the designated

5

— AUTOSAR CONFIDENTIAL —

*Description* Requests the CanIf module to clear the WUF flag of the designated CAN transceiver.

CAN transceiver.

E\_NOT\_OK: Request has not been accepted

Document ID 12: AUTOSAR\_SWS\_CANInterface

*Reentrancy* Reentrant (Not for the same controller)

the last CAN controller start.

module, when [CanIf\\_GetTxConfirmationState\(\)](#page-92-2) is called.c*()*

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

[TxConfirmPollingSupport](#page-156-1).c*()*

<span id="page-93-0"></span>**8.3.21 CanIf\_ClearTrcvWufFlag**

*Service Name* CanIf\_ClearTrcvWufFlag

<span id="page-93-1"></span>**)**

*Reentrancy* Reentrant for different CAN transceivers

*Syntax* Std\_ReturnType CanIf\_ClearTrcvWufFlag **(** uint8 TransceiverId

*Return value* Std\_ReturnType E\_OK: Request has been accepted

**[SWS\_CANIF\_00760]** d

*Service ID [hex]* 0x1e

*Parameters (inout)* None *Parameters (out)* None

94 of 210

*Sync/Async* Asynchronous

c*()*

(polling mode).

4

**[SWS\_CANIF\_00766]** dWithin [CanIf\\_ClearTrcvWufFlag\(\)](#page-93-1) the function

**[SWS\_CANIF\_00769]** dIf parameter TransceiverId of [CanIf\\_ClearTrcvWuf-](#page-93-1)[Flag\(\)](#page-93-1) has an invalid value, the CanIf shall report development error code CANIF\_- E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00771]** dConfiguration of [CanIf\\_ClearTrcvWufFlag\(\)](#page-93-1): Whether the CanIf supports this function shall be pre compile time configurable On/Off by the

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to the designated

**[SWS\_CANIF\_00765]** dWithin [CanIf\\_CheckTrcvWakeFlag\(\)](#page-94-1) the function

**[SWS\_CANIF\_00770]** dIf parameter TransceiverId of [CanIf\\_CheckTrcvWake-](#page-94-1)[Flag\(\)](#page-94-1) has an invalid value, the CanIf shall report development error code CANIF\_- E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when

— AUTOSAR CONFIDENTIAL —

*Description* Requests the CanIf module to check the Wake flag of the designated CAN transceiver.

CAN transceiver.

E\_NOT\_OK: Request has not been accepted

Document ID 12: AUTOSAR\_SWS\_CANInterface

*Available via* CanIf.h

CanTrcv\_ClearTrcvWufFlag() shall be called.c*()*

configuration parameter [CanIfPublicPnSupport](#page-154-2).c*()*

*Syntax* Std\_ReturnType CanIf\_CheckTrcvWakeFlag **(** uint8 TransceiverId

*Return value* Std\_ReturnType E\_OK: Request has been accepted

[CanIf\\_ClearTrcvWufFlag\(\)](#page-93-1) is caled.c*()*

<span id="page-94-0"></span>**8.3.22 CanIf\_CheckTrcvWakeFlag**

*Service Name* CanIf\_CheckTrcvWakeFlag

<span id="page-94-1"></span>**)**

*Reentrancy* Reentrant for different CAN transceivers

CanTrcv\_CheckWakeFlag() shall be called.c*()*

[CanIf\\_CheckTrcvWakeFlag\(\)](#page-94-1) is caled.c*()*

**[SWS\_CANIF\_00761]** d

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

c*()*

95 of 210

*Sync/Async* Asynchronous

c*()*

**[SWS\_CANIF\_00813]** dConfiguration of [CanIf\\_CheckTrcvWakeFlag\(\)](#page-94-1): Whether the CanIf supports this function shall be pre compile time configurable On/Off by the

configuration parameter [CanIfPublicPnSupport](#page-154-2).c*()*

*Syntax* Std\_ReturnType CanIf\_SetBaudrate **(**

<span id="page-95-2"></span>uint8 ControllerId, uint16 BaudRateConfigID

*Reentrancy* Reentrant for different ControllerIds. Non reentrant for the same ControllerId.

*Return value* Std\_ReturnType E\_OK: Service request accepted, setting of (new) baud rate started

necessary baud rate modifications the controller might have to reset.

**[SWS\_CANIF\_00868]** dThe service [CanIf\\_SetBaudrate\(\)](#page-95-2) shall call Can\_- SetBaudrate(Controller, BaudRateConfigID) for the requested [CAN Con-](#page-12-2)

<span id="page-95-1"></span>**[SWS\_CANIF\_00869]** dIf [CanIf\\_SetBaudrate\(\)](#page-95-2) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROL-LERID to the Det\_ReportError service of the DET module.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

Note: The parameter BaudRateConfigID of [CanIf\\_SetBaudrate\(\)](#page-95-2) is not

**[SWS\_CANIF\_00871]** dIf [CanIf](#page-12-1) supports changing baud rate and thus [CanIf\\_Set-](#page-95-2)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

Note: The call context of [CanIf\\_SetBaudrate\(\)](#page-95-2) is on task level (polling mode).

checked by [CanIf](#page-12-1). This has to be done by responsible [CanDrv](#page-12-5).

[Baudrate\(\)](#page-95-2), shall be configurable via [CanIfSetBaudrateApi](#page-157-1).c*()*

*Description* This service shall set the baud rate configuration of the CAN controller. Depending on

ControllerId Abstract CanIf ControllerId which is assigned to a CAN controller, whose baud rate shall be set.

E\_NOT\_OK: Service request not accepted

BaudRateConfigID references a baud rate configuration by ID (see CanController

BaudRateConfigID)

<span id="page-95-0"></span>**8.3.23 CanIf\_SetBaudrate**

*Service Name* CanIf\_SetBaudrate

**)**

**[SWS\_CANIF\_00867]** d

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

*Parameters (in)*

c*()*

[troller](#page-12-2).c*()*

96 of 210

*Sync/Async* Synchronous

<span id="page-96-0"></span>**8.3.24 CanIf\_SetIcomConfiguration**

*Service Name* CanIf\_SetIcomConfiguration

**)**

*Reentrancy* Reentrant only for different controller Ids

*Syntax* Std\_ReturnType CanIf\_SetIcomConfiguration **(** uint8 ControllerId,

*Return value* Std\_ReturnType E\_OK: Request accepted

quested [CanDrv](#page-12-5) to set the requested *ICOM configuration*.c*()*

<span id="page-96-1"></span>**8.3.25 CanIf\_GetControllerRxErrorCounter**

<span id="page-96-3"></span>IcomConfigIdType ConfigurationId

ControllerId Abstracted CanIf Controller Id which is assigned to a CAN

E\_NOT\_OK: Request denied

controller.

ConfigurationId Requested Configuration

*Description* This service shall change the Icom Configuration of a CAN controller to the requested one.

Note: The interface [CanIf\\_SetIcomConfiguration\(\)](#page-96-3) is called by [CanSm](#page-12-9) to activate *Pretended Networking* and load the requested *ICOM* configuration via [CAN](#page-12-5)

**[SWS\_CANIF\_00838]** dThe service [CanIf\\_SetIcomConfiguration\(\)](#page-96-3) shall call Can\_SetIcomConfiguration(Controller, ConfigurationId) for the re-

<span id="page-96-2"></span>**[SWS\_CANIF\_00872]** dIf [CanIf\\_SetIcomConfiguration\(\)](#page-96-3) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CON-TROLLERID to the Det\_ReportError service of the DET module.c*[\(SRS\\_BSW\\_-](#page-23-2)*

**[SWS\_CANIF\_00875]** dCanIf\_SetIcomConfiguration() shall be pre compile time configurable ON/OFF by the configuration parameter [CanIfPublicIcomSup-](#page-153-0)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

**[SWS\_CANIF\_00861]** d

*Service ID [hex]* 0x25

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

*Parameters (in)*

c*()*

[Driver](#page-12-5).

*[00323\)](#page-23-2)*

[port](#page-153-0).c*()*

97 of 210

**[SWS\_CANIF\_91003]** d

*Sync/Async* Asynchronous

*Service Name* CanIf\_GetControllerRxErrorCounter

**)**

*Reentrancy* Non Reentrant for the same ControllerId

*Service ID [hex]* 0x4d

*Parameters (inout)* None

*Available via* CanIf.h

c*()*

*[00323\)](#page-23-2)*

98 of 210

**[SWS\_CANIF\_91004]** d

*Service ID [hex]* 0x4e

*Sync/Async* Synchronous

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType CanIf\_GetControllerRxErrorCounter **(** uint8 ControllerId, uint8**\*** RxErrorCounterPtr

*Return value* Std\_ReturnType E\_OK: Rx error counter available.

the CAN controller.

<span id="page-97-0"></span>**8.3.26 CanIf\_GetControllerTxErrorCounter**

*Service Name* CanIf\_GetControllerTxErrorCounter

**)**

*Reentrancy* Non Reentrant for the same ControllerId

*Syntax* Std\_ReturnType CanIf\_GetControllerTxErrorCounter **(** uint8 ControllerId, uint8**\*** TxErrorCounterPtr

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-97-4"></span>controller. 5

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-97-3"></span>controller.

available. *Description* This service calls the corresponding CAN Driver service for obtaining the Rx error counter of

<span id="page-97-1"></span>**[SWS\_CANIF\_00907]** dIf parameter ControllerId of [CanIf\\_GetControllerRx-](#page-97-3)[ErrorCounter\(\)](#page-97-3) has an invalid value, the [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerRxErrorCounter\(\)](#page-97-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-97-2"></span>**[SWS\_CANIF\_00908]** dIf parameter RxErrorCounterPtr of [CanIf\\_GetCon](#page-97-3)[trollerRxErrorCounter\(\)](#page-97-3) is a null pointer, the [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerRxErrorCounter\(\)](#page-97-3) is called.c*[\(SRS\\_BSW\\_-](#page-23-2)*

of the CAN controller will be stored.

E\_NOT\_OK: Wrong ControllerId, or Rx error counter not

*Parameters (out)* RxErrorCounterPtr Pointer to a memory location, where the current Rx error counter

4

*Parameters (out)* TxErrorCounterPtr Pointer to a memory location, where the current Tx error counter

available. *Description* This service calls the corresponding CAN Driver service for obtaining the Tx error counter of

<span id="page-98-1"></span>**[SWS\_CANIF\_00909]** dIf parameter ControllerId of [CanIf\\_GetControllerTx-](#page-97-4)[ErrorCounter\(\)](#page-97-4) has an invalid value, the [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerTxErrorCounter\(\)](#page-97-4) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-98-2"></span>**[SWS\_CANIF\_00910]** dIf parameter TxErrorCounterPtr of [CanIf\\_GetCon](#page-97-4)[trollerTxErrorCounter\(\)](#page-97-4) is a null pointer, the [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerTxErrorCounter\(\)](#page-97-4) is called.c*[\(SRS\\_BSW\\_-](#page-23-2)*

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

MirroringActive TRUE: Mirror\_ReportCanFrame will be called for each frame

(see CanIfBusMirroringSupport).

received or transmitted on the given controller. FALSE: Mirror\_ ReportCanFrame will not be called for the given controller.

E\_NOT\_OK: Wrong ControllerId, or mirroring globally disabled

Document ID 12: AUTOSAR\_SWS\_CANInterface

controller.

5

— AUTOSAR CONFIDENTIAL —

*Return value* Std\_ReturnType E\_OK: Tx error counter available.

the CAN controller.

of the CAN controller will be stored.

E\_NOT\_OK: Wrong ControllerId, or Tx error counter not

*Parameters (inout)* None

*Available via* CanIf.h

<span id="page-98-0"></span>**8.3.27 CanIf\_EnableBusMirroring**

*Service Name* CanIf\_EnableBusMirroring

<span id="page-98-3"></span>**)**

*Syntax* Std\_ReturnType CanIf\_EnableBusMirroring **(** uint8 ControllerId, boolean MirroringActive

*Return value* Std\_ReturnType E\_OK: Mirroring mode was changed.

**[SWS\_CANIF\_91005]** d

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

99 of 210

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

*[00323\)](#page-23-2)*

4

<span id="page-99-3"></span>**[SWS\_CANIF\_00911]** dIf Bus Mirroring is not enabled (see [CanIfBusMirroring-](#page-151-1)[Support](#page-151-1)), the API [CanIf\\_EnableBusMirroring\(\)](#page-98-3) can be omitted.c*[\(SRS\\_Can\\_-](#page-26-0)*

**[SWS\_CANIF\_00912]** dIf parameter ControllerId of [CanIf\\_EnableBusMirror](#page-98-3)[ing\(\)](#page-98-3) has an invalid value, the [CanIf](#page-12-1) shall report development error code CANIF\_- E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when

*Description* Enables or disables mirroring for a CAN controller.

[CanIf\\_EnableBusMirroring\(\)](#page-98-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

This is a list of functions provided for other modules.

*Syntax* Std\_ReturnType CanIf\_TriggerTransmit **(** PduIdType TxPduId, PduInfoType**\*** PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. 5

— AUTOSAR CONFIDENTIAL —

data in SduLength.

number of copied bytes.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

Document ID 12: AUTOSAR\_SWS\_CANInterface

*Available via* CanIf.h

<span id="page-99-0"></span>**8.4 Callback notifications**

<span id="page-99-1"></span>**8.4.1 CanIf\_TriggerTransmit**

*Service Name* CanIf\_TriggerTransmit

<span id="page-99-4"></span>**)**

**[SWS\_CANIF\_00883]** d

*Service ID [hex]* 0x41

*Parameters (out)* None

100 of 210

*Sync/Async* Synchronous

c*()*

<span id="page-99-2"></span>*[01172\)](#page-26-0)*

4 *Description* Within this API, the upper layer module (called module) shall check whether the available data

**[SWS\_CANIF\_00884]** d[CanIf](#page-12-1) shall only provide the API function [CanIf\\_Trigger-](#page-99-4)[Transmit\(\)](#page-99-4) if TriggerTransmit support is enabled ([CanIfTriggerTransmitSup-](#page-158-0)

**[SWS\_CANIF\_00885]** dThe function [CanIf\\_TriggerTransmit\(\)](#page-99-4) shall call the corresponding <User\_TriggerTransmit>() function, passing the translated TxPduId and the pointer to the PduInfo structure (PduInfoPtr). Upon return, [CanIf\\_Trig](#page-99-4)[gerTransmit\(\)](#page-99-4) shall return the return value of its <User\_TriggerTransmit>().c

*Parameters (in)* CanTxPduId L-PDU handle of CAN L-PDU successfully transmitted. This ID

*Description* This service confirms a previously successfully processed transmission of a CAN TxPDU.

Note: The service [CanIf\\_TxConfirmation\(\)](#page-100-2) is implemented in [CanIf](#page-12-1) and called

Note: Due to the fact [CanDrv](#page-12-5) does not support the HandleId concept as described in [\[14,](#page-14-15) Specification of ECU Configuration]: Within the service [CanIf\\_TxConfirma](#page-100-2)[tion\(\)](#page-100-2), [CanDrv](#page-12-5) uses PduInfo->swPduHandle as CanTxPduId, which was pre-

— AUTOSAR CONFIDENTIAL —

by the [CanDrv](#page-12-5) after the [CAN L-PDU](#page-12-4) has been transmitted on the CAN network.

device.

specifies the corresponding CAN L-PDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller

Document ID 12: AUTOSAR\_SWS\_CANInterface

*Available via* CanIf.h

<span id="page-100-0"></span>**8.4.2 CanIf\_TxConfirmation**

*Service Name* CanIf\_TxConfirmation

*Syntax* void CanIf\_TxConfirmation **(**

<span id="page-100-3"></span>served from Can\_Write(Hth, \*PduInfo).

**)**

<span id="page-100-2"></span>PduIdType CanTxPduId

<span id="page-100-1"></span>**[SWS\_CANIF\_00007]** d

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Can\\_01009\)](#page-25-16)*

101 of 210

*Available via* CanIf\_Can.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

[port](#page-158-0) = TRUE).c*()*

c*()*

*()*

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

**[SWS\_CANIF\_00391]** dIf configuration parameters [CanIfPublicReadTxPduNoti](#page-155-0)[fyStatusApi](#page-155-0) and [CanIfTxPduReadNotifyStatus](#page-167-0) for the [Transmitted L-PDU](#page-13-5) are set to TRUE, and if [CanIf\\_TxConfirmation\(\)](#page-100-2) is called, CanIf shall set the

<span id="page-101-2"></span>**[SWS\_CANIF\_00410]** dIf parameter CanTxPduId of [CanIf\\_TxConfirmation\(\)](#page-100-2) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_- LPDU to the Det\_ReportError service of the DET module, when [CanIf\\_TxCon-](#page-100-2)

**[SWS\_CANIF\_00412]** dIf [CanIf](#page-12-1) was not initialized before calling [CanIf\\_TxConfir](#page-100-2)[mation\(\)](#page-100-2), [CanIf](#page-12-1) shall not call the service <User\_TxConfirmation>() and shall not set the Tx confirmation status, when [CanIf\\_TxConfirmation\(\)](#page-100-2) is called.c*()*

Note: The call context of [CanIf\\_TxConfirmation\(\)](#page-100-2) is either on interrupt level (in-

<span id="page-101-4"></span>**[SWS\_CANIF\_00414]** dConfiguration of [CanIf\\_TxConfirmation\(\)](#page-100-2): Each [Tx](#page-13-5) [L-PDU](#page-13-5) (see [CanIfTxPduCfg](#page-164-1)) has to be configured with a corresponding transmit confirmation service of an upper layer module (see [\[SWS\\_CANIF\\_00011\]](#page-114-1)) which is

notification status for the [Transmitted L-PDU](#page-13-5).c*()*

[firmation\(\)](#page-100-2) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

terrupt mode) or on task level (polling mode).

called in [CanIf\\_TxConfirmation\(\)](#page-100-2).c*()*

<span id="page-101-0"></span>**8.4.3 CanIf\_RxIndication**

*Service Name* CanIf\_RxIndication

*Syntax* void CanIf\_RxIndication **(**

**)**

[CanDrv](#page-12-5) after a [CAN L-PDU](#page-12-4) has been received.

<span id="page-101-3"></span>const Can\_HwType**\*** Mailbox, const PduInfoType**\*** PduInfoPtr

passing all filters and validation checks.

*Parameters (in)* Mailbox Identifies the HRH and its corresponding CAN Controller PduInfoPtr Pointer to the received L-PDU

*Description* This service indicates a successful reception of a received CAN Rx L-PDU to the CanIf after

Note: The service [CanIf\\_RxIndication\(\)](#page-101-3) is implemented in [CanIf](#page-12-1) and called by

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-101-1"></span>**[SWS\_CANIF\_00006]** d

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

102 of 210

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanIf\_Can.h

**[SWS\_CANIF\_00415]** dWithin the service [CanIf\\_RxIndication\(\)](#page-101-3) the [CanIf](#page-12-1)

<span id="page-102-4"></span>**[SWS\_CANIF\_00392]** dIf configuration parameters [CanIfPublicReadRxPduNoti](#page-155-1)[fyStatusApi](#page-155-1) and [CanIfRxPduReadNotifyStatus](#page-176-1) for the [Received L-PDU](#page-13-1) are set to TRUE, and if [CanIf\\_RxIndication\(\)](#page-101-3) is called, the [CanIf](#page-12-1) shall set the notifi-

<span id="page-102-1"></span>**[SWS\_CANIF\_00416]** dIf parameter Mailbox->Hoh of [CanIf\\_RxIndication\(\)](#page-101-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_- HOH to the Det\_ReportError service of the DET module, when [CanIf\\_RxIndica-](#page-101-3)

<span id="page-102-2"></span>**[SWS\_CANIF\_00417]** dIf parameter Mailbox->CanId of [CanIf\\_RxIndication\(\)](#page-101-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_- CANID to the Det\_ReportError service of the DET module, when [CanIf\\_RxIndi-](#page-101-3)

Note: If [CanIf\\_RxIndication\(\)](#page-101-3) is called with invalid PduInfoPtr-> SduLength, runtime error CANIF\_E\_INVALID\_DATA\_LENGTH is reported

**[SWS\_CANIF\_00419]** dIf parameter PduInfoPtr or Mailbox of [CanIf\\_RxIndi](#page-101-3)[cation\(\)](#page-101-3) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_- E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00421]** dIf [CanIf](#page-12-1) was not initialized before calling [CanIf\\_RxIndica](#page-101-3)[tion\(\)](#page-101-3), [CanIf](#page-12-1) shall not execute *Rx indication handling*, when [CanIf\\_RxIndica-](#page-101-3)

Note: The call context of [CanIf\\_RxIndication\(\)](#page-101-3) is either on interrupt level (inter-

**[SWS\_CANIF\_00423]** dConfiguration of [CanIf\\_RxIndication\(\)](#page-101-3): Each [Rx L-PDU](#page-13-1) (see [CanIfRxPduCfg](#page-173-1)) has to be configured with a corresponding receive indication service of an upper layer module (see [\[SWS\\_CANIF\\_00012\]](#page-116-1)) which is called in

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

routes this indication to the configured upper layer target service(s).c*()*

cation status for the [Received L-PDU](#page-13-1).c*()*

[tion\(\)](#page-101-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

[cation\(\)](#page-101-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

rupt mode) or on task level (polling mode).

[CanIf\\_RxIndication\(\)](#page-101-3).c*()*

<span id="page-102-0"></span>**8.4.4 CanIf\_ControllerBusOff**

**[SWS\_CANIF\_00218]** d

103 of 210

[CanIf\\_RxIndication\(\)](#page-101-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

<span id="page-102-3"></span>(see [\[SWS\\_CANIF\\_00168\]](#page-62-4)).

[tion\(\)](#page-101-3), is called.c*()*

*Service Name* CanIf\_ControllerBusOff

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanIf\_Can.h

[trollerBusOff\(\)](#page-103-2), is called.c*()*

[CanIfCtrlCfg](#page-191-1)).c*()*

configuration parameter.

**[SWS\_CANIF\_00815]** d

104 of 210

<span id="page-103-0"></span>**8.4.5 CanIf\_ConfirmPnAvailability**

(interrupt mode) or on task level (polling mode).

*Syntax* void CanIf\_ControllerBusOff **(**

**)**

<span id="page-103-2"></span>uint8 ControllerId

with the abstract CanIf ControllerId.

[CanIf\\_ControllerBusOff\(\)](#page-103-2) is called.c*[\(SRS\\_BSW\\_00323\)](#page-23-2)*

*Parameters (in)* ControllerId Abstract CanIf ControllerId which is assigned to a CAN controller,

*Description* This service indicates a Controller BusOff event referring to the corresponding CAN Controller

Note: The callback service [CanIf\\_ControllerBusOff\(\)](#page-103-2) is called by [CanDrv](#page-12-5) and implemented in [CanIf](#page-12-1). It is called in case of a mode change notification of the [CanDrv](#page-12-5).

<span id="page-103-1"></span>**[SWS\_CANIF\_00429]** dIf parameter ControllerId of [CanIf\\_ControllerBusOff](#page-103-2) [\(\)](#page-103-2) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_- PARAM\_CONTROLLERID to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00431]** dIf [CanIf](#page-12-1) was not initialized before calling [CanIf\\_Con](#page-103-2)[trollerBusOff\(\)](#page-103-2), [CanIf](#page-12-1) shall not execute *BusOff notification*, when [CanIf\\_Con-](#page-103-2)

Note: The call context of [CanIf\\_ControllerBusOff\(\)](#page-103-2) is either on interrupt level

**[SWS\_CANIF\_00433]** dConfiguration of [CanIf\\_ControllerBusOff\(\)](#page-103-2): ID of the [CAN Controller](#page-12-2) is published inside the configuration description of the [CanIf](#page-12-1) (see

Note: This service always has to be available, so there does not exist an appropriate

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

where a BusOff occured.

*Service Name* CanIf\_ConfirmPnAvailability

**)**

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

ule.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanIf\_CanTrcv.h

[nAvailability\(\)](#page-104-1) is called.c*()*

[CanIfPublicPnSupport](#page-154-2).c*()*

**[SWS\_CANIF\_00762]** d

105 of 210

calls <User\_ConfirmPnAvailability>().c*()*

[CanIf\\_ConfirmPnAvailability\(\)](#page-104-1) is called.c*()*

level (interrupt mode) or on task level (polling mode).

<span id="page-104-0"></span>**8.4.6 CanIf\_ClearTrcvWufFlagIndication**

*Syntax* void CanIf\_ConfirmPnAvailability **(**

<span id="page-104-1"></span>uint8 TransceiverId

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

*Description* This service indicates that the transceiver is running in PN communication mode referring to the corresponding CAN transceiver with the abstract CanIf TransceiverId.

<span id="page-104-2"></span>**[SWS\_CANIF\_00753]** dIf [CanIf\\_ConfirmPnAvailability\(\)](#page-104-1) is called, [CanIf](#page-12-1)

Note: [CanIf](#page-12-1) passes the delivered parameter TransceiverId to the upper layer mod-

**[SWS\_CANIF\_00816]** dIf parameter TransceiverId of [CanIf\\_ConfirmPnAvail](#page-104-1)[ability\(\)](#page-104-1) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_- E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00817]** dIf [CanIf](#page-12-1) was not initialized before calling [CanIf\\_ConfirmP](#page-104-1)[nAvailability\(\)](#page-104-1), [CanIf](#page-12-1) shall not execute notification, when [CanIf\\_ConfirmP-](#page-104-1)

Note: The call context of [CanIf\\_ConfirmPnAvailability\(\)](#page-104-1) is either on interrupt

**[SWS\_CANIF\_00754]** dConfiguration of [CanIf\\_ConfirmPnAvailability\(\)](#page-104-1): This function shall be pre compile time configurable ON/OFF by the configuration parameter

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

transceiver, which was checked for PN availability.

*Service Name* CanIf\_ClearTrcvWufFlagIndication

**)**

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

ule.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanIf\_CanTrcv.h

*Syntax* void CanIf\_ClearTrcvWufFlagIndication **(** uint8 TransceiverId

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

*Description* This service indicates that the transceiver has cleared the WufFlag referring to the

[CanIf](#page-12-1) calls <User\_ClearTrcvWufFlagIndication>().c*()*

[CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-105-1) is called.c*()*

interrupt level (interrupt mode) or on task level (polling mode).

[ClearTrcvWufFlagIndication\(\)](#page-105-1) is called.c*()*

parameter [CanIfPublicPnSupport](#page-154-2).c*()*

**[SWS\_CANIF\_00763]** d

106 of 210

<span id="page-105-0"></span>**8.4.7 CanIf\_CheckTrcvWakeFlagIndication**

corresponding CAN transceiver with the abstract CanIf TransceiverId.

<span id="page-105-2"></span>**[SWS\_CANIF\_00757]** dIf [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-105-1) is called,

Note: [CanIf](#page-12-1) passes the delivered parameter TransceiverId to the upper layer mod-

**[SWS\_CANIF\_00805]** dIf parameter TransceiverId of [CanIf\\_ClearTrcvWuf-](#page-105-1)[FlagIndication\(\)](#page-105-1) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00806]** dIf [CanIf](#page-12-1) was not initialized before calling [CanIf\\_ClearTr](#page-105-1)[cvWufFlagIndication\(\)](#page-105-1), [CanIf](#page-12-1) shall not execute notification, when [CanIf\\_-](#page-105-1)

Note: The call context of [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-105-1) is either on

**[SWS\_CANIF\_00808]** dConfiguration of [CanIf\\_ClearTrcvWufFlagIndication](#page-105-1) [\(\)](#page-105-1): This function shall be pre compile time configurable ON/OFF by the configuration

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-105-1"></span>transceiver, for which this function was called.

*Service Name* CanIf\_CheckTrcvWakeFlagIndication

**)**

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

ule.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanIf\_CanTrcv.h

*Syntax* void CanIf\_CheckTrcvWakeFlagIndication **(** uint8 TransceiverId

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

cope with the asynchronous transceiver communication.

*Description* This service indicates that the check of the transceiver's wake-up flag has been finished by the

<span id="page-106-3"></span>**[SWS\_CANIF\_00759]** dIf [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-106-2) is called,

Note: [CanIf](#page-12-1) passes the delivered parameter TransceiverId to the upper layer mod-

**[SWS\_CANIF\_00809]** dIf parameter TransceiverId of [CanIf\\_CheckTrcvWake-](#page-106-2)[FlagIndication\(\)](#page-106-2) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00810]** dIf the CanIf was not initialized before calling [CanIf\\_Check-](#page-106-2)[TrcvWakeFlagIndication\(\)](#page-106-2), [CanIf](#page-12-1) shall not execute notification, when [CanIf\\_-](#page-106-2)

Note: The call context of [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-106-2) is either on

**[SWS\_CANIF\_00812]** dConfiguration of [CanIf\\_CheckTrcvWakeFlagIndication](#page-106-2) [\(\)](#page-106-2): This function shall be pre compile time configurable ON/OFF by the configuration

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

[CanIf](#page-12-1) calls <User\_CheckTrcvWakeFlagIndication>().c*()*

[CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-106-2) is called.c*()*

interrupt level (interrupt mode) or on task level (polling mode).

[CheckTrcvWakeFlagIndication\(\)](#page-106-2) is called.c*()*

parameter [CanIfPublicPnSupport](#page-154-2).c*()*

<span id="page-106-0"></span>**8.4.8 CanIf\_ControllerModeIndication**

<span id="page-106-1"></span>**[SWS\_CANIF\_00699]** d

107 of 210

<span id="page-106-2"></span>transceiver, for which this function was called.

corresponding CAN transceiver with the abstract CanIf TransceiverId. This indication is used to

*Service Name* CanIf\_ControllerModeIndication

**)**

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf\_Can.h

*Parameters (in)*

of the [CanDrv](#page-12-5).

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void CanIf\_ControllerModeIndication **(**

<span id="page-107-1"></span>uint8 ControllerId,

with the abstract CanIf ControllerId.

module, when [CanIf\\_ControllerModeIndication\(\)](#page-107-1) is called.c*()*

when [CanIf\\_ControllerModeIndication\(\)](#page-107-1) is called.c*()*

rupt level (interrupt mode) or on task level (polling mode).

<span id="page-107-0"></span>**8.4.9 CanIf\_TrcvModeIndication**

*Service Name* CanIf\_TrcvModeIndication

**)**

*Syntax* void CanIf\_TrcvModeIndication **(**

uint8 TransceiverId,

CanTrcv\_TrcvModeType TransceiverMode

<span id="page-107-2"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

**[SWS\_CANIF\_00764]** d

108 of 210

Can\_ControllerStateType ControllerMode

ControllerId Abstract CanIf ControllerId which is assigned to a CAN controller, which state has been transitioned.

ControllerMode Mode to which the CAN controller transitioned

*Description* This service indicates a controller state transition referring to the corresponding CAN controller

Note: The callback service [CanIf\\_ControllerModeIndication\(\)](#page-107-1) is called by [CanDrv](#page-12-5) and implemented in [CanIf](#page-12-1). It is called in case of a state transition notification

**[SWS\_CANIF\_00700]** dIf parameter ControllerId of [CanIf\\_ControllerMod](#page-107-1)[eIndication\(\)](#page-107-1) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET

**[SWS\_CANIF\_00702]** dIf [CanIf](#page-12-1) was not initialized before calling [CanIf\\_Con](#page-107-1)[trollerModeIndication\(\)](#page-107-1), [CanIf](#page-12-1) shall not execute state transition notification,

Note: The call context of [CanIf\\_ControllerModeIndication\(\)](#page-107-1) is either on inter-

4

*Description* This service indicates a transceiver state transition referring to the corresponding CAN transceiver with the abstract CanIf TransceiverId.

Note: The callback service [CanIf\\_TrcvModeIndication\(\)](#page-107-2) is called by [CanDrv](#page-12-5) and implemented in [CanIf](#page-12-1). It is called in case of a state transition notification of the

**[SWS\_CANIF\_00706]** dIf parameter TransceiverId of [CanIf\\_TrcvModeIndica](#page-107-2)[tion\(\)](#page-107-2) has an invalid value, [CanIf](#page-12-1) shall report development error code CANIF\_E\_- PARAM\_TRCV to the Det\_ReportError service of the DET module, when [CanIf\\_-](#page-107-2)

**[SWS\_CANIF\_00708]** dIf [CanIf](#page-12-1) was not initialized before calling [CanIf\\_TrcvMod](#page-107-2)[eIndication\(\)](#page-107-2), [CanIf](#page-12-1) shall not execute state transition notification, when [CanIf\\_-](#page-107-2)

Note: The call context of [CanIf\\_TrcvModeIndication\(\)](#page-107-2) is either on interrupt level

**[SWS\_CANIF\_00710]** dConfiguration of [CanIf\\_TrcvModeIndication\(\)](#page-107-2): ID of the [CAN Transceiver](#page-12-14) is published inside the configuration description of [CanIf](#page-12-1) via pa-

**[SWS\_CANIF\_00730]** dConfiguration of [CanIf\\_TrcvModeIndication\(\)](#page-107-2): If transceivers are not supported (CanIfTrcvDrvCfg is not configured, see [CanIfTr](#page-195-1)[cvDrvCfg](#page-195-1)), [CanIf\\_TrcvModeIndication\(\)](#page-107-2) shall not be provided by [CanIf](#page-12-1).c*()*

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

TransceiverMode Mode to which the CAN transceiver transitioned

transceiver, which state has been transitioned.

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Parameters (in)*

c*()*

[CanDrv](#page-12-5).

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanIf\_CanTrcv.h

[TrcvModeIndication\(\)](#page-107-2) is called.c*()*

[TrcvModeIndication\(\)](#page-107-2) is called.c*()*

rameter [CanIfTrcvId](#page-197-0).c*()*

**[SWS\_CANIF\_00862]** d

109 of 210

(interrupt mode) or on task level (polling mode).

<span id="page-108-0"></span>**8.4.10 CanIf\_CurrentIcomConfiguration**

*Service Name* CanIf\_CurrentIcomConfiguration

**)**

*Reentrancy* Reentrant only for different controller Ids

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None *Return value* None

for a given channel.

*[BSW\\_00323\)](#page-23-2)*

[Support](#page-153-0).c*()*

110 of 210

<span id="page-109-0"></span>**8.5 Scheduled functions**

<span id="page-109-1"></span>**8.6 Expected interfaces**

*Available via* CanIf\_Can.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Syntax* void CanIf\_CurrentIcomConfiguration **(**

<span id="page-109-3"></span>uint8 ControllerId,

the abstract CanIf ControllerId.

tionId, Error) to inform [CanSM](#page-12-9) about current status of *ICOM*.c*()*

Note: [CanIf](#page-12-1) does not have scheduled functions or needs some.

In this chapter all interfaces required from other modules are listed.

IcomConfigIdType ConfigurationId, IcomSwitch\_ErrorType Error

ConfigurationId Active Configuration Id.

*Description* This service shall inform about the change of the Icom Configuration of a CAN controller using

Note: The interface [CanIf\\_CurrentIcomConfiguration\(\)](#page-109-3) is used by the [CanDrv](#page-12-5) to inform [CanIf](#page-12-1) about the status of activation or deactivation of *Pretended Networking*

**[SWS\_CANIF\_00839]** dIf [CanIf\\_CurrentIcomConfiguration\(\)](#page-109-3) is called, [CanIf](#page-12-1) shall call CanSM\_CurrentIcomConfiguration(ControllerId, Configura-

<span id="page-109-2"></span>**[SWS\_CANIF\_00873]** dIf [CanIf\\_CurrentIcomConfiguration\(\)](#page-109-3) is called with invalid ControllerId, [CanIf](#page-12-1) shall report development error code CANIF\_E\_PARAM\_- CONTROLLERID to the Det\_ReportError service of the DET module.c*[\(SRS\\_-](#page-23-2)*

**[SWS\_CANIF\_00876]** dCanIf\_CurrentIcomConfiguration() shall be pre compile time configurable ON/OFF by the configuration parameter [CanIfPublicIcom-](#page-153-0)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

ControllerId Abstract CanIf ControllerId which is assigned to a CAN controller, which informs about the Configuration Id.

Error ICOM\_SWITCH\_E\_OK: No Error ICOM\_SWITCH\_E\_FAILED:

Switch to requested Configuration failed. Severe Error.

<span id="page-110-0"></span>**8.6.1 Mandatory interfaces**

ality of the module.

c*()*

<span id="page-110-1"></span>**8.6.2 Optional interfaces**

**[SWS\_CANIF\_00294]** d

of the module.

111 of 210

**[SWS\_CANIF\_00040]** d

Note: This section defines all interfaces, which are required to fulfill the core function-

Can\_GetControllerErrorState Can.h This service obtains the error state of the CAN

Can\_GetControllerRxErrorCounter Can.h Returns the Rx error counter for a CAN controller.

Can\_GetControllerTxErrorCounter Can.h Returns the Tx error counter for a CAN controller.

Can\_SetControllerMode Can.h This function performs software triggered state

Can\_Write Can.h This function is called by CanIf to pass a CAN

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

SchM\_Enter\_CanIf\_<ExclusiveArea> SchM\_<Mip>.h Invokes the SchM\_Enter function to enter a module

SchM\_Exit\_CanIf\_<ExclusiveArea> SchM\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive

This section defines all interfaces, which are required to fulfill an optional functionality

— AUTOSAR CONFIDENTIAL —

controller.

returned.

returned.

This value might not be available for all CAN controllers, in which case E\_NOT\_OK would be

This value might not be available for all CAN controllers, in which case E\_NOT\_OK would be

Please note that the value of the counter might not be correct at the moment the API returns it, because the Tx counter is handled asynchronously in hardware. Applications should not trust this value for any assumption about the current bus state.

transitions of the CAN controller State machine.

been configured then this callout shall be called.

Document ID 12: AUTOSAR\_SWS\_CANInterface

message to CanDrv for transmission.

local exclusive area.

area.

Please note that the value of the counter might not be correct at the moment the API returns it, because the Rx counter is handled asynchronously in hardware. Applications should not trust this value for any assumption about the current bus state.

*API Function Header File Description*

the CAN controller. Depending on necessary baud rate modifications the controller might have to reset.

confirms the transmission of a PDU, or the failure to

TrcvWakeFlag API process end for the notified CAN

TrcvWufFlag API process end for the notified CAN

bus-off event on a certain CAN controller, which needs to be considered with the specified bus-off recovery handling for the impacted CAN network.

confirms the transmission of a PDU, or the failure to

is running in PN communication mode.

Icom Configuration of a CAN network.

CAN controller mode change.

CAN transceiver mode change.

communication interface module.

from the transceiver hardware.

wake up interrupt is detected.

returns it in parameter Reason.

communication interface module.

Transceiver according to TrcvWakeupMode.

confirms the transmission of a PDU, or the failure to

Document ID 12: AUTOSAR\_SWS\_CANInterface

transmit a PDU.

OpMode.

transmit a PDU.

Mode.

a CAN controller to the requested one.

communication interface module.

*API Function Header File Description*

CanSM\_CheckTransceiverWakeFlag

Indication

112 of 210

Can\_CheckWakeup Can.h This function checks if a wakeup has occurred for

Can\_SetBaudrate Can.h This service shall set the baud rate configuration of

Can\_SetIcomConfiguration Can.h This service shall change the Icom Configuration of

CanNm\_RxIndication J1939Nm.h Indication of a received PDU from a lower layer

CanNm\_TxConfirmation J1939Nm.h The lower layer communication interface module

CanSM\_ClearTrcvWufFlagIndication CanSM\_CanIf.h This callback function shall indicate the CanIf\_Clear

CanSM\_ConfirmPnAvailability CanSM\_CanIf.h This callback function indicates that the transceiver

CanSM\_ControllerBusOff CanSM\_CanIf.h This callback function notifies the CanSM about a

CanSM\_ControllerModeIndication CanSM\_CanIf.h This callback shall notify the CanSM module about a

CanSM\_TransceiverModeIndication CanSM\_CanIf.h This callback shall notify the CanSM module about a

CanSM\_CurrentIcomConfiguration CanSM.h This service shall inform about the change of the

CanTp\_RxIndication J1939Nm.h Indication of a received PDU from a lower layer

CanTp\_TxConfirmation J1939Nm.h The lower layer communication interface module

CanTrcv\_CheckWakeFlag CanTrcv.h Requests to check the status of the wakeup flag

CanTrcv\_CheckWakeup CanTrcv.h Service is called by underlying CANIF in case a

CanTrcv\_GetBusWuReason CanTrcv.h Gets the wakeup reason for the Transceiver and

CanTrcv\_GetOpMode CanTrcv.h Gets the mode of the Transceiver and returns it in

CanTrcv\_SetOpMode CanTrcv.h Sets the mode of the Transceiver to the value Op

CanTrcv\_SetWakeupMode CanTrcv.h Enables, disables or clears wake-up events of the

CanTSyn\_RxIndication CanTSyn.h Indication of a received PDU from a lower layer

CanTSyn\_TxConfirmation CanTSyn.h The lower layer communication interface module

5

— AUTOSAR CONFIDENTIAL —

Det\_ReportError Det.h Service to report development errors.

the given controller.

transmit a PDU.

Transceiver.

Transceiver.

CanSM\_CanIf.h This callback function indicates the CanIf\_Check

process during the WAKEUP VALIDATION state/ sequence to wait for validation of the wakeup event.This API service is used to indicate to the ECU Manager module that the wakeup events indicated in the sources parameter have been validated.

confirms the transmission of a PDU, or the failure to

confirms the transmission of a PDU, or the failure to

confirms the transmission of a PDU, or the failure to

confirms the transmission of a PDU, or the failure to

Document ID 12: AUTOSAR\_SWS\_CANInterface

received CAN frames that pass the hardware acceptance filter are reported, independent of the software filter configuration. Transmitted CAN frames are reported when the transmission is

communication interface module.

communication interface module.

communication interface module.

communication interface module.

transmit a PDU.

transmit a PDU.

confirmed.

transmit a PDU.

transmit a PDU.

4

EcuM\_ValidateWakeupEvent EcuM.h After wakeup, the ECU State Manager will stop the

J1939Nm\_RxIndication J1939Nm.h Indication of a received PDU from a lower layer

J1939Nm\_TxConfirmation J1939Nm.h The lower layer communication interface module

J1939Tp\_RxIndication J1939Nm.h Indication of a received PDU from a lower layer

J1939Tp\_TxConfirmation J1939Nm.h The lower layer communication interface module

Mirror\_ReportCanFrame Mirror.h Reports a received or transmitted CAN frame. All

PduR\_CanIfRxIndication PduR\_CanIf.h Indication of a received PDU from a lower layer

PduR\_CanIfTxConfirmation PduR\_CanIf.h The lower layer communication interface module

Xcp\_CanIfRxIndication Xcp.h Indication of a received PDU from a lower layer

Xcp\_CanIfTxConfirmation Xcp.h The lower layer communication interface module

In this section all interfaces are listed, where the target function of any upper layer to be called has to be set up by configuration. These callback services are specified and implemented in the upper communication modules, which use [CanIf](#page-12-1) according to the AUTOSAR BSW architecture. The specific callback notification is specified in the

As far the interface name is not specified to be mandatory, no callback is performed, if no API name is configured. This section describes only the content of notification of

<User\_NotificationName> - This condition is applied for such interface services which will be implemented in the upper layer and called by [CanIf](#page-12-1). This condition displays the symbolic name of the functional group in a callback service in the corresponding upper layer module. Each upper layer module can define no, one or several

— AUTOSAR CONFIDENTIAL —

corresponding SWS document (see [chapter](#page-14-0) [3](#page-14-0) ["Related documentation"](#page-14-0)).

the callback, the call context inside [CanIf](#page-12-1) and exact time by the call event.

c*()*

113 of 210

<span id="page-112-0"></span>**8.6.3 Configurable interfaces**

*API Function Header File Description*

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

Document ID 12: AUTOSAR\_SWS\_CANInterface

callback services for the same functionality (i.e. *transmit confirmation*). The dispatch

The upper layer module provides the *Service ID* of the following functions.

is ensured by the [L-SDU](#page-12-3) ID.

**[SWS\_CANIF\_00886]** d

<span id="page-113-0"></span>**8.6.3.1 <User\_TriggerTransmit>**

*Service Name* <User\_TriggerTransmit>

*Sync/Async* Synchronous

*Parameters (out)* None

*Available via* configurable

(interrupt mode) or on task level (polling mode).

c*()*

for that PDU.c*()*

114 of 210

**)**

*Syntax* Std\_ReturnType <User\_TriggerTransmit> **(** PduIdType TxPduId, PduInfoType**\*** PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

Note: This callback service is called by [CanIf](#page-12-1) and implemented in the corresponding

Note: The call context of <User\_TriggerTransmit>() is either on interrupt level

**[SWS\_CANIF\_00888]** dConfiguration of <User\_TriggerTransmit>(): The upper layer module, which provides the TriggerTransmit callback service, has to be configured by [CanIfTxPduUserTxConfirmationUL](#page-170-0) (see [CanIfTxPduUserTxCon](#page-170-0)[firmationUL](#page-170-0)). If no upper layer modules are configured, no TriggerTransmit callback service is executed and therefore *Trigger Transmit* functionality is not supported

— AUTOSAR CONFIDENTIAL —

upper layer module. It is called in case of a *Trigger Transmit* request of [CanDrv](#page-12-5).

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

**[SWS\_CANIF\_00889]** dConfiguration of <User\_TriggerTransmit>(): The name of the API <User\_TriggerTransmit>() which is called by [CanIf](#page-12-1) shall be configured for [CanIf](#page-12-1) by parameter [CanIfTxPduUserTriggerTransmitName](#page-169-0) (see

Note: If [CanIfTxPduTriggerTransmit](#page-167-2) is not specified or FALSE, no upper layer modules have to be configured for *Trigger Transmit*. Therefore, <User\_Trigger-Transmit>() will not be called and [CanIfTxPduUserTxConfirmationUL](#page-170-0) as well

**[SWS\_CANIF\_00890]** dConfiguration of <User\_TriggerTransmit>(): If [CanI](#page-170-0)[fTxPduUserTxConfirmationUL](#page-170-0) is set to PDUR, [CanIfTxPduUserTrigger-](#page-169-0)

**[SWS\_CANIF\_00891]** dConfiguration of <User\_TriggerTransmit>(): If [CanI](#page-170-0)[fTxPduUserTxConfirmationUL](#page-170-0) is set to CDD, the name of the API <User\_TriggerTransmit>() has to be configured via parameter [CanIfTxPduUserTrigger-](#page-169-0)

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

Note: This callback service is called by [CanIf](#page-12-1) and implemented in the corresponding

Note: This type of confirmation callback service is mainly designed for [PduR](#page-12-6), [CanNm](#page-12-7),

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

upper layer module. It is called in case of a *transmit confirmation* of [CanDrv](#page-12-5).

Note: Parameter TxPduId is derived from <User> configuration.

as [CanIfTxPduUserTriggerTransmitName](#page-169-0) need not to be configured.

[TransmitName](#page-169-0) must be PduR\_CanIfTriggerTransmit.c*()*

PduIdType TxPduId, Std\_ReturnType result

failure to transmit a PDU.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

[CanIfTxPduUserTriggerTransmitName](#page-169-0)).c*()*

[TransmitName](#page-169-0).c*()*

<span id="page-114-1"></span>**[SWS\_CANIF\_00011]** d

<span id="page-114-0"></span>**8.6.3.2 <User\_TxConfirmation>**

*Service Name* <User\_TxConfirmation>

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* configurable

and [CanTp](#page-12-8), but not exclusive.

c*()*

115 of 210

*Syntax* void <User\_TxConfirmation> **(**

**)**

Note: The call context of <User\_TxConfirmation>() is either on interrupt level

**[SWS\_CANIF\_00438]** dConfiguration of <User\_TxConfirmation>(): The upper layer module, which provides this callback service, has to be configured by [CanI](#page-170-0)[fTxPduUserTxConfirmationUL](#page-170-0). If no upper layer modules are configured for *transmit confirmation* using <User\_TxConfirmation>(), no *transmit confirmation* is ex-

**[SWS\_CANIF\_00542]** dConfiguration of <User\_TxConfirmation>(): The name of the API <User\_TxConfirmation>() which is called by [CanIf](#page-12-1) shall be configured

Note: If *transmit confirmations* are not necessary or no upper layer modules are configured for *transmit confirmations* and thus <User\_TxConfirmation>() shall not be called, [CanIfTxPduUserTxConfirmationUL](#page-170-0) and [CanIfTxPduUserTxConfir-](#page-169-1)

**[SWS\_CANIF\_00439]** dConfiguration of <User\_TxConfirmation>(): If [CanIfTx-](#page-170-0)[PduUserTxConfirmationUL](#page-170-0) is set to PDUR, [CanIfTxPduUserTxConfirmation-](#page-169-1)

**[SWS\_CANIF\_00543]** dConfiguration of <User\_TxConfirmation>(): If [CanIfTx-](#page-170-0)[PduUserTxConfirmationUL](#page-170-0) is set to CAN\_NM, [CanIfTxPduUserTxConfirma-](#page-169-1)

If at least one [CanIf](#page-12-1) Tx [L-SDU](#page-12-3) is configured with CanNm\_TxConfirmation(), which means [CanIfTxPduUserTxConfirmationUL](#page-170-0) equals CAN\_NM, the [CanNm](#page-12-7) configuration parameter CANNM\_IMMEDIATE\_TXCONF\_ENABLED must be set to FALSE (for [CanNm](#page-12-7) related details see [\[4,](#page-14-5) Specification of CAN Network Management],

**[SWS\_CANIF\_00858]** dConfiguration of <User\_TxConfirmation>(): If [CanIfTx-](#page-170-0)[PduUserTxConfirmationUL](#page-170-0) is set to J1939NM, [CanIfTxPduUserTxConfirma-](#page-169-1)

**[SWS\_CANIF\_00544]** dConfiguration of <User\_TxConfirmation>(): If [CanIfTx-](#page-170-0)[PduUserTxConfirmationUL](#page-170-0) is set to J1939TP, [CanIfTxPduUserTxConfirma-](#page-169-1)

**[SWS\_CANIF\_00550]** dConfiguration of <User\_TxConfirmation>(): If [CanIfTx-](#page-170-0)[PduUserTxConfirmationUL](#page-170-0) is set to CAN\_TP, [CanIfTxPduUserTxConfirma-](#page-169-1)

**[SWS\_CANIF\_00556]** dConfiguration of <User\_TxConfirmation>(): If [CanIfTx-](#page-170-0)[PduUserTxConfirmationUL](#page-170-0) is set to XCP, [CanIfTxPduUserTxConfirmation-](#page-169-1)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

for [CanIf](#page-12-1) by parameter [CanIfTxPduUserTxConfirmationName](#page-169-1).c*()*

(interrupt mode) or on task level (polling mode).

[mationName](#page-169-1) need not to be configured.

Hint (Dependency to another module):

[SWS\_CANNM\_00284]).

116 of 210

[Name](#page-169-1) must be PduR\_CanIfTxConfirmation.c*()*

[tionName](#page-169-1) must be CanNm\_TxConfirmation.c*()*

[tionName](#page-169-1) must be J1939Nm\_TxConfirmation.c*()*

[tionName](#page-169-1) must be J1939Tp\_TxConfirmation.c*()*

[tionName](#page-169-1) must be CanTp\_TxConfirmation.c*()*

[Name](#page-169-1) must be Xcp\_CanIfTxConfirmation.c*()*

ecuted.c*()*

**[SWS\_CANIF\_00551]** dConfiguration of <User\_TxConfirmation>(): If [CanIfTx-](#page-170-0)[PduUserTxConfirmationUL](#page-170-0) is set to CDD, the name of the API <User\_TxConfirmation>() has to be configured via parameter [CanIfTxPduUserTxConfir-](#page-169-1)

**[SWS\_CANIF\_00879]** dConfiguration of <User\_TxConfirmation>(): If [CanIfTx-](#page-170-0)[PduUserTxConfirmationUL](#page-170-0) is set to CAN\_TSYN, [CanIfTxPduUserTxConfirma-](#page-169-1)

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

Document ID 12: AUTOSAR\_SWS\_CANInterface

[tionName](#page-169-1) must be CanTSyn\_TxConfirmation.c*()*

[mationName](#page-169-1).c*()*

<span id="page-116-0"></span>**8.6.3.3 <User\_RxIndication>**

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Can\\_01003\)](#page-25-17)*

<PduInfoPtr> is valid.

117 of 210

*Available via* configurable

*Service Name* <User\_RxIndication>

*Syntax* void <User\_RxIndication> **(**

**)**

PduIdType RxPduId,

*Parameters (in)* RxPduId ID of the received PDU.

module after passing all filters and validation checks.

[CanIfRxPduUserRxIndicationUL](#page-177-0)).

*rupt mode*) or on task level (*polling mode*).

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

const PduInfoType**\*** PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

Note: This service indicates a successful *reception* of an *L-SDU* to the upper layer

Note: This callback service is called by [CanIf](#page-12-1) and implemented in the configured upper layer module (e.g. [PduR](#page-12-6), [CanNm](#page-12-7), [CanTp](#page-12-8), etc.) if configured accordingly (see

Note: Until <User\_RxIndication>() returns, [CanIf](#page-12-1) will not access <PduInfoPtr>. The <PduInfoPtr> is only valid and can be used by upper layers, until the indication returns. [CanIf](#page-12-1) guarantees that the number of configured bytes for this

Note: The call context of <User\_RxIndication>() is either on interrupt level (*inter-*

— AUTOSAR CONFIDENTIAL —

<span id="page-116-1"></span>**[SWS\_CANIF\_00012]** d

**[SWS\_CANIF\_00441]** dConfiguration of <User\_RxIndication>(): The upper layer module, which provides this callback service, has to be configured by [CanIfRxPdu-](#page-177-0)

**[SWS\_CANIF\_00552]** dConfiguration of <User\_RxIndication>(): The name of the API <User\_RxIndication>() which will be called by [CanIf](#page-12-1) shall be configured

Note: If *receive indications* are not necessary or no upper layer modules are configured for *receive indications* and thus <User\_RxIndication>() shall not be called, [Can-](#page-177-0)[IfRxPduUserRxIndicationUL](#page-177-0) and [CanIfRxPduUserRxIndicationName](#page-177-1) need

**[SWS\_CANIF\_00442]** dConfiguration of <User\_RxIndication>(): If [CanIfRxP](#page-177-0)[duUserRxIndicationUL](#page-177-0) is set to PDUR, [CanIfRxPduUserRxIndicationName](#page-177-1)

**[SWS\_CANIF\_00445]** dConfiguration of <User\_RxIndication>(): If [CanIfRxP](#page-177-0)[duUserRxIndicationUL](#page-177-0) is set to CAN\_NM, [CanIfRxPduUserRxIndicationName](#page-177-1)

The value passed to CanNm via the API parameter CanNmRxPduId refers to the CanNm channel handle within the CanNm module (for [CanNm](#page-12-7) related details see [\[4,](#page-14-5) Specifica-

**[SWS\_CANIF\_00859]** dConfiguration of <User\_RxIndication>(): If [CanIfRxP](#page-177-0)[duUserRxIndicationUL](#page-177-0) is set to J1939NM, [CanIfRxPduUserRxIndication-](#page-177-1)

**[SWS\_CANIF\_00448]** dConfiguration of <User\_RxIndication>(): If [CanIfRxP](#page-177-0)[duUserRxIndicationUL](#page-177-0) is set to CAN\_TP, [CanIfRxPduUserRxIndicationName](#page-177-1)

**[SWS\_CANIF\_00554]** dConfiguration of <User\_RxIndication>(): If [CanIfRxP](#page-177-0)[duUserRxIndicationUL](#page-177-0) is set to J1939TP, [CanIfRxPduUserRxIndication-](#page-177-1)

**[SWS\_CANIF\_00555]** dConfiguration of <User\_RxIndication>(): If [CanIfRx-](#page-177-0)[PduUserRxIndicationUL](#page-177-0) is set to XCP, [CanIfRxPduUserRxIndicationName](#page-177-1)

**[SWS\_CANIF\_00557]** dConfiguration of <User\_RxIndication>(): If [CanIfRxP](#page-177-0)[duUserRxIndicationUL](#page-177-0) is set to CDD the name of the API has to be configured via

**[SWS\_CANIF\_00880]** dConfiguration of <User\_RxIndication>(): If [CanIfRxP](#page-177-0)[duUserRxIndicationUL](#page-177-0) is set to CAN\_TSYN, [CanIfRxPduUserRxIndication-](#page-177-1)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

for [CanIf](#page-12-1) by parameter [CanIfRxPduUserRxIndicationName](#page-177-1).c*()*

[UserRxIndicationUL](#page-177-0).c*()*

not to be configured.

must be PduR\_CanIfRxIndication.c*()*

must be CanNm\_RxIndication.c*()*

tion of CAN Network Management]).

must be CanTp\_RxIndication.c*()*

[Name](#page-177-1) must be J1939Nm\_RxIndication.c*()*

[Name](#page-177-1) must be J1939Tp\_RxIndication.c*()*

[Name](#page-177-1) must be CanTSyn\_RxIndication.c*()*

118 of 210

parameter [CanIfRxPduUserRxIndicationName](#page-177-1).c*()*

must be Xcp\_CanIfRxIndication.c*()*

<span id="page-118-0"></span>**8.6.3.4 <User\_ValidateWakeupEvent>**

*Service Name* <User\_ValidateWakeupEvent>

**)**

*Syntax* void <User\_ValidateWakeupEvent> **(**

*Sync/Async* (defined within providing upper layer module) *Reentrancy* (defined within providing upper layer module)

*ager* module (see [\[13,](#page-14-14) Specification of ECU State Manager]).

level (interrupt mode) or on task level (polling mode).

[IfDispatchUserValidateWakeupEventUL](#page-189-0), but:

[pEventUL](#page-189-0) is not configurable.

EcuM\_WakeupSourceType sources

*Parameters (in)* sources Validated CAN wakeup events. Every CAN controller or CAN

*Description* This service indicates if a wake up event initiated from the wake up source (CAN controller or

Note: This callback service is mainly implemented in and used by the *ECU State Man-*

Note: The [CanIf](#page-12-1) calls this callback service. It is implemented by the configured upper layer module. It is called only during the call of [CanIf\\_CheckValidation\(\)](#page-91-3) if a first CAN L-PDU reception event after a wake up event has been occurred at the

Note: The call context of <User\_ValidateWakeupEvent>() is either on interrupt

Note: The callback service <User\_ValidateWakeupEvent>() is in general re-

**[SWS\_CANIF\_00659]** dConfiguration of <User\_ValidateWakeupEvent>(): If no validation is needed, this API can be omitted by disabling [CanIfPublicWake-](#page-157-0)

**[SWS\_CANIF\_00456]** dConfiguration of <User\_ValidateWakeupEvent>(): The upper layer module which provides this callback service has to be configured by [Can-](#page-189-0)

• If no upper layer modules are configured for wake up notification using <User\_- ValidateWakeupEvent>(), no wake up notification needs to be configured. [CanIfDispatchUserValidateWakeupEventUL](#page-189-0) needs not to be configured.

• If wake up is not supported ([CanIfCtrlWakeupSupport](#page-192-1) and [CanIfTr](#page-197-1)[cvWakeupSupport](#page-197-1) equal FALSE, [CanIfDispatchUserValidateWakeu-](#page-189-0)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

entrant for multiple CAN Controller usage, but not for the same CAN Controller

transceiver can be a separate wakeup source.

transceiver) after a former request to the CAN Driver or CAN Transceiver Driver module is valid.

**[SWS\_CANIF\_00532]** d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* configurable

corresponding [CAN Controller](#page-12-2).

[upCheckValidSupport](#page-157-0).c*()*

c*()*

c*()*

119 of 210

**[SWS\_CANIF\_00563]** dConfiguration of <User\_ValidateWakeupEvent>(): If [CanIfDispatchUserValidateWakeupEventUL](#page-189-0) is set to ECUM, [CanIfDis](#page-189-1)[patchUserValidateWakeupEventName](#page-189-1) must be EcuM\_ValidateWakeu-

**[SWS\_CANIF\_00564]** dConfiguration of <User\_ValidateWakeupEvent>(): If [CanIfDispatchUserValidateWakeupEventUL](#page-189-0) is set to CDD the name of the API has to be configured via parameter [CanIfDispatchUserValidateWakeupEvent-](#page-189-1)

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Description* This service indicates a bus-off event to the corresponding upper layer module (mainly the CAN

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: This callback service is called by [CanIf](#page-12-1) and implemented by the configured upper layer module. It is called in case of a *BusOff notification* via [CanIf\\_Controller-](#page-103-2)[BusOff\(\)](#page-103-2) of the [CanDrv](#page-12-5). The delivered parameter ControllerId of the service

Note: The call context of <User\_ControllerBusOff>() is either on interrupt level

Note: The callback service <User\_ControllerBusOff>() is in general re-entrant

Note: Before re-initialization/restart during *BusOff recovery* is executed <User\_ControllerBusOff>() is performed only once in case of multiple *BusOff events* at [CAN](#page-12-2)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

for multiple [CAN Controller](#page-12-2) usage, but not for the same [CAN Controller](#page-12-2).

[CanIf\\_ControllerBusOff\(\)](#page-103-2) is passed to the upper layer module.

controller, at which a BusOff occurred.

pEvent.c*()*

[Name](#page-189-1).c*()*

<span id="page-119-0"></span>**8.6.3.5 <User\_ControllerBusOff>**

*Service Name* <User\_ControllerBusOff>

**)**

*Syntax* void <User\_ControllerBusOff> **(**

*Sync/Async* (defined within providing upper layer module) *Reentrancy* (defined within providing upper layer module)

uint8 ControllerId

State Manager module).

<span id="page-119-1"></span>**[SWS\_CANIF\_00014]** d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* configurable

Specification of CAN State Manager]).

(*interrupt mode*) or on task level (*polling mode*).

c*[\(SRS\\_Can\\_01029\)](#page-25-18)*

[Controller](#page-12-2).

120 of 210

**Configuration of <User\_ControllerBusOff>()**

[sOffName](#page-185-0) must be CanSM\_ControllerBusOff.c*()*

ured via parameter [CanIfDispatchUserCtrlBusOffName](#page-185-0).c*()*

[patchUserCtrlBusOffUL](#page-186-0).c*()*

[CanIf\\_ControllerBusOff\(\)](#page-103-2).c*()*

<span id="page-120-0"></span>**8.6.3.6 <User\_ConfirmPnAvailability>**

*Service Name* <User\_ConfirmPnAvailability>

**)**

*Syntax* void <User\_ConfirmPnAvailability> **(**

*Sync/Async* (defined within providing upper layer module) *Reentrancy* (defined within providing upper layer module)

level (interrupt mode) or on task level (polling mode).

uint8 TransceiverId

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

*Description* This service indicates that the CAN transceiver is running in PN communication mode.

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: The call context of <User\_ConfirmPnAvailability>() is either on interrupt

— AUTOSAR CONFIDENTIAL —

transceiver, which was checked for PN availability.

Document ID 12: AUTOSAR\_SWS\_CANInterface

**[SWS\_CANIF\_00821]** d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

121 of 210

*Available via* configurable

Specification of CAN State Manager]).

**[SWS\_CANIF\_00450]** dConfiguration of <User\_ControllerBusOff>(): The upper layer module which provides this callback service has to be configured by [CanIfDis-](#page-186-0)

**[SWS\_CANIF\_00558]** dConfiguration of <User\_ControllerBusOff>(): The name of the API <User\_ControllerBusOff>() which will be called by CanIf shall be configured for CanIf by parameter [CanIfDispatchUserCtrlBusOffName](#page-185-0).c*()*

**[SWS\_CANIF\_00524]** dConfiguration of <User\_ControllerBusOff>(): At least one upper layer module and hence an API of <User\_ControllerBusOff>() has mandatorily to be configured, which CanIf can call in case of an occurred call of

<span id="page-120-1"></span>**[SWS\_CANIF\_00559]** dConfiguration of <User\_ControllerBusOff>(): If [Can-](#page-186-0)[IfDispatchUserCtrlBusOffUL](#page-186-0) is set to CAN\_SM, [CanIfDispatchUserCtrlBu-](#page-185-0)

<span id="page-120-2"></span>**[SWS\_CANIF\_00560]** dConfiguration of <User\_ControllerBusOff>(): If [Can-](#page-186-0)[IfDispatchUserCtrlBusOffUL](#page-186-0) is set to CDD the name of the API has to be config-

Note: The callback service <User\_ConfirmPnAvailability>() is in general re-

**[SWS\_CANIF\_00823]** dConfiguration of <User\_ConfirmPnAvailability>(): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00753\]](#page-104-2)), has to be configurable by [CanIfDispatchUserConfirmPnAvailabilityUL](#page-185-1) if [CanIfPublicPn-](#page-154-2)

**[SWS\_CANIF\_00824]** dConfiguration of <User\_ConfirmPnAvailability>() : The name of <User\_ConfirmPnAvailability>() shall be configurable by [CanIfDispatchUserConfirmPnAvailabilityName](#page-184-0) if [CanIfPublicPnSup-](#page-154-2)

**[SWS\_CANIF\_00825]** dConfiguration of <User\_ConfirmPnAvailability>(): It shall be configurable by [CanIfPublicPnSupport](#page-154-2), if [CanIf](#page-12-1) supports this service (

**[SWS\_CANIF\_00826]** dConfiguration of <User\_ConfirmPnAvailability>(): If [CanIfDispatchUserConfirmPnAvailabilityUL](#page-185-1) is set to CAN\_SM, [CanIfDis](#page-184-0)[patchUserConfirmPnAvailabilityName](#page-184-0) must be CanSM\_ConfirmPnAvail-

**[SWS\_CANIF\_00827]** dConfiguration of <User\_ConfirmPnAvailability>(): If [CanIfDispatchUserConfirmPnAvailabilityUL](#page-185-1) is set to CDD, the name of the service has to be configurable via parameter [CanIfDispatchUserConfirmP-](#page-184-0)

*Parameters (in)* TransceiverId Abstracted CanIf TransceiverId, for which this function was called.

*Description* This service indicates that the CAN transceiver has cleared the WufFlag. This function is called

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

entrant for multiple CAN Controller usage, but not for the same CAN Controller

[Support](#page-154-2) equals True.c*()*

[port](#page-154-2) equals True.c*()*

[nAvailabilityName](#page-184-0).c*()*

**[SWS\_CANIF\_00788]** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* configurable

c*()*

122 of 210

*Parameters (inout)* None *Parameters (out)* None *Return value* None

ability.c*()*

False: not supported, True: supported)c*()*

<span id="page-121-0"></span>**8.6.3.7 <User\_ClearTrcvWufFlagIndication>**

*Service Name* <User\_ClearTrcvWufFlagIndication>

**)**

*Syntax* void <User\_ClearTrcvWufFlagIndication> **(** uint8 TransceiverId

in CanIf\_ClearTrcvWufFlagIndication.

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: The call context of <User\_ClearTrcvWufFlagIndication>() is either on

Note: The callback service <User\_ClearTrcvWufFlagIndication>() is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

**[SWS\_CANIF\_00794]** dConfiguration of <User\_ClearTrcvWufFlagIndication> (): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00757\]](#page-105-2)), has to be configurable by [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-184-1) if [Can-](#page-154-2)

**[SWS\_CANIF\_00795]** dConfiguration of <User\_ClearTrcvWufFlagIndication> (): The name of <User\_ClearTrcvWufFlagIndication>() shall be configurable by [CanIfDispatchUserClearTrcvWufFlagIndicationName](#page-183-0) if [CanIf-](#page-154-2)

**[SWS\_CANIF\_00796]** dConfiguration of <User\_ClearTrcvWufFlagIndication> (): It shall be configurable by [CanIfPublicPnSupport](#page-154-2), if [CanIf](#page-12-1) supports this ser-

**[SWS\_CANIF\_00797]** dConfiguration of <User\_ClearTrcvWufFlagIndication> (): If [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-184-1) is set to CAN\_SM, [CanIfDispatchUserClearTrcvWufFlagIndicationName](#page-183-0) must be CanSM\_-

**[SWS\_CANIF\_00798]** dConfiguration of <User\_ClearTrcvWufFlagIndication> (): If [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-184-1) is set to CDD, the name of the service has to be configurable via parameter [CanIfDispatchUser-](#page-183-0)

*Parameters (in)* TransceiverId Abstracted CanIf TransceiverId, for which this function was called.

5

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

interrupt level (interrupt mode) or on task level (polling mode).

Specification of CAN State Manager]).

[IfPublicPnSupport](#page-154-2) equals True.c*()*

[PublicPnSupport](#page-154-2) equals True.c*()*

ClearTrcvWufFlagIndication.c*()*

**[SWS\_CANIF\_00814]** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

123 of 210

[ClearTrcvWufFlagIndicationName](#page-183-0).c*()*

<span id="page-122-0"></span>**8.6.3.8 <User\_CheckTrcvWakeFlagIndication>**

*Service Name* <User\_CheckTrcvWakeFlagIndication>

**)**

*Syntax* void <User\_CheckTrcvWakeFlagIndication> **(** uint8 TransceiverId

vice (False: not supported, True: supported)c*()*

4

*Description* This service indicates that the wake up flag in the CAN transceiver is set. This function is called

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: The call context of <User\_CheckTrcvWakeFlagIndication>() is either on

Note: The callback service <User\_CheckTrcvWakeFlagIndication>() is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

**[SWS\_CANIF\_00800]** dConfiguration of <User\_CheckTrcvWakeFlagIndication>(): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00759\]](#page-106-3)), has to be configurable by [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-182-0) if

**[SWS\_CANIF\_00801]** dConfiguration of <User\_CheckTrcvWakeFlagIndication>(): The name of <User\_CheckTrcvWakeFlagIndication>() shall be configurable by [CanIfDispatchUserCheckTrcvWakeFlagIndicationName](#page-182-1) if [Can-](#page-154-2)

**[SWS\_CANIF\_00802]** dConfiguration of <User\_CheckTrcvWakeFlagIndication>(): It shall be configurable by [CanIfPublicPnSupport](#page-154-2), if [CanIf](#page-12-1) supports

**[SWS\_CANIF\_00803]** dConfiguration of <User\_CheckTrcvWakeFlagIndication>(): If [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-182-0) is set to CAN\_SM, [CanIfDispatchUserCheckTrcvWakeFlagIndicationName](#page-182-1) must be

**[SWS\_CANIF\_00804]** dConfiguration of <User\_CheckTrcvWakeFlagIndication>(): If [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-182-0) is set to CDD, the name of the service has to be configurable via parameter [CanIfDis-](#page-182-1)

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

in CanIf\_CheckTrcvWakeFlagIndication.

interrupt level (interrupt mode) or on task level (polling mode).

*Parameters (out)* None *Return value* None

c*()*

*Available via* configurable

Specification of CAN State Manager]).

[CanIfPublicPnSupport](#page-154-2) equals True.c*()*

[IfPublicPnSupport](#page-154-2) equals True.c*()*

this service (False: not supported, True: supported)c*()*

CanSM\_CheckTransceiverWakeFlagIndication.c*()*

[patchUserCheckTrcvWakeFlagIndicationName](#page-182-1).c*()*

<span id="page-123-0"></span>**8.6.3.9 <User\_ControllerModeIndication>**

**[SWS\_CANIF\_00687]** d

124 of 210

*Service Name* <User\_ControllerModeIndication>

**)**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* configurable

Specification of CAN State Manager]).

*Parameters (in)*

(polling mode).

125 of 210

c*()*

*Syntax* void <User\_ControllerModeIndication> **(** uint8 ControllerId,

Note: The upper layer module provides the Service ID.

[CanIfDispatchUserCtrlModeIndicationUL](#page-187-0).c*()*

<span id="page-124-0"></span>[CanIfDispatchUserCtrlModeIndicationUL](#page-187-0).c*()*

Can\_ControllerStateType ControllerMode

ControllerMode Notified CAN controller mode

(mainly the CAN State Manager module).

ControllerMode of <User\_ControllerModeIndication>().

Note: For different upper layer users different service names shall be used.

*Description* This service indicates a CAN controller state transition to the corresponding upper layer module

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: The [CanIf](#page-12-1) calls this callback service. It is implemented by the configured upper layer module. It is called in case of a *state transition notification* via [CanIf\\_-](#page-107-1) [ControllerModeIndication\(\)](#page-107-1) of the [CanDrv](#page-12-5). The delivered parameter ControllerId of the service [CanIf\\_ControllerModeIndication\(\)](#page-107-1) is passed to the upper layer module. The delivered parameter ControllerMode of the service [CanIf\\_ControllerModeIndication\(\)](#page-107-1) is mapped to the appropriate parameter

Note: The call context of <User\_ControllerModeIndication>() is on task level

Note: The callback service <User\_ControllerModeIndication>() is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

**[SWS\_CANIF\_00689]** dConfiguration of <User\_ControllerModeIndication>() : The upper layer module which provides this callback service has to be configured by

**[SWS\_CANIF\_00690]** dConfiguration of <User\_ControllerModeIndication>() : The name of <User\_ControllerModeIndication>() which is called by [CanIf](#page-12-1) shall be configured for [CanIf](#page-12-1) by parameter [CanIfDispatchUserCtrlModeIndi](#page-186-1)[cationName](#page-186-1). This is only necessary if *state transition notifications* are configured via

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller, at which a controller state transition occurred.

**[SWS\_CANIF\_00691]** dConfiguration of <User\_ControllerModeIndication>() : If [CanIfDispatchUserCtrlModeIndicationUL](#page-187-0) is set to CAN\_SM, [CanIfDis](#page-186-1)[patchUserCtrlModeIndicationName](#page-186-1) must be CanSM\_ControllerModeIndi-

<span id="page-125-1"></span>**[SWS\_CANIF\_00692]** dConfiguration of <User\_ControllerModeIndication>() : If [CanIfDispatchUserCtrlModeIndicationUL](#page-187-0) is set to CDD the name of the function has to be configured via parameter [CanIfDispatchUserCtrlModeIndi-](#page-186-1)

cation.c*()*

[cationName](#page-186-1).c*()*

*Parameters (in)*

c*()*

**[SWS\_CANIF\_00693]** d

<span id="page-125-0"></span>**8.6.3.10 <User\_TrcvModeIndication>**

*Service Name* <User\_TrcvModeIndication>

**)**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* configurable

eIndication>().

126 of 210

Specification of CAN State Manager]).

*Syntax* void <User\_TrcvModeIndication> **(**

Note: The upper layer module provides the Service ID.

uint8 TransceiverId,

CanTrcv\_TrcvModeType TransceiverMode

TransceiverMode Notified CAN transceiver mode

*Description* This service indicates a CAN transceiver state transition to the corresponding upper layer module (mainly the CAN State Manager module).

Note: This callback service is mainly implemented in and used by [CanSm](#page-12-9) (see [\[3,](#page-14-4)

Note: The [CanIf](#page-12-1) calls this callback service. It is implemented by the configured upper layer module. It is called in case of a *state transition notification* via [CanIf\\_TrcvMod](#page-107-2)[eIndication\(\)](#page-107-2) of the [CanTrcv](#page-12-14). The delivered parameter Transceiver of the service [CanIf\\_TrcvModeIndication\(\)](#page-107-2) is mapped (as configured) to the appropriate parameter TransceiverId which will be passed to the upper layer module. The delivered parameter TransceiverMode of the service [CanIf\\_TrcvModeIndication](#page-107-2) [\(\)](#page-107-2) is mapped to the appropriate parameter TransceiverMode of <User\_TrcvMod-

— AUTOSAR CONFIDENTIAL —

Note: For different upper layer users different service names shall be used.

TransceiverId Abstracted CanIf TransceiverId which is assigned to a CAN

transceiver, at which a transceiver state transition occurred.

Document ID 12: AUTOSAR\_SWS\_CANInterface

**[SWS\_CANIF\_00694]** dCaveats of <User\_TrcvModeIndication>():

• This callback service is in general re-entrant for multiple [CAN Transceiver](#page-12-14) us-

**[SWS\_CANIF\_00695]** dConfiguration of <User\_TrcvModeIndication>(): The upper layer module which provides this callback service has to be configured by [Can-](#page-188-0)

• If no upper layer modules are configured for *transceiver mode indications* using <User\_TrcvModeIndication>(), no *transceiver mode indication* needs to be configured. [CanIfDispatchUserTrcvModeIndicationUL](#page-188-0) needs not to be

• If transceivers are not supported ([CanIfTrcvDrvCfg](#page-195-1) is not configured, [Can-](#page-188-0)

If no upper layer modules are configured for *state transition notifications* using <User\_TrcvModeIndication>(), no *state transition notification* needs to be con-

**[SWS\_CANIF\_00696]** dConfiguration of <User\_TrcvModeIndication>(): The name of <User\_TrcvModeIndication>() which will be called by [CanIf](#page-12-1) shall be configured for [CanIf](#page-12-1) by parameter [CanIfDispatchUserTrcvModeIndication-](#page-187-1)[Name](#page-187-1). This is only necessary if *state transition notifications* are configured via [Can-](#page-188-0)

<span id="page-126-0"></span>**[SWS\_CANIF\_00697]** dConfiguration of <User\_TrcvModeIndication>(): If [CanIfDispatchUserTrcvModeIndicationUL](#page-188-0) is set to CAN\_SM, [CanIfDis](#page-187-1)[patchUserTrcvModeIndicationName](#page-187-1) must be CanSM\_TransceiverMod-

**[SWS\_CANIF\_00698]** dConfiguration of <User\_TrcvModeIndication>(): If [Can-](#page-188-0)[IfDispatchUserTrcvModeIndicationUL](#page-188-0) is set to CDD the name of the API has to be configured via parameter [CanIfDispatchUserTrcvModeIndicationName](#page-187-1).c

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

[IfDispatchUserTrcvModeIndicationUL](#page-188-0) is not configurable.

• The [CanTrcv](#page-12-14) must be initialized after *Power ON*.

age, but not for the same [CAN Transceiver](#page-12-14).

[IfDispatchUserTrcvModeIndicationUL](#page-188-0), but:

[IfDispatchUserTrcvModeIndicationUL](#page-188-0).c*()*

c*()*

c*()*

*()*

127 of 210

figured.

<span id="page-126-1"></span>eIndication.c*()*

configured.

• The call context is either on task level (*polling mode*).

<span id="page-127-0"></span>**9 Sequence diagrams**

CanIf User «module»

[CAN controller hardware object is free]

[CAN controller hardware object is busy]

**E\_OK from Can\_Write**

**CAN\_BUSY from Can\_Write**

**service**

**service**

128 of 210

alt CAN Controller

SchM

CanIf\_Transmit()

**Activity Description**

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

<span id="page-127-1"></span>**9.1 Transmit request (single CAN Driver)**

The following sequence diagrams show the interactions between [CanIf](#page-12-1) and [CanDrv](#page-12-5).

«module» CanIf

const Can\_PduType\*)

Can\_Write()

Can\_Write()

**Figure 9.1: Transmission request with a single CAN Driver**

**Transmission request** The upper layer initiates a transmit request via the service

**Start transmission** [CanIf\\_Transmit\(\)](#page-77-3) requests a transmission and calls the

**Hardware request** Can\_Write() writes all [L-PDU](#page-12-4) data in the [CAN Hardware](#page-12-22) (if it is

returns CAN\_BUSY to [CanIf](#page-12-1). **Copying into the buffer** The [L-PDU](#page-12-4) of the rejected transmit request will be inserted in the

— AUTOSAR CONFIDENTIAL —

**E\_OK from [CanIf](#page-12-1)** [CanIf\\_Transmit\(\)](#page-77-3) returns E\_OK to the upper layer.

\*SduDataPtr.

the [HTH](#page-12-17).

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Insert L-PDU in transmit buffer()

[CanIf\\_Transmit\(\)](#page-77-3). The parameter CanTxPduId identifies the

The second parameter \*PduInfoPtr is a pointer on the structure

[CanDrv](#page-12-5) service Can\_Write() with corresponding processing of

If [CanDrv](#page-12-5) detects, there are no free hardware objects available, it

Document ID 12: AUTOSAR\_SWS\_CANInterface

transmit buffer of [CanIf](#page-12-1) until the next transmit confirmation.

requested [L-SDU](#page-12-3). The service performs following steps:

• definition of the [CAN Controller](#page-12-2) to be used

with transmit [L-SDU](#page-12-3) related data such as SduLength and

free) and sets the hardware request for transmission.

Can\_Write() returns E\_OK to [CanIf\\_Transmit\(\)](#page-77-3).

• validation of the input parameter

«module» Can

AUTOSAR CP R19-11

«Peripheral» CanController

Copy L-PDU into CAN Hardware() Copy L-PDU into CAN Hardware()

Can\_99\_Ext2: Can

<span id="page-128-0"></span>**9.2 Transmit request (multiple CAN Drivers)**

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

129 of 210

CanIf\_Transmit()

AUTOSAR CP R19-11

Copy L-PDU in CAN Hardware B()

Document ID 12: AUTOSAR\_SWS\_CANInterface

Copy L-PDU in CAN Hardware B()

«Peripheral» CanController B: CanController

**Activity Description**

**E\_OK from Can\_Write**

**CAN\_BUSY from Can\_Write**

Second transmit request:

**E\_OK from Can\_Write**

**CAN\_BUSY from Can\_Write**

**service**

**service**

130 of 210

**Activity Description**

**service**

**service**

**Transmission request A** The upper layer initiates a transmit request via the service

Can\_99\_Ext1)

**Start transmission** [CanIf\\_Transmit\(\)](#page-77-3) requests a transmission and calls the

**Hardware request** Can\_Write\_99\_Ext1() writes all [L-PDU](#page-12-4) data in the [CAN](#page-12-22)

request for transmission.

**E\_OK from [CanIf](#page-12-1)** [CanIf\\_Transmit\(\)](#page-77-3) returns E\_OK to the upper layer.

**Transmission request B** The upper layer initiates a transmit request via the service

Can\_99\_Ext2)

**Start transmission** [CanIf\\_Transmit\(\)](#page-77-3) starts a transmission and calls the [CanDrv](#page-12-5)

**Copying into the buffer** The [L-PDU](#page-12-4) of the rejected transmit request will be inserted in the

— AUTOSAR CONFIDENTIAL —

**Hardware request** Can\_Write\_99\_Ext2() writes all [L-PDU](#page-12-4) data in the [CAN](#page-12-22)

request for transmission.

**E\_OK from [CanIf](#page-12-1)** [CanIf\\_Transmit\(\)](#page-77-3) returns E\_OK to the upper layer.

corresponding processing of the [HTH](#page-12-17).

\*SduDataPtr.

**Copying into the buffer** The [L-PDU](#page-12-4) of the rejected transmit request will be inserted in the

corresponding processing of the [HTH](#page-12-17).

\*SduDataPtr.

[CanIf\\_Transmit\(\)](#page-77-3). The parameter CanTxPduId identifies the

• definition of the [CAN Controller](#page-12-2) to be used (here:

with transmit [L-SDU](#page-12-3) related data such as SduLength and

[CanDrv](#page-12-5) Can\_99\_Ext1 service Can\_Write\_99\_Ext1() with

[Hardware](#page-12-22) of Controller A (if it is free) and sets the hardware

If [CanDrv](#page-12-5) Can\_99\_Ext1 detects, there are no free hardware

transmit buffers of [CanIf](#page-12-1) until the next transmit confirmation.

[CanIf\\_Transmit\(\)](#page-77-3). The parameter CanTxPduId identifies the

• definition of the [CAN Controller](#page-12-2) to be used (here:

with transmit [L-SDU](#page-12-3) related data such as SduLength and

[Hardware](#page-12-22) of Controller B (if it is free) and sets the hardware

If [CanDrv](#page-12-5) Can\_99\_Ext2 detects, there are no free hardware

transmit buffers of [CanIf](#page-12-1) until the next transmit confirmation.

Document ID 12: AUTOSAR\_SWS\_CANInterface

objects available, it returns CAN\_BUSY to [CanIf](#page-12-1).

Can\_Write\_99\_Ext2() returns E\_OK to [CanIf\\_Transmit\(\)](#page-77-3).

Can\_99\_Ext2 service Can\_Write\_99\_Ext2() with

The second parameter \*PduInfoPtr is a pointer on the structure

requested [L-SDU](#page-12-3). The service performs following steps:

• validation of the input parameter

objects available, it returns CAN\_BUSY to [CanIf](#page-12-1).

Can\_Write\_99\_Ext1() returns E\_OK to [CanIf\\_Transmit\(\)](#page-77-3).

The second parameter \*PduInfoPtr is a pointer on the structure

requested [L-SDU](#page-12-3). The service performs following steps:

• validation of the input parameter

Transmit Interrupt()

Document ID 12: AUTOSAR\_SWS\_CANInterface

Transmit Interrupt

()

«module» Can

the receiving [CAN Controller](#page-12-2) and triggers the transmit interrupt.

parameter CanTxPduId specifies the [L-PDU](#page-12-4) previously sent by

[CanDrv](#page-12-5) must store the all in [HTHs](#page-12-17) pending [L-PDU](#page-12-4) Ids in an array organized per [HTH](#page-12-17) to avoid new search of the [L-PDU](#page-12-4) ID for call of

<User\_TxConfirmation>(id, E\_OK). It signals a successful

<span id="page-130-0"></span>**9.3 Transmit confirmation (interrupt mode)**

<User\_TxConfirmation>(PduIdType, Std\_ReturnType)

<User\_TxConfirmation>()

**Activity Description**

131 of 210

«module» CanIf

CanIf User «Peripheral»

CanIf\_TxConfirmation()

**Figure 9.3: Transmit confirmation interrupt driven**

**Transmit interrupt** The acknowledged CAN frame signals a successful transmission to

**Confirmation to [CanIf](#page-12-1)** [CanDrv](#page-12-5) calls the service [CanIf\\_TxConfirmation\(\)](#page-100-2). The

[CanIf\\_TxConfirmation\(\)](#page-100-2). **Confirmation to upper layer** Calling of the corresponding upper layer confirmation service

[L-SDU](#page-12-3) transmission to the upper layer.

— AUTOSAR CONFIDENTIAL —

Can\_Write().

CanIf\_TxConfirmation(PduIdType)

AUTOSAR CP R19-11

CanController

Check for pending TX confirmations()

Check for pending TX confirmations()

«module» Can

CanIf\_TxConfirmation()

Can\_MainFunction\_Write() checks the underlying [CAN](#page-12-2) [Controller](#page-12-2)(s) about pending transmit confirmations of

parameter CanTxPduId specifies the [L-PDU](#page-12-4) previously sent by

[CanDrv](#page-12-5) must store the all in [HTHs](#page-12-17) pending [L-PDU](#page-12-4) Ids in an array organized per [HTH](#page-12-17) to avoid new search of the [L-PDU](#page-12-4) ID for call of

<User\_TxConfirmation>(id, E\_OK). It signals a successful

Document ID 12: AUTOSAR\_SWS\_CANInterface

CanIf\_TxConfirmation(PduIdType)

<span id="page-131-0"></span>**9.4 Transmit confirmation (polling mode)**

<User\_TxConfirmation>()

<User\_TxConfirmation>(PduIdType, Std\_ReturnType)

Can\_MainFunction\_Write()

Can\_MainFunction\_Write()

Scheduler.

Can\_Write().

**Figure 9.4: Transmit confirmation polling driven**

**Cyclic Task [CanDrv](#page-12-5)** The service Can\_MainFunction\_Write() is called by the BSW

[CanIf\\_TxConfirmation\(\)](#page-100-2). **Confirmation to upper layer** Calling of the corresponding upper layer confirmation service

[L-SDU](#page-12-3) transmission to the upper layer.

— AUTOSAR CONFIDENTIAL —

previously succeeded transmit events. **Transmit Confirmation** The acknowledged CAN frame signals a successful transmission to the sending [CAN Controller](#page-12-2). **Confirmation to [CanIf](#page-12-1)** [CanDrv](#page-12-5) calls the service [CanIf\\_TxConfirmation\(\)](#page-100-2). The

«module» CanIf

CanIf User

alt Pending Tx confirmation [Tx confirmation is pending ]

[No Tx confirmation is pending]

**Activity Description**

**Check for pending transmit**

**confirmations**

132 of 210

BSW Scheduler

loop Cyclic Task of Interface

AUTOSAR CP R19-11

«Peripheral» CanController

Write L-PDU into CAN Hardware()

Transmit Confirmation Interrupt()

Document ID 12: AUTOSAR\_SWS\_CANInterface

Write L-PDU into CAN Hardware()

Transmit Confirmation Interrupt()

«module» Can

Remove L-PDU successfully requested for transmission from transmit buffer()

CanIf\_TxConfirmation()

receiving [CAN Controller](#page-12-2) and triggers transmit interrupt.

CanTxPduId specifies the [L-PDU](#page-12-4) previously transmitted by Can\_Write(). [CanDrv](#page-12-5) must store the all in [HTHs](#page-12-17) pending [L-PDU](#page-12-4) Ids in an array organized per [HTH](#page-12-17) to avoid new search of the

In case of pending [L-PDUs](#page-12-4) in the transmit buffers the highest priority order the latest [L-PDU](#page-12-4) is requested for transmission by Can\_Write(). It signals a successful [L-PDU](#page-12-4) transmission to the upper layer. Thus Can\_Write() can be called re-entrant.

The [L-PDU](#page-12-4) pending for transmission is removed from the

Calling of the corresponding upper layer confirmation service <User\_TxConfirmation>(id, E\_OK). It signals a successful

[L-PDU](#page-12-4) ID for call of [CanIf\\_TxConfirmation\(\)](#page-100-2).

**Figure 9.5: Transmit confirmation with buffering**

**Transmit interrupt** Acknowledged CAN frame signals successful transmission to

**Confirmation to [CanIf](#page-12-1)** [CanDrv](#page-12-5) calls service [CanIf\\_TxConfirmation\(\)](#page-100-2). Parameter

**Check of transmit buffers** The transmit buffers of [CanIf](#page-12-1) checked, whether a pending [L-PDU](#page-12-4)

transmission buffers by [CanIf](#page-12-1).

[L-SDU](#page-12-3) transmission to the upper layer.

— AUTOSAR CONFIDENTIAL —

is stored or not.

Can\_HwHandleType, const Can\_PduType\*)

check transmit buffers for other pending L-PDU()

CanIf\_TxConfirmation(PduIdType)

Can\_Write()

Can\_Write(Std\_ReturnType,

<span id="page-132-0"></span>**9.5 Transmit confirmation (with buffering)**

«module» SchM

alt Transmit Buffering [Buffer is filled]

[Buffer is empty]

<User\_TxConfirmation>(PduIdType, Std\_ReturnType)

<User\_TxConfirmation>()

**Activity Description**

**Transmit request passed to**

**Remove transmitted [L-PDU](#page-12-4) from transmit buffers**

**Confirmation to the upper**

**[CanDrv](#page-12-5)**

**layer**

133 of 210

CanIf User

«module» CanIf

AUTOSAR CP R19-11

«Peripheral» CanController

<span id="page-133-0"></span>**9.6 Trigger Transmit Request**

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

«peripheral» CanController

134 of 210

AUTOSAR CP R19-11

 

«module» Can

**Activity Description**

**E\_OK from Can\_Write()**

**Queuing of transmission**

**service**

**request**

135 of 210

**CAN\_BUSY from Can\_Write() service**

**Transmission request** The upper layer initiates a transmit request via the service

**Start transmission** [CanIf\\_Transmit\(\)](#page-77-3) requests a transmission and calls the

**Trigger transmission** If the CAN hardware is free Can\_Write() requests the SDU data

returns CAN\_BUSY to [CanIf](#page-12-1).

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

confirmation.

**E\_OK from [CanIf](#page-12-1)** [CanIf\\_Transmit\(\)](#page-77-3) returns E\_OK to the upper layer.

the [HTH](#page-12-17).

[CanIf\\_Transmit\(\)](#page-77-3). The parameter CanTxPduId identifies the

The second parameter \*PduInfoPtr is a pointer to the structure with the size (SduLength) of the [L-SDU](#page-12-3) to be transmitted. The actual SDU data has not been passed by the upper layer. Hence,

[CanDrv](#page-12-5) service Can\_Write() with corresponding processing of

from [CanIf](#page-12-1) by its service [CanIf\\_TriggerTransmit\(\)](#page-99-4) passing the [L-SDUs](#page-12-3) corresponding ID and a pointer to the CAN hardware's

corresponding upper layer (CanIfUser). [CanIf](#page-12-1) passes the buffer pointer received by [CanDrv](#page-12-5). The CanIfUser finally copies the SDU data to the buffer provided by [CanIf](#page-12-1) (the CAN hardware buffer) and returns status and number of bytes effectively written.

If [CanDrv](#page-12-5) detects, there are no free hardware objects available, it

The [Transmit Request](#page-13-0) for the [L-PDU](#page-12-4), which has been rejected

buffer. [CanIf](#page-12-1) forwards the trigger transmit request to the

Can\_Write() returns E\_OK to [CanIf\\_Transmit\(\)](#page-77-3).

by [CanDrv](#page-12-5), is queued by [CanIf](#page-12-1) until the next transmit

requested [L-SDU](#page-12-3). The service performs following steps:

• definition of the [CAN Controller](#page-12-2) to be used

• validation of the input parameter

the pointer \*SduDataPtr points to NULL.

<span id="page-135-0"></span>**9.7 Receive indication (interrupt mode)**

--

alt Temporary buffer usage

**Invalidation of CAN hardware object, provide CPU access to CAN**

**mailbox**

136 of 210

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

AUTOSAR CP R19-11

CanController

Invalidation of hardware object()

Receive Interrupt()

Invalidation of hardware object()

Copy received L-PDU into temporary buffer() Copy received L-PDU into temporary buffer()

> Receive Interrupt()

The CPU ([CanDrv](#page-12-5)) get exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data

Validation of hardware object()

Validation of hardware object()

**Buffering, normalizing** The [L-PDU](#page-12-4) is normalized and is buffered in the temporary buffer

**Software Filtering** The Software Filtering checks, whether the received [L-PDU](#page-12-4) will be

**Data Length Check** If the [L-PDU](#page-12-4) is found, the Data Length of the received [L-PDU](#page-12-4) is

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

received [L-PDU](#page-12-4).

[L-SDU](#page-12-3).

buffer.

**Receive Indication to the**

**Validation of CAN hardware object, allow access of [CAN](#page-12-2)**

**[Controller](#page-12-2) to CAN**

**upper layer**

**mailbox**

137 of 210

necessary. **Indication to [CanIf](#page-12-1)** The reception is indicated to [CanIf](#page-12-1) by calling of

located in [CanDrv](#page-12-5). Each [CanDrv](#page-12-5) owns such a temporary buffer for every [Physical Channel](#page-13-6) only if normalizing of the data is

[CanIf\\_RxIndication\(\)](#page-101-3). The [HRH](#page-12-18) specifies the CAN RAM [Hardware Object](#page-13-2) and the corresponding [CAN Controller](#page-12-2), which contains the received [L-PDU](#page-12-4). The temporary buffer is referenced to [CanIf](#page-12-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-12-4) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-12-3), the second parameter is the reference on the temporary buffer within the

During is execution of this service the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-12-2) access.

The [CAN Controller](#page-12-2) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

Check for pending Rx indication()

Invalidation of hardware

object()

Copy received L-PDU into temporary buffer()

«module» Can

<span id="page-137-0"></span>**9.8 Receive indication (polling mode)**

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

138 of 210

BSW Scheduler

loop Cyclic Task of Interface

AUTOSAR CP R19-11

«Peripheral» CanController

**Activity Description**

**Check for new received**

**Receive Indication to the**

**Validation of CAN hardware object, allow access of [CAN](#page-12-2)**

**[Controller](#page-12-2) to CAN**

**upper layer**

**mailbox**

139 of 210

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

[CanIf\\_RxIndication\(\)](#page-101-3). The [HRH](#page-12-18) specifies the CAN RAM [Hardware Object](#page-13-2) and the corresponding [CAN Controller](#page-12-2), which contains the received [L-PDU](#page-12-4). The temporary buffer is referenced to [CanIf](#page-12-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-12-4) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

If configured, the corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-12-3), the second parameter is the reference on the temporary buffer

During is execution of this service the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-12-2) access.

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

«module» Can

<span id="page-139-0"></span>**9.9 Read received data**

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

140 of 210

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

AUTOSAR CP R19-11

«Peripheral» CanController

**Buffering, normalizing** The [L-PDU](#page-12-4) is normalized and is buffered in the temporary buffer

**Software Filtering** The Software Filtering checks, whether the received [L-PDU](#page-12-4) will be

**Data Length Check** If the [L-PDU](#page-12-4) is found, the Data Length of the received [L-PDU](#page-12-4) is

**Copy data** The data is copied out of the CAN hardware into the receive [CAN](#page-12-4)

**Read indication status** Times later the upper layer can read the indication status by call of

**Reset indication status** Before [CanIf\\_ReadRxNotifStatus\(\)](#page-81-5) returns, the indication

**Read received data** Times later the upper layer can read the received data by call of [CanIf\\_ReadRxPduData\(\)](#page-79-4). **Read CanIf Rx buffer** [CanIf\\_ReadRxPduData\(\)](#page-79-4) reads the data from [CanIf](#page-12-1) Rx buffer. **E\_OK from [CanIf](#page-12-1)** If [CanIf\\_ReadRxPduData\(\)](#page-79-4) was successful, the request returns E\_OK with valid PduInfoPtr.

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

141 of 210

necessary. **Indication to [CanIf](#page-12-1)** The reception is indicated to [CanIf](#page-12-1) by calling of

located in [CanDrv](#page-12-5). Each [CanDrv](#page-12-5) owns such a temporary buffer for every [Physical Channel](#page-13-6) only if normalizing of the data is

[CanIf\\_RxIndication\(\)](#page-101-3). The [HRH](#page-12-18) specifies the CAN RAM [Hardware Object](#page-13-2) and the corresponding [CAN Controller](#page-12-2), which contains the received [L-PDU](#page-12-4). The temporary buffer is referenced to [CanIf](#page-12-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-12-4) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

[L-PDU](#page-12-4) buffers in [CanIf](#page-12-1). During access the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-12-2)

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-12-3), the second parameter is the reference on the temporary buffer within the

The [CAN Controller](#page-12-2) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

[CanIf\\_ReadRxNotifStatus\(\)](#page-81-5). This service can also be used for transmit [L-PDUs](#page-12-4). Then it return the confirmation status.

Document ID 12: AUTOSAR\_SWS\_CANInterface

«module» Can

> --

-

-

-

Can\_SetControllerMode returns with E\_OK()

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

CanIf\_ControllerModeIndication()

CanIf\_ControllerModeIndication()

Can\_SetControllerMode returns with E\_OK()

Can\_SetControllerMode returns with E\_NOT\_OK()

**Figure 9.10: Start CAN network**

— AUTOSAR CONFIDENTIAL —

This sequence diagram resembles "Stop CAN network" or "Sleep CAN network".

CanIf\_ControllerModeIndication(Controller, ControllerMode)

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

CanIf\_ControllerModeIndication()

Can\_SetControllerMode returns with E\_OK()

Can\_SetControllerMode(Std\_ReturnType, uint8,

Can\_ControllerStateType)

<span id="page-141-0"></span>**9.10 Start CAN network**

Can\_ControllerStateType)

alt CAN Controller Mode [STOPPED]

[STOPPED with direct indication]

<User\_ControllerModeIndication>()

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

CanIf\_SetControllerMode returns with E\_OK()

CanIf\_ControllerMode returns with E\_OK()

<User\_ControllerModeIndication>()

CanIf\_SetControllerMode returns with E\_OK()

<User\_ControllerModeIndication>()

CanIf\_SetControllerMode returns with E\_NOT\_OK()

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

[STARTED]

[SLEEP]

142 of 210

CanIf User «module»

CanIf\_SetControllerMode(Std\_ReturnType, uint8,

CanIf

loop Requesting CAN controller mode consecutively. If mode changed -> CanIf\_ControllerModeIndication()

AUTOSAR CP R19-11

«Peripheral» CanController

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

 

 -

 

Disable Wakeup interrupt, if supported()

Can\_MainFunction\_Mode()

 - 

The Can\_MainFunction\_Mode() is triggered consecutively. It checks the HW if a controller mode has changed. If so, it is notified via a function call of [CanIf\\_ControllerModeIndication](#page-107-1)

[\(ControllerId, CAN\\_CS\\_STARTED\)](#page-74-2) to request STARTED

This is only done in case of requesting "STARTED" mode. If " SLEEP" mode of CAN controller is requested, here the wake up interrupts are enabled. In case of "STOPPED", nothing happens.

During function call Can\_SetControllerMode(Controller, Can\_ControllerStateType), the CanDrv enters the request into the hardware of the CAN controller. This may mean that the controller mode transitions directly, but it could mean that it takes a few milliseconds until the controller changes its state. It depends

The former request Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request [CanIf\\_SetControllerMode\(\)](#page-74-2). The Can\_MainFunction\_Mode() detects the successful mode

asynchronously via [CanIf\\_ControllerModeIndication](#page-107-1)

During the former request Can\_SetControllerMode() the function [CanIf\\_ControllerModeIndication\(Controller,](#page-107-1) [CAN\\_CS\\_STARTED\)](#page-107-1) is called to inform the CanIf directly about the

Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request

Document ID 12: AUTOSAR\_SWS\_CANInterface

During the former request Can\_SetControllerMode() the function [CanIf\\_ControllerModeIndication\(Controller,](#page-107-1) [CAN\\_CS\\_STARTED\)](#page-107-1) is called to inform the CanIf directly about the successful mode transition (because the mode was already started). When [CanIf\\_ControllerModeIndication](#page-107-1) [\(Controller, CAN\\_CS\\_STARTED\)](#page-107-1) returned, the request Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request

[CanIf\\_ControllerModeIndication\(Controller,](#page-107-1)

transition of the CAN controller and inform the CanIf

[\(Controller, CAN\\_CS\\_STARTED\)](#page-107-1).

[CAN\\_CS\\_STARTED\)](#page-107-1) returned, the request

successful mode transition. When

[CanIf\\_SetControllerMode\(\)](#page-74-2).

[CanIf\\_SetControllerMode\(\)](#page-74-2).

— AUTOSAR CONFIDENTIAL —

This transition is not allowed -> E\_NOT\_OK.

[\(Controller, ControllerMode\)](#page-107-1).

mode for the requested CAN controller.

on the controllers. The following reaction depends on the controller and its current operation mode

The upper layer calls [CanIf\\_SetControllerMode](#page-74-2)

**Activity Description**

**Loop requesting CAN controller mode consecutively.**

**The upper layer requests " STARTED" mode of the desired CAN controller**

**CanDrv disables wake up interrupts, if supported**

**CanDrv requests the CAN controller to transition into the requested mode ( CAN\_CS\_STARTED).**

**CAN controller was in STOPPED mode**

**CAN controller was in STOPPED mode and the CAN controller transitions very fast so that mode indication is called during**

**transition request**

**CAN controller was in STARTED mode**

**CAN controller was in**

**SLEEP mode**

143 of 210

<span id="page-143-0"></span>**9.11 BusOff notification**

<User\_ControllerBusOff>(uint8)

<User\_ControllerBusOff>()

**Activity Description**

**BusOff indication to CAN**

**BusOff indication to upper**

**Interface**

144 of 210

**layer (CanSM)**

CanIf\_User\_Cbk

«module» CanIf

«module» Can

CanIf\_ControllerBusOff(uint8)

CanIf\_ControllerBusOff()

**Figure 9.11: BusOff notification**

BusOff is notified to the CanIf by calling of

BusOff is notified to the upper layer by calling of

**Stop CAN controller** CAN controller is set to STOPPED mode by the CAN Driver, if

[CanIf\\_ControllerBusOff\(\)](#page-103-2)

<User\_ControllerBusOff>()

— AUTOSAR CONFIDENTIAL —

Reset transmit queue()

**BusOff detection interrupt** The CAN controller signals a BusOff event.

necessary.

-

necessary()

necessary()

-

-

-- --

 

 

Set CAN Controller to STOPPED mode, if

BusOff Detection()

Set CAN Controller to STOPPED mode, if

-

BusOff Detection()

Document ID 12: AUTOSAR\_SWS\_CANInterface

AUTOSAR CP R19-11

«Peripheral» CanController

<span id="page-144-0"></span>**9.12 BusOff recovery**

CanIf\_User\_Cbk

opt CAN controller [BUSSOFF]

[STOPPED]

145 of 210

«module» CanIf

loop Requesting CAN controller mode consecutively. If mode changed -> CanIf\_ControllerModeIndication().

CanIf\_SetControllerMode(Std\_ReturnType, uint8, Can\_ControllerStateType)

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

<User\_ControllerModeIndication>()

CanIf\_SetControllerMode()

<User\_ControllerBusOff>(uint8)

<User\_ControllerBusOff>()

«module» Can

-

-

CanIf\_ControllerModeIndication()

**Figure 9.12: BusOff recovery**

— AUTOSAR CONFIDENTIAL —

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

CanIf\_ControllerBusOff()

Can\_SetControllerMode(Std\_ReturnType, uint8,

Can\_SetContollerMode()

Can\_ControllerStateType)

CanIf\_ControllerBusOff(uint8)

Reset transmit queue()

> -- --

Can\_MainFunction\_Mode()

 -

Set CAN controller to STOPPED mode, if necessary()

BusOff Detection()

Set CAN controller to STOPPED mode, if necessary()

-

Reset CAN controller, if necessary()

request CAN controller mode transition to START()

Document ID 12: AUTOSAR\_SWS\_CANInterface

BusOff Detection()

-

 ---

 -

-

AUTOSAR CP R19-11

«Peripheral» CanController

**Activity Description**

**BusOff indication to upper**

**Upper Layer (CanSM) initiates BusOff Recovery**

**layer**

146 of 210

**BusOff detection interrupt** The CAN controller signals a BusOff event.

necessary **BusOff indication to [CanIf](#page-12-1)** BusOff is notified to the [CanIf](#page-12-1) by calling of

.

**Stop CAN controller** CAN controller is set to STOPPED mode by the [CanDrv](#page-12-5), if

[CanIf](#page-12-1) will be reset.

[CAN\\_CS\\_STARTED\)](#page-74-2). **Restart of CAN controller** The driver restarts the CAN controller by call of

**CAN controller started** [CanDrv](#page-12-5) informs [CanIf](#page-12-1) about the successful start by calling

[CanIf\\_ControllerBusOff\(\)](#page-103-2). The transmit buffers inside

After a time specified by the BusOff Recovery algorithm the

Can\_SetControllerMode(Controller, CAN\_CS\_STARTED)

[CanIf\\_ControllerModeIndication\(\)](#page-107-1). [CanIf](#page-12-1) informs in turn

BusOff is notified to the upper layer by calling of

[CanIf\\_SetControllerMode\(ControllerId,](#page-74-2)

<User\_ControllerBusOff>()

Recovery process itself in initiated by

upper layers about the mode change.

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-146-0"></span>**10 Configuration specification**

SWS\_BSWGeneral].

[specification"](#page-71-0).

147 of 210

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the [\[9,](#page-14-10) chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe [chapter](#page-27-0) [7](#page-27-0) ["Functional specification"](#page-27-0) and [chapter](#page-71-0) [8](#page-71-0) ["API](#page-71-0)

<span id="page-146-2"></span>**[SWS\_CANIF\_00104]** dThe listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configuration tool shall extract all information to configure the [CanIf](#page-12-1).c*[\(SRS\\_Can\\_01015\)](#page-25-19)*

**[SWS\_CANIF\_00066]** dThe CanIf has access to the [CanDrv](#page-12-5) configuration data. All public CanDrv configuration data are described in [\[1,](#page-14-2) Specification of CAN Driver].c*()*

**[SWS\_CANIF\_00132]** dThese dependencies between CanDrv and CanIf configuration

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

[section](#page-146-1) [10.1](#page-146-1) specifies the structure (containers) and the parameters of the CanIf.

<span id="page-146-1"></span>**10.1 Containers and configuration parameters**

must be provided at configuration time by the configuration tools.c*()*

+subContainer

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

[CanIfCtrlDrvCfg](#page-194-1) 1..\* Configuration parameters for all the underlying CAN

— AUTOSAR CONFIDENTIAL —

<span id="page-147-2"></span>according the CAN Interface configuration structure.

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

this container has to be provided.

Driver modules are aggregated under this container. For each CAN Driver module a seperate instance of

Document ID 12: AUTOSAR\_SWS\_CANInterface

+subContainer

+subContainer

CanIfTrcvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> CanIfDispatchCfg: EcucParamConfContainerDef

CanIfCtrlDrvCfg: EcucParamConfContainerDef

CanIfTrcvDrvCfg: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-147-1"></span>lowerMultiplicity = 0 upperMultiplicity = \*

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

<span id="page-147-0"></span>**10.1.1 CanIf**

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

148 of 210

+container

AUTOSAR CP R19-11

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhRangeCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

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

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfBufferCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Document ID 12: AUTOSAR\_SWS\_CANInterface

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTrcvDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CAN Transceiver Driver modules.

(parameters) of the CAN Interface.

(parameters) of the CAN Interface.

[CanIfDispatchCfg](#page-181-3) 1 Callback functions provided by upper layer modules of

[CanIfInitCfg](#page-161-0) 1 This container contains the init parameters of the CAN Interface. [CanIfPrivateCfg](#page-149-2) 1 This container contains the private configuration

[CanIfTrcvDrvCfg](#page-195-1) 0..\* This container contains the configuration (parameters)

shall be provided.

[CanIfPublicCfg](#page-151-2) 1 This container contains the public configuration

CanIfPublicCfg: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

+container

+container

+container

CanIfCtrlDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanIfInitCfg: EcucParamConfContainerDef

**Figure 10.2: AR\_EcucDef\_CanIf**

— AUTOSAR CONFIDENTIAL —

lowerMultiplicity = 1 upperMultiplicity = 1

CanIfDispatchCfg: EcucParamConfContainerDef

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

149 of 210

<span id="page-149-0"></span>**10.1.2 CanIfPrivateCfg**

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfPrivateCfg](#page-149-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

150 of 210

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

**Parent Container** [CanIf](#page-147-2)

**SWS Item** [ECUC\_CanIf\_00245] **Container Name** CanIfPrivateCfg

**Parent Container** [CanIfPrivateCfg](#page-149-2)

**Type** EcucBooleanParamDef

false

false

**Description** This container contains the private configuration (parameters) of the

**Description** This parameter defines if the buffer element length shall be fixed to 8

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** CanIfPrivateDataLengthCheck [ECUC\_CanIf\_00617]

<span id="page-149-1"></span>True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Description** Selects whether Data Length Check is supported.

Bytes for buffers to which only PDUs < 8 Bytes are assigned.

TRUE: Minimum buffer element length is fixed to 8 Bytes. FALSE: Buffer element length depends on the size of the referencing PDUs.

<span id="page-149-2"></span>CAN Interface.

**Name** CanIfFixedBuffer [ECUC\_CanIf\_00827]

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

<span id="page-150-0"></span>implemented software filtering method is identified by this enumeration

**Parent Container** [CanIfPrivateCfg](#page-149-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [CanIfPrivateCfg](#page-149-2)

**Type** EcucBooleanParamDef

false

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Value**

**Class**

151 of 210

**Default Value** false

**Scope / Dependency** scope: ECU

**Value**

**Class**

BINARY: EcucEnumerationLiteralDef

Document ID 12: AUTOSAR\_SWS\_CANInterface

INDEX: EcucEnumerationLiteralDef

+literal

CanIfPrivateCfg: EcucParamConfContainerDef

+container

<span id="page-151-0"></span>**10.1.3 CanIfPublicCfg**

**SWS Item** [ECUC\_CanIf\_00246]

**Container Name** CanIfPublicCfg

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

**Parent Container** [CanIf](#page-147-2)

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

152 of 210

**Default Value** false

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

<span id="page-151-2"></span><span id="page-151-1"></span>CAN Interface.

**Description** Enable support for Bus Mirroring.

false

**Name** CanIfBusMirroringSupport [ECUC\_CanIf\_00847]

+literal

+parameter

+parameter

CanIfPrivateSoftwareFilterType: EcucEnumerationParamDef

+literal +literal

**Scope / Dependency** scope: local

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

false

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucStringParamDef

**Multiplicity** 0..\*

**Length** 1–32

**Default Value**

153 of 210

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Name** CanIfPublicCddHeaderFile [ECUC\_CanIf\_00671]

**Name** CanIfMetaDataSupport [ECUC\_CanIf\_00824]

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-151-2)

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

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

154 of 210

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

<span id="page-153-0"></span>dependency: Can\_HwHandleType

**Description** Selects support of Pretended Network features in CanIf. True: Enabled

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** – **Post-build time** –

**Name** CanIfPublicIcomSupport [ECUC\_CanIf\_00839]

False: Disabled

Can\_HwHandleType represents the hardware object handles of a CAN hardware unit. For CAN hardware units with more than 255 HW objects

**Name** CanIfPublicHandleTypeEnum [ECUC\_CanIf\_00742]

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** CanIfPublicMultipleDrvSupport [ECUC\_CanIf\_00612]

<span id="page-154-1"></span>True: Enabled False: Disabled

<span id="page-154-2"></span>**Link time** – **Post-build time** –

**Name** CanIfPublicPnSupport [ECUC\_CanIf\_00772]

**Description** Selects support of Partial Network features in CanIf. True: Enabled False: Disabled

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** – **Post-build time** –

**Description** Enables / Disables the API CanIf\_ReadRxPduData() for reading

True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Name** CanIfPublicReadRxPduDataApi [ECUC\_CanIf\_00607]

<span id="page-154-0"></span>received L-SDU data.

**Description** Selects support for multiple CAN Drivers.

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

155 of 210

**Default Value** false

**Scope / Dependency** scope: ECU

**Name** CanIfPublicReadRxPduNotifyStatusApi [ECUC\_CanIf\_00608]

True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Name** CanIfPublicReadTxPduNotifyStatusApi [ECUC\_CanIf\_00609]

True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Name** CanIfPublicSetDynamicTxIdApi [ECUC\_CanIf\_00610]

<span id="page-155-2"></span>for each Transmit L-PDU.

True: Enabled False: Disabled

**Link time** – **Post-build time** –

<span id="page-155-0"></span>transmit L-PDUs.

**Description** Enables and disables the API for reading the notification status of

**Pre-compile time** X All Variants

**Description** Enables and disables the API for reconfiguration of the CAN Identifier

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-155-1"></span>receive L-PDUs.

**Description** Enables and disables the API for reading the notification status of

**Pre-compile time** X All Variants

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

156 of 210

**Default Value** false

**Scope / Dependency** scope: ECU

**Name** CanIfPublicTxBuffering [ECUC\_CanIf\_00618]

**Description** Enables and disables the buffering of transmit L-PDUs (rejected by the CanDrv) within the CAN Interface module.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-156-2"></span>dependency: CAN State Manager module

**Description** If enabled, only NM messages shall validate a detected wake-up event

shall only be configurable, if it is enabled.

— AUTOSAR CONFIDENTIAL —

in CanIf. If disabled, all received messages corresponding to a configured Rx PDU shall validate such a wake-up event. This parameter depends on CanIfPublicWakeupCheckValidSupport and

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-156-0"></span>True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Name** CanIfPublicTxConfirmPollingSupport [ECUC\_CanIf\_00733]

<span id="page-156-1"></span>Confirmation state.

**Description** Configuration parameter to enable/disable the API to poll for Tx

**Link time** – **Post-build time** –

**Name** CanIfPublicWakeupCheckValidByNM [ECUC\_CanIf\_00741]

True: Enabled False: Disabled

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Scope / Dependency** scope: local

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

false

**Multiplicity** 0..1

**Default Value** false

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

157 of 210

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Configuration parameter to enable/disable the CanIf\_SetBaudrate API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

<span id="page-157-1"></span>to change the baud rate of a CAN Controller. If this parameter is set to true the CanIf\_SetBaudrate API shall be supported. Otherwise the API

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-157-0"></span>dependency: CanIfPublicWakeupCheckValidSupport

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

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-151-2)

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

158 of 210

**Description** Selects support for wake up validation

false

**Name** CanIfSetBaudrateApi [ECUC\_CanIf\_00838]

is not supported.

**Name** CanIfTriggerTransmitSupport [ECUC\_CanIf\_00844]

**Description** Enables the CanIf\_TriggerTransmit API at Pre-Compile-Time.

**Link time** – **Post-build time** –

**Name** CanIfTxOfflineActiveSupport [ECUC\_CanIf\_00837]

<span id="page-158-0"></span>Therefore, this parameter defines if there shall be support for trigger

transmit transmissions. TRUE: Enabled FALSE: Disabled

**Pre-compile time** X All Variants

**Description** Determines wether TxOffLineActive feature (see SWS\_CANIF\_00072)

**Pre-compile time** X All Variants

**Description** Enables and disables the API for reading the version information about

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** – **Post-build time** –

True: Enabled False: Disabled

**Link time** – **Post-build time** –

is supported by CanIf. True: Enabled False: Disabled

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Default Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-151-2)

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

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

159 of 210

**Default Value** false

**Scope / Dependency** scope: local

**Name** CanIfWakeupSupport [ECUC\_CanIf\_00843]

**Description** Enables the CanIf\_CheckWakeup API at Pre-Compile-Time.

TRUE: Enabled FALSE: Disabled

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-159-0"></span>Therefore, this parameter defines if there shall be support for wake-up.

**Parent Container** [CanIfPublicCfg](#page-151-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

160 of 210

**Default Value** true

**Scope / Dependency** scope: ECU

CanIfPublicReadRxPduNotifyStatusApi: EcucBooleanParamDef defaultValue = False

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

+literal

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

<span id="page-160-0"></span>**10.1.4 CanIfInitCfg**

161 of 210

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

**Name** CanIfInitCfgSet [ECUC\_CanIf\_00623]

**Description** This container contains the init parameters of the CAN Interface.

**Description** Selects the CAN Interface specific configuration setup. This type of the

constant to CanIf\_ConfigType

the CAN Interface for all underlying CAN Dirvers.

<span id="page-161-0"></span>external data structure shall contain the post build initialization data for

**Pre-compile time** X VARIANT-PRE-COMPILE

case of post-build loadable implementation using static memory

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Maximum total size of all Tx buffers. This parameter is needed only in

**Container Name** CanIfInitCfg **Parent Container** [CanIf](#page-147-2)

**Parent Container** [CanIfInitCfg](#page-161-0)

**Type** EcucStringParamDef

true

**Name** CanIfMaxBufferSize [ECUC\_CanIf\_00828]

allocation.

false

false

18446744073709551615

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Configuration Parameters**

**Multiplicity** 1

**Length** 1–32

**Scope / Dependency** scope: local

**Parent Container** [CanIfInitCfg](#page-161-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 ..

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

162 of 210

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE

post-build loadable implementation using static memory allocation.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

post-build loadable implementation using static memory allocation.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

18446744073709551615

**Post-build time** –

**Post-build time** –

18446744073709551615

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Description** Maximum number of Pdus. This parameter is needed only in case of

**Name** CanIfMaxTxPduCfg [ECUC\_CanIf\_00829]

**Description** Maximum number of Pdus. This parameter is needed only in case of

**Name** CanIfMaxRxPduCfg [ECUC\_CanIf\_00830]

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [CanIfInitCfg](#page-161-0)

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

**Parent Container** [CanIfInitCfg](#page-161-0)

**Type** EcucIntegerParamDef

false

false

**Multiplicity** 0..1

**Range** 0 ..

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

163 of 210

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Class**

VARIANT-POST-BUILD

Multiple buffers with different sizes could be configured. If CanIfBufferSize (ECUC\_CanIf\_00834) equals 0, the CanIf Tx L-PDU only refers via this CanIfBufferCfg the

configuration setup of each underlying CAN Driver.

The SHORT-NAME of "CanIfRxPduConfig" container itself represents the symolic name of Receive L-PDU.

of a transmit CAN L-PDU. It has to be configured as

The SHORT-NAME of "CanIfTxPduConfig" container represents the symolic name of Transmit L-PDU.

Document ID 12: AUTOSAR\_SWS\_CANInterface

This L-SDU consumes a meta data item of type

This L-SDU produces a meta data item of type

often as a transmit CAN L-PDU is needed.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

corresponding CanIfHthCfg.

of each receive CAN L-PDU.

**Post-build time** –

[CanIfBufferCfg](#page-206-1) 0..\* This container contains the Txbuffer configuration.

[CanIfInitHohCfg](#page-198-1) 0..\* This container contains the references to the

[CanIfRxPduCfg](#page-173-1) 0..\* This container contains the configuration (parameters)

CAN\_ID\_32. [CanIfTxPduCfg](#page-164-1) 0..\* This container contains the configuration (parameters)

CAN\_ID\_32.

— AUTOSAR CONFIDENTIAL —

**Container Name Multiplicity Scope / Dependency**

**Value Configuration**

**Included Containers**

**Scope / Dependency** scope: local

**Class**

164 of 210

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

<span id="page-164-1"></span>CAN L-PDU. It has to be configured as often as a transmit CAN L-PDU

The SHORT-NAME of "CanIfTxPduConfig" container represents the

Document ID 12: AUTOSAR\_SWS\_CANInterface

This L-SDU consumes a meta data item of type CAN\_ID\_32.

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

minLength = 1 maxLength = 32

CanIfInitCfg: EcucParamConfContainerDef

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-164-0"></span>**10.1.5 CanIfTxPduCfg**

**Post-Build Variant**

**Multiplicity**

165 of 210

**SWS Item** [ECUC\_CanIf\_00248] **Container Name** CanIfTxPduCfg **Parent Container** [CanIfInitCfg](#page-161-0)

is needed.

true

+container

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-165-0"></span>CAN L-PDU transmission. Range: 11 Bit For Standard CAN Identifier

The CAN Identifier may be omitted for dynamic transmit L-PDUs.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-165-1"></span>parameter may be used to keep parts of the CAN Identifier of dynamic transmit L-PDUs static. Range: 11 bits for Standard CAN Identifier, 29

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

**Parent Container** [CanIfTxPduCfg](#page-164-1)

**Type** EcucIntegerParamDef

true

true

**Name** CanIfTxPduCanIdMask [ECUC\_CanIf\_00823]

**Range** 0 .. 536870911

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-164-1)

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

166 of 210

**Name** CanIfTxPduCanId [ECUC\_CanIf\_00592]

**Pre-compile time** X VARIANT-PRE-COMPILE

bits) EXTENDED\_FD\_CAN CAN FD frame with extended identifier (29 bits) STANDARD\_CAN CAN frame with standard identifier (11 bits) STANDARD\_FD\_CAN CAN FD frame with standard identifier (11 bits)

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-166-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-166-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-164-1)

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-164-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

167 of 210

**Value**

**Class**

**Name** CanIfTxPduCanIdType [ECUC\_CanIf\_00590]

**Description** Type of CAN Identifier of the transmit CAN L-PDU used by the CAN Driver module for CAN L-PDU transmission.

**Range** EXTENDED\_CAN CAN frame with extended identifier (29

**Class**

**Name** CanIfTxPduPnFilterPdu [ECUC\_CanIf\_00773]

**Description** If CanIfPublicPnFilterSupport is enabled, by this parameter PDUs

<span id="page-167-1"></span>could be configured which will pass the CanIfPnFilter.

the corresponding controller applies no CanIfPnFilter.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: This parameter shall only be configurable if

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: CanIfPublicReadTxPduNotifyStatusApi must be enabled.

<span id="page-167-2"></span>Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-167-0"></span>CanIfPublicPnSupport equals True.

**Description** Enables and disables transmit confirmation for each transmit CAN L-SDU for reading its notification status.

True: Enabled False: Disabled

**Name** CanIfTxPduReadNotifyStatus [ECUC\_CanIf\_00589]

**Name** CanIfTxPduTriggerTransmit [ECUC\_CanIf\_00840]

**Description** Determines if or if not CanIf shall use the trigger transmit API for this

— AUTOSAR CONFIDENTIAL —

If there is no CanIfTxPduPnFilterPdu configured per controller,

**Parent Container** [CanIfTxPduCfg](#page-164-1)

**Type** EcucBooleanParamDef

true

true

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfTxPduCfg](#page-164-1)

**Type** EcucBooleanParamDef

true

PDU.

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

168 of 210

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfTxPduCfg](#page-164-1)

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

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: If CanIfTxPduTriggerTransmit is TRUE then

**Pre-compile time** X VARIANT-PRE-COMPILE

STATIC CAN ID is defined at compile-time.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

<span id="page-168-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Enables/disables truncation of PDUs that exceed the configured size.

CanIfTxPduUserTxConfirmationUL has to be either PDUR or CDD and CanIfTxPduUserTriggerTransmitName has to be specified accordingly.

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-164-1)

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-164-1)

**Scope / Dependency** scope: ECU

**Type** EcucEnumerationParamDef

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

169 of 210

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

**Class**

**Name** CanIfTxPduUserTriggerTransmitName [ECUC\_CanIf\_00842]

layer is responsible for that PDU.

**Post-build time** –

**Post-build time** –

**Name** CanIfTxPduUserTxConfirmationName [ECUC\_CanIf\_00528]

**Description** This parameter defines the name of the <User\_TxConfirmation>. This parameter depends on the parameter CanIfTxPduUserTxConfirmationUL. If

— AUTOSAR CONFIDENTIAL —

**Description** This parameter defines the name of the <User\_TriggerTransmit>. This parameter depends on the parameter CanIfTxPduUserTxConfirmationUL. If

<span id="page-169-0"></span>CanIfTxPduUserTxConfirmationUL equals CAN\_TP, CAN\_NM, PDUR,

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

<span id="page-169-1"></span>VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [CanIfTxPduCfg](#page-164-1)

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

**Parent Container** [CanIfTxPduCfg](#page-164-1)

**Type** EcucFunctionNameDef

false

**Multiplicity** 0..1

**Length** 1–32

**Default Value**

**Multiplicity**

170 of 210

**Regular Expression Post-Build Variant**

**Type** EcucFunctionNameDef

false

false

VARIANT-POST-BUILD

<span id="page-170-0"></span>VARIANT-POST-BUILD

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

**Parent Container** [CanIfTxPduCfg](#page-164-1)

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

171 of 210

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

transmission.

joblist is used.

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the COM-Stack.

**Parent Container** [CanIfTxPduCfg](#page-164-1)

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-164-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

CanIfTTTxFrame Triggering

172 of 210

**Value**

**Class**

**Type** Reference to CanIfBufferCfg

<span id="page-171-0"></span>true

**Name** CanIfTxPduRef [ECUC\_CanIf\_00603]

true

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

min = 0 max = 4294967295

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

173 of 210

+parameter

+parameter

min = 0 max = 3758096383 defaultValue = 3758096383 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-173-0"></span>**10.1.6 CanIfRxPduCfg**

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

174 of 210

**Parent Container** [CanIfRxPduCfg](#page-173-1)

**Type** EcucIntegerParamDef

**Range** 0 .. 536870911

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_CanIf\_00249] **Container Name** CanIfRxPduCfg **Parent Container** [CanIfInitCfg](#page-161-0)

<span id="page-173-1"></span>CAN L-PDU.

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

<span id="page-173-2"></span>Exa: Software Filtering. This parameter is used if exactly one Can Identifier is assigned to the Pdu. If a range is assigned then the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

Range: 11 Bit For Standard CAN Identifier ... 29 Bit For Extended CAN

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** CanIfRxPduCanIdMask [ECUC\_CanIf\_00822]

**Description** Identifier mask which denotes relevant bits in the CAN Identifier. This

<span id="page-174-0"></span>parameter defines a CAN Identifier range in an alternative way to CanIfRxPduCanIdRange. It identifies the bits of the configured CAN Identifier that must match the received CAN Identifier. Range: 11 bits for Standard CAN Identifier, 29 bits for Extended CAN Identifier.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-174-1"></span>extended identifier (29 bits)

standard identifier (11 bits)

CAN 2.0 frame with extended identifier

CAN 2.0 frame with standard identifier

Document ID 12: AUTOSAR\_SWS\_CANInterface

EXTENDED\_FD\_CAN CAN FD frame with extended identifier (29 bits)

(29 bits) STANDARD\_CAN CAN 2.0 or CAN FD frame with

STANDARD\_FD\_CAN CAN FD frame with standard identifier (11 bits)

(11 bits)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [CanIfRxPduCfg](#page-173-1)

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

**Parent Container** [CanIfRxPduCfg](#page-173-1)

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

175 of 210

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** CanIfRxPduDataLength [ECUC\_CanIf\_00599]

8 bytes.

bytes.

true

**Type** EcucIntegerParamDef

**Description** Data length of the received CAN L-PDUs used by the CAN Interface.

<span id="page-175-1"></span>This information is used for Data Length Check. Additionally it might specify the valid bits in case of the discrete DLC for CAN FD L-PDUs >

The data area size of a CAN L-PDU can have a range from 0 to 64

**Pre-compile time** X VARIANT-PRE-COMPILE

CanIfRxPduCanIdType must not be STANDARD\_NO\_FD\_CAN or

Data length check will be executed during the reception of this PDU. False: No data length check will be executed during the reception of

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-175-0"></span>fulfill ANSI/AUTOSAR definitions for constant defines.

Document ID 12: AUTOSAR\_SWS\_CANInterface

Range: 0..max. number of defined CanRxPduIds

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: If CanIfRxPduDataLength > 8 then

**Description** This parameter switches the message specific data length check. True:

**Description** ECU wide unique, symbolic handle for receive CAN L-SDU. It shall

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

— AUTOSAR CONFIDENTIAL —

<span id="page-175-2"></span>EXTENDED\_NO\_FD\_CAN

**Name** CanIfRxPduDataLengthCheck [ECUC\_CanIf\_00846]

this PDU.

true

**Name** CanIfRxPduId [ECUC\_CanIf\_00597]

**Parent Container** [CanIfRxPduCfg](#page-173-1)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 64

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-173-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** true

**Scope / Dependency** scope: local

**Parent Container** [CanIfRxPduCfg](#page-173-1)

**Range** 0 .. 4294967295

**Multiplicity** 1

**Default Value**

176 of 210

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-173-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-173-1)

**Type** EcucBooleanParamDef

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

177 of 210

**Default Value** false

**Scope / Dependency** scope: local

false

<span id="page-176-0"></span>data.

true

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

True: Enabled False: Disabled

**Name** CanIfRxPduReadNotifyStatus [ECUC\_CanIf\_00595]

**Description** Enables and disables receive indication for each receive CAN L-SDU

<span id="page-176-1"></span>for reading its notification status.

True: Enabled False: Disabled

**Description** Enables and disables the Rx buffering for reading of received L-SDU

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: CanIfPublicReadRxPduNotifyStatusApi must be enabled.

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** CanIfRxPduReadData [ECUC\_CanIf\_00600]

**Value**

**Class**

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

<span id="page-177-1"></span>parameter depends on the parameter CanIfRxPduUserRxIndicationUL. If CanIfRxPduUserRxIndicationUL equals CAN\_TP, CAN\_NM, PDUR,

XCP, CAN\_TSYN, J1939NM or J1939TP, the name of the <User\_RxIndication> is fixed. If CanIfRxPduUserRxIndicationUL equals CDD, the name of the <User\_RxIndication> is selectable.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

indication of the successfully received CANRXPDUID has to be routed via <User\_RxIndication>. This <User\_RxIndication> has to be invoked when the indication of the configured CANRXPDUID will be received by an Rx indication event from the CAN Driver module. If no upper layer (UL) module is configured, no <User\_RxIndication> has to be called in case of an Rx indication event of the CANRXPDUID from the

CAN\_TSYN Global Time Synchronization over CAN

XCP Extended Calibration Protocol

VARIANT-POST-BUILD

<span id="page-177-0"></span>VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [CanIfRxPduCfg](#page-173-1)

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

**Parent Container** [CanIfRxPduCfg](#page-173-1)

**Multiplicity** 0..1

**Post-Build Variant**

**Multiplicity**

178 of 210

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

**Parent Container** [CanIfRxPduCfg](#page-173-1)

**Scope / Dependency** scope: local

**Parent Container** [CanIfRxPduCfg](#page-173-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

179 of 210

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

180 of 210

**Container Name Multiplicity Scope / Dependency**

[CanIfRxPduCanIdRange](#page-181-2) 0..1 Optional container that allows to map a range of CAN Ids to one PduId.

reception.

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

0..1 CanIfTTRxFrameTriggering is specified in the SWS

supported by the controller, enabled (see

joblist is used for reception.

TTCAN Interface and defines Frame trigger for TTCAN

This container is only included and valid if TTCAN is

CanIfSupportTTCAN, ECUC\_CanIf\_00675), and a

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

CanIfInitCfg: EcucParamConfContainerDef

CanIfRxPduId: EcucIntegerParamDef symbolicNameValue = true upperMultiplicity = 1 lowerMultiplicity = 1 min = 0 max = 4294967295

CanIfRxPduCanIdType: EcucEnumerationParamDef

> CanIfRxPduReadData: EcucBooleanParamDef defaultValue = false

+parameter

181 of 210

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

min = 0 max = 64 AUTOSAR CP R19-11

CanIfHrhIdSymRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

+parameter

CanIfRxPduUserRxIndicationName: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

<span id="page-181-0"></span>**10.1.7 CanIfRxPduCanIdRange**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**SWS Item** [ECUC\_CanIf\_00743] **Container Name** CanIfRxPduCanIdRange

**Parent Container** [CanIfRxPduCanIdRange](#page-181-2)

**Type** EcucIntegerParamDef

true

**Range** 0 .. 536870911

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-181-1"></span>**10.1.8 CanIfDispatchCfg**

**Value**

**Class**

182 of 210

**Parent Container** [CanIfRxPduCanIdRange](#page-181-2)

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

<span id="page-181-2"></span>definition, in which all CAN Ids are mapped to one PduId.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

definition, in which all CAN Ids are mapped to one PduId.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

<span id="page-181-3"></span>Document ID 12: AUTOSAR\_SWS\_CANInterface

**Parent Container** [CanIfRxPduCfg](#page-173-1)

**Parent Container** [CanIf](#page-147-2)

**Parent Container** [CanIfDispatchCfg](#page-181-3)

**Type** EcucFunctionNameDef

false

false

**Description** This parameter defines the name of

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

**Parent Container** [CanIfDispatchCfg](#page-181-3)

**Type** EcucEnumerationParamDef

false

**Multiplicity** 0..1

**Post-Build Variant**

**Multiplicity**

183 of 210

**Description** Callback functions provided by upper layer modules of the CanIf. The

<User\_CheckTrcvWakeFlagIndication>. If

this parameter shall not be configurable.

**Post-build time** –

**Post-build time** –

**Description** This parameter defines the upper layer module to which the

CDD Complex Driver

— AUTOSAR CONFIDENTIAL —

CanIfPublicPnSupport

**Name** CanIfDispatchUserCheckTrcvWakeFlagIndicationUL [ECUC\_CanIf\_00792]

be configurable.

**Range** CAN\_SM CAN State Manager

**Name** CanIfDispatchUserCheckTrcvWakeFlagIndicationName [ECUC\_CanIf\_00791]

<span id="page-182-1"></span>callback functions defined in this container are common to all configured CAN Driver / CAN Transceiver Driver modules.

CanIfDispatchUserCheckTrcvWakeFlagIndicationUL equals CAN\_SM the name of <User\_CheckTrcvWakeFlagIndication> is fixed. If it equals CDD, the name is selectable. If CanIfPublicPnSupport equals False,

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: CanIfDispatchUserCheckTrcvWakeFlagIndicationUL,

CheckTrcvWakeFlagIndication from the Driver modules have to be routed. If CanIfPublicPnSupport equals False, this parameter shall not

VARIANT-POST-BUILD

<span id="page-182-0"></span>VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-183-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

dependency: CanIfPublicPnSupport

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

**Parent Container** [CanIfDispatchCfg](#page-181-3)

**Type** EcucFunctionNameDef

false

false

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

184 of 210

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

<span id="page-184-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

<span id="page-184-1"></span>ClearTrcvWufFlagIndication from the Driver modules have to be routed. If CanIfPublicPnSupport equals False, this parameter shall not be

**Parent Container** [CanIfDispatchCfg](#page-181-3)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-181-3)

**Type** EcucFunctionNameDef

false

false

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

185 of 210

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

<span id="page-185-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-185-0"></span>VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

**Parent Container** [CanIfDispatchCfg](#page-181-3)

**Type** EcucEnumerationParamDef

false

false

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-181-3)

**Type** EcucFunctionNameDef

false

**Multiplicity** 0..1

**Length** 1–32

**Default Value**

**Multiplicity**

186 of 210

**Regular Expression Post-Build Variant**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Class**

VARIANT-POST-BUILD

<span id="page-186-0"></span>VARIANT-POST-BUILD

<span id="page-186-1"></span>VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

**Parent Container** [CanIfDispatchCfg](#page-181-3)

**Type** EcucEnumerationParamDef

false

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Length** 1–32

**Default Value**

187 of 210

**Regular Expression**

**Parent Container** [CanIfDispatchCfg](#page-181-3)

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

<span id="page-187-0"></span>VARIANT-POST-BUILD

<span id="page-187-1"></span>VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-181-3)

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Length** 1–32

**Default Value**

188 of 210

**Regular Expression**

**Parent Container** [CanIfDispatchCfg](#page-181-3)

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

**Class**

VARIANT-POST-BUILD

<span id="page-188-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-181-3)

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

189 of 210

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

**Class**

**Name** CanIfDispatchUserValidateWakeupEventName [ECUC\_CanIf\_00531]

**Description** This parameter defines the name of <User\_ValidateWakeupEvent>. This parameter depends on the parameter CanIfDispatchUserValidateWakeupEventUL. If

of <User\_ValidateWakeupEvent> is fixed. If

<User\_ValidateWakeupEvent> is selectable.

<span id="page-189-1"></span>CanIfDispatchUserValidateWakeupEventUL equals ECUM, the name

CanIfDispatchUserValidateWakeupEventUL equals CDD, the name of

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

<span id="page-189-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

**Parent Container** [CanIfDispatchCfg](#page-181-3)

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

**Parent Container** [CanIfDispatchCfg](#page-181-3)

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

190 of 210

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: ECU

**Class**

191 of 210

CanIfDispatchUserValidateWakeupEventName: EcucFunctionNameDef

> CAN\_SM: EcucEnumerationLiteralDef CDD: EcucEnumerationLiteralDef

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

<span id="page-191-1"></span>Document ID 12: AUTOSAR\_SWS\_CANInterface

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

<span id="page-191-0"></span>**10.1.9 CanIfCtrlCfg**

192 of 210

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

**Container Name** CanIfCtrlCfg **Parent Container** [CanIfCtrlDrvCfg](#page-194-1)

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

**Parent Container** [CanIfCtrlCfg](#page-191-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

193 of 210

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfCtrlCfg](#page-191-1)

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

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

<span id="page-192-1"></span>**Link time** – **Post-build time** –

True: Enabled False: Disabled

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Name** CanIfCtrlWakeupSupport [ECUC\_CanIf\_00637]

CAN controller by an underlying CAN Driver module. This container is

<span id="page-192-0"></span>Controller. Each controller of all connected CAN Driver modules shall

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

<span id="page-193-0"></span>controller from the CAN Driver module to be served by the CAN Interface module. The following parameters of CanController config

Range: 0..max. number of underlying supported CAN controllers

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

CanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

CanControllerId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true

min = 0 max = 255

Document ID 12: AUTOSAR\_SWS\_CANInterface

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

**Parent Container** [CanIfCtrlCfg](#page-191-1)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

+container

+subContainer

194 of 210

CanIfCtrlDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Value**

**Class**

<span id="page-194-0"></span>**10.1.10 CanIfCtrlDrvCfg**

**Parent Container** [CanIf](#page-147-2)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [CanIfCtrlDrvCfg](#page-194-1)

**Scope / Dependency** scope: local

**Parent Container** [CanIfCtrlDrvCfg](#page-194-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

195 of 210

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

<span id="page-194-1"></span>are aggregated under this container. For each CAN Driver module a

VARIANT-LINK-TIME, VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

seperate instance of this container has to be provided.

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Pre-compile time** X VARIANT-PRE-COMPILE

This reference can be used to get any information (Ex. Driver Name,

The CAN Driver name can be derived from the ShortName of the CAN

**Link time** X VARIANT-LINK-TIME,

CanGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

of an adressed CAN controller by an underlying CAN Driver module. This container is configurable per CAN

+destination

CAN transceivers by each underlying CAN Transceiver Driver module. For each CAN transceiver Driver a seperate instance of this container

> VARIANT-LINK-TIME, VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE,

+destination

**Scope / Dependency** scope: local

CanIfCtrlDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Container Name Multiplicity Scope / Dependency**

[CanIfCtrlCfg](#page-191-1) 1..\* This container contains the configuration (parameters)

controller.

**Included Containers**

-

 

 -

<span id="page-195-0"></span>**10.1.11 CanIfTrcvDrvCfg**

**Parent Container** [CanIf](#page-147-2)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

196 of 210

 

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

<span id="page-195-1"></span> 

one addressed CAN transceiver by the underlying CAN Transceiver Driver module. For each CAN transceiver a seperate instance of this container has to be provided.

> CanIfTrcvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-196-1"></span>addressed CAN transceiver by the underlying CAN Transceiver Driver

VARIANT-LINK-TIME, VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

module. For each CAN transceiver a seperate instance of this

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Included Containers**

<span id="page-196-0"></span>**10.1.12 CanIfTrcvCfg**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

197 of 210

**Container Name Multiplicity Scope / Dependency**

CanIfTrcvDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

**SWS Item** [ECUC\_CanIf\_00587]

false

**Container Name** CanIfTrcvCfg **Parent Container** [CanIfTrcvDrvCfg](#page-195-1)

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

[CanIfTrcvCfg](#page-196-1) 1..\* This container contains the configuration (parameters) of

+subContainer

**Figure 10.11: AR\_EcucDef\_CanIfTrcvDrvCfg**

**Description** This container contains the configuration (parameters) of one

container has to be provided.

**Link time** – **Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Name** CanIfTrcvId [ECUC\_CanIf\_00654]

false

**Description** This parameter abstracts from the CAN Transceiver Driver specific

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This parameter defines if a respective transceiver of the referenced

True: Enabled False: Disabled

**Post-build time** –

**Description** This parameter references to the logical handle of the underlying CAN

— AUTOSAR CONFIDENTIAL —

**Name** CanIfTrcvCanTrcvRef [ECUC\_CanIf\_00605]

CAN Interface module.

**Type** Symbolic name reference to CanTrcvChannel

false

**Name** CanIfTrcvWakeupSupport [ECUC\_CanIf\_00606]

TransceiverId of the CanIf.

Driver modules

<span id="page-197-0"></span>parameter Transceiver. Each transceiver of all connected CAN Transceiver Driver modules shall be assigned to one specific

Range: 0..number of configured transceivers of all CAN Transceiver

<span id="page-197-1"></span>CAN Transceiver Driver modules is queriable for wake up events.

**Pre-compile time** X VARIANT-PRE-COMPILE

transceiver from the CAN transceiver driver module to be served by the

Range: 0..max. number of underlying supported CAN transceivers

VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [CanIfTrcvCfg](#page-196-1)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTrcvCfg](#page-196-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTrcvCfg](#page-196-1)

**Multiplicity** 1

**Post-Build Variant**

**Value**

198 of 210

VARIANT-POST-BUILD

CanTrcvChannel: EcucParamConfContainerDef

CanTrcvChannelId: EcucIntegerParamDef symbolicNameValue = true

max = 255

+parameter

upperMultiplicity = \* lowerMultiplicity = 1

Document ID 12: AUTOSAR\_SWS\_CANInterface

CanTrcvWakeupSourceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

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

— AUTOSAR CONFIDENTIAL —

<span id="page-198-1"></span>each underlying CAN Driver.

dependency: amount of CAN transceivers

**Value Configuration**

**No Included Containers**

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIfTrcvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-198-0"></span>**10.1.13 CanIfInitHohCfg**

**Post-Build Variant**

**Multiplicity**

199 of 210

**SWS Item** [ECUC\_CanIf\_00257] **Container Name** CanIfInitHohCfg **Parent Container** [CanIfInitCfg](#page-161-0)

false

+subContainer

CanIfTrcvDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

**Scope / Dependency** scope: ECU

**Class**

VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE,

each hardware receive object (HRH).

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Link time** – **Post-build time** –

[CanIfHrhCfg](#page-201-2) 0..\* This container contains configuration parameters for

[CanIfHthCfg](#page-199-1) 0..\* This container contains parameters related to each HTH.

+subContainer

+subContainer

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Figure 10.13: AR\_EcucDef\_CanIfInitHohCfg**

**Description** This container contains parameters related to each HTH.

**Container Name Multiplicity Scope / Dependency**

CanIfInitCfg: EcucParamConfContainerDef

CanIfInitHohCfg: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item** [ECUC\_CanIf\_00258]

<span id="page-199-1"></span>true

**Container Name** CanIfHthCfg **Parent Container** [CanIfInitHohCfg](#page-198-1)

+subContainer

**Multiplicity**

**Configuration Class**

**Included Containers**

<span id="page-199-0"></span>**10.1.14 CanIfHthCfg**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

200 of 210

**Configuration Parameters**

**Name** CanIfHthCanCtrlIdRef [ECUC\_CanIf\_00625]

**Description** Reference to controller Id to which the HTH belongs to. A controller can contain one or more HTHs.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-200-1"></span>configuration (see CanHardwareObject ECUC\_Can\_00324).

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME,

• CanHandleType (see ECUC\_Can\_00323) • CanObjectId (see ECUC\_Can\_00326)

CanIf receives the following information of the CanDrv module by this

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [CanIfHthCfg](#page-199-1)

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfHthCfg](#page-199-1)

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

201 of 210

**Type** Reference to CanIfCtrlCfg

<span id="page-200-0"></span>true

**Name** CanIfHthIdSymRef [ECUC\_CanIf\_00627]

reference:

false

**Type** Symbolic name reference to CanHardwareObject

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Description** The parameter refers to a particular HTH object in the CanDrv

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

CanHandleType: EcucEnumerationParamDef

CanHardwareObject: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+parameter +parameter

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanObjectId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-201-1"></span>CAN Driver configuration to define, for which HRH a software filtering

True: Software filtering is enabled False: Software filtering is enabled

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

+destination

+destination

<span id="page-201-2"></span>min = 0 max = 65535

**Figure 10.14: AR\_EcucDef\_CanIfHthCfg**

**Description** This container contains configuration parameters for each hardware

**Description** Selects the hardware receive objects by using the HRH range/list from

— AUTOSAR CONFIDENTIAL —

has to be performed at during receive processing.

receive object (HRH).

**Name** CanIfHrhSoftwareFilter [ECUC\_CanIf\_00632]

CanIfHthIdSymRef: EcucReferenceDef requiresSymbolicNameValue = true

CanIfHthCanCtrlIdRef: EcucReferenceDef

+reference

+reference

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-201-0"></span>**10.1.15 CanIfHrhCfg**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value** true

**Multiplicity**

**Multiplicity**

202 of 210

**SWS Item** [ECUC\_CanIf\_00259]

true

**Container Name** CanIfHrhCfg **Parent Container** [CanIfInitHohCfg](#page-198-1)

**Parent Container** [CanIfHrhCfg](#page-201-2)

**Type** EcucBooleanParamDef

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-202-0"></span>VARIANT-POST-BUILD

<span id="page-202-1"></span>VARIANT-POST-BUILD

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

configuration (see CanHardwareObject ECUC\_Can\_00324).

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

• CanHandleType (see ECUC\_Can\_00323) • CanObjectId (see ECUC\_Can\_00326)

CanIf receives the following information of the CanDrv module by this

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Description** The parameter refers to a particular HRH object in the CanDrv

**Description** Reference to controller Id to which the HRH belongs to. A controller can contain one or more HRHs.

**Name** CanIfHrhCanCtrlIdRef [ECUC\_CanIf\_00631]

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [CanIfHrhCfg](#page-201-2)

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfHrhCfg](#page-201-2)

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

203 of 210

**Type** Reference to CanIfCtrlCfg

false

**Name** CanIfHrhIdSymRef [ECUC\_CanIf\_00634]

reference:

true

**Type** Symbolic name reference to CanHardwareObject

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

false

**Value**

**Class**

CanHardwareObject: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> CanHandleType: EcucEnumerationParamDef

+parameter

CanObjectId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 symbolicNameValue = true

Document ID 12: AUTOSAR\_SWS\_CANInterface

min = 0 max = 65535

+parameter

**Included Containers**

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-203-0"></span>**10.1.16 CanIfHrhRangeCfg**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

204 of 210

**SWS Item** [ECUC\_CanIf\_00628] **Container Name** CanIfHrhRangeCfg

<span id="page-203-1"></span>true

**Parent Container** [CanIfHrhCfg](#page-201-2)

+subContainer

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Container Name Multiplicity Scope / Dependency**

+reference

+reference

+subContainer

+parameter

[CanIfHrhRangeCfg](#page-203-1) 0..\* Defines the parameters required for configurating

CanIfHrhIdSymRef: EcucReferenceDef requiresSymbolicNameValue = true

CanIfHrhSoftwareFilter: EcucBooleanParamDef defaultValue = True

CanIfHrhRangeCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.15: AR\_EcucDef\_CanIfHrhCfg**

**Description** Defines the parameters required for configurating multiple CANID ranges for a given same HRH.

— AUTOSAR CONFIDENTIAL —

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

CanIfHrhCanCtrlIdRef: EcucReferenceDef

multiple CANID ranges for a given same HRH.

+destination

+destination

**Name** CanIfHrhRangeBaseId [ECUC\_CanIf\_00825]

**Description** CAN Identifier used as base value in combination with

CanIfHrhRangeRxPduRangeCanIdType.

<span id="page-204-0"></span>CanIfHrhRangeMask for a masked ID range in which all CAN Ids shall pass the software filtering. The size of this parameter is limited by

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-204-1"></span>masked ID range in which all CAN Ids shall pass the software filtering.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Used as mask value in combination with CanIfHrhRangeBaseId for a

The size of this parameter is limited by CanIfHrhRangeRxPduRangeCanIdType.

**Parent Container** [CanIfHrhRangeCfg](#page-203-1)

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

205 of 210

**Parent Container** [CanIfHrhRangeCfg](#page-203-1)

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

**Class**

**Name** CanIfHrhRangeRxPduLowerCanId [ECUC\_CanIf\_00629]

**Description** Lower CAN Identifier of a receive CAN L-PDU for identifier range

**Name** CanIfHrhRangeRxPduRangeCanIdType [ECUC\_CanIf\_00644]

**Description** Specifies whether a configured Range of CAN Ids shall only consider standard CAN Ids or extended CAN Ids.

**Range** EXTENDED All the CANIDs are of type extended

**Name** CanIfHrhRangeRxPduUpperCanId [ECUC\_CanIf\_00630]

**Description** Upper CAN Identifier of a receive CAN L-PDU for identifier range

— AUTOSAR CONFIDENTIAL —

<span id="page-205-1"></span>definition, in which all CAN Ids shall pass the software filtering.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

only (29 bit). STANDARD All the CANIDs are of type standard only (11bit).

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-205-0"></span>definition, in which all CAN Ids shall pass the software filtering.

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-205-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [CanIfHrhRangeCfg](#page-203-1)

**Type** EcucIntegerParamDef

true

true

**Range** 0 .. 536870911

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Multiplicity**

206 of 210

**Parent Container** [CanIfHrhRangeCfg](#page-203-1)

**Type** EcucIntegerParamDef

true

**Range** 0 .. 536870911

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [CanIfHrhRangeCfg](#page-203-1)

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

**Class**

STANDARD: EcucEnumerationLiteralDef

EXTENDED: EcucEnumerationLiteralDef

+literal

<span id="page-206-1"></span>Document ID 12: AUTOSAR\_SWS\_CANInterface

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

<span id="page-206-0"></span>**10.1.17 CanIfBufferCfg**

207 of 210

**SWS Item** [ECUC\_CanIf\_00832]

**Container Name** CanIfBufferCfg **Parent Container** [CanIfInitCfg](#page-161-0)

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

**Parent Container** [CanIfBufferCfg](#page-206-1)

**Type** Reference to CanIfHthCfg

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

208 of 210

**Parent Container** [CanIfBufferCfg](#page-206-1)

**Type** EcucIntegerParamDef

true

**Name** CanIfBufferHthRef [ECUC\_CanIf\_00833]

true

**Name** CanIfBufferSize [ECUC\_CanIf\_00834]

**Multiplicity**

**Multiplicity**

different sizes could be configured. If CanIfBufferSize

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-207-1"></span>buffered in one Txbuffer. If this value equals 0, the CanIf does not perform Txbuffering for the CanIf Tx L-PDUs which are assigned to this Txbuffer. If CanIfPublicTxBuffering equals False, this parameter equals 0 for all TxBuffer. If the CanHandleType of the referred HTH equals

**Pre-compile time** X VARIANT-PRE-COMPILE

hardware objects configured for transmission. All the CanIf Tx L-PDUs

refer via the CanIfBufferCfg and this parameter to the HTHs if

Each HTH shall not be assigned to more than one buffer.

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 12: AUTOSAR\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-207-0"></span>dependency: CanIfPublicTxBuffering, CanHandleType

**Description** Reference to HTH, that defines the hardware object or the pool of

TxBuffering is enabled, or not.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

CanIfBufferCfg the corresponding CanIfHthCfg.

(ECUC\_CanIf\_00834) equals 0, the CanIf Tx L-PDU only refers via this

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

**Scope / Dependency** scope: local

CanIfBufferSize: EcucIntegerParamDef

**Figure 10.17: AR\_EcucDef\_CanIfBufferCfg**

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

CanIfBufferHthRef: EcucReferenceDef

min = 0 max = 255 defaultValue = 0

+reference

+parameter

CanIfBufferCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**No Included Containers**

209 of 210

<span id="page-209-0"></span>**A Not applicable requirements**

210 of 210

<span id="page-209-1"></span>**[SWS\_CANIF\_00999]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00159,](#page-22-3) [SRS\\_BSW\\_00167,](#page-22-4) [SRS\\_BSW\\_00170,](#page-22-5) [SRS\\_BSW\\_00416,](#page-24-8) [SRS\\_BSW\\_00168,](#page-22-6) [SRS\\_BSW\\_00423,](#page-24-9) [SRS\\_BSW\\_00424,](#page-24-10) [SRS\\_BSW\\_00425,](#page-24-11) [SRS\\_-](#page-24-12) [BSW\\_00426,](#page-24-12) [SRS\\_BSW\\_00427,](#page-24-13) [SRS\\_BSW\\_00428,](#page-24-14) [SRS\\_BSW\\_00429,](#page-24-15) [SRS\\_-](#page-24-16) [BSW\\_00432,](#page-24-16) [SRS\\_BSW\\_00433,](#page-25-20) [SRS\\_BSW\\_00336,](#page-23-1) [SRS\\_BSW\\_00417,](#page-24-17) [SRS\\_-](#page-22-7) [BSW\\_00164,](#page-22-7) [SRS\\_BSW\\_00007,](#page-22-8) [SRS\\_BSW\\_00307,](#page-22-9) [SRS\\_BSW\\_00373,](#page-24-18) [SRS\\_-](#page-23-3) [BSW\\_00328,](#page-23-3) [SRS\\_BSW\\_00378,](#page-24-19) [SRS\\_BSW\\_00306,](#page-22-10) [SRS\\_BSW\\_00308,](#page-22-11) [SRS\\_-](#page-22-12) [BSW\\_00309,](#page-22-12) [SRS\\_BSW\\_00330,](#page-23-4) [SRS\\_BSW\\_00172,](#page-22-13) [SRS\\_BSW\\_00010,](#page-22-14) [SRS\\_-](#page-24-20)*

— AUTOSAR CONFIDENTIAL —

Document ID 12: AUTOSAR\_SWS\_CANInterface

*[BSW\\_00341,](#page-24-20) [SRS\\_BSW\\_00334,](#page-23-5) [SRS\\_Can\\_01139,](#page-26-8) [SRS\\_Can\\_01014\)](#page-25-21)*