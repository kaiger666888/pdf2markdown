• Replaced upper communication layers

• Changed available via header file

• Enhanced chapter Security Events

• Support for selective WakeUp via

• Support hardware-based timestamping

• Rework of Error classification chapters

• Removal of pretended networking

• Minor corrections/clarifications

• Minor corrections/clarifications

• Introduction of Security Events

**Document Title** Specification of CAN Interface

**Document Change History**

by LSduR

• Editorial changes

CAN-Controller

• Editorial changes

• CAN XL Support

• Editorial changes

• Editorial changes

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

5

1 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Document Identification No** 12

• Update reference to ISO 11898-1:2015

• Changed Document Status from Final to

• Receive Data Length Check per Pdu

• Remove dummy implementations for

• Minor corrections

• Editorial changes

• BusMirroring (CONC\_634)

Cancel Transmit APIs

• Introduction of Runtime errors

• Replace Can\_ReturnType with Std\_ReturnType overlay

• Rework MetaData handling

• Error Active/Passive State API

• Removed deprecated APIs

• Clarified wakeup, buffering, transmit,

• Global Time Synchronization over CAN

• Removed CanIf\_CancelTxConfirmation

• Removed BSW Exclusive areas

• Set ICOM support to optional

• Reliable TxConfirmation

• Header File Cleanup

• Minor corrections

• Editorial changes

• Remove CCMSM

and variants

• Editorial changes

• Full CAN FD Support

• Small improvements

• Can\_IdType handling

• Small improvements

5

2 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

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

• Restricted PDU mode changes

description in [Chapter](#page-151-0) [9](#page-151-0)

• Small improvements

wake-up

• Removed critical section handling

• Set CanIfInitRefCfgSet oboslete

• CAN FD (without DLC extension)

• Heavy Duty Vehicle (J1939) support

• PduModes and PnTxFilter for clean

• Relation between PDUs & HOHs

• Post-build loadable concept

• Partial Networking Support

• Improved Transmit Buffering

and "Published Information"

• Updated chapters "Version Checking"

• Multiple CAN IDs could optionally be

• Wake-up validation optionally only via

• Asynch. mode indication call-backs instead of synch. mode changes

• No automatic PDU channel mode change when CC mode changes

• PduInfoPtr instead of SduDataPtr

• TxConfirmation state entered for BusOff

• Introduction of Can\_GeneralTypes.h and

5

• Improved Error Detection

assigned to one I-PDU

• WakeupSourceRefIn and WakeupSourceRefOut

Can\_HwHandleType

NM PDUs

Recovery

5

3 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

• Pretended Networking (ICOM)

• Pretended Networking section

4

AUTOSAR Release Management

Administration

Administration

Administration

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

4 • Transceiver types of chapter 8. shifted to

• No changing of baudrate via CanIf and

• Dispatcher adapted because of CDD

• Wake up mechanism adapted to environment behavior (network -> controller/transceiver; wakeupSource)

• Mode changes made asynchronous

buffered states per controller

• Replaced chapter 10 content with generated tables from AUTOSAR

• Wakeup mechanism completely

to changed BSW Scheduler

• Small layout adaptations made

• Interface abstraction: network related interface changed into a controller

reworked, APIs added & changed for

• Initialization changed (flat initialization)

• Scheduled main functions skipped due

• Document meta information extended

• Legal disclaimer revised

• Legal disclaimer revised

MetaModel.

related one

Wakeup

responsibility

5

4 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

• no complete state machine in CanIf, just

• TxBuffering: only one buffer per L-PDU

transceiver SWS

• abstracted ControllerId and

• HOH definition

TransceiverId

CanIf\_ControllerInit

4

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

Administration

Administration

Administration

Administration

• Header file structure changed

• Support of mixed mode operation (Standard CAN & Extended CAN in parallel on one network) added

• Support of CAN Transceiver API <User>\_DlcErrorNotification deleted

• Pre-compile/Link-Time/Post-Built

• Re-entrant interface call allowed for

• Support of AUTOSAR BSW Scheduler

• Support of memory mapping added

• Various of clarification extensions and

• Configuration container structure

partly changed

certain APIs

added

reworked

corrections

Administration • Second Release

Administration • Initial Release

5 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

definition for configuration parameters

4

2007-12-21 3.0.1 AUTOSAR

2006-05-16 2.0.0 AUTOSAR

2005-05-31 1.0.0 AUTOSAR

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-11-0) 12

[2 Acronyms and Abbreviations](#page-13-0) 14

[3 Related documentation](#page-16-0) 17

[4 Constraints and assumptions](#page-18-0) 19

[5 Dependencies to other modules](#page-19-0) 20

[6 Requirements Tracing](#page-24-0) 25

[7 Functional specification](#page-28-0) 29

7 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[7.1 General Functionality](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.2 Hardware object handles](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3 Static L-PDUs](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.4 Dynamic L-PDUs](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.4.1 Dynamic Transmit L-PDUs](#page-34-0) . . . . . . . . . . . . . . . . . . . 35 [7.4.2 Dynamic receive L-PDUs](#page-35-0) . . . . . . . . . . . . . . . . . . . . 36 [7.5 Physical channel view](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.6 CAN Hardware Unit](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.7 BasicCAN and FullCAN reception](#page-39-0) . . . . . . . . . . . . . . . . . . . . . 40 [7.8 Initialization](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.9 Transmit request](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.10 Transmit data flow](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.11 Transmit buffering](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.11.1 General behavior](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.11.2 Buffer characteristics](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . 46 [7.11.2.1 Storage of L-PDUs in the transmit L-PDU buffer](#page-45-1) . . . 46 [7.11.2.2 Clearance of transmit L-PDU buffers](#page-47-0) . . . . . . . . . 48 [7.11.2.3 Initialization of transmit L-PDU buffers](#page-48-0) . . . . . . . . 49 [7.11.3 Data integrity of transmit L-PDU buffers](#page-48-1) . . . . . . . . . . . . 49

[3.1 Input documents & related standards and norms](#page-16-1) . . . . . . . . . . . . 17 [3.2 Related specification](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[4.1 Limitations](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.2 Applicability to car domains](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . 19

[5.1 Upper Protocol Layers](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.2 Initialization: Ecu State Manager](#page-20-1) . . . . . . . . . . . . . . . . . . . . . 21 [5.3 Mode Control: CAN State Manager](#page-20-2) . . . . . . . . . . . . . . . . . . . . 21 [5.4 Lower layers: CAN Driver](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.5 Lower layers: CAN Transceiver Driver](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [5.6 Configuration](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.7 File structure](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.7.1 Code file structure](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.7.2 Header file structure](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . 24

**Contents**

[7.12 Transmit confirmation](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.13 Receive data flow](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.14 Receive indication](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.15 Read received data](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.16 Read Tx/Rx notification status](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [7.17 Data integrity](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.18 CAN Controller Mode](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.18.1 General Functionality](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . 56 [7.18.2 CAN Controller Operation Modes](#page-56-0) . . . . . . . . . . . . . . . 57 [7.18.3 Controller Mode Transitions](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [7.18.4 Wake-up](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.18.4.1 Wake-up detection](#page-58-1) . . . . . . . . . . . . . . . . . . . 59 [7.18.4.2 Wake-up Validation](#page-59-0) . . . . . . . . . . . . . . . . . . . 60

[7.19 PDU channel mode control](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.19.1 PDU channel groups](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . 61 [7.19.2 PDU channel modes](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . 62 [7.19.2.1 CANIF\\_OFFLINE](#page-62-0) . . . . . . . . . . . . . . . . . . . . 63 [7.19.2.2 CANIF\\_ONLINE](#page-63-0) . . . . . . . . . . . . . . . . . . . . 64 [7.19.2.3 CANIF\\_OFFLINE\\_ACTIVE](#page-64-0) . . . . . . . . . . . . . . 65

[7.20 Software receive filter](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.20.1 Software filtering concept](#page-66-0) . . . . . . . . . . . . . . . . . . . . 67 [7.20.2 Software filter algorithms](#page-68-0) . . . . . . . . . . . . . . . . . . . . 69 [7.21 Data Length Check](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.22 L-SDU dispatcher to upper layers](#page-69-0) . . . . . . . . . . . . . . . . . . . . . 70 [7.23 Polling mode](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.24 Multiple CAN Driver support](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.24.1 Transmit requests by using multiple CAN Drivers](#page-70-0) . . . . . . . 71 [7.24.2 Notification mechanism using multiple CAN Drivers](#page-71-0) . . . . . 72 [7.25 Partial Networking](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [7.26 CAN FD Support](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.27 CAN XL Support](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.27.1 Dynamic Control of CAN XL Attributes](#page-76-0) . . . . . . . . . . . . . 77 [7.28 Security Events](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.29 Error classification](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [7.29.1 Development Errors](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . 81 [7.29.2 Runtime Errors](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [7.29.3 Production Errors](#page-80-3) . . . . . . . . . . . . . . . . . . . . . . . . 81 [7.29.4 Extended Production Errors](#page-81-0) . . . . . . . . . . . . . . . . . . . 82

[8 API specification](#page-82-0) 83

8 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[8.1 Imported types](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.2 Type definitions](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.2.1 CanIf\\_ConfigType](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.2.2 CanIf\\_PduModeType](#page-83-2) . . . . . . . . . . . . . . . . . . . . . . 84 [8.2.3 CanIf\\_NotifStatusType](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . 85 [8.3 Function definitions](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85

[8.3.1 CanIf\\_Init](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [8.3.2 CanIf\\_DeInit](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [8.3.3 CanIf\\_SetControllerMode](#page-86-0) . . . . . . . . . . . . . . . . . . . . 87 [8.3.4 CanIf\\_GetControllerMode](#page-87-0) . . . . . . . . . . . . . . . . . . . . 88 [8.3.5 CanIf\\_GetControllerErrorState](#page-88-0) . . . . . . . . . . . . . . . . . 89 [8.3.6 CanIf\\_Transmit](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [8.3.7 CanIf\\_ReadRxPduData](#page-94-0) . . . . . . . . . . . . . . . . . . . . . 95 [8.3.8 CanIf\\_ReadTxNotifStatus](#page-95-0) . . . . . . . . . . . . . . . . . . . . 96 [8.3.9 CanIf\\_ReadRxNotifStatus](#page-96-0) . . . . . . . . . . . . . . . . . . . . 97 [8.3.10 CanIf\\_SetPduMode](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . 98 [8.3.11 CanIf\\_GetPduMode](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . 99 [8.3.12 CanIf\\_GetVersionInfo](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . 100 [8.3.13 CanIf\\_SetDynamicTxId](#page-100-0) . . . . . . . . . . . . . . . . . . . . . 101 [8.3.14 CanIf\\_SetTrcvMode](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . 102 [8.3.15 CanIf\\_GetTrcvMode](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . 104 [8.3.16 CanIf\\_GetTrcvWakeupReason](#page-104-0) . . . . . . . . . . . . . . . . . 105 [8.3.17 CanIf\\_SetTrcvWakeupMode](#page-106-0) . . . . . . . . . . . . . . . . . . 107 [8.3.18 CanIf\\_CheckWakeup](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . 109 [8.3.19 CanIf\\_CheckValidation](#page-108-1) . . . . . . . . . . . . . . . . . . . . . 109 [8.3.20 CanIf\\_GetTxConfirmationState](#page-110-0) . . . . . . . . . . . . . . . . . 111 [8.3.21 CanIf\\_ClearTrcvWufFlag](#page-111-0) . . . . . . . . . . . . . . . . . . . . 112 [8.3.22 CanIf\\_CheckTrcvWakeFlag](#page-112-0) . . . . . . . . . . . . . . . . . . . 113 [8.3.23 CanIf\\_SetBaudrate](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . 114 [8.3.24 CanIf\\_GetControllerRxErrorCounter](#page-114-0) . . . . . . . . . . . . . . 115 [8.3.25 CanIf\\_GetControllerTxErrorCounter](#page-115-0) . . . . . . . . . . . . . . 116 [8.3.26 CanIf\\_EnableBusMirroring](#page-116-0) . . . . . . . . . . . . . . . . . . . 117 [8.3.27 CanIf\\_GetCurrentTime](#page-117-0) . . . . . . . . . . . . . . . . . . . . . 118 [8.3.28 CanIf\\_EnableEgressTimeStamp](#page-118-0) . . . . . . . . . . . . . . . . 119 [8.3.29 CanIf\\_GetEgressTimeStamp](#page-119-0) . . . . . . . . . . . . . . . . . . 120 [8.3.30 CanIf\\_GetIngressTimeStamp](#page-120-0) . . . . . . . . . . . . . . . . . . 121 [8.4 Callback notifications](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.4.1 CanIf\\_TriggerTransmit](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . 122 [8.4.2 CanIf\\_TxConfirmation](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . 123 [8.4.3 CanIf\\_RxIndication](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . 125 [8.4.4 CanIf\\_XLRxIndication](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . 126 [8.4.5 CanIf\\_ControllerBusOff](#page-127-0) . . . . . . . . . . . . . . . . . . . . . 128 [8.4.6 CanIf\\_ConfirmPnAvailability](#page-128-0) . . . . . . . . . . . . . . . . . . 129 [8.4.7 CanIf\\_ConfirmCtrlPnAvailability](#page-129-0) . . . . . . . . . . . . . . . . 130 [8.4.8 CanIf\\_ClearTrcvWufFlagIndication](#page-130-0) . . . . . . . . . . . . . . . 131 [8.4.9 CanIf\\_CheckTrcvWakeFlagIndication](#page-131-0) . . . . . . . . . . . . . 132 [8.4.10 CanIf\\_ControllerModeIndication](#page-132-0) . . . . . . . . . . . . . . . . 133 [8.4.11 CanIf\\_TrcvModeIndication](#page-133-0) . . . . . . . . . . . . . . . . . . . 134 [8.4.12 CanIf\\_ControllerErrorStatePassive](#page-134-0) . . . . . . . . . . . . . . . 135 [8.4.13 CanIf\\_ErrorNotification](#page-135-0) . . . . . . . . . . . . . . . . . . . . . 136 [8.5 Scheduled functions](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [8.6 Expected interfaces](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137

9 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[8.6.1 Mandatory interfaces](#page-136-2) . . . . . . . . . . . . . . . . . . . . . . 137 [8.6.2 Optional interfaces](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . . 138 [8.6.3 Configurable interfaces](#page-138-0) . . . . . . . . . . . . . . . . . . . . . 139 [8.6.3.1 <User\\_ValidateWakeupEvent>](#page-139-0) . . . . . . . . . . . . 140 [8.6.3.2 <User\\_ControllerBusOff>](#page-140-0) . . . . . . . . . . . . . . . 141 [8.6.3.3 <User\\_ConfirmPnAvailability>](#page-142-0) . . . . . . . . . . . . . 143 [8.6.3.4 <User\\_ConfirmCtrlPnAvailability>](#page-143-0) . . . . . . . . . . . 144 [8.6.3.5 <User\\_ClearTrcvWufFlagIndication>](#page-144-0) . . . . . . . . . 145 [8.6.3.6 <User\\_CheckTrcvWakeFlagIndication>](#page-146-0) . . . . . . . . 147 [8.6.3.7 <User\\_ControllerModeIndication>](#page-147-0) . . . . . . . . . . 148 [8.6.3.8 <User\\_TrcvModeIndication>](#page-148-0) . . . . . . . . . . . . . . 149

[9 Sequence diagrams](#page-151-0) 152

[10 Configuration specification](#page-170-0) 171

10 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[10.1 Containers and configuration parameters](#page-170-1) . . . . . . . . . . . . . . . . . 171 [10.1.1 CanIf](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [10.1.2 CanIfPrivateCfg](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . . . . 174 [10.1.3 CanIfPublicCfg](#page-176-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 177 [10.1.4 CanIfInitCfg](#page-188-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 189 [10.1.5 CanIfTxPduCfg](#page-192-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 193 [10.1.6 CanIfTxPduXLParams](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . 199 [10.1.7 CanIfRxPduCfg](#page-200-0) . . . . . . . . . . . . . . . . . . . . . . . . . 201 [10.1.8 CanIfRxPduXLParams](#page-206-0) . . . . . . . . . . . . . . . . . . . . . 207 [10.1.9 CanIfRxPduCanIdRange](#page-209-0) . . . . . . . . . . . . . . . . . . . . 210 [10.1.10 CanIfDispatchCfg](#page-211-0) . . . . . . . . . . . . . . . . . . . . . . . . 212 [10.1.11 CanIfCtrlCfg](#page-223-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 224 [10.1.12 CanIfCtrlDrvCfg](#page-225-0) . . . . . . . . . . . . . . . . . . . . . . . . . 226 [10.1.13 CanIfTrcvDrvCfg](#page-227-0) . . . . . . . . . . . . . . . . . . . . . . . . . 228 [10.1.14 CanIfTrcvCfg](#page-228-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 229 [10.1.15 CanIfInitHohCfg](#page-230-0) . . . . . . . . . . . . . . . . . . . . . . . . . 231 [10.1.16 CanIfHthCfg](#page-231-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 232 [10.1.17 CanIfHrhCfg](#page-233-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 234 [10.1.18 CanIfHrhRangeCfg](#page-236-0) . . . . . . . . . . . . . . . . . . . . . . . 237 [10.1.19 CanIfBufferCfg](#page-239-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 240

[9.1 Transmit request \(single CAN Driver\)](#page-151-1) . . . . . . . . . . . . . . . . . . . 152 [9.2 Transmit request \(multiple CAN Drivers\)](#page-152-0) . . . . . . . . . . . . . . . . . 153 [9.3 Transmit confirmation \(interrupt mode\)](#page-154-0) . . . . . . . . . . . . . . . . . . 155 [9.4 Transmit confirmation \(polling mode\)](#page-155-0) . . . . . . . . . . . . . . . . . . . 156 [9.5 Transmit confirmation \(with buffering\)](#page-156-0) . . . . . . . . . . . . . . . . . . . 157 [9.6 Trigger Transmit Request](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [9.7 Receive indication \(interrupt mode\)](#page-159-0) . . . . . . . . . . . . . . . . . . . . 160 [9.8 Receive indication \(polling mode\)](#page-161-0) . . . . . . . . . . . . . . . . . . . . . 162 [9.9 Read received data](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [9.10 Start CAN network](#page-165-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 166 [9.11 BusOff notification](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 168 [9.12 BusOff recovery](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 169

[10.1.20 CanIfSecurityEventRefs](#page-241-0) . . . . . . . . . . . . . . . . . . . . . 242 [10.2 Configuration constraints](#page-244-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 245

[R23-11](#page-249-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 250 [B.1.1 Added Specification Items in R23-11](#page-249-2) . . . . . . . . . . . . . . 250 [B.1.2 Changed Specification Items in R23-11](#page-249-3) . . . . . . . . . . . . 250 [B.1.3 Deleted Specification Items in R23-11](#page-250-0) . . . . . . . . . . . . . 251 [B.1.4 Added Constraints in R23-11](#page-250-1) . . . . . . . . . . . . . . . . . . 251 [B.1.5 Changed Constraints in R23-11](#page-250-2) . . . . . . . . . . . . . . . . 251 [B.1.6 Deleted Constraints in R23-11](#page-251-0) . . . . . . . . . . . . . . . . . 252

[R24-11](#page-252-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 253 [B.2.1 Added Specification Items in R24-11](#page-252-1) . . . . . . . . . . . . . . 253 [B.2.2 Changed Specification Items in R24-11](#page-252-2) . . . . . . . . . . . . 253 [B.2.3 Deleted Specification Items in R24-11](#page-253-0) . . . . . . . . . . . . . 254 [B.2.4 Added Constraints in R24-11](#page-254-0) . . . . . . . . . . . . . . . . . . 255 [B.2.5 Changed Constraints in R24-11](#page-254-1) . . . . . . . . . . . . . . . . 255 [B.2.6 Deleted Constraints in R24-11](#page-254-2) . . . . . . . . . . . . . . . . . 255

[A Not applicable requirements](#page-248-0) 249

[B Change History](#page-249-0) 250

[B.1 Change History of this document according to AUTOSAR Release](#page-249-1)

[B.2 Change History of this document according to AUTOSAR Release](#page-252-0)

11 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-11-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module CAN Interface.

of the CAN Driver for the upper communication layers.

physical CAN channel related view.

hardware device.

This specification describes the functionality, API and the configuration for the

As depicted in [Figure](#page-11-1) [1.1](#page-11-1) the CAN Interface module is located between the low level CAN device drivers (CAN Driver [\[1\]](#page-16-2) and Transceiver Driver [\[2\]](#page-16-3)) and the upper communication service layers (i.e. CAN State Manager [\[3\]](#page-16-4), CAN Network Management [\[4\]](#page-16-5), CAN Transport Protocol [\[5\]](#page-16-6), PDU Router [\[6\]](#page-16-7)). It represents the interface to the services

The CAN Interface module provides a unique interface to manage different CAN hardware device types like CAN Controllers and CAN Transceivers used by the defined ECU hardware layout. Thus multiple underlying internal and external CAN Controllers/CAN Transceivers can be controlled by the CAN State Managers module based on a

<span id="page-11-1"></span>**Figure 1.1: AUTOSAR CAN Layered Architecture**

The CAN Interface module consists of all CAN hardware independent tasks, which belongs to the CAN communication device drivers of the corresponding ECU. Those functionality is implemented once in the CAN Interface module, so that underlying CAN device drivers only focus on access and control of the corresponding specific CAN

12 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[CanIf](#page-13-1) fulfils main control flow and data flow requirements of the PDU Router and upper layer communication modules of the AUTOSAR COM stack: *transmit request processing*, *transmit confirmation* / *receive indication* / *error notification* and *start* / *stop* of a [CAN Controller](#page-14-0) and thus *waking up* / *participating on a network*. Its data processing and notification API is based on [CAN L-SDUs](#page-13-2), whereas APIs for control

In case of [Transmit Requests](#page-15-0) [CanIf](#page-13-1) completes the [L-PDU](#page-13-3) transmission with corresponding parameters and relays the [CAN L-PDU](#page-13-3) via the appropriate [CanDrv](#page-13-4) to the [CAN Controller](#page-14-0). At reception [CanIf](#page-13-1) distributes the [Received L-PDUs](#page-14-1) as [L-](#page-13-2) [-SDUs](#page-13-2) to the upper layer. The assignment between Receive [L-SDU](#page-13-2) and upper layer is statically configured. At transmit confirmation [CanIf](#page-13-1) is responsible for the notification

The CAN Interface module provides CAN communication abstracted access to the CAN Driver and CAN Transceiver Driver services for control and supervision of the CAN network. The CAN Interface forwards downwards the status change requests from the CAN State Manager to the lower layer CAN device drivers, and upwards the CAN Driver / CAN Transceiver Driver events are forwarded by the CAN Interface

13 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

and mode handling provides a [CAN Controller](#page-14-0) related view.

of upper layers about successful transmission.

module to e.g. the corresponding NM module.

<span id="page-13-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-13-4"></span>CanDrv CAN Driver module

<span id="page-13-1"></span>CanIf CAN Interface module

<span id="page-13-18"></span>CanId CAN Identifier

<span id="page-13-21"></span>CAN FD CAN with Flexible Data-Rate

<span id="page-13-8"></span><span id="page-13-7"></span>CanSm CAN State Manager module CanTp CAN Transport Layer module CanTrcv CAN Transceiver Driver module

<span id="page-13-17"></span><span id="page-13-16"></span><span id="page-13-15"></span><span id="page-13-9"></span>EcuM ECU State Manager module HOH CAN hardware object handle HRH CAN hardware receive handle HTH CAN hardware transmit handle J1939Nm J1939 Network Management module J1939Tp J1939 Transport Layer module

<span id="page-13-12"></span><span id="page-13-11"></span>LLC logical link control

<span id="page-13-5"></span>PduR PDU Router module PN Partial Networking SchM Scheduler Module

<span id="page-13-14"></span>SDT SDU type SDU service data unit VCID Virtual CAN network ID XLFF XL Frame Format

**Abbreviation / Acronym: Description:**

<span id="page-13-6"></span>CanNm CAN Network Management module

<span id="page-13-20"></span><span id="page-13-13"></span><span id="page-13-10"></span>CanTSyn Global Time Synchronization over CAN ComM Communication Manager module

<span id="page-13-22"></span>DCM Diagnostic Communication Manager module

purposes.

RAM.

<span id="page-13-2"></span>CAN L-SDU

<span id="page-13-19"></span>L-SDU Router

Buffer

CAN communication matrix

module that are not included in the [\[7,](#page-16-8) AUTOSAR glossary].

Router).

The glossary below includes acronyms and abbreviations relevant to the CAN Interface

<span id="page-13-3"></span>CAN L-PDU CAN Protocol Data Unit. Consists of an identifier, Data Length

and data (SDU) Visible to the CAN driver.

CAN Service Data Unit. Data that are transported inside the CAN L-PDU. Visible to the upper layers of the CAN interface (e.g. PDU

Module that transfers L-SDUs from one module to another module. The L-SDU Router module can be utilized for internal routing

Fixed sized memory area for a single data unit (e.g. CAN ID, Data Length, SDU, etc.) is stored at a dedicated memory address in

• Definition of all CAN PDUs (Identifier, Data Length)

Describes the complete CAN network:

• Source and Sinks for PDUs

• Participating nodes

14 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

A CAN Controller is a CPU on-chip or external standalone hardware device. One CAN Controller is connected to one physical

A CAN Hardware Unit may consist of one or multiple CAN Controllers of the same type and one, two or multiple CAN RAM areas. The CAN Hardware Unit is located on-chip or as external device. The CAN hardware unit is represented by one CAN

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

CAN RAM of the CAN Hardware Unit / CAN Controller.

external events like e.g. if a BusOff occurred.

channel.

Driver.

CAN Device Driver Generic term of CAN Driver and CAN Transceiver Driver.

L-PDU L-PDU of which the direction is set to "lower to upper layer".

L-PDU L-PDU of which the direction is set to "upper to lower layer".

used to refer a HTH.

transmit buffer pool.

ware object.

tion Code, too.

Lowest In - First Out / LOFO This is a data storage procedure, whereas always the elements

L-PDU channel group Group of CAN L-PDUs, which belong to just one underlying net-

15 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

with the lowest values will be extracted.

Hardware Unit may access different networks.

<span id="page-14-2"></span>Hardware object / HW object A CAN hardware object is defined as a PDU buffer inside the

face Layer for i.e. software filtering.

to store whole receive L-PDUs.

<span id="page-14-0"></span>CAN Controller

<span id="page-14-8"></span>CAN Hardware Unit

chine

CanIfRxBuffer

CanIfTxBuffer

(HRH)

(HTH)

CanIf Controller mode state ma-

<span id="page-14-1"></span>CanIf Receive L-PDU / CanIf Rx

CanIf Receive L-PDU buffer /

<span id="page-14-5"></span>CanIf Transmit L-PDU / CanIf Tx

<span id="page-14-7"></span>CanIf Transmit L-PDU buffer /

<span id="page-14-4"></span>Hardware Receive Handle

<span id="page-14-3"></span>Hardware Transmit Handle

Inner priority inversion

Outer priority inversion

<span id="page-14-6"></span>Physical channel

Integration Code

<span id="page-15-0"></span>Tx request Transmit request to the CAN Interface module from a upper layer

16 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

module of the CanIf

<span id="page-16-0"></span>**3 Related documentation**

AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-16-4"></span>[3] Specification of CAN State Manager

<span id="page-16-6"></span>[5] Specification of CAN Transport Layer

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-16-11"></span>[10] Requirements on CAN

AUTOSAR\_CP\_RS\_CAN

<span id="page-16-12"></span>[11] Layered Software Architecture

<http://www.can-cia.org>

of service data unit types <http://www.can-cia.org>

<span id="page-16-17"></span>[16] Specification of ECU Configuration

AUTOSAR\_CP\_TPS\_ECUConfiguration

[13] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR\_FO\_TR\_Glossary

<span id="page-16-7"></span>[6] Specification of PDU Router

<span id="page-16-8"></span>[7] Glossary

<span id="page-16-3"></span>[2] Specification of CAN Transceiver Driver

AUTOSAR\_CP\_SWS\_CANTransceiverDriver

AUTOSAR\_CP\_SWS\_CANNetworkManagement

AUTOSAR\_CP\_SWS\_CANStateManager

AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-16-9"></span>[8] General Specification of Basic Software Modules

<span id="page-16-10"></span>[9] General Requirements on Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-16-14"></span><span id="page-16-13"></span>[12] ISO 11898-1:2015 – Road vehicles – Controller area network (CAN)

Data link layer and physical coding sub-layer requirements

<span id="page-16-15"></span>[14] CiA 610-1 version 1.0.0 (DSP) - CAN XL specifications and test plans - Part 1:

<span id="page-16-16"></span>[15] CiA 611-1 version 1.0.0 (DSP) - CAN XL higher layer functions - Part 1: Definition

17 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-16-5"></span>[4] Specification of CAN Network Management

<span id="page-16-2"></span>[1] Specification of CAN Driver

<span id="page-16-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-17-0"></span>**3.2 Related specification**

quired specification for CAN Interface.

General], which is also valid for CAN Interface.

AUTOSAR provides a General Specification on Basic Software modules [\[8,](#page-16-9) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

18 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-18-0"></span>**4 Constraints and assumptions**

<span id="page-18-2"></span>**4.2 Applicability to car domains**

used.

The CAN Interface can be used for CAN communication only and is specifically designed to operate with one or multiple underlying CAN Drivers and CAN Transceiver Drivers. Several CAN Driver modules covering different CAN Hardware Units are represented by just one generic interface as specified in the CAN Driver specification [\[1\]](#page-16-2). As well in the same manner several CAN Transceiver Driver modules covering different CAN Transceiver devices are represented by just one generic interface as specified in the CAN Transceiver Driver specification [\[2,](#page-16-3) Specification of CAN Transceiver Driver].

Please be aware that an active PnTxFilter ensures that the first messages on bus is CanIfTxPduPnFilterPdu. In case that CanIfTxPduPnFilterPdu is the NM-PDU the COM-Stack start up takes care that the PduGroups are disabled until successful transmission of that PDU. However, transmit requests for other PDUs (i.e. initially started PDUs, TP-PDUs, XCP-PDUs) will be rejected until the configured PDU was sent. Only the very first PDU which initiates the Wake-up of the Network has to be the CanIfTx-PduPnFilterPdu. In case communication is ongoing and there is an successful reception of frame with PnTxFilter enabled, PnTxFilter shall be disabled. The PnTxFilter is

in this case not needed since an Ack will be provided by an already active Node.

The CAN Interface can be used for all domain applications when the CAN protocol is

19 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Other protocols than CAN (i.e. LIN or FlexRay) are not supported.

<span id="page-18-1"></span>**4.1 Limitations**

<span id="page-19-0"></span>**5 Dependencies to other modules**

[5.1\)](#page-19-1).

This section describes the relations to other modules within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information and services, which are required by the CAN Interface Layer from other modules (see [Figure](#page-19-1)

<span id="page-19-1"></span>**Figure 5.1: CANIF dependencies in AUTOSAR BSW**

20 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-20-0"></span>**5.1 Upper Protocol Layers**

(Abbr.: [J1939Nm](#page-13-12)).

[Section](#page-54-1) [7.17](#page-54-1) ["Data integrity"](#page-54-1).

refer directly to the CAN Hardware.

Controllers and CAN Transceivers.

<span id="page-20-3"></span>**5.4 Lower layers: CAN Driver**

content of received and transmitted frames.

<span id="page-20-1"></span>**5.2 Initialization: Ecu State Manager**

<span id="page-20-2"></span>**5.3 Mode Control: CAN State Manager**

position in the AUTOSAR Basic Software Architecture.

control of operation modes is done in CanSm only.

Inside the AUTOSAR BSW architecture the upper layers of the CAN Interface module (Abbr.: [CanIf](#page-13-1)) are represented by the PDU Router module (Abbr.: [PduR](#page-13-5)), CAN Network Management module (Abbr.: [CanNm](#page-13-6)), CAN Transport Layer module (Abbr.: [CanTp](#page-13-7)), CAN State Manager module (Abbr.: [CanSm](#page-13-8)), ECU State Manager module (Abbr.: [EcuM](#page-13-9)), Complex Driver modules (Abbr.: *CDD*), Universal Calibration Protocol module (Abbr.: *XCP*), Global Time Synchronization over CAN (Abbr.: [CanTSyn](#page-13-10)), J1939 Transport Layer module (Abbr.: [J1939Tp](#page-13-11)) and J1939 Network Management module

The AUTOSAR BSW architecture indicates that the application data buffers are located in the upper layer, to which they belong. Direct access to these buffers is prohibited. The buffer location is passed by the CanIf from or to the CAN Driver module (Abbr.: [CanDrv](#page-13-4)) during transmission and reception. During execution of these transmission/reception indication services buffer location is passed. Data integrity is guaranteed by use of lock mechanisms each time the buffer has been accessed. See

The API used by the CanIf consists of notification services as basic agents for the transfer of CAN related data (i.e. Data Length) to the target upper layer. The call parameters of these services points to the information buffered in the CanDrv or they

In addition, the CanIf supports a callout to the Bus Mirroring module, to report the

The EcuM initializes the CanIf (refer to [\[3,](#page-16-4) Specification of ECU State Manager]).

The CanSm module is responsible for mode control management of all supported CAN

The main lower layer CAN device driver is represented by the CanDrv (see [\[1,](#page-16-2) Specification of CAN Driver]). The CanIf has a close relation to the CanDrv as a result of its

The CanDrv provides a hardware abstracted access to the CAN Controller only, but

21 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

The CanDrv detects and processes events of the CAN Controllers and notifies those

The CanIf passes operation mode requests of the CanSm to the corresponding under-

[CanDrv](#page-13-4) provides a normalized L-PDU to ensure hardware independence of [CanIf](#page-13-1). The pointer to this normalized L-PDU points either to a temporary buffer (for e.g. data normalizing) or to the CAN hardware dependent [CanDrv](#page-13-4). For [CanIf](#page-13-1) the kind of L-PDU

The CanIf provides notification services used by the CanDrv in all notifications scenarios, for example: *transmit confirmation* ([CanIf\\_TxConfirmation\(\)](#page-122-1)), *receive indication* (CAN 2.0/FD [CanIf\\_RxIndication\(\)](#page-124-1), CAN XL [CanIf\\_XLRxIndication\(\)](#page-125-1) [\)](#page-125-1) and *notification of a controller mode change* [CanIf\\_ControllerModeIndication](#page-132-1)

In case of using multiple CanDrv serving different interrupt vectors these callback services mentioned above must be re-entrant, refer to [Section](#page-69-2) [7.24](#page-69-2) ["Multiple CAN Driver](#page-69-2)

The callback services called by the CanDrv are declared and implemented inside the CanIf. The callback services called by the CanIf are declared and placed inside the appropriate upper communication service layer, for example PduR, CanNm, CanTp.

The number of configured CAN Controllers does not necessarily belong to the number of used CAN Transceivers. In case multiple CAN Controllers of a different types operate on the same CAN network, one CAN Transceiver and [CanTrcv](#page-13-13) is sufficient, whereas dependent to the type of the CAN Controller devices one or two different CanDrv are

The second available lower layer CAN device driver is represented by the CanTrcv

Each CanTrcv itself does operation mode control of the CAN Transceiver device. The CanIf just maps all APIs of several underlying CanTrcvs to a unique one, thus CanSm is able to trigger a transition of the corresponding CAN Transceiver modes. No control

The CanIf maps the following services of all underlying CanTrcvs to one unique interface. These are further described in the CAN Transceiver Driver SWS (see [\[2,](#page-16-3) Specifi-

• Unique CanTrcv mode request and read services to manage the operation modes

22 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

or handling functionality belonging to CanTrcv is done inside the CanIf.

[support"](#page-69-2). Reentrancy of callback functions is specified in [Section](#page-121-0) [8.4.](#page-121-0)

The CanIf structure is specified in [Section](#page-23-0) [5.7](#page-23-0) ["File structure"](#page-23-0).

needed (see [Section](#page-35-1) [7.5](#page-35-1) ["Physical channel view"](#page-35-1)).

(see [\[2,](#page-16-3) Specification of CAN Transceiver Driver]).

cation of CAN Transceiver Driver]):

<span id="page-21-0"></span>**5.5 Lower layers: CAN Transceiver Driver**

of each underlying CAN Transceiver device.

to the CanIf.

lying CAN Controllers.

buffer is invisible.

[\(\)](#page-132-1).

• Read service for CAN Transceiver *wake up reason* support.

This section gives a summary of the retrieved information, e.g.:

the available CAN Drivers (see [CanIfCtrlDrvCfg](#page-225-1)).

[Filter](#page-234-0), [CanIfHrhCanCtrlIdRef](#page-234-1), [CanIfHrhIdSymRef](#page-235-0))

time for integration of [CanIf](#page-13-1) inside the AUTOSAR COM stack:

=> Used for dispatching of transmit confirmation services

=> Used for [L-SDU](#page-13-2) dispatching during receive indication

<span id="page-22-0"></span>**5.6 Configuration**

dling of the used underlying CAN Controller.

[CanIfHthIdSymRef](#page-232-1)).

(see [CanIfTxPduId](#page-194-0)).

(see [CanIfRxPduId](#page-204-0)).

[CanIfTxPduCfg](#page-192-1), [CanIfRxPduCfg](#page-200-1)):

• Mode request service to *enable*/*disable*/*clear* wake up event state of each used

CAN transceiver ([CanIf\\_SetTrcvMode\(\)](#page-101-1), see [\[SWS\\_CANIF\\_00287\]](#page-101-2)).

The [CanIf](#page-13-1) design is optimized to manage CAN protocol specific capabilities and han-

The CanIf is capable to change the CAN configuration without a *re-build*. Therefore, the function [CanIf\\_Init\(\)](#page-85-2) (see [\[SWS\\_CANIF\\_00001\]](#page-85-3)) retrieves the required CAN configuration information from configuration containers and parameters, which are specified (linked as references, or additional parameters) in [Chapter](#page-170-0) [10,](#page-170-0) see [Figure](#page-171-1) [10.1.](#page-171-1)

• Number of CAN Controllers. The number of CAN Controllers is necessary for dispatching of transmit and receive L-PDUs and for the control of the status of

• Number of Hardware Object Handles. To supervise transmit requests the CAN Interface needs to know the number of HTHs and the assignments between each HTH and the corresponding CAN Controller (see [CanIfHthCanCtrlIdRef](#page-232-0);

• Range of received CAN IDs passing hardware acceptance filter for each hardware object. The CAN Interface uses fixed assignments between HRHs and L-PDUs to be received in the corresponding hardware object to conduct a search algorithm (see [Section](#page-64-1) [7.20](#page-64-1) ["Software receive filter"](#page-64-1), see [CanIfHrhSoftware-](#page-234-0)

[CanIf](#page-13-1) needs information about all used upper communication service layers and [L-](#page-13-2) [-SDUs](#page-13-2) to be dispatched. The following information has to be set up at configuration

• Transmitting upper layer module and transmit *I-PDU* for each transmit [L-SDU](#page-13-2).

• Receiving upper layer module and receive *I-PDU* for each receive [L-SDU](#page-13-2).

The CanIf needs the description of the controller and the own ECU, which is connected to one or multiple CAN networks. The following information is therefore retrieved from the CAN communication matrix, part of the AUTOSAR system configuration (see

23 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

• All L-PDUs received on each physical channel of this ECU. => Used for software filtering and receive [L-SDU](#page-13-2) dispatch

• Properties of these L-PDUs (ID, Data Length).

=> Used for the transmit confirmation services

=> Used for the L-PDU dispatch

• Symbolic [L-PDU](#page-13-3)/[L-SDU](#page-13-2) name.

<span id="page-23-0"></span>**5.7 File structure**

<span id="page-23-1"></span>**5.7.1 Code file structure**

<span id="page-23-2"></span>**5.7.2 Header file structure**

declared within CanIf.c.

*Upstream requirements:* [SRS\\_Can\\_01172](#page-26-0)

[IfBusMirroringSupport](#page-177-0)).c

<span id="page-23-3"></span>**[SWS\_CANIF\_00903]**

=> Used for the transmit request and Transmit L-PDU dispatch

• Transmitter for each transmitted [L-SDU](#page-13-2) (i.e. PduR, CanNm, CanTp).

• Receiver for each receive [L-SDU](#page-13-2) (i.e. PduR, CanNm, CanTp)

=> Used for the representation of Rx/Tx data buffer addresses

The values for the function pointers for each [CanDrv](#page-13-4) are given at link time.

constants, global data and services that are specified in [CanIf](#page-13-1).c

• All [L-SDUs](#page-13-2) that shall be transmitted by each physical channel on this ECU.

=> Used for software filtering, receive indication services, Data Length Check

**[SWS\_CANIF\_00378]** d[CanIf](#page-13-1) shall access the location of the API of all used underlying [CanDrvs](#page-13-4) for link time configuration by a set of function pointers for each [CanDrv](#page-13-4).c

**[SWS\_CANIF\_00672]** dThe header file CanIf.h only contains extern declarations of

Constants, global data types and functions that are only used by [CanIf](#page-13-1) internally, are

d[CanIf](#page-13-1) shall include the header file Mirror.h if Bus Mirroring is enabled (see [Can-](#page-177-0)

24 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[\[SWS\\_CANIF\\_00916\]](#page-78-0) [\[SWS\\_CANIF\\_00917\]](#page-78-1) [\[SWS\\_CANIF\\_00918\]](#page-79-0) [\[SWS\\_CANIF\\_00919\]](#page-135-1) [\[SWS\\_CANIF\\_00920\]](#page-135-2) [\[SWS\\_CANIF\\_00921\]](#page-136-3) [\[SWS\\_CANIF\\_91008\]](#page-134-1) [\[SWS\\_CANIF\\_91009\]](#page-135-3) [\[SWS\\_CANIF\\_91010\]](#page-77-3) [\[SWS\\_CANIF\\_92000\]](#page-77-4) [\[SWS\\_CANIF\\_92001\]](#page-78-2) [\[SWS\\_CANIF\\_92002\]](#page-79-1)

[\[SWS\\_CANIF\\_00311\]](#page-87-1) [\[SWS\\_CANIF\\_00313\]](#page-88-1) [\[SWS\\_CANIF\\_00319\]](#page-92-0) [\[SWS\\_CANIF\\_00320\]](#page-92-1) [\[SWS\\_CANIF\\_00325\]](#page-94-1) [\[SWS\\_CANIF\\_00326\]](#page-94-2) [\[SWS\\_CANIF\\_00331\]](#page-96-1) [\[SWS\\_CANIF\\_00336\]](#page-97-1) [\[SWS\\_CANIF\\_00341\]](#page-98-1) [\[SWS\\_CANIF\\_00346\]](#page-99-1) [\[SWS\\_CANIF\\_00352\]](#page-100-1) [\[SWS\\_CANIF\\_00353\]](#page-101-3) [\[SWS\\_CANIF\\_00364\]](#page-103-1) [\[SWS\\_CANIF\\_00398\]](#page-108-2) [\[SWS\\_CANIF\\_00404\]](#page-109-0) [\[SWS\\_CANIF\\_00410\]](#page-123-0) [\[SWS\\_CANIF\\_00416\]](#page-124-2) [\[SWS\\_CANIF\\_00417\]](#page-124-3) [\[SWS\\_CANIF\\_00419\]](#page-125-2) [\[SWS\\_CANIF\\_00429\]](#page-127-1) [\[SWS\\_CANIF\\_00535\]](#page-107-0) [\[SWS\\_CANIF\\_00536\]](#page-107-1) [\[SWS\\_CANIF\\_00537\]](#page-105-0) [\[SWS\\_CANIF\\_00538\]](#page-102-0) [\[SWS\\_CANIF\\_00648\]](#page-102-1) [\[SWS\\_CANIF\\_00649\]](#page-105-1) [\[SWS\\_CANIF\\_00650\]](#page-104-1) [\[SWS\\_CANIF\\_00656\]](#page-88-2) [\[SWS\\_CANIF\\_00657\]](#page-99-2) [\[SWS\\_CANIF\\_00774\]](#page-87-2) [\[SWS\\_CANIF\\_00860\]](#page-98-2) [\[SWS\\_CANIF\\_00869\]](#page-113-1) [\[SWS\\_CANIF\\_00898\]](#page-89-1) [\[SWS\\_CANIF\\_00899\]](#page-89-2) [\[SWS\\_CANIF\\_00907\]](#page-114-1) [\[SWS\\_CANIF\\_00908\]](#page-114-2) [\[SWS\\_CANIF\\_00909\]](#page-115-1) [\[SWS\\_CANIF\\_00910\]](#page-115-2)

[\[SWS\\_CANIF\\_92003\]](#page-79-2)

[\[SWS\\_CANIF\\_00001\]](#page-85-3)

[\[SWS\\_CANIF\\_00912\]](#page-116-1)

[\[SWS\\_CANIF\\_91002\]](#page-85-4)

[\[SWS\\_CANIF\\_00142\]](#page-82-2)

[\[SWS\\_CANIF\\_00142\]](#page-82-2)

[\[SWS\\_CANIF\\_00001\]](#page-85-3)

[\[SWS\\_CANIF\\_00001\]](#page-85-3)

[\[SWS\\_CANIF\\_00158\]](#page-99-3)

<span id="page-24-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

<span id="page-24-1"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_CANIF\\_00064\]](#page-54-2)

Modules shall check passed API

parameters for validity

<span id="page-24-6"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-24-9"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-24-8"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-24-3"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-24-4"></span>**[SRS\_BSW\_00353]** All integer type definitions of target

header

<span id="page-24-5"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-24-10"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

implementation

<span id="page-24-7"></span>**[SRS\_BSW\_00358]** The return type of init() functions

constants shall be placed and organized in a standard type header

and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be void

function to read out the version information of a dedicated module

5

25 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

The following tables references the requirements specified in [\[9\]](#page-16-10) as well as [\[10\]](#page-16-11) and links to the fulfillment of these. Please note that if column 'Satisfied by' is empty for a specific requirement this means that this requirement is not fulfilled by this document.

<span id="page-24-2"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_CANIF\\_00913\]](#page-77-1) [\[SWS\\_CANIF\\_00915\]](#page-77-2)

4

[\[SWS\\_CANIF\\_00158\]](#page-99-3)

[\[SWS\\_CANIF\\_00001\]](#page-85-3)

[\[SWS\\_CANIF\\_00023\]](#page-29-1)

[\[SWS\\_CANIF\\_00026\]](#page-68-2)

[\[SWS\\_CANIF\\_00005\]](#page-89-3)

[\[SWS\\_CANIF\\_00007\]](#page-122-2)

[\[SWS\\_CANIF\\_00068\]](#page-46-0)

[\[SWS\\_CANIF\\_00030\]](#page-67-0)

[\[SWS\\_CANIF\\_00063\]](#page-45-2)

[\[SWS\\_CANIF\\_00001\]](#page-85-3)

[\[SWS\\_CANIF\\_00001\]](#page-85-3)

[\[SWS\\_CANIF\\_00003\]](#page-86-1)

[\[SWS\\_CANIF\\_00229\]](#page-87-3)

[\[SWS\\_CANIF\\_00014\]](#page-140-1)

[\[SWS\\_CANIF\\_00033\]](#page-48-3)

[\[SWS\\_CANIF\\_00194\]](#page-94-3)

[\[SWS\\_CANIF\\_00881\]](#page-46-1)

[\[SWS\\_CANIF\\_00194\]](#page-94-3)

[\[SWS\\_CANIF\\_00230\]](#page-96-2)

[\[SWS\\_CANIF\\_00381\]](#page-45-3) [\[SWS\\_CANIF\\_00382\]](#page-42-1)

[\[SWS\\_CANIF\\_00202\]](#page-95-1) [\[SWS\\_CANIF\\_00230\]](#page-96-2)

**Requirement Description Satisfied by**

Modules shall apply a naming rule for enabling/disabling the existence of

configuration structure as single

and interface shall be independent from underlying CAN Controller and

check for correct DLC of received

transmission confirmation dispatcher

interface to the static configuration information of the CAN Driver

implement an interface for

selection of configuration sets

service to change the CAN Controller

service to query the CAN controller

bus-off state of a device to an upper

lose messages in receive direction

provide a procedural interface to read out data of single CAN messages by upper layers (Polling mechanism)

provide the possibility to have polling and callback notification mechanism

5

26 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

transmit shall be guaranteed

produce 100% bus load

transmission request service

<span id="page-25-17"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-25-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

CAN Transceiver

<span id="page-25-0"></span>**[SRS\_Can\_01001]** The CAN Interface implementation

<span id="page-25-6"></span>**[SRS\_Can\_01005]** The CAN Interface shall perform a

PDUs

<span id="page-25-12"></span>**[SRS\_Can\_01008]** The CAN Interface shall provide a

<span id="page-25-18"></span>**[SRS\_Can\_01009]** The CAN Interface shall provide a

<span id="page-25-3"></span>**[SRS\_Can\_01011]** The CAN Interface shall provide a transmit buffer

<span id="page-25-5"></span>**[SRS\_Can\_01018]** The CAN Interface shall have an

<span id="page-25-2"></span>**[SRS\_Can\_01020]** The TX-Buffer shall be statically configurable

<span id="page-25-8"></span>**[SRS\_Can\_01021]** CAN The CAN Interface shall

initialization

<span id="page-25-9"></span>**[SRS\_Can\_01022]** The CAN Interface shall support the

<span id="page-25-10"></span>**[SRS\_Can\_01027]** The CAN Interface shall provide a

mode.

<span id="page-25-11"></span>**[SRS\_Can\_01028]** The CAN Interface shall provide a

state

layer

<span id="page-25-13"></span>**[SRS\_Can\_01125]** The CAN stack shall ensure not to

<span id="page-25-4"></span>**[SRS\_Can\_01114]** Data Consistency of L-PDUs to

<span id="page-25-1"></span>**[SRS\_Can\_01126]** The CAN stack shall be able to

<span id="page-25-14"></span>**[SRS\_Can\_01129]** The CAN Interface module shall

<span id="page-25-15"></span>**[SRS\_Can\_01130]** Receive Status Interface of CAN Interface

<span id="page-25-16"></span>**[SRS\_Can\_01131]** The CAN Interface module shall

in parallel

<span id="page-25-19"></span>**[SRS\_Can\_01029]** The CAN Interface shall report

4

[\[SWS\\_CANIF\\_00179\]](#page-60-2)

[\[SWS\\_CANIF\\_00286\]](#page-59-1)

[\[SWS\\_CANIF\\_00939\]](#page-90-0)

[\[SWS\\_CANIF\\_91002\]](#page-85-4)

[\[SWS\\_CANIF\\_91001\]](#page-88-3)

[\[SWS\\_CANIF\\_00911\]](#page-116-2)

[\[SWS\\_CANIF\\_00281\]](#page-41-2) [\[SWS\\_CANIF\\_00877\]](#page-40-0)

[\[SWS\\_CANIF\\_00243\]](#page-91-0) [\[SWS\\_CANIF\\_00877\]](#page-40-0)

[\[SWS\\_CANIF\\_00162\]](#page-91-1) [\[SWS\\_CANIF\\_00677\]](#page-56-1) [\[SWS\\_CANIF\\_00877\]](#page-40-0) [\[SWS\\_CANIF\\_00893\]](#page-92-2)

[\[SWS\\_CANIF\\_00903\]](#page-23-3) [\[SWS\\_CANIF\\_00904\]](#page-43-0) [\[SWS\\_CANIF\\_00905\]](#page-48-4) [\[SWS\\_CANIF\\_00906\]](#page-52-0)

[\[SWS\\_CANIF\\_91011\]](#page-118-1) [\[SWS\\_CANIF\\_91012\]](#page-119-1) [\[SWS\\_CANIF\\_91013\]](#page-120-1) [\[SWS\\_CANIF\\_91014\]](#page-117-1)

[\[SWS\\_CANIF\\_00162\]](#page-91-1) [\[SWS\\_CANIF\\_00677\]](#page-56-1) [\[SWS\\_CANIF\\_00893\]](#page-92-2) [\[SWS\\_CANIF\\_00937\]](#page-76-1) [\[SWS\\_CANIF\\_00938\]](#page-76-2) [\[SWS\\_CANIF\\_00939\]](#page-90-0) [\[SWS\\_CANIF\\_00940\]](#page-92-3) [\[SWS\\_CANIF\\_00941\]](#page-93-0) [\[SWS\\_CANIF\\_00942\]](#page-93-1) [\[SWS\\_CANIF\\_00943\]](#page-93-2) [\[SWS\\_CANIF\\_00944\]](#page-100-2) [\[SWS\\_CANIF\\_00945\]](#page-126-0) [\[SWS\\_CANIF\\_00946\]](#page-126-1) [\[SWS\\_CANIF\\_00947\]](#page-126-2) [\[SWS\\_CANIF\\_00948\]](#page-126-3) [\[SWS\\_CANIF\\_00949\]](#page-126-4) [\[SWS\\_CANIF\\_00950\]](#page-127-2) [\[SWS\\_CANIF\\_00951\]](#page-65-0) [\[SWS\\_CANIF\\_00952\]](#page-65-1) [\[SWS\\_CANIF\\_00953\]](#page-65-2) [\[SWS\\_CANIF\\_00954\]](#page-65-3) [\[SWS\\_CANIF\\_00955\]](#page-65-4) [\[SWS\\_CANIF\\_00956\]](#page-66-1) [\[SWS\\_CANIF\\_00957\]](#page-91-2)

[\[SWS\\_CANIF\\_CONSTR\\_00001\]](#page-244-1) [\[SWS\\_CANIF\\_CONSTR\\_00002\]](#page-244-2) [\[SWS\\_CANIF\\_CONSTR\\_00003\]](#page-245-0) [\[SWS\\_CANIF\\_CONSTR\\_00004\]](#page-245-1) [\[SWS\\_CANIF\\_CONSTR\\_00005\]](#page-245-2) [\[SWS\\_CANIF\\_CONSTR\\_00006\]](#page-245-3) [\[SWS\\_CANIF\\_CONSTR\\_00007\]](#page-245-4) [\[SWS\\_CANIF\\_CONSTR\\_00008\]](#page-245-5) [\[SWS\\_CANIF\\_CONSTR\\_00009\]](#page-246-0) [\[SWS\\_CANIF\\_CONSTR\\_00010\]](#page-246-1) [\[SWS\\_CANIF\\_CONSTR\\_00011\]](#page-246-2) [\[SWS\\_CANIF\\_CONSTR\\_00012\]](#page-246-3) [\[SWS\\_CANIF\\_CONSTR\\_00013\]](#page-246-4) [\[SWS\\_CANIF\\_CONSTR\\_00014\]](#page-247-0)

[\[SWS\\_CANIF\\_00056\]](#page-53-1) [\[SWS\\_CANIF\\_00383\]](#page-49-1) [\[SWS\\_CANIF\\_00739\]](#page-56-2) [\[SWS\\_CANIF\\_00885\]](#page-122-3)

[\[SWS\\_CANIF\\_00967\]](#page-53-2)

5

27 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Requirement Description Satisfied by**

provide a service to check for validation of a CAN wake-up event

Standard (11bit) and Extended (29bit)

Standard (11bit) and Extended (29bit) Identifiers at same time on one

service to check for a CAN Wake-up

CAN and CAN FD frames

controller error state

an interface for de-initialization

function to return the current CAN

function to provide received and transmitted frames to the Bus

shall secure that the first message on the bus is the wakeup frame.

<span id="page-26-7"></span>**[SRS\_Can\_01136]** The CAN Interface module shall

<span id="page-26-1"></span>**[SRS\_Can\_01140]** The CAN Interface shall support both

Identifiers

<span id="page-26-2"></span>**[SRS\_Can\_01141]** The CAN Interface shall support both

network

<span id="page-26-6"></span>**[SRS\_Can\_01151]** The CAN Interface shall provide a

event.

<span id="page-26-3"></span>**[SRS\_Can\_01162]** CAN Interface shall support classic

<span id="page-26-8"></span>**[SRS\_Can\_01168]** The CAN Interface shall implement

<span id="page-26-9"></span>**[SRS\_Can\_01169]** The CAN interface shall provide a

<span id="page-26-0"></span>**[SRS\_Can\_01172]** The CAN Interface shall provide a

Mirroring

<span id="page-26-10"></span>**[SRS\_Can\_01181]** If partial networking is used, the ECU

<span id="page-26-5"></span>**[SRS\_Can\_02003]** The CAN Interface shall support CAN XL frames

<span id="page-26-4"></span>**[SRS\_Can\_02004]** CanIf Forwarding of L-PDUs to

L-SDU Router

[\[SWS\\_CANIF\\_00056\]](#page-53-1) [\[SWS\\_CANIF\\_00075\]](#page-63-1) [\[SWS\\_CANIF\\_00383\]](#page-49-1) [\[SWS\\_CANIF\\_00489\]](#page-63-2) [\[SWS\\_CANIF\\_00665\]](#page-29-2) [\[SWS\\_CANIF\\_00666\]](#page-32-1) [\[SWS\\_CANIF\\_00739\]](#page-56-2) [\[SWS\\_CANIF\\_00953\]](#page-65-2)

4

**Table 6.1: Requirements Tracing**

28 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Requirement Description Satisfied by**

communication stack shall be notified by the CAN Interface via the L-SDU Router about an occurred reception

<span id="page-27-0"></span>**[SRS\_Can\_02005]** The appropriate higher

<span id="page-28-0"></span>**7 Functional specification**

The services of [CanIf](#page-13-1) can be divided into the following main groups:

services are called within the corresponding *ISRs* in [CanDrv](#page-13-4).

[CanDrv](#page-13-4) processes interrupts triggered by the [CAN Controller](#page-14-0). [CanIf](#page-13-1), which is event based, is notified when an event occurs. In this case the relevant [CanIf](#page-13-1)

[CanDrv](#page-13-4) is triggered by the [SchM](#page-13-14) and performs subsequent processes (*Polling Mode*). In this case Can\_MainFunction\_<Write/Read/BusOff/Wakeup/- Transceiver>() must be called periodically within a defined time interval. [CanIf](#page-13-1) is notified by [CanDrv](#page-13-4) about events (*Reception*, *Transmission*, *BusOff*, *Timeout*), that occurred in one of the [CAN Controllers](#page-14-0), equally to the interrupt driven operation. [CanDrv](#page-13-4) is responsible for the update of the corresponding information which belongs to the occurred event in the [CAN Controller](#page-14-0), for example

The functionality can be divided between *interrupt driven* and *polling driven* opera-

Examples: Polling driven *FullCAN* reception and interrupt driven *BasicCAN* recep-

This specification describes a unique interface, which is valid for all three types of operation modes. Summarized, [CanIf](#page-13-1) works in the same way, either if any events are processed on interrupt, task level or mixed. The only difference is the call context and probably the way of interruption of the notifications: *pre-emptive* or *co-operative*. All

29 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-28-1"></span>**7.1 General Functionality**

• Transmit request services

• Transmit confirmation services

• Reception indication services

• PDU mode control services

Possible applications of [CanIf](#page-13-1):

reception of a [L-PDU](#page-13-3).

iii. Mixed Mode: interrupt and polling driven [CanDrv](#page-13-4)

tion mode depending on the used [CAN Controllers](#page-14-0).

services are performed in accordance with the configuration.

The following paragraphs describe the functionality of [CanIf](#page-13-1).

tion, polling driven transmit and interrupt driven reception, etc.

• Controller mode control services

• Initialization

i. Interrupt Mode

ii. Polling Mode

<span id="page-29-0"></span>**7.2 Hardware object handles**

*Upstream requirements:* [SRS\\_Can\\_01001](#page-25-0)

concrete CAN hardware buffer properties.

of hardware.

[Drv](#page-13-4):

c

<span id="page-29-2"></span>**[SWS\_CANIF\_00665]**

module.c

<span id="page-29-1"></span>**[SWS\_CANIF\_00023]**

identifier for communication buffers of the CAN mailbox.

access it exclusively via [CanDrv](#page-13-4) interface services.c

• [Hardware Transmit Handle](#page-14-3) ([HTH](#page-13-16)) and

• [Hardware Receive Handle](#page-14-4) ([HRH](#page-13-17)).

*Upstream requirements:* [SRS\\_Can\\_02005](#page-27-0)

[Hardware Object Handles](#page-13-15) ([HOH](#page-13-15)) for transmission ([HTH](#page-13-16)) as well as for reception [\(](#page-13-17) [HRH](#page-13-17)) represent an abstract reference to a *CAN mailbox structure*, that contains CAN related parameters such as [CanId](#page-13-18), DLC and data. Based on the CAN hardware buffer abstraction each [Hardware Object](#page-14-2) is referenced in [CanIf](#page-13-1) independent of the CAN hardware buffer layout. The [HOH](#page-13-15) is used as a parameter in the calls of [CanDrv](#page-13-4)'s interface services and is provided by [CanDrv](#page-13-4)'s configuration and used by [CanDrv](#page-13-4) as

[CanIf](#page-13-1) acts only as user of the [Hardware Object Handle](#page-13-15), but does not interpret it on the basis of hardware specific information. [CanIf](#page-13-1) therefore remains independent

d[CanIf](#page-13-1) shall avoid direct access to hardware specific communication buffers and shall

Rationale for [\[SWS\\_CANIF\\_00023\]](#page-29-1): [CanIf](#page-13-1) remains independent of hardware, because [CanDrv](#page-13-4) interfaces are called with [HOH](#page-13-15) parameters, which abstract from the

Each [CAN Controller](#page-14-0) can provide multiple [CAN Transmit Hardware Objects](#page-14-2) in the CAN mailbox. These can be logically linked to one entire pool of [Hardware](#page-14-2)

**[SWS\_CANIF\_00662]** d[CanIf](#page-13-1) shall use two types of [HOHs](#page-13-15) to enable access to [Can-](#page-13-4)

**[SWS\_CANIF\_00291]** dDefinition of [HRH](#page-13-17): The [HRH](#page-13-17) shall be a handle referencing a

dThe [HRH](#page-13-17) shall enable [CanIf](#page-13-1) to use *BasicCAN* or a *FullCAN* reception method of the referenced reception unit and to indicate a Received [L-SDU](#page-13-2) to a target upper layer

30 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

logical [Hardware Receive Object](#page-14-2) of the CAN Controller mailbox.c

[Objects](#page-14-2) (multiplexed [Hardware Objects](#page-14-2)) and thus addressed by one [HTH](#page-13-16).

**[SWS\_CANIF\_00663]** dIf the [HRH](#page-13-17) references a reception unit configured for *BasicCAN*

**[SWS\_CANIF\_00664]** dIf multiple [HRHs](#page-13-17) are used, each [HRH](#page-13-17) shall belong at least to a

31 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*reception*, software filtering shall be enabled in [CanIf](#page-13-1).c

single or fixed group of Rx [L-SDU](#page-13-2) (CanRxPduIds).c

The [HRH](#page-13-17) can be configured to receive

• one single [CanId](#page-13-18) (*FullCAN*)

• all [CanIds](#page-13-18).

• a group of single [CanIds](#page-13-18) (*BasicCAN*)

• a range/area of [CanIds](#page-13-18) (*BasicCAN*) or

**Figure 7.1: Mapping between PDU Ids and HW object handles**

32 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**[SWS\_CANIF\_00292]** dDefinition of [HTH](#page-13-16): The [HTH](#page-13-16) shall be a handle referencing a

dThe [HTH](#page-13-16) shall enable [CanIf](#page-13-1) to use *BasicCAN* or *FullCAN* transmission method of the referenced transmission unit and to confirm a transmitted [L-SDU](#page-13-2) to a target upper

<span id="page-32-2"></span>**[SWS\_CANIF\_00466]** dEach [CanIf Tx L-PDU](#page-14-5) shall statically be assigned to one [CanIfBufferCfg](#page-239-1) configuration container at configuration time (see [CanIfTxP-](#page-197-0)

Rationale for [\[SWS\\_CANIF\\_00466\]](#page-32-2): [CanIf Tx L-PDUs](#page-14-5) do not refer [HTHs](#page-13-16), but [Can-](#page-239-1)

**[SWS\_CANIF\_00667]** dIf multiple [HTHs](#page-13-16) are used, each [HTH](#page-13-16) shall belong to a single or

**[SWS\_CANIF\_00115]** d[CanIf](#page-13-1) shall be able to use all [HRHs](#page-13-17) and [HTHs](#page-13-16) of one [CanDrv](#page-13-4)

The dedicated [HRHs](#page-13-17) and [HTHs](#page-13-16) are derived from the configuration set of [CanDrv](#page-13-4). The definition of [HTH](#page-13-16)/[HRH](#page-13-17) inside the numbering area and [Hardware Objects](#page-14-2) is up to

[CanIf](#page-13-1) offers general access to the [CAN L-SDU](#page-13-2) related data for upper layers. Attributes of the following table are represented as configuration parameters and are

[CAN Identifier](#page-13-18) ([CanId](#page-13-18))

[CanIfRxPduDataLength](#page-203-0)

Specification of CAN Driver])

(see [CanIfRxPduCanIdRange](#page-210-0)),

[CanIfTxPduCanId](#page-193-0), range of [CanIds](#page-13-18) per *PDU*

[CanIfRxPduCanId](#page-201-0), [CanIfRxPduCanIdMask](#page-202-0)

Type of [CAN Identifier](#page-13-18) (*StandardCAN*, *ExtendedCAN*) referenced from [CanDrv](#page-13-4) via [CanIfHthIdSymRef](#page-232-1), [CanIfHrhIdSymRef](#page-235-0)

**CAN Interface specific attributes CAN Protocol Control Information (PCI)**

[HTH](#page-13-16)/[HRH](#page-13-17) of the [CAN Controller](#page-14-0) Data Length and Data Length Code (*DLC*)

33 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Target ID for the upper layer [LSduR](#page-13-19) Reference to the PDU data (see [\[1,](#page-16-2)

logical [Hardware Transmit Object](#page-14-2) of the CAN Controller mailbox.c

<span id="page-32-1"></span>**[SWS\_CANIF\_00666]**

layer module.c

[duBufferRef](#page-197-0)).c

[CanDrv](#page-13-4).

<span id="page-32-0"></span>**7.3 Static L-PDUs**

specified in [Chapter](#page-170-0) [10:](#page-170-0)

Method of SW filtering

[CanIfRxPduId](#page-204-0)

[CanIfPrivateSoftwareFilterType](#page-174-0)

Direction of [L-PDU](#page-13-3) (Tx, Rx) [CanIfTxPduId](#page-194-0),

*Upstream requirements:* [SRS\\_Can\\_02005](#page-27-0)

[IfBufferCfg](#page-239-1), which in turn do refer [HTHs](#page-13-16).

fixed group of [Tx L-PDU](#page-14-5) (CanTxPduIds).c

as common, single numbering area starting with zero.c

Type of [Transmit L-PDU](#page-14-5) (STATIC, DYNAMIC)

[CanIf](#page-13-1) supports activation and deactivation of all [L-PDUs](#page-13-3) belonging to one [CAN Con](#page-14-0)[troller](#page-14-0) for transmission as well as for reception (see [7.19.2,](#page-61-0) see [CanIf\\_SetPdu-](#page-97-2)

Each [L-PDU](#page-13-3) is associated with an upper layer module in order to ensure correct dispatching during reception, transmission confirmation, and data access. Each upper layer module can use the [L-PDUs](#page-13-3) to serve different [CAN Controllers](#page-14-0) simultane-

According to the *PDU* architecture defined for the entire AUTOSAR communication stack (see [\[11,](#page-16-12) Layered Software Architecture]), the usage of [L-PDUs](#page-13-3) is split in two

• For transmission request and transmission/reception polling API the upper layer module uses the [L-SDU](#page-13-2) ID (CanTxPduId/CanRxPduId) defined by [CanIf](#page-13-1) as

• For all callback APIs, which are invoked by [CanIf](#page-13-1) at upper layer modules, [CanIf](#page-13-1) passes the target PduId defined by each upper layer module as parameter.

The principle is that the caller must use the defined target [L-PDU](#page-13-3)/[L-SDU](#page-13-2) Id of the

If power on initialization is not performed and upper layer performs transmit requests to [CanIf](#page-13-1), no [L-SDUs](#page-13-2) are transmitted to lower layer and *DET* shall be invoked. Thus, no un-initialized data can be transmitted on the network. Behavior of [L-PDU](#page-13-3)/[L-SDU](#page-13-2)

[CanIf](#page-13-1) shall support the ability to filter incoming messages using the [CanIfRxPdu-](#page-202-0)[CanIdMask](#page-202-0). The filtering shall be done by comparing the incoming [CanId](#page-13-18) with the stored [CanIfRxPduCanId](#page-201-0) after applying the [CanIfRxPduCanIdMask](#page-202-0) to both IDs. This should be done after the filtering of regular [CanIds](#page-13-18) without mask, to allow for separate handling of some of the [CanIds](#page-13-18) that fall into the range defined by the mask

Additionally, DYNAMIC Tx and Rx [L-SDUs](#page-13-2) shall be supported, where the [CanId](#page-13-18) resides

During transmission of dynamic [L-SDUs](#page-13-2), when a [CanIfTxPduCanIdMask](#page-193-1) is defined, [t](#page-13-18)he variable parts of the [CanId](#page-13-18) provided via the MetaData must be merged with the

34 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

transmitting function is specified in detail in [Section](#page-89-0) [8.3.6.](#page-89-0)

[Mode\(\)](#page-97-2), [\[SWS\\_CANIF\\_00008\]](#page-97-3)). For [L-PDU](#page-13-3) mode control refer to [Section](#page-60-0) [7.19.](#page-60-0)

Type of [Tx/Rx L-PDU](#page-14-1) (*FullCAN*, *BasicCAN*) [CanIfHthIdSymRef](#page-232-1), [CanIfHrhIdSymRef](#page-235-0)

[CanIfTxPduType](#page-196-0)

ously.

callee.

different ways:

parameter.

<span id="page-33-0"></span>**7.4 Dynamic L-PDUs**

or a [CanId](#page-13-18) based range.

in the MetaData of the [L-SDU](#page-13-2).

[CanId](#page-13-18) by using this mask. When no [CanIfTxPduCanIdMask](#page-193-1) and no [CanIfTxPdu-](#page-193-0)

During reception of dynamic [L-SDUs](#page-13-2), the received [CanId](#page-13-18) shall be placed in the [L-SDU](#page-13-2) MetaData. The content of the MetaData is independent of the [CanIfRxPduCanId-](#page-202-0)

**[SWS\_CANIF\_00844]** d[CanIf](#page-13-1) shall support dynamic [L-PDUs](#page-13-3), where the [CanId](#page-13-18) or

Definition of dynamic [Transmit L-PDUs](#page-14-5): [L-PDUs](#page-13-3) which allow reconfiguration of the [CanId](#page-13-18) during runtime ([CanIfTxPduType](#page-196-0)) or where the ID or parts thereof are pro-

The Data Length and the pointer to the data buffer are both determined by the upper

The function [CanIf\\_SetDynamicTxId\(\)](#page-100-3) (see [\[SWS\\_CANIF\\_00189\]](#page-100-4)) reconfigures

**[SWS\_CANIF\_00188]** d[CanIf](#page-13-1) shall process the two most significant bits of the [CanId](#page-13-18) (see [\[1,](#page-16-2) Specification of CAN Driver], definition of Can\_IdType [*SWS\_Can\_00416*]) to determine which type of [CanId](#page-13-18) is used and thus how the dynamic [Transmit L-PDU](#page-14-5)

**[SWS\_CANIF\_00673]** dThe CanIf shall guarantee data consistency of the [CanId](#page-13-18) in case of running function [CanIf\\_SetDynamicTxId\(\)](#page-100-3). This service may be interrupted by a *pre-emptive* call of [CanIf\\_Transmit\(\)](#page-89-4) affecting the same L-PDU,

**[SWS\_CANIF\_00855]** dIf [CanIfTxPduCanIdMask](#page-193-1) and [CanIfTxPduCanId](#page-193-0) are

**[SWS\_CANIF\_00856]** d[CanIfTxPduCanIdMask](#page-193-1) shall be ignored when meta data

**[SWS\_CANIF\_00854]** dIf the MetaDataItem CAN\_ID\_32, [CanIfTxPduCanIdMask](#page-193-1) [a](#page-193-0)nd [CanIfTxPduCanId](#page-193-0) are available, [CanIfTxPduCanIdMask](#page-193-1) defines the bits in

35 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

layer module at call of [CanIf\\_Transmit\(\)](#page-89-4) and cannot be reconfigured.

the [CanId](#page-13-18) of a dynamic [L-PDU](#page-13-3) with [CanIfTxPduType](#page-196-0).

omitted, the [CanId](#page-13-18) is directly taken from the MetaData.c

configuration does not contain CAN\_ID\_32 for this [L-SDU](#page-13-2).c

[CanId](#page-193-0) are configured, the MetaData shall be used directly as [CanId](#page-13-18).

relevant parts of the [CanId](#page-13-18) are placed in the MetaData of a [L-SDU](#page-13-2).c

[Mask](#page-202-0) parameter.

<span id="page-34-0"></span>**7.4.1 Dynamic Transmit L-PDUs**

vided as MetaData of the [L-SDU](#page-13-2).

shall be transmitted.c

see [\[SWS\\_CANIF\\_00064\]](#page-54-2).c

[CanIfTxPduCanId](#page-193-0) and the bits of the Can\_IdType derived from CanIfTxPdu-CanIdType that shall appear in the actual [CanId](#page-13-18), the other bits are taken from the

Note: The resulting ID could be calculated in the following way: ([CanIfTxPduCanId](#page-193-0) & [CanIfTxPduCanIdMask](#page-193-1)) | (<dynamic ID parts> & ∼[CanIfTxPduCanIdMask](#page-193-1))

**[SWS\_CANIF\_00857]** d[CanIf\\_Init\(\)](#page-85-2) (see [\[SWS\\_CANIF\\_00085\]](#page-85-5)) initializes the [CanIds](#page-13-18) of the dynamic [Transmit L-PDUs](#page-14-5) with [CanIfTxPduType](#page-196-0) to the value con-

Definition of dynamic [Receive L-PDUs](#page-14-1): L-PDUs that correspond to a set of [CanIds](#page-13-18), where the actually received [CanId](#page-13-18) is provided to upper layers as part of the PDU data.

**[SWS\_CANIF\_00847]** dConfiguration shall ensure that dynamic [Receive L-PDUs](#page-14-1) use an ID range or a mask and that the MetaDataItem CAN\_ID\_32 is configured for the [L-SDU](#page-13-2). Besides, the software filtering must be enabled for these [L-SDUs](#page-13-2).c

**[SWS\_CANIF\_00848]** dUpon reception of a dynamic [L-SDU](#page-13-2), [CanIf](#page-13-1) shall place the

A physical channel is linked with one CAN Controller and one CAN Transceiver, whereas one or multiple physical channels may be connected to a single network.

The CanIf provides services to control all CAN devices like CAN Controllers and CAN Transceivers of all supported ECU's CAN channel. Those APIs are used by the CanSm to provide a network view to the [ComM](#page-13-20) (see [\[3\]](#page-16-4)) used to perform *wake up* and *sleep*

The CanIf passes status information provided by the CanDrv and CanTrcv separately for each physical channel as status information for the CanSm ([<User\\_Controller-](#page-140-2)

36 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

MetaData.c

figured via [CanIfTxPduCanId](#page-193-0).c

<span id="page-35-0"></span>**7.4.2 Dynamic receive L-PDUs**

<span id="page-35-1"></span>**7.5 Physical channel view**

[BusOff>\(\)](#page-140-2), refer to [\[SWS\\_CANIF\\_00014\]](#page-140-1)).

[CanId](#page-13-18) in the MetaDataItem of type CAN\_ID\_32.c

request for all physical channels connected to a single network.

**[SWS\_CANIF\_00653]** dThe CanIf shall provide a ControllerId, which abstracts from the different Controllers of the different CanDrv instances. The range of the ControllerIds within the CanIf shall start with '0'. It shall be configurable via [CanIfC-](#page-223-1)

**CanIf CanDrv A CanDrv B**

ControllerId 2 Controller 0

**[SWS\_CANIF\_00655]** dThe CanIf shall provide a TransceiverId, which abstracts from the different Transceivers of the different CanTrcv instances. The range of the TransceiverIds within the CanIf shall start with '0'. It shall be configurable via

**CanIf CanDrv A CanDrv B**

TransceiverId 2 Transceiver 0

During the notification process the CanIf maps the original CAN Controller or CAN Transceiver parameter from the Driver module to the CanSm. This mapping is done as the referenced CAN Controller or CAN Transceiver parameters are configured with the

37 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

TransceiverId 0 Transceiver 0

TransceiverId 1 Transceiver 1

abstracted CanIf parameters ControllerId or TransceiverId.

ControllerId 0 Controller 0

ControllerId 1 Controller 1

[trlId](#page-223-1).c

Example:

[CanIfTrcvId](#page-229-0).c

Example:

**Figure 7.2: Physical channel view definition example A**

The CanIf supports multiple physical CAN channels. These have to be distinguished by the CanSm for network control. The CanIf API provides request and read control

Moreover the CanIf does not distinguish between dedicated types of CAN physical layers (i.e. *Low-Speed CAN* or *High-Speed CAN*), to which one or multiple CAN Con-

38 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

for multiple underlying physical CAN channels.

trollers are connected.

**Figure 7.3: Physical channel view definition example B**

The CAN Hardware Unit combines one or multiple CAN Controller modules of the same type, which may be located on-chip or as external standalone devices. Each

If different types of [CAN Controllers](#page-14-0) are used, also different types of [CanDrvs](#page-13-4) have to be applied with a unified API to [CanIf](#page-13-1). [CanIf](#page-13-1) collects information about number and types of [CAN Controllers](#page-14-0) and their [Hardware Objects](#page-14-2) at configuration time. This allows transparent and hardware independent access to the [CAN Controllers](#page-14-0) from upper layer modules using [HOHs](#page-13-15) (refer to [Section](#page-29-0) [7.2](#page-29-0) ["Hardware object handles"](#page-29-0)

[Figure](#page-39-1) [7.4](#page-39-1) shows a CAN Hardware Unit consisting of two CAN Controllers of the same

39 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CAN Hardware Unit is served by the corresponding [CanDrv](#page-13-4).

and [Section](#page-69-2) [7.24](#page-69-2) ["Multiple CAN Driver support"](#page-69-2)).

type connected to two physical channels:

<span id="page-38-0"></span>**7.6 CAN Hardware Unit**

<span id="page-39-1"></span>**Figure 7.4: Typical CAN Hardware Unit**

CAN XL hardware has an entirely different approach for accessing the frames using

[CanIf](#page-13-1) distinguishes between *BasicCAN* and *FullCAN* handling for activation of soft-

A CAN mailbox ([Hardware Object](#page-14-2)) for *FullCAN* operation only enables transmission or reception of single [CanIds](#page-13-18). Accordingly, *BasicCAN* operation of one [Hardware](#page-14-2)

A [Hardware Receive Object](#page-14-2) for configured *BasicCAN* reception is able to receive a range of [CanIds](#page-13-18), which pass its hardware acceptance filter. This range may exceed the list of predefined [Rx L-PDUs](#page-14-1) to be received by this [HRH](#page-13-17). Therefore, [CanIf](#page-13-1) subsequently shall execute software filtering to pass only the predefined list of [Rx L-PDUs](#page-14-1)

40 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-39-0"></span>**7.7 BasicCAN and FullCAN reception**

This chapter only applies to CAN 2.0 and [CAN FD](#page-13-21).

[Object](#page-14-2) enables to transmit or receive a range of [CanIds](#page-13-18).

descriptors and queues, similar to Ethernet.

ware acceptance filtering.

to the corresponding upper layer modules. For more details please refer to [Section](#page-64-1)

**[SWS\_CANIF\_00467]** d[CanIf](#page-13-1) shall configure and store an order on [HTHs](#page-13-16) and [HRHs](#page-13-17) for all [HOHs](#page-13-15) derived from the configuration containers [CanIfHthCfg](#page-232-2) and [Can-](#page-233-1)

**[SWS\_CANIF\_00468]** d[CanIf](#page-13-1) shall reference a hardware acceptance filter for each [HOH](#page-13-15) derived from the configuration parameters [CanIfHthIdSymRef](#page-232-1) and [Can-](#page-235-0)

The main difference between *BasicCAN* and *FullCAN* operation is in the need of a software acceptance filtering mechanism (see [Section](#page-64-1) [7.20](#page-64-1) ["Software receive filter"](#page-64-1)).

<span id="page-40-1"></span>**[SWS\_CANIF\_00469]** d[CanIf](#page-13-1) shall give the possibility to configure and store a software acceptance filter for each [HRH](#page-13-17) of type *BasicCAN* configured by parameter [Can-](#page-234-0)

**[SWS\_CANIF\_00211]** d[CanIf](#page-13-1) shall execute the software acceptance filter from [\[SWS\\_CANIF\\_00469\]](#page-40-1) for the [HRH](#page-13-17) passed by callback function [CanIf\\_RxIndica-](#page-124-1)

*BasicCAN* and *FullCAN* objects may coexist in a single configuration setup. Multiple *BasicCAN* and *FullCAN* receive objects can be used, if provided by the underlying [CAN](#page-14-0)

dIf [CanIf](#page-13-1) receives a [L-PDU](#page-13-3) (see [CanIf\\_RxIndication\(\)](#page-124-1)), it shall perform the following comparisons to select the correct reception [L-SDU](#page-13-2) configured in CanIfRxP-

• compare [CanIfRxPduCanId](#page-201-0) with the passed Mailbox->CanId (Can\_Id-

• compare [CanIfRxPduCanIdType](#page-202-1) with the two most significant bits of the

Basically, [CanIf](#page-13-1) supports reception either of *Standard CAN IDs* or *Extended CAN IDs* on one [Physical CAN Channel](#page-14-6) by the parameters [CanIfTxPduCanIdType](#page-194-1) and

41 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Upstream requirements:* [SRS\\_Can\\_01140,](#page-26-1) [SRS\\_Can\\_01141,](#page-26-2) [SRS\\_Can\\_01162](#page-26-3)

Type) excluding the two most significant bits

passed Mailbox->CanId (Can\_IdType)

[7.20](#page-64-1) ["Software receive filter"](#page-64-1).

[IfHrhCfg](#page-233-1).c

[tion\(\)](#page-124-1).c

duCfg:

c

[Controllers](#page-14-0).

<span id="page-40-0"></span>**[SWS\_CANIF\_00877]**

[CanIfRxPduCanIdType](#page-202-1).

[IfHrhIdSymRef](#page-235-0).c

[IfHrhSoftwareFilter](#page-234-0).c

<span id="page-41-2"></span>**[SWS\_CANIF\_00281]**

<span id="page-41-0"></span>**7.8 Initialization**

(see [\[SWS\\_CANIF\\_00001\]](#page-85-3)).

<span id="page-41-1"></span>**7.9 Transmit request**

[Section](#page-138-0) [8.6.3\)](#page-138-0).

ject.

*Upstream requirements:* [SRS\\_Can\\_01140](#page-26-1)

[Physical Channel](#page-14-6) (= mixed mode operation).c

[receive filter"](#page-64-1)) must be able to deal with both type of [CanIds](#page-13-18).

variants of implementations, no configuration options are available.

services (refer to [\[1\]](#page-16-2) and [\[2,](#page-16-3) Specification of CAN Transceiver Driver]).

d[CanIf](#page-13-1) shall accept and handle *StandardCAN IDs* and *ExtendedCAN IDs* on the same

In a mixed mode operation *Standard CAN IDs* and *Extended CAN IDs* can be used mixed at the same time on the same CAN network. Mixed mode operation can be accomplished, if the *BasicCAN*/*FullCAN* [Hardware Objects](#page-14-2) have been configured separately for either *StandardCAN* or *ExtendedCAN* operation using configuration parameters [CanIfTxPduCanIdType](#page-194-1) and [CanIfRxPduCanIdType](#page-202-1). In case of mixed mode operation the software acceptance filter algorithm (see [Section](#page-64-1) [7.20](#page-64-1) ["Software](#page-64-1)

[\[SWS\\_CANIF\\_00281\]](#page-41-2) is an optional feature. This feature can be realized by different

The [EcuM](#page-13-9) calls the CanIf's function [CanIf\\_Init\(\)](#page-85-2) for initialization of the entire CanIf (see [\[SWS\\_CANIF\\_00001\]](#page-85-3)). All global variables and data structures are initialized including flags and buffers during the initialization process. The EcuM executes initialization of [CanDrvs](#page-13-4) and CanTrcvs separately by call of their corresponding initialization

The CanIf expects that the CAN Controller remains in *STOPPED* mode like after power-on reset after the initialization process has been completed. In this mode the CanIf and CanDrv are neither able to transmit nor receive [CAN L-PDUs](#page-13-3)

If re-initialization of the entire CAN modules during runtime is required, the [EcuM](#page-13-9) shall invoke the CanSm (see [\[3\]](#page-16-4)) to initiate the required state transitions of the CAN Controller by call of CAN Interface module's API service [CanIf\\_SetControllerMode](#page-86-2) [\(\)](#page-86-2). The CanIf maps the calls from CanSm to calls of the respective [CanDrvs](#page-13-4) (see

[CanIf](#page-13-1)'s transmit request function [CanIf\\_Transmit\(\)](#page-89-4) ([\[SWS\\_CANIF\\_00005\]](#page-89-3)) is a common interface for upper layers to transmit [L-PDUs](#page-13-3) on the CAN network. The upper communication layer modules initiate the transmission only via [CanIf](#page-13-1)'s services without direct access to [CanDrv](#page-13-4). The initiated [Transmit Request](#page-15-0) is successfully completed, if [CanDrv](#page-13-4) could write the [L-PDU](#page-13-3) data into the CAN hardware transmit ob-

42 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Upper layer modules use the API service [CanIf\\_Transmit\(\)](#page-89-4) to initiate a transmit

[CanIf](#page-13-1) performs following actions for [L-PDU](#page-13-3) transmission at call of the service

The transmission is successfully completed, if the transmit request service [CanIf\\_-](#page-89-4)

dIf an L-PDU is requested to be transmitted via a PDU channel mode, which equals [CANIF\\_OFFLINE](#page-83-3), the CanIf shall report the runtime error code [CANIF\\_E\\_STOPPED](#page-80-4) to the Det\_ReportRuntimeError() service of the *DET* and [CanIf\\_Transmit\(\)](#page-89-4)

If the call of Can\_Write() returns with CAN\_BUSY, please refer to [Section](#page-48-2) [7.12](#page-48-2) ["](#page-48-2)

The [Transmit Request](#page-15-0) service [CanIf\\_Transmit\(\)](#page-89-4) is based on [L-PDUs](#page-13-3). The

• Reference to a data structure, which contains [L-SDU](#page-13-2) related data: Pointer to the

The reference to the [L-SDU](#page-13-2) data structure is used as a parameter in several [CanIf](#page-13-1)'s API services, e.g. [CanIf\\_Transmit\(\)](#page-89-4) or the callback service LSduR\_- CanIfRxIndication(). In case the [L-PDU](#page-13-3) is configured for triggered transmission,

43 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Note for [\[SWS\\_CANIF\\_00382\]](#page-42-1): See [Section](#page-61-0) [7.19.2](#page-61-0) ["PDU channel modes"](#page-61-0).

access to the [L-SDU](#page-13-2) specific data is organized by the following parameters:

[L-SDU](#page-13-2), pointer to the MetaData and [L-SDU](#page-13-2) length.

request (refer to [Section](#page-89-0) [8.3.6](#page-89-0) ["CanIf\\_Transmit"](#page-89-0)).

• Check, initialization status of [CanIf](#page-13-1)

• Identify [CanDrv](#page-13-4) (only if multiple [CanDrvs](#page-13-4) are used)

• Call Can\_Write() or CanXL\_Write() of [CanDrv](#page-13-4)

• Determine [HTH](#page-13-16) for access to the CAN hardware transmit object

[CanIf\\_Transmit\(\)](#page-89-4):

[Transmit\(\)](#page-89-4) returns E\_OK.

*Upstream requirements:* [SRS\\_Can\\_01126](#page-25-1)

[Transmit confirmation"](#page-48-2) for further details.

• [Transmit L-PDU](#page-14-5) => [L-SDU](#page-13-2) ID

the [L-SDU](#page-13-2) pointer is a null pointer.

<span id="page-42-0"></span>**7.10 Transmit data flow**

<span id="page-42-1"></span>**[SWS\_CANIF\_00382]**

shall return E\_NOT\_OK.c

Upper layers call CanIf\_Transmit()

 

<span id="page-43-0"></span>**[SWS\_CANIF\_00904]**

*Upstream requirements:* [SRS\\_Can\\_01172](#page-26-0)

on that controller with Can\_Write().c

 - 

> CAN Hardware is free?

 

Call of Can\_Write()

«datastore» Copy data into CAN hardware

[Yes]

[No]

Set transmit request in CAN controller

CanIf\_Transmit() returns with E\_OK

**Figure 7.5: Transmit data flow**

[CanIf](#page-13-1) stores information about the available hardware objects configured for transmission purposes. The function [CanIf\\_Transmit\(\)](#page-89-4) maps the CanTxPduId to the

dIf Bus Mirroring is enabled globally (see [CanIfBusMirroringSupport](#page-177-0)) and has been activated with a call to [CanIf\\_EnableBusMirroring\(\)](#page-116-3) for a [CAN Con](#page-14-0)[troller](#page-14-0), the [CanIf](#page-13-1) shall store the content of each frame before it is transmitted

Note: The frame content should only be provided to the Bus Mirroring module when it was actually sent. Therefore, the content has to be stored so that it can be provided to

44 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

the Bus Mirroring module from within the [CanIf\\_TxConfirmation\(\)](#page-122-1).

corresponding [HTH](#page-13-16) and calls the function Can\_Write() or CanXL\_Write().

 

«datastore» Copy data into transmit buffer

-

Trigger-transmit PDU?

[No] [Yes]

 - 

«datastore» Queue transmit request

<span id="page-44-0"></span>**7.11 Transmit buffering**

XL within [CanIf](#page-13-1) is not supported.

<span id="page-44-1"></span>**7.11.1 General behavior**

Driver might implement software buffers.

tion. Depending on the transmit method, these are:

• The CAN hardware transmit object or

communication on the CAN network.

amount of [CanIfBufferCfg](#page-239-1).

retry the transmit request.

[Request](#page-15-0).

This chapter only applies to CAN 2.0 and [CAN FD](#page-13-21). Using transmit buffering for CAN

Note: In case the buffers provided by the hardware are not sufficient, the CAN XL

At the scope of [CanIf](#page-13-1) the transmit process starts with the call of [CanIf\\_Transmit](#page-89-4) [\(\)](#page-89-4) and it ends with invocation of upper layer module's callback service LSduR\_CanIfTxConfirmation(). During the transmit process [CanIf](#page-13-1), [CanDrv](#page-13-4) and the CAN Mailbox altogether shall store the [L-PDU](#page-13-3) to be transmitted only once at a single loca-

• The [Transmit L-PDU Buffer](#page-14-7) inside [CanIf](#page-13-1), if transmit buffering is enabled.

For triggered transmission, [CanIf](#page-13-1) only has to store the transmit request for the given [L-PDU](#page-13-3) but not its data. The data is fetched just in time by means of the trigger transmit function when the [HTH](#page-13-16) is free (again). A single [Tx L-PDU](#page-14-5), requested for transmission, shall never be stored twice. This behavior corresponds to the usual way of periodic

If transmit buffering is enabled, [CanIf](#page-13-1) will store a [Tx L-PDU](#page-14-5) in a [CanIf Trans](#page-14-7)[mit L-PDU Buffer](#page-14-7) ([CanIfBufferCfg](#page-239-1)), if it is rejected by [CanDrv](#page-13-4) at [Transmit](#page-15-0)

Basically, the overall buffer in [CanIf](#page-13-1) for buffering [Tx L-PDUs](#page-14-5) consits of one or multiple [CanIfBufferCfg](#page-239-1) (see [CanIfBufferCfg](#page-239-1)). Whereas each [CanIfBufferCfg](#page-239-1) is assigned to one or multiple dedicated [CanIfBufferHthRef](#page-240-0) (see [CanIfBuffer-](#page-240-0)[HthRef](#page-240-0)) and can be configured to buffer one or multiple [Tx L-PDUs](#page-14-5). But as already mentioned above only one instance per [Tx L-PDU](#page-14-5) can be buffered in the overall

The behavior of [CanIf](#page-13-1) during [L-PDU](#page-13-3) transmission differs whether transmit buffering is enabled in the configuration setup for the corresponding [Tx L-PDU](#page-14-5), or not. If transmit buffering is disabled and a transmit request to [CanDrv](#page-13-4) fails ([CAN Controller](#page-14-0) mailbox is in use, *BasicCAN*), the [L-PDU](#page-13-3) is not copied to the [CAN Controller](#page-14-0)'s mailbox and [CanIf\\_Transmit\(\)](#page-89-4) returns the value E\_NOT\_OK. If transmit buffering is enabled and a transmit request to [CanDrv](#page-13-4) fails, depending on the CanIfTxBuffer configuration the [L-PDU](#page-13-3) can be stored in a CanIfTxBuffer. In this case the API [CanIf\\_Transmit\(\)](#page-89-4) returns the value E\_OK although the transmission could not be performed. In this case [CanIf](#page-13-1) takes care of the outstanding transmission of the [L-](#page-13-3) [-PDU](#page-13-3) via [CanIf\\_TxConfirmation\(\)](#page-122-1) callback and the upper layer doesn't have to

45 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

The number of available transmit [CanIf Tx L-PDU Buffers](#page-14-7) can be configured completely independent from the number of used [Transmit L-PDUs](#page-14-5) defined in the

As per [\[SWS\\_CANIF\\_00835\]](#page-46-2) a [Tx L-PDU](#page-14-5) refers [HTHs](#page-13-16) via the [CanIfBufferCfg](#page-239-1) configuration container (see [CanIfBufferCfg](#page-239-1)). This is valid if transmit buffering is not needed as well. In this case, the buffer size (see [CanIfBufferSize](#page-240-1)) of the [Can-](#page-239-1)[IfBufferCfg](#page-239-1) has to be set to *0*. Then [CanIfBufferCfg](#page-239-1) configuration container is

[CanIfTxPduBufferRef](#page-197-0), [CanIfBufferCfg](#page-239-1), [CanIfBufferHthRef](#page-240-0) and [CanIf-](#page-240-1)

[CanIf](#page-13-1) tries to store a new [Transmit L-PDU](#page-14-5) or its [Transmit Request](#page-15-0) in the [Transmit L-PDU Buffer](#page-14-7) only, if [CanDrv](#page-13-4) return CAN\_BUSY during a call of Can\_-

dThe [CanIf](#page-13-1) shall support buffering of a CAN L-PDU for *BasicCAN* transmission in the [CanIf](#page-13-1), if parameter [CanIfPublicTxBuffering](#page-183-0) (see [CanIfPublicTxBuffer-](#page-183-0)

**[SWS\_CANIF\_00849]** dFor dynamic [Transmit L-PDUs](#page-14-5), also the [CanId](#page-13-18) has to be

dIf transmit buffering is enabled (see [\[SWS\\_CANIF\\_00063\]](#page-45-2)) and if the call of Can\_- Write() for a PDU configured for direct transmission returns with CAN\_BUSY, [CanIf](#page-13-1) shall check if it is possible to buffer the [CanIf Tx L-PDU](#page-14-5), which was requested to be

When the call of Can\_Write() returns with CAN\_BUSY, [CanDrv](#page-13-4) has rejected the requested transmission of the [L-PDU](#page-13-3) (see [\[1\]](#page-16-2)) because there is no free hardware object

46 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[BufferSize](#page-240-1) describe the possible [CanIfBufferCfg](#page-239-1) configurations.

<span id="page-45-1"></span>**7.11.2.1 Storage of L-PDUs in the transmit L-PDU buffer**

CAN network description file for this ECU.

only used to refer a [HTH](#page-13-16).

<span id="page-45-0"></span>**7.11.2 Buffer characteristics**

Write() (see [\[SWS\\_CANIF\\_00381\]](#page-45-3)).

*Upstream requirements:* [SRS\\_Can\\_01020](#page-25-2)

stored in the CanIfTxBuffer.c

*Upstream requirements:* [SRS\\_Can\\_01126](#page-25-1)

transmitted via Can\_Write() in a CanIfTxBuffer.c

available at time of the transmit request ([Tx request](#page-15-0)).

<span id="page-45-2"></span>**[SWS\_CANIF\_00063]**

[ing](#page-183-0)) is enabled.c

<span id="page-45-3"></span>**[SWS\_CANIF\_00381]**

**[SWS\_CANIF\_00895]** dIf the rejected data length exceeds the configured size, [CanIf](#page-13-1)

• and report runtime error code [CANIF\\_E\\_DATA\\_LENGTH\\_MISMATCH](#page-80-5) to the

dIf transmit buffering is enabled (see [\[SWS\\_CANIF\\_00063\]](#page-45-2)) and if the call of Can\_- Write() for a PDU configured for triggered transmission returns with CAN\_BUSY, [CanIf](#page-13-1) shall check if it is possible to buffer the [Transmit Request](#page-15-0), which was re-

<span id="page-46-2"></span>**[SWS\_CANIF\_00835]** dWhen [CanIf](#page-13-1) checks whether it is possible to buffer a [CanIf Tx L-PDU](#page-14-5) or a [Transmit Request](#page-15-0) (see [\[SWS\\_CANIF\\_00381\]](#page-45-3), [\[SWS\\_CANIF\\_00881\]](#page-46-1)), this shall only be possible, if the [CanIf Tx L-PDU](#page-14-5) is assigned (see [CanIfTxPduBufferRef](#page-197-0)) to a [CanIfBufferCfg](#page-239-1) (see [CanIfBuffer-](#page-239-1)[Cfg](#page-239-1)), which is configured with a buffer size (see [CanIfBufferSize](#page-240-1)) bigger than

The buffer size of any CanIfTxBuffer is only configurable bigger than zero, if transmit buffering is enabled. Additionally the buffer size of a single CanIfTxBuffer is only configurable bigger than zero if the CanIfTxBuffer is not assigned to a FullCAN [HTH](#page-13-16)

**[SWS\_CANIF\_00836]** dIf it is possible to buffer a [CanIf Tx L-PDU](#page-14-5) or a [Transmit](#page-15-0) [Request](#page-15-0), because the buffer size of the assigned CanIfTxBuffer is bigger than zero (see [\[SWS\\_CANIF\\_00835\]](#page-46-2)), [CanIf](#page-13-1) shall buffer a [CanIf Tx L-PDU](#page-14-5) or the [Transmit](#page-15-0) [Request](#page-15-0) in a free buffer element of the assigned CanIfTxBuffer, if the [CanIf Tx](#page-14-5) [L-PDU](#page-14-5) or the [Transmit Request](#page-15-0) is not already buffered in the CanIfTxBuffer.c

dIf it is possible to buffer a [CanIf Tx L-PDU](#page-14-5) or a [Transmit Request](#page-15-0), because the buffer size of the assigned CanIfTxBuffer is bigger than zero (see [\[SWS\\_CANIF\\_00835\]](#page-46-2)), [CanIf](#page-13-1) shall overwrite direct transmitted [CanIf Tx L-](#page-14-5) [-PDU](#page-14-5) in the assigned CanIfTxBuffer, if the [CanIf Tx L-PDU](#page-14-5) is already buffered

47 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

in the CanIfTxBuffer when Can\_Write() returns CAN\_BUSY.c

• buffer the configured amount of data and discard the rest

Det\_ReportRuntimeError() service of the DET.

quested to be transmitted via Can\_Write() in a CanIfTxBuffer.c

shall:

c

zero.c

<span id="page-46-1"></span>**[SWS\_CANIF\_00881]**

(see [CanIfBufferSize](#page-240-1)).

<span id="page-46-0"></span>**[SWS\_CANIF\_00068]**

*Upstream requirements:* [SRS\\_Can\\_01011](#page-25-3)

*Upstream requirements:* [SRS\\_Can\\_01126](#page-25-1)

Note: There is nothing to do for already stored [Transmit Requests](#page-15-0) (see [\[SWS\\_CANIF\\_00068\]](#page-46-0)) due to the fact the data will be catched by [CanDrv](#page-13-4) directly (using [CanIf\\_TriggerTransmit\(\)](#page-121-2)). Therefore, the latest data will be sent

If the order of various transmit requests of different [L-PDUs](#page-13-3) shall be kept, transmit requests of upper layer modules must be connected to previous transmit confirmation notifications. This means that a subsequent [L-PDU](#page-13-3) is requested for transmission by the upper layer modules only, if the transmit confirmation of the previous one was notified

Note: Additionally the order of transmit requests can differ depending on the number

**[SWS\_CANIF\_00837]** dIf the buffer size is greater zero, all buffer elements are busy and [CanIf\\_Transmit\(\)](#page-89-4) is called with a new [L-PDU](#page-13-3) (no other instance of the same [L-PDU](#page-13-3) is already stored in the buffer), then the new [L-PDU](#page-13-3) or its [Transmit Request](#page-15-0)

<span id="page-47-1"></span>**[SWS\_CANIF\_00386]** d[CanIf](#page-13-1) shall evaluate during transmit confirmation (see [\[SWS\\_CANIF\\_00007\]](#page-122-2)), whether pending [CanIf Tx L-PDUs](#page-14-5) or [Transmit](#page-15-0) [Requests](#page-15-0) are stored within the CanIfTxBuffers, which are assigned to the new

**[SWS\_CANIF\_00668]** dIf pending [CanIf Tx L-PDUs](#page-14-5) or [Transmit Requests](#page-15-0) are available in the CanIfTxBuffers as per [\[SWS\\_CANIF\\_00386\]](#page-47-1), then [CanIf](#page-13-1) shall call Can\_Write() for that pending [CanIf Tx L-PDU](#page-14-5) or [Transmit Requests](#page-15-0) (of the one assigned to the new [Hardware Transmit Object](#page-14-2)) with the highest priority

<span id="page-47-2"></span>**[SWS\_CANIF\_00070]** d[CanIf](#page-13-1) shall transmit [L-PDUs](#page-13-3) or [Transmit Requests](#page-15-0) stored in the [Transmit L-PDU Buffers](#page-14-7) in priority order (see [\[12,](#page-16-13) ISO 11898- 1:2015]) per each [HTH](#page-13-16). [CanIf](#page-13-1) shall not differentiate between [L-PDUs](#page-13-3) and [Transmit](#page-15-0)

<span id="page-47-3"></span>**[SWS\_CANIF\_00183]** dWhen [CanIf](#page-13-1) calls the function Can\_Write() for prioritized [L-PDUs](#page-13-3) and [Transmit Requests](#page-15-0) stored in CanIfTxBuffer and the return value of Can\_Write() is E\_OK, then [CanIf](#page-13-1) shall remove this [L-PDU](#page-13-3) or [Transmit Request](#page-15-0) from the [Transmit L-PDU Buffer](#page-14-7) immediately, before the transmit confirmation re-

48 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

shall not be stored and [CanIf\\_Transmit\(\)](#page-89-4) shall return E\_NOT\_OK.c

free [Hardware Transmit Object](#page-14-2) (see [\[SWS\\_CANIF\\_00466\]](#page-32-2)).c

automatically.

by [CanIf](#page-13-1).

of configured hardware transmit objects.

<span id="page-47-0"></span>**7.11.2.2 Clearance of transmit L-PDU buffers**

(see [\[SWS\\_CANIF\\_00070\]](#page-47-2)).c

[Requests](#page-15-0).c

turns.c

The behavior specified in [\[SWS\\_CANIF\\_00183\]](#page-47-3) simplifies the choice of the new trans-

<span id="page-48-5"></span>**[SWS\_CANIF\_00387]** dWhen function [CanIf\\_Init\(\)](#page-85-2) is called, [CanIf](#page-13-1) shall initialize

The requirement [\[SWS\\_CANIF\\_00387\]](#page-48-5) is necessary to prevent transmission of old

d[CanIf](#page-13-1) shall protect against concurrent access to [Transmit L-PDU Buffers](#page-14-7) for

This may be realized by using exclusive areas defined within the *BSW Scheduler*. These exclusive areas can e.g. configured, that all interrupts will be disabled while the exclusive area is entered. The corresponding services from the *BSW Scheduler*

Rationale: for [\[SWS\\_CANIF\\_00033\]](#page-48-3): pre-emptive accesses to the [Transmit L-PDU](#page-14-7) [Buffer](#page-14-7) cannot always be avoided. Such [Transmit L-PDU Buffer](#page-14-7) access like

If a previous transmit request is completed successfully, [CanDrv](#page-13-4) notifies it to [CanIf](#page-13-1)

dIf Bus Mirroring is enabled globally (see [CanIfBusMirroringSupport](#page-177-0)) and has been activated with a call to [CanIf\\_EnableBusMirroring\(\)](#page-116-3) for a [CAN Con](#page-14-0)[troller](#page-14-0), the [CanIf](#page-13-1) shall call Mirror\_ReportCanFrame() for each frame transmission on that controller that is confirmed with [CanIf\\_TxConfirmation\(\)](#page-122-1), provid-

49 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

storing a new [L-PDU](#page-13-3) or removing transmitted [L-PDU](#page-13-3) may occur preemptively.

module are SchM\_Enter\_CanIf() and SchM\_Exit\_CanIf().

by the call of [CanIf\\_TxConfirmation\(\)](#page-122-1) ([\[SWS\\_CANIF\\_00007\]](#page-122-2)).

mit [L-PDU](#page-13-3) stored in the [Transmit L-PDU Buffer](#page-14-7).

<span id="page-48-0"></span>**7.11.2.3 Initialization of transmit L-PDU buffers**

data after restart of the [CAN Controller](#page-14-0).

*Upstream requirements:* [SRS\\_Can\\_01114](#page-25-4)

<span id="page-48-2"></span>**7.12 Transmit confirmation**

*Upstream requirements:* [SRS\\_Can\\_01172](#page-26-0)

ing the stored content and the actual [CAN ID](#page-13-18).c

<span id="page-48-4"></span>**[SWS\_CANIF\_00905]**

transmit [L-PDUs](#page-13-3) and [Transmit Requests](#page-15-0).c

<span id="page-48-3"></span>**[SWS\_CANIF\_00033]**

<span id="page-48-1"></span>**7.11.3 Data integrity of transmit L-PDU buffers**

every [Transmit L-PDU Buffer](#page-14-7) assigned to [CanIf](#page-13-1).c

<span id="page-49-1"></span>**[SWS\_CANIF\_00383]**

<span id="page-49-0"></span>**7.13 Receive data flow**

nized by these parameters:

• Received Data Length

• Hardware Receive Handle ([HRH](#page-13-17))

• Received CAN Identifier (CanId)

• Reference to [Received L-PDU](#page-14-1)

*Upstream requirements:* [SRS\\_Can\\_02004,](#page-26-4) [SRS\\_Can\\_02005](#page-27-0)

dWhen callback notification [CanIf\\_TxConfirmation\(\)](#page-122-1) is called, [CanIf](#page-13-1) shall notify the upper communication layer about the performed transmission by call of [CanIf](#page-13-1)'s

An upper communication layer module can be designed or configured in a way, that transmit confirmations can be processed with single or multiple callback services for different [L-PDUs](#page-13-3) or groups of [L-PDUs](#page-13-3). All that services are called by [CanIf](#page-13-1) at transmit confirmation of the corresponding L-PDU transmission request. The Transmit L-PDU enables to dispatch different confirmation services associated to the target upper layer

<span id="page-49-2"></span>**[SWS\_CANIF\_00740]** dIf [CanIfPublicTxConfirmPollingSupport](#page-183-1) is enabled, [CanIf](#page-13-1) shall buffer the information about a received TxConfirmation per [CAN Con-](#page-14-0)

According to the AUTOSAR Basic Software Architecture the received data will be evaluated and processed in the upper layer communication stacks (i.e. AUTOSAR COM, [CanNm](#page-13-6), [CanTp](#page-13-7), [DCM](#page-13-22)). This means, upper layer modules may neither work with (i.e. change) buffers of [CanDrv](#page-13-4) (Rx) nor do they have access to buffers of [CanIf](#page-13-1) (Tx).

[CanIf](#page-13-1) provides internal buffering in the receive path only if [CanIfPublicReadRxP](#page-181-0)[duDataApi](#page-181-0) is set to TRUE (refer to [Section](#page-53-0) [7.15\)](#page-53-0). Tx buffering is addressed in [Section](#page-44-0)

In case of a new reception of an [L-PDU](#page-13-3) [CanDrv](#page-13-4) calls [CanIf\\_RxIndication\(\)](#page-124-1) (refer to [\[SWS\\_CANIF\\_00006\]](#page-124-4)) of [CanIf](#page-13-1). The access to the [L-PDU](#page-13-3) specific data is orga-

The [Received L-PDU](#page-14-1) is hardware dependent (nibble and byte ordering, access type) and allocated to the lowest layer in the communication system - to [CanDrv](#page-13-4). [HRH](#page-13-17) serves as a link between [CanDrv](#page-13-4) and the upper layer module using the [L-PDU](#page-13-3). The [HRH](#page-13-17) identifies one CAN hardware receive object, where a new [CAN L-PDU](#page-13-3) was received.

50 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[troller](#page-14-0), if the controller mode of that controller is in state CAN\_CS\_STARTED.c

transmit confirmation service LSduR\_CanIfTxConfirmation(E\_OK).c

module. This assignment is made statically during configuration.

[7.11](#page-44-0) and dynamic [L-PDUs](#page-13-3) are concerned in [Section](#page-33-0) [7.4.](#page-33-0)

After the indication of a received [L-PDU](#page-13-3) by [CanDrv](#page-13-4) ([CanIf\\_RxIndication\(\)](#page-124-1) is called) the [CanIf](#page-13-1) shall proceed as described in [7.14](#page-51-0) [Receive indication.](#page-51-0) [CanIf](#page-13-1) is not able to recognize, whether [CanDrv](#page-13-4) uses temporary buffering or a direct hardware access. It expects normalized [L-PDU](#page-13-3) data in calls of the [CanIf\\_RxIndication\(\)](#page-124-1).

The CAN hardware receive object is locked until the end of the copy process to the temporary or upper layer module buffer. The hardware object will be immediately released

[CanDrv](#page-13-4), [CanIf](#page-13-1) and the upper layer module, which belongs to the received [L-PDU](#page-13-3), access the same temporary intermediate buffer, which can be located either in the CAN hardware receive object of the [CAN Controller](#page-14-0) or as temporary buffer in [CanDrv](#page-13-4).

51 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

after [CanIf\\_RxIndication\(\)](#page-124-1) of [CanIf](#page-13-1) returns to avoid loss of data.

«datastore» Temporary buffer in CAN Driver

Software filtering

[L-PDU not passed]

LSduR\_CanIfRxIndication() returns CanIf\_RxIndication() returns

[L-PDU passed]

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

Call LSduR\_CanIfRxIndication()

> «datastore» Copy data to L-PDU buffer

**Figure 7.6: Receive data flow**

A call of [CanIf\\_RxIndication\(\)](#page-124-1) references in its parameters a newly received CAN L-PDU. If the function [CanIf\\_RxIndication\(\)](#page-124-1) is called, the CanIf evaluates the

52 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Data Length Check failed ?

-

-

-

 

 

 

<span id="page-51-0"></span>**7.14 Receive indication**

Call Det\_ReportRuntimeError() with error code CANIF\_E\_INVALID\_DATA\_LENGTH

[Yes]

Data normalization necessary?

[No]

CAN L-PDU for acceptance and prepares the [L-SDU](#page-13-2) for later access by the upper communication layers. The CanIf notifies upper layer modules about this asynchronous event using LSduR\_CanIfRxIndication(), if configured and if this CAN L-PDU is successfully detected and accepted for further processing. The detailed requirements

dIf Bus Mirroring is enabled globally (see [CanIfBusMirroringSupport](#page-177-0)) and has been activated with a call to [CanIf\\_EnableBusMirroring\(\)](#page-116-3) for a [CAN Con](#page-14-0)[troller](#page-14-0), the [CanIf](#page-13-1) shall call Mirror\_ReportCanFrame() for each frame recep-

<span id="page-52-1"></span>**[SWS\_CANIF\_00389]** dIf the function [CanIf\\_RxIndication\(\)](#page-124-1) is called, the [CanIf](#page-13-1) shall process the Software Filtering on the received L-PDU, if configured (see multiplicity of [CanIfHrhRangeCfg](#page-236-1) equals 0..∗). If Software Filtering rejects the received L-PDU, the CanIf shall end the receive indication for that call of [CanIf\\_RxIndica-](#page-124-1)

<span id="page-52-2"></span>**[SWS\_CANIF\_00390]** dIf [CanIf](#page-13-1) accepts an L-PDU received via [CanIf\\_RxIndica](#page-124-1)[tion\(\)](#page-124-1) during Software Filtering (see [\[SWS\\_CANIF\\_00389\]](#page-52-1)), [CanIf](#page-13-1) shall process the Data Length check afterwards, if configured (see [CanIfPrivateDataLength-](#page-174-1)

**[SWS\_CANIF\_00297]** dIf [CanIf](#page-13-1) has accepted a [L-PDU](#page-13-3) received via [CanIf\\_-](#page-124-1) [RxIndication\(\)](#page-124-1) during Data Length Check (see [\[SWS\\_CANIF\\_00390\]](#page-52-2)), [CanIf](#page-13-1) shall copy the number of bytes according to the configured Data Length (see [ECUC\\_CanIf\\_00599](#page-203-0)) to the static receive buffer, if configured for that L-PDU

**[SWS\_CANIF\_00851]** dIf MetaData item CAN\_ID\_32 is configured for a received [L-](#page-13-2) [-SDU](#page-13-2), [CanIf](#page-13-1) shall copy the PDU payload to the static receive buffer and the CAN ID

53 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

tion on that controller that is indicated with [CanIf\\_RxIndication\(\)](#page-124-1).c

For further details, please refer to [Section](#page-68-1) [7.21](#page-68-1) ["Data Length Check"](#page-68-1).

for this behavior follow here.

*Upstream requirements:* [SRS\\_Can\\_01172](#page-26-0)

Note for [\[SWS\\_CANIF\\_00389\]](#page-52-1): See [7.20.](#page-64-1)

[Check](#page-174-1) and [CanIfRxPduDataLengthCheck](#page-203-1)).c

(see [\[SWS\\_CANIF\\_00198\]](#page-53-3), [ECUC\\_CanIf\\_00600](#page-204-1)).c

to the MetaDataItem of type CAN\_ID\_32.c

<span id="page-52-0"></span>**[SWS\_CANIF\_00906]**

[tion\(\)](#page-124-1).c

<span id="page-53-2"></span>**[SWS\_CANIF\_00967] Support of meta data type TIMETUPLE\_TYPE\_PTR at recep-**

dIf MetaData item TIMETUPLE\_TYPE\_PTR is configured for a received [L-SDU](#page-13-2), [CanIf](#page-13-1) shall transfer the ingress time stamp of the received [L-SDU](#page-13-2) to the MetaDataItem of

dIf [CanIf](#page-13-1) accepts a [L-PDU](#page-13-3) received via [CanIf\\_RxIndication\(\)](#page-124-1) during Data Length Check (see [\[SWS\\_CANIF\\_00390\]](#page-52-2), [\[SWS\\_CANIF\\_00026\]](#page-68-2)), [CanIf](#page-13-1) shall call the target upper layer module was configured via LSduR\_CanIfRxIndication() based

Overview: CanIf performs the following steps at a call of [CanIf\\_RxIndication\(\)](#page-124-1):

The read received data API [CanIf\\_ReadRxPduData\(\)](#page-94-4) (see [\[SWS\\_CANIF\\_00194\]](#page-94-3)) is a common interface for upper layer modules to read [CAN L-SDUs](#page-13-2) recently received from the CAN network. The upper layer modules initiate the receive request only via [CanIf](#page-13-1) services without direct access to [CanDrv](#page-13-4). The initiated receive request is successfully completed, if [CanIf](#page-13-1) wrote the received [L-SDU](#page-13-2) into the upper layer module

<span id="page-53-3"></span>**[SWS\_CANIF\_00198]** dIf the configuration parameter [CanIfPublicReadRxPdu-](#page-181-0)[DataApi](#page-181-0) is set to TRUE, [CanIf](#page-13-1) shall store each received [L-SDU](#page-13-2), at which [CanI](#page-204-1)[fRxPduReadData](#page-204-1) is enabled, into a receive [L-SDU](#page-13-2) buffer. This means that if the configuration parameter [CanIfRxPduReadData](#page-204-1) is set to TRUE, [CanIf](#page-13-1) has to allocate a

**[SWS\_CANIF\_00199]** dAfter call of [CanIf\\_RxIndication\(\)](#page-124-1) and passing of software filtering and Data Length Check, [CanIf](#page-13-1) shall store the received [L-SDU](#page-13-2) in this receive [L-SDU](#page-13-2) buffer. During the call of [CanIf\\_ReadRxPduData\(\)](#page-94-4) the assigned

54 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

• call upper layer receive indication callback service, if configured.

**tion indication**

*Status:* DRAFT

type TIMETUPLE\_TYPE\_PTR.c

<span id="page-53-1"></span>**[SWS\_CANIF\_00056]**

*Upstream requirements:* [SRS\\_Can\\_02004](#page-26-4)

*Upstream requirements:* [SRS\\_Can\\_02004,](#page-26-4) [SRS\\_Can\\_02005](#page-27-0)

• Software Filtering (only BasicCAN), if configured

on the parameters of [CanIf\\_RxIndication\(\)](#page-124-1).c

• Data Length Check, if configured

<span id="page-53-0"></span>**7.15 Read received data**

I-PDU buffer.

• buffer received [L-SDU](#page-13-2) if configured

receive [L-SDU](#page-13-2) buffer for this receive [L-SDU](#page-13-2).c

receive [L-SDU](#page-13-2) buffer containing a recently received [L-SDU](#page-13-2), [CanIf](#page-13-1) shall avoid preemptive receive [L-SDU](#page-13-2) buffer access events (refer to [\[SWS\\_CANIF\\_00064\]](#page-54-2)) to that

In addition to the notification callback functions [CanIf](#page-13-1) provides the API service [CanIf\\_ReadTxNotifStatus\(\)](#page-95-2) (see [\[SWS\\_CANIF\\_00202\]](#page-95-1)) to read the transmit confirmation status of any transmit [L-SDU](#page-13-2) and the API service [CanIf\\_ReadRxNo](#page-96-3)[tifStatus\(\)](#page-96-3) is provided to read the receive indication status of any receive [L-SDU](#page-13-2).

[CanIf](#page-13-1)'s API services [CanIf\\_ReadTxNotifStatus\(\)](#page-95-2) (see [\[SWS\\_CANIF\\_00202\]](#page-95-1)) and [CanIf\\_ReadRxNotifStatus\(\)](#page-96-3) (see [\[SWS\\_CANIF\\_00230\]](#page-96-2)) can be enabled/disabled globally or per [L-SDU](#page-13-2) at pre-compile time configuration using the configuration parameters [CanIfPublicReadTxPduNotifyStatusApi](#page-182-0), [CanIfPubli](#page-181-1)[cReadRxPduNotifyStatusApi](#page-181-1), [CanIfTxPduReadNotifyStatus](#page-195-0), and [CanI-](#page-205-0)

**[SWS\_CANIF\_00472]** dIf configuration parameter [CanIfPublicReadTxPduNoti](#page-182-0)[fyStatusApi](#page-182-0) is set to TRUE, [CanIf](#page-13-1) shall store the current notification status for each

**[SWS\_CANIF\_00473]** dIf configuration parameter [CanIfPublicReadRxPduNoti](#page-181-1)[fyStatusApi](#page-181-1) is set to TRUE, [CanIf](#page-13-1) shall store the current notification status for each

Rationale for [\[SWS\\_CANIF\\_00391\]](#page-123-1) and [\[SWS\\_CANIF\\_00393\]](#page-95-3) respectively [\[SWS\\_CANIF\\_00392\]](#page-124-5) and [\[SWS\\_CANIF\\_00394\]](#page-96-4): This 'read-and-consume' behavior ensures, that at least one successful transmit or receive event occurred after

d[CanIf](#page-13-1) shall protect preemptive events, which access shared resources, that could be

Rationale: An attempt to update the data in the upper layer module buffers as well as in [CanIf](#page-13-1)'s internal buffers has to be done with respect to possible changes done

55 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

receive [L-SDU](#page-13-2) buffer.c

[fRxPduReadNotifyStatus](#page-205-0).

transmit [L-SDU](#page-13-2).c

receive [L-SDU](#page-13-2).c

last call of this service.

<span id="page-54-1"></span>**7.17 Data integrity**

<span id="page-54-2"></span>**[SWS\_CANIF\_00064] Shared code shall be reentrant**

changed during [CanIf](#page-13-1)'s event handling, against each other.c

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-24-1)

<span id="page-54-0"></span>**7.16 Read Tx/Rx notification status**

in the context of an interrupt service routine or other preemptive events. Preemptive events probably occur either from preemptive tasks, multiple CAN interrupts, if multiple physical channels i.e. for gateways are used, or in case of other peripherals or network systems interrupts, which have the needs to transmit and receive [L-PDUs](#page-13-3) on the

Handling of shared transmit and receive [L-PDU](#page-13-3)/[L-SDU](#page-13-2) buffers are critical issues for the implementation of [CanIf](#page-13-1). Therefore [CanIf](#page-13-1) shall ensure data integrity and thus use appropriate mechanisms for access to shared resources like transmission/reception [L-PDU](#page-13-3)/[L-SDU](#page-13-2) buffers. Preemptive events, i.e. transmission and reception event from other [CAN Controllers](#page-14-0) could compromise data integrity by writing into the same

[CanIf](#page-13-1) can e.g. use [CanDrv](#page-13-4) services to enable (Can\_EnableControllerInterrupts()) and disable (Can\_Disable-ControllerInterrupts()) CAN interrupts and its notifications at entry and exit of the critical sections separately for each [CAN](#page-14-0) [Controller](#page-14-0). If there are common resources for multiple [CAN Controllers](#page-14-0), the entire CAN Interrupts must be locked. These sections must not take a long time in order to prevent serious performance degradation. Thus copying of data, change of static variables, counters and semaphores should be carried out inside these critical sections. It is up to the implementation to use appropriate mechanisms to guarantee

The transmit request API [CanIf\\_Transmit\(\)](#page-89-4) must be able to operate re-entrant to allow multiple transmit request calls caused by different preemptive events of different [L-PDUs](#page-13-3)/[L-SDUs](#page-13-2). [CanDrv](#page-13-4)'s transmit request API Can\_Write() or CanXL\_Write()

[CanIf](#page-13-1) provides services for controlling the communication mode of all supported [CAN Controllers](#page-14-0) represented by the underlying [CanDrv](#page-13-4). This means that all [CAN](#page-14-0) [Controllers](#page-14-0) are controlled by the corresponding provided API services to request

The [CAN Controller](#page-14-0) status may be changed at request of the upper layer by the calling of [CanIf\\_SetControllerMode\(\)](#page-86-2) service. The request is passed by [CanIf](#page-13-1)

The consistent management of all [CAN Controllers](#page-14-0) connected at one CAN network is the task of [CanSm](#page-13-8). By this way [CanSm](#page-13-8) is responsible to set all [CAN Controllers](#page-14-0)

56 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

network.

[L-PDU](#page-13-3)/[L-SDU](#page-13-2) buffer.

operates re-entrant as well.

<span id="page-55-0"></span>**7.18 CAN Controller Mode**

and read the current controller mode.

via the [CanDrv](#page-13-4) API to the addressed [CAN Controller](#page-14-0).

of one CAN network sequentially to sleep mode or to wake them up.

<span id="page-55-1"></span>**7.18.1 General Functionality**

data integrity, interrupt ability and reentrancy.

[CanIf](#page-13-1) accepts every state transition request by calling the function [CanIf\\_SetCon](#page-86-2)[trollerMode\(\)](#page-86-2) or [CanIf\\_ControllerBusOff\(\)](#page-127-3). [CanIf](#page-13-1) does not decide if a requested mode transition of the [CAN Controller](#page-14-0) is valid or not. [CanIf](#page-13-1) only interacts with [CanDrv](#page-13-4) by fetching the current mode and execution of requested mode transi-

This network related state machine is implemented in [CanSm](#page-13-8). Refer to [\[3\]](#page-16-4). [CanIf](#page-13-1) only

Hint: As optimisation to avoid frequent requests to [CanDrv](#page-13-4) for internal use the last state indicated by [CanIf\\_ControllerModeIndication\(\)](#page-132-1) and Can\_GetCon-

Hint: It has to be regarded that not only [CanSm](#page-13-8) is able to request CAN Controller Mode

According to the requested operation mode by [CanSm](#page-13-8), [CanIf](#page-13-1) forwards request [Can-](#page-13-4)

dIf a controller mode referenced by ControllerId is in state CAN\_CS\_STOPPED and if the PduIdType parameter in a call of [CanIf\\_Transmit\(\)](#page-89-4) is assigned to that [CAN](#page-14-0) [Controller](#page-14-0), then the call of [CanIf\\_Transmit\(\)](#page-89-4) does not result in a call of Can\_-

**[SWS\_CANIF\_00485]** dIf a controller mode referenced by ControllerId enters state CAN\_CS\_STOPPED, then [CanIf](#page-13-1) shall clear the CanIf transmit buffers assigned to

dIf a controller mode referenced by ControllerId enters state CAN\_CS\_STOPPED, then [CanIf](#page-13-1) shall inform upper layer modules about failed transmission by calling LSduR\_CanIfTxConfirmation(id, E\_NOT\_OK) for every outstanding TxConfirmation assigned to that CAN Controller. If [CanIfPublicTxConfirmPollingSup](#page-183-1)[port](#page-183-1) is enabled, [CanIf](#page-13-1) shall also clear the information about a TxConfirmation

Note: This ensures, that for each PDU, which shall be transmitted via [CanIf\\_Trans](#page-89-4)[mit\(\)](#page-89-4), either a positive or negative LSduR\_CanIfTxConfirmation() is called.

57 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

stores the requested mode and executes the requested transition.

trollerMode() could be stored per controller.

<span id="page-56-0"></span>**7.18.2 CAN Controller Operation Modes**

*Upstream requirements:* [SRS\\_Can\\_01162,](#page-26-3) [SRS\\_Can\\_02003](#page-26-5)

Write() or CanXL\_Write() and returns E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_Can\\_02004,](#page-26-4) [SRS\\_Can\\_02005](#page-27-0)

the [CAN Controller](#page-14-0) corresponding.c

tions.

changes.

[Drvs](#page-13-4).

<span id="page-56-1"></span>**[SWS\_CANIF\_00677]**

<span id="page-56-2"></span>**[SWS\_CANIF\_00739]**

(see [\[SWS\\_CANIF\\_00740\]](#page-49-2)).c

<span id="page-57-1"></span>**[SWS\_CANIF\_00724]** dWhen callback [CanIf\\_ControllerBusOff\(Control](#page-127-3)[lerId\)](#page-127-3) is called, the [CanIf](#page-13-1) shall call CanSM\_ControllerBusOff(ControllerId) of the [CanSm](#page-13-8) or a *CDD* (see [\[SWS\\_CANIF\\_00559\]](#page-142-1), [\[SWS\\_CANIF\\_00560\]](#page-142-2)).c

Note for [\[SWS\\_CANIF\\_00724\]](#page-57-1): See [Section](#page-147-0) [8.6.3.7](#page-147-0) ["<User\\_ControllerModeIndica-](#page-147-0)

<span id="page-57-2"></span>**[SWS\_CANIF\_00711]** dWhen callback [CanIf\\_ControllerModeIndication](#page-132-1) [\(ControllerId, ControllerMode\)](#page-132-1) is called, [CanIf](#page-13-1) shall call CanSm\_ControllerModeIndication(ControllerId, ControllerMode) of the [CanSm](#page-13-8) or

Note for [\[SWS\\_CANIF\\_00711\]](#page-57-2): See [Section](#page-147-0) [8.6.3.7](#page-147-0) ["<User\\_ControllerModeIndica-](#page-147-0)

<span id="page-57-3"></span>**[SWS\_CANIF\_00712]** dWhen callback [CanIf\\_TrcvModeIndication](#page-133-1) [\(Transceiver, TransceiverMode\)](#page-133-1) is called, [CanIf](#page-13-1) shall call CanSM\_- TransceiverModeIndication(TransceiverId, TransceiverMode) of the

Note for [\[SWS\\_CANIF\\_00712\]](#page-57-3): See [Section](#page-147-0) [8.6.3.7](#page-147-0) ["<User\\_ControllerModeIndica-](#page-147-0)

The API for state change requests to the [CAN Controller](#page-14-0) behaves in an asyn-

The real transition to the requested mode occurs asynchronously based on setting of transition requests in the CAN controller hardware, e.g. request for sleep transition CAN\_CS\_SLEEP. After successful change to e.g. CAN\_CS\_SLEEP mode [CanDrv](#page-13-4) calls function [CanIf\\_ControllerModeIndication\(\)](#page-132-1) and [CanIf](#page-13-1) in turn calls function [<User\\_ControllerModeIndication>\(\)](#page-147-1). If CAN transitions very fast, [CanIf\\_-](#page-132-1) [ControllerModeIndication\(\)](#page-132-1) can be called during [CanIf\\_SetController-](#page-86-2)

Unsuccessful or no mode transitions of the [CAN Controllers](#page-14-0) have to be tracked by upper layer modules. Mode transitions CAN\_CS\_STARTED and CAN\_CS\_STOPPED are

Upper layer modules of [CanIf](#page-13-1) can poll the current Controller Mode by [CanIf\\_Get-](#page-87-4)

58 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[CanSm](#page-13-8) or a *CDD* (see [\[SWS\\_CANIF\\_00697\]](#page-150-0), [\[SWS\\_CANIF\\_00698\]](#page-150-1)).c

chronous manner with asynchronous notification via callback services.

a *CDD* (see [\[SWS\\_CANIF\\_00691\]](#page-148-1), [\[SWS\\_CANIF\\_00692\]](#page-148-2)).c

[tion>"](#page-147-0).

[tion>"](#page-147-0).

[tion>"](#page-147-0).

treated similar.

[ControllerMode\(\)](#page-87-4).

<span id="page-57-0"></span>**7.18.3 Controller Mode Transitions**

[Mode\(\)](#page-86-2). This is implementation specific.

Not all types of [CAN Controllers](#page-14-0) support *Sleep* and *Wake-Up Mode*. These modes are then encapsulated by [CanDrv](#page-13-4) by providing hardware independent oper-

Note: It is possible that during transition from CAN\_CS\_STOPPED to CAN\_CS\_SLEEP [CAN Controller](#page-14-0) may indicate a wake-up interrupt to the ECU Integration Code.

[CanIf](#page-13-1) distinguishes between internal initiated CAN controller wake-up request (internal request) and network wake-up request (external request). The internal request is initiated by call of [CanIf](#page-13-1)'s function [CanIf\\_SetControllerMode\(ControllerId,](#page-86-2) [CAN\\_CS\\_STARTED\)](#page-86-2) and it is an internal asynchronous request. The external request is a CAN controller event, which is notified by [CanDrv](#page-13-4) or [CanTrcv](#page-13-13) to the ECU Integration Code. For details see respective UML diagram in the chapter "CAN Wakeup

The ECU supports wake-up over CAN network, regardless of the used wake-up method (directly about [CAN Controller](#page-14-0) or [CAN Transceiver](#page-13-13)), only if the [CAN](#page-14-0) [Controller](#page-14-0) and [CAN Transceiver](#page-13-13) are set to some kind of "listen for wake-up" mode. This is usually a *Sleep Mode*, where the usual communication is disabled. Only this mode ensures that the [CAN Controller](#page-14-0) is stopped. Thus, the wake-up interrupt

If *wake-up support* is enabled (see [ECUC\\_CanIf\\_00843](#page-186-0)) [CanIf](#page-13-1) is notified by the Integration Code about a detected CAN wake-up by the service [CanIf\\_CheckWakeup](#page-108-3)

In case of a CAN bus "*wake-up*" event the function [CanIf\\_CheckWakeup\(Wakeup-](#page-108-3)[Source\)](#page-108-3) may be called during execution of EcuM\_CheckWakeup(WakeupSource) (see wake-up sequence diagrams of [EcuM](#page-13-9)). [CanIf](#page-13-1) in turn checks by configured input reference to EcuMWakeupSource in [CanDrvs](#page-13-4), which [CanDrvs](#page-13-4) have to be checked.

The Communication Service, which is called, belongs to the service defined during configuration (see [CanIfDispatchCfg](#page-211-1)). In this way [EcuM](#page-13-9) as well as [CanSm](#page-13-8) are able to change CAN Controller States and to control the system behavior concerning the

**[SWS\_CANIF\_00395]** dWhen [CanIf\\_CheckWakeup\(EcuM\\_WakeupSourceType](#page-108-3) [WakeupSource\)](#page-108-3) is invoked, [CanIf](#page-13-1) shall query [CanDrvs](#page-13-4) / [CanTrcvs](#page-13-13) via CanTrcv\_- CheckWakeup() or Can\_CheckWakeup(), which exact CAN hardware device

59 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[CanIf](#page-13-1) gets this information via reference [CanIfCtrlCanCtrlRef](#page-224-0).

ation modes via its interface, which has to be managed by [CanIf](#page-13-1).

Sequences" of document [\[13\]](#page-16-14).

<span id="page-58-1"></span>**7.18.4.1 Wake-up detection**

[\(\)](#page-108-3) (see CAN Wakeup Sequences of [\[13\]](#page-16-14)).

*BusOff recovery* or *wake-up procedure*.

caused the bus wake-up.c

<span id="page-58-0"></span>**7.18.4 Wake-up**

can be enabled.

Note: It is implementation specific, which controllers and transceivers are queried.

**[SWS\_CANIF\_00720]** dIf at least one function call of Can\_CheckWakeup() or CanTrcv\_CheckWakeup() returns E\_OK to [CanIf](#page-13-1), then [CanIf\\_CheckWakeup\(\)](#page-108-3)

**[SWS\_CANIF\_00678]** dIf all calls of Can\_CheckWakeup() or CanTrcv\_Check-Wakeup() return E\_NOT\_OK to [CanIf](#page-13-1), then [CanIf\\_CheckWakeup\(\)](#page-108-3) shall return

Note: When a [CAN Controller](#page-14-0) / [CAN Transceiver](#page-13-13) detects a bus wake-up event, then this will be notified to the *ECU State Manager* directly. If such a *wake-up event* needs to be validated, the [EcuM](#page-13-9) (or a *CDD*) switches on the corresponding [CAN Con](#page-14-0)[troller](#page-14-0) ([CanIf\\_SetControllerMode\(\)](#page-86-2)) and [CAN Transceiver](#page-13-13) ([CanIf\\_Set-](#page-101-1)

Attention: [CanIf](#page-13-1) notifies the upper layer modules about received messages after the *PDU Channel Mode* has been set to [CANIF\\_ONLINE](#page-83-4) or [CANIF\\_TX\\_OFFLINE](#page-83-5). Thus, it is necessary that the *PDU Channel Mode* is not set to [CANIF\\_ONLINE](#page-83-4) or [CANIF\\_-](#page-83-5)

Note: As per [SWS\_CAN\_00411] and *CAN Controller State Diagram* (see [\[1\]](#page-16-2)) a direct

dIf [CanIfPublicWakeupCheckValidSupport](#page-184-0) equals TRUE, [CanIf](#page-13-1) enables the detection for CAN wake-up validation. Therefore, [CanIf](#page-13-1) stores the event of the first valid call of [CanIf\\_RxIndication\(\)](#page-124-1) of a [CAN Controller](#page-14-0) which has been set to

• only for received NM messages if [CanIfPublicWakeupCheckValidByNM](#page-184-1) is

• for all received messages corresponding to a configured Rx PDU if [CanIfPub-](#page-184-1)

60 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

transition from mode CAN\_CS\_SLEEP to CAN\_CS\_STARTED is not allowed.

CAN\_CS\_STARTED. The first call of [CanIf\\_RxIndication\(\)](#page-124-1) is valid:

[CanIf](#page-13-1) just has to find out the exact CAN hardware device.

[TrcvMode\(\)](#page-101-1)) (For more details see chapter 9 of [\[13\]](#page-16-14)).

[TX\\_OFFLINE](#page-83-5) if wake-up validation is required.

[licWakeupCheckValidByNM](#page-184-1) is FALSE.

*Upstream requirements:* [SRS\\_Can\\_01151](#page-26-6)

shall return E\_OK.c

<span id="page-59-0"></span>**7.18.4.2 Wake-up Validation**

<span id="page-59-1"></span>**[SWS\_CANIF\_00286]**

TRUE

c

E\_NOT\_OK.c

<span id="page-60-2"></span>**[SWS\_CANIF\_00179]**

*Upstream requirements:* [SRS\\_Can\\_01136](#page-26-7)

• sources: EcuM\_WakeupSourceType (see [\[13\]](#page-16-14))

responding [CAN Controller](#page-14-0).c

(see [\[SWS\\_CANIF\\_00179\]](#page-60-2)).c

<span id="page-60-1"></span>**7.19.1 PDU channel groups**

one underlying CAN network.

PDU operation modes.

the upper layers and/or networks.

An [L-PDU](#page-13-3) can only be assigned to one channel group.

<span id="page-60-0"></span>**7.19 PDU channel mode control**

d[<User\\_ValidateWakeupEvent>\(sources\)](#page-139-1) shall be called during [CanIf\\_-](#page-108-4) [CheckValidation\(WakeupSource\)](#page-108-4), whereas sources is set to WakeupSource, if the event of the first called [CanIf\\_RxIndication\(\)](#page-124-1) is stored in [CanIf](#page-13-1) at the cor-

Note: The parameter of the function [<User\\_ValidateWakeupEvent>\(\)](#page-139-1) is of type:

**[SWS\_CANIF\_00756]** dWhen controller mode is set to CAN\_CS\_SLEEP the stored event from previous wake-up (first call of [CanIf\\_RxIndication](#page-124-1)) shall be cleared

Each [L-PDU](#page-13-3) is assigned to one dedicated physical CAN channel connected to one [CAN Controller](#page-14-0) and one CAN network. By this way all [L-PDUs](#page-13-3) belonging to one [Physical Channel](#page-14-6) can be controlled on the view of handling logically single [L-PDU](#page-13-3) channel groups. Those logical groups represent all [L-PDUs](#page-13-3) of one ECU connected to

[Figure](#page-61-1) [7.7](#page-61-1) below shows one possible usage of [L-PDU](#page-13-3) channel group and its relation to

Typical users like [PduR](#page-13-5) or the Network Management are responsible for controlling the

61 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-61-1"></span>**Figure 7.7: Channel PDU groups**

[CanIf](#page-13-1) provides the services [CanIf\\_SetPduMode\(\)](#page-97-2) and [CanIf\\_GetPduMode\(\)](#page-98-3) to

• all [Transmit L-PDUs](#page-14-5) and [Receive L-PDUs](#page-14-1) belonging to one logical channel.

Changing the PDU channel mode is only allowed in case corresponding controller

While [CANIF\\_ONLINE](#page-83-4) and [CANIF\\_OFFLINE](#page-83-3) affecting the whole communicatoin the PDU channel modes [CANIF\\_TX\\_OFFLINE](#page-83-5) and [CANIF\\_TX\\_OFFLINE\\_ACTIVE](#page-83-6) en-

[CanIf](#page-13-1) provides information about the current PDU channel mode via the service

62 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

• all [Transmit L-PDUs](#page-14-5) belonging to one logical channel,

mode equals CAN\_CS\_STARTED (refer to [\[SWS\\_CANIF\\_00874\]](#page-98-4)).

<span id="page-61-0"></span>**7.19.2 PDU channel modes**

able/disable transmission path seperately.

prevent the processing of

[CanIf\\_GetPduMode\(\)](#page-98-3).

<span id="page-62-1"></span>**Figure 7.8: PDU channel mode control**

[Figure](#page-62-1) [7.8](#page-62-1) shows a diagram with possible PDU channel modes. Each [L-PDU](#page-13-3) channel can be in [CANIF\\_OFFLINE](#page-83-3) (no communication), [CANIF\\_TX\\_OFFLINE](#page-83-5) (passive mode => listen without sending), [CANIF\\_TX\\_OFFLINE\\_ACTIVE](#page-83-6) (simulated transmission with listening), and [CANIF\\_ONLINE](#page-83-4) (full communication). The default state is the

**[SWS\_CANIF\_00864]** dDuring initialization [CanIf](#page-13-1) shall switch every channel to

**[SWS\_CANIF\_00865]** dIf [CanIf\\_SetControllerMode\(ControllerId, CAN\\_-](#page-86-2) [CS\\_SLEEP\)](#page-86-2) is called, [CanIf](#page-13-1) shall set the PDU channel mode of the corresponding

**[SWS\_CANIF\_00073]** dFor [Physical Channels](#page-14-6) switching to [CANIF\\_OFFLINE](#page-83-3)

[-PDUs](#page-13-3) to [CanDrv](#page-13-4) (return E\_NOT\_OK to the calling upper layer modules),

• clear the corresponding [CanIf](#page-13-1) transmit buffers,

• prevent forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-89-4) of associated [L-](#page-13-3)

• prevent invocation of receive indication callback services of the upper layer mod-

• prevent invocation of transmit confirmation callback services of the upper layer

63 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[CANIF\\_OFFLINE](#page-83-3) mode.

[CANIF\\_OFFLINE](#page-83-3).c

mode [CanIf](#page-13-1) shall:

ules,

c

modules.

<span id="page-62-0"></span>**7.19.2.1 CANIF\_OFFLINE**

channel to [CANIF\\_OFFLINE](#page-83-3).c

**[SWS\_CANIF\_00866]** dIf [CanIf\\_SetControllerMode\(ControllerId, CAN\\_-](#page-86-2) [CS\\_STOPPED\)](#page-86-2) or [CanIf\\_ControllerBusOff\(ControllerId\)](#page-127-3) is called, [CanIf](#page-13-1) shall set the PDU channel mode of the corresponding channel to [CANIF\\_TX\\_OF-](#page-83-5)

dFor [Physical Channels](#page-14-6) switching to [CANIF\\_TX\\_OFFLINE](#page-83-5) mode [CanIf](#page-13-1) shall:

[-PDUs](#page-13-3) to [CanDrv](#page-13-4) (return E\_NOT\_OK to the calling upper layer modules),

• prevent forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-89-4) of associated [L-](#page-13-3)

• prevent invocation of transmit confirmation callback services of the upper layer

• enable invocation of receive indication callback services of the upper layer mod-

The *BusOff* notification is implicitly suppressed in case of [CANIF\\_OFFLINE](#page-83-3) and [CANIF\\_TX\\_OFFLINE](#page-83-5) due to the fact, that no [L-PDUs](#page-13-3) can be transmitted and thus the [CAN Controller](#page-14-0) is not able to go in *BusOff* mode by newly requested [L-PDUs](#page-13-3)

**[SWS\_CANIF\_00118]** dIf those [Transmit L-PDUs](#page-14-5), which are already waiting for transmission in the [CAN Transmit Hardware Object](#page-14-2), will be transmitted immediately after change to [CANIF\\_TX\\_OFFLINE](#page-83-5) or [CANIF\\_OFFLINE](#page-83-3) mode and a subsequent *BusOff* event occurs, [CanIf](#page-13-1) does not prohibit execution of the *BusOff* notifica-

The wake-up notification is not affected concerning PDU channel mode changes.

dFor [Physical Channels](#page-14-6) switching to [CANIF\\_ONLINE](#page-83-4) mode [CanIf](#page-13-1) shall:

• enable forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-89-4) of associated [L-](#page-13-3)

64 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[FLINE](#page-83-5).c

<span id="page-63-2"></span>**[SWS\_CANIF\_00489]**

modules.

ules.

for transmission.

<span id="page-63-0"></span>**7.19.2.2 CANIF\_ONLINE**

[-PDUs](#page-13-3) to [CanDrv](#page-13-4),

*Upstream requirements:* [SRS\\_Can\\_02005](#page-27-0)

<span id="page-63-1"></span>**[SWS\_CANIF\_00075]**

c

*Upstream requirements:* [SRS\\_Can\\_02005](#page-27-0)

• clear the corresponding CanIf transmit buffers,

tion [<User\\_ControllerBusOff>\(ControllerId\)](#page-140-2).c

• enable invocation of receive indication callback services of the upper layer mod-

• enable invocation of transmit confirmation callback services of the upper layer

If CanIfTxOfflineActiveSupport = TRUE [CanIf](#page-13-1) provides simulation of successful transmission by [CANIF\\_TX\\_OFFLINE\\_ACTIVE](#page-83-6) mode. This mode is enabled by call of [CanIf\\_SetPduMode\(ControllerId, CANIF\\_TX\\_OFFLINE\\_ACTIVE\)](#page-97-2)

<span id="page-64-2"></span>**[SWS\_CANIF\_00072]** dFor every [L-PDU](#page-13-3) assigned to a channel which is in [CANIF\\_-](#page-83-6) [TX\\_OFFLINE\\_ACTIVE](#page-83-6) mode [CanIf](#page-13-1) shall call the transmit confirmation callback services of the upper layer modules immediately instead of buffering or forwarding of the

Note: During [CANIF\\_TX\\_OFFLINE\\_ACTIVE](#page-83-6) mode the upper layer has to handle the execution of the transmit confirmations. The transmit confirmation handling is executed

Rational: This functionality is useful to realize special operating modes (i.e. diagnosis passive mode) to avoid bus traffic without impact to the notification mechanism. This

Not all [L-PDUs](#page-13-3), which may pass the hardware acceptance filter and therefore are successful received in *BasicCAN* [Hardware Objects](#page-14-2), are defined as [Receive L-](#page-14-1) [-PDUs](#page-14-1) and thus needed from the corresponding ECU. [CanIf](#page-13-1) optionally filters out

Certain software filter algorithms are provided to optimize software filter runtime. The approach of software filter mechanisms is to find out the corresponding [L-PDU](#page-13-3) from the [HRH](#page-13-17) and [CanId](#page-13-18) currently being processed. After the [L-PDU](#page-13-3) is found, [CanIf](#page-13-1) accepts

The following sections only apply to CAN 2.0 and [CAN FD](#page-13-21) frames, including those

65 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

the reception and enables upper layers to access [L-SDU](#page-13-2) information directly.

received over a tunneled CAN 2.0/[CAN FD](#page-13-21) frame (SDU Type 03h) on CAN XL.

immediately at the end of the transmit request (see [\[SWS\\_CANIF\\_00072\]](#page-64-2)).

ules,

c

modules.

<span id="page-64-0"></span>**7.19.2.3 CANIF\_OFFLINE\_ACTIVE**

and only affects the transmission path.

mode is typically used for diagnostic usage.

these [L-PDUs](#page-13-3) and prohibits further software processing.

<span id="page-64-1"></span>**7.20 Software receive filter**

[L-PDUs](#page-13-3) to [CanDrv](#page-13-4) during the call of [CanIf\\_Transmit\(\)](#page-89-4).c

Hint: For content based CAN XL frame (SDU Type 01h) the *PDU<sup>N</sup> identifier* which is contained in the Acceptance Field can be used for filtering, while the Priority

dWhen a CAN XL frame with SDU Type other than 03h is received, the CanIf shall compare the Acceptance Field, the Priority ID, the SDU Type, and the VCID to the [CanIfXLAcceptanceField](#page-207-0), [CanIfXLPriorityId](#page-208-0), [CanIfXLSduType](#page-208-1), and [CanIfXLVcid](#page-208-2) configured in the [CanIfRxPduXLParams](#page-207-1) of all [CanIfRxPduCfg](#page-200-1)s. If a parameter is not configured in the [CanIfRxPduXLParams](#page-207-1), it matches any received

dWhen a CAN XL frame with SDU Type 03h is received, the CanIf shall compare the Priority ID and the VCID to the [CanIfXLPriorityId](#page-208-0) and [CanIfXLVcid](#page-208-2) configured in the [CanIfRxPduXLParams](#page-207-1) of all [CanIfRxPduCfg](#page-200-1)s where [CanIfXLSdu-](#page-208-1)[Type](#page-208-1) is set to 03h. If a parameter is not configured in the [CanIfRxPduXLParams](#page-207-1), it

dWhen the CAN XL Params of a received frame with SDU Type other than 03h match the configured [CanIfRxPduXLParams](#page-207-1) of a [CanIfRxPduCfg](#page-200-1), the corresponding N-

dWhen the CAN XL Params of a received frame with SDU Type 03h match the configured [CanIfRxPduXLParams](#page-207-1) of a [CanIfRxPduCfg](#page-200-1), the [CAN ID](#page-13-18) shall be filtered

dWhen the CAN XL Params of a received frame do not match the [CanIfRxPduXL-](#page-207-1)

66 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[Params](#page-207-1) of any [CanIfRxPduCfg](#page-200-1), the frame shall be dropped.c

ID shall not be used for filtering.

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003,](#page-26-5) [SRS\\_Can\\_02005](#page-27-0)

-PDU shall be forwarded to the upper layer.c

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

according to the following sections.c

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

<span id="page-65-0"></span>**[SWS\_CANIF\_00951]**

<span id="page-65-1"></span>**[SWS\_CANIF\_00952]**

<span id="page-65-2"></span>**[SWS\_CANIF\_00953]**

<span id="page-65-3"></span>**[SWS\_CANIF\_00954]**

<span id="page-65-4"></span>**[SWS\_CANIF\_00955]**

matches any received value.c

value.c

<span id="page-66-1"></span>**[SWS\_CANIF\_00956]**

1. SDU Type

4. Priority ID

on this sequence.c

3. VCID

2. Acceptance Field

<span id="page-66-0"></span>**7.20.1 Software filtering concept**

• a list of [Receive L-PDUs](#page-14-1) or

ID (see [CanIfHrhRangeMask](#page-237-1)).c

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

dIn case more than one [CanIfRxPduCfg](#page-200-1) matches a received frame according to the rules set up by [\[SWS\\_CANIF\\_00951\]](#page-65-0) and [\[SWS\\_CANIF\\_00952\]](#page-65-1), a matched parameter of [CanIfRxPduXLParams](#page-207-1) shall always be preferred over an unavailable configuration

A match in a preceding element of this list shall always be preferred over a match in a following element, i.e. the look-up shall be executed based on an ordered list based

With this approach, a stable behavior of the assignment of received frames to [L-SDUs](#page-13-2) (N-PDUs) will be achieved: CanIfRxPduCfgs with a matched SDU Type come first, and the ones with an unavailable SDU Type come last. Within those two blocks, again two blocks will exist for matched Acceptance Field and unconfigured Acceptance

The configuration tool handles the information about hardware acceptance filter settings. The most important settings are the number of the L-PDU hardware objects and their range. The outlet range defines, which [Receive L-PDUs](#page-14-1) belongs to each

• one or multiple ranges of [Receive L-PDUs](#page-14-1) can be linked to a [Hardware Re-](#page-14-2)

For definition of range reception it is necessary to define at least one [Rx L-PDU](#page-14-1) where

<span id="page-66-2"></span>**[SWS\_CANIF\_00645]** dA range of [CanIds](#page-13-18) which shall pass the software receive filter shall either be defined by its upper limit (see [CanIfHrhRangeRxPduUpperCanId](#page-238-0)) and lower limit (see [CanIfHrhRangeRxPduLowerCanId](#page-237-0)) [CanId](#page-13-18), or by a base ID (see [CanIfHrhRangeBaseId](#page-236-2)) and a mask that defines the relevant bits of the base

67 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Field, and so on down to the Priority ID blocks in the list.

[Hardware Receive Object](#page-14-2). The following definitions are possible:

• a single [Receive L-PDU](#page-14-1) (*FullCAN* reception),

the [CanId](#page-13-18) or the complete ID range is inside the defined range.

[ceive Object](#page-14-2) (*BasicCAN* reception).

parameter. The matching shall then be executed in the following sequence:

Note: Software receive filtering is optional (see multiplicity of 0..∗ in [Can-](#page-236-1)

**[SWS\_CANIF\_00646]** dEach configurable range of [CanIds](#page-13-18) (see [\[SWS\\_CANIF\\_00645\]](#page-66-2)), which shall pass the software receive filter, shall be configurable either for *Standard CAN IDs* or *Extended CAN IDs* via [Can-](#page-238-1)

[Receive L-PDUs](#page-14-1) are provided as constant structures statically generated from the communication matrix. They are arranged according to the corresponding hardware acceptance filter, so that there is one single list of receive [CanIds](#page-13-18) for every [Hardware](#page-14-2) [Receive Object](#page-14-2) ([HRH](#page-13-17)). The corresponding list can be derived by the [HRH](#page-13-17), if multiple *BasicCAN* objects are used. The subsequent filtering is the search through one list of multiple [CanIds](#page-13-18) by comparing them with the new received [CanId](#page-13-18). In case of a hit the

dIf the [CanId](#page-13-18) of the received [L-PDU](#page-13-3) in the [HRH](#page-13-17) is configured to be received, then [CanIf](#page-13-1) shall accept this [L-PDU](#page-13-3) and the software filtering algorithm shall derive the

**Figure 7.9: Software filtering example**

**[SWS\_CANIF\_00852]** dIf a range is (partly) contained in another range, or a single [CanId](#page-13-18) is contained in a range, the software filter shall select the [L-PDU](#page-13-3) based on the

68 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[IfHrhRangeCfg](#page-236-1)).

<span id="page-67-0"></span>**[SWS\_CANIF\_00030]**

following assumptions:

c

[IfHrhRangeRxPduRangeCanIdType](#page-238-1).c

*Upstream requirements:* [SRS\\_Can\\_01018](#page-25-5)

[Receive L-PDU](#page-14-1) is derived from the found [CanId](#page-13-18).

corresponding [Receive L-PDU](#page-14-1) from the found [CanId](#page-13-18).c

• A single [CanId](#page-13-18) is always more relevant than a range.

• A smaller range is more relevant than a larger range.

<span id="page-68-0"></span>**7.20.2 Software filter algorithms**

solution for most use cases.

<span id="page-68-1"></span>**7.21 Data Length Check**

by the sender of this CAN L-PDU.

*Upstream requirements:* [SRS\\_Can\\_01005](#page-25-6)

PDU (see [CanIfRxPduDataLengthCheck](#page-203-1)).c

length value to [LSduR](#page-13-19), if the Data Length Check is passed.c

[PrivateDataLengthCheck](#page-174-1) and [CanIfRxPduDataLengthCheck](#page-203-1))c

<span id="page-68-2"></span>**[SWS\_CANIF\_00026]**

[PduDataLength](#page-203-0)).c

PDU.

module.c

The choice of suitable software search algorithms it is up to the implementation of [CanIf](#page-13-1). According to the wide range of possible receive *BasicCAN* operations provided by the [CAN Controller](#page-14-0) it is recommended to offer several search algorithms like linear search, table search and/or hash search variants to provide the most optimal

The received Data Length value is compared with the configured Data Length value of the received L-PDU. The configured Data Length value shall be derived from the size of used bytes inside this L-PDU. The configured Data Length value may not be necessarily that Data Length value defined in the CAN communication matrix and used

d[CanIf](#page-13-1) shall accept all received L-PDUs (see [\[SWS\\_CANIF\\_00390\]](#page-52-2)) with a Data Length value equal or greater then the configured Data Length value (see [CanIfRx-](#page-203-0)

**[SWS\_CANIF\_00902]** dThe Data Length Check shall be processed if it is enabled globally (see [CanIfPrivateDataLengthCheck](#page-174-1)) and not disabled individually per

Hint: If the Data Length Check is disabled globally, it can't be enabled individually per

<span id="page-68-3"></span>**[SWS\_CANIF\_00168]** dIf the Data Length Check rejects a received L-PDU (see [\[SWS\\_CANIF\\_00026\]](#page-68-2)), [CanIf](#page-13-1) shall report runtime error code [CANIF\\_E\\_IN-](#page-80-6)[VALID\\_DATA\\_LENGTH](#page-80-6) to the Det\_ReportRuntimeError() service of the DET

<span id="page-68-4"></span>**[SWS\_CANIF\_00829]** d[CanIf](#page-13-1) shall pass the received (see [\[SWS\\_CANIF\\_00006\]](#page-124-4))

<span id="page-68-5"></span>**[SWS\_CANIF\_00830]** d[CanIf](#page-13-1) shall pass the received (see [\[SWS\\_CANIF\\_00006\]](#page-124-4)) length value to the [LSduR](#page-13-19), if the Data Length Check is not configured (see [CanIf-](#page-174-1)

69 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-69-0"></span>**7.22 L-SDU dispatcher to upper layers**

depending on the layers that have to be served.

<span id="page-69-1"></span>**7.23 Polling mode**

[Section](#page-121-0) [8.4](#page-121-0) ["Callback notifications"](#page-121-0)).

<span id="page-69-2"></span>**7.24 Multiple CAN Driver support**

[CanDrvs](#page-13-4).

Rationale: At transmission side the [L-SDU](#page-13-2) dispatcher has to find out the corresponding Tx confirmation callback service of the target upper layer module. At reception side each [L-SDU](#page-13-2) belongs to one single upper layer module as destination. This relation is assigned statically at configuration time. The task of the [L-SDU](#page-13-2) dispatcher inside of [CanIf](#page-13-1) is to find out the customer for a received [L-SDU](#page-13-2) and to dispatch the indications towards the found upper layer. These transmit confirmation as well as receive indication notification services may exist several times with different names defined in the notified upper layer modules. Those notification services are statically configured,

The polling mode provides handling of transmit, receive and error events occurred in the CAN hardware without the usage of hardware interrupts. Thus the CanIf and the CanDrv provides notification services for detection and execution corresponding hardware events. In polling mode the behavior of these CanIf notification services does not change. By this way upper layer modules are abstracted from the strategy to detect hardware events. If different CanDrvs are in use, the calling frequency has to

These notification services are able to detect new events that occurred in the CAN hardware objects since its last execution. The CanIf's notification services for forwarding of detected events by the CanDrv are the same like for interrupt operation (see

The user has to consider, that the CanIf has to be able to perform notification services triggered by interrupt on interrupt level as well as to perform invoked notification services on task level. If any access to the CAN controller's mailbox is blocked, subse-

The Polling and Interrupt mode can be configured for each underlying CAN controller.

[CanIf](#page-13-1) needs a specific mapping to cover multiple [CanDrv](#page-13-4) to provide a common interface to upper layers. Thus, [CanIf](#page-13-1) must dispatch all actions up-down to the APIs of the corresponding [CanDrv](#page-13-4) and underlying [CAN Controller](#page-14-0)(s). For the way down-up [CanIf](#page-13-1) has to provide adequate callback notifications to differentiate between multiple

Each [CanDrv](#page-13-4) supports a certain number of underlying [CAN Controllers](#page-14-0) and a fixed number of [HTHs](#page-13-16)/[HRHs](#page-13-17). Each [CanDrv](#page-13-4) has an own numbering area, which starts always [a](#page-13-4)t zero for [CAN Controllers](#page-14-0) and [HTHs](#page-13-16). [CanIf](#page-13-1) has to derive the corresponding

70 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

quent transmit buffering takes place (refer [Section](#page-44-0) [7.11](#page-44-0) ["Transmit buffering"](#page-44-0)).

be harmonized during configuration setup and system integration.

Can\_99\_Ext2: Can

«Peripheral» CanController B: CanController

Copy L-PDU in CAN Hardware B()

Copy L-PDU in CAN Hardware B()

«Peripheral» CanController A: CanController

Copy L-PDU in CAN Hardware A()

Copy L-PDU in CAN Hardware A()

[CanDrv](#page-13-4) from the [L-SDU](#page-13-2) passed in the APIs. The parameters have to be translated

The support for multiple [CanDrvs](#page-13-4) can be enabled and disabled by the configuration

Each [Transmit L-PDU](#page-14-5) enables [CanIf](#page-13-1) to derive the corresponding [CAN Con](#page-14-0)[troller](#page-14-0) and implicitly [CanDrv](#page-13-4) serving the affected [Hardware Unit](#page-14-8). Resolving of these dependencies is possible because of the construction of the *CAN Controller Handle*: it combines *CanDrv Handle* and the corresponding [CAN Controller](#page-14-0) in the

At configuration time a CAN Controller Handle will be mapped to each [CAN Con](#page-14-0)[troller](#page-14-0). The sequence diagram [Figure](#page-70-1) [7.10](#page-70-1) below demonstrates two transmit requests directed to different [CanDrvs](#page-13-4). [CanIf](#page-13-1) needs only to select the corresponding

Note: [Figure](#page-70-1) [7.10](#page-70-1) and the following table serve only as an example. Finally, it is up to

Can\_99\_Ext1: Can

the implementation to access the correct APIs of underlying [CanDrvs](#page-13-4).

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Can\_Write()

Can\_Write()

const Can\_PduType\*)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

**Figure 7.10: Transmission request with multiple CAN Drivers - simplified**

71 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

accordingly: i.e. L-SDU => HTH/HRH, CanId, Data Length."

<span id="page-70-0"></span>**7.24.1 Transmit requests by using multiple CAN Drivers**

parameter [CanIfPublicMultipleDrvSupport](#page-180-0).

[CanDrv](#page-13-4) in order to call the correct API service.

«mod... CanIf

const Can\_PduType\*)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

[Hardware Unit](#page-14-8).

«module» LSduR

alt CAN Controller A/B [CAN Controller A used]

[CAN Controller B used]

<span id="page-70-1"></span>CanIf\_Transmit()

CanIf\_Transmit()

Upper layer initiates a *transmit request*. The PduId is used for tracing the requested [CAN Controller](#page-14-0) and then to serving the

The number of the [Hardware Unit](#page-14-8) is relevant for the dispatch as it is used as index for the array with pointer to functions. At first the number of the PDU channel group will be extracted from the PduId\_1. Each PDU channel group refers to a CAN channel and thus as well the *Hardware Unit Number* and the *CAN Controller*

The *Hardware Unit Number* points on an instance of [CanDrv](#page-13-4) and

therefore refers all API services configured for the used [Hardware Unit](#page-14-8)(s). One of these services is the requested

Request for transmission to the corresponding CAN\_Driver serving i.e. [CAN Controller](#page-14-0) #0 within the "A" Hardware Unit.

[Controller](#page-14-0) #0 within Hardware Unit "A" and the transmit

Upper layer initiates [Transmit Request](#page-15-0). The PduId leads to another [CAN Controller](#page-14-0) and then to another [Hardware](#page-14-8)

The number of the [Hardware Unit](#page-14-8) is relevant for the dispatch as it is used as index for the array with pointer to functions. At first the number of the PDU channel group will be extracted from the PduId\_2. Each PDU channel group refers to a CAN channel and

The *Hardware Unit Number* points on an instance of [CanDrv](#page-13-4) and

thus as well to the *Hardware Unit Number* and to the *CAN*

therefore refers all API services configured for the used [Hardware Unit](#page-14-8)(s). One of these services is the requested

Request for transmission to the corresponding CAN\_Driver serving i.e. [CAN Controller](#page-14-0) #1 within the "B" Hardware Unit.

[Controller](#page-14-0) #1 within Hardware Unit "B" and the transmit

**Operations called Description**

[Hardware Unit](#page-14-8).

*Number*.

transmit service.

Hardware request All [L-PDU](#page-13-3) data will be set in the Hardware of i.e. [CAN](#page-14-0)

request enabled.

*Controller Number*.

transmit service.

Hardware request All [L-PDU](#page-13-3) data will be set in the Hardware of i.e. [CAN](#page-14-0)

Even if multiple [CanDrvs](#page-13-4) are used in a single ECU Every notification callback service invoked by [CanDrvs](#page-13-4) at the [CanIf](#page-13-1) exists only once. This means, that [CanIf](#page-13-1) has to identify calling [CanDrv](#page-13-4) using the passed parameters. [CanIf](#page-13-1) identifies the calling

72 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[CanDrv](#page-13-4) from the ControllerId within the Mailbox (Can\_HwType) structure.

request enabled.

<span id="page-71-0"></span>**7.24.2 Notification mechanism using multiple CAN Drivers**

[Unit](#page-14-8).

[CanIf\\_Transmit](#page-89-4) [\(PduId\\_1,](#page-89-4) [PduInfoPtr\\_1\)](#page-89-4)

Can\_Write (Hth, PduInfoPtr)

[CanIf\\_Transmit](#page-89-4) [\(PduId\\_2,](#page-89-4) [PduInfoPtr\\_2\)](#page-89-4)

Can\_Write (Hth, PduInfoPtr\_2)

«module» CanIf

CanIf\_RxIndication()

CanIf\_RxIndication(const Can\_HwType\*,

Received L-PDU validation check (SW Filtering, Data Length

Copy Data()

Copy Data()

Check)

const PduInfoType\*)

const PduInfoType\*)

Copy data()

Copy data()

**Figure 7.11: Receive interrupt with multiple [CanDrvs](#page-13-4) - simplified**

Receive Interrupt [CAN Controller](#page-14-0) 1 signals a successful reception and triggers a

73 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

received [L-PDU](#page-13-3).

[L-SDU](#page-13-2).

CanIf\_RxIndication(const Can\_HwType\*,

Received L-PDU validation check (SW Filtering, Data Length Check)

CanIf\_RxIndication()

*receive interrupt*. The *ISR* of [CanDrv](#page-13-4) A is invoked.

[CanIf\\_RxIndication\(\)](#page-124-1). The pointer Mailbox\_1 identifies the [HRH](#page-13-17) and its corresponding CAN Controller, which contains

The Software Filtering checks, whether the [Received L-PDU](#page-14-1) will be processed on a local ECU. If not, the Received [L-SDU](#page-13-2) is not indicated to upper layers and further processing is suppressed. If the [L-PDU](#page-13-3) is found, the Data Length of the [Received L-PDU](#page-14-1) is compared with the expected, statically configured one for the

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter CanRxPduId\_1 specifies the ID of the received [L-SDU](#page-13-2). The second parameter is the reference on PduInfoType which provides access to the buffer containing the

The reception is indicated to [CanIf](#page-13-1) by calling of

the received [L-PDU](#page-13-3) specified by PduInfoPtr\_1.

«module» LSduR

LSduR\_CanIfRxIndication(PduIdType, const PduInfoType\*)

LSduR\_CanIfRxIndication()

**Operations called Description**

[CanIf\\_RxIndication](#page-124-1)

Validation check (SW Filtering, Data Length Check)

CanIfRxIndication (CanRxPduId\_1, CanPduInfoPtr\_1)

[\(Mailbox\\_1,](#page-124-1) [PduInfoPtr\\_1\)](#page-124-1)

LSduR\_-

LSduR\_CanIfRxIndication()

LSduR\_CanIfRxIndication(PduIdType, const PduInfoType\*)

Can\_99\_Ext1: Can

Can\_99\_Ext2: Can

> Receive Interrupt()

> > Receive Interrupt()

Receive Interrupt()

Receive Interrupt()

AUTOSAR CP R24-11

«Peripheral» CanController

Receive Interrupt The [CAN Controller](#page-14-0) 2 signals a successful reception and

received [L-PDU](#page-13-3).

<span id="page-73-1"></span>**[SWS\_CANIF\_00747]** dIf *Partial Networking* (PN) is enabled (see [CanIfPublicPn-](#page-181-2)[Support](#page-181-2)), [CanIf](#page-13-1) shall support a PnTxFilter per [CAN Controller](#page-14-0) which overlays

<span id="page-73-2"></span>**[SWS\_CANIF\_00748]** dThe PnTxFilter of [\[SWS\\_CANIF\\_00747\]](#page-73-1) shall only have an effect and transition its modes (enabled/disabled) if more than zero [Tx L-PDUs](#page-14-5) per [CAN Controller](#page-14-0) are configured as CanIfTxPduPnFilterPdu (see [CanIfTx-](#page-195-1)

**[SWS\_CANIF\_00863]** dPnTxFilter shall be enabled during initialization (ref. to

**[SWS\_CANIF\_00749]** dIf [CanIf\\_SetControllerMode\(ControllerId, CAN\\_-](#page-86-2) [CS\\_SLEEP\)](#page-86-2) is called the PnTxFilter of the corresponding [CAN Controller](#page-14-0) shall

<span id="page-73-3"></span>**[SWS\_CANIF\_00750]** dIf the PnTxFilter of a [CAN Controller](#page-14-0) is enabled, [CanIf](#page-13-1) shall block all Tx requests to that [CAN Controller](#page-14-0) (return E\_NOT\_OK when [CanIf\\_-](#page-89-4) [Transmit\(\)](#page-89-4) is called), except if the requested [Tx L-PDUs](#page-14-5) is one of the configured CanIfTxPduPnFilterPdus of that [CAN Controller](#page-14-0). These CanIfTxPduPnFil-

74 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

be enabled (ref. to [\[SWS\\_CANIF\\_00748\]](#page-73-2) and [\[SWS\\_CANIF\\_00747\]](#page-73-1)).c

terPdus shall always be passed to the corresponding [CAN Driver](#page-13-4).c

[L-SDU](#page-13-2).

[\[SWS\\_CANIF\\_00747\]](#page-73-1) and [\[SWS\\_CANIF\\_00748\]](#page-73-2)).c

[CanIf\\_RxIndication](#page-124-1)

Validation check (SW Filtering, Data Length Check)

CanIfRxIndication (CanRxPduId\_2, CanPduInfoPtr\_2)

<span id="page-73-0"></span>**7.25 Partial Networking**

the *PDU channel modes*.c

[PduPnFilterPdu](#page-195-1)).c

[\(Mailbox\\_2,](#page-124-1) [PduInfoPtr\\_2\)](#page-124-1)

LSduR\_-

triggers a *receive interrupt*. The *ISR* of [CanDrv](#page-13-4) B is invoked.

[CanIf\\_RxIndication\(\)](#page-124-1). The pointer Mailbox\_2 identifies the [HRH](#page-13-17) and its corresponding CAN Controller, which contains

The Software Filtering checks, whether the [Received L-PDU](#page-14-1) will be processed on a local ECU. If not, the Received [L-SDU](#page-13-2) is not indicated to upper layers and further processing is suppressed. If the [L-PDU](#page-13-3) is found, the Data Length of the [Received L-PDU](#page-14-1) is compared with the expected, statically configured one for the

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter CanRxPduId\_2 specifies the ID of the received [L-SDU](#page-13-2). The second parameter is the reference on PduInfoType which provides access to the buffer containing the

The reception is indicated to [CanIf](#page-13-1) by calling of

the received [L-PDU](#page-13-3) specified by PduInfoPtr\_2.

**[SWS\_CANIF\_00751]** dIf [CanIf\\_TxConfirmation\(\)](#page-122-1) is called, the corresponding PnTxFilter shall be disabled (ref. to [\[SWS\\_CANIF\\_00747\]](#page-73-1) and

**[SWS\_CANIF\_00896]** dIf [CanIf\\_RxIndication\(\)](#page-124-1) is called and PnTxFilter is enabled, the corresponding PnTxFilter shall be disabled (ref. to [\[SWS\\_CANIF\\_00747\]](#page-73-1)

**[SWS\_CANIF\_00752]** dIf the PnTxFilter of a [CAN Controller](#page-14-0) is disabled, [CanIf](#page-13-1) shall behave as requested via [CanIf\\_SetPduMode\(\)](#page-97-2) (see [\[SWS\\_CANIF\\_00008\]](#page-97-3)).c

**[SWS\_CANIF\_00878]** dIf [CanIf\\_SetPduMode\(ControllerId, CANIF\\_TX\\_OF-](#page-97-2)[FLINE\)](#page-97-2) is called and Partial Networking is enabled (ref. to [CanIfPublicPnSup](#page-181-2)[port](#page-181-2)) the PnTxFilter of the corresponding [CAN Controller](#page-14-0) shall be enabled (ref.

For performance reasons some [CAN Controllers](#page-14-0) allow to use a Flexible Data-Rate feature called [CAN FD](#page-13-21) (see [\[12,](#page-16-13) ISO 11898-1:2015]). Besides, the higher baud rate for the payload [CAN FD](#page-13-21) also supports an extended payload which allows the transmission of up to 64 bytes. If these features are available depends on the general [CAN FD](#page-13-21) support by the [CAN Controller](#page-14-0) and if the [CAN Controller](#page-14-0) is in [CAN FD](#page-13-21) mode

If an [L-SDU](#page-13-2) shall be sent as [CAN FD](#page-13-21) or conventional CAN 2.0 frame depends on the configured [CanIfTxPduCanIdType](#page-194-1). [CanIf](#page-13-1) indicates this to [CanDrv](#page-13-4) utilizing the second most significant bit of PduInfo->id (Can\_IdType) passed while calling

Note: If [CanDrv](#page-13-4) is not in [CAN FD](#page-13-21) mode (no CanControllerFdBaudrateConfig, the [L-PDU](#page-13-3) will be sent as conventional CAN 2.0 frame as long as the SduLength <=

Note: The arbitration phase of conventional CAN 2.0 frames and [CAN FD](#page-13-21) frames does not differ if the same [CanId](#page-13-18) is used. Therefore, even when using [CAN FD](#page-13-21) frames each

Which kind of frame was received by [CanDrv](#page-13-4) is also indicated utilizing the second most significant bit of the Can\_IdType passed with [CanIf\\_RxIndication\(\)](#page-124-1) (Mailbox- ->CanId). Based on this information [CanIf](#page-13-1) decides how to map to the configured

Note: If upper layers don't care if a message was received by conventional CAN 2.0 frame or [CAN FD](#page-13-21) frame, it is possible to use only one [CanIfRxPduCfg](#page-200-1) for both types

75 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[L-SDU](#page-13-2) (CanIfRxPduCfg) as described in [\[SWS\\_CANIF\\_00877\]](#page-40-0).

[\[SWS\\_CANIF\\_00748\]](#page-73-2)).c

and [\[SWS\\_CANIF\\_00748\]](#page-73-2)).c

<span id="page-74-0"></span>**7.26 CAN FD Support**

Can\_Write().

8 bytes.

to [\[SWS\\_CANIF\\_00748\]](#page-73-2) and [\[SWS\\_CANIF\\_00747\]](#page-73-1)).c

(valid CanControllerFdBaudrateConfig).

[CanId](#page-13-18) must not be used more than once.

(see [CanIfRxPduCanIdType](#page-202-1)). This might allow local optimization. However, from a system point of view, the format for each frame has to be configured. Otherwise the

CAN XL (see [\[14,](#page-16-15) CiA610-1]) is an evolution from previous existing CAN 2.0 and [CAN](#page-13-21) [FD](#page-13-21). It is more than just increased baudrate up to 20 MBit/s and increased payload up

AUTOSAR specification mostly references to [\[14,](#page-16-15) CiA610-1] and [\[15,](#page-16-16) CiA611-1]. For

• The Priority ID allows fully priority based bus access. In contrast to the previously used [CAN ID](#page-13-18) of CAN 2.0 and [CAN FD](#page-13-21) it adds separation of concerns, because the priority of a frame is no longer linked to the identification of the con-

• The SDU Type indicates the type of the protocol embedded in the data field; this allows e.g. transmission of content based CAN XL messages on the same bus as (tunneled) CAN 2.0 and [CAN FD](#page-13-21) as well as tunneled Ethernet frames.

• The Virtual CAN Network ID allows to separate the traffic on bus into virtual networks. This allows e.g. enhanced separation of concerns and grouping of ECUs. Furthermore it enables even low powered ECUs to early filter out received

• The Acceptance Field interpretation is dependent of used SDU Type. E.g. for content based adressing this resembles the Message ID which is comparable to the [CAN ID](#page-13-18) of CAN 2.0 and [CAN FD](#page-13-21). It may be also used for improved ingress

• Transceiver mode switching is used to allow baudrates above 8 Mbit/s. This switches the transceiver to use PWM coding in the XL Data phase, which allows bitrates up to 20 MBit/s. Please note, that in this case the interoperability with legacy CAN 2.0/[CAN FD](#page-13-21) nodes on same bus is not possible. Furthermore,

76 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

tent. There is no further information encoded anymore other than priority.

overall picture, further specifications of following CiA series shall be considered:

sender wouldn't know which kind of frame shall be transmitted.

• Series CiA 610: CAN XL specifications and test plans

• Series CiA 612: CAN XL guidelines and application notes

• Series CiA 611: CAN XL higher-layer services

CAN XL introduces game changing attributes new to CAN:

Supported types are defined in [\[15,](#page-16-16) CiA 611-1].

error signaling must currently be turned off.

messages of a VCID it is not participating.

filtering capabilites.

• Series CiA 613: CAN XL add-on services

<span id="page-75-0"></span>**7.27 CAN XL Support**

to 2048 bytes.

The CAN XL feature could be used if the [CAN Controller](#page-14-0) supports CAN XL and the CAN XL mode is enabled (existence of a CanControllerXLBaudrateConfig).

• All other nodes on the same bus are expected to at least support [CAN FD](#page-13-21).

• Due to different handling of possibly large CAN XL buffers with quite diverse range of sizes, L-PDU transmission buffering within [CanIf](#page-13-1) (see [Section](#page-44-0) [7.11\)](#page-44-0)

Instead of configuring all relevant CAN XL parameters for a CAN XL frame, some

During reception, only those parameters are matched, that are configured for the corresponding CanIfRxPdu, while the not configured parameters shall be passed on to

During transmission, the actually used parameters are assembled from the passed

dWhen a CAN XL frame is received, the CAN XL parameters configured as MetaData items of type PRIORITYID\_16, VLAN\_16, SDUTYPE\_8, and ACCEPTANCEFIELD\_32 for the global PDU shall be extracted from the passed CanXL\_Params and collected

dWhen a CAN XL frame shall be transmitted, the CanXL\_Params shall be assembled from the CAN XL parameters passed as MetaData items of type PRIORITYID\_16, VLAN\_16, SDUTYPE\_8, and ACCEPTANCEFIELD\_32 from the upper layer, and the

Please note: The configuration has to ensure that each CAN XL parameter of a received or transmitted CAN XL frame is either configured or passed as MetaData, never

77 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

MetaData items and the parameters configured for the CanIfTxPdu.

into the MetaData of the PDU that is passed to the upper layer.c

Constraints:

is not available for CAN XL frames.

<span id="page-76-0"></span>**7.27.1 Dynamic Control of CAN XL Attributes**

parameters may also be passed as MetaData:

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

configured [CanIfTxPduXLParams](#page-199-0).c

both. See also [Section](#page-244-0) [10.2.](#page-244-0)

the upper layer as MetaData.

<span id="page-76-1"></span>**[SWS\_CANIF\_00937]**

<span id="page-76-2"></span>**[SWS\_CANIF\_00938]**

<span id="page-77-0"></span>**7.28 Security Events**

*Status:* DRAFT

<span id="page-77-1"></span>**[SWS\_CANIF\_00913]**

<span id="page-77-2"></span>**[SWS\_CANIF\_00915]**

**ROR\_DETECTED**

d

*Status:* DRAFT

*ID* 19

*Context Data Version* 1

ControllerId uint8

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

d

c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

security event SEV\_CAN\_TX\_ERROR\_DETECTED.c

*SEV Name SEV\_CAN\_TX\_ERROR\_DETECTED*

*Context Data Data Type Allowed Values*

<span id="page-77-3"></span>**[SWS\_CANIF\_91010] Security events for CanIf**

*Name Description ID* SEV\_CAN\_TX\_ERROR\_DETECTED A transmission related error was detected. Depending on

SEV\_CAN\_ERRORSTATE\_PASSIVE The CAN controller transitioned to state passive. 21 SEV\_CAN\_ERRORSTATE\_BUSOFF The CAN controller transitioned to state busoff. 22

dIf security event reporting has been enabled for the [CanIf](#page-13-1) module ([CanIfEn](#page-177-1)[ableSecurityEventReporting](#page-177-1) = true) the respective security events shall be re-

dIf [CanIf\\_ErrorNotification\(\)](#page-135-4) is called by [CanDrv](#page-13-4), the function shall evaluate whether a Tx related error was detected. If this is the case the [CanIf](#page-13-1)shall report the

<span id="page-77-4"></span>**[SWS\_CANIF\_92000] Security event context data definition: SEV\_CAN\_TX\_ER-**

*Description* A transmission related error was detected. Depending on the context data this could

5

78 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

indicate suspicious CAN activity.

ported to the IdsM via the interfaces defined in AUTOSAR\_SWS\_BSWGeneral.c

SEV\_CAN\_RX\_ERROR\_DETECTED A reception related error was detected. Depending on the

the context data this could indicate suspicious CAN activity.

context data this could indicate suspicious CAN activity.

AUTOSAR CP R24-11

19

20

CAN\_ERROR\_BIT\_MONITORING0 (0x02)

CAN\_ERROR\_CHECK\_ACK\_FAILED (0x04) CAN\_ERROR\_ACK\_DELIMITER (0x05) CAN\_ERROR\_ARBITRATION\_LOST (0x06) CAN\_ERROR\_OVERLOAD (0x07)

CAN\_ERROR\_CHECK\_STUFFING\_FAILED (0x09) CAN\_ERROR\_CHECK\_CRC\_FAILED (0x0A)

CAN\_ERROR\_BUS\_LOOK (0x0B)

CAN\_ERROR\_BIT (0x03)

4

dIf [CanIf\\_ErrorNotification\(\)](#page-135-4) is called by [CanDrv](#page-13-4), the function shall evaluate whether a Rx related error was detected. If this is the case the [CanIf](#page-13-1) shall report the

<span id="page-78-2"></span>**[SWS\_CANIF\_92001] Security event context data definition: SEV\_CAN\_RX\_ER-**

*Description* A reception related error was detected. Depending on the context data this could indicate

dIf [CanIf\\_ControllerErrorStatePassive\(\)](#page-134-2) is called by [CanDrv](#page-13-4), the [CanIf](#page-13-1) shall report the security event SEV\_CAN\_ERRORSTATE\_PASSIVE in following cases:

79 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanError uint8 CAN\_ERROR\_CHECK\_FORM\_FAILED (0x08)

CanError uint8 CAN\_ERROR\_BIT\_MONITORING1 (0x01)

*SEV Name SEV\_CAN\_TX\_ERROR\_DETECTED*

security event SEV\_CAN\_RX\_ERROR\_DETECTED.c

*SEV Name SEV\_CAN\_RX\_ERROR\_DETECTED*

suspicious CAN activity.

*Context Data Data Type Allowed Values*

• TxErrorCounter > 127 and TxErrorCounter <= 255

• RxErrorCounter > 127 and TxErrorCounter <= 255

c

d

c

c

<span id="page-78-0"></span>**[SWS\_CANIF\_00916]**

**ROR\_DETECTED**

*Status:* DRAFT

*ID* 20

*Context Data Version* 1

<span id="page-78-1"></span>**[SWS\_CANIF\_00917]**

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

ControllerId uint8

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

TxErrorCounter > 127 AND RxErrorCounter < 127 (0x01) RxErrorCounter > 127 AND TxErrorCounter < 127 (0x02)

<span id="page-79-1"></span>**[SWS\_CANIF\_92002] Security event context data definition: SEV\_CAN\_ER-**

ErrorCounterThreshold uint8 TxErrorCounter > 127 AND RxErrorCounter > 127 (0x00)

dIf CanIf\_ControllerBusOff is called by [CanDrv](#page-13-4), the [CanIf](#page-13-1) shall report the security

<span id="page-79-2"></span>**[SWS\_CANIF\_92003] Security event context data definition: SEV\_CAN\_ER-**

80 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**RORSTATE\_PASSIVE**

*ID* 21

*Context Data Version* 1

<span id="page-79-0"></span>**[SWS\_CANIF\_00918]**

**RORSTATE\_BUSOFF**

*ID* 22

*Context Data Version* 1

ControllerId uint8

*Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

*SEV Name SEV\_CAN\_ERRORSTATE\_BUSOFF*

*Description* The CAN controller transitioned to state busoff.

*Context Data Data Type Allowed Values*

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

event SEV\_CAN\_ERRORSTATE\_BUSOFF.c

ControllerId uint8

d

c

d

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

*SEV Name SEV\_CAN\_ERRORSTATE\_PASSIVE*

*Description* The CAN controller transitioned to state passive.

*Context Data Data Type Allowed Values*

<span id="page-80-0"></span>**7.29 Error classification**

API service called with invalid transceiver wakeup

<span id="page-80-2"></span>**7.29.2 Runtime Errors**

Message length was exceeding the maximum

<span id="page-80-3"></span>**7.29.3 Production Errors**

There are no production errors.

mode

c

length

c

**[SWS\_CANIF\_91006] Definiton of development errors in module CanIf** d

API service called with invalid CAN ID CANIF\_E\_PARAM\_CANID 10 API service called with invalid hardware object CANIF\_E\_PARAM\_HOH 12 API service called with invalid PDU ID CANIF\_E\_PARAM\_LPDU 13 API service called with invalid controller ID CANIF\_E\_PARAM\_CONTROLLERID 15 API service called with invalid wakeup source CANIF\_E\_PARAM\_WAKEUPSOURCE 16 API service called with invalid transceiver ID CANIF\_E\_PARAM\_TRCV 17 API service called with invalid transceiver mode CANIF\_E\_PARAM\_TRCVMODE 18

API service called with invalid pointer CANIF\_E\_PARAM\_POINTER 20 API service called with invalid controller mode CANIF\_E\_PARAM\_CTRLMODE 21 API service called with invalid PDU mode CANIF\_E\_PARAM\_PDU\_MODE 22 API services called with invalid parameter CANIF\_E\_PARAM\_CAN\_ERROR 23 API service used without module initialization CANIF\_E\_UNINIT 30 Transmit PDU ID invalid CANIF\_E\_INVALID\_TXPDUID 50 Receive PDU ID invalid CANIF\_E\_INVALID\_RXPDUID 60 CAN Interface initialisation failed CANIF\_E\_INIT\_FAILED 80

**[SWS\_CANIF\_91007] Definiton of runtime errors in module CanIf** d

*Type of error Related error code Error value*

81 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Failed Data Length Check CANIF\_E\_INVALID\_DATA\_LENGTH 61 Data Length CANIF\_E\_DATA\_LENGTH\_MISMATCH 62 Transmit requested on offline PDU channel CANIF\_E\_STOPPED 70

*Type of error Related error code Error value*

<span id="page-80-22"></span><span id="page-80-21"></span><span id="page-80-20"></span><span id="page-80-19"></span><span id="page-80-18"></span><span id="page-80-17"></span><span id="page-80-16"></span><span id="page-80-15"></span><span id="page-80-14"></span><span id="page-80-13"></span><span id="page-80-12"></span><span id="page-80-10"></span><span id="page-80-9"></span><span id="page-80-8"></span><span id="page-80-7"></span>CANIF\_E\_PARAM\_TRCVWAKEUPMODE 19

<span id="page-80-11"></span><span id="page-80-6"></span><span id="page-80-5"></span><span id="page-80-4"></span>CANIF\_E\_TXPDU\_LENGTH\_EXCEEDED 90

<span id="page-80-1"></span>**7.29.1 Development Errors**

<span id="page-81-0"></span>**7.29.4 Extended Production Errors**

There are no extended production errors.

82 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-82-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed.

*Upstream requirements:* [SRS\\_BSW\\_00348,](#page-24-3) [SRS\\_BSW\\_00353](#page-24-4)

*Module Header File Imported Type*

<span id="page-82-2"></span>**[SWS\_CANIF\_00142] Definition of imported datatypes of module CanIf**

Can\_GeneralTypes.h Can\_ControllerStateType Can\_GeneralTypes.h Can\_ErrorStateType Can\_GeneralTypes.h Can\_ErrorType Can\_GeneralTypes.h Can\_HwHandleType Can\_GeneralTypes.h Can\_HwType Can\_GeneralTypes.h Can\_IdType Can\_GeneralTypes.h Can\_PduType

Can\_GeneralTypes.h Can\_TimeStampType (draft) Can\_GeneralTypes.h CanTrcv\_TrcvModeType

Can\_GeneralTypes.h CanXL\_HwType Can\_GeneralTypes.h CanXL\_Params

Can\_GeneralTypes.h CanXL\_PduType ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Std\_Types.h Std\_VersionInfoType

83 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

EcuM EcuM.h EcuM\_WakeupSourceType IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

Std Std\_Types.h Std\_ReturnType

Can\_GeneralTypes.h CanTrcv\_TrcvWakeupModeType

Can\_GeneralTypes.h CanTrcv\_TrcvWakeupReasonType

<span id="page-82-1"></span>**8.1 Imported types**

d

Can

CanTrcv

CanXL

Comtype

c

<span id="page-83-0"></span>**8.2 Type definitions**

<span id="page-83-1"></span>**8.2.1 CanIf\_ConfigType**

*Kind* Structure

*Available via* CanIf.h

[L-SDU](#page-13-2) are specified in [Chapter](#page-170-0) [10.](#page-170-0)

*Name* CanIf\_PduModeType

CANIF\_TX\_OFFLINE\_

<span id="page-83-6"></span>ACTIVE

*Kind* Enumeration

*Range*

<span id="page-83-2"></span>**8.2.2 CanIf\_PduModeType**

[L-PDU](#page-13-3)/[L-SDU](#page-13-2).c

*Elements*

c

*Name* CanIf\_ConfigType

**[SWS\_CANIF\_00144] Definition of datatype CanIf\_ConfigType** d

specific *Description* This type defines a data structure for the post build parameters of the CAN interface for all

access to its configuration data, which is necessary for initialization.

**[SWS\_CANIF\_00523]** dThe initialization data structure for a specific CanIf\_Config-Type shall include the definition of [CanIf](#page-13-1) public parameters and the definition for each

Note: The definition of [CanIf](#page-13-1) public parameters and the definition for each [L-PDU](#page-13-3)[/](#page-13-2)

<span id="page-83-8"></span><span id="page-83-3"></span>CANIF\_OFFLINE 0x00 = 0 Transmit and receive path of the

<span id="page-83-4"></span>CANIF\_ONLINE 0x03 Transmit and receive path of the

5

84 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CANIF\_TX\_OFFLINE 0x01 Transmit path of the corresponding channel is

corresponding channel are disabled => no

CANIF\_00072). The receive path is enabled. This mode requires CanIfTxOfflineActive

corresponding channel are enabled => full

disabled. The receive path is enabled.

communication mode

<span id="page-83-5"></span>0x02 Transmit path of the corresponding channel is in offline active mode (see SWS\_

Support = TRUE.

operation mode

**[SWS\_CANIF\_00137] Definition of datatype CanIf\_PduModeType** d

*Comment* The contents of the initialization data structure are CAN interface

underlying CAN drivers. At initialization the CanIf gets a pointer to a structure of this type to get

<span id="page-83-7"></span>implementation specific *Type* –

4

(transmission and/or reception) of the channel can be controlled separately or together by upper

CANIF\_NO\_NOTIFICATION 0x00 No transmit or receive event occurred for the

<span id="page-84-2"></span>– The requested Rx/Tx CAN L-PDU was

requested L-PDU.

successfully transmitted or received.

*Description* The PduMode of a channel defines its transmit or receive activity. Communication direction

**[SWS\_CANIF\_00201] Definition of datatype CanIf\_NotifStatusType** d

**[SWS\_CANIF\_00661]** dAll CanIf API services other than [CanIf\\_Init\(\)](#page-85-2) and [CanIf\\_GetVersionInfo\(\)](#page-99-4) shall not execute their normal operation and return E\_- NOT\_OK unless the [CanIf](#page-13-1) has been initialized with a preceding call of [CanIf\\_Init](#page-85-2)

85 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

layers.

*Available via* CanIf.h

<span id="page-84-0"></span>**8.2.3 CanIf\_NotifStatusType**

*Name* CanIf\_NotifStatusType

CANIF\_TX\_RX\_ NOTIFICATION

*Description* Return value of CAN L-PDU notification status.

*Kind* Enumeration

*Available via* CanIf.h

<span id="page-84-1"></span>**8.3 Function definitions**

c

*Range*

c

[\(\)](#page-85-2).c

<span id="page-85-0"></span>**8.3.1 CanIf\_Init**

*Service Name* CanIf\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

<span id="page-85-1"></span>**8.3.2 CanIf\_DeInit**

*Service Name* CanIf\_DeInit

*Service ID [hex]* 0x02

*Syntax* void CanIf\_DeInit (

<span id="page-85-6"></span>void )

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void CanIf\_Init (

)

processing.

Note: The service [CanIf\\_Init\(\)](#page-85-2) is called only by the [EcuM](#page-13-9).

and data structures of the [CanIf](#page-13-1) including flags and buffers.c

<span id="page-85-4"></span>**[SWS\_CANIF\_91002] Definition of API function CanIf\_DeInit**

*Upstream requirements:* [SRS\\_Can\\_01168,](#page-26-8) [SRS\\_BSW\\_00336](#page-24-8)

d

c

d

<span id="page-85-3"></span>**[SWS\_CANIF\_00001] Definition of API function CanIf\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00405,](#page-24-5) [SRS\\_BSW\\_00101,](#page-24-6) [SRS\\_BSW\\_00358,](#page-24-7) [SRS\\_BSW\\_-](#page-25-7) [00414,](#page-25-7) [SRS\\_Can\\_01021,](#page-25-8) [SRS\\_Can\\_01022](#page-25-9)

<span id="page-85-2"></span>[const CanIf\\_ConfigType\\*](#page-83-7) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to configuration parameter set, used e.g. for post build parameters

*Description* This service Initializes internal and external interfaces of the CAN Interface for the further

Note: All underlying CAN controllers and transceivers still remain not operational.

<span id="page-85-5"></span>**[SWS\_CANIF\_00085]** dThe service [CanIf\\_Init\(\)](#page-85-2) shall initialize the global variables

5

86 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

4

Note: General behavior and constraints on de-initialization functions are specified by *[SWS\_BSW\_00152]*, *[SWS\_BSW\_00072]*, *[SWS\_BSW\_00232]*, *[SWS\_BSW\_00233]*.

Caveat: Caller of the [CanIf\\_DeInit\(\)](#page-85-6) function has to be sure there are no on-going

transmissions/receptions, nor any pending transmission confirmations.

<span id="page-86-1"></span>**[SWS\_CANIF\_00003] Definition of API function CanIf\_SetControllerMode**

<span id="page-86-2"></span>Can\_ControllerStateType ControllerMode

ControllerMode Requested mode transition

*Description* This service calls the corresponding CAN Driver service for changing of the CAN controller

87 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Return value* Std\_ReturnType E\_OK: Controller mode request has been accepted

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller, which is requested for mode transition.

E\_NOT\_OK: Controller mode request has not been accepted

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* De-initializes the CanIf module.

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

<span id="page-86-0"></span>**8.3.3 CanIf\_SetControllerMode**

*Upstream requirements:* [SRS\\_Can\\_01027](#page-25-10)

*Service Name* CanIf\_SetControllerMode

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

*Parameters (in)*

*Sync/Async* Asynchronous

)

*Reentrancy* Reentrant (Not for the same controller)

mode.

*Syntax* Std\_ReturnType CanIf\_SetControllerMode ( uint8 ControllerId,

c

d

c

Note: The service [CanIf\\_SetControllerMode\(\)](#page-86-2) initiates a transition to the requested CAN controller mode ControllerMode of the CAN controller which is as-

**[SWS\_CANIF\_00308]** dThe service [CanIf\\_SetControllerMode\(\)](#page-86-2) shall call Can\_SetControllerMode(Controller, Transition) for the requested CAN

dIf parameter ControllerId of [CanIf\\_SetControllerMode\(\)](#page-86-2) has an invalid value, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_CONTROL-](#page-80-7)[LERID](#page-80-7) to the Det\_ReportError service of the DET module, when [CanIf\\_Set-](#page-86-2)

dIf parameter ControllerMode of [CanIf\\_SetControllerMode\(\)](#page-86-2) has an invalid value (not CAN\_CS\_STARTED, CAN\_CS\_SLEEP or CAN\_CS\_STOPPED), the CanIfshall report development error code [CANIF\\_E\\_PARAM\\_CTRLMODE](#page-80-8) to the Det\_ReportError service of the DET module, when [CanIf\\_SetControllerMode\(\)](#page-86-2) is called.c

Note: The ID of the CAN controller is published inside the configuration description of

<span id="page-87-3"></span>**[SWS\_CANIF\_00229] Definition of API function CanIf\_GetControllerMode**

<span id="page-87-4"></span>Can\_ControllerStateType\* ControllerModePtr

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

5

88 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

controller, which is requested for current operation mode.

signed by parameter ControllerId.

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

<span id="page-87-0"></span>**8.3.4 CanIf\_GetControllerMode**

*Upstream requirements:* [SRS\\_Can\\_01028](#page-25-11)

*Service Name* CanIf\_GetControllerMode

*Service ID [hex]* 0x04

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType CanIf\_GetControllerMode ( uint8 ControllerId,

[ControllerMode\(\)](#page-86-2) is called.c

controller.c

the CanIf.

d

<span id="page-87-1"></span>**[SWS\_CANIF\_00311]**

<span id="page-87-2"></span>**[SWS\_CANIF\_00774]**

4

*Parameters (out)* ControllerModePtr Pointer to a memory location, where the current mode of the CAN

*Description* This service calls the corresponding CAN Driver service for obtaining the current status of the

dIf parameter ControllerId of [CanIf\\_GetControllerMode\(\)](#page-87-4) has an invalid, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_CONTROLLERID](#page-80-7) to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerMode\(\)](#page-87-4) is

dIf parameter ControllerModePtr of [CanIf\\_GetControllerMode\(\)](#page-87-4) has an invalid value, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_POINTER](#page-80-9) to the Det\_ReportError service of the DET, when [CanIf\\_GetController-](#page-87-4)

Note: The ID of the CAN controller module is published inside the configuration de-

<span id="page-88-3"></span>**[SWS\_CANIF\_91001] Definition of API function CanIf\_GetControllerErrorState**

<span id="page-88-4"></span>5

89 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Return value* Std\_ReturnType E\_OK: Controller mode request has been accepted.

CAN controller.

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

<span id="page-88-0"></span>**8.3.5 CanIf\_GetControllerErrorState**

*Upstream requirements:* [SRS\\_Can\\_01169](#page-26-9)

*Service Name* CanIf\_GetControllerErrorState

)

*Service ID [hex]* 0x4b

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType CanIf\_GetControllerErrorState ( uint8 ControllerId,

Can\_ErrorStateType\* ErrorStatePtr

controller will be stored.

E\_NOT\_OK: Controller mode request has not been accepted.

*Parameters (inout)* None

*Available via* CanIf.h

<span id="page-88-1"></span>**[SWS\_CANIF\_00313]**

<span id="page-88-2"></span>**[SWS\_CANIF\_00656]**

[Mode\(\)](#page-87-4) is called.c

scription of the CanIf.

c

called.c

d

4

controller, which is requested for ErrorState.

E\_NOT\_OK: Error state request has not been accepted.

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Return value* Std\_ReturnType E\_OK: Error state request has been accepted.

*Parameters (out)* ErrorStatePtr Pointer to a memory location, where the error state of the CAN

*Description* This service calls the corresponding CAN Driver service for obtaining the error state of the CAN

dIf parameter ControllerId of [CanIf\\_GetControllerErrorState\(\)](#page-88-4) has an invalid value, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_CON-](#page-80-7)[TROLLERID](#page-80-7) to the Det\_ReportError service of the DET, when [CanIf\\_GetCon-](#page-88-4)

dIf parameter ErrorStatePtr of [CanIf\\_GetControllerErrorState\(\)](#page-88-4) is a null pointer, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_-](#page-80-9) [POINTER](#page-80-9) to the Det\_ReportError service of the DET, when [CanIf\\_GetCon-](#page-88-4)

<span id="page-89-3"></span>**[SWS\_CANIF\_00005] Definition of API function CanIf\_Transmit**

<span id="page-89-4"></span>PduIdType TxPduId,

const PduInfoType\* PduInfoPtr

5

90 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

controller will be stored.

*Reentrancy* Non Reentrant for the same ControllerId

controller.

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

[trollerErrorState\(\)](#page-88-4) is called.c

[trollerErrorState\(\)](#page-88-4) is called.c

*Upstream requirements:* [SRS\\_Can\\_01008](#page-25-12)

*Syntax* Std\_ReturnType CanIf\_Transmit (

)

*Service Name* CanIf\_Transmit

*Sync/Async* Synchronous

*Service ID [hex]* 0x49

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

*Parameters (inout)* None

*Available via* CanIf.h

<span id="page-89-1"></span>**[SWS\_CANIF\_00898]**

<span id="page-89-2"></span>**[SWS\_CANIF\_00899]**

<span id="page-89-0"></span>**8.3.6 CanIf\_Transmit**

c

d

4

Note: The corresponding [CAN Controller](#page-14-0) and [HTH](#page-13-16) have to be resolved by the Tx-

dWhen [CanIf\\_Transmit\(\)](#page-89-4) is called and the container CanIfTxPduCfg->CanIfTxPduXLParams is existing which indicates a CAN XL frame, then CanXL\_Write() shall be used for transmission. Otherwise Can\_Write() shall be used for transmis-

**[SWS\_CANIF\_00317]** dThe service [CanIf\\_Transmit\(\)](#page-89-4) shall not accept a transmit request, if the controller mode referenced by ControllerId is different to CAN\_CS\_- STARTED and the channel mode at least for the transmit path is not online or offline

**[SWS\_CANIF\_00318]** d[CanIf\\_Transmit\(\)](#page-89-4) shall call Can\_Write() with the hardware transmit handle corresponding to the provided TxPduId and a Can\_PduType

• swPduHandle is set to the CanTxPduId used in the corresponding [CanIf\\_-](#page-122-1)

• length is set to the value provided as PduInfoPtr->SduLength, possibly

Note: PduInfoPtr is a pointer to a [L-SDU](#page-13-2) user memory, *CAN Identifier*, [L-SDU](#page-13-2) han-

91 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-90-1"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

<span id="page-90-0"></span>**[SWS\_CANIF\_00939]**

c

PduId.

sion.c

active.c

c

structure where:

[TxConfirmation\(\)](#page-122-1) call

reduced according to [\[SWS\\_CANIF\\_00894\]](#page-92-4)

• id is set to the CAN ID associated with the TxPduId

dle and Data Length (see [\[1,](#page-16-2) Specification of CAN Driver]).

• sdu is set to the pointer provided as PduInfoPtr->SduDataPtr

*Description* Requests transmission of a PDU.

*Upstream requirements:* [SRS\\_Can\\_01162,](#page-26-3) [SRS\\_Can\\_02003](#page-26-5)

<span id="page-91-0"></span>**[SWS\_CANIF\_00243]**

[CanIfTxPduCanIdType](#page-194-1).c

<span id="page-91-2"></span>**[SWS\_CANIF\_00957]**

c

*Upstream requirements:* [SRS\\_Can\\_01141](#page-26-2)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

[TxConfirmation\(\)](#page-122-1) call

supported and always set to 0)

PduTriggerTransmit = TRUE.c

*Upstream requirements:* [SRS\\_Can\\_01162,](#page-26-3) [SRS\\_Can\\_02003](#page-26-5)

vice [CanIf\\_Transmit\(\)](#page-89-4) shall return E\_OK.c

responsible to repeat the transmit request.

<span id="page-91-1"></span>**[SWS\_CANIF\_00162]**

d[CanIf](#page-13-1) shall set the two most significant bits ('IDentifier Extension flag' (see [\[12,](#page-16-13) ISO 11898-1:2015]) and 'CAN FD flag') of the *CanId* (PduInfoPtr->id) before [CanIf](#page-13-1) passes the predefined *CanId* to [CanDrv](#page-13-4) at call of Can\_Write() (see [\[1,](#page-16-2) Specification of CAN Driver], definition of Can\_IdType [SWS\_Can\_00416]). The *CanId* format type of each [CAN L-PDU](#page-13-3) can be configured by [CanIfTxPduCanIdType](#page-194-1), refer to

d[CanIf\\_Transmit\(\)](#page-89-4) shall call CanXL\_Write() with the hardware transmit handle corresponding to the provided TxPduId and a CanXL\_PduType structure where:

• length is set to the value provided as PduInfoPtr->SduLength

• sdu is set to the pointer provided as PduInfoPtr->SduDataPtr

• swPduHandle is set to the CanTxPduId used in the corresponding [CanIf\\_-](#page-122-1)

• XLParams is set to a pointer to a CanXL\_Params structure containing the PriorityId, Vcid, SduType, AcceptanceField, and Sec (the Sec element is currently not

**[SWS\_CANIF\_00882]** d[CanIf\\_Transmit\(\)](#page-89-4) shall accept a NULL pointer as PduInfoPtr->SduDataPtr, if the PDU is configured for triggered transmission: CanIfTx-

dIf the call of Can\_Write()/CanXL\_Write() returns E\_OK the transmit request ser-

Note: If the call of Can\_Write()/CanXL\_Write() returns E\_NOT\_OK, then the transmit request service [CanIf\\_Transmit\(\)](#page-89-4) shall return E\_NOT\_OK. If the transmit request service [CanIf\\_Transmit\(\)](#page-89-4) returns E\_NOT\_OK, then the upper layer module is

92 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-92-0"></span>**[SWS\_CANIF\_00319]**

<span id="page-92-1"></span>**[SWS\_CANIF\_00320]**

<span id="page-92-2"></span>**[SWS\_CANIF\_00893]**

<span id="page-92-3"></span>**[SWS\_CANIF\_00940]**

via DET.

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

dIf parameter TxPduId of [CanIf\\_Transmit\(\)](#page-89-4) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_INVALID\\_TXPDUID](#page-80-10) to the Det\_ReportEr-

dIf parameter PduInfoPtr of [CanIf\\_Transmit\(\)](#page-89-4) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_POINTER](#page-80-9) to the Det\_ReportError

dWhen [CanIf\\_Transmit\(\)](#page-89-4) is called with PduInfoPtr->SduLength exceeding the

• SduLength > 2048 if the container CanIfTxPduCfg->CanIfTxPduXL-

[CanIf](#page-13-1) shall report runtime error code [CANIF\\_E\\_DATA\\_LENGTH\\_MISMATCH](#page-80-5) to the

dWhen [CanIf\\_Transmit\(\)](#page-89-4) is called with PduInfoPtr->SduLength less than 1 and the container CanIfTxPduCfg->CanIfTxPduXLParams is existing which indicates a CAN XL frame, and SDU Type is configured to a value different from 03h (tunneled CAN 2.0/FD frame), [CanIf](#page-13-1) shall report runtime error code [CANIF\\_E\\_DATA\\_-](#page-80-5) [LENGTH\\_MISMATCH](#page-80-5) to the Det\_ReportRuntimeError() service of the *DET*.c

Note: Besides static configured transmissions there are dynamic transmissions, too. Therefore, the valid data length is always passed by PduInfoPtr->SduLength. Furthermore, even the frame type might change via [CanIf\\_SetDynamicTxId\(\)](#page-100-3). [\[SWS\\_CANIF\\_00893\]](#page-92-2) ensures that not matching transmit requests can be detected

<span id="page-92-4"></span>**[SWS\_CANIF\_00894]** dWhen [CanIf\\_Transmit\(\)](#page-89-4) is called with PduInfoPtr-> SduLength exceeding the length of the global PDU (see [ECUC\_EcuC\_00078]) referenced by TxPduId and CanIfTxPduTruncation is enabled, [CanIf](#page-13-1) shall transmit

93 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

• SduLength > 8 if the Can\_IdType indicates a classic CAN frame

• SduLength > 64 if the Can\_IdType indicates a CAN FD frame

Params is existing which indicates a CAN XL frame

ror service of the DET, when [CanIf\\_Transmit\(\)](#page-89-4) is called.c

service of the DET module, when [CanIf\\_Transmit\(\)](#page-89-4) is called.c

*Upstream requirements:* [SRS\\_Can\\_01162,](#page-26-3) [SRS\\_Can\\_02003](#page-26-5)

maximum length of the PDU referenced by TxPduId:

Det\_ReportRuntimeError() service of the *DET*.c

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

data up to the length of the global PDU (see [ECUC\_EcuC\_00078]) and discard the

**[SWS\_CANIF\_00900]** dWhen [CanIf\\_Transmit\(\)](#page-89-4) is called with PduInfoPtr-> SduLength exceeding the length of the global PDU (see [ECUC\_EcuC\_00078]) referenced by TxPduId and CanIfTxPduTruncation is disabled, [CanIf](#page-13-1) shall report the runtime error [CANIF\\_E\\_TXPDU\\_LENGTH\\_EXCEEDED](#page-80-11) and return E\_NOT\_OK with-

Note: During the call of [CanIf\\_Transmit\(\)](#page-89-4) the buffer of PduInfoPtr is controlled by [CanIf](#page-13-1) and this buffer should not be accessed for read/write from another call con-

dWhen [CanIf\\_Transmit](#page-89-4) is called and the container [CanIfTxPduCfg](#page-192-1).[CanIfTxP](#page-199-0)[duXLParams](#page-199-0) is existing which indicates a CAN XL frame, the CanXL\_Params passed to CanXL\_Write shall be composed as described in [\[SWS\\_CANIF\\_00938\]](#page-76-2) of the CAN XL parameters configured in [CanIfTxPduXLParams](#page-199-0), and those passed as MetaData

As mentioned in [Section](#page-76-0) [7.27.1,](#page-76-0) each CAN XL Param is either configured or passed

dFor a tunneled CAN 2.0/FD frame (SDU Type 03h) the [CAN ID](#page-13-18) shall by transmitted in the Acceptance Field. The [CAN ID](#page-13-18) is either configured with the parameters

dWhen [CanIf\\_Transmit](#page-89-4) is called and CanXL\_Write is used for transmission the

94 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[CanIfTxPduCanId](#page-193-0) and [CanIfTxPduCanIdType](#page-194-1) or passed as MetaData.c

text. After return of this call the ownership changes to the upper layer.

rest.c

out further actions.c

<span id="page-93-0"></span>**[SWS\_CANIF\_00941]**

via MetaData.

<span id="page-93-1"></span>**[SWS\_CANIF\_00942]**

<span id="page-93-2"></span>**[SWS\_CANIF\_00943]**

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

via the [PduInfoPtr](#page-90-1)->MetaDataPtr.c

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

parameter PduInfo->sec shall be set to 0.c

<span id="page-94-0"></span>**8.3.7 CanIf\_ReadRxPduData**

*Service Name* CanIf\_ReadRxPduData

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* CanIf.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

d

c

path online.c

<span id="page-94-1"></span>**[SWS\_CANIF\_00325]**

<span id="page-94-2"></span>**[SWS\_CANIF\_00326]**

called.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

<span id="page-94-3"></span>**[SWS\_CANIF\_00194] Definition of API function CanIf\_ReadRxPduData**

*Parameters (in)* CanIfRxSduId Receive L-SDU handle specifying the corresponding CAN L-SDU

*Parameters (out)* CanIfRxInfoPtr Contains the length (SduLength) of the received PDU, a pointer

*Description* This service provides the Data Length and the received data of the requested CanIfRxSduId to

**[SWS\_CANIF\_00324]** dThe function [CanIf\\_ReadRxPduData\(\)](#page-94-4) shall not accept a request and return E\_NOT\_OK, if the corresponding controller mode refrenced by ControllerId is different to CAN\_CS\_STARTED and the channel mode is in the receive

dIf parameter CanIfRxSduId of [CanIf\\_ReadRxPduData\(\)](#page-94-4) has an invalid value, e.g. not configured to be stored within [CanIf](#page-13-1) via [CanIfRxPduReadData](#page-204-1), [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_INVALID\\_RXPDUID](#page-80-12) to the Det\_ReportError service of the DET, when [CanIf\\_ReadRxPduData\(\)](#page-94-4) is called.c

dIf parameter CanIfRxInfoPtr of [CanIf\\_ReadRxPduData\(\)](#page-94-4) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_POINTER](#page-80-9) to the Det\_- ReportError service of the DET module, when [CanIf\\_ReadRxPduData\(\)](#page-94-4) is

95 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Return value* Std\_ReturnType E\_OK: Request for L-SDU data has been accepted

related to this PDU.

ID and implicitly the CAN Driver instance as well as the

to a buffer (SduDataPtr) containing the PDU, and the MetaData

corresponding CAN controller device.

E\_NOT\_OK: No valid data has been received

*Upstream requirements:* [SRS\\_Can\\_01125,](#page-25-13) [SRS\\_Can\\_01129](#page-25-14)

*Syntax* Std\_ReturnType CanIf\_ReadRxPduData (

the calling upper layer.

<span id="page-94-4"></span>PduIdType CanIfRxSduId, PduInfoType\* CanIfRxInfoPtr

**[SWS\_CANIF\_00329]** d[CanIf\\_ReadRxPduData\(\)](#page-94-4) shall not be used for CanIfRxS-

Note: During the call of [CanIf\\_ReadRxPduData\(\)](#page-94-4) the buffer of CanIfRxInfoPtr is controlled by [CanIf](#page-13-1) and this buffer should not be accessed for read/write from another

**[SWS\_CANIF\_00330]** dConfiguration of [CanIf\\_ReadRxPduData\(\)](#page-94-4): This API can be enabled or disabled at pre-compile time configuration by the configuration parameter

duId, which are defined to receive multiple CAN-Ids (range reception).c

[CanIfPublicReadRxPduDataApi](#page-181-0).c

<span id="page-95-0"></span>**8.3.8 CanIf\_ReadTxNotifStatus**

d

c

*Upstream requirements:* [SRS\\_Can\\_01130](#page-25-15)

*Service Name* CanIf\_ReadTxNotifStatus

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

the corresponding requested [L-SDU](#page-13-2).

the notification status for the transmitted [L-SDU](#page-13-2).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-95-2"></span>)

call context. After return of this call the ownership changes to the upper layer.

<span id="page-95-1"></span>**[SWS\_CANIF\_00202] Definition of API function CanIf\_ReadTxNotifStatus**

*Parameters (in)* CanIfTxSduId L-SDU handle to be transmitted. This handle specifies the

*Return value* [CanIf\\_NotifStatusType](#page-84-2) Current confirmation status of the corresponding CAN Tx L-PDU. *Description* This service returns the confirmation status (confirmation occurred or not) of a specific static or dynamic CAN Tx L-PDU, requested by the CanIfTxSduId.

Note: This function notifies the upper layer about any transmit confirmation event to

<span id="page-95-3"></span>**[SWS\_CANIF\_00393]** dIf configuration parameters [CanIfPublicReadTxPduNoti](#page-182-0)[fyStatusApi](#page-182-0) and [CanIfTxPduReadNotifyStatus](#page-195-0) for the transmitted [L-SDU](#page-13-2) are set to TRUE, and if [CanIf\\_ReadTxNotifStatus\(\)](#page-95-2) is called, the [CanIf](#page-13-1) shall reset

96 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

corresponding CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller device.

*Syntax* [CanIf\\_NotifStatusType](#page-84-2) CanIf\_ReadTxNotifStatus ( PduIdType CanIfTxSduId

<span id="page-96-1"></span>**[SWS\_CANIF\_00331]**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

[CanIfPublicReadTxPduNotifyStatusApi](#page-182-0).c

*Upstream requirements:* [SRS\\_Can\\_01130,](#page-25-15) [SRS\\_Can\\_01131](#page-25-16)

*Syntax* [CanIf\\_NotifStatusType](#page-84-2) CanIf\_ReadRxNotifStatus ( PduIdType CanIfRxSduId

L-PDU, requested by the CanIfRxSduId.

<span id="page-96-0"></span>**8.3.9 CanIf\_ReadRxNotifStatus**

*Service Name* CanIf\_ReadRxNotifStatus

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

corresponding requested [L-SDU](#page-13-2).

tus for the received [L-SDU](#page-13-2).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-96-3"></span>)

d

c

dIf parameter CanIfTxSduId of [CanIf\\_ReadTxNotifStatus\(\)](#page-95-2) is out of range or if no status information was configured for this CAN Tx [L-SDU](#page-13-2), [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_INVALID\\_TXPDUID](#page-80-10) to the Det\_ReportError ser-

**[SWS\_CANIF\_00335]** dConfiguration of CanIf\_ReadTxNotifyStatus(): This API can be enabled or disabled at pre-compile time configuration globally by the parameter

<span id="page-96-2"></span>**[SWS\_CANIF\_00230] Definition of API function CanIf\_ReadRxNotifStatus**

*Parameters (in)* CanIfRxSduId Receive L-SDU handle specifying the corresponding CAN L-SDU

*Return value* [CanIf\\_NotifStatusType](#page-84-2) Current indication status of the corresponding CAN Rx L-PDU. *Description* This service returns the indication status (indication occurred or not) of a specific CAN Rx

Note: This function notifies the upper layer about any receive indication event to the

<span id="page-96-4"></span>**[SWS\_CANIF\_00394]** dIf configuration parameters [CanIfPublicReadRxPduNo](#page-181-1)[tifyStatusApi](#page-181-1) and [CanIfRxPduReadNotifyStatus](#page-205-0) are set to TRUE, and if [CanIf\\_ReadRxNotifStatus\(\)](#page-96-3) is called, then [CanIf](#page-13-1) shall reset the notification sta-

97 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

ID and implicitly the CAN Driver instance as well as the

corresponding CAN controller device.

vice of the DET when [CanIf\\_ReadTxNotifStatus\(\)](#page-95-2) is called.c

<span id="page-97-1"></span>**[SWS\_CANIF\_00336]**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

[CanIfPublicReadRxPduNotifyStatusApi](#page-181-1).c

*Syntax* Std\_ReturnType CanIf\_SetPduMode (

<span id="page-97-2"></span>uint8 ControllerId,

<span id="page-97-0"></span>**8.3.10 CanIf\_SetPduMode**

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanIf\_SetPduMode

)

dIf parameter CanIfRxSduId of [CanIf\\_ReadRxNotifStatus\(\)](#page-96-3) is out of range or if status for CanRxPduId was requested whereas [CanIfRxPduReadData](#page-204-1) is disabled or if no status information was configured for this CAN Rx [L-SDU](#page-13-2), [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_INVALID\\_RXPDUID](#page-80-12) to the Det\_ReportEr-

Note: The function [CanIf\\_ReadRxNotifStatus\(\)](#page-96-3) must not be used for CanI-

**[SWS\_CANIF\_00340]** dConfiguration of [CanIf\\_ReadRxNotifStatus\(\)](#page-96-3): This API can be enabled or disabled at pre-compile time configuration globally by the parameter

ror service of the DET, when [CanIf\\_ReadRxNotifStatus\(\)](#page-96-3) is called.c

fRxSduIds, which are defined to receive multiple CAN-Ids (range reception).

<span id="page-97-3"></span>**[SWS\_CANIF\_00008] Definition of API function CanIf\_SetPduMode** d

[CanIf\\_PduModeType](#page-83-8) PduModeRequest

ControllerId All PDUs of the own ECU connected to the corresponding CanIf

addressed.

PduModeRequest Requested PDU mode change

*Description* This service sets the requested mode at the L-PDUs of a predefined logical PDU channel.

Note: The channel parameter denoting the predefined logical PDU channel can be

98 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

derived from parameter ControllerId of function [CanIf\\_SetPduMode\(\)](#page-97-2).

*Return value* Std\_ReturnType E\_OK: Request for mode transition has been accepted.

ControllerId, which is assigned to a physical CAN controller are

E\_NOT\_OK: Request for mode transition has not been accepted.

<span id="page-98-1"></span>**[SWS\_CANIF\_00341]**

<span id="page-98-2"></span>**[SWS\_CANIF\_00860]**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

ror service of the DET module.c

service of the *DET* module.c

is not in state CAN\_CS\_STARTED.c

*Service Name* CanIf\_GetPduMode

)

*Reentrancy* Reentrant (Not for the same channel)

*Syntax* Std\_ReturnType CanIf\_GetPduMode (

<span id="page-98-3"></span>uint8 ControllerId,

<span id="page-98-0"></span>**8.3.11 CanIf\_GetPduMode**

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Available via* CanIf.h

c

*Sync/Async* Synchronous

dIf [CanIf\\_SetPduMode\(\)](#page-97-2) is called with invalid ControllerId, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_CONTROLLERID](#page-80-7) to the Det\_ReportEr-

dIf [CanIf\\_SetPduMode\(\)](#page-97-2) is called with invalid PduModeRequest, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_PDU\\_MODE](#page-80-13) to the Det\_ReportError

<span id="page-98-4"></span>**[SWS\_CANIF\_00874]** dThe service [CanIf\\_SetPduMode\(\)](#page-97-2) shall not accept any request and shall return E\_NOT\_OK, if the controller mode referenced by ControllerId

**[SWS\_CANIF\_00009] Definition of API function CanIf\_GetPduMode** d

[CanIf\\_PduModeType\\*](#page-83-8) PduModePtr

*Return value* Std\_ReturnType E\_OK: PDU mode request has been accepted

*Description* This service reports the current mode of a requested PDU channel.

*Parameters (in)* ControllerId All PDUs of the own ECU connected to the corresponding CanIf

*Parameters (out)* PduModePtr Pointer to a memory location, where the current mode of the

99 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

addressed.

logical PDU channel will be stored.

ControllerId, which is assigned to a physical CAN controller are

E\_NOT\_OK: PDU mode request has not been accepted

<span id="page-99-1"></span>**[SWS\_CANIF\_00346]**

<span id="page-99-2"></span>**[SWS\_CANIF\_00657]**

vice of the DET module.c

d

c

<span id="page-99-0"></span>**8.3.12 CanIf\_GetVersionInfo**

*Service Name* CanIf\_GetVersionInfo

*Service ID [hex]* 0x0b

*Return value* None

*Available via* CanIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void CanIf\_GetVersionInfo (

)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

ror service of the DET module.c

dIf [CanIf\\_GetPduMode\(\)](#page-98-3) is called with invalid ControllerId, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_CONTROLLERID](#page-80-7) to the Det\_ReportEr-

dIf [CanIf\\_GetPduMode\(\)](#page-98-3) is called with invalid PduModePtr, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_POINTER](#page-80-9) to the Det\_ReportError ser-

<span id="page-99-3"></span>**[SWS\_CANIF\_00158] Definition of API function CanIf\_GetVersionInfo**

<span id="page-99-4"></span>Std\_VersionInfoType\* VersionInfo

*Description* This service returns the version information of the called CAN Interface module.

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

100 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-24-10) [SRS\\_BSW\\_00411](#page-25-17)

<span id="page-100-0"></span>**8.3.13 CanIf\_SetDynamicTxId**

*Service Name* CanIf\_SetDynamicTxId

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

<span id="page-100-2"></span>**[SWS\_CANIF\_00944]**

<span id="page-100-1"></span>**[SWS\_CANIF\_00352]**

[\(\)](#page-100-3) is called.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void CanIf\_SetDynamicTxId (

preventing inconsistency need to be considered.

ule, when [CanIf\\_SetDynamicTxId\(\)](#page-100-3) is called.c

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

)

<span id="page-100-4"></span>**[SWS\_CANIF\_00189] Definition of API function CanIf\_SetDynamicTxId** d

*Description* This service reconfigures the corresponding CAN identifier of the requested CAN L-PDU.

Note: [CanIf\\_SetDynamicTxId\(\)](#page-100-3) may be interrupted by [CanIf\\_Transmit\(\)](#page-89-4) called by several modules in the communication stack. Therefore precautions for

dIf parameter CanIfTxSduId of [CanIf\\_SetDynamicTxId\(\)](#page-100-3) refers to a CanIfTx-PduCfg with CanIfTxPduXLParams, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_INVALID\\_TXPDUID](#page-80-10) to the Det\_ReportError service of the DET mod-

dIf parameter CanIfTxSduId of [CanIf\\_SetDynamicTxId\(\)](#page-100-3) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_INVALID\\_TXPDUID](#page-80-10) to the Det\_ReportError service of the DET module, when [CanIf\\_SetDynamicTxId](#page-100-3)

101 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIfTxSduId L-SDU handle to be transmitted. This handle specifies the

CanId Standard/Extended CAN ID of CAN L-SDU that shall be

corresponding CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller device.

transmitted as FD or conventional CAN frame.

<span id="page-100-3"></span>PduIdType CanIfTxSduId, Can\_IdType CanId

<span id="page-101-3"></span>**[SWS\_CANIF\_00353]**

figuration of Tx CanId.c

[PublicSetDynamicTxIdApi](#page-182-1).c

<span id="page-101-0"></span>**8.3.14 CanIf\_SetTrcvMode**

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

CAN Transceiver Driver module.c

*Parameters (in)*

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* CanIf\_SetTrcvMode

)

*Syntax* Std\_ReturnType CanIf\_SetTrcvMode (

<span id="page-101-1"></span>uint8 TransceiverId,

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

dIf parameter [CanId](#page-13-18) of [CanIf\\_SetDynamicTxId\(\)](#page-100-3) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_CANID](#page-80-14) to the Det\_ReportError service of the DET module, when [CanIf\\_SetDynamicTxId\(\)](#page-100-3) is called.c

**[SWS\_CANIF\_00355]** dIf [CanIf](#page-13-1) was not initialized before calling [CanIf\\_SetDynam](#page-100-3)[icTxId\(\)](#page-100-3), then the function [CanIf\\_SetDynamicTxId\(\)](#page-100-3) shall not execute a recon-

**[SWS\_CANIF\_00357]** dConfiguration of [CanIf\\_SetDynamicTxId\(\)](#page-100-3): This function shall be pre compile time configurable On/Off by the configuration parameter [CanIf-](#page-182-1)

<span id="page-101-2"></span>**[SWS\_CANIF\_00287] Definition of API function CanIf\_SetTrcvMode** d

CanTrcv\_TrcvModeType TransceiverMode

TransceiverMode Requested mode transition

*Return value* Std\_ReturnType E\_OK: Transceiver mode request has been accepted.

corresponding CAN Transceiver Driver service.

*Description* This service changes the operation mode of the tansceiver TransceiverId, via calling the

Note: For more details, please refer to the [\[2,](#page-16-3) Specification of CAN Transceiver Driver].

**[SWS\_CANIF\_00358]** dThe function [CanIf\\_SetTrcvMode\(\)](#page-101-1) shall call the function CanTrcv\_SetOpMode(Transceiver, OpMode) on the corresponding requested

102 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

TransceiverId Abstracted CanIf TransceiverId, which is assigned to a CAN

transceiver, which is requested for mode transition

E\_NOT\_OK: Transceiver mode request has not been accepted.

Note: The parameters of the service CanTrcv\_SetOpMode() are of type:

• Transceiver: uint8 (Transceiver to which function call has to be applied)

dIf parameter TransceiverId of [CanIf\\_SetTrcvMode\(\)](#page-101-1) has an invalid value, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_TRCV](#page-80-15) to the Det\_Re-

Note: The mode of a transceiver can only be changed to CANTRCV\_TRCVMODE\_- STANDBY, when the former mode of the transceiver has been CANTRCV\_TRCVMODE\_-

Note: The mode of a transceiver can only be changed to CANTRCV\_TRCVMODE\_- SLEEP, when the former mode of the transceiver has been CANTRCV\_TRCVMODE\_-

dIf parameter TransceiverMode of [CanIf\\_SetTrcvMode\(\)](#page-101-1) has an invalid value (not CANTRCV\_TRCVMODE\_STANDBY, CANTRCV\_TRCVMODE\_SLEEP or CANTRCV\_- TRCVMODE\_NORMAL), the CanIf shall report development error code [CANIF\\_E\\_-](#page-80-16) [PARAM\\_TRCVMODE](#page-80-16) to the Det\_ReportError service of the DET module, when

Note: The function [CanIf\\_SetTrcvMode\(\)](#page-101-1) should be applicable to all CAN transceivers with all values of TransceiverMode independent, if the transceiver hardware supports these modes or not. This is to ease up the view of the CanIf to the

**[SWS\_CANIF\_00362]** dConfiguration of [CanIf\\_SetTrcvMode\(\)](#page-101-1): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-228-1) and [CanIfTrcvDrvCfg](#page-227-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class the API shall

103 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

portError service of the DET, when [CanIf\\_SetTrcvMode\(\)](#page-101-1) is called.c

• OpMode: CanTrcv\_TrcvModeType(desired operation mode)

(see [\[2,](#page-16-3) Specification of CAN Transceiver Driver])

NORMAL (see [\[2\]](#page-16-3)). But this is not checked by the CanIf.

STANDBY (see [\[2\]](#page-16-3)). But this is not checked by the CanIf.

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

[CanIf\\_SetTrcvMode\(\)](#page-101-1) is called.c

assigned physical CAN channel.

return with E\_NOT\_OK.c

<span id="page-102-0"></span>**[SWS\_CANIF\_00538]**

<span id="page-102-1"></span>**[SWS\_CANIF\_00648]**

transceiver, which is requested for current operation mode.

E\_NOT\_OK: Transceiver mode request has not been accepted.

<span id="page-103-0"></span>**8.3.15 CanIf\_GetTrcvMode**

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Available via* CanIf.h

CAN Transceiver Driver module.c

<span id="page-103-1"></span>**[SWS\_CANIF\_00364]**

(see [\[2,](#page-16-3) Specification of CAN Transceiver Driver])

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanIf\_GetTrcvMode

)

*Syntax* Std\_ReturnType CanIf\_GetTrcvMode (

<span id="page-103-2"></span>uint8 TransceiverId,

**[SWS\_CANIF\_00288] Definition of API function CanIf\_GetTrcvMode** d

CanTrcv\_TrcvModeType\* TransceiverModePtr

*Parameters (in)* TransceiverId Abstracted CanIf TransceiverId, which is assigned to a CAN

*Parameters (out)* TransceiverModePtr Requested mode of requested network the Transceiver is

*Description* This function invokes CanTrcv\_GetOpMode and updates the parameter TransceiverModePtr

Note: For more details, please refer to the [\[2,](#page-16-3) Specification of CAN Transceiver Driver].

**[SWS\_CANIF\_00363]** dThe function [CanIf\\_GetTrcvMode\(\)](#page-103-2) shall call the function CanTrcv\_GetOpMode(Transceiver, OpMode) on the corresponding requested

*Return value* Std\_ReturnType E\_OK: Transceiver mode request has been accepted.

with the value OpMode provided by CanTrcv.

Note: The parameters of the function CanTrcv\_GetOpMode are of type:

• OpMode: CanTrcv\_TrcvModeType (desired operation mode)

• Transceiver: uint8 (Transceiver to which API call has to be applied)

dIf parameter TransceiverId of [CanIf\\_GetTrcvMode\(\)](#page-103-2) has an invalid value, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_TRCV](#page-80-15) to the Det\_ReportError service of the DET module, when [CanIf\\_GetTrcvMode\(\)](#page-103-2) is called.c

104 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

connected to.

<span id="page-104-1"></span>**[SWS\_CANIF\_00650]**

return with E\_NOT\_OK.c

*Service ID [hex]* 0x0f

*Parameters (inout)* None

*Available via* CanIf.h

quested [CanTrcv](#page-13-13).c

Specification of CAN Transceiver Driver].

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

[\(\)](#page-103-2) was called.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

<span id="page-104-0"></span>**8.3.16 CanIf\_GetTrcvWakeupReason**

*Service Name* CanIf\_GetTrcvWakeupReason

)

*Syntax* Std\_ReturnType CanIf\_GetTrcvWakeupReason ( uint8 TransceiverId,

dIf parameter TransceiverModePtr of [CanIf\\_GetTrcvMode\(\)](#page-103-2) has an invalid value, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_POINTER](#page-80-9) to the Det\_ReportError service of the DET module, when [CanIf\\_GetTrcvMode](#page-103-2)

**[SWS\_CANIF\_00367]** dConfiguration of [CanIf\\_GetTrcvMode\(\)](#page-103-2): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-228-1) and [CanIfTrcvDrvCfg](#page-227-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class the API shall

**[SWS\_CANIF\_00289] Definition of API function CanIf\_GetTrcvWakeupReason** d

<span id="page-104-2"></span>CanTrcv\_TrcvWakeupReasonType\* TrcvWuReasonPtr

*Parameters (in)* TransceiverId Abstracted CanIf TransceiverId, which is assigned to a CAN

*Parameters (out)* TrcvWuReasonPtr provided pointer to where the requested transceiver wake up

corresponding CAN Transceiver Driver service.

*Return value* Std\_ReturnType E\_OK: Transceiver wake up reason request has been accepted.

accepted. *Description* This service returns the reason for the wake up of the transceiver TransceiverId, via calling the

Note: The ability to detect and differentiate the possible wake up reasons depends strongly on the CAN transceiver hardware. For more details, please refer to the [\[2,](#page-16-3)

**[SWS\_CANIF\_00368]** dThe function [CanIf\\_GetTrcvWakeupReason\(\)](#page-104-2) shall call CanTrcv\_GetBusWuReason(Transceiver, Reason) on the corresponding re-

105 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

reason shall be returned

transceiver, which is requested for wake up reason.

E\_NOT\_OK: Transceiver wake up reason request has not been

Note: The parameters of the function CanTrcv\_GetBusWuReason() are of type:

• Transceiver: uint8 (Transceiver to which API call has to be applied)

dIf parameter TransceiverId of [CanIf\\_GetTrcvWakeupReason\(\)](#page-104-2) has an invalid value, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_TRCV](#page-80-15) to the Det\_ReportError service of the DET module, when [CanIf\\_GetTrcvWake-](#page-104-2)

dIf parameter TrcvWuReasonPtr of [CanIf\\_GetTrcvWakeupReason\(\)](#page-104-2) has an invalid value, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_POINTER](#page-80-9) to the Det\_ReportError service of the DET module, when [CanIf\\_GetTr-](#page-104-2)

Note: Please be aware, that if more than one network is available, each network may report a different wake-up reason. E.g. if an ECU uses CAN, a wake-up by CAN may occur and the incoming data may cause an internal wake-up for another CAN network.

The service [CanIf\\_GetTrcvWakeupReason\(\)](#page-104-2) has a "per network" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver controls the power supply and the other is just powered or unpowered. Then one may be able to return CANIF\_TRCV\_WU\_POWER\_ON, whereas the other may state e.g. CANIF\_TRCV\_WU\_RESET. It is up to the calling module to decide,

**[SWS\_CANIF\_00371]** dConfiguration of [CanIf\\_GetTrcvWakeupReason\(\)](#page-104-2): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-228-1) and [CanIfTrcvDrvCfg](#page-227-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB

106 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

• Reason: CanTrcv\_TrcvWakeupReasonType

(see [\[2,](#page-16-3) Specification of CAN Transceiver Driver])

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

how to handle the wake-up information.

class the API shall return with E\_NOT\_OK.c

[cvWakeupReason\(\)](#page-104-2) is called.c

<span id="page-105-0"></span>**[SWS\_CANIF\_00537]**

[upReason\(\)](#page-104-2) is called.c

<span id="page-105-1"></span>**[SWS\_CANIF\_00649]**

<span id="page-106-0"></span>**8.3.17 CanIf\_SetTrcvWakeupMode**

*Service Name* CanIf\_SetTrcvWakeupMode

)

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

sponding requested [CanTrcv](#page-13-13).c

CAN Transceiver Driver])

CANIF\_TRCV\_WU\_ENABLE:

(see [\[2,](#page-16-3) Specification of CAN Transceiver Driver])

cvWakeupMode() (depending on the implementation).

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_SetTrcvWakeupMode ( uint8 TransceiverId,

*Description* This function shall call CanTrcv\_SetTrcvWakeupMode.

**[SWS\_CANIF\_00290] Definition of API function CanIf\_SetTrcvWakeupMode** d

<span id="page-106-1"></span>CanTrcv\_TrcvWakeupModeType TrcvWakeupMode

transition.

*Return value* Std\_ReturnType E\_OK: Will be returned, if the wake up notifications state has been

Note: For more details, please refer to [\[2,](#page-16-3) Specification of CAN Transceiver Driver].

Info: The parameters of the function CanTrcv\_SetWakeupMode() are of type:

• Transceiver: uint8 (Transceiver to which API call has to be applied)

transceiver wake-up mode, which is requested in parameter TrcvWakeupMode.

Note: The following three paragraphs are already described in the Specification of CanTrcv (see [\[2\]](#page-16-3)). They describe the behavior of a [CanTrcv](#page-13-13) in the respective

If the [CanTrcv](#page-13-13) has a stored wake-up event pending for the addressed CanNetwork, the notification is executed within or immediately after the function CanTrcv\_SetTr-

107 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**[SWS\_CANIF\_00372]** dThe function [CanIf\\_SetTrcvWakeupMode\(\)](#page-106-1) shall call CanTrcv\_SetWakeupMode(Transceiver, TrcvWakeupMode) on the corre-

• TrcvWakeupMode: CanTrcv\_TrcvWakeupModeType (see [\[2,](#page-16-3) Specification of

TrcvWakeupMode Requested transceiver wake up notification mode

TransceiverId Abstracted CanIf TransceiverId, which is assigned to a CAN

changed to the requested mode.

The previous state has not been changed.

transceiver, which is requested for wake up notification mode

E\_NOT\_OK: Will be returned, if the wake up notifications state change has failed or the parameter is out of the allowed range.

CANIF\_TRCV\_WU\_DISABLE:

fication is enabled again.

CANIF\_TRCV\_WU\_CLEAR:

<span id="page-107-0"></span>**[SWS\_CANIF\_00535]**

[Mode\(\)](#page-106-1) is called.c

<span id="page-107-1"></span>**[SWS\_CANIF\_00536]**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

[SetTrcvWakeupMode\(\)](#page-106-1) is called.c

shall return with E\_NOT\_OK.c

[CanTrcv](#page-13-13).

No notifications for wake-up events for the addressed CanNetwork are passed through the [CanTrcv](#page-13-13). The transceiver device and the underlying communication driver has to buffer detected wake-up events and raise the event(s), when the wake-up noti-

If notification of wake-up events is disabled (see description of mode CANIF\_- TRCV\_WU\_DISABLE), detected wake-up events are buffered. Calling [CanIf\\_Set-](#page-106-1)[TrcvWakeupMode\(\)](#page-106-1) with parameter CANIF\_TRCV\_WU\_CLEAR clears these bufferd events. Clearing of wake-up events has to be used, when the wake-up notification is disabled to clear all stored wake-up events under control of the higher layers of the

dIf parameter TransceiverId of [CanIf\\_SetTrcvWakeupMode\(\)](#page-106-1) has an invalid value, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_TRCV](#page-80-15) to the Det\_ReportError service of the DET module, when [CanIf\\_SetTrcvWakeup-](#page-106-1)

dIf parameter TrcvWakeupMode of [CanIf\\_SetTrcvWakeupMode\(\)](#page-106-1) has an invalid value, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_TRCVWAKE-](#page-80-17)[UPMODE](#page-80-17) to the Det\_ReportError service of the DET module, when [CanIf\\_-](#page-106-1)

**[SWS\_CANIF\_00373]** dConfiguration of [CanIf\\_SetTrcvWakeupMode\(\)](#page-106-1): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-228-1) and [CanIfTrcvDrvCfg](#page-227-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class the API

108 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-108-0"></span>**8.3.18 CanIf\_CheckWakeup**

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

<span id="page-108-2"></span>**[SWS\_CANIF\_00398]**

Note: *Integration Code* calls this function

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

mode) or on task level (polling mode).

*Service Name* CanIf\_CheckValidation

)

*Syntax* Std\_ReturnType CanIf\_CheckValidation (

<span id="page-108-1"></span>**8.3.19 CanIf\_CheckValidation**

c

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service Name* CanIf\_CheckWakeup

)

*Syntax* Std\_ReturnType CanIf\_CheckWakeup (

signals a wakeup event.

**[SWS\_CANIF\_00219] Definition of API function CanIf\_CheckWakeup** d

<span id="page-108-3"></span>EcuM\_WakeupSourceType WakeupSource

*Parameters (in)* WakeupSource Source device, which initiated the wake up event: CAN controller

*Return value* Std\_ReturnType E\_OK: Will be returned, if the check wake up request has been accepted

*Description* This service checks, whether an underlying CAN driver or a CAN transceiver driver already

dIf parameter WakeupSource of [CanIf\\_CheckWakeup\(\)](#page-108-3) has an invalid value, CanIf shall report development error code [CANIF\\_E\\_PARAM\\_WAKEUPSOURCE](#page-80-18) to the Det\_ReportError service of the DET, when [CanIf\\_CheckWakeup\(\)](#page-108-3) is called.c

Note: The call context of [CanIf\\_CheckWakeup\(\)](#page-108-3) is either on interrupt level (interrupt

**[SWS\_CANIF\_00178] Definition of API function CanIf\_CheckValidation** d

EcuM\_WakeupSourceType WakeupSource

<span id="page-108-4"></span>5

109 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

or CAN transceiver

not been accepted

E\_NOT\_OK: Will be returned, if the check wake up request has

4

*Parameters (in)* WakeupSource Source device which initiated the wake-up event and which has to

*Return value* Std\_ReturnType E\_OK: Will be returned, if the check validation request has been accepted.

dIf parameter WakeupSource of [CanIf\\_CheckValidation\(\)](#page-108-4) has an invalid value, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_WAKEUPSOURCE](#page-80-18) to the Det\_ReportError service of the DET module, when [CanIf\\_CheckValida-](#page-108-4)

Note: The call context of [CanIf\\_CheckValidation\(\)](#page-108-4) is either on interrupt level

Caveat: The corresponding CAN controller and transceiver must be switched on via CanTrcv\_SetOpMode(Transceiver, CANTRCV\_TRCVMODE\_NORMAL) and Can\_SetControllerMode(Controller, CAN\_CS\_STARTED) and the corre-

**[SWS\_CANIF\_00408]** dConfiguration of [CanIf\\_CheckValidation\(\)](#page-108-4): If no validation is needed, this API can be omitted by disabling of [CanIfPublicWakeupCheck-](#page-184-0)

110 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Description* This service is performed to validate a previous wakeup event.

not been accepted.

be validated: CAN controller or CAN transceiver

E\_NOT\_OK: Will be returned, if the check validation request has

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

<span id="page-109-0"></span>**[SWS\_CANIF\_00404]**

[tion\(\)](#page-108-4) is called.c

[ValidSupport](#page-184-0).c

Note: *Integration Code* calls this function

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

(interrupt mode) or on task level (polling mode).

sponding mode indications must have been called.

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-110-0"></span>**8.3.20 CanIf\_GetTxConfirmationState**

*Service Name* CanIf\_GetTxConfirmationState

)

*Reentrancy* Reentrant (Not for the same controller)

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

[TxConfirmPollingSupport](#page-183-1).c

c

(polling mode).

*Sync/Async* Synchronous

**[SWS\_CANIF\_00734] Definition of API function CanIf\_GetTxConfirmationState** d

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Return value* [CanIf\\_NotifStatusType](#page-84-2) Combined TX confirmation status for all TX PDUs of the CAN controller *Description* This service reports, if any TX confirmation has been done for the whole CAN controller since

**[SWS\_CANIF\_00736]** dIf parameter ControllerId of [CanIf\\_GetTxConfirma](#page-110-1)[tionState\(\)](#page-110-1) has an invalid value, the CanIf shall report development error code [CANIF\\_E\\_PARAM\\_CONTROLLERID](#page-80-7) to the Det\_ReportError service of the DET

Note: The call context of [CanIf\\_GetTxConfirmationState\(\)](#page-110-1) is on task level

**[SWS\_CANIF\_00738]** dConfiguration of [CanIf\\_GetTxConfirmationState\(\)](#page-110-1): If BusOff Recovery of CanSm doesn't need the status of the Tx confirmations (see [\[SWS\\_CANIF\\_00740\]](#page-49-2)), this API can be omitted by disabling of [CanIfPublic-](#page-183-1)

111 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-110-1"></span>controller

*Syntax* [CanIf\\_NotifStatusType](#page-84-2) CanIf\_GetTxConfirmationState (

uint8 ControllerId

the last CAN controller start.

module, when [CanIf\\_GetTxConfirmationState\(\)](#page-110-1) is called.c

<span id="page-111-0"></span>**8.3.21 CanIf\_ClearTrcvWufFlag**

*Service Name* CanIf\_ClearTrcvWufFlag

*Service ID [hex]* 0x1e

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

c

[nEnable](#page-183-2).c

*Sync/Async* Asynchronous

<span id="page-111-1"></span>)

*Reentrancy* Reentrant for different CAN transceivers

CanTrcv\_ClearTrcvWufFlag() shall be called.c

[CanIf\\_ClearTrcvWufFlag\(\)](#page-111-1) is caled.c

*Syntax* Std\_ReturnType CanIf\_ClearTrcvWufFlag ( uint8 TransceiverId

*Return value* Std\_ReturnType E\_OK: Request has been accepted

**[SWS\_CANIF\_00760] Definition of API function CanIf\_ClearTrcvWufFlag** d

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to the designated

**[SWS\_CANIF\_00766]** dWithin [CanIf\\_ClearTrcvWufFlag\(\)](#page-111-1) the function

**[SWS\_CANIF\_00769]** dIf parameter TransceiverId of [CanIf\\_ClearTrcvWuf-](#page-111-1)[Flag\(\)](#page-111-1) has an invalid value, the CanIf shall report development error code [CANIF\\_-](#page-80-15) [E\\_PARAM\\_TRCV](#page-80-15) to the Det\_ReportError service of the DET module, when

<span id="page-111-2"></span>**[SWS\_CANIF\_00771]** dConfiguration of [CanIf\\_ClearTrcvWufFlag\(\)](#page-111-1): Whether the CanIf supports this function shall be pre compile time configurable On/Off by the configuration parameter [CanIfPublicPnSupport](#page-181-2) and [CanIfPublicTrcvP-](#page-183-2)

112 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Description* Requests the CanIf module to clear the WUF flag of the designated CAN transceiver.

CAN transceiver.

E\_NOT\_OK: Request has not been accepted

<span id="page-112-0"></span>**8.3.22 CanIf\_CheckTrcvWakeFlag**

*Service Name* CanIf\_CheckTrcvWakeFlag

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

c

[nEnable](#page-183-2).c

*Sync/Async* Asynchronous

<span id="page-112-1"></span>)

*Reentrancy* Reentrant for different CAN transceivers

CanTrcv\_CheckWakeFlag() shall be called.c

[CanIf\\_CheckTrcvWakeFlag\(\)](#page-112-1) is caled.c

*Syntax* Std\_ReturnType CanIf\_CheckTrcvWakeFlag ( uint8 TransceiverId

*Return value* Std\_ReturnType E\_OK: Request has been accepted

**[SWS\_CANIF\_00761] Definition of API function CanIf\_CheckTrcvWakeFlag** d

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to the designated

**[SWS\_CANIF\_00765]** dWithin [CanIf\\_CheckTrcvWakeFlag\(\)](#page-112-1) the function

**[SWS\_CANIF\_00770]** dIf parameter TransceiverId of [CanIf\\_CheckTrcvWake-](#page-112-1)[Flag\(\)](#page-112-1) has an invalid value, the CanIf shall report development error code [CANIF\\_-](#page-80-15) [E\\_PARAM\\_TRCV](#page-80-15) to the Det\_ReportError service of the DET module, when

<span id="page-112-2"></span>**[SWS\_CANIF\_00813]** dConfiguration of [CanIf\\_CheckTrcvWakeFlag\(\)](#page-112-1): Whether the CanIf supports this function shall be pre compile time configurable On/Off by the configuration parameter [CanIfPublicPnSupport](#page-181-2) and [CanIfPublicTrcvP-](#page-183-2)

113 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Description* Requests the CanIf module to check the Wake flag of the designated CAN transceiver.

CAN transceiver.

E\_NOT\_OK: Request has not been accepted

<span id="page-113-0"></span>**8.3.23 CanIf\_SetBaudrate**

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

*Parameters (in)*

c

[troller](#page-14-0).c

<span id="page-113-1"></span>**[SWS\_CANIF\_00869]**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

ror service of the DET module.c

*Sync/Async* Synchronous

*Service Name* CanIf\_SetBaudrate

)

*Syntax* Std\_ReturnType CanIf\_SetBaudrate (

<span id="page-113-2"></span>uint8 ControllerId, uint16 BaudRateConfigID

**[SWS\_CANIF\_00867] Definition of API function CanIf\_SetBaudrate** d

*Reentrancy* Reentrant for different ControllerIds. Non reentrant for the same ControllerId.

*Return value* Std\_ReturnType E\_OK: Service request accepted, setting of (new) baud rate started

*Description* This service shall set the baud rate configuration of the CAN controller. Depending on

necessary baud rate modifications the controller might have to reset.

**[SWS\_CANIF\_00868]** dThe service [CanIf\\_SetBaudrate\(\)](#page-113-2) shall call Can\_- SetBaudrate(Controller, BaudRateConfigID) for the requested [CAN Con-](#page-14-0)

dIf [CanIf\\_SetBaudrate\(\)](#page-113-2) is called with invalid ControllerId, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_CONTROLLERID](#page-80-7) to the Det\_ReportEr-

Note: The parameter BaudRateConfigID of [CanIf\\_SetBaudrate\(\)](#page-113-2) is not

**[SWS\_CANIF\_00871]** dIf [CanIf](#page-13-1) supports changing baud rate and thus [CanIf\\_Set-](#page-113-2)

114 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Note: The call context of [CanIf\\_SetBaudrate\(\)](#page-113-2) is on task level (polling mode).

checked by [CanIf](#page-13-1). This has to be done by responsible [CanDrv](#page-13-4).

[Baudrate\(\)](#page-113-2), shall be configurable via [CanIfSetBaudrateApi](#page-185-0).c

ControllerId Abstract CanIf ControllerId which is assigned to a CAN controller, whose baud rate shall be set.

E\_NOT\_OK: Service request not accepted

BaudRateConfigID references a baud rate configuration by ID (see CanController

BaudRateConfigID)

<span id="page-114-0"></span>**8.3.24 CanIf\_GetControllerRxErrorCounter**

*Service Name* CanIf\_GetControllerRxErrorCounter

*Reentrancy* Non Reentrant for the same ControllerId

)

*Service ID [hex]* 0x4d

*Parameters (inout)* None

*Available via* CanIf.h

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

[trollerRxErrorCounter\(\)](#page-114-3) is called.c

[ControllerRxErrorCounter\(\)](#page-114-3) is called.c

<span id="page-114-1"></span>**[SWS\_CANIF\_00907]**

<span id="page-114-2"></span>**[SWS\_CANIF\_00908]**

c

*Sync/Async* Synchronous

**Counter** d

**[SWS\_CANIF\_91003] Definition of API function CanIf\_GetControllerRxError**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-114-3"></span>controller.

of the CAN controller will be stored.

E\_NOT\_OK: Wrong ControllerId, or Rx error counter not available.

*Parameters (out)* RxErrorCounterPtr Pointer to a memory location, where the current Rx error counter

*Description* This service calls the corresponding CAN Driver service for obtaining the Rx error counter of

dIf parameter ControllerId of [CanIf\\_GetControllerRxErrorCounter\(\)](#page-114-3) has an invalid value, the [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_-](#page-80-7) [CONTROLLERID](#page-80-7) to the Det\_ReportError service of the DET, when [CanIf\\_Get-](#page-114-3)

dIf parameter RxErrorCounterPtr of [CanIf\\_GetControllerRxErrorCounter](#page-114-3) [\(\)](#page-114-3) is a null pointer, the [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_-](#page-80-9) [POINTER](#page-80-9) to the Det\_ReportError service of the DET, when [CanIf\\_GetCon-](#page-114-3)

115 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Syntax* Std\_ReturnType CanIf\_GetControllerRxErrorCounter ( uint8 ControllerId, uint8\* RxErrorCounterPtr

*Return value* Std\_ReturnType E\_OK: Rx error counter available.

the CAN controller.

<span id="page-115-0"></span>**8.3.25 CanIf\_GetControllerTxErrorCounter**

*Service Name* CanIf\_GetControllerTxErrorCounter

)

*Reentrancy* Non Reentrant for the same ControllerId

*Service ID [hex]* 0x4e

*Parameters (inout)* None

*Available via* CanIf.h

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

[trollerTxErrorCounter\(\)](#page-115-3) is called.c

[ControllerTxErrorCounter\(\)](#page-115-3) is called.c

<span id="page-115-1"></span>**[SWS\_CANIF\_00909]**

<span id="page-115-2"></span>**[SWS\_CANIF\_00910]**

c

*Sync/Async* Synchronous

**Counter** d

**[SWS\_CANIF\_91004] Definition of API function CanIf\_GetControllerTxError**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-115-3"></span>controller.

of the CAN controller will be stored.

E\_NOT\_OK: Wrong ControllerId, or Tx error counter not available.

*Parameters (out)* TxErrorCounterPtr Pointer to a memory location, where the current Tx error counter

*Description* This service calls the corresponding CAN Driver service for obtaining the Tx error counter of

dIf parameter ControllerId of [CanIf\\_GetControllerTxErrorCounter\(\)](#page-115-3) has an invalid value, the [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_-](#page-80-7) [CONTROLLERID](#page-80-7) to the Det\_ReportError service of the DET, when [CanIf\\_Get-](#page-115-3)

dIf parameter TxErrorCounterPtr of [CanIf\\_GetControllerTxErrorCounter](#page-115-3) [\(\)](#page-115-3) is a null pointer, the [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_-](#page-80-9) [POINTER](#page-80-9) to the Det\_ReportError service of the DET, when [CanIf\\_GetCon-](#page-115-3)

116 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Syntax* Std\_ReturnType CanIf\_GetControllerTxErrorCounter ( uint8 ControllerId, uint8\* TxErrorCounterPtr

*Return value* Std\_ReturnType E\_OK: Tx error counter available.

the CAN controller.

<span id="page-116-0"></span>**8.3.26 CanIf\_EnableBusMirroring**

*Service Name* CanIf\_EnableBusMirroring

<span id="page-116-3"></span>)

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

*Upstream requirements:* [SRS\\_Can\\_01172](#page-26-0)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

<span id="page-116-2"></span>**[SWS\_CANIF\_00911]**

<span id="page-116-1"></span>**[SWS\_CANIF\_00912]**

[Mirroring\(\)](#page-116-3) is called.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType CanIf\_EnableBusMirroring ( uint8 ControllerId, boolean MirroringActive

*Return value* Std\_ReturnType E\_OK: Mirroring mode was changed.

*Description* Enables or disables mirroring for a CAN controller.

[CanIf\\_EnableBusMirroring\(\)](#page-116-3) can be omitted.c

**[SWS\_CANIF\_91005] Definition of API function CanIf\_EnableBusMirroring** d

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

MirroringActive TRUE: Mirror\_ReportCanFrame will be called for each frame

(see CanIfBusMirroringSupport).

received or transmitted on the given controller. FALSE: Mirror\_ ReportCanFrame will not be called for the given controller.

E\_NOT\_OK: Wrong ControllerId, or mirroring globally disabled

controller.

dIf Bus Mirroring is not enabled (see [CanIfBusMirroringSupport](#page-177-0)), the API

dIf parameter ControllerId of [CanIf\\_EnableBusMirroring\(\)](#page-116-3) has an invalid value, the [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_CONTROL-](#page-80-7)[LERID](#page-80-7) to the Det\_ReportError service of the DET, when [CanIf\\_EnableBus-](#page-116-3)

117 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-117-0"></span>**8.3.27 CanIf\_GetCurrentTime**

*Status:* DRAFT

*Service ID [hex]* 0x51

*Parameters (inout)* None

*Available via* CanIf.h

development error [CANIF\\_E\\_UNINIT](#page-80-19)c

error [CANIF\\_E\\_PARAM\\_CONTROLLERID](#page-80-7).c

ment error [CANIF\\_E\\_PARAM\\_POINTER](#page-80-9).c

**[SWS\_CANIF\_00922]**

**[SWS\_CANIF\_00923]**

**[SWS\_CANIF\_00924]**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

*Upstream requirements:* [SRS\\_Can\\_01181](#page-26-10)

*Service Name* CanIf\_GetCurrentTime (draft)

)

*Syntax* Std\_ReturnType CanIf\_GetCurrentTime ( uint8 Controller,

*Parameters (out)* timeStampPtr current time stamp *Return value* Std\_ReturnType E\_OK: successful

> the HW registers. **Tags:** atp.Status=draft

<span id="page-117-1"></span>**[SWS\_CANIF\_91014] Definition of API function CanIf\_GetCurrentTime**

Can\_TimeStampType\* timeStampPtr

E\_NOT\_OK: failed

*Description* This service calls the corresponding CAN Driver service to retrieve the current time value out of

dIf development error detection is enabled: the function shall check that the service [CanIf\\_Init\(\)](#page-85-2) was previously called. If the check fails, the function shall raise the

dIf development error detection is enabled: the function shall check the parameter Controller for being valid. If the check fails, the function shall raise the development

dIf development error detection is enabled: the function shall check the parameter timeStampPtr for being valid. If the check fails, the function shall raise the develop-

118 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Parameters (in)* Controller Index of the addresses CAN controller.

dThe function shall be pre compile time configurable On/Off by the configuration pa-

<span id="page-118-1"></span>**[SWS\_CANIF\_91011] Definition of API function CanIf\_EnableEgressTimeStamp**

*Parameters (in)* TxPduId L-PDU handle of CAN L-PDU for which the time stamping shall be enabled.

*Description* This service calls the corresponding CAN Driver service to activate egress time stamping on a

dIf development error detection is enabled: the function shall check that the service [CanIf\\_Init\(\)](#page-85-2) was previously called. If the check fails, the function shall raise the

dIf development error detection is enabled: the function shall check the parameter TxPduId for being valid. If the check fails, the function shall raise the development

119 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**[SWS\_CANIF\_00925]**

rameter: [CanIfGlobalTimeSupport](#page-178-0)c

<span id="page-118-0"></span>**8.3.28 CanIf\_EnableEgressTimeStamp**

*Upstream requirements:* [SRS\\_Can\\_01181](#page-26-10)

*Service Name* CanIf\_EnableEgressTimeStamp (draft) *Syntax* void CanIf\_EnableEgressTimeStamp (

)

PduIdType TxPduId

dedicated message object. **Tags:** atp.Status=draft

*Status:* DRAFT

*Service ID [hex]* 0x52

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

development error [CANIF\\_E\\_UNINIT](#page-80-19)c

**[SWS\_CANIF\_00926]**

**[SWS\_CANIF\_00927]**

error [CANIF\\_E\\_PARAM\\_LPDU](#page-80-20).c

*Status:* DRAFT

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Status:* DRAFT

d

c

dThe function shall be pre compile time configurable On/Off by the configuration pa-

<span id="page-119-1"></span>**[SWS\_CANIF\_91012] Definition of API function CanIf\_GetEgressTimeStamp**

Can\_TimeStampType\* timeStampPtr

*Parameters (in)* TxPduId L-PDU handle of CAN L-PDU for which the time stamp shall be returned.

*Description* This service calls the corresponding CAN Driver service to read back the egress time stamp on

dIf development error detection is enabled: the function shall check that the service [CanIf\\_Init\(\)](#page-85-2) was previously called. If the check fails, the function shall raise the

dIf development error detection is enabled: the function shall check the parameter TxPduId for being valid. If the check fails, the function shall raise the development

120 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

E\_NOT\_OK: failed

a dedicated message object. It needs to be called within the TxConfirmation() function.

*Reentrancy* Non Reentrant for the same TxPduId, Reentrant for different TxPduId

**[SWS\_CANIF\_00928]**

rameter: [CanIfGlobalTimeSupport](#page-178-0)c

<span id="page-119-0"></span>**8.3.29 CanIf\_GetEgressTimeStamp**

*Upstream requirements:* [SRS\\_Can\\_01181](#page-26-10)

*Service Name* CanIf\_GetEgressTimeStamp (draft)

)

*Syntax* Std\_ReturnType CanIf\_GetEgressTimeStamp ( PduIdType TxPduId,

*Parameters (out)* timeStampPtr current time stamp *Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

*Status:* DRAFT

*Service ID [hex]* 0x53

*Parameters (inout)* None

*Available via* CanIf.h

development error [CANIF\\_E\\_UNINIT](#page-80-19)c

**[SWS\_CANIF\_00929]**

**[SWS\_CANIF\_00930]**

error [CANIF\\_E\\_PARAM\\_LPDU](#page-80-20).c

*Status:* DRAFT

*Status:* DRAFT

*Sync/Async* Synchronous

*Status:* DRAFT

d

c

dIf development error detection is enabled: the function shall check the parameter timeStampPtr for being valid. If the check fails, the function shall raise the develop-

dThe function shall be pre compile time configurable On/Off by the configuration pa-

<span id="page-120-1"></span>**[SWS\_CANIF\_91013] Definition of API function CanIf\_GetIngressTimeStamp**

**[SWS\_CANIF\_00931]**

**[SWS\_CANIF\_00932]**

*Status:* DRAFT

d

c

ment error [CANIF\\_E\\_PARAM\\_POINTER](#page-80-9).c

rameter: [CanIfGlobalTimeSupport](#page-178-0)c

<span id="page-120-0"></span>**8.3.30 CanIf\_GetIngressTimeStamp**

*Upstream requirements:* [SRS\\_Can\\_01181](#page-26-10)

*Service Name* CanIf\_GetIngressTimeStamp (draft)

)

*Syntax* Std\_ReturnType CanIf\_GetIngressTimeStamp ( PduIdType RxPduId,

*Parameters (out)* timeStampPtr current time stamp *Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

Can\_TimeStampType timeStampPtr

*Reentrancy* Non Reentrant for the same RxPduId, Reentrant for different RxPduIds

*Parameters (in)* RxPduId ID of the received I-PDU for which the time stamp shall be

returned.

*Description* This service calls the corresponding CAN Driver service to reads back the ingress time stamp

dIf development error detection is enabled: the function shall check that the service [CanIf\\_Init\(\)](#page-85-2) was previously called. If the check fails, the function shall raise the

121 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

E\_NOT\_OK: failed

on a dedicated message object. It needs to be called within the RxIndication() function.

*Status:* DRAFT

*Service ID [hex]* 0x54

*Parameters (inout)* None

*Available via* CanIf.h

development error [CANIF\\_E\\_UNINIT](#page-80-19)c

**[SWS\_CANIF\_00933]**

*Status:* DRAFT

*Sync/Async* Synchronous

*Status:* DRAFT

dIf development error detection is enabled: the function shall check the parameter RxPduId for being valid. If the check fails, the function shall raise the development

dIf development error detection is enabled: the function shall check the parameter timeStampPtr for being valid. If the check fails, the function shall raise the develop-

dThe function shall be pre compile time configurable On/Off by the configuration pa-

**[SWS\_CANIF\_00883] Definition of callback function CanIf\_TriggerTransmit** d

**[SWS\_CANIF\_00934]**

**[SWS\_CANIF\_00935]**

**[SWS\_CANIF\_00936]**

*Status:* DRAFT

*Status:* DRAFT

error [CANIF\\_E\\_PARAM\\_LPDU](#page-80-20).c

ment error [CANIF\\_E\\_PARAM\\_POINTER](#page-80-9).c

rameter: [CanIfGlobalTimeSupport](#page-178-0)c

This is a list of functions provided for other modules.

*Syntax* Std\_ReturnType CanIf\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

5

122 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

data in SduLength.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

<span id="page-121-0"></span>**8.4 Callback notifications**

<span id="page-121-1"></span>**8.4.1 CanIf\_TriggerTransmit**

*Service ID [hex]* 0x41

*Parameters (out)* None

*Sync/Async* Synchronous

*Service Name* CanIf\_TriggerTransmit

<span id="page-121-2"></span>)

*Status:* DRAFT

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

4

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

**[SWS\_CANIF\_00884]** d[CanIf](#page-13-1) shall only provide the API function [CanIf\\_Trigger-](#page-121-2)[Transmit\(\)](#page-121-2) if TriggerTransmit support is enabled ([CanIfTriggerTransmitSup-](#page-185-1)

dThe function [CanIf\\_TriggerTransmit\(\)](#page-121-2) shall call the LSduR\_CanIfTrigger-Transmit() function, passing the translated TxPduId and the pointer to the PduInfo structure (PduInfoPtr). Upon return, [CanIf\\_TriggerTransmit\(\)](#page-121-2) shall

<span id="page-122-2"></span>**[SWS\_CANIF\_00007] Definition of callback function CanIf\_TxConfirmation**

*Parameters (in)* CanTxPduId L-PDU handle of CAN L-PDU successfully transmitted. This ID

device.

5

123 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

specifies the corresponding CAN L-PDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller

return the return value of its LSduR\_CanIfTriggerTransmit().c

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

*Available via* CanIf.h

[port](#page-185-1) = TRUE).c

<span id="page-122-3"></span>**[SWS\_CANIF\_00885]**

*Upstream requirements:* [SRS\\_Can\\_02004](#page-26-4)

<span id="page-122-0"></span>**8.4.2 CanIf\_TxConfirmation**

*Upstream requirements:* [SRS\\_Can\\_01009](#page-25-18)

*Service Name* CanIf\_TxConfirmation

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void CanIf\_TxConfirmation (

)

<span id="page-122-1"></span>PduIdType CanTxPduId

c

d

4 *Description* This service confirms a previously successfully processed transmission of a CAN TxPDU.

Note: The service [CanIf\\_TxConfirmation\(\)](#page-122-1) is implemented in [CanIf](#page-13-1) and called

Note: Due to the fact [CanDrv](#page-13-4) does not support the HandleId concept as described in [\[16,](#page-16-17) Specification of ECU Configuration]: Within the service [CanIf\\_TxConfirma](#page-122-1)[tion\(\)](#page-122-1), [CanDrv](#page-13-4) uses PduInfo->swPduHandle as CanTxPduId, which was preserved from Can\_Write(Hth, \*PduInfo) or CanXL\_Write(Hth, \*PduInfo).

<span id="page-123-1"></span>**[SWS\_CANIF\_00391]** dIf configuration parameters [CanIfPublicReadTxPduNoti](#page-182-0)[fyStatusApi](#page-182-0) and [CanIfTxPduReadNotifyStatus](#page-195-0) for the [Transmitted L-PDU](#page-14-5) are set to TRUE, and if [CanIf\\_TxConfirmation\(\)](#page-122-1) is called, CanIf shall set the

dIf parameter CanTxPduId of [CanIf\\_TxConfirmation\(\)](#page-122-1) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_LPDU](#page-80-20) to the Det\_- ReportError service of the DET module, when [CanIf\\_TxConfirmation\(\)](#page-122-1) is

<span id="page-123-2"></span>**[SWS\_CANIF\_00412]** dIf [CanIf](#page-13-1) was not initialized before calling [CanIf\\_TxConfir](#page-122-1)[mation\(\)](#page-122-1), [CanIf](#page-13-1) shall not call the service LSduR\_CanIfTxConfirmation() and shall not set the Tx confirmation status, when [CanIf\\_TxConfirmation\(\)](#page-122-1) is called.c

Note: The call context of [CanIf\\_TxConfirmation\(\)](#page-122-1) is either on interrupt level (in-

124 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

notification status for the [Transmitted L-PDU](#page-14-5).c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

terrupt mode) or on task level (polling mode).

by the [CanDrv](#page-13-4) after the [CAN L-PDU](#page-13-3) has been transmitted on the CAN network.

*Available via* CanIf.h

<span id="page-123-0"></span>**[SWS\_CANIF\_00410]**

called.c

c

<span id="page-124-0"></span>**8.4.3 CanIf\_RxIndication**

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* CanIf\_RxIndication

*Syntax* void CanIf\_RxIndication (

)

[CanDrv](#page-13-4) after a [CAN L-PDU](#page-13-3) has been received.

cation status for the [Received L-PDU](#page-14-1).c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

<span id="page-124-2"></span>**[SWS\_CANIF\_00416]**

<span id="page-124-3"></span>**[SWS\_CANIF\_00417]**

<span id="page-124-4"></span>**[SWS\_CANIF\_00006] Definition of callback function CanIf\_RxIndication** d

*Parameters (in)* Mailbox Identifies the HRH and its corresponding CAN Controller PduInfoPtr Pointer to the received L-PDU

*Description* This service indicates a successful reception of a received CAN Rx L-PDU to the CanIf after

Note: The service [CanIf\\_RxIndication\(\)](#page-124-1) is implemented in [CanIf](#page-13-1) and called by

**[SWS\_CANIF\_00415]** dWithin the service [CanIf\\_RxIndication\(\)](#page-124-1) the [CanIf](#page-13-1)

<span id="page-124-5"></span>**[SWS\_CANIF\_00392]** dIf configuration parameters [CanIfPublicReadRxPduNoti](#page-181-1)[fyStatusApi](#page-181-1) and [CanIfRxPduReadNotifyStatus](#page-205-0) for the [Received L-PDU](#page-14-1) are set to TRUE, and if [CanIf\\_RxIndication\(\)](#page-124-1) is called, the [CanIf](#page-13-1) shall set the notifi-

dIf parameter Mailbox->Hoh of [CanIf\\_RxIndication\(\)](#page-124-1) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_HOH](#page-80-21) to the Det\_ReportError service of the DET module, when [CanIf\\_RxIndication\(\)](#page-124-1) is called.c

dIf parameter Mailbox->CanId of [CanIf\\_RxIndication\(\)](#page-124-1) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_CANID](#page-80-14) to the Det\_ReportError service of the DET module, when [CanIf\\_RxIndication\(\)](#page-124-1) is called.c

125 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-124-1"></span>const Can\_HwType\* Mailbox, const PduInfoType\* PduInfoPtr

passing all filters and validation checks.

routes this indication to the configured upper layer target service(s).c

Note: If [CanIf\\_RxIndication\(\)](#page-124-1) is called with invalid PduInfoPtr-> SduLength, runtime error [CANIF\\_E\\_INVALID\\_DATA\\_LENGTH](#page-80-6) is reported

dIf parameter PduInfoPtr or Mailbox of [CanIf\\_RxIndication\(\)](#page-124-1) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_POINTER](#page-80-9) to the Det\_ReportError service of the DET module, when [CanIf\\_RxIndication\(\)](#page-124-1) is

**[SWS\_CANIF\_00421]** dIf [CanIf](#page-13-1) was not initialized before calling [CanIf\\_RxIndica](#page-124-1)[tion\(\)](#page-124-1), [CanIf](#page-13-1) shall not execute *Rx indication handling*, when [CanIf\\_RxIndica-](#page-124-1)

Note: The call context of [CanIf\\_RxIndication\(\)](#page-124-1) is either on interrupt level (inter-

<span id="page-125-3"></span>**[SWS\_CANIF\_91015] Definition of API function CanIf\_XLRxIndication** d

*Parameters (in)* Mailbox Identifies the HRH and its corresponding CAN Controller PduInfoPtr Pointer to the received L-PDU

*Description* This service indicates a successful reception of a received CAN XL Rx L-PDU to the CanIf after

Note: The service [CanIf\\_XLRxIndication\(\)](#page-125-1) is implemented in [CanIf](#page-13-1) and called by CAN XL Driver after a CAN XL L-PDU has been received. Depending on received SDU Type this might indicate a content based CAN XL frame (SDU Type 01h)

126 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

passing all filters and validation checks. It provides the CAN XL specific parameters besides

<span id="page-125-1"></span>const CanXL\_HwType\* Mailbox, const PduInfoType\* PduInfoPtr

the hardware and actual L-PDU information.

(see [\[SWS\\_CANIF\\_00168\]](#page-68-3)).

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

rupt mode) or on task level (polling mode).

<span id="page-125-0"></span>**8.4.4 CanIf\_XLRxIndication**

*Service ID [hex]* 0x55

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* CanIf\_XLRxIndication

*Syntax* void CanIf\_XLRxIndication (

)

<span id="page-125-2"></span>**[SWS\_CANIF\_00419]**

[tion\(\)](#page-124-1), is called.c

called.c

or a tunneled CAN 2.0/FD frame (SDU Type 03h) or any arbitratry SDU Type handled by a CDD. An exception to this are mapped tunneled 802.3 Ethernet frames (SDU Type 05h) which are already handled by CAN XL Driver itself and therefore not passed through to [CanIf](#page-13-1). Please note that unmapped tunneled 802.3 Ethernet frames (SDU

Note: The call context of [CanIf\\_XLRxIndication\(\)](#page-125-1) is either on interrupt level (in-

dWithin the service [CanIf\\_XLRxIndication\(\)](#page-125-1) the [CanIf](#page-13-1) routes this indication to

dIn case received SDU Type equals a content based CAN XL frame (SDU Type 01h) the matching CanIfRxPduCfg shall be searched. In case it is found, it shall be pro-

dIn case received SDU Type equals a tunneled CAN 2.0/FD frame (Sdu Type 03h), CAN ID, DLC and payload shall be extracted and then handled as defined in [CanIf\\_-](#page-124-1) [RxIndication\(\)](#page-124-1) after matching the the Priority ID and the VCID as described

dIn case received SDU Type does neither equals a content based CAN XL frame (SDU Type 01h) or a tunneled CAN 2.0/FD frame (Sdu Type 03h), it shall not be further

dIf parameter Mailbox->Hoh of [CanIf\\_XLRxIndication\(\)](#page-125-1) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_HOH](#page-80-21) to the Det\_- ReportError service of the DET module, when [CanIf\\_XLRxIndication\(\)](#page-125-1) is

127 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Type 04h) are not handled by CAN XL Driver.

terrupt mode) or on task level (polling mode).

the configured upper layer target service(s).c

cessed as configured, otherwise it shall be dropped.c

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

<span id="page-126-0"></span>**[SWS\_CANIF\_00945]**

<span id="page-126-1"></span>**[SWS\_CANIF\_00946]**

<span id="page-126-2"></span>**[SWS\_CANIF\_00947]**

in [\[SWS\\_CANIF\\_00952\]](#page-65-1).c

processed within [CanIf](#page-13-1).c

<span id="page-126-4"></span>**[SWS\_CANIF\_00949]**

called.c

<span id="page-126-3"></span>**[SWS\_CANIF\_00948]**

<span id="page-127-2"></span>**[SWS\_CANIF\_00950]**

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

when [CanIf\\_RxIndication\(\)](#page-124-1) is called.c

<span id="page-127-0"></span>**8.4.5 CanIf\_ControllerBusOff**

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

<span id="page-127-1"></span>**[SWS\_CANIF\_00429]**

[\(\)](#page-127-3) is called.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-24-9)

[trollerBusOff\(\)](#page-127-3), is called.c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* CanIf\_ControllerBusOff

*Syntax* void CanIf\_ControllerBusOff (

)

<span id="page-127-3"></span>uint8 ControllerId

with the abstract CanIf ControllerId.

dIf parameter PduInfoPtr, Mailbox or Mailbox->XLParams of [CanIf\\_XL-](#page-125-1)[RxIndication\(\)](#page-125-1) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_POINTER](#page-80-9) to the Det\_ReportError service of the DET module,

<span id="page-127-4"></span>**[SWS\_CANIF\_00218] Definition of callback function CanIf\_ControllerBusOff** d

*Parameters (in)* ControllerId Abstract CanIf ControllerId which is assigned to a CAN controller,

*Description* This service indicates a Controller BusOff event referring to the corresponding CAN Controller

Note: The callback service [CanIf\\_ControllerBusOff\(\)](#page-127-3) is called by [CanDrv](#page-13-4) and implemented in [CanIf](#page-13-1). It is called in case of a mode change notification of the [CanDrv](#page-13-4).

dIf parameter ControllerId of [CanIf\\_ControllerBusOff\(\)](#page-127-3) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_CONTROLLERID](#page-80-7) to the Det\_ReportError service of the DET module, when [CanIf\\_ControllerBusOff](#page-127-3)

**[SWS\_CANIF\_00431]** dIf [CanIf](#page-13-1) was not initialized before calling [CanIf\\_Con](#page-127-3)[trollerBusOff\(\)](#page-127-3), [CanIf](#page-13-1) shall not execute *BusOff notification*, when [CanIf\\_Con-](#page-127-3)

128 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

where a BusOff occured.

Note: The call context of [CanIf\\_ControllerBusOff\(\)](#page-127-3) is either on interrupt level

**[SWS\_CANIF\_00433]** dConfiguration of [CanIf\\_ControllerBusOff\(\)](#page-127-3): ID of the [CAN Controller](#page-14-0) is published inside the configuration description of the [CanIf](#page-13-1) (see

Note: This service always has to be available, so there does not exist an appropriate

<span id="page-128-3"></span>**[SWS\_CANIF\_00815] Definition of callback function CanIf\_ConfirmPnAvailability**

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

*Description* This service indicates that the transceiver is running in PN communication mode referring to the corresponding CAN transceiver with the abstract CanIf TransceiverId.

<span id="page-128-2"></span>**[SWS\_CANIF\_00753]** dIf [CanIf\\_ConfirmPnAvailability\(\)](#page-128-1) is called, [CanIf](#page-13-1)

Note: [CanIf](#page-13-1) passes the delivered parameter TransceiverId to the upper layer mod-

**[SWS\_CANIF\_00816]** dIf parameter TransceiverId of [CanIf\\_ConfirmPnAvail](#page-128-1)[ability\(\)](#page-128-1) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_TRCV](#page-80-15) to the Det\_ReportError service of the DET module, when

129 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

transceiver, which was checked for PN availability.

(interrupt mode) or on task level (polling mode).

[CanIfCtrlCfg](#page-223-2)).c

d

c

ule.

configuration parameter.

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-128-0"></span>**8.4.6 CanIf\_ConfirmPnAvailability**

*Service Name* CanIf\_ConfirmPnAvailability

)

calls [<User\\_ConfirmPnAvailability>\(\)](#page-142-3).c

[CanIf\\_ConfirmPnAvailability\(\)](#page-128-1) is called.c

*Syntax* void CanIf\_ConfirmPnAvailability (

<span id="page-128-1"></span>uint8 TransceiverId

**[SWS\_CANIF\_00817]** dIf [CanIf](#page-13-1) was not initialized before calling [CanIf\\_ConfirmP](#page-128-1)[nAvailability\(\)](#page-128-1), [CanIf](#page-13-1) shall not execute notification, when [CanIf\\_ConfirmP-](#page-128-1)

Note: The call context of [CanIf\\_ConfirmPnAvailability\(\)](#page-128-1) is either on interrupt

<span id="page-129-4"></span>**[SWS\_CANIF\_00754]** dConfiguration of [CanIf\\_ConfirmPnAvailability\(\)](#page-128-1): This function shall be pre compile time configurable ON/OFF by the configuration parameter

<span id="page-129-3"></span>**[SWS\_CANIF\_91016] Definition of callback function CanIf\_ConfirmCtrlPnAvail-**

*Parameters (in)* ControllerId Abstract CanIf ControllerId, which is assigned to a CAN

*Description* This service indicates that the controller is running in PN communication mode referring to the corresponding CAN controller with the abstract CanIf ControllerId.

<span id="page-129-2"></span>**[SWS\_CANIF\_00963]** dIf [CanIf\\_ConfirmCtrlPnAvailability\(\)](#page-129-1) is called,

Note: [CanIf](#page-13-1) passes the delivered parameter ControllerId to the upper layer mod-

130 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-129-1"></span>Controller, which was checked for PN availability.

[nAvailability\(\)](#page-128-1) is called.c

level (interrupt mode) or on task level (polling mode).

<span id="page-129-0"></span>**8.4.7 CanIf\_ConfirmCtrlPnAvailability**

*Service Name* CanIf\_ConfirmCtrlPnAvailability (draft)

)

*Syntax* void CanIf\_ConfirmCtrlPnAvailability ( uint8 ControllerId

**Tags:** atp.Status=draft

[CanIf](#page-13-1) calls [<User\\_ConfirmCtrlPnAvailability>\(\)](#page-143-1).c

**ability**

d

c

ule.

*Status:* DRAFT

*Service ID [hex]* 0x56

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

[CanIfPublicPnSupport](#page-181-2) and [CanIfPublicTrcvPnEnable](#page-183-2).c

<span id="page-130-3"></span>**[SWS\_CANIF\_00964]** dIf parameter ControllerId of [CanIf\\_ConfirmCtrlP](#page-129-1)[nAvailability\(\)](#page-129-1) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_CONTROLLERID](#page-80-7) to the Det\_ReportError service of the DET

<span id="page-130-4"></span>**[SWS\_CANIF\_00965]** dIf [CanIf](#page-13-1) was not initialized before calling [CanIf\\_Confirm-](#page-129-1)[CtrlPnAvailability\(\)](#page-129-1), [CanIf](#page-13-1) shall not execute notification, when [CanIf\\_Con-](#page-129-1)

<span id="page-130-5"></span>**[SWS\_CANIF\_00966]** dConfiguration of [CanIf\\_ConfirmCtrlPnAvailability\(\)](#page-129-1) [:](#page-129-1) This function shall be pre compile time configurable ON/OFF by the configuration

<span id="page-130-6"></span>**[SWS\_CANIF\_00762] Definition of callback function CanIf\_ClearTrcvWufFlagIn-**

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

*Description* This service indicates that the transceiver has cleared the WufFlag referring to the

corresponding CAN transceiver with the abstract CanIf TransceiverId.

<span id="page-130-2"></span>**[SWS\_CANIF\_00757]** dIf [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-130-1) is called,

Note: [CanIf](#page-13-1) passes the delivered parameter TransceiverId to the upper layer mod-

**[SWS\_CANIF\_00805]** dIf parameter TransceiverId of [CanIf\\_ClearTrcvWuf-](#page-130-1)[FlagIndication\(\)](#page-130-1) has an invalid value, [CanIf](#page-13-1) shall report development error code

131 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-130-1"></span>transceiver, for which this function was called.

parameter [CanIfPublicPnSupport](#page-181-2) and [CanIfPublicCtrlPnEnable](#page-179-0).c

module, when [CanIf\\_ConfirmCtrlPnAvailability\(\)](#page-129-1) is called.c

[firmCtrlPnAvailability\(\)](#page-129-1) is called.c

<span id="page-130-0"></span>**8.4.8 CanIf\_ClearTrcvWufFlagIndication**

*Service Name* CanIf\_ClearTrcvWufFlagIndication

)

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void CanIf\_ClearTrcvWufFlagIndication ( uint8 TransceiverId

[CanIf](#page-13-1) calls [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-144-1).c

**dication** d

c

ule.

[CANIF\\_E\\_PARAM\\_TRCV](#page-80-15) to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00806]** dIf [CanIf](#page-13-1) was not initialized before calling [CanIf\\_ClearTr](#page-130-1)[cvWufFlagIndication\(\)](#page-130-1), [CanIf](#page-13-1) shall not execute notification, when [CanIf\\_-](#page-130-1)

Note: The call context of [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-130-1) is either on

<span id="page-131-3"></span>**[SWS\_CANIF\_00808]** dConfiguration of [CanIf\\_ClearTrcvWufFlagIndication](#page-130-1) [\(\)](#page-130-1): This function shall be pre compile time configurable ON/OFF by the configuration

<span id="page-131-4"></span>**[SWS\_CANIF\_00763] Definition of callback function CanIf\_CheckTrcvWakeFlag**

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

cope with the asynchronous transceiver communication.

*Description* This service indicates that the check of the transceiver's wake-up flag has been finished by the

<span id="page-131-2"></span>**[SWS\_CANIF\_00759]** dIf [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-131-1) is called,

Note: [CanIf](#page-13-1) passes the delivered parameter TransceiverId to the upper layer mod-

132 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[CanIf](#page-13-1) calls [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-146-1).c

<span id="page-131-1"></span>transceiver, for which this function was called.

corresponding CAN transceiver with the abstract CanIf TransceiverId. This indication is used to

parameter [CanIfPublicPnSupport](#page-181-2) and [CanIfPublicTrcvPnEnable](#page-183-2).c

[CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-130-1) is called.c

interrupt level (interrupt mode) or on task level (polling mode).

[ClearTrcvWufFlagIndication\(\)](#page-130-1) is called.c

<span id="page-131-0"></span>**8.4.9 CanIf\_CheckTrcvWakeFlagIndication**

*Service Name* CanIf\_CheckTrcvWakeFlagIndication

)

*Syntax* void CanIf\_CheckTrcvWakeFlagIndication ( uint8 TransceiverId

**Indication** d

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

c

ule.

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_CANIF\_00809]** dIf parameter TransceiverId of [CanIf\\_CheckTrcvWake-](#page-131-1)[FlagIndication\(\)](#page-131-1) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_TRCV](#page-80-15) to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00810]** dIf the CanIf was not initialized before calling [CanIf\\_Check-](#page-131-1)[TrcvWakeFlagIndication\(\)](#page-131-1), [CanIf](#page-13-1) shall not execute notification, when [CanIf\\_-](#page-131-1)

Note: The call context of [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-131-1) is either on

<span id="page-132-2"></span>**[SWS\_CANIF\_00812]** dConfiguration of [CanIf\\_CheckTrcvWakeFlagIndication](#page-131-1) [\(\)](#page-131-1): This function shall be pre compile time configurable ON/OFF by the configuration

<span id="page-132-3"></span>**[SWS\_CANIF\_00699] Definition of callback function CanIf\_ControllerModeIndi-**

ControllerId Abstract CanIf ControllerId which is assigned to a CAN controller, which state has been transitioned.

ControllerMode Mode to which the CAN controller transitioned

*Description* This service indicates a controller state transition referring to the corresponding CAN controller

Note: The callback service [CanIf\\_ControllerModeIndication\(\)](#page-132-1) is called by [CanDrv](#page-13-4) and implemented in [CanIf](#page-13-1). It is called in case of a state transition notification

133 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Can\_ControllerStateType ControllerMode

parameter [CanIfPublicPnSupport](#page-181-2) and [CanIfPublicTrcvPnEnable](#page-183-2).c

[CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-131-1) is called.c

interrupt level (interrupt mode) or on task level (polling mode).

[CheckTrcvWakeFlagIndication\(\)](#page-131-1) is called.c

<span id="page-132-0"></span>**8.4.10 CanIf\_ControllerModeIndication**

*Service Name* CanIf\_ControllerModeIndication

)

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void CanIf\_ControllerModeIndication (

<span id="page-132-1"></span>uint8 ControllerId,

with the abstract CanIf ControllerId.

**cation** d

*Parameters (in)*

of the [CanDrv](#page-13-4).

c

**[SWS\_CANIF\_00700]** dIf parameter ControllerId of [CanIf\\_ControllerMod](#page-132-1)[eIndication\(\)](#page-132-1) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_CONTROLLERID](#page-80-7) to the Det\_ReportError service of the DET

**[SWS\_CANIF\_00702]** dIf [CanIf](#page-13-1) was not initialized before calling [CanIf\\_Con](#page-132-1)[trollerModeIndication\(\)](#page-132-1), [CanIf](#page-13-1) shall not execute state transition notification,

Note: The call context of [CanIf\\_ControllerModeIndication\(\)](#page-132-1) is either on inter-

<span id="page-133-2"></span>**[SWS\_CANIF\_00764] Definition of callback function CanIf\_TrcvModeIndication** d

TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

TransceiverMode Mode to which the CAN transceiver transitioned

transceiver, which state has been transitioned.

CanTrcv\_TrcvModeType TransceiverMode

*Description* This service indicates a transceiver state transition referring to the corresponding CAN transceiver with the abstract CanIf TransceiverId.

Note: The callback service [CanIf\\_TrcvModeIndication\(\)](#page-133-1) is called by [CanDrv](#page-13-4) and implemented in [CanIf](#page-13-1). It is called in case of a state transition notification of the

**[SWS\_CANIF\_00706]** dIf parameter TransceiverId of [CanIf\\_TrcvModeIndica](#page-133-1)[tion\(\)](#page-133-1) has an invalid value, [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_-](#page-80-15) [PARAM\\_TRCV](#page-80-15) to the Det\_ReportError service of the DET module, when [CanIf\\_-](#page-133-1)

134 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

module, when [CanIf\\_ControllerModeIndication\(\)](#page-132-1) is called.c

when [CanIf\\_ControllerModeIndication\(\)](#page-132-1) is called.c

rupt level (interrupt mode) or on task level (polling mode).

<span id="page-133-0"></span>**8.4.11 CanIf\_TrcvModeIndication**

*Service Name* CanIf\_TrcvModeIndication

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

[TrcvModeIndication\(\)](#page-133-1) is called.c

*Parameters (in)*

c

[CanDrv](#page-13-4).

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* void CanIf\_TrcvModeIndication (

<span id="page-133-1"></span>uint8 TransceiverId,

**[SWS\_CANIF\_00708]** dIf [CanIf](#page-13-1) was not initialized before calling [CanIf\\_TrcvMod](#page-133-1)[eIndication\(\)](#page-133-1), [CanIf](#page-13-1) shall not execute state transition notification, when [CanIf\\_-](#page-133-1)

Note: The call context of [CanIf\\_TrcvModeIndication\(\)](#page-133-1) is either on interrupt level

**[SWS\_CANIF\_00710]** dConfiguration of [CanIf\\_TrcvModeIndication\(\)](#page-133-1): ID of the [CAN Transceiver](#page-13-13) is published inside the configuration description of [CanIf](#page-13-1) via pa-

**[SWS\_CANIF\_00730]** dConfiguration of [CanIf\\_TrcvModeIndication\(\)](#page-133-1): If transceivers are not supported (CanIfTrcvDrvCfg is not configured, see [CanIfTr](#page-227-1)[cvDrvCfg](#page-227-1)), [CanIf\\_TrcvModeIndication\(\)](#page-133-1) shall not be provided by [CanIf](#page-13-1).c

<span id="page-134-1"></span>**[SWS\_CANIF\_91008] Definition of API function CanIf\_ControllerErrorStatePas-**

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

and reports it to the IdsM as security event SEV\_CAN\_ERRORSTATE\_PASSIVE to the IdsM. It

<span id="page-134-2"></span>controller.

RxErrorCounter Value of the Rx error counter

TxErrorCounter Value of the Tx error counter

*Description* The function derives the ErrorCounterTreshold from RxErrorCounter/ TxErrorCounter values

also prepares the context data for the respective security event.

135 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[TrcvModeIndication\(\)](#page-133-1) is called.c

rameter [CanIfTrcvId](#page-229-0).c

**sive**

d

c

(interrupt mode) or on task level (polling mode).

<span id="page-134-0"></span>**8.4.12 CanIf\_ControllerErrorStatePassive**

*Service Name* CanIf\_ControllerErrorStatePassive

)

*Return value* void –

*Service ID [hex]* 0x4f

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void CanIf\_ControllerErrorStatePassive ( uint8 ControllerId, uint16 RxErrorCounter, uint16 TxErrorCounter

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

<span id="page-135-1"></span>**[SWS\_CANIF\_00919]**

d

c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

<span id="page-135-0"></span>**8.4.13 CanIf\_ErrorNotification**

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

*Service Name* CanIf\_ErrorNotification

*Service ID [hex]* 0x50

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

<span id="page-135-2"></span>**[SWS\_CANIF\_00920]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void CanIf\_ErrorNotification (

)

*Return value* void –

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

[rorNotification\(\)](#page-135-4) is called.c

<span id="page-135-4"></span>uint8 ControllerId,

Can\_ErrorType Can\_ErrorType

Can\_ErrorType Reported CAN error

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

the bus error as security event SEV\_CAN\_TX\_ERROR\_DETECTED or SEV\_CAN\_RX\_ ERROR\_DETECTED. It also prepares the context data for the respective security event.

controller.

*Description* The function shall derive the bus error source rx or tx from the parameter CanError and report

dIf parameter ControllerId of [CanIf\\_ErrorNotification\(\)](#page-135-4) has an invalid value, the [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_CONTROL-](#page-80-7)[LERID](#page-80-7) to the Det\_ReportError service of the DET module, when [CanIf\\_Er-](#page-135-4)

136 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[ControllerErrorStatePassive\(\)](#page-134-2) is called.c

dIf parameter ControllerId of [CanIf\\_ControllerErrorStatePassive\(\)](#page-134-2) has an invalid value, the [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_-](#page-80-7) [CONTROLLERID](#page-80-7) to the Det\_ReportError service of the DET module when [CanIf\\_-](#page-134-2)

<span id="page-135-3"></span>**[SWS\_CANIF\_91009] Definition of API function CanIf\_ErrorNotification**

<span id="page-136-3"></span>**[SWS\_CANIF\_00921]**

[\(\)](#page-135-4) is called.c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-24-2)

<span id="page-136-0"></span>**8.5 Scheduled functions**

<span id="page-136-1"></span>**8.6 Expected interfaces**

<span id="page-136-2"></span>**8.6.1 Mandatory interfaces**

ality of the module.

**If** d

dIf parameter CanError of [CanIf\\_ErrorNotification\(\)](#page-135-4) has an invalid value, the [CanIf](#page-13-1) shall report development error code [CANIF\\_E\\_PARAM\\_CAN\\_ERROR](#page-80-22) to the Det\_ReportError service of the DET module, when [CanIf\\_ErrorNotification](#page-135-4)

Note: This section defines all interfaces, which are required to fulfill the core function-

**[SWS\_CANIF\_00040] Definition of mandatory interfaces required by module Can**

Can\_GetControllerErrorState Can.h This service obtains the error state of the CAN

Can\_GetControllerRxErrorCounter Can.h Returns the Rx error counter for a CAN controller.

Can\_GetControllerTxErrorCounter Can.h Returns the Tx error counter for a CAN controller.

5

137 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

controller.

returned.

returned.

This value might not be available for all CAN controllers, in which case E\_NOT\_OK would be

This value might not be available for all CAN controllers, in which case E\_NOT\_OK would be

Please note that the value of the counter might not be correct at the moment the API returns it, because the Tx counter is handled asynchronously in hardware. Applications should not trust this value for any assumption about the current bus state.

Please note that the value of the counter might not be correct at the moment the API returns it, because the Rx counter is handled asynchronously in hardware. Applications should not trust this value for any assumption about the current bus state.

Note: [CanIf](#page-13-1) does not have scheduled functions or needs some.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

transitions of the CAN controller State machine.

been configured then this callout shall be called.

message to CanDrv for transmission.

local exclusive area.

the given controller.

CanSM\_CanIf.h This callback function indicates the CanIf\_Check

CanSM\_CanIf.h This callback function indicates that the controller is

**Tags:** atp.Status=draft

running in PN communication mode.

is running in PN communication mode.

CAN controller mode change.

CAN transceiver mode change.

from the transceiver hardware.

bus-off event on a certain CAN controller, which needs to be considered with the specified bus-off recovery handling for the impacted CAN network.

Transceiver.

Transceiver.

the CAN controller. Depending on necessary baud rate modifications the controller might have to reset.

TrcvWakeFlag API process end for the notified CAN

TrcvWufFlag API process end for the notified CAN

area.

4

Can\_SetControllerMode Can.h This function performs software triggered state

Can\_Write Can.h This function is called by CanIf to pass a CAN

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

SchM\_Enter\_CanIf\_<ExclusiveArea> SchM\_<Mip>.h Invokes the SchM\_Enter function to enter a module

SchM\_Exit\_CanIf\_<ExclusiveArea> SchM\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-137-1"></span>**[SWS\_CANIF\_00294] Definition of optional interfaces requested by module Can**

Can\_CheckWakeup Can.h This function checks if a wakeup has occurred for

Can\_SetBaudrate Can.h This service shall set the baud rate configuration of

CanSM\_ClearTrcvWufFlagIndication CanSM\_CanIf.h This callback function shall indicate the CanIf\_Clear

CanSM\_ConfirmPnAvailability CanSM\_CanIf.h This callback function indicates that the transceiver

CanSM\_ControllerBusOff CanSM\_CanIf.h This callback function notifies the CanSM about a

CanSM\_ControllerModeIndication CanSM\_CanIf.h This callback shall notify the CanSM module about a

CanSM\_TransceiverModeIndication CanSM\_CanIf.h This callback shall notify the CanSM module about a

5

138 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanTrcv\_CheckWakeFlag CanTrcv.h Requests to check the status of the wakeup flag

*API Function Header File Description*

*API Function Header File Description*

c

**If** d

Indication

(draft)

<span id="page-137-0"></span>**8.6.2 Optional interfaces**

CanSM\_CheckTransceiverWakeFlag

CanSM\_ConfirmCtrlPnAvailability

of the module.

wake up interrupt is detected.

returns it in parameter Reason.

Transceiver according to TrcvWakeupMode.

message to the CAN XL driver for transmission. It provides the CAN XL specific parameters besides the hardware handle and actual PDU information.

process during the WAKEUP VALIDATION state/ sequence to wait for validation of the wakeup event.This API service is used to indicate to the ECU Manager module that the wakeup events indicated in the sources parameter have been validated.

security events with context data to the IdsM.

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

received CAN frames that pass the hardware acceptance filter are reported, independent of the software filter configuration. Transmitted CAN frames are reported when the transmission is

OpMode.

IdsM.h This API is the application interface to report

**Tags:** atp.Status=obsolete

changing PduInfoPtr.

transmit a PDU.

confirmed.

communication interface module.

Mode.

4

CanTrcv\_CheckWakeup CanTrcv.h Service is called by underlying CANIF in case a

CanTrcv\_GetBusWuReason CanTrcv.h Gets the wakeup reason for the Transceiver and

CanTrcv\_GetOpMode CanTrcv.h Gets the mode of the Transceiver and returns it in

CanTrcv\_SetOpMode CanTrcv.h Sets the mode of the Transceiver to the value Op

CanTrcv\_SetWakeupMode CanTrcv.h Enables, disables or clears wake-up events of the

CanXL\_Write CanXL.h This function is called by CanIf to pass a CAN XL

EcuM\_ValidateWakeupEvent EcuM.h After wakeup, the ECU State Manager will stop the

LSduR\_CanIfRxIndication (draft) LSduR\_CanIf.h Indication of a received PDU from a lower layer

LSduR\_CanIfTriggerTransmit (draft) LSduR\_CanIf.h Within this API, the upper layer module (called

LSduR\_CanIfTxConfirmation (draft) LSduR\_CanIf.h The lower layer communication interface module

Mirror\_ReportCanFrame Mirror.h Reports a received or transmitted CAN frame. All

In this section all interfaces are listed, where the target function of any upper layer to be called has to be set up by configuration. These callback services are specified and implemented in the upper communication modules, which use [CanIf](#page-13-1) according to the AUTOSAR BSW architecture. The specific callback notification is specified in the

139 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

corresponding SWS document (see [Chapter](#page-16-0) [3](#page-16-0) ["Related documentation"](#page-16-0)).

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

IdsM\_SetSecurityEventWithContext

<span id="page-138-0"></span>**8.6.3 Configurable interfaces**

Data (obsolete)

c

As far the interface name is not specified to be mandatory, no callback is performed, if no API name is configured. This section describes only the content of notification of

<User\_NotificationName> - This condition is applied for such interface services which will be implemented in the upper layer and called by [CanIf](#page-13-1). This condition displays the symbolic name of the functional group in a callback service in the corresponding upper layer module. Each upper layer module can define no, one or several callback services for the same functionality (i.e. *transmit confirmation*). The dispatch

<span id="page-139-2"></span>**[SWS\_CANIF\_00532] Definition of configurable interface <User\_ValidateWakeup**

*Parameters (in)* sources Validated CAN wakeup events. Every CAN controller or CAN

*Description* This service indicates if a wake up event initiated from the wake up source (CAN controller or

Note: This callback service is mainly implemented in and used by the *ECU State Man-*

Note: The [CanIf](#page-13-1) calls this callback service. It is implemented by the configured upper layer module. It is called only during the call of [CanIf\\_CheckValidation\(\)](#page-108-4) if a first CAN L-PDU reception event after a wake up event has been occurred at the

Note: The call context of [<User\\_ValidateWakeupEvent>\(\)](#page-139-1) is either on interrupt

Note: The callback service [<User\\_ValidateWakeupEvent>\(\)](#page-139-1) is in general re-

140 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

entrant for multiple CAN Controller usage, but not for the same CAN Controller

<span id="page-139-1"></span>transceiver can be a separate wakeup source.

transceiver) after a former request to the CAN Driver or CAN Transceiver Driver module is valid.

the callback, the call context inside [CanIf](#page-13-1) and exact time by the call event.

The upper layer module provides the *Service ID* of the following functions.

EcuM\_WakeupSourceType sources

*Reentrancy* Non Reentrant (defined within providing upper layer module)

*Available via* Configuration parameter CanIfPublicCddHeaderFile

*ager* module (see [\[13,](#page-16-14) Specification of ECU State Manager]).

level (interrupt mode) or on task level (polling mode).

is ensured by the [L-SDU](#page-13-2) ID.

**Event>** d

c

<span id="page-139-0"></span>**8.6.3.1 <User\_ValidateWakeupEvent>**

*Service Name* <User\_ValidateWakeupEvent>

)

*Sync/Async* Synchronous

corresponding [CAN Controller](#page-14-0).

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <User\_ValidateWakeupEvent> (

**[SWS\_CANIF\_00659]** dConfiguration of [<User\\_ValidateWakeupEvent>\(\)](#page-139-1): If no validation is needed, this API can be omitted by disabling [CanIfPublicWake-](#page-184-0)

**[SWS\_CANIF\_00456]** dConfiguration of [<User\\_ValidateWakeupEvent>\(\)](#page-139-1): The upper layer module which provides this callback service has to be configured by [Can-](#page-220-0)

• If no upper layer modules are configured for wake up notification using [<User\\_-](#page-139-1) [ValidateWakeupEvent>\(\)](#page-139-1), no wake up notification needs to be configured. [CanIfDispatchUserValidateWakeupEventUL](#page-220-0) needs not to be configured.

• If wake up is not supported ([CanIfCtrlWakeupSupport](#page-224-1) and [CanIfTr](#page-229-1)[cvWakeupSupport](#page-229-1) equal FALSE, [CanIfDispatchUserValidateWakeu-](#page-220-0)

**[SWS\_CANIF\_00563]** dConfiguration of [<User\\_ValidateWakeupEvent>\(\)](#page-139-1): If [CanIfDispatchUserValidateWakeupEventUL](#page-220-0) is set to ECUM, [CanIfDis](#page-220-1)[patchUserValidateWakeupEventName](#page-220-1) must be EcuM\_ValidateWakeu-

**[SWS\_CANIF\_00564]** dConfiguration of [<User\\_ValidateWakeupEvent>\(\)](#page-139-1): If [CanIfDispatchUserValidateWakeupEventUL](#page-220-0) is set to CDD the name of the API has to be configured via parameter [CanIfDispatchUserValidateWakeupEvent-](#page-220-1)

<span id="page-140-1"></span>**[SWS\_CANIF\_00014] Definition of configurable interface <User\_ControllerBus**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

5

141 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

controller, at which a BusOff occurred.

[upCheckValidSupport](#page-184-0).c

c

pEvent.c

[Name](#page-220-1).c

**Off>**

d

[IfDispatchUserValidateWakeupEventUL](#page-220-0), but:

[pEventUL](#page-220-0) is not configurable.

<span id="page-140-0"></span>**8.6.3.2 <User\_ControllerBusOff>**

*Upstream requirements:* [SRS\\_Can\\_01029](#page-25-19)

*Service Name* <User\_ControllerBusOff>

*Sync/Async* Synchronous

)

*Syntax* void <User\_ControllerBusOff> (

<span id="page-140-2"></span>uint8 ControllerId

*Reentrancy* Non Reentrant (defined within providing upper layer module)

4

*Description* This service indicates a bus-off event to the corresponding upper layer module (mainly the CAN

Note: This callback service is mainly implemented in and used by [CanSm](#page-13-8) (see [\[3,](#page-16-4)

Note: This callback service is called by [CanIf](#page-13-1) and implemented by the configured upper layer module. It is called in case of a *BusOff notification* via [CanIf\\_Controller-](#page-127-3)[BusOff\(\)](#page-127-3) of the [CanDrv](#page-13-4). The delivered parameter ControllerId of the service

Note: The call context of [<User\\_ControllerBusOff>\(\)](#page-140-2) is either on interrupt level

Note: The callback service [<User\\_ControllerBusOff>\(\)](#page-140-2) is in general re-entrant

Note: Before re-initialization/restart during *BusOff recovery* is executed [<User\\_Con](#page-140-2)[trollerBusOff>\(\)](#page-140-2) is performed only once in case of multiple *BusOff events* at [CAN](#page-14-0)

**[SWS\_CANIF\_00450]** dConfiguration of [<User\\_ControllerBusOff>\(\)](#page-140-2): The upper layer module which provides this callback service has to be configured by [CanIfDis-](#page-217-0)

**[SWS\_CANIF\_00558]** dConfiguration of [<User\\_ControllerBusOff>\(\)](#page-140-2): The name of the API [<User\\_ControllerBusOff>\(\)](#page-140-2) which will be called by CanIf shall be

**[SWS\_CANIF\_00524]** dConfiguration of [<User\\_ControllerBusOff>\(\)](#page-140-2): At least one upper layer module and hence an API of [<User\\_ControllerBusOff>\(\)](#page-140-2) has mandatorily to be configured, which CanIf can call in case of an occurred call of

142 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

configured for CanIf by parameter [CanIfDispatchUserCtrlBusOffName](#page-216-0).c

for multiple [CAN Controller](#page-14-0) usage, but not for the same [CAN Controller](#page-14-0).

[CanIf\\_ControllerBusOff\(\)](#page-127-3) is passed to the upper layer module.

State Manager module). *Available via* Configuration parameter CanIfPublicCddHeaderFile

*Parameters (inout)* None *Parameters (out)* None *Return value* None

Specification of CAN State Manager]).

(*interrupt mode*) or on task level (*polling mode*).

**Configuration of [<User\\_ControllerBusOff>\(\)](#page-140-2)**

c

[Controller](#page-14-0).

[patchUserCtrlBusOffUL](#page-217-0).c

[CanIf\\_ControllerBusOff\(\)](#page-127-3).c

<span id="page-142-1"></span>**[SWS\_CANIF\_00559]** dConfiguration of [<User\\_ControllerBusOff>\(\)](#page-140-2): If [Can-](#page-217-0)[IfDispatchUserCtrlBusOffUL](#page-217-0) is set to CAN\_SM, [CanIfDispatchUserCtrlBu-](#page-216-0)

<span id="page-142-2"></span>**[SWS\_CANIF\_00560]** dConfiguration of [<User\\_ControllerBusOff>\(\)](#page-140-2): If [Can-](#page-217-0)[IfDispatchUserCtrlBusOffUL](#page-217-0) is set to CDD the name of the API has to be config-

<span id="page-142-4"></span>**[SWS\_CANIF\_00821] Definition of configurable interface <User\_ConfirmPnAvail-**

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

*Description* This service indicates that the CAN transceiver is running in PN communication mode.

Note: This callback service is mainly implemented in and used by [CanSm](#page-13-8) (see [\[3,](#page-16-4)

Note: The call context of [<User\\_ConfirmPnAvailability>\(\)](#page-142-3) is either on interrupt

Note: The callback service [<User\\_ConfirmPnAvailability>\(\)](#page-142-3) is in general re-

<span id="page-142-5"></span>**[SWS\_CANIF\_00823]** dConfiguration of [<User\\_ConfirmPnAvailability>\(\)](#page-142-3): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00753\]](#page-128-2)), has to be configurable by [CanIfDispatchUserConfirmPnAvailabilityUL](#page-216-1) if [CanIfPublicPn-](#page-181-2)

<span id="page-142-6"></span>**[SWS\_CANIF\_00824]** dConfiguration of [<User\\_ConfirmPnAvailability>\(\)](#page-142-3) [:](#page-142-3) The name of [<User\\_ConfirmPnAvailability>\(\)](#page-142-3) shall be configurable

143 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

entrant for multiple CAN Controller usage, but not for the same CAN Controller

[Support](#page-181-2) equals True and [CanIfPublicTrcvPnEnable](#page-183-2) equals True.c

<span id="page-142-3"></span>transceiver, which was checked for PN availability.

[sOffName](#page-216-0) must be CanSM\_ControllerBusOff.c

<span id="page-142-0"></span>**8.6.3.3 <User\_ConfirmPnAvailability>**

*Service Name* <User\_ConfirmPnAvailability>

)

Specification of CAN State Manager]).

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <User\_ConfirmPnAvailability> (

uint8 TransceiverId

*Reentrancy* Non Reentrant (defined within providing upper layer module)

*Available via* Configuration parameter CanIfPublicCddHeaderFile

level (interrupt mode) or on task level (polling mode).

**ability>** d

c

ured via parameter [CanIfDispatchUserCtrlBusOffName](#page-216-0).c

by [CanIfDispatchUserConfirmPnAvailabilityName](#page-215-0) if [CanIfPublicPnSup-](#page-181-2)

<span id="page-143-3"></span>**[SWS\_CANIF\_00825]** dConfiguration of [<User\\_ConfirmPnAvailability>\(\)](#page-142-3): It shall be configurable by [CanIfPublicPnSupport](#page-181-2) and [CanIfPublicTrcvPnEn-](#page-183-2)

**[SWS\_CANIF\_00826]** dConfiguration of [<User\\_ConfirmPnAvailability>\(\)](#page-142-3): If [CanIfDispatchUserConfirmPnAvailabilityUL](#page-216-1) is set to CAN\_SM, [CanIfDis](#page-215-0)[patchUserConfirmPnAvailabilityName](#page-215-0) must be CanSM\_ConfirmPnAvail-

**[SWS\_CANIF\_00827]** dConfiguration of [<User\\_ConfirmPnAvailability>\(\)](#page-142-3): If [CanIfDispatchUserConfirmPnAvailabilityUL](#page-216-1) is set to CDD, the name of the service has to be configurable via parameter [CanIfDispatchUserConfirmP-](#page-215-0)

<span id="page-143-2"></span>**[SWS\_CANIF\_91017] Definition of configurable interface <User\_ConfirmCtrlPn**

[able](#page-183-2), if [CanIf](#page-13-1) supports this service (False: not supported, True: supported)c

[port](#page-181-2) equals True and [CanIfPublicTrcvPnEnable](#page-183-2) equals True.c

ability.c

**Availability>**

d

c

*Status:* DRAFT

[nAvailabilityName](#page-215-0).c

<span id="page-143-0"></span>**8.6.3.4 <User\_ConfirmCtrlPnAvailability>**

*Service Name* <User\_ConfirmCtrlPnAvailability> (draft)

)

*Sync/Async* Synchronous

*Available via* configurable

Specification of CAN State Manager]).

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <User\_ConfirmCtrlPnAvailability> ( uint8 ControllerId

**Tags:** atp.Status=draft

*Reentrancy* Non Reentrant (defined within providing upper layer module)

*Parameters (in)* ControllerId Abstract CanIf ControllerId, which is assigned to a CAN

*Description* This service indicates that the CAN controller is running in PN communication mode.

Note: This callback service is mainly implemented in and used by [CanSm](#page-13-8) (see [\[3,](#page-16-4)

144 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-143-1"></span>controller, which was checked for PN availability.

Note: The call context of [<User\\_ConfirmCtrlPnAvailability>\(\)](#page-143-1) is either on

<span id="page-144-2"></span>**[SWS\_CANIF\_00958]** dConfiguration of [<User\\_ConfirmCtrlPnAvailability>](#page-143-1) [\(\)](#page-143-1): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00963\]](#page-129-2)), has to be configurable by [CanIfDispatchUserConfirmCtrlPnAvailabilityUL](#page-215-1) if [CanIf-](#page-181-2)[PublicPnSupport](#page-181-2) equals True and [CanIfPublicCtrlPnEnable](#page-179-0) equals True.c

<span id="page-144-3"></span>**[SWS\_CANIF\_00959]** dConfiguration of [<User\\_ConfirmCtrlPnAvailability>](#page-143-1) [\(\)](#page-143-1): The name of [<User\\_ConfirmCtrlPnAvailability>\(\)](#page-143-1) shall be configurable by [CanIfDispatchUserConfirmCtrlPnAvailabilityName](#page-214-0) if [CanIfPublicP-](#page-181-2)

<span id="page-144-4"></span>**[SWS\_CANIF\_00960]** dConfiguration of [<User\\_ConfirmCtrlPnAvailability>](#page-143-1) [\(\)](#page-143-1): It shall be configurable by [CanIfPublicPnSupport](#page-181-2) and [CanIfPublicCtrlP](#page-179-0)[nEnable](#page-179-0), if [CanIf](#page-13-1) supports this service (False: not supported, True: supported)c

<span id="page-144-5"></span>**[SWS\_CANIF\_00961]** dConfiguration of [<User\\_ConfirmCtrlPnAvailability>](#page-143-1) [\(\)](#page-143-1): If [CanIfDispatchUserConfirmCtrlPnAvailabilityUL](#page-215-1) is set to CAN\_SM, [CanIfDispatchUserConfirmCtrlPnAvailabilityName](#page-214-0) must be CanSM\_Con-

<span id="page-144-6"></span>**[SWS\_CANIF\_00962]** dConfiguration of [<User\\_ConfirmCtrlPnAvailability>](#page-143-1) [\(\)](#page-143-1): If [CanIfDispatchUserConfirmCtrlPnAvailabilityUL](#page-215-1) is set to CDD, the name of the service has to be configurable via parameter [CanIfDispatchUserCon-](#page-214-0)

<span id="page-144-7"></span>**[SWS\_CANIF\_00788] Definition of configurable interface <User\_ClearTrcvWuf**

*Parameters (in)* TransceiverId Abstracted CanIf TransceiverId, for which this function was called.

<span id="page-144-1"></span>5

145 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[nSupport](#page-181-2) equals True and [CanIfPublicCtrlPnEnable](#page-179-0) equals True.c

interrupt level (interrupt mode) or on task level (polling mode).

firmCtrlPnAvailability.c

[firmCtrlPnAvailabilityName](#page-214-0).c

**FlagIndication>** d

<span id="page-144-0"></span>**8.6.3.5 <User\_ClearTrcvWufFlagIndication>**

*Service Name* <User\_ClearTrcvWufFlagIndication>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Syntax* void <User\_ClearTrcvWufFlagIndication> ( uint8 TransceiverId

4

*Description* This service indicates that the CAN transceiver has cleared the WufFlag. This function is called

Note: This callback service is mainly implemented in and used by [CanSm](#page-13-8) (see [\[3,](#page-16-4)

Note: The call context of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-144-1) is either on

Note: The callback service [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-144-1) is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

<span id="page-145-0"></span>**[SWS\_CANIF\_00794]** dConfiguration of [<User\\_ClearTrcvWufFlagIndication>](#page-144-1) [\(\)](#page-144-1): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00757\]](#page-130-2)), has to be configurable by [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-213-0) if [CanIfPublicPnSupport](#page-181-2) equals True and [CanIfPublicTrcvPnEnable](#page-183-2) equals

<span id="page-145-1"></span>**[SWS\_CANIF\_00795]** dConfiguration of [<User\\_ClearTrcvWufFlagIndication>](#page-144-1) [\(\)](#page-144-1): The name of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-144-1) shall be configurable by [CanIfDispatchUserClearTrcvWufFlagIndicationName](#page-213-1) if [CanIf-](#page-181-2)[PublicPnSupport](#page-181-2) equals True and [CanIfPublicTrcvPnEnable](#page-183-2) equals True.c

<span id="page-145-2"></span>**[SWS\_CANIF\_00796]** dConfiguration of [<User\\_ClearTrcvWufFlagIndication>](#page-144-1) [\(\)](#page-144-1): It shall be configurable by [CanIfPublicPnSupport](#page-181-2) and [CanIfPublicTrcvP](#page-183-2)[nEnable](#page-183-2), if [CanIf](#page-13-1) supports this service (False: not supported, True: supported)c

**[SWS\_CANIF\_00797]** dConfiguration of [<User\\_ClearTrcvWufFlagIndication>](#page-144-1) [\(\)](#page-144-1): If [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-213-0) is set to CAN\_SM, [CanIfDispatchUserClearTrcvWufFlagIndicationName](#page-213-1) must be CanSM\_-

**[SWS\_CANIF\_00798]** dConfiguration of [<User\\_ClearTrcvWufFlagIndication>](#page-144-1) [\(\)](#page-144-1): If [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-213-0) is set to CDD, the name of the service has to be configurable via parameter [CanIfDispatchUser-](#page-213-1)

146 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

in CanIf\_ClearTrcvWufFlagIndication.

*Available via* Configuration parameter CanIfPublicCddHeaderFile

interrupt level (interrupt mode) or on task level (polling mode).

*Return value* None

Specification of CAN State Manager]).

ClearTrcvWufFlagIndication.c

[ClearTrcvWufFlagIndicationName](#page-213-1).c

c

True.c

<span id="page-146-0"></span>**8.6.3.6 <User\_CheckTrcvWakeFlagIndication>**

*Service Name* <User\_CheckTrcvWakeFlagIndication>

<span id="page-146-1"></span>)

Specification of CAN State Manager]).

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

True.c

True.c

ported)c

*Syntax* void <User\_CheckTrcvWakeFlagIndication> ( uint8 TransceiverId

**FlagIndication>** d

<span id="page-146-5"></span>**[SWS\_CANIF\_00814] Definition of configurable interface <User\_CheckTrcvWake**

*Parameters (in)* TransceiverId Abstracted CanIf TransceiverId, for which this function was called.

*Description* This service indicates that the wake up flag in the CAN transceiver is set. This function is called

Note: This callback service is mainly implemented in and used by [CanSm](#page-13-8) (see [\[3,](#page-16-4)

Note: The call context of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-146-1) is either on

Note: The callback service [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-146-1) is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

<span id="page-146-2"></span>**[SWS\_CANIF\_00800]** dConfiguration of [<User\\_CheckTrcvWakeFlagIndica](#page-146-1)[tion>\(\)](#page-146-1): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00759\]](#page-131-2)), has to be configurable by [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-212-0) if [CanIfPublicPnSupport](#page-181-2) equals True and [CanIfPublicTrcvPnEnable](#page-183-2) equals

<span id="page-146-3"></span>**[SWS\_CANIF\_00801]** dConfiguration of [<User\\_CheckTrcvWakeFlagIndica](#page-146-1)[tion>\(\)](#page-146-1): The name of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-146-1) shall be configurable by [CanIfDispatchUserCheckTrcvWakeFlagIndicationName](#page-212-1) if [CanIfPublicPnSupport](#page-181-2) equals True and [CanIfPublicTrcvPnEnable](#page-183-2) equals

<span id="page-146-4"></span>**[SWS\_CANIF\_00802]** dConfiguration of [<User\\_CheckTrcvWakeFlagIndica](#page-146-1)[tion>\(\)](#page-146-1): It shall be configurable by [CanIfPublicPnSupport](#page-181-2) and [CanIfPublic-](#page-183-2)[TrcvPnEnable](#page-183-2), if [CanIf](#page-13-1) supports this service (False: not supported, True: sup-

147 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

in CanIf\_CheckTrcvWakeFlagIndication.

*Available via* Configuration parameter CanIfPublicCddHeaderFile

interrupt level (interrupt mode) or on task level (polling mode).

**[SWS\_CANIF\_00803]** dConfiguration of [<User\\_CheckTrcvWakeFlagIndica](#page-146-1)[tion>\(\)](#page-146-1): If [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-212-0) is set to CAN\_SM, [CanIfDispatchUserCheckTrcvWakeFlagIndicationName](#page-212-1) must be

**[SWS\_CANIF\_00804]** dConfiguration of [<User\\_CheckTrcvWakeFlagIndica](#page-146-1)[tion>\(\)](#page-146-1): If [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-212-0) is set to CDD, the name of the service has to be configurable via parameter [CanIfDis-](#page-212-1)

<span id="page-147-2"></span>**[SWS\_CANIF\_00687] Definition of configurable interface <User\_ControllerMode**

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-147-1"></span>controller, at which a controller state transition occurred.

Can\_ControllerStateType ControllerMode

ControllerMode Notified CAN controller mode

(mainly the CAN State Manager module).

ControllerMode of [<User\\_ControllerModeIndication>\(\)](#page-147-1).

*Description* This service indicates a CAN controller state transition to the corresponding upper layer module

Note: This callback service is mainly implemented in and used by [CanSm](#page-13-8) (see [\[3,](#page-16-4)

Note: The [CanIf](#page-13-1) calls this callback service. It is implemented by the configured upper layer module. It is called in case of a *state transition notification* via [CanIf\\_-](#page-132-1) [ControllerModeIndication\(\)](#page-132-1) of the [CanDrv](#page-13-4). The delivered parameter ControllerId of the service [CanIf\\_ControllerModeIndication\(\)](#page-132-1) is passed to the upper layer module. The delivered parameter ControllerMode of the service [CanIf\\_ControllerModeIndication\(\)](#page-132-1) is mapped to the appropriate parameter

148 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanSM\_CheckTransceiverWakeFlagIndication.c

[patchUserCheckTrcvWakeFlagIndicationName](#page-212-1).c

*Syntax* void <User\_ControllerModeIndication> ( uint8 ControllerId,

*Available via* Configuration parameter CanIfPublicCddHeaderFile

Note: The upper layer module provides the Service ID.

Specification of CAN State Manager]).

<span id="page-147-0"></span>**8.6.3.7 <User\_ControllerModeIndication>**

*Service Name* <User\_ControllerModeIndication>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**Indication>** d

*Parameters (in)*

c

Note: For different upper layer users different service names shall be used.

[CanIfDispatchUserCtrlModeIndicationUL](#page-218-0).c

[CanIfDispatchUserCtrlModeIndicationUL](#page-218-0).c

(polling mode).

cation.c

[cationName](#page-218-1).c

**tion>** d

*Parameters (in)*

<span id="page-148-0"></span>**8.6.3.8 <User\_TrcvModeIndication>**

*Service Name* <User\_TrcvModeIndication>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void <User\_TrcvModeIndication> (

<span id="page-148-3"></span>uint8 TransceiverId,

Note: The call context of [<User\\_ControllerModeIndication>\(\)](#page-147-1) is on task level

Note: The callback service [<User\\_ControllerModeIndication>\(\)](#page-147-1) is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

**[SWS\_CANIF\_00689]** dConfiguration of [<User\\_ControllerModeIndication>\(\)](#page-147-1) [:](#page-147-1) The upper layer module which provides this callback service has to be configured by

**[SWS\_CANIF\_00690]** dConfiguration of [<User\\_ControllerModeIndication>\(\)](#page-147-1) [:](#page-147-1) The name of [<User\\_ControllerModeIndication>\(\)](#page-147-1) which is called by [CanIf](#page-13-1) shall be configured for [CanIf](#page-13-1) by parameter [CanIfDispatchUserCtrlModeIndi](#page-218-1)[cationName](#page-218-1). This is only necessary if *state transition notifications* are configured via

<span id="page-148-1"></span>**[SWS\_CANIF\_00691]** dConfiguration of [<User\\_ControllerModeIndication>\(\)](#page-147-1) [:](#page-147-1) If [CanIfDispatchUserCtrlModeIndicationUL](#page-218-0) is set to CAN\_SM, [CanIfDis](#page-218-1)[patchUserCtrlModeIndicationName](#page-218-1) must be CanSM\_ControllerModeIndi-

<span id="page-148-2"></span>**[SWS\_CANIF\_00692]** dConfiguration of [<User\\_ControllerModeIndication>\(\)](#page-147-1) [:](#page-147-1) If [CanIfDispatchUserCtrlModeIndicationUL](#page-218-0) is set to CDD the name of the function has to be configured via parameter [CanIfDispatchUserCtrlModeIndi-](#page-218-1)

<span id="page-148-4"></span>**[SWS\_CANIF\_00693] Definition of configurable interface <User\_TrcvModeIndica-**

TransceiverId Abstracted CanIf TransceiverId which is assigned to a CAN

transceiver, at which a transceiver state transition occurred.

CanTrcv\_TrcvModeType TransceiverMode

TransceiverMode Notified CAN transceiver mode 5

149 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

4

*Description* This service indicates a CAN transceiver state transition to the corresponding upper layer module (mainly the CAN State Manager module).

Note: This callback service is mainly implemented in and used by [CanSm](#page-13-8) (see [\[3,](#page-16-4)

Note: The [CanIf](#page-13-1) calls this callback service. It is implemented by the configured upper layer module. It is called in case of a *state transition notification* via [CanIf\\_TrcvMod](#page-133-1)[eIndication\(\)](#page-133-1) of the [CanTrcv](#page-13-13). The delivered parameter Transceiver of the service [CanIf\\_TrcvModeIndication\(\)](#page-133-1) is mapped (as configured) to the appropriate parameter TransceiverId which will be passed to the upper layer module. The delivered parameter TransceiverMode of the service [CanIf\\_TrcvModeIndication](#page-133-1) [\(\)](#page-133-1) is mapped to the appropriate parameter TransceiverMode of [<User\\_TrcvMod-](#page-148-3)

• This callback service is in general re-entrant for multiple [CAN Transceiver](#page-13-13) us-

**[SWS\_CANIF\_00695]** dConfiguration of [<User\\_TrcvModeIndication>\(\)](#page-148-3): The upper layer module which provides this callback service has to be configured by [Can-](#page-219-0)

• If no upper layer modules are configured for *transceiver mode indications* using [<User\\_TrcvModeIndication>\(\)](#page-148-3), no *transceiver mode indication* needs to be configured. [CanIfDispatchUserTrcvModeIndicationUL](#page-219-0) needs not to be

• If transceivers are not supported ([CanIfTrcvDrvCfg](#page-227-1) is not configured, [Can-](#page-219-0)

150 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[IfDispatchUserTrcvModeIndicationUL](#page-219-0) is not configurable.

Note: For different upper layer users different service names shall be used.

**[SWS\_CANIF\_00694]** dCaveats of [<User\\_TrcvModeIndication>\(\)](#page-148-3):

• The [CanTrcv](#page-13-13) must be initialized after *Power ON*.

age, but not for the same [CAN Transceiver](#page-13-13).

[IfDispatchUserTrcvModeIndicationUL](#page-219-0), but:

• The call context is either on task level (*polling mode*).

*Available via* Configuration parameter CanIfPublicCddHeaderFile

Note: The upper layer module provides the Service ID.

Specification of CAN State Manager]).

*Parameters (inout)* None *Parameters (out)* None *Return value* None

[eIndication>\(\)](#page-148-3).

configured.

c

c

c

If no upper layer modules are configured for *state transition notifications* using [<User\\_TrcvModeIndication>\(\)](#page-148-3), no *state transition notification* needs to be con-

**[SWS\_CANIF\_00696]** dConfiguration of [<User\\_TrcvModeIndication>\(\)](#page-148-3): The name of [<User\\_TrcvModeIndication>\(\)](#page-148-3) which will be called by [CanIf](#page-13-1) shall be configured for [CanIf](#page-13-1) by parameter [CanIfDispatchUserTrcvModeIndication-](#page-219-1)[Name](#page-219-1). This is only necessary if *state transition notifications* are configured via [Can-](#page-219-0)

<span id="page-150-0"></span>**[SWS\_CANIF\_00697]** dConfiguration of [<User\\_TrcvModeIndication>\(\)](#page-148-3): If [CanIfDispatchUserTrcvModeIndicationUL](#page-219-0) is set to CAN\_SM, [CanIfDis](#page-219-1)[patchUserTrcvModeIndicationName](#page-219-1) must be CanSM\_TransceiverMod-

<span id="page-150-1"></span>**[SWS\_CANIF\_00698]** dConfiguration of [<User\\_TrcvModeIndication>\(\)](#page-148-3): If [Can-](#page-219-0)[IfDispatchUserTrcvModeIndicationUL](#page-219-0) is set to CDD the name of the API has to be configured via parameter [CanIfDispatchUserTrcvModeIndicationName](#page-219-1).c

151 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[IfDispatchUserTrcvModeIndicationUL](#page-219-0).c

figured.

eIndication.c

<span id="page-151-0"></span>**9 Sequence diagrams**

«module» LSduR

alt CAN Controller

[CAN controller hardware object is free]

[CAN controller hardware object is busy]

CanIf\_Transmit()

**Activity Description**

**E\_OK from Can\_Write**

**CAN\_BUSY from Can\_Write**

**service**

**service**

<span id="page-151-1"></span>**9.1 Transmit request (single CAN Driver)**

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

The following sequence diagrams show the interactions between [CanIf](#page-13-1) and [CanDrv](#page-13-4).

Insert L-PDU in transmit buffer()

Can\_Write(Std\_ReturnType, Can\_HwHandleType, const Can\_PduType\*)

Can\_Write()

Can\_Write()

**Figure 9.1: Transmission request with a single CAN Driver**

**Transmission request** The upper layer initiates a transmit request via the service

**Start transmission** [CanIf\\_Transmit\(\)](#page-89-4) requests a transmission and calls the

**Hardware request** Can\_Write() writes all [L-PDU](#page-13-3) data in the [CAN Hardware](#page-14-8) (if it is

returns CAN\_BUSY to [CanIf](#page-13-1). **Copying into the buffer** The [L-PDU](#page-13-3) of the rejected transmit request will be inserted in the

152 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**E\_OK from [CanIf](#page-13-1)** [CanIf\\_Transmit\(\)](#page-89-4) returns E\_OK to the upper layer.

\*SduDataPtr.

the [HTH](#page-13-16).

«module» CanIf

«module» Can

[CanIf\\_Transmit\(\)](#page-89-4). The parameter CanTxPduId identifies the

The second parameter \*PduInfoPtr is a pointer on the structure

[CanDrv](#page-13-4) service Can\_Write() with corresponding processing of

If [CanDrv](#page-13-4) detects, there are no free hardware objects available, it

transmit buffer of [CanIf](#page-13-1) until the next transmit confirmation.

requested [L-SDU](#page-13-2). The service performs following steps:

• definition of the [CAN Controller](#page-14-0) to be used

with transmit [L-SDU](#page-13-2) related data such as SduLength and

free) and sets the hardware request for transmission.

Can\_Write() returns E\_OK to [CanIf\\_Transmit\(\)](#page-89-4).

• validation of the input parameter

AUTOSAR CP R24-11

«Peripheral» CanController

Copy L-PDU into CAN Hardware()

Copy L-PDU into CAN Hardware()

Can\_99\_Ext2: Can

<span id="page-152-0"></span>**9.2 Transmit request (multiple CAN Drivers)**

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const Can\_PduType\*)

alt CAN Controller A/B [CAN Controller A used]

> alt CAN Controller A hardware status [CAN controller hardware object is free]

[CAN controller hardware object in busy]

CanIf\_Transmit()

alt CAN Controller B hardware status [CAN Conroller hardware object is free]

[CAN controller hardware object is busy]

CanIf\_Transmit()

«module» LSduR

[CAN Controller B used]

First transmit request:

«module» CanIf

Can\_Write()

Can\_Write()

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Can\_Write()

Can\_Write()

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const Can\_PduType\*)

Insert L-PDU in transmit buffer()

**Figure 9.2: Transmission request with multiple CAN Drivers**

153 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Can\_99\_Ext1: Can

Insert L-PDU in transmit buffer()

«Peripheral» CanController A: CanController

Copy L-PDU in CAN Hardware A()

Copy L-PDU in CAN Hardware A()

AUTOSAR CP R24-11

«Peripheral» CanController B: CanController

Copy L-PDU in CAN Hardware B()

Copy L-PDU in CAN Hardware B()

**Activity Description**

**E\_OK from Can\_Write**

**CAN\_BUSY from Can\_Write**

Second transmit request:

**E\_OK from Can\_Write**

**CAN\_BUSY from Can\_Write**

**service**

**service**

**Activity Description**

**service**

**service**

**Transmission request A** The upper layer initiates a transmit request via the service

Can\_99\_Ext1)

**Start transmission** [CanIf\\_Transmit\(\)](#page-89-4) requests a transmission and calls the

**Hardware request** Can\_Write\_99\_Ext1() writes all [L-PDU](#page-13-3) data in the [CAN](#page-14-8)

request for transmission.

**E\_OK from [CanIf](#page-13-1)** [CanIf\\_Transmit\(\)](#page-89-4) returns E\_OK to the upper layer.

**Transmission request B** The upper layer initiates a transmit request via the service

Can\_99\_Ext2)

**Start transmission** [CanIf\\_Transmit\(\)](#page-89-4) starts a transmission and calls the [CanDrv](#page-13-4)

**Copying into the buffer** The [L-PDU](#page-13-3) of the rejected transmit request will be inserted in the

154 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Hardware request** Can\_Write\_99\_Ext2() writes all [L-PDU](#page-13-3) data in the [CAN](#page-14-8)

request for transmission.

**E\_OK from [CanIf](#page-13-1)** [CanIf\\_Transmit\(\)](#page-89-4) returns E\_OK to the upper layer.

corresponding processing of the [HTH](#page-13-16).

\*SduDataPtr.

**Copying into the buffer** The [L-PDU](#page-13-3) of the rejected transmit request will be inserted in the

corresponding processing of the [HTH](#page-13-16).

\*SduDataPtr.

[CanIf\\_Transmit\(\)](#page-89-4). The parameter CanTxPduId identifies the

• definition of the [CAN Controller](#page-14-0) to be used (here:

with transmit [L-SDU](#page-13-2) related data such as SduLength and

[CanDrv](#page-13-4) Can\_99\_Ext1 service Can\_Write\_99\_Ext1() with

[Hardware](#page-14-8) of Controller A (if it is free) and sets the hardware

If [CanDrv](#page-13-4) Can\_99\_Ext1 detects, there are no free hardware

transmit buffers of [CanIf](#page-13-1) until the next transmit confirmation.

[CanIf\\_Transmit\(\)](#page-89-4). The parameter CanTxPduId identifies the

• definition of the [CAN Controller](#page-14-0) to be used (here:

with transmit [L-SDU](#page-13-2) related data such as SduLength and

[Hardware](#page-14-8) of Controller B (if it is free) and sets the hardware

If [CanDrv](#page-13-4) Can\_99\_Ext2 detects, there are no free hardware

transmit buffers of [CanIf](#page-13-1) until the next transmit confirmation.

objects available, it returns CAN\_BUSY to [CanIf](#page-13-1).

Can\_Write\_99\_Ext2() returns E\_OK to [CanIf\\_Transmit\(\)](#page-89-4).

Can\_99\_Ext2 service Can\_Write\_99\_Ext2() with

The second parameter \*PduInfoPtr is a pointer on the structure

requested [L-SDU](#page-13-2). The service performs following steps:

• validation of the input parameter

objects available, it returns CAN\_BUSY to [CanIf](#page-13-1).

Can\_Write\_99\_Ext1() returns E\_OK to [CanIf\\_Transmit\(\)](#page-89-4).

The second parameter \*PduInfoPtr is a pointer on the structure

requested [L-SDU](#page-13-2). The service performs following steps:

• validation of the input parameter

«module» Can

the receiving [CAN Controller](#page-14-0) and triggers the transmit interrupt.

parameter CanTxPduId specifies the [L-PDU](#page-13-3) previously sent by

[CanDrv](#page-13-4) must store the all in [HTHs](#page-13-16) pending [L-PDU](#page-13-3) Ids in an array organized per [HTH](#page-13-16) to avoid new search of the [L-PDU](#page-13-3) ID for call of

LSduR\_CanIfTxConfirmation(id, E\_OK). It signals a

successful [L-SDU](#page-13-2) transmission to the upper layer.

CanIf\_TxConfirmation()

**Figure 9.3: Transmit confirmation interrupt driven**

**Transmit interrupt** The acknowledged CAN frame signals a successful transmission to

**Confirmation to [CanIf](#page-13-1)** [CanDrv](#page-13-4) calls the service [CanIf\\_TxConfirmation\(\)](#page-122-1). The

[CanIf\\_TxConfirmation\(\)](#page-122-1).

155 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Can\_Write().

**Confirmation to upper layer** Calling of the upper layer confirmation service

CanIf\_TxConfirmation(PduIdType)

Transmit Interrupt()

Transmit Interrupt

()

<span id="page-154-0"></span>**9.3 Transmit confirmation (interrupt mode)**

«module» LSduR

LSduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

**Activity Description**

«module» CanIf

AUTOSAR CP R24-11

«Peripheral» CanController

Check for pending TX confirmations()

Check for pending TX confirmations()

«module» Can

CanIf\_TxConfirmation()

Can\_MainFunction\_Write() checks the underlying [CAN](#page-14-0) [Controller](#page-14-0)(s) about pending transmit confirmations of

parameter CanTxPduId specifies the [L-PDU](#page-13-3) previously sent by

[CanDrv](#page-13-4) must store the all in [HTHs](#page-13-16) pending [L-PDU](#page-13-3) Ids in an array organized per [HTH](#page-13-16) to avoid new search of the [L-PDU](#page-13-3) ID for call of

LSduR\_CanIfTxConfirmation(id, E\_OK). It signals a

successful [L-SDU](#page-13-2) transmission to the upper layer.

CanIf\_TxConfirmation(PduIdType)

<span id="page-155-0"></span>**9.4 Transmit confirmation (polling mode)**

LSduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

«module» CanIf

«module» LSduR

alt Pending Tx confirmation [Tx confirmation is pending ]

[No Tx confirmation is pending]

**Activity Description**

**Check for pending transmit**

**confirmations**

Can\_MainFunction\_Write()

Scheduler.

Can\_Write().

**Figure 9.4: Transmit confirmation polling driven**

**Cyclic Task [CanDrv](#page-13-4)** The service Can\_MainFunction\_Write() is called by the BSW

[CanIf\\_TxConfirmation\(\)](#page-122-1). **Confirmation to upper layer** Calling of the corresponding upper layer confirmation service

156 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

previously succeeded transmit events. **Transmit Confirmation** The acknowledged CAN frame signals a successful transmission to the sending [CAN Controller](#page-14-0). **Confirmation to [CanIf](#page-13-1)** [CanDrv](#page-13-4) calls the service [CanIf\\_TxConfirmation\(\)](#page-122-1). The

Can\_MainFunction\_Write()

BSW Scheduler

loop Cyclic Task of Interface

AUTOSAR CP R24-11

«Peripheral» CanController

<span id="page-156-0"></span>**9.5 Transmit confirmation (with buffering)**

alt Transmit Buffering [Buffer is filled]

«module» LSduR

[Buffer is empty]

LSduR\_CanIfTxConfirmation(PduIdType, Std\_ReturnType)

**Activity Description**

**Transmit request passed to**

**Remove transmitted [L-PDU](#page-13-3) from transmit buffers**

**Confirmation to the upper**

**[CanDrv](#page-13-4)**

**layer**

«module» CanIf

AUTOSAR CP R24-11

«Peripheral» CanController

Write L-PDU into CAN Hardware()

Transmit Confirmation Interrupt()

Write L-PDU into CAN Hardware()

Transmit Confirmation Interrupt()

«module» Can

Remove L-PDU successfully requested for transmission from transmit buffer()

Can\_Write()

CanIf\_TxConfirmation()

**Figure 9.5: Transmit confirmation with buffering**

receiving [CAN Controller](#page-14-0) and triggers transmit interrupt.

CanTxPduId specifies the [L-PDU](#page-13-3) previously transmitted by Can\_Write(). [CanDrv](#page-13-4) must store the all in [HTHs](#page-13-16) pending [L-PDU](#page-13-3) Ids in an array organized per [HTH](#page-13-16) to avoid new search of the

In case of pending [L-PDUs](#page-13-3) in the transmit buffers the highest priority order the latest [L-PDU](#page-13-3) is requested for transmission by Can\_Write(). It signals a successful [L-PDU](#page-13-3) transmission to the upper layer. Thus Can\_Write() can be called re-entrant.

The [L-PDU](#page-13-3) pending for transmission is removed from the

successful [L-SDU](#page-13-2) transmission to the upper layer.

Calling of the corresponding upper layer confirmation service LSduR\_CanIfTxConfirmation(id, E\_OK). It signals a

[L-PDU](#page-13-3) ID for call of [CanIf\\_TxConfirmation\(\)](#page-122-1).

**Transmit interrupt** Acknowledged CAN frame signals successful transmission to

**Confirmation to [CanIf](#page-13-1)** [CanDrv](#page-13-4) calls service [CanIf\\_TxConfirmation\(\)](#page-122-1). Parameter

**Check of transmit buffers** The transmit buffers of [CanIf](#page-13-1) checked, whether a pending [L-PDU](#page-13-3)

transmission buffers by [CanIf](#page-13-1).

157 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

is stored or not.

Can\_HwHandleType, const Can\_PduType\*)

CanIf\_TxConfirmation(PduIdType) check transmit buffers for other pending L-PDU()

Can\_Write(Std\_ReturnType,

 

- 

 - 

«module» CanIf

PduIdType, const PduInfoType\*) Can\_Write(Std\_ReturnType,

alt Controller HW Status [Controller HW object free]

(Std\_ReturnType, PduIdType, PduInfoType\*)

CanIf\_Transmit(Std\_ReturnType,

LSduR\_CanIfTriggerTransmit

[Controller HW object busy]

CanIf\_Transmit()

**Figure 9.6: Trigger Transmit Request**

158 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

 

CanIf\_TriggerTransmit()

Can\_Write()

Can\_Write()

Can\_HwHandleType, const Can\_PduType\*)

CanIf\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

<span id="page-157-0"></span>**9.6 Trigger Transmit Request**

Copy L-Pdu into CAN hardware

Copy L-PDU into CAN hardware

«module» LSduR

«peripheral» CanController AUTOSAR CP R24-11

«module» Can

**Activity Description**

**E\_OK from Can\_Write()**

**Queuing of transmission**

**service**

**request**

**CAN\_BUSY from Can\_Write() service**

**Transmission request** The upper layer initiates a transmit request via the service

**Start transmission** [CanIf\\_Transmit\(\)](#page-89-4) requests a transmission and calls the

**Trigger transmission** If the CAN hardware is free Can\_Write() requests the SDU data

returns CAN\_BUSY to [CanIf](#page-13-1).

159 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

confirmation.

**E\_OK from [CanIf](#page-13-1)** [CanIf\\_Transmit\(\)](#page-89-4) returns E\_OK to the upper layer.

the [HTH](#page-13-16).

[CanIf\\_Transmit\(\)](#page-89-4). The parameter CanTxPduId identifies the

The second parameter \*PduInfoPtr is a pointer to the structure with the size (SduLength) of the [L-SDU](#page-13-2) to be transmitted. The actual SDU data has not been passed by the upper layer. Hence,

[CanDrv](#page-13-4) service Can\_Write() with corresponding processing of

from [CanIf](#page-13-1) by its service [CanIf\\_TriggerTransmit\(\)](#page-121-2) passing the [L-SDUs](#page-13-2) corresponding ID and a pointer to the CAN hardware's

corresponding upper layer (CanIfUser). [CanIf](#page-13-1) passes the buffer pointer received by [CanDrv](#page-13-4). The CanIfUser finally copies the SDU data to the buffer provided by [CanIf](#page-13-1) (the CAN hardware buffer) and returns status and number of bytes effectively written.

If [CanDrv](#page-13-4) detects, there are no free hardware objects available, it

The [Transmit Request](#page-15-0) for the [L-PDU](#page-13-3), which has been rejected

buffer. [CanIf](#page-13-1) forwards the trigger transmit request to the

Can\_Write() returns E\_OK to [CanIf\\_Transmit\(\)](#page-89-4).

by [CanDrv](#page-13-4), is queued by [CanIf](#page-13-1) until the next transmit

requested [L-SDU](#page-13-2). The service performs following steps:

• definition of the [CAN Controller](#page-14-0) to be used

• validation of the input parameter

the pointer \*SduDataPtr points to NULL.

<span id="page-159-0"></span>**9.7 Receive indication (interrupt mode)**

«module» CanIf

alt Temporary buffer usage

CanIf\_RxIndication(const Can\_HwType\*,

[CAN L-PDU ID was found]: Data Length Check (optional)

Software filtering (optional) and L-PDU assignment

const PduInfoType\*)

Copy Data() Copy Data()

Copy Data()

Copy Data()

CanIf\_RxIndication()

**Figure 9.7: Receive indication interrupt driven**

**Receive Interrupt** The [CAN Controller](#page-14-0) indicates a successful reception and triggers a receive interrupt.

**Buffering, normalizing** The [L-PDU](#page-13-3) is normalized and is buffered in the temporary buffer

160 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

were received.

necessary.

[Temp. buffer used = Data normalization necessary]

[Temp. buffer not used = Data normalization not necessary]

«module» LSduR

> --

alt Temporary buffer usage

-

-

[Temp. buffer used = Data normalization necessary]

LSduR\_CanIfRxIndication(PduIdType, const PduInfoType\*)

[Temp. buffer not used = Data normalization not necessary]

**Activity Description**

**Invalidation of CAN hardware object, provide CPU access to CAN**

**mailbox**

LSduR\_CanIfRxIndication()

  -

-

-

AUTOSAR CP R24-11

«Peripheral» CanController

Copy received L-PDU into temporary buffer()

Invalidation of hardware object()

Receive Interrupt()

Invalidation of hardware object()

Copy received L-PDU into temporary buffer()

Receive Interrupt()

The CPU ([CanDrv](#page-13-4)) get exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data

located in [CanDrv](#page-13-4). Each [CanDrv](#page-13-4) owns such a temporary buffer for every [Physical Channel](#page-14-6) only if normalizing of the data is

Validation of hardware object() Validation of hardware object()

«module» Can

[CanIf\\_RxIndication\(\)](#page-124-1). The [HRH](#page-13-17) specifies the CAN RAM [Hardware Object](#page-14-2) and the corresponding [CAN Controller](#page-14-0), which contains the received [L-PDU](#page-13-3). The temporary buffer is referenced to [CanIf](#page-13-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-13-3) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-13-2), the second parameter is the reference on the temporary buffer within the

During is execution of this service the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-14-0) access.

The [CAN Controller](#page-14-0) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

**Indication to [CanIf](#page-13-1)** The reception is indicated to [CanIf](#page-13-1) by calling of

received [L-PDU](#page-13-3).

[L-SDU](#page-13-2).

buffer.

**Receive Indication to the**

**Validation of CAN hardware object, allow access of [CAN](#page-14-0)**

**[Controller](#page-14-0) to CAN**

**upper layer**

**mailbox**

**Software Filtering** The Software Filtering checks, whether the received [L-PDU](#page-13-3) will be

**Data Length Check** If the [L-PDU](#page-13-3) is found, the Data Length of the received [L-PDU](#page-13-3) is

161 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Invalidation of hardware

Check for pending Rx indication()

Copy received L-PDU into temporary buffer()

Validation of hardware

object()

object()

«module» Can

<span id="page-161-0"></span>**9.8 Receive indication (polling mode)**

«module» CanIf

alt Temporary buffer usage

Can\_MainFunction\_Read()

[Temp. buffer used = Data normalization necessary]

[Temp. buffer not used = Data normalization not necessary]

const PduInfoType\*)

Copy data()

Copy data()

CanIf\_RxIndication()

**Figure 9.8: Receive indication polling driven**

162 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Software filtering (optional) and L-PDU assignment

[CAN L-PDU ID was found]: Data Length Check (optional)

CanIf\_RxIndication(const Can\_HwType\*,

«module» LSduR

alt Pending Rx indication [Rx indication pending]

[No Rx indication pending]

alt Temporary buffer usage

--

-

-

LSduR\_CanIfRxIndication(PduIdType, const PduInfoType\*)

[Temp. buffer used = Data normalization necessary]

LSduR\_CanIfRxIndication()

  -

-

-

[Temp. buffer not used = Data normalization not necessary]

Can\_MainFunction\_Read()

BSW Scheduler

loop Cyclic Task of Interface

AUTOSAR CP R24-11

«Peripheral» CanController

**Activity Description**

**Check for new received**

**Receive Indication to the**

**Validation of CAN hardware object, allow access of [CAN](#page-14-0)**

**[Controller](#page-14-0) to CAN**

**upper layer**

**mailbox**

**Invalidation of CAN hardware object, provide CPU access to CAN**

**[L-PDU](#page-13-3)**

**mailbox**

**Cyclic Task [CanDrv](#page-13-4)** The service Can\_MainFunction\_Read() is called by the BSW

**Buffering, normalizing** In case of a new receive event the [L-PDU](#page-13-3) is normalized and is

if normalizing of the data is necessary.

**Software Filtering** The Software Filtering checks, whether the received [L-PDU](#page-13-3) will be

**Data Length Check** If the [L-PDU](#page-13-3) is found, the Data Length of the received [L-PDU](#page-13-3) is

163 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Can\_MainFunction\_Read() checks the underlying [CAN](#page-14-0)

In case of a new receive event the CPU ([CanDrv](#page-13-4)) get exclusive access rights to the CAN mailbox or at least to the corresponding

buffered in the temporary buffer located in [CanDrv](#page-13-4). Each [CanDrv](#page-13-4) owns such a temporary buffer for every [Physical Channel](#page-14-6) only

[CanIf\\_RxIndication\(\)](#page-124-1). The [HRH](#page-13-17) specifies the CAN RAM [Hardware Object](#page-14-2) and the corresponding [CAN Controller](#page-14-0), which contains the received [L-PDU](#page-13-3). The temporary buffer is referenced to [CanIf](#page-13-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-13-3) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

If configured, the corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-13-2), the second parameter is the reference on the temporary buffer

During is execution of this service the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-14-0) access.

The [CAN Controller](#page-14-0) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

[Controller](#page-14-0)(s) about new received [L-PDUs](#page-13-3).

hardware object, where new data were received.

Scheduler.

**Indication to [CanIf](#page-13-1)** The reception is indicated to [CanIf](#page-13-1) by calling of

received [L-PDU](#page-13-3).

within the [L-SDU](#page-13-2).

buffer.

Invalidation of hardware object() Invalidation of hardware object()

Receive Interrupt()

Validation of hardware

Validation of hardware

object()

Receive Interrupt()

object()

«module» Can

Copy data to CANIF receive L-PDU buffer() Copy data to CANIF receive L-PDU buffer()

The CPU ([CanDrv](#page-13-4)) get exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data

<span id="page-163-0"></span>**9.9 Read received data**

«module» LSduR

-

--

\$%&-

**Invalidation of CAN hardware object, provide CPU access to CAN**

**mailbox**

!"

'

 

PduInfoType\*\*)

--

-

 # 

CanIf\_ReadRxPduData()

**Activity Description**

#

CanIf\_ReadRxNotifStatus()

CanIf\_ReadRxPduData(Std\_ReturnType, PduIdType,

-

 - 

LSduR\_CanIfRxIndication(PduIdType, const PduInfoType\*)

CanIf\_ReadRxNotifStatus(CanIf\_NotifStatusType, PduIdType)

-

 

> Read data from CANIF Rx buffer()

**Figure 9.9: Read received data**

164 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Receive Interrupt** The [CAN Controller](#page-14-0) indicates a successful reception and triggers a receive interrupt.

were received.

Reset Indication flag()

Read Indication flag()

[CAN L-PDU ID was found]: Data Length Check()

[L-PDU reception in BasicCAN]: Software filtering and L-PDU

CanIf\_RxIndication(const Can\_HwType\*,

const PduInfoType\*)

Set Indication Flag()

CanIf\_RxIndication()

assignment()

-

  «module» CanIf

AUTOSAR CP R24-11

«Peripheral» CanController

**Buffering, normalizing** The [L-PDU](#page-13-3) is normalized and is buffered in the temporary buffer

**Software Filtering** The Software Filtering checks, whether the received [L-PDU](#page-13-3) will be

**Data Length Check** If the [L-PDU](#page-13-3) is found, the Data Length of the received [L-PDU](#page-13-3) is

**Copy data** The data is copied out of the CAN hardware into the receive [CAN](#page-13-3)

**Read indication status** Times later the upper layer can read the indication status by call of

**Reset indication status** Before [CanIf\\_ReadRxNotifStatus\(\)](#page-96-3) returns, the indication

**Read received data** Times later the upper layer can read the received data by call of [CanIf\\_ReadRxPduData\(\)](#page-94-4). **Read CanIf Rx buffer** [CanIf\\_ReadRxPduData\(\)](#page-94-4) reads the data from [CanIf](#page-13-1) Rx buffer. **E\_OK from [CanIf](#page-13-1)** If [CanIf\\_ReadRxPduData\(\)](#page-94-4) was successful, the request returns E\_OK with valid PduInfoPtr.

165 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Indication Flag** Set indication status flag for the received [L-PDU](#page-13-3) in [CanIf](#page-13-1).

received [L-PDU](#page-13-3).

access.

[L-SDU](#page-13-2).

buffer.

status is reset.

**Receive Indication to the**

**Validation of CAN hardware object, allow access of [CAN](#page-14-0)**

**[Controller](#page-14-0) to CAN**

**upper layer**

**mailbox**

necessary. **Indication to [CanIf](#page-13-1)** The reception is indicated to [CanIf](#page-13-1) by calling of

located in [CanDrv](#page-13-4). Each [CanDrv](#page-13-4) owns such a temporary buffer for every [Physical Channel](#page-14-6) only if normalizing of the data is

[CanIf\\_RxIndication\(\)](#page-124-1). The [HRH](#page-13-17) specifies the CAN RAM [Hardware Object](#page-14-2) and the corresponding [CAN Controller](#page-14-0), which contains the received [L-PDU](#page-13-3). The temporary buffer is referenced to [CanIf](#page-13-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-13-3) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

[L-PDU](#page-13-3) buffers in [CanIf](#page-13-1). During access the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-14-0)

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-13-2), the second parameter is the reference on the temporary buffer within the

The [CAN Controller](#page-14-0) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

[CanIf\\_ReadRxNotifStatus\(\)](#page-96-3). This service can also be used for transmit [L-PDUs](#page-13-3). Then it return the confirmation status.

«module» Can

> --

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

CanIf\_ControllerModeIndication()

Can\_SetControllerMode returns with E\_OK()

Can\_SetControllerMode(Std\_ReturnType, uint8,

Can\_ControllerStateType)

CanIf\_ControllerModeIndication()

Can\_SetControllerMode returns with E\_OK()

CanIf\_ControllerModeIndication(Controller, ControllerMode)

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

CanIf\_ControllerModeIndication()

Can\_SetControllerMode returns with E\_OK()

Can\_SetControllerMode returns with E\_NOT\_OK()

**Figure 9.10: Start CAN network**

[\(Controller, ControllerMode\)](#page-132-1).

166 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

This sequence diagram resembles "Stop CAN network" or "Sleep CAN network".

-

-

-

<span id="page-165-0"></span>**9.10 Start CAN network**

alt CAN Controller Mode [STOPPED]

[STOPPED with direct indication]

<User\_ControllerModeIndication>()

CanIf\_ControllerMode returns with E\_OK()

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

CanIf\_SetControllerMode returns with E\_OK()

CanIf\_SetControllerMode returns with E\_NOT\_OK()

**Activity Description**

<User\_ControllerModeIndication>()

[STARTED]

[SLEEP]

**Loop requesting CAN controller mode consecutively.**

CanIf User «module»

CanIf\_SetControllerMode(Std\_ReturnType, uint8,

CanIf\_SetControllerMode returns with E\_OK()

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

<User\_ControllerModeIndication>()

Can\_ControllerStateType)

CanIf

loop Requesting CAN controller mode consecutively. If mode changed -> CanIf\_ControllerModeIndication()

AUTOSAR CP R24-11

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

 

The Can\_MainFunction\_Mode() is triggered consecutively. It checks the HW if a controller mode has changed. If so, it is notified via a function call of [CanIf\\_ControllerModeIndication](#page-132-1)

 -

 

Disable Wakeup interrupt, if supported()

Can\_MainFunction\_Mode()

 - 

The upper layer calls [CanIf\\_SetControllerMode](#page-86-2)

mode for the requested CAN controller.

on the controllers. The following reaction depends on the controller and its current operation mode

[\(ControllerId, CAN\\_CS\\_STARTED\)](#page-86-2) to request STARTED

This is only done in case of requesting "STARTED" mode. If " SLEEP" mode of CAN controller is requested, here the wake up interrupts are enabled. In case of "STOPPED", nothing happens.

During function call Can\_SetControllerMode(Controller, Can\_ControllerStateType), the CanDrv enters the request into the hardware of the CAN controller. This may mean that the controller mode transitions directly, but it could mean that it takes a few milliseconds until the controller changes its state. It depends

The former request Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request [CanIf\\_SetControllerMode\(\)](#page-86-2). The Can\_MainFunction\_Mode() detects the successful mode

asynchronously via [CanIf\\_ControllerModeIndication](#page-132-1)

During the former request Can\_SetControllerMode() the function [CanIf\\_ControllerModeIndication\(Controller,](#page-132-1) [CAN\\_CS\\_STARTED\)](#page-132-1) is called to inform the CanIf directly about the

Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request

During the former request Can\_SetControllerMode() the function [CanIf\\_ControllerModeIndication\(Controller,](#page-132-1) [CAN\\_CS\\_STARTED\)](#page-132-1) is called to inform the CanIf directly about the successful mode transition (because the mode was already started). When [CanIf\\_ControllerModeIndication](#page-132-1) [\(Controller, CAN\\_CS\\_STARTED\)](#page-132-1) returned, the request Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request

[CanIf\\_ControllerModeIndication\(Controller,](#page-132-1)

transition of the CAN controller and inform the CanIf

[\(Controller, CAN\\_CS\\_STARTED\)](#page-132-1).

[CAN\\_CS\\_STARTED\)](#page-132-1) returned, the request

successful mode transition. When

[CanIf\\_SetControllerMode\(\)](#page-86-2).

[CanIf\\_SetControllerMode\(\)](#page-86-2).

167 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

This transition is not allowed -> E\_NOT\_OK.

**The upper layer requests " STARTED" mode of the desired CAN controller**

**CanDrv disables wake up interrupts, if supported**

**CanDrv requests the CAN controller to transition into the requested mode ( CAN\_CS\_STARTED).**

**CAN controller was in STOPPED mode**

**CAN controller was in STOPPED mode and the CAN controller transitions very fast so that mode indication is called during**

**transition request**

**CAN controller was in STARTED mode**

**CAN controller was in**

**SLEEP mode**

<span id="page-167-0"></span>**9.11 BusOff notification**

<User\_ControllerBusOff>(uint8)

<User\_ControllerBusOff>()

**Activity Description**

**BusOff indication to CAN**

**BusOff indication to upper**

**Interface**

**layer (CanSM)**

<User\_ControllerBusOff>

«module» CanIf

«module» Can

> -

-

necessary()

necessary()

-

CanIf\_ControllerBusOff()

**Figure 9.11: BusOff notification**

BusOff is notified to the CanIf by calling of

BusOff is notified to the upper layer by calling of

**Stop CAN controller** CAN controller is set to STOPPED mode by the CAN Driver, if

[CanIf\\_ControllerBusOff\(\)](#page-127-3)

[<User\\_ControllerBusOff>\(\)](#page-140-2)

168 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIf\_ControllerBusOff(uint8)

Reset transmit queue()

**BusOff detection interrupt** The CAN controller signals a BusOff event.

necessary.

-- --

 

 

Set CAN Controller to STOPPED mode, if

BusOff Detection()

Set CAN Controller to STOPPED mode, if

-

BusOff Detection()

AUTOSAR CP R24-11

«Peripheral» CanController

<span id="page-168-0"></span>**9.12 BusOff recovery**

<User\_ControllerBusOff>

opt CAN controller [BUSSOFF]

[STOPPED]

<User\_ControllerModeIndication>()

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

CanIf\_SetControllerMode()

<User\_ControllerBusOff>(uint8)

<User\_ControllerBusOff>()

«module» CanIf

loop Requesting CAN controller mode consecutively. If mode changed -> CanIf\_ControllerModeIndication().

CanIf\_SetControllerMode(Std\_ReturnType, uint8, Can\_ControllerStateType)

«module» Can

> -

Reset transmit queue()

CanIf\_ControllerBusOff(uint8)

CanIf\_ControllerBusOff()

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

Can\_SetContollerMode()

Can\_SetControllerMode(Std\_ReturnType, uint8,

Can\_ControllerStateType)

CanIf\_ControllerModeIndication()

**Figure 9.12: BusOff recovery**

169 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

-

 -- --

 -

Set CAN controller to STOPPED mode, if necessary()

BusOff Detection()

Can\_MainFunction\_Mode()

Set CAN controller to STOPPED mode, if necessary()

-

Reset CAN controller, if necessary()

request CAN controller mode transition to START()

BusOff Detection()

-

 -- -

 -

-

AUTOSAR CP R24-11

«Peripheral» CanController

**Activity Description**

**BusOff indication to upper**

**Upper Layer (CanSM) initiates BusOff Recovery**

**layer**

**BusOff detection interrupt** The CAN controller signals a BusOff event.

necessary **BusOff indication to [CanIf](#page-13-1)** BusOff is notified to the [CanIf](#page-13-1) by calling of

.

**Stop CAN controller** CAN controller is set to STOPPED mode by the [CanDrv](#page-13-4), if

[CanIf](#page-13-1) will be reset.

[CAN\\_CS\\_STARTED\)](#page-86-2). **Restart of CAN controller** The driver restarts the CAN controller by call of

**CAN controller started** [CanDrv](#page-13-4) informs [CanIf](#page-13-1) about the successful start by calling

[CanIf\\_ControllerBusOff\(\)](#page-127-3). The transmit buffers inside

After a time specified by the BusOff Recovery algorithm the

Can\_SetControllerMode(Controller, CAN\_CS\_STARTED)

[CanIf\\_ControllerModeIndication\(\)](#page-132-1). [CanIf](#page-13-1) informs in turn

BusOff is notified to the upper layer by calling of

[CanIf\\_SetControllerMode\(ControllerId,](#page-86-2)

[<User\\_ControllerBusOff>\(\)](#page-140-2)

Recovery process itself in initiated by

upper layers about the mode change.

170 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-170-0"></span>**10 Configuration specification**

<span id="page-170-1"></span>**10.1 Containers and configuration parameters**

tion data are described in [\[1,](#page-16-2) Specification of CAN Driver].

SWS\_BSWGeneral].

[specification"](#page-82-0).

all information to configure the [CanIf](#page-13-1).

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the [\[8,](#page-16-9) chapter 10.1 "Introduction to configuration specification" in

[Section](#page-170-1) [10.1](#page-170-1) specifies the structure (containers) and the parameters of the CanIf.

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe [Chapter](#page-28-0) [7](#page-28-0) ["Functional specification"](#page-28-0) and [Chapter](#page-82-0) [8](#page-82-0) ["API](#page-82-0)

The listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configuration tool shall extract

The CanIf has access to the [CanDrv](#page-13-4) configuration data. All public CanDrv configura-

171 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

+subContainer

+subContainer

CanIfCtrlCfg: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+subContainer

**Figure 10.1: Overview about CAN Interface configuration containers**

**Description** This container includes all necessary configuration sub-containers according the CAN Interface configuration structure.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[CanIfCtrlDrvCfg](#page-225-1) 1..\* Configuration parameters for all the underlying CAN Driver

provided. 5

172 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

+subContainer

+subContainer

+subContainer

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTrcvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-171-2"></span>modules are aggregated under this container. For each CAN Driver module a seperate instance of this container has to be

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> CanIfDispatchCfg: EcucParamConfContainerDef

CanIfCtrlDrvCfg: EcucParamConfContainerDef

CanIfTrcvDrvCfg: EcucParamConfContainerDef

**[ECUC\_CanIf\_00244] Definition of EcucModuleDef CanIf** d

**Container Name Multiplicity Scope / Dependency**

lowerMultiplicity = 1 upperMultiplicity = \*

+container

+container

+container

+container

+container

+container

**Module Name** CanIf

**Post-Build Variant Support** true

<span id="page-171-0"></span>**10.1.1 CanIf**

**Included Containers**

<span id="page-171-1"></span>lowerMultiplicity = 0 upperMultiplicity = \*

CanIfInitCfg: EcucParamConfContainerDef

CanIfPublicCfg: EcucParamConfContainerDef

CanIfPrivateCfg: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

upperMultiplicity = 1 lowerMultiplicity = 1

AUTOSAR CP R24-11

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhRangeCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

The callback functions defined in this container are common to all configured CAN Driver / CAN Transceiver Driver modules.

addressed CAN transceivers by each underlying CAN Transceiver Driver module. For each CAN transceiver Driver a seperate instance of this container shall be provided.

+container

+container

+subContainer

CanIfPrivateCfg: EcucParamConfContainerDef

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfBufferCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTrcvDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

4

[CanIfDispatchCfg](#page-211-1) 1 Callback functions provided by upper layer modules of the CanIf.

[CanIfInitCfg](#page-188-1) 1 This container contains the init parameters of the CAN Interface. [CanIfPrivateCfg](#page-173-1) 1 This container contains the private configuration (parameters) of

[CanIfPublicCfg](#page-176-1) 1 This container contains the public configuration (parameters) of

[CanIfTrcvDrvCfg](#page-227-1) 0..\* This container contains the configuration (parameters) of all

CanIfPublicCfg: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

CanIfCtrlDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> CanIfInitCfg: EcucParamConfContainerDef

**Figure 10.2: AR\_EcucDef\_CanIf**

173 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

lowerMultiplicity = 1 upperMultiplicity = 1

+container

+container

+container

+container

CanIfDispatchCfg: EcucParamConfContainerDef

the CAN Interface.

the CAN Interface.

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

c

**[ECUC\_CanIf\_00245] Definition of EcucParamConfContainerDef CanIfPrivateCfg**

**Description** This container contains the private configuration (parameters) of the CAN Interface.

CanIfTTGeneral 0..1 CanIfTTGeneral is specified in the SWS TTCAN Interface and

<span id="page-173-3"></span>**[ECUC\_CanIf\_00827] Definition of EcucBooleanParamDef CanIfFixedBuffer** d

**Description** This parameter defines if the buffer element length shall be fixed to 8 Bytes for buffers to which only PDUs < 8 Bytes are assigned.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

174 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

If\_00675), and used.

<span id="page-173-2"></span>TRUE: Minimum buffer element length is fixed to 8 Bytes. FALSE: Buffer element length depends on the configured length of the referenced global PDUs (see ECUC\_

defines if and in which way TTCAN is supported.

This container is only included and valid if TTCAN is supported by the controller, enabled (see CanIfSupportTTCAN, ECUC\_Can

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

EcuC\_00078).

[CanIfFixedBuffer](#page-173-2) 1 [\[ECUC\\_CanIf\\_00827\]](#page-173-3) [CanIfPrivateDataLengthCheck](#page-174-1) 1 [\[ECUC\\_CanIf\\_00617\]](#page-174-2) [CanIfPrivateSoftwareFilterType](#page-174-0) 1 [\[ECUC\\_CanIf\\_00619\]](#page-174-3) [CanIfSupportTTCAN](#page-175-0) 1 [\[ECUC\\_CanIf\\_00675\]](#page-175-1)

<span id="page-173-0"></span>**10.1.2 CanIfPrivateCfg**

<span id="page-173-1"></span>**Container Name** CanIfPrivateCfg

**Parameter Name** CanIfFixedBuffer **Parent Container** [CanIfPrivateCfg](#page-173-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Parent Container** [CanIf](#page-171-2)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

d

c

4

<span id="page-174-2"></span>**[ECUC\_CanIf\_00617] Definition of EcucBooleanParamDef CanIfPrivateData**

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** CanIfPrivateDataLengthCheck

**Description** Selects whether Data Length Check is supported.

<span id="page-174-1"></span>True: Enabled False: Disabled

**Link time** –

**Post-build time** –

<span id="page-174-3"></span>**[ECUC\_CanIf\_00619] Definition of EcucEnumerationParamDef CanIfPrivateSoft-**

**Description** Selects the desired software filter mechanism for reception only. Each implemented

Range: Types implemented software filtering methods

<span id="page-174-0"></span>software filtering method is identified by this enumeration number.

BINARY Selects Binary Filter method. INDEX Selects Index Filter method. LINEAR Selects Linear Filter method.

TABLE Selects Table Filter method.

dependency: BasicCAN reception must be enabled by referenced parameter Can HandleType of the CAN Driver module via CanIfHrhIdSymRef for at least one HRH.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

175 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Parent Container** [CanIfPrivateCfg](#page-173-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanIfPrivateSoftwareFilterType

**Type** EcucEnumerationParamDef

**Parent Container** [CanIfPrivateCfg](#page-173-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**wareFilterType** d

c

c

**Range**

c

**LengthCheck** d

<span id="page-175-1"></span>**[ECUC\_CanIf\_00675] Definition of EcucBooleanParamDef CanIfSupportTTCAN** d

**Pre-compile time** X All Variants

CanIfPrivateDataLengthCheck: EcucBooleanParamDef defaultValue = True

TABLE: EcucEnumerationLiteralDef

+literal

CanIfFixedBuffer: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.3: AR\_EcucDef\_CanIfPrivateCfg**

176 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIfPrivateSoftwareFilterType: EcucEnumerationParamDef

> BINARY: EcucEnumerationLiteralDef

INDEX: EcucEnumerationLiteralDef

+literal

+literal

**Link time** –

**Post-build time** –

LINEAR: EcucEnumerationLiteralDef

+parameter

+parameter

+parameter

+literal

<span id="page-175-0"></span>TRUE: TTCAN is supported. FALSE: TTCAN is not supported, only normal CAN

**Parameter Name** CanIfSupportTTCAN **Parent Container** [CanIfPrivateCfg](#page-173-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

CanIfPrivateCfg: EcucParamConfContainerDef

+container

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Description** Defines whether TTCAN is supported.

communication is possible.

**[ECUC\_CanIf\_00246] Definition of EcucParamConfContainerDef CanIfPublicCfg**

**Description** This container contains the public configuration (parameters) of the CAN Interface.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[CanIfSecurityEventRefs](#page-241-1) 0..1 Container for the references to IdsMEvent elements representing

177 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

the security events that the CanIf module shall report to the IdsM in case the coresponding security related event occurs (and if CanIfEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

by vendor-specific security events.

**Tags:** atp.Status=draft

[CanIfBusMirroringSupport](#page-177-0) 1 [\[ECUC\\_CanIf\\_00847\]](#page-177-2) [CanIfDevErrorDetect](#page-177-3) 1 [\[ECUC\\_CanIf\\_00614\]](#page-177-4) [CanIfEnableSecurityEventReporting](#page-177-1) 1 [\[ECUC\\_CanIf\\_00848\]](#page-177-5) [CanIfGlobalTimeSupport](#page-178-0) 1 [\[ECUC\\_CanIf\\_00854\]](#page-178-1) [CanIfMetaDataSupport](#page-178-2) 0..1 [\[ECUC\\_CanIf\\_00824\]](#page-178-3) [CanIfPublicCddHeaderFile](#page-179-1) 0..\* [\[ECUC\\_CanIf\\_00671\]](#page-179-2) [CanIfPublicCtrlPnEnable](#page-179-0) 1 [\[ECUC\\_CanIf\\_00866\]](#page-179-3) [CanIfPublicHandleTypeEnum](#page-180-1) 1 [\[ECUC\\_CanIf\\_00742\]](#page-180-2) [CanIfPublicMultipleDrvSupport](#page-180-0) 1 [\[ECUC\\_CanIf\\_00612\]](#page-180-3) [CanIfPublicPnSupport](#page-181-2) 1 [\[ECUC\\_CanIf\\_00772\]](#page-181-3) [CanIfPublicReadRxPduDataApi](#page-181-0) 1 [\[ECUC\\_CanIf\\_00607\]](#page-181-4) [CanIfPublicReadRxPduNotifyStatusApi](#page-181-1) 1 [\[ECUC\\_CanIf\\_00608\]](#page-181-5) [CanIfPublicReadTxPduNotifyStatusApi](#page-182-0) 1 [\[ECUC\\_CanIf\\_00609\]](#page-182-2) [CanIfPublicSetDynamicTxIdApi](#page-182-1) 1 [\[ECUC\\_CanIf\\_00610\]](#page-182-3) [CanIfPublicTrcvPnEnable](#page-183-2) 1 [\[ECUC\\_CanIf\\_00865\]](#page-183-3) [CanIfPublicTxBuffering](#page-183-0) 1 [\[ECUC\\_CanIf\\_00618\]](#page-183-4) [CanIfPublicTxConfirmPollingSupport](#page-183-1) 1 [\[ECUC\\_CanIf\\_00733\]](#page-183-5) [CanIfPublicWakeupCheckValidByNM](#page-184-1) 0..1 [\[ECUC\\_CanIf\\_00741\]](#page-184-2) [CanIfPublicWakeupCheckValidSupport](#page-184-0) 1 [\[ECUC\\_CanIf\\_00611\]](#page-184-3) [CanIfSetBaudrateApi](#page-185-0) 0..1 [\[ECUC\\_CanIf\\_00838\]](#page-185-2) [CanIfTriggerTransmitSupport](#page-185-1) 1 [\[ECUC\\_CanIf\\_00844\]](#page-185-3) [CanIfTxOfflineActiveSupport](#page-186-1) 1 [\[ECUC\\_CanIf\\_00837\]](#page-186-2) [CanIfVersionInfoApi](#page-186-3) 1 [\[ECUC\\_CanIf\\_00613\]](#page-186-4) [CanIfWakeupSupport](#page-186-0) 1 [\[ECUC\\_CanIf\\_00843\]](#page-186-5)

<span id="page-176-0"></span>**10.1.3 CanIfPublicCfg**

<span id="page-176-1"></span>**Container Name** CanIfPublicCfg

**Parent Container** [CanIf](#page-171-2)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

d

<span id="page-177-2"></span>**[ECUC\_CanIf\_00847] Definition of EcucBooleanParamDef CanIfBusMirroring**

<span id="page-177-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

<span id="page-177-4"></span>**[ECUC\_CanIf\_00614] Definition of EcucBooleanParamDef CanIfDevErrorDetect** d

<span id="page-177-3"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-177-5"></span>**[ECUC\_CanIf\_00848] Definition of EcucBooleanParamDef CanIfEnableSecurity**

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

<span id="page-177-1"></span>5

178 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

false: reporting is disabled. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Support** d

c

c

d

**Parameter Name** CanIfBusMirroringSupport

**Type** EcucBooleanParamDef

**Description** Enable support for Bus Mirroring.

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanIfDevErrorDetect **Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanIfEnableSecurityEventReporting

**Multiplicity** 1

**Value Configuration Class**

**EventReporting** *Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Multiplicity** 1

4

<span id="page-178-1"></span>**[ECUC\_CanIf\_00854] Definition of EcucBooleanParamDef CanIfGlobalTimeSup-**

**Link time** –

**Post-build time** –

**Description** Enables/Disables the Global Time APIs used when hardware timestamping is

**Link time** –

<span id="page-178-2"></span>**Post-build time** –

**Description** Enable support for dynamic ID handling using L-SDU MetaData.

<span id="page-178-3"></span>**[ECUC\_CanIf\_00824] Definition of EcucBooleanParamDef CanIfMetaDataSup-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

179 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Parameter Name** CanIfGlobalTimeSupport

**Type** EcucBooleanParamDef

**Parameter Name** CanIfMetaDataSupport

**Type** EcucBooleanParamDef

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

<span id="page-178-0"></span>supported.

**Tags:** atp.Status=draft

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

**port**

d

c

**port** d

*Status:* DRAFT

4

<span id="page-179-2"></span>**[ECUC\_CanIf\_00671] Definition of EcucStringParamDef CanIfPublicCddHeader**

**Description** Defines header files for callback functions which shall be included in case of CDDs.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Indicates whether Partial Network function is enabled or disabled in CanDrv.

**Link time** –

**Post-build time** –

5

180 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-179-0"></span>• True: Enabled • False: Disabled

<span id="page-179-3"></span>**[ECUC\_CanIf\_00866] Definition of EcucBooleanParamDef CanIfPublicCtrlPnEn-**

**Pre-compile time** X All Variants

<span id="page-179-1"></span>Range of characters is 1.. 32.

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

c

**able** d

**File** d

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfPublicCddHeaderFile

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucStringParamDef

**Multiplicity** 0..\*

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfPublicCtrlPnEnable

**Type** EcucBooleanParamDef

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**Pre-compile time** X All Variants

4

<span id="page-180-2"></span>**[ECUC\_CanIf\_00742] Definition of EcucEnumerationParamDef CanIfPublicHan-**

**Description** This parameter is used to configure the Can\_HwHandleType. The Can\_HwHandleType

**Pre-compile time** X All Variants

UINT8 –

**Link time** –

**Post-build time** –

<span id="page-180-3"></span>**[ECUC\_CanIf\_00612] Definition of EcucBooleanParamDef CanIfPublicMultiple**

**Pre-compile time** X All Variants

dependency: Can\_HwHandleType

<span id="page-180-0"></span>True: Enabled False: Disabled

**Link time** –

**Post-build time** –

181 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-180-1"></span>represents the hardware object handles of a CAN hardware unit. For CAN hardware units with more than 255 HW objects the extended range shall be used (UINT16).

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Value Configuration Class**

**DrvSupport** d

**Parameter Name** CanIfPublicHandleTypeEnum

**Type** EcucEnumerationParamDef

**Parameter Name** CanIfPublicMultipleDrvSupport

**Description** Selects support for multiple CAN Drivers.

**Range** UINT16 –

c

c

c

**dleTypeEnum** d

<span id="page-181-3"></span>**[ECUC\_CanIf\_00772] Definition of EcucBooleanParamDef CanIfPublicPnSupport**

**Description** Selects support of Partial Network features in CanIf. True: Enabled False: Disabled

**Link time** –

**Post-build time** –

<span id="page-181-4"></span>**[ECUC\_CanIf\_00607] Definition of EcucBooleanParamDef CanIfPublicReadRx**

**Description** Enables / Disables the API CanIf\_ReadRxPduData() for reading received L-SDU data.

**Pre-compile time** X All Variants

<span id="page-181-0"></span>True: Enabled False: Disabled

**Link time** –

**Post-build time** –

<span id="page-181-5"></span>**[ECUC\_CanIf\_00608] Definition of EcucBooleanParamDef CanIfPublicReadRx**

**Description** Enables and disables the API for reading the notification status of receive L-PDUs.

<span id="page-181-1"></span>5

182 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

True: Enabled False: Disabled

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-181-2"></span>**Pre-compile time** X All Variants

d

c

c

**Parameter Name** CanIfPublicPnSupport **Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanIfPublicReadRxPduDataApi

**Parameter Name** CanIfPublicReadRxPduNotifyStatusApi

**Multiplicity** 1

**Value Configuration Class**

**PduDataApi** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**PduNotifyStatusApi** d

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucBooleanParamDef

4

<span id="page-182-2"></span>**[ECUC\_CanIf\_00609] Definition of EcucBooleanParamDef CanIfPublicReadTx**

**Description** Enables and disables the API for reading the notification status of transmit L-PDUs.

**Link time** –

**Post-build time** –

<span id="page-182-3"></span>**[ECUC\_CanIf\_00610] Definition of EcucBooleanParamDef CanIfPublicSetDy-**

**Description** Enables and disables the API for reconfiguration of the CAN Identifier for each Transmit

**Pre-compile time** X All Variants

True: Enabled False: Disabled

**Link time** –

**Post-build time** –

183 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X All Variants

<span id="page-182-0"></span>True: Enabled False: Disabled

**Link time** – **Post-build time** –

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanIfPublicSetDynamicTxIdApi

<span id="page-182-1"></span>L-PDU.

**Parameter Name** CanIfPublicReadTxPduNotifyStatusApi

**PduNotifyStatusApi** d

**Multiplicity** 1

**Value Configuration Class**

**namicTxIdApi** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

c

c

c

<span id="page-183-3"></span>**[ECUC\_CanIf\_00865] Definition of EcucBooleanParamDef CanIfPublicTrcvPnEn-**

**Pre-compile time** X All Variants

**Description** Indicates whether Partial Network function is enabled or disabled in CanTrcv.

**Link time** –

**Post-build time** –

<span id="page-183-4"></span>**[ECUC\_CanIf\_00618] Definition of EcucBooleanParamDef CanIfPublicTxBuffer-**

**Description** Enables and disables the buffering of transmit L-PDUs (rejected by the CanDrv) within

**Link time** –

**Post-build time** –

<span id="page-183-5"></span>**[ECUC\_CanIf\_00733] Definition of EcucBooleanParamDef CanIfPublicTxConfirm**

**Description** Configuration parameter to enable/disable the API to poll for Tx Confirmation state.

<span id="page-183-1"></span>5

184 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X All Variants

<span id="page-183-0"></span>the CAN Interface module. True: Enabled False: Disabled

<span id="page-183-2"></span>True: Enabled False: Disabled

**able** d

c

c

**ing** d

**Parameter Name** CanIfPublicTrcvPnEnable

**Type** EcucBooleanParamDef

**Parameter Name** CanIfPublicTxBuffering

**Type** EcucBooleanParamDef

**Parameter Name** CanIfPublicTxConfirmPollingSupport

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Multiplicity** 1

**Value Configuration Class**

**PollingSupport** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

4

**Link time** –

**Post-build time** –

dependency: CAN State Manager module

<span id="page-184-2"></span>**[ECUC\_CanIf\_00741] Definition of EcucBooleanParamDef CanIfPublicWakeup**

**Description** If enabled, only NM messages shall validate a detected wake-up event in CanIf. If

True: Enabled False: Disabled

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

True: Enabled False: Disabled

**Value Configuration Class Pre-compile time** X All Variants

Support and shall only be configurable, if it is enabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: CanIfPublicWakeupCheckValidSupport

<span id="page-184-3"></span>**[ECUC\_CanIf\_00611] Definition of EcucBooleanParamDef CanIfPublicWakeup**

<span id="page-184-0"></span>5

185 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-184-1"></span>disabled, all received messages corresponding to a configured Rx PDU shall validate such a wake-up event. This parameter depends on CanIfPublicWakeupCheckValid

**Value Configuration Class**

**CheckValidByNM** d

c

**Scope / Dependency** scope: local

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanIfPublicWakeupCheckValidSupport

**Description** Selects support for wake up validation

**Multiplicity Configuration Class**

**Value Configuration Class**

**CheckValidSupport** d

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

c

**Parameter Name** CanIfPublicWakeupCheckValidByNM

**Pre-compile time** X All Variants

4

<span id="page-185-2"></span>**[ECUC\_CanIf\_00838] Definition of EcucBooleanParamDef CanIfSetBaudrateApi**

**Description** Configuration parameter to enable/disable the CanIf\_SetBaudrate API to change the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-185-3"></span>**[ECUC\_CanIf\_00844] Definition of EcucBooleanParamDef CanIfTriggerTransmit**

**Description** Enables the CanIf\_TriggerTransmit API at Pre-Compile-Time. Therefore, this parameter

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

186 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-185-1"></span>defines if there shall be support for trigger transmit transmissions. TRUE: Enabled

API shall be supported. Otherwise the API is not supported.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-185-0"></span>baud rate of a CAN Controller. If this parameter is set to true the CanIf\_SetBaudrate

**Link time** – **Post-build time** –

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfSetBaudrateApi **Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfTriggerTransmitSupport

**Type** EcucBooleanParamDef

FALSE: Disabled

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Multiplicity** 1

**Default value** true **Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

c

**Support** d

<span id="page-186-2"></span>**[ECUC\_CanIf\_00837] Definition of EcucBooleanParamDef CanIfTxOfflineActive**

**Description** Determines wether TxOffLineActive feature (see SWS\_CANIF\_00072) is supported by

**Pre-compile time** X All Variants

<span id="page-186-1"></span>CanIf. True: Enabled False: Disabled

**Link time** –

**Post-build time** –

<span id="page-186-4"></span>**[ECUC\_CanIf\_00613] Definition of EcucBooleanParamDef CanIfVersionInfoApi** d

**Pre-compile time** X All Variants

**Description** Enables and disables the API for reading the version information about the CAN

**Link time** –

**Post-build time** –

<span id="page-186-5"></span>**[ECUC\_CanIf\_00843] Definition of EcucBooleanParamDef CanIfWakeupSupport**

**Description** Enables the CanIf\_CheckWakeup API at Pre-Compile-Time. Therefore, this parameter

5

187 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-186-0"></span>defines if there shall be support for wake-up. TRUE: Enabled FALSE: Disabled

True: Enabled False: Disabled

**Support** d

c

c

d

**Parameter Name** CanIfTxOfflineActiveSupport

**Type** EcucBooleanParamDef

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfVersionInfoApi **Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanIfWakeupSupport **Parent Container** [CanIfPublicCfg](#page-176-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

<span id="page-186-3"></span>Interface.

CanIfPublicReadRxPduNotifyStatusApi: EcucBooleanParamDef defaultValue = False

CanIfPublicSetDynamicTxIdApi: EcucBooleanParamDef defaultValue = False

CanIfDevErrorDetect: EcucBooleanParamDef defaultValue = false

CanIfPublicTxBuffering: EcucBooleanParamDef defaultValue = False

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

CanIfPublicWakeupCheckValidByNM: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxOfflineActiveSupport: EcucBooleanParamDef defaultValue = False

UINT16: EcucEnumerationLiteralDef

CanIfGlobalTimeSupport: EcucBooleanParamDef

UINT8: EcucEnumerationLiteralDef

+literal

+literal

+parameter

CanIfWakeupSupport: EcucBooleanParamDef defaultValue = true

CanIfPublicCddHeaderFile: EcucStringParamDef minLength = 1 maxLength = 32 lowerMultiplicity = 0 upperMultiplicity = \*

CanIfPublicMultipleDrvSupport: EcucBooleanParamDef defaultValue = true

4

**Link time** – **Post-build time** –

> CanIfVersionInfoApi: EcucBooleanParamDef defaultValue = false

CanIfPublicTxConfirmPollingSupport: EcucBooleanParamDef

> CanIfSetBaudrateApi: EcucBooleanParamDef defaultValue = False lowerMultiplicity = 0 upperMultiplicity = 1

CanIfBusMirroringSupport: EcucBooleanParamDef defaultValue = false

CanIfTriggerTransmitSupport: EcucBooleanParamDef defaultValue = true

CanIfPublicHandleTypeEnum: EcucEnumerationParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

CanIfEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

CanIfSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.4: AR\_EcucDef\_CanIfPublicCfg**

188 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIfPublicPnSupport: EcucBooleanParamDef defaultValue = false

CanIfMetaDataSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanIfPublicReadTxPduNotifyStatusApi: EcucBooleanParamDef defaultValue = False

CanIfPublicReadRxPduDataApi: EcucBooleanParamDef defaultValue = false

CanIfPublicWakeupCheckValidSupport: EcucBooleanParamDef defaultValue = False

**Scope / Dependency** scope: ECU

CanIfPublicCfg: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

c

CanIfPublicTrcvPnEnable: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

<span id="page-188-1"></span>**Figure 10.5: AR\_EcucDef\_CanIfPublicCfg2**

<span id="page-188-2"></span>**[ECUC\_CanIf\_00247] Definition of EcucParamConfContainerDef CanIfInitCfg** d

**Description** This container contains the init parameters of the CAN Interface.

[CanIfInitCfgSet](#page-189-0) 1 [\[ECUC\\_CanIf\\_00623\]](#page-189-1) [CanIfMaxBufferSize](#page-189-2) 0..1 [\[ECUC\\_CanIf\\_00828\]](#page-189-3) [CanIfMaxRxPduCfg](#page-190-0) 0..1 [\[ECUC\\_CanIf\\_00830\]](#page-190-1) [CanIfMaxTxPduCfg](#page-190-2) 0..1 [\[ECUC\\_CanIf\\_00829\]](#page-190-3)

[CanIfBufferCfg](#page-239-1) 0..\* This container contains the Txbuffer configuration. Multiple

[CanIfInitHohCfg](#page-231-1) 0..\* This container contains the references to the configuration setup

[CanIfRxPduCfg](#page-200-1) 0..\* This container contains the configuration (parameters) of each

5

189 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

of each underlying CAN Driver.

receive CAN L-PDU.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

CanIfPublicCtrlPnEnable: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

buffers with different sizes could be configured. If CanIfBuffer Size (ECUC\_CanIf\_00834) equals 0, the CanIf Tx L-PDU only refers via this CanIfBufferCfg the corresponding CanIfHthCfg.

The SHORT-NAME of "CanIfRxPduConfig" container itself represents the symolic name of Receive L-PDU.

SDUTYPE\_8, and ACCEPTANCEFIELD\_32.

This L-SDU produces a meta data item of type CAN\_ID\_32 and TIMETUPLE\_TYPE\_PTR, and, depending on CanIfRxPdu XLParams, meta data items of type PRIORITYID\_16, VLAN\_16,

CanIfPublicCfg: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

<span id="page-188-0"></span>**10.1.4 CanIfInitCfg**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Container Name** CanIfInitCfg **Parent Container** [CanIf](#page-171-2)

transmit CAN L-PDU. It has to be configured as often as a

The SHORT-NAME of "CanIfTxPduConfig" container represents

This L-SDU consumes a meta data item of type CAN\_ID\_32, and, depending on CanIfTxPduXLParams, meta data items of type PRIORITYID\_16, VLAN\_16, SDUTYPE\_8, and

transmit CAN L-PDU is needed.

ACCEPTANCEFIELD\_32.

the symolic name of Transmit L-PDU.

<span id="page-189-0"></span>structure shall contain the post build initialization data for the CAN Interface for all

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-189-2"></span>post-build loadable implementation using static memory allocation.

4

[CanIfTxPduCfg](#page-192-1) 0..\* This container contains the configuration (parameters) of a

<span id="page-189-1"></span>**[ECUC\_CanIf\_00623] Definition of EcucStringParamDef CanIfInitCfgSet** d

underlying CAN Dirvers. constant to CanIf\_ConfigType

**Description** Selects the CAN Interface specific configuration setup. This type of the external data

<span id="page-189-3"></span>**[ECUC\_CanIf\_00828] Definition of EcucIntegerParamDef CanIfMaxBufferSize** d

5

190 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Description** Maximum total size of all Tx buffers. This parameter is needed only in case of

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanIfInitCfgSet **Parent Container** [CanIfInitCfg](#page-188-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** CanIfMaxBufferSize **Parent Container** [CanIfInitCfg](#page-188-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**Included Containers**

c

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

<span id="page-190-1"></span>**[ECUC\_CanIf\_00830] Definition of EcucIntegerParamDef CanIfMaxRxPduCfg** d

**Description** Maximum number of Pdus. This parameter is needed only in case of post-build

**Post-build time** –

**Post-build time** –

<span id="page-190-3"></span>**[ECUC\_CanIf\_00829] Definition of EcucIntegerParamDef CanIfMaxTxPduCfg** d

**Description** Maximum number of Pdus. This parameter is needed only in case of post-build

<span id="page-190-2"></span>loadable implementation using static memory allocation.

5

191 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-190-0"></span>loadable implementation using static memory allocation.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** CanIfMaxRxPduCfg

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [CanIfInitCfg](#page-188-1)

**Scope / Dependency** scope: local

**Parameter Name** CanIfMaxTxPduCfg **Parent Container** [CanIfInitCfg](#page-188-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

CanIfInitCfg: EcucParamConfContainerDef

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

lowerMultiplicity = 1 upperMultiplicity = 1

+container

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

> CanIfInitCfgSet: EcucStringParamDef

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfMaxBufferSize: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+subContainer

+subContainer

+parameter

+parameter

**Figure 10.6: AR\_EcucDef\_CanIfInitCfg**

192 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

+parameter

CanIfMaxTxPduCfg: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CanIfMaxRxPduCfg: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

minLength = 1 maxLength = 32

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

<span id="page-192-2"></span>**[ECUC\_CanIf\_00248] Definition of EcucParamConfContainerDef CanIfTxPduCfg**

**Description** This container contains the configuration (parameters) of a transmit CAN L-PDU. It has

Transmit L-PDU.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[CanIfTxPduCanId](#page-193-0) 0..1 [\[ECUC\\_CanIf\\_00592\]](#page-193-2) [CanIfTxPduCanIdMask](#page-193-1) 0..1 [\[ECUC\\_CanIf\\_00823\]](#page-193-3) [CanIfTxPduCanIdType](#page-194-1) 0..1 [\[ECUC\\_CanIf\\_00590\]](#page-194-2) [CanIfTxPduId](#page-194-0) 1 [\[ECUC\\_CanIf\\_00591\]](#page-194-3) [CanIfTxPduPnFilterPdu](#page-195-1) 0..1 [\[ECUC\\_CanIf\\_00773\]](#page-195-2) [CanIfTxPduReadNotifyStatus](#page-195-0) 1 [\[ECUC\\_CanIf\\_00589\]](#page-195-3) [CanIfTxPduTriggerTransmit](#page-196-1) 0..1 [\[ECUC\\_CanIf\\_00840\]](#page-196-2) [CanIfTxPduTruncation](#page-196-3) 1 [\[ECUC\\_CanIf\\_00845\]](#page-196-4) [CanIfTxPduType](#page-196-0) 1 [\[ECUC\\_CanIf\\_00593\]](#page-196-5) [CanIfTxPduBufferRef](#page-197-0) 1 [\[ECUC\\_CanIf\\_00831\]](#page-197-1) [CanIfTxPduRef](#page-197-2) 1 [\[ECUC\\_CanIf\\_00603\]](#page-197-3)

CanIfTTTxFrameTriggering 0..1 CanIfTTTxFrameTriggering is specified in the SWS TTCAN

[CanIfTxPduXLParams](#page-199-0) 0..1 CAN XL parameters. Identifies the CanIfTxPduCfg as CAN XL PDU.

193 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

and ACCEPTANCEFIELD\_32.

<span id="page-192-1"></span>to be configured as often as a transmit CAN L-PDU is needed.

The SHORT-NAME of "CanIfTxPduConfig" container represents the symolic name of

This L-SDU consumes a meta data item of type CAN\_ID\_32, and, depending on CanIf TxPduXLParams, meta data items of type PRIORITYID\_16, VLAN\_16, SDUTYPE\_8,

> Interface and defines Frame trigger for TTCAN transmission. This container is only included and valid if TTCAN is supported by the controller, enabled (see CanIfSupportTTCAN, ECUC\_Can

If\_00675), and a joblist is used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-192-0"></span>**10.1.5 CanIfTxPduCfg**

**Container Name** CanIfTxPduCfg **Parent Container** [CanIfInitCfg](#page-188-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

d

<span id="page-193-2"></span>**[ECUC\_CanIf\_00592] Definition of EcucIntegerParamDef CanIfTxPduCanId** d

**Description** CAN Identifier of transmit CAN L-PDUs used by the CAN Driver for CAN L-PDU

<span id="page-193-0"></span>transmission. Range: 11 Bit For Standard CAN Identifier ... 29 Bit For Extended CAN

The CAN Identifier may be omitted for dynamic transmit L-PDUs and CAN XL PDUs.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-193-3"></span>**[ECUC\_CanIf\_00823] Definition of EcucIntegerParamDef CanIfTxPduCanIdMask**

**Description** Identifier mask which denotes relevant bits in the CAN Identifier. This parameter may

dependency: Not relevant if CanIfTxPduXLParams is configured and CanIfXLSduType

<span id="page-193-1"></span>be used to keep parts of the CAN Identifier of dynamic transmit L-PDUs static. Range:

11 bits for Standard CAN Identifier, 29 bits for Extended CAN Identifier.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

194 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Parameter Name** CanIfTxPduCanId **Parent Container** [CanIfTxPduCfg](#page-192-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfTxPduCanIdMask **Parent Container** [CanIfTxPduCfg](#page-192-1)

**Type** EcucIntegerParamDef **Range** 0 .. 3758096383 **Default value** 3758096383 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

identifier

is not 3.

<span id="page-194-2"></span>**[ECUC\_CanIf\_00590] Definition of EcucEnumerationParamDef CanIfTxPduCanId**

**Description** Type of CAN Identifier of the transmit CAN L-PDU used by the CAN Driver module for

EXTENDED\_CAN CAN frame with extended identifier (29 bits) EXTENDED\_FD\_CAN CAN FD frame with extended identifier (29 bits) STANDARD\_CAN CAN frame with standard identifier (11 bits)

STANDARD\_FD\_CAN CAN FD frame with standard identifier (11 bits)

dependency: Not relevant if CanIfTxPduXLParams is configured and CanIfXLSduType

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-194-1"></span>CAN L-PDU transmission.

is not 3, otherwise mandatory.

<span id="page-194-3"></span>**[ECUC\_CanIf\_00591] Definition of EcucIntegerParamDef CanIfTxPduId** d

<span id="page-194-0"></span>Range: 0..max. number of CantTxPduIds

**Link time** –

**Post-build time** –

195 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** ECU wide unique, symbolic handle for transmit CAN L-SDU.

withAuto = true

**Type** d

**Range**

c

c

**Parameter Name** CanIfTxPduCanIdType **Parent Container** [CanIfTxPduCfg](#page-192-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfTxPduId **Parent Container** [CanIfTxPduCfg](#page-192-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-195-2"></span>**[ECUC\_CanIf\_00773] Definition of EcucBooleanParamDef CanIfTxPduPnFilter**

**Description** If CanIfPublicPnFilterSupport is enabled, by this parameter PDUs could be configured

<span id="page-195-3"></span>**[ECUC\_CanIf\_00589] Definition of EcucBooleanParamDef CanIfTxPduReadNo-**

**Description** Enables and disables transmit confirmation for each transmit CAN L-SDU for reading

196 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-195-0"></span>its notification status.

True: Enabled False: Disabled

controller, the corresponding controller applies no CanIfPnFilter.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: CanIfPublicReadTxPduNotifyStatusApi must be enabled.

dependency: This parameter shall only be configurable if CanIfPublicPnSupport equals

<span id="page-195-1"></span>which will pass the CanIfPnFilter. If there is no CanIfTxPduPnFilterPdu configured per

**Pdu** d

c

c

**tifyStatus** d

**Parameter Name** CanIfTxPduPnFilterPdu **Parent Container** [CanIfTxPduCfg](#page-192-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

True.

**Parameter Name** CanIfTxPduReadNotifyStatus

**Type** EcucBooleanParamDef

**Parent Container** [CanIfTxPduCfg](#page-192-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-196-2"></span>**[ECUC\_CanIf\_00840] Definition of EcucBooleanParamDef CanIfTxPduTrigger**

<span id="page-196-4"></span>**[ECUC\_CanIf\_00845] Definition of EcucBooleanParamDef CanIfTxPduTruncation**

<span id="page-196-5"></span>**[ECUC\_CanIf\_00593] Definition of EcucEnumerationParamDef CanIfTxPduType**

**Description** Enables/disables truncation of PDUs that exceed the configured size.

<span id="page-196-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-196-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-196-0"></span>STATIC CAN ID is defined at compile-time.

**Link time** X VARIANT-LINK-TIME

**Description** Determines if or if not CanIf shall use the trigger transmit API for this PDU.

**Transmit** d

c

d

c

d

**Parameter Name** CanIfTxPduTriggerTransmit

**Type** EcucBooleanParamDef

**Parameter Name** CanIfTxPduTruncation **Parent Container** [CanIfTxPduCfg](#page-192-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfTxPduType **Parent Container** [CanIfTxPduCfg](#page-192-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Description** Defines the type of each transmit CAN L-PDU.

**Range** DYNAMIC CAN ID is defined at runtime.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

197 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Value Configuration Class**

**Parent Container** [CanIfTxPduCfg](#page-192-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

<span id="page-197-0"></span>4

<span id="page-197-1"></span>**[ECUC\_CanIf\_00831] Definition of EcucReferenceDef CanIfTxPduBufferRef** d

<span id="page-197-3"></span>**[ECUC\_CanIf\_00603] Definition of EcucReferenceDef CanIfTxPduRef** d

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

198 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Description** Configurable reference to a CanIf buffer configuration.

<span id="page-197-2"></span>COM-Stack.

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfTxPduBufferRef **Parent Container** [CanIfTxPduCfg](#page-192-1)

**Type** Reference to [CanIfBufferCfg](#page-239-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfTxPduRef **Parent Container** [CanIfTxPduCfg](#page-192-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

c

c

c

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> CanIfTxPduId: EcucIntegerParamDef

CanIfTxPduCanIdType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

CanIfTxPduReadNotifyStatus: EcucBooleanParamDef defaultValue = false

+parameter

CanIfTxPduRef: EcucReferenceDef

+literal

+literal

+literal

+literal

CanIfTxPduCanId: EcucIntegerParamDef

CanIfTxPduCanIdMask: EcucIntegerParamDef

CanIfTxPduType: EcucEnumerationParamDef

CanIfTxPduTriggerTransmit: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxPduXLParams: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.7: AR\_EcucDef\_CanIfTxPduCfg**

**[ECUC\_CanIf\_00855] Definition of EcucParamConfContainerDef CanIfTxPduXL-**

199 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

EcucReferenceDef

CanIfTxPduBufferRef: upperMultiplicity = \*

+destination

+parameter

+parameter

+literal

+literal

STATIC: EcucEnumerationLiteralDef DYNAMIC: EcucEnumerationLiteralDef

CanIfTxPduPnFilterPdu: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxPduTruncation: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

STANDARD\_FD\_CAN: EcucEnumerationLiteralDef EXTENDED\_FD\_CAN: EcucEnumerationLiteralDef

STANDARD\_CAN: EcucEnumerationLiteralDef EXTENDED\_CAN: EcucEnumerationLiteralDef

+destination

CanIfBufferCfg: EcucParamConfContainerDef lowerMultiplicity = 0

min = 0 max = 4294967295 withAuto = true symbolicNameValue = true

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

<span id="page-198-0"></span>**10.1.6 CanIfTxPduXLParams**

**Params** d

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 3758096383 defaultValue = 3758096383 lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Container Name** CanIfTxPduXLParams **Parent Container** [CanIfTxPduCfg](#page-192-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

low container [CanIfRxPduXLParams.](#page-207-1)

tainer [CanIfRxPduXLParams.](#page-207-1)

tainer [CanIfRxPduXLParams.](#page-207-1)

[CanIfRxPduXLParams.](#page-207-1)

c

**Description** CAN XL parameters. Identifies the CanIfTxPduCfg as CAN XL PDU.

**Parameter Name Multiplicity ECUC ID**

[CanIfXLAcceptanceField](#page-199-1) 0..1 [\[ECUC\\_CanIf\\_00859\]](#page-207-2) [CanIfXLPriorityId](#page-199-2) 0..1 [\[ECUC\\_CanIf\\_00856\]](#page-208-3) [CanIfXLSduType](#page-199-3) 0..1 [\[ECUC\\_CanIf\\_00858\]](#page-208-4) [CanIfXLVcid](#page-199-4) 0..1 [\[ECUC\\_CanIf\\_00857\]](#page-208-5)

<span id="page-199-1"></span>For parameter table [\[ECUC\\_CanIf\\_00859\]](#page-207-2) [CanIfXLAcceptanceField,](#page-207-0) see definition be-

<span id="page-199-2"></span>For parameter table [\[ECUC\\_CanIf\\_00856\]](#page-208-3) [CanIfXLPriorityId,](#page-208-0) see definition below con-

<span id="page-199-3"></span>For parameter table [\[ECUC\\_CanIf\\_00858\]](#page-208-4) [CanIfXLSduType,](#page-208-1) see definition below con-

<span id="page-199-4"></span>For parameter table [\[ECUC\\_CanIf\\_00857\]](#page-208-5) [CanIfXLVcid,](#page-208-2) see definition below container

200 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-199-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

CanIfXLPriorityId: EcucIntegerParamDef

min = 0 max = 2047 lowerMultiplicity = 0 upperMultiplicity = 1 CanIfXLVcid: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 CanIfXLSduType: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 CanIfXLAcceptanceField: EcucIntegerParamDef

+parameter

+parameter

**Figure 10.8: AR\_EcucDef\_CanIfTxPduXLParams**

<span id="page-200-2"></span>**[ECUC\_CanIf\_00249] Definition of EcucParamConfContainerDef CanIfRxPduCfg**

**Description** This container contains the configuration (parameters) of each receive CAN L-PDU.

201 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

name of Receive L-PDU.

+parameter

+parameter

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-200-1"></span>The SHORT-NAME of "CanIfRxPduConfig" container itself represents the symolic

PTR, and, depending on CanIfRxPduXLParams, meta data items of type PRIORITYID\_16, VLAN\_16, SDUTYPE\_8, and ACCEPTANCEFIELD\_32.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This L-SDU produces a meta data item of type CAN\_ID\_32 and TIMETUPLE\_TYPE\_

CanIfTxPduXLParams: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-200-0"></span>**10.1.7 CanIfRxPduCfg**

**Container Name** CanIfRxPduCfg **Parent Container** [CanIfInitCfg](#page-188-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

d

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Included Parameters**

**Included Containers**

c

c

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanIfRxPduCanId **Parent Container** [CanIfRxPduCfg](#page-200-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

[CanIfRxPduCanId](#page-201-0) 0..1 [\[ECUC\\_CanIf\\_00598\]](#page-201-1) [CanIfRxPduCanIdMask](#page-202-0) 0..1 [\[ECUC\\_CanIf\\_00822\]](#page-202-2) [CanIfRxPduCanIdType](#page-202-1) 0..1 [\[ECUC\\_CanIf\\_00596\]](#page-202-3) [CanIfRxPduDataLength](#page-203-0) 1 [\[ECUC\\_CanIf\\_00599\]](#page-203-2) [CanIfRxPduDataLengthCheck](#page-203-1) 1 [\[ECUC\\_CanIf\\_00846\]](#page-203-3) [CanIfRxPduId](#page-204-0) 1 [\[ECUC\\_CanIf\\_00597\]](#page-204-2) [CanIfRxPduReadData](#page-204-1) 1 [\[ECUC\\_CanIf\\_00600\]](#page-204-3) [CanIfRxPduReadNotifyStatus](#page-205-0) 1 [\[ECUC\\_CanIf\\_00595\]](#page-205-1) [CanIfRxPduHrhIdRef](#page-205-2) 1 [\[ECUC\\_CanIf\\_00602\]](#page-205-3) [CanIfRxPduRef](#page-205-4) 1 [\[ECUC\\_CanIf\\_00601\]](#page-205-5)

[CanIfRxPduCanIdRange](#page-210-0) 0..1 Optional container that allows to map a range of CAN Ids to one PduId. [CanIfRxPduXLParams](#page-207-1) 0..1 CAN XL parameters. Identifies the CanIfRxPduCfg as CAN XL PDU. CanIfTTRxFrameTriggering 0..1 CanIfTTRxFrameTriggering is specified in the SWS TTCAN

<span id="page-201-1"></span>**[ECUC\_CanIf\_00598] Definition of EcucIntegerParamDef CanIfRxPduCanId** d

**Description** CAN Identifier of Receive CAN L-PDUs used by the CAN Interface. Exa: Software

Interface and defines Frame trigger for TTCAN reception. This container is only included and valid if TTCAN is supported by the controller, enabled (see CanIfSupportTTCAN, ECUC\_Can

If\_00675), and a joblist is used for reception.

<span id="page-201-0"></span>Filtering. This parameter is used if exactly one Can Identifier is assigned to the Pdu. If a range is assigned then the CanIfRxPduCanIdRange parameter shall be used. Range: 11 Bit For Standard CAN Identifier ... 29 Bit For Extended CAN identifier

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

202 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-202-2"></span>**[ECUC\_CanIf\_00822] Definition of EcucIntegerParamDef CanIfRxPduCanIdMask**

**Description** Identifier mask which denotes relevant bits in the CAN Identifier. This parameter

<span id="page-202-0"></span>defines a CAN Identifier range in an alternative way to CanIfRxPduCanIdRange. It identifies the bits of the configured CAN Identifier that must match the received CAN Identifier. Range: 11 bits for Standard CAN Identifier, 29 bits for Extended CAN

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

EXTENDED\_CAN CAN 2.0 or CAN FD frame with extended

EXTENDED\_FD\_CAN CAN FD frame with extended identifier (29 bits) EXTENDED\_NO\_FD\_CAN CAN 2.0 frame with extended identifier (29 bits) STANDARD\_CAN CAN 2.0 or CAN FD frame with standard

STANDARD\_FD\_CAN CAN FD frame with standard identifier (11 bits)

STANDARD\_NO\_FD\_CAN CAN 2.0 frame with standard identifier (11 bits)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

identifier (29 bits)

identifier (11 bits)

<span id="page-202-3"></span>**[ECUC\_CanIf\_00596] Definition of EcucEnumerationParamDef CanIfRxPduCanId**

**Description** CAN Identifier of receive CAN L-PDUs used by the CAN Driver for CAN L-PDU

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

203 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

d

c

**Type** d

**Range**

**Parameter Name** CanIfRxPduCanIdMask **Parent Container** [CanIfRxPduCfg](#page-200-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911 **Default value** 536870911 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfRxPduCanIdType **Parent Container** [CanIfRxPduCfg](#page-200-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

<span id="page-202-1"></span>reception.

**Value Configuration Class**

Identifier.

4

<span id="page-203-2"></span>**[ECUC\_CanIf\_00599] Definition of EcucIntegerParamDef CanIfRxPduDataLength**

**Description** Data length of the received CAN L-PDUs used by the CAN Interface. This information

64 then CanIfRxPduXLParams must be present.

<span id="page-203-3"></span>**[ECUC\_CanIf\_00846] Definition of EcucBooleanParamDef CanIfRxPduData**

**Description** This parameter switches the message specific data length check. True: Data length

will be executed during the reception of this PDU.

5

204 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

discrete DLC for CAN FD L-PDUs > 8 bytes.

is not 3, otherwise mandatory.

**Scope / Dependency** scope: local

**Parameter Name** CanIfRxPduDataLength

**Type** EcucIntegerParamDef

**Parent Container** [CanIfRxPduCfg](#page-200-1)

**Multiplicity** 1

**Value Configuration Class**

**LengthCheck** d

**Range** 0 .. 2048 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfRxPduDataLengthCheck

**Parent Container** [CanIfRxPduCfg](#page-200-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Value Configuration Class**

c

d

c

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: Not relevant if CanIfRxPduXLParams is configured and CanIfXLSduType

<span id="page-203-0"></span>is used for Data Length Check. Additionally it might specify the valid bits in case of the

The data area size of a CAN L-PDU can have a range from 0 to 2048 bytes.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If CanIfRxPduDataLength > 8 then CanIfRxPduCanIdType must not be STANDARD\_NO\_FD\_CAN or EXTENDED\_NO\_FD\_CAN If CanIfRxPduDataLength >

<span id="page-203-1"></span>check will be executed during the reception of this PDU. False: No data length check

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-204-0"></span>4

<span id="page-204-2"></span>**[ECUC\_CanIf\_00597] Definition of EcucIntegerParamDef CanIfRxPduId** d

**Description** ECU wide unique, symbolic handle for receive CAN L-SDU. It shall fulfill ANSI/ AUTOSAR definitions for constant defines. Range: 0..max. number of defined CanRxPduIds

**Link time** –

**Post-build time** –

<span id="page-204-3"></span>**[ECUC\_CanIf\_00600] Definition of EcucBooleanParamDef CanIfRxPduReadData**

205 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Description** Enables and disables the Rx buffering for reading of received L-SDU data. True: Enabled False: Disabled

<span id="page-204-1"></span>is not 3. withAuto = true

**Pre-compile time** X All Variants

dependency: Not relevant if CanIfRxPduXLParams is configured and CanIfXLSduType

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Scope / Dependency** scope: local

**Parameter Name** CanIfRxPduId **Parent Container** [CanIfRxPduCfg](#page-200-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfRxPduReadData **Parent Container** [CanIfRxPduCfg](#page-200-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

d

c

<span id="page-205-1"></span>**[ECUC\_CanIf\_00595] Definition of EcucBooleanParamDef CanIfRxPduReadNo-**

**Description** Enables and disables receive indication for each receive CAN L-SDU for reading its

<span id="page-205-3"></span>**[ECUC\_CanIf\_00602] Definition of EcucReferenceDef CanIfRxPduHrhIdRef** d

**Description** The HRH to which Rx L-PDU belongs to, is referred through this parameter.

<span id="page-205-5"></span>**[ECUC\_CanIf\_00601] Definition of EcucReferenceDef CanIfRxPduRef** d

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-205-4"></span>COM-Stack.

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

5

206 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-205-2"></span>dependency: CanIfPublicReadRxPduNotifyStatusApi must be enabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

dependency: This information has to be derived from the CAN Driver configuration.

<span id="page-205-0"></span>notification status.

True: Enabled False: Disabled

**tifyStatus** d

**Parameter Name** CanIfRxPduReadNotifyStatus

**Parent Container** [CanIfRxPduCfg](#page-200-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanIfRxPduHrhIdRef **Parent Container** [CanIfRxPduCfg](#page-200-1)

**Type** Reference to [CanIfHrhCfg](#page-233-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanIfRxPduRef **Parent Container** [CanIfRxPduCfg](#page-200-1)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

CanIfRxPduCanId: EcucIntegerParamDef

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

CanIfRxPduDataLength: EcucIntegerParamDef

CanIfRxPduDataLengthCheck: EcucBooleanParamDef defaultValue = true

min = 0 max = 2048

4

CanIfRxPduId: EcucIntegerParamDef

CanIfRxPduReadData: EcucBooleanParamDef defaultValue = false

CanIfRxPduHrhIdRef: EcucReferenceDef

CanIfRxPduReadNotifyStatus: EcucBooleanParamDef defaultValue = false

> CanIfRxPduRef: EcucReferenceDef

CanIfRxPduCanIdType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

**Scope / Dependency** scope: ECU

+reference

+parameter

+reference

+parameter

+parameter

<span id="page-206-0"></span>**10.1.8 CanIfRxPduXLParams**

**Params** d

+parameter

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

c

**Post-build time** X VARIANT-POST-BUILD

+destination

+literal

+destination

+literal

+literal

+literal

+literal

+literal

+parameter

+parameter

**Figure 10.9: AR\_EcucDef\_CanIfRxPduCfg**

**[ECUC\_CanIf\_00860] Definition of EcucParamConfContainerDef CanIfRxPduXL-**

207 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhIdSymRef: EcucChoiceReferenceDef requiresSymbolicNameValue = true

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

STANDARD\_CAN: EcucEnumerationLiteralDef EXTENDED\_CAN: EcucEnumerationLiteralDef

STANDARD\_FD\_CAN: EcucEnumerationLiteralDef EXTENDED\_FD\_CAN: EcucEnumerationLiteralDef

STANDARD\_NO\_FD\_CAN: EcucEnumerationLiteralDef EXTENDED\_NO\_FD\_CAN: EcucEnumerationLiteralDef

**Container Name** CanIfRxPduXLParams **Parent Container** [CanIfRxPduCfg](#page-200-1)

**Parameter Name** CanIfXLAcceptanceField

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CanIfRxPduXLParams,](#page-207-1) [CanIfTxPduXLParams](#page-199-0) **Description** Acceptance field of a CAN XL message.

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Field** d

**Description** CAN XL parameters. Identifies the CanIfRxPduCfg as CAN XL PDU.

**Parameter Name Multiplicity ECUC ID**

[CanIfXLAcceptanceField](#page-207-0) 0..1 [\[ECUC\\_CanIf\\_00859\]](#page-207-2) [CanIfXLPriorityId](#page-208-0) 0..1 [\[ECUC\\_CanIf\\_00856\]](#page-208-3) [CanIfXLSduType](#page-208-1) 0..1 [\[ECUC\\_CanIf\\_00858\]](#page-208-4) [CanIfXLVcid](#page-208-2) 0..1 [\[ECUC\\_CanIf\\_00857\]](#page-208-5)

<span id="page-207-2"></span>**[ECUC\_CanIf\_00859] Definition of EcucIntegerParamDef CanIfXLAcceptance**

<span id="page-207-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Not relevant for CanIfXLSduType = 3.

208 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-207-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-208-3"></span>**[ECUC\_CanIf\_00856] Definition of EcucIntegerParamDef CanIfXLPriorityId** d

<span id="page-208-4"></span>**[ECUC\_CanIf\_00858] Definition of EcucIntegerParamDef CanIfXLSduType** d

<span id="page-208-5"></span>**[ECUC\_CanIf\_00857] Definition of EcucIntegerParamDef CanIfXLVcid** d

<span id="page-208-2"></span>5

209 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Parent Container** [CanIfRxPduXLParams,](#page-207-1) [CanIfTxPduXLParams](#page-199-0) **Description** Virtual CAN network ID of a CAN XL message.

<span id="page-208-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-208-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** CanIfXLPriorityId

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Range** 0 .. 2047 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanIfXLSduType

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanIfXLVcid

**Parent Container** [CanIfRxPduXLParams,](#page-207-1) [CanIfTxPduXLParams](#page-199-0)

**Description** SDU type of a CAN XL message.

**Parent Container** [CanIfRxPduXLParams,](#page-207-1) [CanIfTxPduXLParams](#page-199-0)

**Description** Priority ID of a CAN XL message.

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

CanIfXLPriorityId: EcucIntegerParamDef

min = 0 max = 2047 lowerMultiplicity = 0 upperMultiplicity = 1 CanIfXLVcid: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 CanIfXLSduType: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 CanIfXLAcceptanceField: EcucIntegerParamDef

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**Figure 10.10: AR\_EcucDef\_CanIfRxPduXLParams**

**[ECUC\_CanIf\_00743] Definition of EcucParamConfContainerDef CanIfRxPduCan**

210 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

+parameter

+parameter

+parameter

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-209-0"></span>**10.1.9 CanIfRxPduCanIdRange**

**IdRange** d

CanIfRxPduXLParams: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Type** EcucIntegerParamDef

<span id="page-210-0"></span>**Container Name** CanIfRxPduCanIdRange

**Description** Optional container that allows to map a range of CAN Ids to one PduId.

[CanIfRxPduCanIdRangeLowerCanId](#page-210-1) 1 [\[ECUC\\_CanIf\\_00745\]](#page-210-2) [CanIfRxPduCanIdRangeUpperCanId](#page-210-3) 1 [\[ECUC\\_CanIf\\_00744\]](#page-210-4)

<span id="page-210-2"></span>**[ECUC\_CanIf\_00745] Definition of EcucIntegerParamDef CanIfRxPduCanId**

**Description** Lower CAN Identifier of a receive CAN L-PDU for identifier range definition, in which all

<span id="page-210-4"></span>**[ECUC\_CanIf\_00744] Definition of EcucIntegerParamDef CanIfRxPduCanId**

**Description** Upper CAN Identifier of a receive CAN L-PDU for identifier range definition, in which all

5

211 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-210-3"></span>CAN Ids are mapped to one PduId.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-210-1"></span>CAN Ids are mapped to one PduId.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** CanIfRxPduCanIdRangeLowerCanId

**Parameter Name** CanIfRxPduCanIdRangeUpperCanId

**Parent Container** [CanIfRxPduCanIdRange](#page-210-0)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Parent Container** [CanIfRxPduCanIdRange](#page-210-0)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Parent Container** [CanIfRxPduCfg](#page-200-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**RangeLowerCanId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**RangeUpperCanId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

c

c

4

**[ECUC\_CanIf\_00250] Definition of EcucParamConfContainerDef CanIfDispatch**

212 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Description** Callback functions provided by upper layer modules of the CanIf. The callback

Transceiver Driver modules.

[CanIfDispatchUserCheckTrcvWakeFlagIndicationName](#page-212-1) 0..1 [\[ECUC\\_CanIf\\_00791\]](#page-212-2) [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-212-0) 0..1 [\[ECUC\\_CanIf\\_00792\]](#page-212-3) [CanIfDispatchUserClearTrcvWufFlagIndicationName](#page-213-1) 0..1 [\[ECUC\\_CanIf\\_00789\]](#page-213-2) [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-213-0) 0..1 [\[ECUC\\_CanIf\\_00790\]](#page-213-3) [CanIfDispatchUserConfirmCtrlPnAvailabilityName](#page-214-0) 0..1 [\[ECUC\\_CanIf\\_00867\]](#page-214-1) [CanIfDispatchUserConfirmCtrlPnAvailabilityUL](#page-215-1) 0..1 [\[ECUC\\_CanIf\\_00868\]](#page-215-2) [CanIfDispatchUserConfirmPnAvailabilityName](#page-215-0) 0..1 [\[ECUC\\_CanIf\\_00819\]](#page-215-3) [CanIfDispatchUserConfirmPnAvailabilityUL](#page-216-1) 0..1 [\[ECUC\\_CanIf\\_00820\]](#page-216-2) [CanIfDispatchUserCtrlBusOffName](#page-216-0) 0..1 [\[ECUC\\_CanIf\\_00525\]](#page-216-3) [CanIfDispatchUserCtrlBusOffUL](#page-217-0) 1 [\[ECUC\\_CanIf\\_00547\]](#page-217-1) [CanIfDispatchUserCtrlModeIndicationName](#page-218-1) 0..1 [\[ECUC\\_CanIf\\_00683\]](#page-218-2) [CanIfDispatchUserCtrlModeIndicationUL](#page-218-0) 1 [\[ECUC\\_CanIf\\_00684\]](#page-218-3) [CanIfDispatchUserTrcvModeIndicationName](#page-219-1) 0..1 [\[ECUC\\_CanIf\\_00685\]](#page-219-2) [CanIfDispatchUserTrcvModeIndicationUL](#page-219-0) 0..1 [\[ECUC\\_CanIf\\_00686\]](#page-219-3) [CanIfDispatchUserValidateWakeupEventName](#page-220-1) 0..1 [\[ECUC\\_CanIf\\_00531\]](#page-220-2) [CanIfDispatchUserValidateWakeupEventUL](#page-220-0) 0..1 [\[ECUC\\_CanIf\\_00549\]](#page-220-3)

**Parameter Name Multiplicity ECUC ID**

**Scope / Dependency** scope: local

**Container Name** CanIfDispatchCfg

**Parent Container** [CanIf](#page-171-2)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-211-0"></span>**10.1.10 CanIfDispatchCfg**

c

**Cfg** d

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-211-1"></span>functions defined in this container are common to all configured CAN Driver / CAN

<span id="page-212-1"></span>VARIANT-POST-BUILD

<span id="page-212-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-212-2"></span>**[ECUC\_CanIf\_00791] Definition of EcucFunctionNameDef CanIfDispatchUser**

**Description** This parameter defines the name of <User\_CheckTrcvWakeFlagIndication>. If CanIf

parameter shall be configurable.

**Post-build time** –

**Post-build time** –

<span id="page-212-3"></span>**[ECUC\_CanIf\_00792] Definition of EcucEnumerationParamDef CanIfDispatch**

**Description** This parameter defines the upper layer module to which the CheckTrcvWakeFlag

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

213 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

Support, CanIfPublicTrcvPnEnable

**Parameter Name** CanIfDispatchUserCheckTrcvWakeFlagIndicationUL

**Range** CAN\_SM CAN State Manager

DispatchUserCheckTrcvWakeFlagIndicationUL equals CAN\_SM the name of <User\_ CheckTrcvWakeFlagIndication> is fixed. If it equals CDD, the name is selectable. If Can IfPublicPnSupport equals True and CanIfPublicTrcvPnEnable equals True, this

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanIfDispatchUserCheckTrcvWakeFlagIndicationUL, CanIfPublicPn

Indication from the Driver modules have to be routed. If CanIfPublicPnSupport equals True and CanIfPublicTrcvPnEnable equals True, this parameter shall be configurable.

**Parameter Name** CanIfDispatchUserCheckTrcvWakeFlagIndicationName

**CheckTrcvWakeFlagIndicationName** d

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**UserCheckTrcvWakeFlagIndicationUL** d

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

<span id="page-213-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-213-2"></span>**[ECUC\_CanIf\_00789] Definition of EcucFunctionNameDef CanIfDispatchUser**

**Description** This parameter defines the name of <User\_ClearTrcvWufFlagIndication>. If CanIf

parameter shall be configurable.

**Post-build time** –

**Post-build time** –

<span id="page-213-3"></span>**[ECUC\_CanIf\_00790] Definition of EcucEnumerationParamDef CanIfDispatch**

<span id="page-213-0"></span>5

214 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Description** This parameter defines the upper layer module to which the ClearTrcvWufFlag

Support, CanIfPublicTrcvPnEnable

**Parameter Name** CanIfDispatchUserClearTrcvWufFlagIndicationUL

**Post-build time** –

**Parameter Name** CanIfDispatchUserClearTrcvWufFlagIndicationName

**Scope / Dependency** scope: ECU

**ClearTrcvWufFlagIndicationName** d

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**UserClearTrcvWufFlagIndicationUL** d

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Value Configuration Class**

c

c

**Link time** X VARIANT-LINK-TIME,

DispatchUserClearTrcvWufFlagIndicationUL equals CAN\_SM the name of <User\_ ClearTrcvWufFlagIndication> is fixed. If it equals CDD, the name is selectable. If CanIf PublicPnSupport equals True and CanIfPublicTrcvPnEnable equals True, this

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanIfDispatchUserClearTrcvWufFlagIndicationUL, CanIfPublicPn

Indication from the Driver modules have to be routed. If CanIfPublicPnSupport equals True and CanIfPublicTrcvPnEnable equals True, this parameter shall be configurable.

dependency: CanIfPublicPnSupport, CanIfPublicTrcvPnEnable

VARIANT-POST-BUILD

<span id="page-214-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

<span id="page-214-1"></span>**[ECUC\_CanIf\_00867] Definition of EcucFunctionNameDef CanIfDispatchUser**

**Description** This parameter defines the name of <User\_ConfirmCtrlPnAvailability>. If CanIf

**Post-build time** –

**Post-build time** –

215 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIfPublicCtrlPnEnable

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

DispatchUserConfirmCtrlPnAvailabilityUL equals CAN\_SM the name of <User\_Confirm CtrlPnAvailability> is fixed. If it equals CDD, the name is selectable. If CanIfPublicPn Support equals True and CanIfPublicCtrlPnEnable equals True, this parameter shall be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanIfDispatchUserConfirmCtrlPnAvailabilityUL,CanIfPublicPnSupport,

dependency: CanIfPublicPnSupport, CanIfPublicTrcvPnEnable

**Range** CAN\_SM CAN State Manager

**Parameter Name** CanIfDispatchUserConfirmCtrlPnAvailabilityName

configurable.

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**ConfirmCtrlPnAvailabilityName** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucFunctionNameDef

**Multiplicity Configuration Class**

**Value Configuration Class**

c

VARIANT-POST-BUILD

<span id="page-215-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-215-2"></span>**[ECUC\_CanIf\_00868] Definition of EcucEnumerationParamDef CanIfDispatch**

**Description** This parameter defines the upper layer module to which the ConfirmCtrlPnAvailability

CDD Complex Driver

**Post-build time** –

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

UserConfirmPnAvailabilityUL equals CAN\_SM the name of <User\_ConfirmPn Availability> is fixed. If it equals CDD, the name is selectable. If CanIfPublicPnSupport equals True and CanIfPublicTrcvPnEnable equals True, this parameter shall be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

dependency: CanIfPublicPnSupport, CanIfPublicCtrlPnEnable

<span id="page-215-3"></span>**[ECUC\_CanIf\_00819] Definition of EcucFunctionNameDef CanIfDispatchUser**

**Description** This parameter defines the name of <User\_ConfirmPnAvailability>. If CanIfDispatch

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

216 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-215-1"></span>notification from the Driver modules have to be routed. If CanIfPublicPnSupport equals True and CanIfPublicCtrlPnEnable equals True, this parameter shall be configurable.

**UserConfirmCtrlPnAvailabilityUL** d

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**ConfirmPnAvailabilityName** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucFunctionNameDef

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Parameter Name** CanIfDispatchUserConfirmCtrlPnAvailabilityUL

**Parameter Name** CanIfDispatchUserConfirmPnAvailabilityName

configurable.

**Range** CAN\_SM CAN State Manager

4

<span id="page-216-2"></span>**[ECUC\_CanIf\_00820] Definition of EcucEnumerationParamDef CanIfDispatch**

**Description** This parameter defines the upper layer module to which the ConfirmPnAvailability

**Post-build time** –

**Post-build time** –

<span id="page-216-3"></span>**[ECUC\_CanIf\_00525] Definition of EcucFunctionNameDef CanIfDispatchUserCtrl**

5

217 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Description** This parameter defines the name of <User\_ControllerBusOff>. This parameter

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-216-0"></span>depends on the parameter CanIfDispatchUserCtrlBusOffUL. If CanIfDispatchUserCtrl BusOffUL equals CAN\_SM the name of <User\_ControllerBusOff> is fixed. If CanIf DispatchUserCtrlBusOffUL equals CDD, the name of <User\_ControllerBusOff> is

dependency: CanIfPublicPnSupport, CanIfPublicTrcvPnEnable

dependency: CanIfDispatchUserConfirmPnAvailabilityUL, CanIfPublicPnSupport, CanIf

<span id="page-216-1"></span>notification from the Driver modules have to be routed. If CanIfPublicPnSupport equals True and CanIfPublicTrcvPnEnable equals True, this parameter shall be configurable.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Post-build time** –

PublicTrcvPnEnable

**Range** CAN\_SM CAN State Manager

**Parameter Name** CanIfDispatchUserConfirmPnAvailabilityUL

**Scope / Dependency** scope: ECU

**UserConfirmPnAvailabilityUL** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfDispatchUserCtrlBusOffName

selectable.

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Length** 1-32

**Multiplicity Configuration Class**

**Value Configuration Class**

**BusOffName** d

c

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucEnumerationParamDef

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

dependency: CanIfDispatchUserCtrlBusOffUL

<span id="page-217-1"></span>**[ECUC\_CanIf\_00547] Definition of EcucEnumerationParamDef CanIfDispatch**

**Description** This parameter defines the upper layer (UL) module to which the notifications of all

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

the provider of <User\_ControllerBusOff>.

**Post-build time** –

218 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Range** CAN\_SM CAN State Manager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-217-0"></span>ControllerBusOff events from the CAN Driver modules have to be routed via <User\_ ControllerBusOff>. There is no possibility to configure no upper layer (UL) module as

**Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfDispatchUserCtrlBusOffUL

**Type** EcucEnumerationParamDef

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**UserCtrlBusOffUL** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

c

<span id="page-218-2"></span>**[ECUC\_CanIf\_00683] Definition of EcucFunctionNameDef CanIfDispatchUserCtrl**

**Description** This parameter defines the name of <User\_ControllerModeIndication>. This parameter

of <User\_ControllerModeIndication> is selectable.

**Post-build time** –

**Post-build time** –

dependency: CanIfDispatchUserCtrlModeIndicationUL

<span id="page-218-3"></span>**[ECUC\_CanIf\_00684] Definition of EcucEnumerationParamDef CanIfDispatch**

**Description** This parameter defines the upper layer (UL) module to which the notifications of all

**Post-build time** –

219 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

ControllerModeIndication>.

**Range** CAN\_SM CAN State Manager

<span id="page-218-1"></span>depends on the parameter CanIfDispatchUserCtrlModeIndicationUL. If CanIfDispatch UserCtrlModeIndicationUL equals CAN\_SM the name of <User\_ControllerMode Indication> is fixed. If CanIfDispatchUserCtrlModeIndicationUL equals CDD, the name

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

ControllerTransition events from the CAN Driver modules have to be routed via <User\_

VARIANT-POST-BUILD

<span id="page-218-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Parameter Name** CanIfDispatchUserCtrlModeIndicationName

**ModeIndicationName** d

**Multiplicity** 0..1

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**UserCtrlModeIndicationUL** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucEnumerationParamDef

**Parameter Name** CanIfDispatchUserCtrlModeIndicationUL

**Value Configuration Class**

c

c

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucFunctionNameDef

<span id="page-219-2"></span>**[ECUC\_CanIf\_00685] Definition of EcucFunctionNameDef CanIfDispatchUser**

**Description** This parameter defines the name of <User\_TrcvModeIndication>. This parameter

TrcvModeIndication> is selectable.

**Post-build time** –

**Post-build time** –

dependency: CanIfDispatchUserTrcvModeIndicationUL

<span id="page-219-3"></span>**[ECUC\_CanIf\_00686] Definition of EcucEnumerationParamDef CanIfDispatch**

**Description** This parameter defines the upper layer (UL) module to which the notifications of all

CDD Complex Driver

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

220 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

callback function will be called.

**Range** CAN\_SM CAN State Manager

<span id="page-219-1"></span>depends on the parameter CanIfDispatchUserTrcvModeIndicationUL. If CanIfDispatch UserTrcvModeIndicationUL equals CAN\_SM the name of <User\_TrcvModeIndication> is fixed. If CanIfDispatchUserTrcvModeIndicationUL equals CDD, the name of <User\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

TransceiverTransition events from the CAN Transceiver Driver modules have to be routed via <User\_TrcvModeIndication>. If no UL module is configured, no upper layer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-219-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

**TrcvModeIndicationName** d

**Multiplicity** 0..1

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**UserTrcvModeIndicationUL** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucEnumerationParamDef

**Parameter Name** CanIfDispatchUserTrcvModeIndicationUL

**Value Configuration Class**

c

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucFunctionNameDef

**Parameter Name** CanIfDispatchUserTrcvModeIndicationName

<span id="page-220-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-220-2"></span>**[ECUC\_CanIf\_00531] Definition of EcucFunctionNameDef CanIfDispatchUserVal-**

**Description** This parameter defines the name of <User\_ValidateWakeupEvent>. This parameter

**Post-build time** –

**Post-build time** –

dependency: CanIfDispatchUserValidateWakeupEventUL

<span id="page-220-3"></span>**[ECUC\_CanIf\_00549] Definition of EcucEnumerationParamDef CanIfDispatch**

**Description** This parameter defines the upper layer (UL) module to which the notifications about

<span id="page-220-0"></span>5

221 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

name of <User\_ValidateWakeupEvent> is selectable.

**Post-build time** –

**Parameter Name** CanIfDispatchUserValidateWakeupEventName

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucFunctionNameDef

**idateWakeupEventName** d

**Multiplicity** 0..1

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**UserValidateWakeupEventUL** d

**Multiplicity** 0..1

**Parent Container** [CanIfDispatchCfg](#page-211-1)

**Type** EcucEnumerationParamDef

**Parameter Name** CanIfDispatchUserValidateWakeupEventUL

WakeupEvent>.

**Range** CDD Complex Driver

**Value Configuration Class**

c

c

**Link time** X VARIANT-LINK-TIME,

depends on the parameter CanIfDispatchUserValidateWakeupEventUL. If CanIf DispatchUserValidateWakeupEventUL equals ECUM, the name of <User\_Validate WakeupEvent> is fixed. If CanIfDispatchUserValidateWakeupEventUL equals CDD, the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

positive former requested wake up sources have to be routed via <User\_Validate

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

222 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

ECUM ECU State Manager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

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

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+parameter

+parameter

CDD: EcucEnumerationLiteralDef

CAN\_SM: EcucEnumerationLiteralDef

CDD: EcucEnumerationLiteralDef

CAN\_SM: EcucEnumerationLiteralDef

CDD: EcucEnumerationLiteralDef

CanIfDispatchUserTrcvModeIndicationName: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

CanIfDispatchCfg: EcucParamConfContainerDef CanIfDispatchUserCtrlBusOffName: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

CanIfDispatchUserCtrlBusOffUL: EcucEnumerationParamDef

CanIfDispatchUserValidateWakeupEventUL: EcucEnumerationParamDef

CanIfDispatchUserCtrlModeIndicationName: EcucFunctionNameDef

CanIfDispatchUserCtrlModeIndicationUL: EcucEnumerationParamDef

CanIfDispatchUserTrcvModeIndicationUL: EcucEnumerationParamDef

CanIfDispatchUserClearTrcvWufFlagIndicationName: EcucFunctionNameDef

CanIfDispatchUserClearTrcvWufFlagIndicationUL: EcucEnumerationParamDef

CanIfDispatchUserCheckTrcvWakeFlagIndicationUL: EcucEnumerationParamDef

**Figure 10.11: AR\_EcucDef\_CanIfDispatchCfg**

223 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

upperMultiplicity = 1 CDD: EcucEnumerationLiteralDef

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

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

lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

lowerMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

CanIfDispatchUserConfirmPnAvailabilityUL: EcucEnumerationParamDef

<span id="page-223-0"></span>**10.1.11 CanIfCtrlCfg**

**Container Name** CanIfCtrlCfg **Parent Container** [CanIfCtrlDrvCfg](#page-225-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** CanIfCtrlId **Parent Container** [CanIfCtrlCfg](#page-223-2)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

c

c

**[ECUC\_CanIf\_00546] Definition of EcucParamConfContainerDef CanIfCtrlCfg** d

**Description** This container contains the configuration (parameters) of an adressed CAN controller

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

[CanIfCtrlId](#page-223-1) 1 [\[ECUC\\_CanIf\\_00647\]](#page-223-3) [CanIfCtrlWakeupSupport](#page-224-1) 1 [\[ECUC\\_CanIf\\_00637\]](#page-224-2) [CanIfCtrlCanCtrlRef](#page-224-0) 1 [\[ECUC\\_CanIf\\_00636\]](#page-224-3)

<span id="page-223-3"></span>**[ECUC\_CanIf\_00647] Definition of EcucIntegerParamDef CanIfCtrlId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

224 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

modules

withAuto = true

**Description** This parameter abstracts from the CAN Driver specific parameter Controller. Each

**Pre-compile time** X All Variants

<span id="page-223-1"></span>controller of all connected CAN Driver modules shall be assigned to one specific ControllerId of the CanIf. Range: 0..number of configured controllers of all CAN Driver

<span id="page-223-2"></span>by an underlying CAN Driver module. This container is configurable per CAN controller.

VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-224-2"></span>**[ECUC\_CanIf\_00637] Definition of EcucBooleanParamDef CanIfCtrlWakeupSup-**

**Description** This parameter defines if a respective controller of the referenced CAN Driver modules

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-224-0"></span>the CAN Driver module to be served by the CAN Interface module. The following parameters of CanController config container shall be referenced by this link: Can

Range: 0..max. number of underlying supported CAN controllers

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-224-1"></span>is queriable for wake up events. True: Enabled False: Disabled

**Post-build time** –

<span id="page-224-3"></span>**[ECUC\_CanIf\_00636] Definition of EcucReferenceDef CanIfCtrlCanCtrlRef** d

**Description** This parameter references to the logical handle of the underlying CAN controller from

ControllerId, CanWakeupSourceRef

**Post-build time** –

dependency: amount of CAN controllers

225 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**port** d

c

c

**Parameter Name** CanIfCtrlWakeupSupport

**Type** EcucBooleanParamDef

**Parent Container** [CanIfCtrlCfg](#page-223-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfCtrlCanCtrlRef **Parent Container** [CanIfCtrlCfg](#page-223-2)

**Type** Symbolic name reference to CanController

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

CanIfCtrlDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

<span id="page-225-0"></span>**10.1.12 CanIfCtrlDrvCfg**

**Container Name** CanIfCtrlDrvCfg

**Parent Container** [CanIf](#page-171-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

d

+subContainer

+container

AUTOSAR CP R24-11

CanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> CanControllerId: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+destination

CanIfCtrlCanCtrlRef: EcucReferenceDef requiresSymbolicNameValue = true

CanIfCtrlId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

**Figure 10.12: AR\_EcucDef\_CanIfCtrlCfg**

**[ECUC\_CanIf\_00253] Definition of EcucParamConfContainerDef CanIfCtrlDrvCfg**

**Description** Configuration parameters for all the underlying CAN Driver modules are aggregated

**Link time** –

**Post-build time** –

has to be provided.

**Parameter Name Multiplicity ECUC ID**

[CanIfCtrlDrvInitHohConfigRef](#page-226-0) 1 [\[ECUC\\_CanIf\\_00642\]](#page-226-1) [CanIfCtrlDrvNameRef](#page-226-2) 1 [\[ECUC\\_CanIf\\_00638\]](#page-226-3)

226 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-225-1"></span>under this container. For each CAN Driver module a seperate instance of this container

VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE,

+reference

+parameter

+parameter

CanIfCtrlWakeupSupport: EcucBooleanParamDef defaultValue = False

adressed CAN controller by an underlying CAN Driver module.

VARIANT-POST-BUILD

<span id="page-226-0"></span>This container is configurable per CAN controller.

**Included Containers**

c

c

c

**Ref** d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanIfCtrlDrvInitHohConfigRef

**Type** Reference to [CanIfInitHohCfg](#page-231-1)

**Description** Reference to the Init Hoh Configuration

**Parent Container** [CanIfCtrlDrvCfg](#page-225-1)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanIfCtrlDrvNameRef **Parent Container** [CanIfCtrlDrvCfg](#page-225-1)

**Type** Reference to CanGeneral

**Description** CAN Interface Driver Reference.

the CAN driver.

[CanIfCtrlCfg](#page-223-2) 1..\* This container contains the configuration (parameters) of an

<span id="page-226-1"></span>**[ECUC\_CanIf\_00642] Definition of EcucReferenceDef CanIfCtrlDrvInitHohConfig**

**Post-build time** –

<span id="page-226-3"></span>**[ECUC\_CanIf\_00638] Definition of EcucReferenceDef CanIfCtrlDrvNameRef** d

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

227 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-226-2"></span>This reference can be used to get any information (Ex. Driver Name, Vendor ID) from

The CAN Driver name can be derived from the ShortName of the CAN driver module.

CanGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

CanIfCtrlDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

-

 

**Container Name** CanIfTrcvDrvCfg

**Parent Container** [CanIf](#page-171-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

 -

<span id="page-227-0"></span>**10.1.13 CanIfTrcvDrvCfg**

**Cfg** d

 

 -  

 

+reference

+reference

 -

**Figure 10.13: AR\_EcucDef\_CanIfCtrlDrvCfg**

**[ECUC\_CanIf\_00273] Definition of EcucParamConfContainerDef CanIfTrcvDrv**

<span id="page-227-1"></span>transceivers by each underlying CAN Transceiver Driver module. For each CAN transceiver Driver a seperate instance of this container shall be provided.

> VARIANT-LINK-TIME, VARIANT-POST-BUILD

addressed CAN transceiver by the underlying CAN Transceiver Driver module. For each CAN transceiver a seperate instance of

**Pre-compile time** X VARIANT-PRE-COMPILE,

this container has to be provided.

**Description** This container contains the configuration (parameters) of all addressed CAN

**Link time** –

**Post-build time** –

[CanIfTrcvCfg](#page-228-1) 1..\* This container contains the configuration (parameters) of one

228 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Container Name Multiplicity Scope / Dependency**

CanIfCtrlDrvInitHohConfigRef: EcucReferenceDef

CanIfCtrlDrvNameRef: EcucReferenceDef

 

CanIfTrcvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-228-1"></span>transceiver by the underlying CAN Transceiver Driver module. For each CAN transceiver a seperate instance of this container has to be provided.

**Pre-compile time** X VARIANT-PRE-COMPILE,

VARIANT-LINK-TIME, VARIANT-POST-BUILD

+subContainer

**Figure 10.14: AR\_EcucDef\_CanIfTrcvDrvCfg**

**[ECUC\_CanIf\_00587] Definition of EcucParamConfContainerDef CanIfTrcvCfg** d

**Description** This container contains the configuration (parameters) of one addressed CAN

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

[CanIfTrcvId](#page-229-0) 1 [\[ECUC\\_CanIf\\_00654\]](#page-229-2) [CanIfTrcvWakeupSupport](#page-229-1) 1 [\[ECUC\\_CanIf\\_00606\]](#page-229-3) [CanIfTrcvCanTrcvRef](#page-229-4) 1 [\[ECUC\\_CanIf\\_00605\]](#page-229-5)

229 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIfTrcvDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

<span id="page-228-0"></span>**10.1.14 CanIfTrcvCfg**

**Container Name** CanIfTrcvCfg **Parent Container** [CanIfTrcvDrvCfg](#page-227-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-229-2"></span>**[ECUC\_CanIf\_00654] Definition of EcucIntegerParamDef CanIfTrcvId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** This parameter abstracts from the CAN Transceiver Driver specific parameter

**Link time** –

**Post-build time** –

<span id="page-229-3"></span>**[ECUC\_CanIf\_00606] Definition of EcucBooleanParamDef CanIfTrcvWakeupSup-**

**Description** This parameter defines if a respective transceiver of the referenced CAN Transceiver Driver modules is queriable for wake up events.

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

the CAN transceiver driver module to be served by the CAN Interface module.

Range: 0..max. number of underlying supported CAN transceivers

VARIANT-POST-BUILD

<span id="page-229-1"></span>True: Enabled False: Disabled

**Post-build time** –

<span id="page-229-5"></span>**[ECUC\_CanIf\_00605] Definition of EcucReferenceDef CanIfTrcvCanTrcvRef** d

**Description** This parameter references to the logical handle of the underlying CAN transceiver from

<span id="page-229-4"></span>5

230 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

withAuto = true

be assigned to one specific TransceiverId of the CanIf.

**Pre-compile time** X All Variants

<span id="page-229-0"></span>Transceiver. Each transceiver of all connected CAN Transceiver Driver modules shall

Range: 0..number of configured transceivers of all CAN Transceiver Driver modules

**Parameter Name** CanIfTrcvId **Parent Container** [CanIfTrcvCfg](#page-228-1)

**Multiplicity** 1

**Value Configuration Class**

c

c

**port** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfTrcvWakeupSupport

**Type** EcucBooleanParamDef

**Parent Container** [CanIfTrcvCfg](#page-228-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfTrcvCanTrcvRef **Parent Container** [CanIfTrcvCfg](#page-228-1)

VARIANT-POST-BUILD

CanTrcvChannel: EcucParamConfContainerDef

CanTrcvChannelId: EcucIntegerParamDef max = 255 withAuto = true symbolicNameValue = true

+parameter

upperMultiplicity = \* lowerMultiplicity = 1

CanTrcvWakeupSourceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

4

**Post-build time** –

dependency: amount of CAN transceivers

CanIfTrcvWakeupSupport: EcucBooleanParamDef defaultValue = false

CanIfTrcvId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+parameter

CanIfTrcvCanTrcvRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

**Figure 10.15: AR\_EcucDef\_CanIfTrcvCfg**

**[ECUC\_CanIf\_00257] Definition of EcucParamConfContainerDef CanIfInitHohCfg**

231 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Type** Symbolic name reference to CanTrcvChannel

**Multiplicity** 1

**Value Configuration Class**

CanIfTrcvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-230-0"></span>**10.1.15 CanIfInitHohCfg**

d

CanIfTrcvDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

+subContainer

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Container Name** CanIfInitHohCfg **Parent Container** [CanIfInitCfg](#page-188-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

<span id="page-231-0"></span>**10.1.16 CanIfHthCfg**

**Included Containers**

c

**Description** This container contains the references to the configuration setup of each underlying

**Link time** –

**Post-build time** –

[CanIfHrhCfg](#page-233-1) 0..\* This container contains configuration parameters for each

[CanIfHthCfg](#page-232-2) 0..\* This container contains parameters related to each HTH.

+subContainer

+subContainer

**Figure 10.16: AR\_EcucDef\_CanIfInitHohCfg**

**[ECUC\_CanIf\_00258] Definition of EcucParamConfContainerDef CanIfHthCfg** d

232 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE,

hardware receive object (HRH).

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-231-1"></span>CAN Driver.

**Container Name Multiplicity Scope / Dependency**

CanIfInitCfg: EcucParamConfContainerDef

CanIfInitHohCfg: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**Container Name** CanIfHthCfg **Parent Container** [CanIfInitHohCfg](#page-231-1)

**Parameter Name** CanIfHthCanCtrlIdRef

**Type** Reference to [CanIfCtrlCfg](#page-223-2)

**Parent Container** [CanIfHthCfg](#page-232-2)

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfHthIdSymRef **Parent Container** [CanIfHthCfg](#page-232-2)

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

d

**Description** This container contains parameters related to each HTH.

**Parameter Name Multiplicity ECUC ID**

<span id="page-232-0"></span>more HTHs.

• CanObjectId

[CanIfHthCanCtrlIdRef](#page-232-0) 1 [\[ECUC\\_CanIf\\_00625\]](#page-232-3) [CanIfHthIdSymRef](#page-232-1) 1 [\[ECUC\\_CanIf\\_00627\]](#page-232-4)

<span id="page-232-3"></span>**[ECUC\_CanIf\_00625] Definition of EcucReferenceDef CanIfHthCanCtrlIdRef** d

**Description** Reference to controller Id to which the HTH belongs to. A controller can contain one or

<span id="page-232-4"></span>**[ECUC\_CanIf\_00627] Definition of EcucChoiceReferenceDef CanIfHthIdSymRef**

**Description** The parameter refers to a particular HTH object in the CanDrv configuration (see Can HardwareObject or CanXLHardwareObject).

• CanHandleType (only for CAN 2.0 and CAN FD)

**Type** Choice symbolic name reference to [ CanHardwareObject, CanXLHardwareObject ] 5

233 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-232-1"></span>CanIf receives the following information of the CanDrv module by this reference:

<span id="page-232-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

CanHardwareObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

CanXLHardwareObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

4

CanIfHthIdSymRef: EcucChoiceReferenceDef requiresSymbolicNameValue = true

**Figure 10.17: AR\_EcucDef\_CanIfHthCfg**

**[ECUC\_CanIf\_00259] Definition of EcucParamConfContainerDef CanIfHrhCfg** d

**Description** This container contains configuration parameters for each hardware receive object

234 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

+reference

<span id="page-233-1"></span>(HRH).

+reference

CanIfHthCanCtrlIdRef: EcucReferenceDef

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-233-0"></span>**10.1.17 CanIfHrhCfg**

**Container Name** CanIfHrhCfg **Parent Container** [CanIfInitHohCfg](#page-231-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

c

**Included Parameters**

**Included Containers**

c

**ter** d

c

c

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanIfHrhSoftwareFilter

**Type** EcucBooleanParamDef

**Parent Container** [CanIfHrhCfg](#page-233-1)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanIfHrhCanCtrlIdRef

**Type** Reference to [CanIfCtrlCfg](#page-223-2)

<span id="page-234-1"></span>more HRHs.

**Parent Container** [CanIfHrhCfg](#page-233-1)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

[CanIfHrhSoftwareFilter](#page-234-0) 1 [\[ECUC\\_CanIf\\_00632\]](#page-234-2) [CanIfHrhCanCtrlIdRef](#page-234-1) 1 [\[ECUC\\_CanIf\\_00631\]](#page-234-3) [CanIfHrhIdSymRef](#page-235-0) 1 [\[ECUC\\_CanIf\\_00634\]](#page-235-1)

[CanIfHrhRangeCfg](#page-236-1) 0..\* Defines the parameters required for configurating multiple

<span id="page-234-2"></span>**[ECUC\_CanIf\_00632] Definition of EcucBooleanParamDef CanIfHrhSoftwareFil-**

**Description** Selects the hardware receive objects by using the HRH range/list from CAN Driver

**Post-build time** –

<span id="page-234-3"></span>**[ECUC\_CanIf\_00631] Definition of EcucReferenceDef CanIfHrhCanCtrlIdRef** d

**Description** Reference to controller Id to which the HRH belongs to. A controller can contain one or

235 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

receive processing.

CANID ranges for a given same HRH.

<span id="page-234-0"></span>configuration to define, for which HRH a software filtering has to be performed at during

VARIANT-POST-BUILD

True: Software filtering is enabled False: Software filtering is enabled

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

CanHardwareObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

CanXLHardwareObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

<span id="page-235-1"></span>**[ECUC\_CanIf\_00634] Definition of EcucChoiceReferenceDef CanIfHrhIdSymRef**

**Description** The parameter refers to a particular HRH object in the CanDrv configuration (see Can HardwareObject or CanXLHardwareObject).

• CanHandleType (only CAN 2.0 and CAN FD)

**Type** Choice symbolic name reference to [ CanHardwareObject, CanXLHardwareObject ]

CanIfHrhIdSymRef: EcucChoiceReferenceDef requiresSymbolicNameValue = true

CanIfHrhSoftwareFilter: EcucBooleanParamDef defaultValue = True

+parameter

+reference

+subContainer

CanIfHrhRangeCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.18: AR\_EcucDef\_CanIfHrhCfg**

236 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIfHrhCanCtrlIdRef: EcucReferenceDef

+reference +destination

• CanObjectId

<span id="page-235-0"></span>CanIf receives the following information of the CanDrv module by this reference:

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

d

c

**Parameter Name** CanIfHrhIdSymRef **Parent Container** [CanIfHrhCfg](#page-233-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**Value Configuration Class**

<span id="page-236-0"></span>**10.1.18 CanIfHrhRangeCfg**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

**Container Name** CanIfHrhRangeCfg **Parent Container** [CanIfHrhCfg](#page-233-1)

**Parameter Name** CanIfHrhRangeBaseId **Parent Container** [CanIfHrhRangeCfg](#page-236-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-236-1"></span>same HRH.

**Parameter Name Multiplicity ECUC ID**

[CanIfHrhRangeBaseId](#page-236-2) 0..1 [\[ECUC\\_CanIf\\_00825\]](#page-236-3) [CanIfHrhRangeMask](#page-237-1) 0..1 [\[ECUC\\_CanIf\\_00826\]](#page-237-2) [CanIfHrhRangeRxPduLowerCanId](#page-237-0) 0..1 [\[ECUC\\_CanIf\\_00629\]](#page-237-3) [CanIfHrhRangeRxPduRangeCanIdType](#page-238-1) 1 [\[ECUC\\_CanIf\\_00644\]](#page-238-2) [CanIfHrhRangeRxPduUpperCanId](#page-238-0) 0..1 [\[ECUC\\_CanIf\\_00630\]](#page-238-3)

<span id="page-236-3"></span>**[ECUC\_CanIf\_00825] Definition of EcucIntegerParamDef CanIfHrhRangeBaseId**

**Description** CAN Identifier used as base value in combination with CanIfHrhRangeMask for a

parameter is limited by CanIfHrhRangeRxPduRangeCanIdType.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

237 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-236-2"></span>masked ID range in which all CAN Ids shall pass the software filtering. The size of this

**Cfg** d

**[ECUC\_CanIf\_00628] Definition of EcucParamConfContainerDef CanIfHrhRange**

**Description** Defines the parameters required for configurating multiple CANID ranges for a given

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-237-2"></span>**[ECUC\_CanIf\_00826] Definition of EcucIntegerParamDef CanIfHrhRangeMask** d

**Description** Used as mask value in combination with CanIfHrhRangeBaseId for a masked ID range

limited by CanIfHrhRangeRxPduRangeCanIdType.

<span id="page-237-3"></span>**[ECUC\_CanIf\_00629] Definition of EcucIntegerParamDef CanIfHrhRangeRxPdu**

**Description** Lower CAN Identifier of a receive CAN L-PDU for identifier range definition, in which all CAN Ids shall pass the software filtering.

5

238 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-237-1"></span>in which all CAN Ids shall pass the software filtering. The size of this parameter is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-237-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Parameter Name** CanIfHrhRangeMask **Parent Container** [CanIfHrhRangeCfg](#page-236-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanIfHrhRangeRxPduLowerCanId

**Parent Container** [CanIfHrhRangeCfg](#page-236-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**LowerCanId** d

c

c

<span id="page-238-1"></span>4

<span id="page-238-2"></span>**[ECUC\_CanIf\_00644] Definition of EcucEnumerationParamDef CanIfHrhRangeRx**

**Description** Specifies whether a configured Range of CAN Ids shall only consider standard CAN

**Range** EXTENDED All the CANIDs are of type extended only (29 bit).

<span id="page-238-3"></span>**[ECUC\_CanIf\_00630] Definition of EcucIntegerParamDef CanIfHrhRangeRxPdu**

**Description** Upper CAN Identifier of a receive CAN L-PDU for identifier range definition, in which all CAN Ids shall pass the software filtering.

239 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

STANDARD All the CANIDs are of type standard only (11bit).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-238-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Ids or extended CAN Ids.

**Scope / Dependency** scope: local

**Parent Container** [CanIfHrhRangeCfg](#page-236-1)

**Type** EcucEnumerationParamDef

**Parameter Name** CanIfHrhRangeRxPduUpperCanId

**Parent Container** [CanIfHrhRangeCfg](#page-236-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CanIfHrhRangeRxPduRangeCanIdType

**PduRangeCanIdType** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**UpperCanId** d

c

c

c

STANDARD: EcucEnumerationLiteralDef

+literal

+literal

EXTENDED: EcucEnumerationLiteralDef

CanIfHrhRangeRxPduLowerCanId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 536870911

CanIfHrhRangeRxPduRangeCanIdType: EcucEnumerationParamDef

> CanIfHrhRangeBaseId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 536870911

CanIfHrhRangeMask: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 536870911

**Figure 10.19: AR\_EcucDef\_CanIfHrhRangeCfg**

**[ECUC\_CanIf\_00832] Definition of EcucParamConfContainerDef CanIfBufferCfg**

**Description** This container contains the Txbuffer configuration. Multiple buffers with different sizes

**Parameter Name Multiplicity ECUC ID**

[CanIfBufferSize](#page-240-1) 1 [\[ECUC\\_CanIf\\_00834\]](#page-240-2) [CanIfBufferHthRef](#page-240-0) 1 [\[ECUC\\_CanIf\\_00833\]](#page-240-3)

240 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-239-1"></span>could be configured. If CanIfBufferSize (ECUC\_CanIf\_00834) equals 0, the CanIf Tx

L-PDU only refers via this CanIfBufferCfg the corresponding CanIfHthCfg.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

+parameter

+parameter

+parameter

+parameter

+parameter

CanIfHrhRangeRxPduUpperCanId: EcucIntegerParamDef

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

CanIfHrhRangeCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-239-0"></span>**10.1.19 CanIfBufferCfg**

**Container Name** CanIfBufferCfg **Parent Container** [CanIfInitCfg](#page-188-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

d

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**No Included Containers**

**Parameter Name** CanIfBufferSize **Parent Container** [CanIfBufferCfg](#page-239-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanIfBufferHthRef **Parent Container** [CanIfBufferCfg](#page-239-1)

**Type** Reference to [CanIfHthCfg](#page-232-2)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-240-2"></span>**[ECUC\_CanIf\_00834] Definition of EcucIntegerParamDef CanIfBufferSize** d

**Description** This parameter defines the number of CanIf Tx L-PDUs which can be buffered in one

equals FULL, this parameter equals 0 for this TxBuffer.

dependency: CanIfPublicTxBuffering, CanHandleType

<span id="page-240-3"></span>**[ECUC\_CanIf\_00833] Definition of EcucReferenceDef CanIfBufferHthRef** d

**Description** Reference to HTH, that defines the hardware object or the pool of hardware objects

241 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

this parameter to the HTHs if TxBuffering is enabled, or not. Each HTH shall not be assigned to more than one buffer.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-240-1"></span>Txbuffer. If this value equals 0, the CanIf does not perform Txbuffering for the CanIf Tx L-PDUs which are assigned to this Txbuffer. If CanIfPublicTxBuffering equals False, this parameter equals 0 for all TxBuffer. If the CanHandleType of the referred HTH

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-240-0"></span>configured for transmission. All the CanIf Tx L-PDUs refer via the CanIfBufferCfg and

c

c

c

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfBufferCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-241-0"></span>**10.1.20 CanIfSecurityEventRefs**

**Container Name** CanIfSecurityEventRefs

**Parent Container** [CanIfPublicCfg](#page-176-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**EventRefs**

d

*Status:* DRAFT

CanIfBufferSize: EcucIntegerParamDef

**Figure 10.20: AR\_EcucDef\_CanIfBufferCfg**

**[ECUC\_CanIf\_00849] Definition of EcucParamConfContainerDef CanIfSecurity**

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-241-1"></span>that the CanIf module shall report to the IdsM in case the coresponding security related event occurs (and if CanIfEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

CanIfBufferHthRef: EcucReferenceDef

+destination +reference

min = 0 max = 255 defaultValue = 0

+parameter

security events. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[SEV\\_CAN\\_ERRORSTATE\\_BUSOFF](#page-242-0) 0..1 [\[ECUC\\_CanIf\\_00853\]](#page-242-1) [SEV\\_CAN\\_ERRORSTATE\\_PASSIVE](#page-242-2) 0..1 [\[ECUC\\_CanIf\\_00852\]](#page-242-3) [SEV\\_CAN\\_RX\\_ERROR\\_DETECTED](#page-243-0) 0..1 [\[ECUC\\_CanIf\\_00851\]](#page-243-1) [SEV\\_CAN\\_TX\\_ERROR\\_DETECTED](#page-243-2) 0..1 [\[ECUC\\_CanIf\\_00850\]](#page-243-3)

242 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-242-1"></span>**[ECUC\_CanIf\_00853] Definition of EcucReferenceDef SEV\_CAN\_ERRORSTATE\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-242-3"></span>**[ECUC\_CanIf\_00852] Definition of EcucReferenceDef SEV\_CAN\_ERRORSTATE\_**

**Description** A reception related error was detected. Depending on the context data this could

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

243 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-242-2"></span>indicate suspicious CAN activity.

**Tags:** atp.Status=draft

**BUSOFF**

d

c

d

c

**PASSIVE**

*Status:* DRAFT

*Status:* DRAFT

**Parameter Name** SEV\_CAN\_ERRORSTATE\_BUSOFF

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_CAN\_ERRORSTATE\_PASSIVE

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [CanIfSecurityEventRefs](#page-241-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** The CAN controller transitioned to state busoff.

<span id="page-242-0"></span>**Tags:** atp.Status=draft

**Parent Container** [CanIfSecurityEventRefs](#page-241-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-243-1"></span>**[ECUC\_CanIf\_00851] Definition of EcucReferenceDef SEV\_CAN\_RX\_ERROR\_**

**Description** A reception related error was detected. Depending on the context data this could

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-243-3"></span>**[ECUC\_CanIf\_00850] Definition of EcucReferenceDef SEV\_CAN\_TX\_ERROR\_**

**Description** A transmission related error was detected. Depending on the context data this could

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-243-2"></span>indicate suspicious CAN activity.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

244 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-243-0"></span>indicate suspicious CAN activity.

**Tags:** atp.Status=draft

**Parameter Name** SEV\_CAN\_RX\_ERROR\_DETECTED

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_CAN\_TX\_ERROR\_DETECTED

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [CanIfSecurityEventRefs](#page-241-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CanIfSecurityEventRefs](#page-241-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**DETECTED**

d

c

d

c

**DETECTED**

*Status:* DRAFT

*Status:* DRAFT

CanIfPublicCfg: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

CanIfSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

SEV\_CAN\_TX\_ERROR\_DETECTED: EcucReferenceDef

CanIfEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

SEV\_CAN\_RX\_ERROR\_DETECTED: EcucReferenceDef

SEV\_CAN\_ERRORSTATE\_PASSIVE: EcucReferenceDef

SEV\_CAN\_ERRORSTATE\_BUSOFF: EcucReferenceDef

**Figure 10.21: AR\_EcucDef\_CanIfSecurityEventRefs**

dFor each [CanIfRxPduCfg](#page-200-1) that contains [CanIfRxPduXLParams](#page-207-1), the CAN XL parameter Priority ID shall either be configured as MetaData item of type PRIORI-TYID\_16 for the global PDU referenced via [CanIfRxPduRef](#page-205-4), or as [CanIfRxPduXL-](#page-207-1)

dFor each [CanIfTxPduCfg](#page-192-1) that contains [CanIfTxPduXLParams](#page-199-0), the CAN XL parameter Priority ID shall either be configured as MetaData item of type PRIORI-TYID\_16 for the global PDU referenced via [CanIfTxPduRef](#page-197-2), or as [CanIfTxPduXL-](#page-199-0)

245 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

+reference +destination

+reference +destination

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

<span id="page-244-0"></span>**10.2 Configuration constraints**

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

<span id="page-244-1"></span>**[SWS\_CANIF\_CONSTR\_00001]**

[Params](#page-207-1).[CanIfXLPriorityId](#page-208-0).c

<span id="page-244-2"></span>**[SWS\_CANIF\_CONSTR\_00002]**

[Params](#page-199-0).[CanIfXLPriorityId](#page-199-2).c

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

+reference

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true AUTOSAR CP R24-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

+destination

(from IdsM)

<span id="page-245-0"></span>**[SWS\_CANIF\_CONSTR\_00003]**

<span id="page-245-1"></span>**[SWS\_CANIF\_CONSTR\_00004]**

<span id="page-245-2"></span>**[SWS\_CANIF\_CONSTR\_00005]**

[duXLParams](#page-207-1).[CanIfXLVcid](#page-208-2).c

<span id="page-245-3"></span>**[SWS\_CANIF\_CONSTR\_00006]**

[duXLParams](#page-199-0).[CanIfXLVcid](#page-199-4).c

<span id="page-245-4"></span>**[SWS\_CANIF\_CONSTR\_00007]**

<span id="page-245-5"></span>**[SWS\_CANIF\_CONSTR\_00008]**

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

[CanIfRxPduXLParams](#page-207-1).[CanIfXLAcceptanceField](#page-207-0).c

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

[CanIfXLSduType](#page-208-1).c

[CanIfXLSduType](#page-199-3).c

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

dFor each [CanIfRxPduCfg](#page-200-1) that contains [CanIfRxPduXLParams](#page-207-1), the CAN XL parameter SDU Type shall either be configured as MetaData item of type SDUTYPE\_8 for the global PDU referenced via [CanIfRxPduRef](#page-205-4), or as [CanIfRxPduXLParams](#page-207-1)[.](#page-208-1)

dFor each [CanIfTxPduCfg](#page-192-1) that contains [CanIfTxPduXLParams](#page-199-0), the CAN XL parameter SDU Type shall either be configured as MetaData item of type SDUTYPE\_8 for the global PDU referenced via [CanIfTxPduRef](#page-197-2), or as [CanIfTxPduXLParams](#page-199-0)[.](#page-199-3)

dFor each [CanIfRxPduCfg](#page-200-1) that contains [CanIfRxPduXLParams](#page-207-1), the CAN XL parameter Virtual CAN Network ID shall either be configured as MetaData item of type VLAN\_16 for the global PDU referenced via [CanIfRxPduRef](#page-205-4), or as [CanIfRxP-](#page-207-1)

dFor each [CanIfTxPduCfg](#page-192-1) that contains [CanIfTxPduXLParams](#page-199-0), the CAN XL parameter Virtual CAN Network ID shall either be configured as MetaData item of type VLAN\_16 for the global PDU referenced via [CanIfTxPduRef](#page-197-2), or as [CanIfTxP-](#page-199-0)

dFor each [CanIfRxPduCfg](#page-200-1) that contains [CanIfRxPduXLParams](#page-207-1) where the [CanI](#page-207-1)[fRxPduXLParams](#page-207-1).[CanIfXLSduType](#page-208-1) is configured but not set to 03h, the CAN XL parameter Acceptance Field shall either be configured as MetaData item of type ACCEPTANCEFIELD\_32 for the global PDU referenced via [CanIfRxPduRef](#page-205-4), or as

dFor each [CanIfTxPduCfg](#page-192-1) that contains [CanIfTxPduXLParams](#page-199-0) where the [CanI](#page-199-0)[fTxPduXLParams](#page-199-0).[CanIfXLSduType](#page-199-3) is configured but not set to 03h, the CAN XL parameter Acceptance Field shall either be configured as MetaData item of type

246 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

ACCEPTANCEFIELD\_32 for the global PDU referenced via [CanIfTxPduRef](#page-197-2), or as

dFor each [CanIfRxPduCfg](#page-200-1) that contains [CanIfRxPduXLParams](#page-207-1) where the [CanI](#page-207-1)[fRxPduXLParams](#page-207-1).[CanIfXLSduType](#page-208-1) is configured as 03h, the CAN XL parameter Acceptance Field shall neither be configured as MetaData item of type ACCEP-TANCEFIELD\_32 for the global PDU referenced via [CanIfRxPduRef](#page-205-4), nor as [CanI-](#page-207-1)

dFor each [CanIfTxPduCfg](#page-192-1) that contains [CanIfTxPduXLParams](#page-199-0) where the [CanI](#page-199-0)[fTxPduXLParams](#page-199-0).[CanIfXLSduType](#page-199-3) is configured as 03h, the CAN XL parameter Acceptance Field shall neither be configured as MetaData item of type ACCEP-TANCEFIELD\_32 for the global PDU referenced via [CanIfTxPduRef](#page-197-2), nor as [CanI-](#page-199-0)

dFor each [CanIfRxPduCfg](#page-200-1) that contains [CanIfRxPduXLParams](#page-207-1) where the [Can-](#page-207-1)[IfRxPduXLParams](#page-207-1).[CanIfXLSduType](#page-208-1) is configured but not set to 03h, the parameters [CanIfRxPduCanId](#page-201-0), [CanIfRxPduCanIdType](#page-202-1), and [CanIfRxPduCanIdMask](#page-202-0) shall not be configured, and no MetaData item of type CAN\_ID\_32 shall be configured

dFor each [CanIfTxPduCfg](#page-192-1) that contains [CanIfTxPduXLParams](#page-199-0) where the [CanI](#page-199-0)[fTxPduXLParams](#page-199-0).[CanIfXLSduType](#page-199-3) is configured but not set to 03h, the parameters [CanIfTxPduCanId](#page-193-0), [CanIfTxPduCanIdType](#page-194-1), and [CanIfTxPduCanIdMask](#page-193-1) shall not be configured, and no MetaData item of type CAN\_ID\_32 shall be configured for

dFor each [CanIfRxPduCfg](#page-200-1) that contains [CanIfRxPduXLParams](#page-207-1) where the parameters [CanIfRxPduCanId](#page-201-0) and/or [CanIfRxPduCanIdMask](#page-202-0) are configured or a Meta-Data item of type CAN\_ID\_32 is configured for the global PDU referenced via [Can-](#page-205-4)[IfRxPduRef](#page-205-4), the [CanIfTxPduXLParams](#page-199-0).[CanIfXLSduType](#page-199-3) shall be configured as

247 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[CanIfTxPduXLParams](#page-199-0).[CanIfXLAcceptanceField](#page-199-1).c

[fRxPduXLParams](#page-207-1).[CanIfXLAcceptanceField](#page-207-0).c

[fTxPduXLParams](#page-199-0).[CanIfXLAcceptanceField](#page-199-1).c

for the global PDU referenced via [CanIfRxPduRef](#page-205-4).c

the global PDU referenced via [CanIfTxPduRef](#page-197-2).c

<span id="page-246-0"></span>**[SWS\_CANIF\_CONSTR\_00009]**

<span id="page-246-1"></span>**[SWS\_CANIF\_CONSTR\_00010]**

<span id="page-246-2"></span>**[SWS\_CANIF\_CONSTR\_00011]**

<span id="page-246-3"></span>**[SWS\_CANIF\_CONSTR\_00012]**

<span id="page-246-4"></span>**[SWS\_CANIF\_CONSTR\_00013]**

03h.c

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

<span id="page-247-0"></span>**[SWS\_CANIF\_CONSTR\_00014]**

03h.c

*Upstream requirements:* [SRS\\_Can\\_02003](#page-26-5)

dFor each [CanIfTxPduCfg](#page-192-1) that contains [CanIfTxPduXLParams](#page-199-0) where the parameters [CanIfTxPduCanId](#page-193-0) and/or [CanIfTxPduCanIdMask](#page-193-1) are configured or a Meta-Data item of type CAN\_ID\_32 is configured for the global PDU referenced via [CanI](#page-197-2)[fTxPduRef](#page-197-2), the [CanIfTxPduXLParams](#page-199-0).[CanIfXLSduType](#page-199-3) shall be configured as

248 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-248-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_-

SRS\_Can\_01139, SRS\_Can\_01014, SRS\_Can\_02006

249 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_- 00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00417, SRS\_BSW\_00164, SRS\_BSW\_00007, SRS\_BSW\_- 00307, SRS\_BSW\_00373, SRS\_BSW\_00328, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_- 00330, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00341,

<span id="page-248-1"></span>**[SWS\_CANIF\_NA\_00999]**

<span id="page-249-0"></span>**B Change History**

**lease R23-11**

**Number Heading**

[\[SWS\\_CANIF\\_00958\]](#page-144-2) [\[SWS\\_CANIF\\_00959\]](#page-144-3) [\[SWS\\_CANIF\\_00960\]](#page-144-4) [\[SWS\\_CANIF\\_00961\]](#page-144-5) [\[SWS\\_CANIF\\_00962\]](#page-144-6) [\[SWS\\_CANIF\\_00963\]](#page-129-2) [\[SWS\\_CANIF\\_00964\]](#page-130-3) [\[SWS\\_CANIF\\_00965\]](#page-130-4) [\[SWS\\_CANIF\\_00966\]](#page-130-5)

<span id="page-249-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-249-3"></span>**B.1.2 Changed Specification Items in R23-11**

**Number Heading**

[\[SWS\\_CANIF\\_00747\]](#page-73-1) [\[SWS\\_CANIF\\_00748\]](#page-73-2) [\[SWS\\_CANIF\\_00750\]](#page-73-3)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-249-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

[\[SWS\\_CANIF\\_91016\]](#page-129-3) Definition of callback function CanIf\_ConfirmCtrlPnAvailability

[SWS\_CANIF\_00011] Definition of configurable interface <User\_TxConfirmation> [SWS\_CANIF\_00012] Definition of configurable interface <User\_RxIndication> [\[SWS\\_CANIF\\_00014\]](#page-140-1) Definition of configurable interface <User\_ControllerBusOff> [\[SWS\\_CANIF\\_00532\]](#page-139-2) Definition of configurable interface <User\_ValidateWakeupEvent> [\[SWS\\_CANIF\\_00687\]](#page-147-2) Definition of configurable interface <User\_ControllerModeIndication>

[\[SWS\\_CANIF\\_00693\]](#page-148-4) Definition of configurable interface <User\_TrcvModeIndication>

5

250 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[\[SWS\\_CANIF\\_91017\]](#page-143-2) Definition of configurable interface <User\_ConfirmCtrlPnAvailability>

**Table B.1: Added Specification Items in R23-11**

specification items do not appear as hyperlinks in the document.

4

[\[SWS\\_CANIF\\_00788\]](#page-144-7) Definition of configurable interface <User\_ClearTrcvWufFlagIndication>

[\[SWS\\_CANIF\\_00814\]](#page-146-5) Definition of configurable interface <User\_CheckTrcvWakeFlagIndication>

**Table B.2: Changed Specification Items in R23-11**

251 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[\[SWS\\_CANIF\\_00821\]](#page-142-4) Definition of configurable interface <User\_ConfirmPnAvailability>

**Number Heading**

[\[SWS\\_CANIF\\_00754\]](#page-129-4) [\[SWS\\_CANIF\\_00771\]](#page-111-2)

[\[SWS\\_CANIF\\_00794\]](#page-145-0) [\[SWS\\_CANIF\\_00795\]](#page-145-1) [\[SWS\\_CANIF\\_00796\]](#page-145-2) [\[SWS\\_CANIF\\_00800\]](#page-146-2) [\[SWS\\_CANIF\\_00801\]](#page-146-3) [\[SWS\\_CANIF\\_00802\]](#page-146-4) [\[SWS\\_CANIF\\_00808\]](#page-131-3) [\[SWS\\_CANIF\\_00812\]](#page-132-2) [\[SWS\\_CANIF\\_00813\]](#page-112-2)

[\[SWS\\_CANIF\\_00823\]](#page-142-5) [\[SWS\\_CANIF\\_00824\]](#page-142-6) [\[SWS\\_CANIF\\_00825\]](#page-143-3) [\[SWS\\_CANIF\\_00915\]](#page-77-2) [\[SWS\\_CANIF\\_00916\]](#page-78-0) [\[SWS\\_CANIF\\_00917\]](#page-78-1) [\[SWS\\_CANIF\\_00918\]](#page-79-0) [\[SWS\\_CANIF\\_NA\\_-](#page-248-1)

<span id="page-250-0"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-250-1"></span>**B.1.4 Added Constraints in R23-11**

<span id="page-250-2"></span>**B.1.5 Changed Constraints in R23-11**

[00999\]](#page-248-1)

none

none

none

<span id="page-251-0"></span>**B.1.6 Deleted Constraints in R23-11**

252 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

none

<span id="page-252-0"></span>**B.2 Change History of this document according to AUTOSAR Re-**

[\[SWS\\_CANIF\\_00967\]](#page-53-2) Support of meta data type TIMETUPLE\_TYPE\_PTR at reception indication [\[SWS\\_CANIF\\_92000\]](#page-77-4) Security event context data definition: SEV\_CAN\_TX\_ERROR\_DETECTED [\[SWS\\_CANIF\\_92001\]](#page-78-2) Security event context data definition: SEV\_CAN\_RX\_ERROR\_DETECTED [\[SWS\\_CANIF\\_92002\]](#page-79-1) Security event context data definition: SEV\_CAN\_ERRORSTATE\_PASSIVE [\[SWS\\_CANIF\\_92003\]](#page-79-2) Security event context data definition: SEV\_CAN\_ERRORSTATE\_BUSOFF **Table B.3: Added Specification Items in R24-11**

**lease R24-11**

**Number Heading**

**Number Heading**

[\[SWS\\_CANIF\\_00056\]](#page-53-1) [\[SWS\\_CANIF\\_00075\]](#page-63-1)

[\[SWS\\_CANIF\\_00383\]](#page-49-1) [\[SWS\\_CANIF\\_00412\]](#page-123-2) [\[SWS\\_CANIF\\_00489\]](#page-63-2) [\[SWS\\_CANIF\\_00665\]](#page-29-2) [\[SWS\\_CANIF\\_00666\]](#page-32-1)

[\[SWS\\_CANIF\\_00739\]](#page-56-2)

<span id="page-252-1"></span>**B.2.1 Added Specification Items in R24-11**

<span id="page-252-2"></span>**B.2.2 Changed Specification Items in R24-11**

[\[ECUC\\_CanIf\\_00247\]](#page-188-2) Definition of EcucParamConfContainerDef CanIfInitCfg [\[ECUC\\_CanIf\\_00248\]](#page-192-2) Definition of EcucParamConfContainerDef CanIfTxPduCfg [\[ECUC\\_CanIf\\_00249\]](#page-200-2) Definition of EcucParamConfContainerDef CanIfRxPduCfg [\[ECUC\\_CanIf\\_00840\]](#page-196-2) Definition of EcucBooleanParamDef CanIfTxPduTriggerTransmit

[\[SWS\\_CANIF\\_00006\]](#page-124-4) Definition of callback function CanIf\_RxIndication [\[SWS\\_CANIF\\_00007\]](#page-122-2) Definition of callback function CanIf\_TxConfirmation

[\[SWS\\_CANIF\\_00142\]](#page-82-2) Definition of imported datatypes of module CanIf [\[SWS\\_CANIF\\_00218\]](#page-127-4) Definition of callback function CanIf\_ControllerBusOff [\[SWS\\_CANIF\\_00294\]](#page-137-1) Definition of optional interfaces requested by module CanIf

[\[SWS\\_CANIF\\_00699\]](#page-132-3) Definition of callback function CanIf\_ControllerModeIndication

[\[SWS\\_CANIF\\_00762\]](#page-130-6) Definition of callback function CanIf\_ClearTrcvWufFlagIndication [\[SWS\\_CANIF\\_00763\]](#page-131-4) Definition of callback function CanIf\_CheckTrcvWakeFlagIndication

5

253 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[\[SWS\\_CANIF\\_00764\]](#page-133-2) Definition of callback function CanIf\_TrcvModeIndication [\[SWS\\_CANIF\\_00815\]](#page-128-3) Definition of callback function CanIf\_ConfirmPnAvailability

4

[\[SWS\\_CANIF\\_91008\]](#page-134-1) Definition of API function CanIf\_ControllerErrorStatePassive

[\[SWS\\_CANIF\\_91016\]](#page-129-3) Definition of callback function CanIf\_ConfirmCtrlPnAvailability

[SWS\_CANIF\_00011] Definition of configurable interface <User\_TxConfirmation> [SWS\_CANIF\_00012] Definition of configurable interface <User\_RxIndication>

**Table B.4: Changed Specification Items in R24-11**

[ECUC\_CanIf\_00527] Definition of EcucEnumerationParamDef CanIfTxPduUserTxConfirmationUL [ECUC\_CanIf\_00528] Definition of EcucFunctionNameDef CanIfTxPduUserTxConfirmationName [ECUC\_CanIf\_00529] Definition of EcucEnumerationParamDef CanIfRxPduUserRxIndicationUL [ECUC\_CanIf\_00530] Definition of EcucFunctionNameDef CanIfRxPduUserRxIndicationName [ECUC\_CanIf\_00842] Definition of EcucFunctionNameDef CanIfTxPduUserTriggerTransmitName

5

254 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[\[SWS\\_CANIF\\_91009\]](#page-135-3) Definition of API function CanIf\_ErrorNotification

[\[SWS\\_CANIF\\_91015\]](#page-125-3) Definition of API function CanIf\_XLRxIndication

[\[SWS\\_CANIF\\_91013\]](#page-120-1) Definition of API function CanIf\_GetIngressTimeStamp

[\[SWS\\_CANIF\\_91010\]](#page-77-3) Security events for CanIf

<span id="page-253-0"></span>**B.2.3 Deleted Specification Items in R24-11**

**Number Heading**

[SWS\_CANIF\_00135] [SWS\_CANIF\_00414] [SWS\_CANIF\_00423] [SWS\_CANIF\_00438] [SWS\_CANIF\_00439] [SWS\_CANIF\_00441] [SWS\_CANIF\_00442]

**Number Heading**

[\[SWS\\_CANIF\\_00829\]](#page-68-4) [\[SWS\\_CANIF\\_00830\]](#page-68-5) [\[SWS\\_CANIF\\_00885\]](#page-122-3) [\[SWS\\_CANIF\\_00913\]](#page-77-1) [\[SWS\\_CANIF\\_00915\]](#page-77-2) [\[SWS\\_CANIF\\_00916\]](#page-78-0) [\[SWS\\_CANIF\\_00917\]](#page-78-1) [\[SWS\\_CANIF\\_00918\]](#page-79-0) [\[SWS\\_CANIF\\_00941\]](#page-93-0) [\[SWS\\_CANIF\\_00948\]](#page-126-3) [\[SWS\\_CANIF\\_00953\]](#page-65-2)

4

[SWS\_CANIF\_00886] Definition of configurable interface <User\_TriggerTransmit>

**Table B.5: Deleted Specification Items in R24-11**

255 of 255 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Number Heading**

[SWS\_CANIF\_00445] [SWS\_CANIF\_00448] [SWS\_CANIF\_00542] [SWS\_CANIF\_00543] [SWS\_CANIF\_00544] [SWS\_CANIF\_00550] [SWS\_CANIF\_00551] [SWS\_CANIF\_00552] [SWS\_CANIF\_00554] [SWS\_CANIF\_00555] [SWS\_CANIF\_00556] [SWS\_CANIF\_00557] [SWS\_CANIF\_00858] [SWS\_CANIF\_00859] [SWS\_CANIF\_00879] [SWS\_CANIF\_00880]

[SWS\_CANIF\_00888] [SWS\_CANIF\_00889] [SWS\_CANIF\_00890] [SWS\_CANIF\_00891]

none

none

none

<span id="page-254-0"></span>**B.2.4 Added Constraints in R24-11**

<span id="page-254-1"></span>**B.2.5 Changed Constraints in R24-11**

<span id="page-254-2"></span>**B.2.6 Deleted Constraints in R24-11**