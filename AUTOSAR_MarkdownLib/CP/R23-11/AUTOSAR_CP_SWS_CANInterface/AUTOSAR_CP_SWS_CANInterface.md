• Support for selective WakeUp via

• Support hardware-based timestamping

• Rework of Error classification chapters

• Update reference to ISO 11898-1:2015

• Changed Document Status from Final to

• Removal of pretended networking

• Minor corrections/clarifications

• Minor corrections/clarifications

• Introduction of Security Events

CAN-Controller

• Editorial changes

• CAN XL Support

• Editorial changes

• Editorial changes

• Minor corrections

• Editorial changes

published

5

1 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Document Title** Specification of CAN Interface

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 12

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

2 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

• Receive Data Length Check per Pdu

• Remove dummy implementations for

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

• Restricted PDU mode changes

description in [chapter](#page-137-0) [9](#page-137-0)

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

3 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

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

4 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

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

5 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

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

6 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-11-0) 12

[2 Acronyms and Abbreviations](#page-14-0) 15

[3 Related documentation](#page-16-0) 17

[4 Constraints and assumptions](#page-18-0) 19

[5 Dependencies to other modules](#page-19-0) 20

[6 Requirements Tracing](#page-24-0) 25

[7 Functional specification](#page-28-0) 29

7 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[7.1 General Functionality](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.2 Hardware object handles](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3 Static L-PDUs](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.4 Dynamic L-PDUs](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.1 Dynamic Transmit L-PDUs](#page-33-0) . . . . . . . . . . . . . . . . . . . 34 [7.4.2 Dynamic receive L-PDUs](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [7.5 Physical channel view](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.6 CAN Hardware Unit](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.7 BasicCAN and FullCAN reception](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38 [7.8 Initialization](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.9 Transmit request](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.10 Transmit data flow](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.11 Transmit buffering](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.11.1 General behavior](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.11.2 Buffer characteristics](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44 [7.11.2.1 Storage of L-PDUs in the transmit L-PDU buffer](#page-43-1) . . . 44 [7.11.2.2 Clearance of transmit L-PDU buffers](#page-45-0) . . . . . . . . . 46 [7.11.2.3 Initialization of transmit L-PDU buffers](#page-45-1) . . . . . . . . 46 [7.11.3 Data integrity of transmit L-PDU buffers](#page-45-2) . . . . . . . . . . . . 46

[3.1 Input documents & related standards and norms](#page-16-1) . . . . . . . . . . . . 17 [3.2 Related specification](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[4.1 Limitations](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.2 Applicability to car domains](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . 19

[5.1 Upper Protocol Layers](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.2 Initialization: Ecu State Manager](#page-20-1) . . . . . . . . . . . . . . . . . . . . . 21 [5.3 Mode Control: CAN State Manager](#page-20-2) . . . . . . . . . . . . . . . . . . . . 21 [5.4 Lower layers: CAN Driver](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.5 Lower layers: CAN Transceiver Driver](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [5.6 Configuration](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.7 File structure](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.7.1 Code file structure](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.7.2 Header file structure](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . 24

**Contents**

[7.12 Transmit confirmation](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.13 Receive data flow](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.14 Receive indication](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.15 Read received data](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.16 Read Tx/Rx notification status](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . 52 [7.17 Data integrity](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.18 CAN Controller Mode](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.18.1 General Functionality](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . 53 [7.18.2 CAN Controller Operation Modes](#page-53-0) . . . . . . . . . . . . . . . 54 [7.18.3 Controller Mode Transitions](#page-54-0) . . . . . . . . . . . . . . . . . . . 55 [7.18.4 Wake-up](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.18.4.1 Wake-up detection](#page-55-0) . . . . . . . . . . . . . . . . . . . 56 [7.18.4.2 Wake-up Validation](#page-55-1) . . . . . . . . . . . . . . . . . . . 56

[7.19 PDU channel mode control](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.19.1 PDU channel groups](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . 57 [7.19.2 PDU channel modes](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . 58 [7.19.2.1 CANIF\\_OFFLINE](#page-58-0) . . . . . . . . . . . . . . . . . . . . 59 [7.19.2.2 CANIF\\_ONLINE](#page-59-0) . . . . . . . . . . . . . . . . . . . . 60 [7.19.2.3 CANIF\\_OFFLINE\\_ACTIVE](#page-60-0) . . . . . . . . . . . . . . 61

[7.20 Software receive filter](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.20.1 Software filtering concept](#page-61-0) . . . . . . . . . . . . . . . . . . . . 62 [7.20.2 Software filter algorithms](#page-63-0) . . . . . . . . . . . . . . . . . . . . 64 [7.21 Data Length Check](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.22 L-SDU dispatcher to upper layers](#page-64-0) . . . . . . . . . . . . . . . . . . . . . 65 [7.23 Polling mode](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.24 Multiple CAN Driver support](#page-64-2) . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.24.1 Transmit requests by using multiple CAN Drivers](#page-65-0) . . . . . . . 66 [7.24.2 Notification mechanism using multiple CAN Drivers](#page-66-0) . . . . . 67 [7.25 Partial Networking](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.26 CAN FD Support](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.27 CAN XL Support](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.27.1 Dynamic Control of CAN XL Attributes](#page-71-0) . . . . . . . . . . . . . 72 [7.28 Security Events](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.29 Error classification](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [7.29.1 Development Errors](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . 74 [7.29.2 Runtime Errors](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.29.3 Transient Faults](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.29.4 Production Errors](#page-74-2) . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.29.5 Extended Production Errors](#page-74-3) . . . . . . . . . . . . . . . . . . . 75

[8 API specification](#page-75-0) 76

8 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[8.1 Imported types](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.2 Type definitions](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.2.1 CanIf\\_ConfigType](#page-75-3) . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.2.2 CanIf\\_PduModeType](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . 77 [8.2.3 CanIf\\_NotifStatusType](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . 78

[8.3 Function definitions](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.3.1 CanIf\\_Init](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.3.2 CanIf\\_DeInit](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.3.3 CanIf\\_SetControllerMode](#page-78-1) . . . . . . . . . . . . . . . . . . . . 79 [8.3.4 CanIf\\_GetControllerMode](#page-79-0) . . . . . . . . . . . . . . . . . . . . 80 [8.3.5 CanIf\\_GetControllerErrorState](#page-80-0) . . . . . . . . . . . . . . . . . 81 [8.3.6 CanIf\\_Transmit](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.3.7 CanIf\\_ReadRxPduData](#page-84-0) . . . . . . . . . . . . . . . . . . . . . 85 [8.3.8 CanIf\\_ReadTxNotifStatus](#page-85-0) . . . . . . . . . . . . . . . . . . . . 86 [8.3.9 CanIf\\_ReadRxNotifStatus](#page-86-0) . . . . . . . . . . . . . . . . . . . . 87 [8.3.10 CanIf\\_SetPduMode](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88 [8.3.11 CanIf\\_GetPduMode](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . 89 [8.3.12 CanIf\\_GetVersionInfo](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . 89 [8.3.13 CanIf\\_SetDynamicTxId](#page-89-0) . . . . . . . . . . . . . . . . . . . . . 90 [8.3.14 CanIf\\_SetTrcvMode](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . 91 [8.3.15 CanIf\\_GetTrcvMode](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . 92 [8.3.16 CanIf\\_GetTrcvWakeupReason](#page-92-0) . . . . . . . . . . . . . . . . . 93 [8.3.17 CanIf\\_SetTrcvWakeupMode](#page-94-0) . . . . . . . . . . . . . . . . . . 95 [8.3.18 CanIf\\_CheckWakeup](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . 96 [8.3.19 CanIf\\_CheckValidation](#page-96-0) . . . . . . . . . . . . . . . . . . . . . 97 [8.3.20 CanIf\\_GetTxConfirmationState](#page-97-0) . . . . . . . . . . . . . . . . . 98 [8.3.21 CanIf\\_ClearTrcvWufFlag](#page-98-0) . . . . . . . . . . . . . . . . . . . . 99 [8.3.22 CanIf\\_CheckTrcvWakeFlag](#page-98-1) . . . . . . . . . . . . . . . . . . . 99 [8.3.23 CanIf\\_SetBaudrate](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . 100 [8.3.24 CanIf\\_GetControllerRxErrorCounter](#page-100-0) . . . . . . . . . . . . . . 101 [8.3.25 CanIf\\_GetControllerTxErrorCounter](#page-101-0) . . . . . . . . . . . . . . 102 [8.3.26 CanIf\\_EnableBusMirroring](#page-101-1) . . . . . . . . . . . . . . . . . . . 102 [8.3.27 CanIf\\_GetCurrentTime](#page-102-0) . . . . . . . . . . . . . . . . . . . . . 103 [8.3.28 CanIf\\_EnableEgressTimeStamp](#page-103-0) . . . . . . . . . . . . . . . . 104 [8.3.29 CanIf\\_GetEgressTimeStamp](#page-104-0) . . . . . . . . . . . . . . . . . . 105 [8.3.30 CanIf\\_GetIngressTimeStamp](#page-105-0) . . . . . . . . . . . . . . . . . . 106 [8.4 Callback notifications](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [8.4.1 CanIf\\_TriggerTransmit](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . 107 [8.4.2 CanIf\\_TxConfirmation](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . 107 [8.4.3 CanIf\\_RxIndication](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . 109 [8.4.4 CanIf\\_XLRxIndication](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . 110 [8.4.5 CanIf\\_ControllerBusOff](#page-110-0) . . . . . . . . . . . . . . . . . . . . . 111 [8.4.6 CanIf\\_ConfirmPnAvailability](#page-111-0) . . . . . . . . . . . . . . . . . . 112 [8.4.7 CanIf\\_ConfirmCtrlPnAvailability](#page-112-0) . . . . . . . . . . . . . . . . 113 [8.4.8 CanIf\\_ClearTrcvWufFlagIndication](#page-113-0) . . . . . . . . . . . . . . . 114 [8.4.9 CanIf\\_CheckTrcvWakeFlagIndication](#page-114-0) . . . . . . . . . . . . . 115 [8.4.10 CanIf\\_ControllerModeIndication](#page-115-0) . . . . . . . . . . . . . . . . 116 [8.4.11 CanIf\\_TrcvModeIndication](#page-116-0) . . . . . . . . . . . . . . . . . . . 117 [8.4.12 CanIf\\_ControllerErrorStatePassive](#page-117-0) . . . . . . . . . . . . . . . 118 [8.4.13 CanIf\\_ErrorNotification](#page-117-1) . . . . . . . . . . . . . . . . . . . . . 118 [8.5 Scheduled functions](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119

9 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[8.6 Expected interfaces](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [8.6.1 Mandatory interfaces](#page-118-2) . . . . . . . . . . . . . . . . . . . . . . 119 [8.6.2 Optional interfaces](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . 120 [8.6.3 Configurable interfaces](#page-121-0) . . . . . . . . . . . . . . . . . . . . . 122 [8.6.3.1 <User\\_TriggerTransmit>](#page-122-0) . . . . . . . . . . . . . . . . 123 [8.6.3.2 <User\\_TxConfirmation>](#page-123-0) . . . . . . . . . . . . . . . . 124 [8.6.3.3 <User\\_RxIndication>](#page-125-0) . . . . . . . . . . . . . . . . . . 126 [8.6.3.4 <User\\_ValidateWakeupEvent>](#page-126-0) . . . . . . . . . . . . 127 [8.6.3.5 <User\\_ControllerBusOff>](#page-128-0) . . . . . . . . . . . . . . . 129 [8.6.3.6 <User\\_ConfirmPnAvailability>](#page-129-0) . . . . . . . . . . . . . 130 [8.6.3.7 <User\\_ConfirmCtrlPnAvailability>](#page-130-0) . . . . . . . . . . . 131 [8.6.3.8 <User\\_ClearTrcvWufFlagIndication>](#page-131-0) . . . . . . . . . 132 [8.6.3.9 <User\\_CheckTrcvWakeFlagIndication>](#page-132-0) . . . . . . . . 133 [8.6.3.10 <User\\_ControllerModeIndication>](#page-134-0) . . . . . . . . . . 135 [8.6.3.11 <User\\_TrcvModeIndication>](#page-135-0) . . . . . . . . . . . . . . 136

[9 Sequence diagrams](#page-137-0) 138

[10 Configuration specification](#page-156-0) 157

10 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[10.1 Containers and configuration parameters](#page-156-1) . . . . . . . . . . . . . . . . . 157 [10.1.1 CanIf](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [10.1.2 CanIfPrivateCfg](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . . . 160 [10.1.3 CanIfPublicCfg](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 162 [10.1.4 CanIfInitCfg](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [10.1.5 CanIfTxPduCfg](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 175 [10.1.6 CanIfTxPduXLParams](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . 183 [10.1.7 CanIfRxPduCfg](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . . . . 185 [10.1.8 CanIfRxPduXLParams](#page-191-0) . . . . . . . . . . . . . . . . . . . . . 192 [10.1.9 CanIfRxPduCanIdRange](#page-193-0) . . . . . . . . . . . . . . . . . . . . 194 [10.1.10 CanIfDispatchCfg](#page-194-0) . . . . . . . . . . . . . . . . . . . . . . . . 195 [10.1.11 CanIfCtrlCfg](#page-204-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 205 [10.1.12 CanIfCtrlDrvCfg](#page-206-0) . . . . . . . . . . . . . . . . . . . . . . . . . 207 [10.1.13 CanIfTrcvDrvCfg](#page-207-0) . . . . . . . . . . . . . . . . . . . . . . . . . 208 [10.1.14 CanIfTrcvCfg](#page-208-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 209 [10.1.15 CanIfInitHohCfg](#page-210-0) . . . . . . . . . . . . . . . . . . . . . . . . . 211

[9.1 Transmit request \(single CAN Driver\)](#page-137-1) . . . . . . . . . . . . . . . . . . . 138 [9.2 Transmit request \(multiple CAN Drivers\)](#page-138-0) . . . . . . . . . . . . . . . . . 139 [9.3 Transmit confirmation \(interrupt mode\)](#page-140-0) . . . . . . . . . . . . . . . . . . 141 [9.4 Transmit confirmation \(polling mode\)](#page-141-0) . . . . . . . . . . . . . . . . . . . 142 [9.5 Transmit confirmation \(with buffering\)](#page-142-0) . . . . . . . . . . . . . . . . . . . 143 [9.6 Trigger Transmit Request](#page-143-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [9.7 Receive indication \(interrupt mode\)](#page-145-0) . . . . . . . . . . . . . . . . . . . . 146 [9.8 Receive indication \(polling mode\)](#page-147-0) . . . . . . . . . . . . . . . . . . . . . 148 [9.9 Read received data](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [9.10 Start CAN network](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [9.11 BusOff notification](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 154 [9.12 BusOff recovery](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 155

[10.1.16 CanIfHthCfg](#page-211-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 212 [10.1.17 CanIfHrhCfg](#page-212-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 213 [10.1.18 CanIfHrhRangeCfg](#page-214-0) . . . . . . . . . . . . . . . . . . . . . . . 215 [10.1.19 CanIfBufferCfg](#page-217-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 218 [10.1.20 CanIfSecurityEventRefs](#page-219-0) . . . . . . . . . . . . . . . . . . . . . 220 [10.2 Configuration constraints](#page-221-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 222

[A Not applicable requirements](#page-224-0) 225

[B Change History](#page-225-0) 226

11 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[R23-11](#page-225-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 226 [B.1.1 Added Specification Items in R23-11](#page-225-2) . . . . . . . . . . . . . . 226 [B.1.2 Changed Specification Items in R23-11](#page-225-3) . . . . . . . . . . . . 226 [B.1.3 Deleted Specification Items in R23-11](#page-226-0) . . . . . . . . . . . . . 227 [B.1.4 Added Constraints in R23-11](#page-226-1) . . . . . . . . . . . . . . . . . . 227 [B.1.5 Changed Constraints in R23-11](#page-226-2) . . . . . . . . . . . . . . . . 227 [B.1.6 Deleted Constraints in R23-11](#page-227-0) . . . . . . . . . . . . . . . . . 228

[B.1 Change History of this document according to AUTOSAR Release](#page-225-1)

<span id="page-11-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module CAN Interface.

of the CAN Driver for the upper communication layers.

physical CAN channel related view.

This specification describes the functionality, API and the configuration for the

As depicted in [Figure](#page-12-0) [1.1](#page-12-0) the CAN Interface module is located between the low level CAN device drivers (CAN Driver [\[1\]](#page-16-2) and Transceiver Driver [\[2\]](#page-16-3)) and the upper communication service layers (i.e. CAN State Manager [\[3\]](#page-16-4), CAN Network Management [\[4\]](#page-16-5), CAN Transport Protocol [\[5\]](#page-16-6), PDU Router [\[6\]](#page-16-7)). It represents the interface to the services

The CAN Interface module provides a unique interface to manage different CAN hardware device types like CAN Controllers and CAN Transceivers used by the defined ECU hardware layout. Thus multiple underlying internal and external CAN Controllers/CAN Transceivers can be controlled by the CAN State Managers module based on a

12 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-12-0"></span>**Figure 1.1: AUTOSAR CAN Layer Model (see [\[7\]](#page-16-8))**

The CAN Interface module consists of all CAN hardware independent tasks, which belongs to the CAN communication device drivers of the corresponding ECU. Those functionality is implemented once in the CAN Interface module, so that underlying CAN device drivers only focus on access and control of the corresponding specific CAN

[CanIf](#page-14-1) fulfils main control flow and data flow requirements of the PDU Router and upper layer communication modules of the AUTOSAR COM stack: *transmit request processing*, *transmit confirmation* / *receive indication* / *error notification* and *start* / *stop* of a [CAN Controller](#page-14-2) and thus *waking up* / *participating on a network*. Its data processing and notification API is based on [CAN L-SDUs](#page-14-3), whereas APIs for control

In case of [Transmit Requests](#page-15-0) [CanIf](#page-14-1) completes the [L-PDU](#page-14-4) transmission with cor[r](#page-14-2)esponding parameters and relays the [CAN L-PDU](#page-14-4) via the appropriate [CanDrv](#page-14-5) to the

13 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

and mode handling provides a [CAN Controller](#page-14-2) related view.

hardware device.

[CAN Controller](#page-14-2). At reception [CanIf](#page-14-1) distributes the [Received L-PDUs](#page-15-1) as [L-](#page-14-3) [-SDUs](#page-14-3) to the upper layer. The assignment between Receive [L-SDU](#page-14-3) and upper layer is statically configured. At transmit confirmation [CanIf](#page-14-1) is responsible for the notification

The CAN Interface module provides CAN communication abstracted access to the CAN Driver and CAN Transceiver Driver services for control and supervision of the CAN network. The CAN Interface forwards downwards the status change requests from the CAN State Manager to the lower layer CAN device drivers, and upwards the CAN Driver / CAN Transceiver Driver events are forwarded by the CAN Interface

14 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

of upper layers about successful transmission.

module to e.g. the corresponding NM module.

<span id="page-14-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-14-5"></span>CanDrv CAN Driver module

<span id="page-14-1"></span>CanIf CAN Interface module

<span id="page-14-19"></span>CanId CAN Identifier

<span id="page-14-21"></span>CAN FD CAN with Flexible Data-Rate

<span id="page-14-9"></span><span id="page-14-8"></span>CanSm CAN State Manager module CanTp CAN Transport Layer module CanTrcv CAN Transceiver Driver module

<span id="page-14-18"></span><span id="page-14-17"></span><span id="page-14-16"></span><span id="page-14-10"></span>EcuM ECU State Manager module HOH CAN hardware object handle HRH CAN hardware receive handle HTH CAN hardware transmit handle J1939Nm J1939 Network Management module J1939Tp J1939 Transport Layer module

<span id="page-14-13"></span><span id="page-14-12"></span><span id="page-14-6"></span>LLC logical link control PduR PDU Router module PN Partial Networking SchM Scheduler Module

<span id="page-14-23"></span><span id="page-14-15"></span>SDT SDU type SDU service data unit VCID Virtual CAN network ID XLFF XL Frame Format

**Abbreviation / Acronym: Description:**

<span id="page-14-7"></span>CanNm CAN Network Management module

<span id="page-14-20"></span><span id="page-14-14"></span><span id="page-14-11"></span>CanTSyn Global Time Synchronization over CAN ComM Communication Manager module

<span id="page-14-22"></span>DCM Diagnostic Communication Manager module

RAM.

channel.

CAN Device Driver Generic term of CAN Driver and CAN Transceiver Driver.

15 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-14-3"></span>CAN L-SDU

Buffer

CAN communication matrix

<span id="page-14-2"></span>CAN Controller

module that are not included in the [\[8,](#page-16-9) AUTOSAR glossary].

Router).

The glossary below includes acronyms and abbreviations relevant to the CAN Interface

<span id="page-14-4"></span>CAN L-PDU CAN Protocol Data Unit. Consists of an identifier, Data Length

and data (SDU) Visible to the CAN driver.

CAN Service Data Unit. Data that are transported inside the CAN L-PDU. Visible to the upper layers of the CAN interface (e.g. PDU

Fixed sized memory area for a single data unit (e.g. CAN ID, Data Length, SDU, etc.) is stored at a dedicated memory address in

• Definition of all CAN PDUs (Identifier, Data Length)

A CAN Controller is a CPU on-chip or external standalone hardware device. One CAN Controller is connected to one physical

Describes the complete CAN network:

• Source and Sinks for PDUs

• Participating nodes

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

L-PDU L-PDU of which the direction is set to "lower to upper layer".

L-PDU L-PDU of which the direction is set to "upper to lower layer".

used to refer a HTH.

transmit buffer pool.

ware object.

tion Code, too.

Lowest In - First Out / LOFO This is a data storage procedure, whereas always the elements

L-PDU channel group Group of CAN L-PDUs, which belong to just one underlying net-

<span id="page-15-0"></span>Tx request Transmit request to the CAN Interface module from a upper layer

16 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

module of the CanIf

with the lowest values will be extracted.

Hardware Unit may access different networks.

<span id="page-15-2"></span>Hardware object / HW object A CAN hardware object is defined as a PDU buffer inside the

face Layer for i.e. software filtering.

to store whole receive L-PDUs.

<span id="page-15-8"></span>CAN Hardware Unit

chine

CanIfRxBuffer

CanIfTxBuffer

(HRH)

(HTH)

CanIf Controller mode state ma-

<span id="page-15-1"></span>CanIf Receive L-PDU / CanIf Rx

CanIf Receive L-PDU buffer /

<span id="page-15-5"></span>CanIf Transmit L-PDU / CanIf Tx

<span id="page-15-7"></span>CanIf Transmit L-PDU buffer /

<span id="page-15-4"></span>Hardware Receive Handle

<span id="page-15-3"></span>Hardware Transmit Handle

Inner priority inversion

Outer priority inversion

<span id="page-15-6"></span>Physical channel

Integration Code

Driver.

<span id="page-16-0"></span>**3 Related documentation**

AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-16-4"></span>[3] Specification of CAN State Manager

<span id="page-16-6"></span>[5] Specification of CAN Transport Layer

AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-16-7"></span>[6] Specification of PDU Router

<span id="page-16-8"></span>[7] Layered Software Architecture

AUTOSAR\_FO\_TR\_Glossary

<span id="page-16-12"></span>[11] Requirements on CAN

AUTOSAR\_CP\_SRS\_CAN

<http://www.can-cia.org>

of service data unit types <http://www.can-cia.org>

<span id="page-16-17"></span>[16] Specification of ECU Configuration

AUTOSAR\_CP\_TPS\_ECUConfiguration

[13] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-16-9"></span>[8] Glossary

<span id="page-16-3"></span>[2] Specification of CAN Transceiver Driver

AUTOSAR\_CP\_SWS\_CANTransceiverDriver

AUTOSAR\_CP\_SWS\_CANNetworkManagement

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-16-10"></span>[9] General Specification of Basic Software Modules

<span id="page-16-11"></span>[10] General Requirements on Basic Software Modules

<span id="page-16-14"></span><span id="page-16-13"></span>[12] ISO 11898-1:2015 – Road vehicles – Controller area network (CAN)

Data link layer and physical coding sub-layer requirements

<span id="page-16-15"></span>[14] CiA 610-1 version 1.0.0 (DSP) - CAN XL specifications and test plans - Part 1:

<span id="page-16-16"></span>[15] CiA 611-1 version 1.0.0 (DSP) - CAN XL higher layer functions - Part 1:Definition

17 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

AUTOSAR\_CP\_SWS\_CANStateManager

AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-16-5"></span>[4] Specification of CAN Network Management

<span id="page-16-2"></span>[1] Specification of CAN Driver

<span id="page-16-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-17-0"></span>**3.2 Related specification**

quired specification for CAN Interface.

General], which is also valid for CAN Interface.

AUTOSAR provides a General Specification on Basic Software modules [\[9,](#page-16-10) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

18 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-18-0"></span>**4 Constraints and assumptions**

<span id="page-18-2"></span>**4.2 Applicability to car domains**

used.

The CAN Interface can be used for CAN communication only and is specifically designed to operate with one or multiple underlying CAN Drivers and CAN Transceiver Drivers. Several CAN Driver modules covering different CAN Hardware Units are represented by just one generic interface as specified in the CAN Driver specification [\[1\]](#page-16-2). As well in the same manner several CAN Transceiver Driver modules covering different CAN Transceiver devices are represented by just one generic interface as specified in the CAN Transceiver Driver specification [\[2,](#page-16-3) Specification of CAN Transceiver Driver].

Please be aware that an active PnTxFilter ensures that the first messages on bus is CanIfTxPduPnFilterPdu. In case that CanIfTxPduPnFilterPdu is the NM-PDU the COM-Stack start up takes care that the PduGroups are disabled until successful transmission of that PDU. However, transmit requests for other PDUs (i.e. initially started PDUs, TP-PDUs, XCP-PDUs) will be rejected until the configured PDU was sent. Only the very first PDU which initiates the Wake-up of the Network has to be the CanIfTx-PduPnFilterPdu. In case communication is ongoing and there is an successful reception of frame with PnTxFilter enabled, PnTxFilter shall be disabled. The PnTxFilter is

in this case not needed since an Ack will be provided by an already active Node.

The CAN Interface can be used for all domain applications when the CAN protocol is

19 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Other protocols than CAN (i.e. LIN or FlexRay) are not supported.

<span id="page-18-1"></span>**4.1 Limitations**

<span id="page-19-0"></span>**5 Dependencies to other modules**

[5.1\)](#page-19-1).

This section describes the relations to other modules within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information and services, which are required by the CAN Interface Layer from other modules (see [Figure](#page-19-1)

<span id="page-19-1"></span>**Figure 5.1: CANIF dependencies in AUTOSAR BSW**

20 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-20-0"></span>**5.1 Upper Protocol Layers**

(Abbr.: [J1939Nm](#page-14-13)).

[section](#page-51-1) [7.17](#page-51-1) ["Data integrity"](#page-51-1).

refer directly to the CAN Hardware.

Controllers and CAN Transceivers.

<span id="page-20-3"></span>**5.4 Lower layers: CAN Driver**

content of received and transmitted frames.

<span id="page-20-1"></span>**5.2 Initialization: Ecu State Manager**

<span id="page-20-2"></span>**5.3 Mode Control: CAN State Manager**

position in the AUTOSAR Basic Software Architecture.

control of operation modes is done in CanSm only.

Inside the AUTOSAR BSW architecture the upper layers of the CAN Interface module (Abbr.: [CanIf](#page-14-1)) are represented by the PDU Router module (Abbr.: [PduR](#page-14-6)), CAN Network Management module (Abbr.: [CanNm](#page-14-7)), CAN Transport Layer module (Abbr.: [CanTp](#page-14-8)), CAN State Manager module (Abbr.: [CanSm](#page-14-9)), ECU State Manager module (Abbr.: [EcuM](#page-14-10)), Complex Driver modules (Abbr.: *CDD*), Universal Calibration Protocol module (Abbr.: *XCP*), Global Time Synchronization over CAN (Abbr.: [CanTSyn](#page-14-11)), J1939 Transport Layer module (Abbr.: [J1939Tp](#page-14-12)) and J1939 Network Management module

The AUTOSAR BSW architecture indicates that the application data buffers are located in the upper layer, to which they belong. Direct access to these buffers is prohibited. The buffer location is passed by the CanIf from or to the CAN Driver module (Abbr.: [CanDrv](#page-14-5)) during transmission and reception. During execution of these transmission/reception indication services buffer location is passed. Data integrity is guaranteed by use of lock mechanisms each time the buffer has been accessed. See

The API used by the CanIf consists of notification services as basic agents for the transfer of CAN related data (i.e. Data Length) to the target upper layer. The call parameters of these services points to the information buffered in the CanDrv or they

In addition, the CanIf supports a callout to the Bus Mirroring module, to report the

The EcuM initializes the CanIf (refer to [\[3,](#page-16-4) Specification of ECU State Manager]).

The CanSm module is responsible for mode control management of all supported CAN

The main lower layer CAN device driver is represented by the CanDrv (see [\[1,](#page-16-2) Specification of CAN Driver]). The CanIf has a close relation to the CanDrv as a result of its

The CanDrv provides a hardware abstracted access to the CAN Controller only, but

21 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

The CanDrv detects and processes events of the CAN Controllers and notifies those

The CanIf passes operation mode requests of the CanSm to the corresponding under-

[CanDrv](#page-14-5) provides a normalized L-PDU to ensure hardware independence of [CanIf](#page-14-1). The pointer to this normalized L-PDU points either to a temporary buffer (for e.g. data normalizing) or to the CAN hardware dependent [CanDrv](#page-14-5). For [CanIf](#page-14-1) the kind of L-PDU

The CanIf provides notification services used by the CanDrv in all notifications scenarios, for example: *transmit confirmation* ([CanIf\\_TxConfirmation\(\)](#page-106-2)), *receive indication* (CAN 2.0/FD [CanIf\\_RxIndication\(\)](#page-108-1), CAN XL [CanIf\\_XLRxIndication\(\)](#page-109-1) [\)](#page-109-1) and *notification of a controller mode change* [CanIf\\_ControllerModeIndication](#page-115-1)

In case of using multiple CanDrv serving different interrupt vectors these callback services mentioned above must be re-entrant, refer to [section](#page-64-2) [7.24](#page-64-2) ["Multiple CAN Driver](#page-64-2)

The callback services called by the CanDrv are declared and implemented inside the CanIf. The callback services called by the CanIf are declared and placed inside the appropriate upper communication service layer, for example PduR, CanNm, CanTp.

The number of configured CAN Controllers does not necessarily belong to the number of used CAN Transceivers. In case multiple CAN Controllers of a different types operate on the same CAN network, one CAN Transceiver and [CanTrcv](#page-14-14) is sufficient, whereas dependent to the type of the CAN Controller devices one or two different CanDrv are

The second available lower layer CAN device driver is represented by the CanTrcv

Each CanTrcv itself does operation mode control of the CAN Transceiver device. The CanIf just maps all APIs of several underlying CanTrcvs to a unique one, thus CanSm is able to trigger a transition of the corresponding CAN Transceiver modes. No control

The CanIf maps the following services of all underlying CanTrcvs to one unique interface. These are further described in the CAN Transceiver Driver SWS (see [\[2,](#page-16-3) Specifi-

• Unique CanTrcv mode request and read services to manage the operation modes

22 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

or handling functionality belonging to CanTrcv is done inside the CanIf.

[support"](#page-64-2). Reentrancy of callback functions is specified in [section](#page-105-1) [8.4.](#page-105-1)

The CanIf structure is specified in [section](#page-23-0) [5.7](#page-23-0) ["File structure"](#page-23-0).

needed (see [section](#page-34-1) [7.5](#page-34-1) ["Physical channel view"](#page-34-1)).

(see [\[2,](#page-16-3) Specification of CAN Transceiver Driver]).

cation of CAN Transceiver Driver]):

<span id="page-21-0"></span>**5.5 Lower layers: CAN Transceiver Driver**

of each underlying CAN Transceiver device.

to the CanIf.

lying CAN Controllers.

buffer is invisible.

[\(\)](#page-115-1).

• Read service for CAN Transceiver *wake up reason* support.

This section gives a summary of the retrieved information, e.g.:

the available CAN Drivers (see [CanIfCtrlDrvCfg](#page-206-1)).

[Filter](#page-213-0), [CanIfHrhCanCtrlIdRef](#page-213-1), [CanIfHrhIdSymRef](#page-213-2))

time for integration of [CanIf](#page-14-1) inside the AUTOSAR COM stack:

=> Used for dispatching of transmit confirmation services

=> Used for [L-SDU](#page-14-3) dispatching during receive indication

<span id="page-22-0"></span>**5.6 Configuration**

dling of the used underlying CAN Controller.

[CanIfHthIdSymRef](#page-211-2)).

(see [CanIfTxPduId](#page-176-0)).

(see [CanIfRxPduId](#page-187-0)).

[CanIfTxPduCfg](#page-174-1), [CanIfRxPduCfg](#page-184-1)):

• Mode request service to *enable*/*disable*/*clear* wake up event state of each used

CAN transceiver ([CanIf\\_SetTrcvMode\(\)](#page-90-1), see [\[SWS\\_CANIF\\_00287\]](#page-90-2)).

The [CanIf](#page-14-1) design is optimized to manage CAN protocol specific capabilities and han-

The CanIf is capable to change the CAN configuration without a *re-build*. Therefore, the function [CanIf\\_Init\(\)](#page-77-3) (see [\[SWS\\_CANIF\\_00001\]](#page-77-4)) retrieves the required CAN configuration information from configuration containers and parameters, which are specified (linked as references, or additional parameters) in [chapter](#page-156-0) [10,](#page-156-0) see [Figure](#page-157-1) [10.1.](#page-157-1)

• Number of CAN Controllers. The number of CAN Controllers is necessary for dispatching of transmit and receive L-PDUs and for the control of the status of

• Number of Hardware Object Handles. To supervise transmit requests the CAN Interface needs to know the number of HTHs and the assignments between each HTH and the corresponding CAN Controller (see [CanIfHthCanCtrlIdRef](#page-211-1);

• Range of received CAN IDs passing hardware acceptance filter for each hardware object. The CAN Interface uses fixed assignments between HRHs and L-PDUs to be received in the corresponding hardware object to conduct a search algorithm (see [section](#page-60-1) [7.20](#page-60-1) ["Software receive filter"](#page-60-1), see [CanIfHrhSoftware-](#page-213-0)

[CanIf](#page-14-1) needs information about all used upper communication service layers and [L-](#page-14-3) [-SDUs](#page-14-3) to be dispatched. The following information has to be set up at configuration

• Transmitting upper layer module and transmit *I-PDU* for each transmit [L-SDU](#page-14-3).

• Receiving upper layer module and receive *I-PDU* for each receive [L-SDU](#page-14-3).

The CanIf needs the description of the controller and the own ECU, which is connected to one or multiple CAN networks. The following information is therefore retrieved from the CAN communication matrix, part of the AUTOSAR system configuration (see

23 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

• All L-PDUs received on each physical channel of this ECU. => Used for software filtering and receive [L-SDU](#page-14-3) dispatch

• Properties of these L-PDUs (ID, Data Length).

=> Used for the transmit confirmation services

=> Used for the L-PDU dispatch

• Symbolic [L-PDU](#page-14-4)/[L-SDU](#page-14-3) name.

<span id="page-23-0"></span>**5.7 File structure**

*()*

<span id="page-23-1"></span>**5.7.1 Code file structure**

<span id="page-23-2"></span>**5.7.2 Header file structure**

declared within CanIf.c.

=> Used for the transmit request and Transmit L-PDU dispatch

• Transmitter for each transmitted [L-SDU](#page-14-3) (i.e. PduR, CanNm, CanTp).

• Receiver for each receive [L-SDU](#page-14-3) (i.e. PduR, CanNm, CanTp)

=> Used for the representation of Rx/Tx data buffer addresses

The values for the function pointers for each [CanDrv](#page-14-5) are given at link time.

constants, global data and services that are specified in [CanIf](#page-14-1).c*()*

is enabled (see [CanIfBusMirroringSupport](#page-161-1)).c*[\(SRS\\_Can\\_01172\)](#page-26-0)*

• All [L-SDUs](#page-14-3) that shall be transmitted by each physical channel on this ECU.

=> Used for software filtering, receive indication services, Data Length Check

**[SWS\_CANIF\_00378]** d[CanIf](#page-14-1) shall access the location of the API of all used underlying [CanDrvs](#page-14-5) for link time configuration by a set of function pointers for each [CanDrv](#page-14-5).c

**[SWS\_CANIF\_00672]** dThe header file CanIf.h only contains extern declarations of

Constants, global data types and functions that are only used by [CanIf](#page-14-1) internally, are

<span id="page-23-3"></span>**[SWS\_CANIF\_00903]** d[CanIf](#page-14-1) shall include the header file Mirror.h if Bus Mirroring

24 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[\[SWS\\_CANIF\\_00916\]](#page-72-1) [\[SWS\\_CANIF\\_00917\]](#page-72-2) [\[SWS\\_CANIF\\_00918\]](#page-73-2) [\[SWS\\_CANIF\\_00919\]](#page-117-2) [\[SWS\\_CANIF\\_00920\]](#page-118-3) [\[SWS\\_CANIF\\_00921\]](#page-118-4) [\[SWS\\_CANIF\\_91008\]](#page-117-3) [\[SWS\\_CANIF\\_91009\]](#page-117-4)

[\[SWS\\_CANIF\\_00311\]](#page-79-1) [\[SWS\\_CANIF\\_00313\]](#page-80-1) [\[SWS\\_CANIF\\_00319\]](#page-82-0) [\[SWS\\_CANIF\\_00320\]](#page-82-1) [\[SWS\\_CANIF\\_00325\]](#page-84-1) [\[SWS\\_CANIF\\_00326\]](#page-85-1) [\[SWS\\_CANIF\\_00331\]](#page-85-2) [\[SWS\\_CANIF\\_00336\]](#page-86-1) [\[SWS\\_CANIF\\_00341\]](#page-87-1) [\[SWS\\_CANIF\\_00346\]](#page-88-2) [\[SWS\\_CANIF\\_00352\]](#page-89-1) [\[SWS\\_CANIF\\_00353\]](#page-89-2) [\[SWS\\_CANIF\\_00364\]](#page-92-1) [\[SWS\\_CANIF\\_00398\]](#page-96-1) [\[SWS\\_CANIF\\_00404\]](#page-96-2) [\[SWS\\_CANIF\\_00410\]](#page-107-0) [\[SWS\\_CANIF\\_00416\]](#page-108-2) [\[SWS\\_CANIF\\_00417\]](#page-108-3) [\[SWS\\_CANIF\\_00419\]](#page-108-4) [\[SWS\\_CANIF\\_00429\]](#page-111-1) [\[SWS\\_CANIF\\_00535\]](#page-95-1) [\[SWS\\_CANIF\\_00536\]](#page-95-2) [\[SWS\\_CANIF\\_00537\]](#page-93-0) [\[SWS\\_CANIF\\_00538\]](#page-90-3) [\[SWS\\_CANIF\\_00648\]](#page-91-1) [\[SWS\\_CANIF\\_00649\]](#page-93-1) [\[SWS\\_CANIF\\_00650\]](#page-92-2) [\[SWS\\_CANIF\\_00656\]](#page-80-2) [\[SWS\\_CANIF\\_00657\]](#page-88-3) [\[SWS\\_CANIF\\_00774\]](#page-79-2) [\[SWS\\_CANIF\\_00860\]](#page-87-2) [\[SWS\\_CANIF\\_00869\]](#page-100-1) [\[SWS\\_CANIF\\_00898\]](#page-80-3) [\[SWS\\_CANIF\\_00899\]](#page-81-1) [\[SWS\\_CANIF\\_00907\]](#page-100-2) [\[SWS\\_CANIF\\_00908\]](#page-100-3) [\[SWS\\_CANIF\\_00909\]](#page-101-2) [\[SWS\\_CANIF\\_00910\]](#page-101-3)

[\[SWS\\_CANIF\\_91010\]](#page-71-3)

[\[SWS\\_CANIF\\_00001\]](#page-77-4)

[\[SWS\\_CANIF\\_00912\]](#page-102-1)

[\[SWS\\_CANIF\\_00135\]](#page-49-0)

[\[SWS\\_CANIF\\_91002\]](#page-78-2)

[\[SWS\\_CANIF\\_00142\]](#page-75-4)

[\[SWS\\_CANIF\\_00142\]](#page-75-4)

[\[SWS\\_CANIF\\_00001\]](#page-77-4)

[\[SWS\\_CANIF\\_00001\]](#page-77-4)

<span id="page-24-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

<span id="page-24-2"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_CANIF\\_00064\]](#page-51-2)

Modules shall check passed API

routines and functions that are running in interrupt context shall be

constants shall be placed and organized in a standard type header

and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be void

5

25 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

parameters for validity

<span id="page-24-7"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-24-10"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-24-1"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

kept short

<span id="page-24-9"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-24-4"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-24-5"></span>**[SRS\_BSW\_00353]** All integer type definitions of target

header

<span id="page-24-6"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-24-8"></span>**[SRS\_BSW\_00358]** The return type of init() functions

The following tables references the requirements specified in [\[10\]](#page-16-11) as well as [\[11\]](#page-16-12) and links to the fulfillment of these. Please note that if column 'Satisfied by' is empty for a specific requirement this means that this requirement is not fulfilled by this document.

<span id="page-24-3"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_CANIF\\_00913\]](#page-71-2) [\[SWS\\_CANIF\\_00915\]](#page-72-0)

4

[\[SWS\\_CANIF\\_00158\]](#page-88-4)

[\[SWS\\_CANIF\\_00158\]](#page-88-4)

[\[SWS\\_CANIF\\_00001\]](#page-77-4)

[\[SWS\\_CANIF\\_00023\]](#page-29-1)

[\[SWS\\_CANIF\\_00012\]](#page-125-1)

[\[SWS\\_CANIF\\_00026\]](#page-63-2)

[\[SWS\\_CANIF\\_00005\]](#page-81-2)

[\[SWS\\_CANIF\\_00007\]](#page-106-3)

[\[SWS\\_CANIF\\_00068\]](#page-44-0)

[\[SWS\\_CANIF\\_00030\]](#page-62-0)

[\[SWS\\_CANIF\\_00063\]](#page-43-2)

[\[SWS\\_CANIF\\_00001\]](#page-77-4)

[\[SWS\\_CANIF\\_00001\]](#page-77-4)

[\[SWS\\_CANIF\\_00003\]](#page-78-3)

[\[SWS\\_CANIF\\_00229\]](#page-79-3)

[\[SWS\\_CANIF\\_00014\]](#page-128-1)

[\[SWS\\_CANIF\\_00033\]](#page-45-3)

[\[SWS\\_CANIF\\_00194\]](#page-84-2)

[\[SWS\\_CANIF\\_00881\]](#page-43-4)

[\[SWS\\_CANIF\\_00381\]](#page-43-3) [\[SWS\\_CANIF\\_00382\]](#page-40-1)

**Requirement Description Satisfied by**

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

configuration structure as single

and interface shall be independent from underlying CAN Controller and

communication stack shall be notified by the CAN Interface about an

check for correct DLC of received

transmission confirmation dispatcher

interface to the static configuration information of the CAN Driver

implement an interface for

selection of configuration sets

service to change the CAN Controller

service to query the CAN controller

bus-off state of a device to an upper

lose messages in receive direction

5

26 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

transmit shall be guaranteed

produce 100% bus load

transmission request service

<span id="page-25-14"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-25-15"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-25-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

CAN Transceiver

occurred reception

<span id="page-25-0"></span>**[SRS\_Can\_01001]** The CAN Interface implementation

<span id="page-25-6"></span>**[SRS\_Can\_01005]** The CAN Interface shall perform a

PDUs

<span id="page-25-12"></span>**[SRS\_Can\_01008]** The CAN Interface shall provide a

<span id="page-25-16"></span>**[SRS\_Can\_01009]** The CAN Interface shall provide a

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

<span id="page-25-18"></span>**[SRS\_Can\_01029]** The CAN Interface shall report

<span id="page-25-17"></span>**[SRS\_Can\_01003]** The appropriate higher

implementation

4

[\[SWS\\_CANIF\\_00194\]](#page-84-2)

[\[SWS\\_CANIF\\_00230\]](#page-86-2)

[\[SWS\\_CANIF\\_00179\]](#page-56-2)

[\[SWS\\_CANIF\\_00286\]](#page-56-3)

[\[SWS\\_CANIF\\_00939\]](#page-81-3)

[\[SWS\\_CANIF\\_91002\]](#page-78-2)

[\[SWS\\_CANIF\\_91001\]](#page-80-4)

[\[SWS\\_CANIF\\_00911\]](#page-102-2)

[\[SWS\\_CANIF\\_00202\]](#page-85-3) [\[SWS\\_CANIF\\_00230\]](#page-86-2)

[\[SWS\\_CANIF\\_00281\]](#page-38-0) [\[SWS\\_CANIF\\_00877\]](#page-38-1)

[\[SWS\\_CANIF\\_00243\]](#page-82-2) [\[SWS\\_CANIF\\_00877\]](#page-38-1)

[\[SWS\\_CANIF\\_00162\]](#page-82-3) [\[SWS\\_CANIF\\_00677\]](#page-53-1) [\[SWS\\_CANIF\\_00877\]](#page-38-1) [\[SWS\\_CANIF\\_00893\]](#page-83-0)

[\[SWS\\_CANIF\\_00903\]](#page-23-3) [\[SWS\\_CANIF\\_00904\]](#page-41-1) [\[SWS\\_CANIF\\_00905\]](#page-46-2) [\[SWS\\_CANIF\\_00906\]](#page-49-1)

[\[SWS\\_CANIF\\_91011\]](#page-103-1) [\[SWS\\_CANIF\\_91012\]](#page-104-1) [\[SWS\\_CANIF\\_91013\]](#page-105-2) [\[SWS\\_CANIF\\_91014\]](#page-102-3)

[\[SWS\\_CANIF\\_00162\]](#page-82-3) [\[SWS\\_CANIF\\_00677\]](#page-53-1) [\[SWS\\_CANIF\\_00893\]](#page-83-0) [\[SWS\\_CANIF\\_00937\]](#page-71-4) [\[SWS\\_CANIF\\_00938\]](#page-71-5) [\[SWS\\_CANIF\\_00939\]](#page-81-3) [\[SWS\\_CANIF\\_00940\]](#page-83-1) [\[SWS\\_CANIF\\_00941\]](#page-83-2) [\[SWS\\_CANIF\\_00942\]](#page-84-3) [\[SWS\\_CANIF\\_00943\]](#page-84-4) [\[SWS\\_CANIF\\_00944\]](#page-89-3) [\[SWS\\_CANIF\\_00945\]](#page-110-1) [\[SWS\\_CANIF\\_00946\]](#page-110-2) [\[SWS\\_CANIF\\_00947\]](#page-110-3) [\[SWS\\_CANIF\\_00948\]](#page-110-4) [\[SWS\\_CANIF\\_00949\]](#page-110-5) [\[SWS\\_CANIF\\_00950\]](#page-110-6) [\[SWS\\_CANIF\\_00951\]](#page-60-2) [\[SWS\\_CANIF\\_00952\]](#page-60-3) [\[SWS\\_CANIF\\_00953\]](#page-61-1) [\[SWS\\_CANIF\\_00954\]](#page-61-2) [\[SWS\\_CANIF\\_00955\]](#page-61-3) [\[SWS\\_CANIF\\_00956\]](#page-61-4) [\[SWS\\_CANIF\\_00957\]](#page-82-4)

[\[SWS\\_CANIF\\_CONSTR\\_00001\]](#page-221-1) [\[SWS\\_CANIF\\_CONSTR\\_00002\]](#page-221-2) [\[SWS\\_CANIF\\_CONSTR\\_00003\]](#page-221-3) [\[SWS\\_CANIF\\_CONSTR\\_00004\]](#page-221-4) [\[SWS\\_CANIF\\_CONSTR\\_00005\]](#page-222-0) [\[SWS\\_CANIF\\_CONSTR\\_00006\]](#page-222-1) [\[SWS\\_CANIF\\_CONSTR\\_00007\]](#page-222-2) [\[SWS\\_CANIF\\_CONSTR\\_00008\]](#page-222-3)

5

**Requirement Description Satisfied by**

provide a procedural interface to read out data of single CAN messages by upper layers (Polling mechanism)

provide the possibility to have polling and callback notification mechanism

Standard (11bit) and Extended (29bit)

Standard (11bit) and Extended (29bit) Identifiers at same time on one

service to check for a CAN Wake-up

CAN and CAN FD frames

controller error state

an interface for de-initialization

function to return the current CAN

function to provide received and transmitted frames to the Bus

shall secure that the first message on the bus is the wakeup frame.

5

27 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

provide a service to check for validation of a CAN wake-up event

<span id="page-26-9"></span>**[SRS\_Can\_01129]** The CAN Interface module shall

<span id="page-26-10"></span>**[SRS\_Can\_01130]** Receive Status Interface of CAN Interface

<span id="page-26-11"></span>**[SRS\_Can\_01131]** The CAN Interface module shall

<span id="page-26-6"></span>**[SRS\_Can\_01136]** The CAN Interface module shall

in parallel

<span id="page-26-1"></span>**[SRS\_Can\_01140]** The CAN Interface shall support both

Identifiers

<span id="page-26-2"></span>**[SRS\_Can\_01141]** The CAN Interface shall support both

network

<span id="page-26-5"></span>**[SRS\_Can\_01151]** The CAN Interface shall provide a

event.

<span id="page-26-3"></span>**[SRS\_Can\_01162]** CAN Interface shall support classic

<span id="page-26-7"></span>**[SRS\_Can\_01168]** The CAN Interface shall implement

<span id="page-26-8"></span>**[SRS\_Can\_01169]** The CAN interface shall provide a

<span id="page-26-0"></span>**[SRS\_Can\_01172]** The CAN Interface shall provide a

Mirroring

<span id="page-26-12"></span>**[SRS\_Can\_01181]** If partial networking is used, the ECU

<span id="page-26-4"></span>**[SRS\_Can\_02003]** The CAN Interface shall support CAN XL frames

4

[\[SWS\\_CANIF\\_CONSTR\\_00009\]](#page-222-4) [\[SWS\\_CANIF\\_CONSTR\\_00010\]](#page-222-5) [\[SWS\\_CANIF\\_CONSTR\\_00011\]](#page-222-6) [\[SWS\\_CANIF\\_CONSTR\\_00012\]](#page-223-0) [\[SWS\\_CANIF\\_CONSTR\\_00013\]](#page-223-1) [\[SWS\\_CANIF\\_CONSTR\\_00014\]](#page-223-2)

4

**Table 6.1: RequirementsTracing**

28 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Requirement Description Satisfied by**

<span id="page-28-0"></span>**7 Functional specification**

The services of [CanIf](#page-14-1) can be divided into the following main groups:

services are called within the corresponding *ISRs* in [CanDrv](#page-14-5).

[CanDrv](#page-14-5) processes interrupts triggered by the [CAN Controller](#page-14-2). [CanIf](#page-14-1), which is event based, is notified when an event occurs. In this case the relevant [CanIf](#page-14-1)

[CanDrv](#page-14-5) is triggered by the [SchM](#page-14-15) and performs subsequent processes (*Polling Mode*). In this case Can\_MainFunction\_<Write/Read/BusOff/Wakeup/ Transceiver>() must be called periodically within a defined time interval. [CanIf](#page-14-1) is notified by [CanDrv](#page-14-5) about events (*Reception*, *Transmission*, *BusOff*, *Timeout*), that occurred in one of the [CAN Controllers](#page-14-2), equally to the interrupt driven operation. [CanDrv](#page-14-5) is responsible for the update of the corresponding information which belongs to the occurred event in the [CAN Controller](#page-14-2), for example

The functionality can be divided between *interrupt driven* and *polling driven* opera-

Examples: Polling driven *FullCAN* reception and interrupt driven *BasicCAN* recep-

This specification describes a unique interface, which is valid for all three types of operation modes. Summarized, [CanIf](#page-14-1) works in the same way, either if any events are processed on interrupt, task level or mixed. The only difference is the call context and probably the way of interruption of the notifications: *pre-emptive* or *co-operative*. All

29 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-28-1"></span>**7.1 General Functionality**

• Transmit request services

• Transmit confirmation services

• Reception indication services

• PDU mode control services

Possible applications of [CanIf](#page-14-1):

reception of a [L-PDU](#page-14-4).

iii. Mixed Mode: interrupt and polling driven [CanDrv](#page-14-5)

tion mode depending on the used [CAN Controllers](#page-14-2).

services are performed in accordance with the configuration.

The following paragraphs describe the functionality of [CanIf](#page-14-1).

tion, polling driven transmit and interrupt driven reception, etc.

• Controller mode control services

• Initialization

i. Interrupt Mode

ii. Polling Mode

<span id="page-29-0"></span>**7.2 Hardware object handles**

concrete CAN hardware buffer properties.

• [Hardware Transmit Handle](#page-15-3) ([HTH](#page-14-17)) and

*reception*, software filtering shall be enabled in [CanIf](#page-14-1).c*()*

single or fixed group of Rx [L-SDU](#page-14-3) (CanRxPduIds).c*()*

• [Hardware Receive Handle](#page-15-4) ([HRH](#page-14-18)).

a target upper layer module.c*()*

of hardware.

*[Can\\_01001\)](#page-25-0)*

[Drv](#page-14-5):

c*()*

identifier for communication buffers of the CAN mailbox.

[Hardware Object Handles](#page-14-16) ([HOH](#page-14-16)) for transmission ([HTH](#page-14-17)) as well as for reception [\(](#page-14-18) [HRH](#page-14-18)) represent an abstract reference to a *CAN mailbox structure*, that contains CAN related parameters such as CanId, DLC and data. Based on the CAN hardware buffer abstraction each [Hardware Object](#page-15-2) is referenced in [CanIf](#page-14-1) independent of the CAN hardware buffer layout. The [HOH](#page-14-16) is used as a parameter in the calls of [CanDrv](#page-14-5)'s interface services and is provided by [CanDrv](#page-14-5)'s configuration and used by [CanDrv](#page-14-5) as

[CanIf](#page-14-1) acts only as user of the [Hardware Object Handle](#page-14-16), but does not interpret it on the basis of hardware specific information. [CanIf](#page-14-1) therefore remains independent

<span id="page-29-1"></span>**[SWS\_CANIF\_00023]** d[CanIf](#page-14-1) shall avoid direct access to hardware specific communication buffers and shall access it exclusively via [CanDrv](#page-14-5) interface services.c*[\(SRS\\_-](#page-25-0)*

Rationale for [\[SWS\\_CANIF\\_00023\]](#page-29-1): [CanIf](#page-14-1) remains independent of hardware, because [CanDrv](#page-14-5) interfaces are called with [HOH](#page-14-16) parameters, which abstract from the

Each [CAN Controller](#page-14-2) can provide multiple [CAN Transmit Hardware Objects](#page-15-2) in the CAN mailbox. These can be logically linked to one entire pool of [Hardware](#page-15-2)

**[SWS\_CANIF\_00662]** d[CanIf](#page-14-1) shall use two types of [HOHs](#page-14-16) to enable access to [Can-](#page-14-5)

**[SWS\_CANIF\_00291]** dDefinition of [HRH](#page-14-18): The [HRH](#page-14-18) shall be a handle referencing a

**[SWS\_CANIF\_00665]** dThe [HRH](#page-14-18) shall enable [CanIf](#page-14-1) to use *BasicCAN* or a *FullCAN* reception method of the referenced reception unit and to indicate a Received [L-SDU](#page-14-3) to

**[SWS\_CANIF\_00663]** dIf the [HRH](#page-14-18) references a reception unit configured for *BasicCAN*

**[SWS\_CANIF\_00664]** dIf multiple [HRHs](#page-14-18) are used, each [HRH](#page-14-18) shall belong at least to a

30 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

logical [Hardware Receive Object](#page-15-2) of the CAN Controller mailbox.c*()*

[Objects](#page-15-2) (multiplexed [Hardware Objects](#page-15-2)) and thus addressed by one [HTH](#page-14-17).

The [HRH](#page-14-18) can be configured to receive

• one single CanId (*FullCAN*)

• all CanIds.

• a group of single CanIds (*BasicCAN*)

• a range/area of CanIds (*BasicCAN*) or

**Figure 7.1: Mapping between PDU Ids and HW object handles**

31 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**[SWS\_CANIF\_00292]** dDefinition of [HTH](#page-14-17): The [HTH](#page-14-17) shall be a handle referencing a

**[SWS\_CANIF\_00666]** dThe [HTH](#page-14-17) shall enable [CanIf](#page-14-1) to use *BasicCAN* or *FullCAN* transmission method of the referenced transmission unit and to confirm a transmitted

<span id="page-31-1"></span>**[SWS\_CANIF\_00466]** dEach [CanIf Tx L-PDU](#page-15-5) shall statically be assigned to one [CanIfBufferCfg](#page-217-1) configuration container at configuration time (see [CanIfTxP-](#page-180-0)

Rationale for [\[SWS\\_CANIF\\_00466\]](#page-31-1): [CanIf Tx L-PDUs](#page-15-5) do not refer [HTHs](#page-14-17), but [Can-](#page-217-1)

**[SWS\_CANIF\_00667]** dIf multiple [HTHs](#page-14-17) are used, each [HTH](#page-14-17) shall belong to a single or

**[SWS\_CANIF\_00115]** d[CanIf](#page-14-1) shall be able to use all [HRHs](#page-14-18) and [HTHs](#page-14-17) of one [CanDrv](#page-14-5)

The dedicated [HRHs](#page-14-18) and [HTHs](#page-14-17) are derived from the configuration set of [CanDrv](#page-14-5). The definition of [HTH](#page-14-17)/[HRH](#page-14-18) inside the numbering area and [Hardware Objects](#page-15-2) is up to

[CanIf](#page-14-1) offers general access to the [CAN L-SDU](#page-14-3) related data for upper layers. Attributes of the following table are represented as configuration parameters and are

[CAN Identifier](#page-14-19) ([CanId](#page-14-19))

[CanIfRxPduDataLength](#page-186-0)

Reference to the PDU data (see [\[1,](#page-16-2) Specification of CAN Driver])

(see [CanIfRxPduCanIdRange](#page-193-1)),

[CanIfTxPduCanId](#page-175-0), range of [CanIds](#page-14-19) per *PDU*

CanIfRxPduCanId, [CanIfRxPduCanIdMask](#page-185-0)

Type of [CAN Identifier](#page-14-19) (*StandardCAN*, *ExtendedCAN*) referenced from [CanDrv](#page-14-5) via [CanIfHthIdSymRef](#page-211-2), [CanIfHrhIdSymRef](#page-213-2)

**CAN Interface specific attributes CAN Protocol Control Information (PCI)**

[HTH](#page-14-17)/[HRH](#page-14-18) of the [CAN Controller](#page-14-2) Data Length and Data Length Code (*DLC*)

32 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

logical [Hardware Transmit Object](#page-15-2) of the CAN Controller mailbox.c*()*

[L-SDU](#page-14-3) to a target upper layer module.c*()*

[IfBufferCfg](#page-217-1), which in turn do refer [HTHs](#page-14-17).

fixed group of [Tx L-PDU](#page-15-5) (CanTxPduIds).c*()*

as common, single numbering area starting with zero.c*()*

[duBufferRef](#page-180-0)).c*()*

[CanDrv](#page-14-5).

<span id="page-31-0"></span>**7.3 Static L-PDUs**

specified in [chapter](#page-156-0) [10:](#page-156-0)

Method of SW filtering

[CanIfRxPduId](#page-187-0))

[CanIfTxPduType](#page-178-0)

[CanIfPrivateSoftwareFilterType](#page-159-1)

Direction of [L-PDU](#page-14-4) (Tx, Rx) [CanIfTxPduId](#page-176-0),

Target ID for the corresponding upper layer [CanIfTxPduUserTxConfirmationUL](#page-179-0), [CanIfRxPduUserRxIndicationUL](#page-188-0)

Type of [Transmit L-PDU](#page-15-5) (STATIC, DYNAMIC)

Type of [Tx/Rx L-PDU](#page-15-1) (*FullCAN*, *BasicCAN*) [CanIfHthIdSymRef](#page-211-2), [CanIfHrhIdSymRef](#page-213-2)

[CanIf](#page-14-1) supports activation and deactivation of all [L-PDUs](#page-14-4) belonging to one [CAN Con](#page-14-2)[troller](#page-14-2) for transmission as well as for reception (see [7.19.2,](#page-57-0) see [CanIf\\_SetPdu-](#page-87-3)

Each [L-PDU](#page-14-4) is associated with an upper layer module in order to ensure correct dispatching during reception, transmission confirmation, and data access. Each upper layer module can use the [L-PDUs](#page-14-4) to serve different [CAN Controllers](#page-14-2) simultane-

According to the *PDU* architecture defined for the entire AUTOSAR communication stack (see [\[7,](#page-16-8) Layered Software Architecture]), the usage of [L-PDUs](#page-14-4) is split in two

• For transmission request and transmission/reception polling API the upper layer module uses the [L-SDU](#page-14-3) ID (CanTxPduId/CanRxPduId) defined by [CanIf](#page-14-1) as

• For all callback APIs, which are invoked by [CanIf](#page-14-1) at upper layer modules, [CanIf](#page-14-1) passes the target PduId defined by each upper layer module as parameter.

The principle is that the caller must use the defined target [L-PDU](#page-14-4)/[L-SDU](#page-14-3) Id of the

If power on initialization is not performed and upper layer performs transmit requests to [CanIf](#page-14-1), no [L-SDUs](#page-14-3) are transmitted to lower layer and *DET* shall be invoked. Thus, no un-initialized data can be transmitted on the network. Behavior of [L-PDU](#page-14-4)/[L-SDU](#page-14-3)

[CanIf](#page-14-1) shall support the ability to filter incoming messages using the CanIfRxPdu-CanIdMask. The filtering shall be done by comparing the incoming [CanId](#page-14-19) with the stored [CanIfRxPduCanId](#page-184-2) after applying the [CanIfRxPduCanIdMask](#page-185-0) to both IDs. This should be done after the filtering of regular [CanIds](#page-14-19) without mask, to allow for separate handling of some of the [CanIds](#page-14-19) that fall into the range defined by the mask

Additionally, DYNAMIC Tx and Rx [L-SDUs](#page-14-3) shall be supported, where the [CanId](#page-14-19) resides

During transmission of dynamic [L-SDUs](#page-14-3), when a [CanIfTxPduCanIdMask](#page-175-1) is defined, the variable parts of the [CanId](#page-14-19) provided via the MetaData must be merged with the [CanId](#page-14-19) by using this mask. When no [CanIfTxPduCanIdMask](#page-175-1) and no [CanIfTxPdu-](#page-175-0)

During reception of dynamic [L-SDUs](#page-14-3), the received [CanId](#page-14-19) shall be placed in the [L-SDU](#page-14-3) MetaData. The content of the MetaData is independent of the [CanIfRxPduCanId-](#page-185-0)

33 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[CanId](#page-175-0) are configured, the MetaData shall be used directly as [CanId](#page-14-19).

transmitting function is specified in detail in [subsection](#page-81-0) [8.3.6.](#page-81-0)

[Mode\(\)](#page-87-3), [\[SWS\\_CANIF\\_00008\]](#page-87-4)). For [L-PDU](#page-14-4) mode control refer to [section](#page-56-0) [7.19.](#page-56-0)

ously.

callee.

different ways:

parameter.

<span id="page-32-0"></span>**7.4 Dynamic L-PDUs**

or a [CanId](#page-14-19) based range.

[Mask](#page-185-0) parameter.

in the MetaData of the [L-SDU](#page-14-3).

**[SWS\_CANIF\_00844]** d[CanIf](#page-14-1) shall support dynamic [L-PDUs](#page-14-4), where the [CanId](#page-14-19) or

Definition of dynamic [Transmit L-PDUs](#page-15-5): [L-PDUs](#page-14-4) which allow reconfiguration of the [CanId](#page-14-19) during runtime ([CanIfTxPduType](#page-178-0)) or where the ID or parts thereof are pro-

The usage of all other [L-PDU](#page-14-4) elements are equal to normal static [Transmit L-PDUs](#page-15-5):

• The transmit confirmation notification [CanIfTxPduUserTxConfirmationUL](#page-179-0)

• The Data Length and the pointer to the data buffer are both determined by the

The function [CanIf\\_SetDynamicTxId\(\)](#page-89-4) (see [\[SWS\\_CANIF\\_00189\]](#page-89-5)) reconfigures

**[SWS\_CANIF\_00188]** d[CanIf](#page-14-1) shall process the two most significant bits of the CanId (see [\[1,](#page-16-2) Specification of CAN Driver], definition of Can\_IdType [*SWS\_Can\_00416*]) to determine which type of CanId is used and thus how the dynamic [Transmit L-PDU](#page-15-5)

**[SWS\_CANIF\_00673]** dThe CanIf shall guarantee data consistency of the [CanId](#page-14-19) in case of running function [CanIf\\_SetDynamicTxId\(\)](#page-89-4). This service may be interrupted by a *pre-emptive* call of [CanIf\\_Transmit\(\)](#page-81-4) affecting the same L-PDU,

**[SWS\_CANIF\_00855]** dIf CanIfTxPduCanIdMask and CanIfTxPduCanId are omit-

**[SWS\_CANIF\_00856]** dCanIfTxPduCanIdMask shall be ignored when meta data

**[SWS\_CANIF\_00854]** dIf the MetaDataItem CAN\_ID\_32, CanIfTxPduCanIdMask and CanIfTxPduCanId are available, CanIfTxPduCanIdMask defines the bits in CanIfTxPduCanId and the bits of the Can\_IdType derived from CanIfTxPdu-CanIdType that shall appear in the actual [CanId](#page-14-19), the other bits are taken from the

Note: The resulting ID could be calculated in the following way: (CanIfTxPduCanId & CanIfTxPduCanIdMask) | (<dynamic ID parts> & ∼CanIfTxPduCanIdMask)

**[SWS\_CANIF\_00857]** d[CanIf\\_Init\(\)](#page-77-3) (see [\[SWS\\_CANIF\\_00085\]](#page-78-4)) initializes the [CanIds](#page-14-19) of the dynamic [Transmit L-PDUs](#page-15-5) with [CanIfTxPduType](#page-178-0) to the value con-

34 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

relevant parts of the [CanId](#page-14-19) are placed in the MetaData of a [L-SDU](#page-14-3).c*()*

cannot be reconfigured as it belongs to the [L-PDU](#page-14-4).

upper layer module at call of [CanIf\\_Transmit\(\)](#page-81-4).

the [CanId](#page-14-19) of a dynamic [L-PDU](#page-14-4) with [CanIfTxPduType](#page-178-0).

ted, the [CanId](#page-14-19) is directly taken from the MetaData.c*()*

configuration does not contain CAN\_ID\_32 for this [L-SDU](#page-14-3).c*()*

<span id="page-33-0"></span>**7.4.1 Dynamic Transmit L-PDUs**

vided as MetaData of the [L-SDU](#page-14-3).

shall be transmitted.c*()*

MetaData.c*()*

see [\[SWS\\_CANIF\\_00064\]](#page-51-2).c*()*

figured via CanIfTxPduCanId.c*()*

<span id="page-34-0"></span>**7.4.2 Dynamic receive L-PDUs**

<span id="page-34-1"></span>**7.5 Physical channel view**

BusOff>(), refer to [\[SWS\\_CANIF\\_00014\]](#page-128-1)).

[trlId](#page-204-1).c*()*

Example:

[CanIfTrcvId](#page-208-1).c*()*

Example:

[CanId](#page-14-19) in the MetaDataItem of type CAN\_ID\_32.c*()*

request for all physical channels connected to a single network.

Definition of dynamic [Receive L-PDUs](#page-15-1): L-PDUs that correspond to a set of [CanIds](#page-14-19), where the actually received [CanId](#page-14-19) is provided to upper layers as part of the PDU data.

**[SWS\_CANIF\_00847]** dConfiguration shall ensure that dynamic [Receive L-PDUs](#page-15-1) use an ID range or a mask and that the MetaDataItem CAN\_ID\_32 is configured for the [L-SDU](#page-14-3). Besides, the software filtering must be enabled for these [L-SDUs](#page-14-3).c*()*

**[SWS\_CANIF\_00848]** dUpon reception of a dynamic [L-SDU](#page-14-3), [CanIf](#page-14-1) shall place the

A physical channel is linked with one CAN Controller and one CAN Transceiver, whereas one or multiple physical channels may be connected to a single network.

The CanIf provides services to control all CAN devices like CAN Controllers and CAN Transceivers of all supported ECU's CAN channel. Those APIs are used by the CanSm to provide a network view to the [ComM](#page-14-20) (see [\[3\]](#page-16-4)) used to perform *wake up* and *sleep*

The CanIf passes status information provided by the CanDrv and CanTrcv separately for each physical channel as status information for the CanSm (<User\_Controller-

**[SWS\_CANIF\_00653]** dThe CanIf shall provide a ControllerId, which abstracts from the different Controllers of the different CanDrv instances. The range of the ControllerIds within the CanIf shall start with '0'. It shall be configurable via [CanIfC-](#page-204-1)

**CanIf CanDrv A CanDrv B**

ControllerId 2 Controller 0

**[SWS\_CANIF\_00655]** dThe CanIf shall provide a TransceiverId, which abstracts from the different Transceivers of the different CanTrcv instances. The range of the TransceiverIds within the CanIf shall start with '0'. It shall be configurable via

**CanIf CanDrv A CanDrv B**

TransceiverId 2 Transceiver 0

35 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

ControllerId 0 Controller 0 ControllerId 1 Controller 1

TransceiverId 0 Transceiver 0 TransceiverId 1 Transceiver 1

During the notification process the CanIf maps the original CAN Controller or CAN Transceiver parameter from the Driver module to the CanSm. This mapping is done as the referenced CAN Controller or CAN Transceiver parameters are configured with the

**Figure 7.2: Physical channel view definition example A**

The CanIf supports multiple physical CAN channels. These have to be distinguished by the CanSm for network control. The CanIf API provides request and read control

Moreover the CanIf does not distinguish between dedicated types of CAN physical layers (i.e. *Low-Speed CAN* or *High-Speed CAN*), to which one or multiple CAN Con-

36 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

for multiple underlying physical CAN channels.

trollers are connected.

abstracted CanIf parameters ControllerId or TransceiverId.

**Figure 7.3: Physical channel view definition example B**

The CAN Hardware Unit combines one or multiple CAN Controller modules of the same type, which may be located on-chip or as external standalone devices. Each

If different types of [CAN Controllers](#page-14-2) are used, also different types of [CanDrvs](#page-14-5) have to be applied with a unified API to [CanIf](#page-14-1). [CanIf](#page-14-1) collects information about number and types of [CAN Controllers](#page-14-2) and their [Hardware Objects](#page-15-2) at configuration time. This allows transparent and hardware independent access to the [CAN Controllers](#page-14-2) from upper layer modules using [HOHs](#page-14-16) (refer to [section](#page-29-0) [7.2](#page-29-0) ["Hardware object handles"](#page-29-0)

[Figure](#page-37-1) [7.4](#page-37-1) shows a CAN Hardware Unit consisting of two CAN Controllers of the same

37 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CAN Hardware Unit is served by the corresponding [CanDrv](#page-14-5).

and [section](#page-64-2) [7.24](#page-64-2) ["Multiple CAN Driver support"](#page-64-2)).

type connected to two physical channels:

<span id="page-36-0"></span>**7.6 CAN Hardware Unit**

<span id="page-37-1"></span>**Figure 7.4: Typical CAN Hardware Unit**

CAN XL hardware has an entirely different approach for accessing the frames using

[CanIf](#page-14-1) distinguishes between *BasicCAN* and *FullCAN* handling for activation of soft-

A CAN mailbox ([Hardware Object](#page-15-2)) for *FullCAN* operation only enables transmission or reception of single [CanIds](#page-14-19). Accordingly, *BasicCAN* operation of one [Hardware](#page-15-2)

A [Hardware Receive Object](#page-15-2) for configured *BasicCAN* reception is able to receive a range of [CanIds](#page-14-19), which pass its hardware acceptance filter. This range may exceed the list of predefined [Rx L-PDUs](#page-15-1) to be received by this [HRH](#page-14-18). Therefore, [CanIf](#page-14-1) subsequently shall execute software filtering to pass only the predefined list of [Rx L-PDUs](#page-15-1)

38 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-37-0"></span>**7.7 BasicCAN and FullCAN reception**

This chapter only applies to CAN 2.0 and [CAN FD](#page-14-21).

[Object](#page-15-2) enables to transmit or receive a range of [CanIds](#page-14-19).

descriptors and queues, similar to Ethernet.

ware acceptance filtering.

to the corresponding upper layer modules. For more details please refer to [section](#page-60-1)

**[SWS\_CANIF\_00467]** d[CanIf](#page-14-1) shall configure and store an order on [HTHs](#page-14-17) and [HRHs](#page-14-18) for all [HOHs](#page-14-16) derived from the configuration containers [CanIfHthCfg](#page-211-3) and [Can-](#page-212-1)

**[SWS\_CANIF\_00468]** d[CanIf](#page-14-1) shall reference a hardware acceptance filter for each [HOH](#page-14-16) derived from the configuration parameters [CanIfHthIdSymRef](#page-211-2) and [Can-](#page-213-2)

The main difference between *BasicCAN* and *FullCAN* operation is in the need of a software acceptance filtering mechanism (see [section](#page-60-1) [7.20](#page-60-1) ["Software receive filter"](#page-60-1)).

<span id="page-38-2"></span>**[SWS\_CANIF\_00469]** d[CanIf](#page-14-1) shall give the possibility to configure and store a software acceptance filter for each [HRH](#page-14-18) of type *BasicCAN* configured by parameter [Can-](#page-213-0)

**[SWS\_CANIF\_00211]** d[CanIf](#page-14-1) shall execute the software acceptance filter from [\[SWS\\_CANIF\\_00469\]](#page-38-2) for the [HRH](#page-14-18) passed by callback function [CanIf\\_RxIndica-](#page-108-1)

*BasicCAN* and *FullCAN* objects may coexist in a single configuration setup. Multiple *BasicCAN* and *FullCAN* receive objects can be used, if provided by the underlying [CAN](#page-14-2)

<span id="page-38-1"></span>**[SWS\_CANIF\_00877]** dIf [CanIf](#page-14-1) receives a [L-PDU](#page-14-4) (see [CanIf\\_RxIndication\(\)](#page-108-1) [\)](#page-108-1), it shall perform the following comparisons to select the correct reception [L-SDU](#page-14-3)

• compare [CanIfRxPduCanId](#page-184-2) with the passed Mailbox->CanId (Can\_Id-

• compare CanIfRxPduCanIdType with the two most significant bits of the

Basically, [CanIf](#page-14-1) supports reception either of *Standard CAN IDs* or *Extended CAN IDs* on one [Physical CAN Channel](#page-15-6) by the parameters [CanIfTxPduCanIdType](#page-176-1) and

<span id="page-38-0"></span>**[SWS\_CANIF\_00281]** d[CanIf](#page-14-1) shall accept and handle *StandardCAN IDs* and *ExtendedCAN IDs* on the same [Physical Channel](#page-15-6) (= mixed mode operation).c*[\(SRS\\_-](#page-26-1)*

In a mixed mode operation *Standard CAN IDs* and *Extended CAN IDs* can be used mixed at the same time on the same CAN network. Mixed mode operation can be accomplished, if the *BasicCAN*/*FullCAN* [Hardware Objects](#page-15-2) have been configured separately for either *StandardCAN* or *ExtendedCAN* operation using configuration parameters [CanIfTxPduCanIdType](#page-176-1) and [CanIfRxPduCanIdType](#page-185-1). In case of mixed

39 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[7.20](#page-60-1) ["Software receive filter"](#page-60-1).

[IfHrhSoftwareFilter](#page-213-0).c*()*

configured in CanIfRxPduCfg:

[CanIfRxPduCanIdType](#page-185-1).

*[Can\\_01140\)](#page-26-1)*

Type) excluding the two most significant bits

passed Mailbox->CanId (Can\_IdType)

c*[\(SRS\\_Can\\_01140,](#page-26-1) [SRS\\_Can\\_01141,](#page-26-2) [SRS\\_Can\\_01162\)](#page-26-3)*

[IfHrhCfg](#page-212-1).c*()*

[tion\(\)](#page-108-1).c*()*

[Controllers](#page-14-2).

[IfHrhIdSymRef](#page-213-2).c*()*

mode operation the software acceptance filter algorithm (see [section](#page-60-1) [7.20](#page-60-1) ["Software](#page-60-1)

[\[SWS\\_CANIF\\_00281\]](#page-38-0) is an optional feature. This feature can be realized by different

The [EcuM](#page-14-10) calls the CanIf's function [CanIf\\_Init\(\)](#page-77-3) for initialization of the entire CanIf (see [\[SWS\\_CANIF\\_00001\]](#page-77-4)). All global variables and data structures are initialized including flags and buffers during the initialization process. The EcuM executes initialization of [CanDrvs](#page-14-5) and CanTrcvs separately by call of their corresponding initialization

The CanIf expects that the CAN Controller remains in *STOPPED* mode like after power-on reset after the initialization process has been completed. In this mode the CanIf and CanDrv are neither able to transmit nor receive [CAN L-PDUs](#page-14-4)

If re-initialization of the entire CAN modules during runtime is required, the [EcuM](#page-14-10) shall invoke the CanSm (see [\[3\]](#page-16-4)) to initiate the required state transitions of the CAN Controller by call of CAN Interface module's API service [CanIf\\_SetControllerMode](#page-78-5) [\(\)](#page-78-5). The CanIf maps the calls from CanSm to calls of the respective [CanDrvs](#page-14-5) (see

[CanIf](#page-14-1)'s transmit request function [CanIf\\_Transmit\(\)](#page-81-4) ([\[SWS\\_CANIF\\_00005\]](#page-81-2)) is a common interface for upper layers to transmit [L-PDUs](#page-14-4) on the CAN network. The upper communication layer modules initiate the transmission only via [CanIf](#page-14-1)'s services without direct access to [CanDrv](#page-14-5). The initiated [Transmit Request](#page-15-0) is successfully completed, if [CanDrv](#page-14-5) could write the [L-PDU](#page-14-4) data into the CAN hardware transmit ob-

Upper layer modules use the API service [CanIf\\_Transmit\(\)](#page-81-4) to initiate a transmit

[CanIf](#page-14-1) performs following actions for [L-PDU](#page-14-4) transmission at call of the service

40 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[receive filter"](#page-60-1)) must be able to deal with both type of [CanIds](#page-14-19).

<span id="page-39-0"></span>**7.8 Initialization**

(see [\[SWS\\_CANIF\\_00001\]](#page-77-4)).

<span id="page-39-1"></span>**7.9 Transmit request**

[CanIf\\_Transmit\(\)](#page-81-4):

request (refer to [subsection](#page-81-0) [8.3.6](#page-81-0) ["CanIf\\_Transmit"](#page-81-0)).

• Identify [CanDrv](#page-14-5) (only if multiple [CanDrvs](#page-14-5) are used)

• Call Can\_Write() or CanXL\_Write() of [CanDrv](#page-14-5)

• Determine [HTH](#page-14-17) for access to the CAN hardware transmit object

• Check, initialization status of [CanIf](#page-14-1)

[subsection](#page-121-0) [8.6.3\)](#page-121-0).

ject.

variants of implementations, no configuration options are available.

services (refer to [\[1\]](#page-16-2) and [\[2,](#page-16-3) Specification of CAN Transceiver Driver]).

The transmission is successfully completed, if the transmit request service [CanIf\\_-](#page-81-4)

<span id="page-40-1"></span>**[SWS\_CANIF\_00382]** dIf an L-PDU is requested to be transmitted via a PDU channel mode, which equals CANIF\_OFFLINE, the CanIf shall report the runtime error code CANIF\_E\_STOPPED to the Det\_ReportRuntimeError() service of the *DET* and

If the call of Can\_Write() returns with CAN\_BUSY, please refer to [section](#page-46-0) [7.12](#page-46-0) ["Trans-](#page-46-0)

The [Transmit Request](#page-15-0) service [CanIf\\_Transmit\(\)](#page-81-4) is based on [L-PDUs](#page-14-4). The

• Reference to a data structure, which contains [L-SDU](#page-14-3) related data: Pointer to the

The reference to the [L-SDU](#page-14-3) data structure is used as a parameter in several [CanIf](#page-14-1)'s API services, e.g. [CanIf\\_Transmit\(\)](#page-81-4) or the callback service [<User\\_RxIndica](#page-125-2)[tion>\(\)](#page-125-2). In case the [L-PDU](#page-14-4) is configured for triggered transmission, the [L-SDU](#page-14-3)

41 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

access to the [L-SDU](#page-14-3) specific data is organized by the following parameters:

[L-SDU](#page-14-3), pointer to the MetaData and [L-SDU](#page-14-3) length.

Note for [\[SWS\\_CANIF\\_00382\]](#page-40-1): See [subsection](#page-57-0) [7.19.2](#page-57-0) ["PDU channel modes"](#page-57-0).

[CanIf\\_Transmit\(\)](#page-81-4) shall return E\_NOT\_OK.c*[\(SRS\\_Can\\_01126\)](#page-25-1)*

[Transmit\(\)](#page-81-4) returns E\_OK.

[mit confirmation"](#page-46-0) for further details.

<span id="page-40-0"></span>**7.10 Transmit data flow**

pointer is a null pointer.

• [Transmit L-PDU](#page-15-5) => [L-SDU](#page-14-3) ID

Upper layers call CanIf\_Transmit()

 

 - 

> CAN Hardware is free?

 

Call of Can\_Write()

[No]

«datastore» Copy data into CAN hardware

[Yes]

Set transmit request in CAN controller

CanIf\_Transmit() returns with E\_OK

**Figure 7.5: Transmit data flow**

[CanIf](#page-14-1) stores information about the available hardware objects configured for transmission purposes. The function [CanIf\\_Transmit\(\)](#page-81-4) maps the CanTxPduId to the

<span id="page-41-1"></span>**[SWS\_CANIF\_00904]** dIf Bus Mirroring is enabled globally (see [CanIfBusMirror](#page-161-1)[ingSupport](#page-161-1)) and has been activated with a call to [CanIf\\_EnableBusMirroring](#page-101-4) [\(\)](#page-101-4) for a [CAN Controller](#page-14-2), the [CanIf](#page-14-1) shall store the content of each frame before it

Note: The frame content should only be provided to the Bus Mirroring module when it was actually sent. Therefore, the content has to be stored so that it can be provided to

This chapter only applies to CAN 2.0 and [CAN FD](#page-14-21). Using transmit buffering for CAN

42 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

corresponding [HTH](#page-14-17) and calls the function Can\_Write() or CanXL\_Write().

is transmitted on that controller with Can\_Write().c*[\(SRS\\_Can\\_01172\)](#page-26-0)*

the Bus Mirroring module from within the [CanIf\\_TxConfirmation\(\)](#page-106-2).

<span id="page-41-0"></span>**7.11 Transmit buffering**

XL within [CanIf](#page-14-1) is not supported.

 

«datastore» Copy data into transmit buffer

[No]

-

Trigger-transmit PDU?

> -

«datastore» Queue transmit request

[Yes]

Note: In case the buffers provided by the hardware are not sufficient, the CAN XL

At the scope of [CanIf](#page-14-1) the transmit process starts with the call of [CanIf\\_Transmit\(\)](#page-81-4) and it ends with invocation of upper layer module's callback service [<User\\_TxCon](#page-123-1)[firmation>\(\)](#page-123-1). During the transmit process [CanIf](#page-14-1), [CanDrv](#page-14-5) and the CAN Mailbox altogether shall store the [L-PDU](#page-14-4) to be transmitted only once at a single location. De-

• The [Transmit L-PDU Buffer](#page-15-7) inside [CanIf](#page-14-1), if transmit buffering is enabled.

For triggered transmission, [CanIf](#page-14-1) only has to store the transmit request for the given [L-PDU](#page-14-4) but not its data. The data is fetched just in time by means of the trigger transmit function when the [HTH](#page-14-17) is free (again). A single [Tx L-PDU](#page-15-5), requested for transmission, shall never be stored twice. This behavior corresponds to the usual way of periodic

If transmit buffering is enabled, [CanIf](#page-14-1) will store a [Tx L-PDU](#page-15-5) in a [CanIf Trans](#page-15-7)[mit L-PDU Buffer](#page-15-7) ([CanIfBufferCfg](#page-217-1)), if it is rejected by [CanDrv](#page-14-5) at [Transmit](#page-15-0)

Basically, the overall buffer in [CanIf](#page-14-1) for buffering [Tx L-PDUs](#page-15-5) consits of one or multiple [CanIfBufferCfg](#page-217-1) (see [CanIfBufferCfg](#page-217-1)). Whereas each [CanIfBufferCfg](#page-217-1) is assigned to one or multiple dedicated [CanIfBufferHthRef](#page-218-0) (see [CanIfBuffer-](#page-218-0)[HthRef](#page-218-0)) and can be configured to buffer one or multiple [Tx L-PDUs](#page-15-5). But as already mentioned above only one instance per [Tx L-PDU](#page-15-5) can be buffered in the overall

The behavior of [CanIf](#page-14-1) during [L-PDU](#page-14-4) transmission differs whether transmit buffering is enabled in the configuration setup for the corresponding [Tx L-PDU](#page-15-5), or not. If transmit buffering is disabled and a transmit request to [CanDrv](#page-14-5) fails ([CAN Controller](#page-14-2) mailbox is in use, *BasicCAN*), the [L-PDU](#page-14-4) is not copied to the [CAN Controller](#page-14-2)'s mailbox and [CanIf\\_Transmit\(\)](#page-81-4) returns the value E\_NOT\_OK. If transmit buffering is enabled and a transmit request to [CanDrv](#page-14-5) fails, depending on the CanIfTxBuffer configuration the [L-PDU](#page-14-4) can be stored in a CanIfTxBuffer. In this case the API [CanIf\\_Transmit\(\)](#page-81-4) returns the value E\_OK although the transmission could not be performed. In this case [CanIf](#page-14-1) takes care of the outstanding transmission of the [L-](#page-14-4) [-PDU](#page-14-4) via [CanIf\\_TxConfirmation\(\)](#page-106-2) callback and the upper layer doesn't have to

The number of available transmit [CanIf Tx L-PDU Buffers](#page-15-7) can be configured completely independent from the number of used [Transmit L-PDUs](#page-15-5) defined in the

43 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Driver might implement software buffers.

pending on the transmit method, these are:

communication on the CAN network.

amount of [CanIfBufferCfg](#page-217-1).

retry the transmit request.

CAN network description file for this ECU.

[Request](#page-15-0).

• The CAN hardware transmit object or

<span id="page-42-0"></span>**7.11.1 General behavior**

As per [\[SWS\\_CANIF\\_00835\]](#page-44-1) a [Tx L-PDU](#page-15-5) refers [HTHs](#page-14-17) via the [CanIfBufferCfg](#page-217-1) configuration container (see [CanIfBufferCfg](#page-217-1)). This is valid if transmit buffering is not needed as well. In this case, the buffer size (see [CanIfBufferSize](#page-217-2)) of the [Can-](#page-217-1)[IfBufferCfg](#page-217-1) has to be set to 0. Then [CanIfBufferCfg](#page-217-1) configuration container is

[CanIfTxPduBufferRef](#page-180-0), [CanIfBufferCfg](#page-217-1), [CanIfBufferHthRef](#page-218-0) and [CanIf-](#page-217-2)

[CanIf](#page-14-1) tries to store a new [Transmit L-PDU](#page-15-5) or its [Transmit Request](#page-15-0) in the [Transmit L-PDU Buffer](#page-15-7) only, if [CanDrv](#page-14-5) return CAN\_BUSY during a call of Can\_-

<span id="page-43-2"></span>**[SWS\_CANIF\_00063]** dThe [CanIf](#page-14-1) shall support buffering of a CAN L-PDU for *BasicCAN* transmission in the [CanIf](#page-14-1), if parameter [CanIfPublicTxBuffering](#page-166-0) (see

**[SWS\_CANIF\_00849]** dFor dynamic [Transmit L-PDUs](#page-15-5), also the CanId has to be

<span id="page-43-3"></span>**[SWS\_CANIF\_00381]** dIf transmit buffering is enabled (see [\[SWS\\_CANIF\\_00063\]](#page-43-2)) and if the call of Can\_Write() for a PDU configured for direct transmission returns with CAN\_BUSY, [CanIf](#page-14-1) shall check if it is possible to buffer the [CanIf Tx L-PDU](#page-15-5), which was requested to be transmitted via Can\_Write() in a CanIfTxBuffer.c

When the call of Can\_Write() returns with CAN\_BUSY, [CanDrv](#page-14-5) has rejected the requested transmission of the [L-PDU](#page-14-4) (see [\[1\]](#page-16-2)) because there is no free hardware object

**[SWS\_CANIF\_00895]** dIf the rejected data length exceeds the configured size, [CanIf](#page-14-1)

• and report runtime error code CANIF\_E\_DATA\_LENGTH\_MISMATCH to the

<span id="page-43-4"></span>**[SWS\_CANIF\_00881]** dIf transmit buffering is enabled (see [\[SWS\\_CANIF\\_00063\]](#page-43-2)) and if the call of Can\_Write() for a PDU configured for triggered transmission returns with CAN\_BUSY, [CanIf](#page-14-1) shall check if it is possible to buffer the [Transmit Request](#page-15-0),

44 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[BufferSize](#page-217-2) describe the possible [CanIfBufferCfg](#page-217-1) configurations.

<span id="page-43-1"></span>**7.11.2.1 Storage of L-PDUs in the transmit L-PDU buffer**

[CanIfPublicTxBuffering](#page-166-0)) is enabled.c*[\(SRS\\_Can\\_01020\)](#page-25-2)*

available at time of the transmit request ([Tx request](#page-15-0)).

• buffer the configured amount of data and discard the rest

Det\_ReportRuntimeError() service of the DET.

only used to refer a [HTH](#page-14-17).

<span id="page-43-0"></span>**7.11.2 Buffer characteristics**

Write() (see [\[SWS\\_CANIF\\_00381\]](#page-43-3)).

stored in the CanIfTxBuffer.c*()*

*[\(SRS\\_Can\\_01126\)](#page-25-1)*

shall:

c*()*

which was requested to be transmitted via Can\_Write() in a CanIfTxBuffer.c

<span id="page-44-1"></span>**[SWS\_CANIF\_00835]** dWhen [CanIf](#page-14-1) checks whether it is possible to buffer a [CanIf Tx L-PDU](#page-15-5) or a [Transmit Request](#page-15-0) (see [\[SWS\\_CANIF\\_00381\]](#page-43-3), [\[SWS\\_CANIF\\_00881\]](#page-43-4)), this shall only be possible, if the [CanIf Tx L-PDU](#page-15-5) is assigned (see [CanIfTxPduBufferRef](#page-180-0)) to a [CanIfBufferCfg](#page-217-1) (see [CanIfBuffer-](#page-217-1)[Cfg](#page-217-1)), which is configured with a buffer size (see [CanIfBufferSize](#page-217-2)) bigger than

The buffer size of any CanIfTxBuffer is only configurable bigger than zero, if transmit buffering is enabled. Additionally the buffer size of a single CanIfTxBuffer is only configurable bigger than zero if the CanIfTxBuffer is not assigned to a FullCAN [HTH](#page-14-17)

**[SWS\_CANIF\_00836]** dIf it is possible to buffer a [CanIf Tx L-PDU](#page-15-5) or a [Transmit](#page-15-0) [Request](#page-15-0), because the buffer size of the assigned CanIfTxBuffer is bigger than zero (see [\[SWS\\_CANIF\\_00835\]](#page-44-1)), [CanIf](#page-14-1) shall buffer a [CanIf Tx L-PDU](#page-15-5) or the [Transmit](#page-15-0) [Request](#page-15-0) in a free buffer element of the assigned CanIfTxBuffer, if the [CanIf Tx](#page-15-5) [L-PDU](#page-15-5) or the [Transmit Request](#page-15-0) is not already buffered in the CanIfTxBuffer.c*()*

<span id="page-44-0"></span>**[SWS\_CANIF\_00068]** dIf it is possible to buffer a [CanIf Tx L-PDU](#page-15-5) or a [Transmit](#page-15-0) [Request](#page-15-0), because the buffer size of the assigned CanIfTxBuffer is bigger than zero (see [\[SWS\\_CANIF\\_00835\]](#page-44-1)), [CanIf](#page-14-1) shall overwrite direct transmitted [CanIf Tx](#page-15-5) [L-PDU](#page-15-5) in the assigned CanIfTxBuffer, if the [CanIf Tx L-PDU](#page-15-5) is already buffered in the CanIfTxBuffer when Can\_Write() returns CAN\_BUSY.c*[\(SRS\\_Can\\_01011\)](#page-25-3)*

Note: There is nothing to do for already stored [Transmit Requests](#page-15-0) (see [\[SWS\\_CANIF\\_00068\]](#page-44-0)) due to the fact the data will be catched by [CanDrv](#page-14-5) directly (using [CanIf\\_TriggerTransmit\(\)](#page-106-4)). Therefore, the latest data will be sent

If the order of various transmit requests of different [L-PDUs](#page-14-4) shall be kept, transmit requests of upper layer modules must be connected to previous transmit confirmation notifications. This means that a subsequent [L-PDU](#page-14-4) is requested for transmission by the upper layer modules only, if the transmit confirmation of the previous one was notified

Note: Additionally the order of transmit requests can differ depending on the number

**[SWS\_CANIF\_00837]** dIf the buffer size is greater zero, all buffer elements are busy and [CanIf\\_Transmit\(\)](#page-81-4) is called with a new [L-PDU](#page-14-4) (no other instance of the same [L-PDU](#page-14-4) is already stored in the buffer), then the new [L-PDU](#page-14-4) or its [Transmit Request](#page-15-0)

45 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

shall not be stored and [CanIf\\_Transmit\(\)](#page-81-4) shall return E\_NOT\_OK.c*()*

*[\(SRS\\_Can\\_01126\)](#page-25-1)*

(see [CanIfBufferSize](#page-217-2)).

zero.c*()*

automatically.

by [CanIf](#page-14-1).

of configured hardware transmit objects.

<span id="page-45-0"></span>**7.11.2.2 Clearance of transmit L-PDU buffers**

mit [L-PDU](#page-14-4) stored in the [Transmit L-PDU Buffer](#page-15-7).

<span id="page-45-1"></span>**7.11.2.3 Initialization of transmit L-PDU buffers**

<span id="page-45-2"></span>**7.11.3 Data integrity of transmit L-PDU buffers**

module are SchM\_Enter\_CanIf() and SchM\_Exit\_CanIf().

data after restart of the [CAN Controller](#page-14-2).

every [Transmit L-PDU Buffer](#page-15-7) assigned to [CanIf](#page-14-1).c*()*

(see [\[SWS\\_CANIF\\_00070\]](#page-45-5)).c*()*

*()*

turns.c*()*

*[01114\)](#page-25-4)*

<span id="page-45-4"></span>**[SWS\_CANIF\_00386]** d[CanIf](#page-14-1) shall evaluate during transmit confirmation (see [\[SWS\\_CANIF\\_00007\]](#page-106-3)), whether pending [CanIf Tx L-PDUs](#page-15-5) or [Transmit](#page-15-0) [Requests](#page-15-0) are stored within the CanIfTxBuffers, which are assigned to the new

**[SWS\_CANIF\_00668]** dIf pending [CanIf Tx L-PDUs](#page-15-5) or [Transmit Requests](#page-15-0) are available in the CanIfTxBuffers as per [\[SWS\\_CANIF\\_00386\]](#page-45-4), then [CanIf](#page-14-1) shall call Can\_Write() for that pending [CanIf Tx L-PDU](#page-15-5) or [Transmit Requests](#page-15-0) (of the one assigned to the new [Hardware Transmit Object](#page-15-2)) with the highest priority

<span id="page-45-5"></span>**[SWS\_CANIF\_00070]** d[CanIf](#page-14-1) shall transmit [L-PDUs](#page-14-4) or [Transmit Requests](#page-15-0) stored in the [Transmit L-PDU Buffers](#page-15-7) in priority order (see [\[12,](#page-16-13) ISO 11898-1:2015]) per each [HTH](#page-14-17). [CanIf](#page-14-1) shall not differentiate between [L-PDUs](#page-14-4) and [Transmit Requests](#page-15-0).c

<span id="page-45-6"></span>**[SWS\_CANIF\_00183]** dWhen [CanIf](#page-14-1) calls the function Can\_Write() for prioritized [L-PDUs](#page-14-4) and [Transmit Requests](#page-15-0) stored in CanIfTxBuffer and the return value of Can\_Write() is E\_OK, then [CanIf](#page-14-1) shall remove this [L-PDU](#page-14-4) or [Transmit Request](#page-15-0) from the [Transmit L-PDU Buffer](#page-15-7) immediately, before the transmit confirmation re-

The behavior specified in [\[SWS\\_CANIF\\_00183\]](#page-45-6) simplifies the choice of the new trans-

<span id="page-45-7"></span>**[SWS\_CANIF\_00387]** dWhen function [CanIf\\_Init\(\)](#page-77-3) is called, [CanIf](#page-14-1) shall initialize

The requirement [\[SWS\\_CANIF\\_00387\]](#page-45-7) is necessary to prevent transmission of old

<span id="page-45-3"></span>**[SWS\_CANIF\_00033]** d[CanIf](#page-14-1) shall protect against concurrent access to [Trans](#page-15-7)[mit L-PDU Buffers](#page-15-7) for transmit [L-PDUs](#page-14-4) and [Transmit Requests](#page-15-0).c*[\(SRS\\_Can\\_-](#page-25-4)*

This may be realized by using exclusive areas defined within the *BSW Scheduler*. These exclusive areas can e.g. configured, that all interrupts will be disabled while the exclusive area is entered. The corresponding services from the *BSW Scheduler*

46 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

free [Hardware Transmit Object](#page-15-2) (see [\[SWS\\_CANIF\\_00466\]](#page-31-1)).c*()*

Rationale: for [\[SWS\\_CANIF\\_00033\]](#page-45-3): pre-emptive accesses to the [Transmit L-PDU](#page-15-7) [Buffer](#page-15-7) cannot always be avoided. Such [Transmit L-PDU Buffer](#page-15-7) access like

If a previous transmit request is completed successfully, [CanDrv](#page-14-5) notifies it to [CanIf](#page-14-1)

<span id="page-46-2"></span>**[SWS\_CANIF\_00905]** dIf Bus Mirroring is enabled globally (see [CanIfBusMirror](#page-161-1)[ingSupport](#page-161-1)) and has been activated with a call to [CanIf\\_EnableBusMirroring](#page-101-4) [\(\)](#page-101-4) for a [CAN Controller](#page-14-2), the [CanIf](#page-14-1) shall call Mirror\_ReportCanFrame() for each frame transmission on that controller that is confirmed with [CanIf\\_TxConfir](#page-106-2)[mation\(\)](#page-106-2), providing the stored content and the actual CAN ID.c*[\(SRS\\_Can\\_01172\)](#page-26-0)*

<span id="page-46-3"></span>**[SWS\_CANIF\_00383]** dWhen callback notification [CanIf\\_TxConfirma](#page-106-2)[tion\(\)](#page-106-2) is called, [CanIf](#page-14-1) shall identify the upper layer communication layer (see [\[SWS\\_CANIF\\_00414\]](#page-107-1)), which is linked to the successfully transmitted [L-](#page-14-4) [-PDU](#page-14-4), and shall notify it about the performed transmission by call of [CanIf](#page-14-1)'s transmit

The callback service [<User\\_TxConfirmation>\(\)](#page-123-1) is implemented by the notified

An upper communication layer module can be designed or configured in a way, that transmit confirmations can be processed with single or multiple callback services for different [L-PDUs](#page-14-4) or groups of [L-PDUs](#page-14-4). All that services are called by [CanIf](#page-14-1) at transmit confirmation of the corresponding L-PDU transmission request. The Transmit L-PDU enables to dispatch different confirmation services associated to the target upper layer

One transmit L-PDU can only be assigned to one single transmit confirmation callback

<span id="page-46-4"></span>**[SWS\_CANIF\_00740]** dIf [CanIfPublicTxConfirmPollingSupport](#page-166-1) is enabled, [CanIf](#page-14-1) shall buffer the information about a received TxConfirmation per [CAN Con](#page-14-2)[troller](#page-14-2), if the controller mode of that controller is in state CAN\_CS\_STARTED.c*()*

According to the AUTOSAR Basic Software Architecture the received data will be evaluated and processed in the upper layer communication stacks (i.e. AUTOSAR COM, [CanNm](#page-14-7), [CanTp](#page-14-8), [DCM](#page-14-22)). This means, upper layer modules may neither work with (i.e. change) buffers of [CanDrv](#page-14-5) (Rx) nor do they have access to buffers of [CanIf](#page-14-1) (Tx).

47 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

storing a new [L-PDU](#page-14-4) or removing transmitted [L-PDU](#page-14-4) may occur preemptively.

by the call of [CanIf\\_TxConfirmation\(\)](#page-106-2) ([\[SWS\\_CANIF\\_00007\]](#page-106-3)).

confirmation service [<User\\_TxConfirmation>\(E\\_OK\)](#page-123-1).c*()*

module. This assignment is made statically during configuration.

service. Please refer to [subsubsection](#page-123-0) [8.6.3.2](#page-123-0) ["<User\\_TxConfirmation>"](#page-123-0).

Note for [\[SWS\\_CANIF\\_00383\]](#page-46-3): See [section](#page-46-0) [7.12](#page-46-0) ["Transmit confirmation"](#page-46-0).

<span id="page-46-0"></span>**7.12 Transmit confirmation**

upper layer module.

<span id="page-46-1"></span>**7.13 Receive data flow**

[CanIf](#page-14-1) provides internal buffering in the receive path only if [CanIfPublicReadRxP](#page-165-0)[duDataApi](#page-165-0) is set to TRUE (refer to [section](#page-50-0) [7.15\)](#page-50-0). Tx buffering is addressed in [section](#page-41-0)

In case of a new reception of an [L-PDU](#page-14-4) [CanDrv](#page-14-5) calls [CanIf\\_RxIndication\(\)](#page-108-1) (refer to [\[SWS\\_CANIF\\_00006\]](#page-108-5)) of [CanIf](#page-14-1). The access to the [L-PDU](#page-14-4) specific data is orga-

The [Received L-PDU](#page-15-1) is hardware dependent (nibble and byte ordering, access type) and allocated to the lowest layer in the communication system - to [CanDrv](#page-14-5). [HRH](#page-14-18) serves as a link between [CanDrv](#page-14-5) and the upper layer module using the [L-PDU](#page-14-4). The [HRH](#page-14-18) identifies one CAN hardware receive object, where a new [CAN L-PDU](#page-14-4) was received.

After the indication of a received [L-PDU](#page-14-4) by [CanDrv](#page-14-5) ([CanIf\\_RxIndication\(\)](#page-108-1) is called) the [CanIf](#page-14-1) shall proceed as described in [7.14](#page-48-0) [Receive indication.](#page-48-0) [CanIf](#page-14-1) is not able to recognize, whether [CanDrv](#page-14-5) uses temporary buffering or a direct hardware access. It expects normalized [L-PDU](#page-14-4) data in calls of the [CanIf\\_RxIndication\(\)](#page-108-1).

The CAN hardware receive object is locked until the end of the copy process to the temporary or upper layer module buffer. The hardware object will be immediately released

[CanDrv](#page-14-5), [CanIf](#page-14-1) and the upper layer module, which belongs to the received [L-PDU](#page-14-4), access the same temporary intermediate buffer, which can be located either in the CAN hardware receive object of the [CAN Controller](#page-14-2) or as temporary buffer in [CanDrv](#page-14-5).

48 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

after [CanIf\\_RxIndication\(\)](#page-108-1) of [CanIf](#page-14-1) returns to avoid loss of data.

[7.11](#page-41-0) and dynamic [L-PDUs](#page-14-4) are concerned in [section](#page-32-0) [7.4.](#page-32-0)

nized by these parameters:

• Received Data Length

• Hardware Receive Handle ([HRH](#page-14-18))

• Received CAN Identifier (CanId)

• Reference to [Received L-PDU](#page-15-1)

«datastore» Temporary buffer in CAN Driver

Software filtering

[L-PDU not passed]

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

A call of [CanIf\\_RxIndication\(\)](#page-108-1) (see [\[SWS\\_CANIF\\_00006\]](#page-108-5)) references in its parameters a newly received CAN L-PDU. If the function [CanIf\\_RxIndication\(\)](#page-108-1) is

49 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<User\_RxIndication>() returns CanIf\_RxIndication() returns

[L-PDU passed]

Data Length Check failed ? [No]

[Yes]

-

-

-

 

 

 

<span id="page-48-0"></span>**7.14 Receive indication**

Call Det\_ReportRuntimeError() with error code CANIF\_E\_INVALID\_DATA\_LENGTH

[Yes]

Data normalization necessary?

[No]

called, the CanIf evaluates the CAN L-PDU for acceptance and prepares the [L-SDU](#page-14-3) for later access by the upper communication layers. The CanIf notifies upper layer modules about this asynchronous event using [<User\\_RxIndication>\(\)](#page-125-2) (see [sub](#page-125-0)[subsection](#page-125-0) [8.6.3.3](#page-125-0) ["<User\\_RxIndication>"](#page-125-0), [\[SWS\\_CANIF\\_00012\]](#page-125-1)), if configured and if this CAN L-PDU is successfully detected and accepted for further processing. The

<span id="page-49-1"></span>**[SWS\_CANIF\_00906]** dIf Bus Mirroring is enabled globally (see [CanIfBusMirror](#page-161-1)[ingSupport](#page-161-1)) and has been activated with a call to [CanIf\\_EnableBusMirroring](#page-101-4) [\(\)](#page-101-4) for a [CAN Controller](#page-14-2), the [CanIf](#page-14-1) shall call Mirror\_ReportCanFrame() for each frame reception on that controller that is indicated with [CanIf\\_RxIndication](#page-108-1)

<span id="page-49-2"></span>**[SWS\_CANIF\_00389]** dIf the function [CanIf\\_RxIndication\(\)](#page-108-1) is called, the [CanIf](#page-14-1) shall process the Software Filtering on the received L-PDU, if configured (see multiplicity of [CanIfHrhRangeCfg](#page-214-1) equals 0..∗). If Software Filtering rejects the received L-PDU, the CanIf shall end the receive indication for that call of [CanIf\\_RxIndica-](#page-108-1)

<span id="page-49-3"></span>**[SWS\_CANIF\_00390]** dIf [CanIf](#page-14-1) accepts an L-PDU received via [CanIf\\_RxIndica](#page-108-1)[tion\(\)](#page-108-1) during Software Filtering (see [\[SWS\\_CANIF\\_00389\]](#page-49-2)), [CanIf](#page-14-1) shall process the Data Length check afterwards, if configured (see [CanIfPrivateDataLength-](#page-159-2)

**[SWS\_CANIF\_00297]** dIf [CanIf](#page-14-1) has accepted a [L-PDU](#page-14-4) received via [CanIf\\_-](#page-108-1) [RxIndication\(\)](#page-108-1) during Data Length Check (see [\[SWS\\_CANIF\\_00390\]](#page-49-3)), [CanIf](#page-14-1) shall copy the number of bytes according to the configured Data Length (see [ECUC\\_CanIf\\_00599\)](#page-186-0) to the static receive buffer, if configured for that L-PDU

**[SWS\_CANIF\_00851]** dIf MetaData item CAN\_ID\_32 is configured for a received [L-](#page-14-3) [-SDU](#page-14-3), [CanIf](#page-14-1) shall copy the PDU payload to the static receive buffer and the CAN ID

<span id="page-49-4"></span>**[SWS\_CANIF\_00056]** dIf [CanIf](#page-14-1) accepts a [L-PDU](#page-14-4) received via [CanIf\\_-](#page-108-1) [RxIndication\(\)](#page-108-1) during Data Length Check (see [\[SWS\\_CANIF\\_00390\]](#page-49-3), [\[SWS\\_CANIF\\_00026\]](#page-63-2)), [CanIf](#page-14-1) shall identify if a target upper layer module was configured (see configuration descrption of [\[SWS\\_CANIF\\_00012\]](#page-125-1), [CanIfRxPdu-](#page-188-0)[UserRxIndicationUL](#page-188-0), [CanIfRxPduUserRxIndicationName](#page-188-1)) to be called with

<span id="page-49-0"></span>**[SWS\_CANIF\_00135]** dIf a target upper layer module was configured to be called with its providing receive indication service (see [\[SWS\\_CANIF\\_00056\]](#page-49-4)), the CanIf shall call this configured receive indication callback service (see [CanIfRxPduUserRxIndi](#page-188-1)[cationName](#page-188-1)) and shall provide the parameters required for upper layer notification

50 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

detailed requirements for this behavior follow here.

Note for [\[SWS\\_CANIF\\_00389\]](#page-49-2): See [7.20.](#page-60-1)

[Check](#page-159-2) and [CanIfRxPduDataLengthCheck](#page-186-1)).c*()*

(see [\[SWS\\_CANIF\\_00198\]](#page-50-1), [ECUC\\_CanIf\\_00600\)](#page-187-1).c*()*

to the MetaDataItem of type CAN\_ID\_32.c*()*

For further details, please refer to [section](#page-63-1) [7.21](#page-63-1) ["Data Length Check"](#page-63-1).

its providing receive indication service for the received [L-SDU](#page-14-3).c*()*

[\(\)](#page-108-1).c*[\(SRS\\_Can\\_01172\)](#page-26-0)*

[tion\(\)](#page-108-1).c*()*

callback functions (see [\[SWS\\_CANIF\\_00012\]](#page-125-1)) based on the parameters of [CanIf\\_-](#page-108-1)

Note: A single receive L-PDU can only be assigned to a single receive indication call-

Overview: CanIf performs the following steps at a call of [CanIf\\_RxIndication\(\)](#page-108-1):

The read received data API [CanIf\\_ReadRxPduData\(\)](#page-84-5) (see [\[SWS\\_CANIF\\_00194\]](#page-84-2)) is a common interface for upper layer modules to read [CAN L-SDUs](#page-14-3) recently received from the CAN network. The upper layer modules initiate the receive request only via [CanIf](#page-14-1) services without direct access to [CanDrv](#page-14-5). The initiated receive request is successfully completed, if [CanIf](#page-14-1) wrote the received [L-SDU](#page-14-3) into the upper layer module

The function [CanIf\\_ReadRxPduData\(\)](#page-84-5) makes reading out data without dependence of reception event (RxIndication) possible. When it is enabled at configuration time (see [CanIfPublicReadRxPduDataApi](#page-165-0)), not necessarily a receive indication service for the same [L-SDU](#page-14-3) has to be configured (see [CanIfRxPduUserRxIndicationUL](#page-188-0)).

By this way the type of mechanism to receive [L-SDUs](#page-14-3) (in the upper layer modules of [CanIf](#page-14-1)) can be chosen at configuration time by the parameter [CanIfRxPduUser-](#page-188-0)[RxIndicationUL](#page-188-0) and parameter [CanIfRxPduReadData](#page-187-1) according to the needs of the upper layer module, to which the corresponding receive [L-SDU](#page-14-3) belongs to. For

<span id="page-50-1"></span>**[SWS\_CANIF\_00198]** dIf the configuration parameter [CanIfPublicReadRxPdu-](#page-165-0)[DataApi](#page-165-0) is set to TRUE, [CanIf](#page-14-1) shall store each received [L-SDU](#page-14-3), at which [CanI](#page-187-1)[fRxPduReadData](#page-187-1) is enabled, into a receive [L-SDU](#page-14-3) buffer. This means that if the configuration parameter [CanIfRxPduReadData](#page-187-1) is set to TRUE, [CanIf](#page-14-1) has to allocate a

**[SWS\_CANIF\_00199]** dAfter call of [CanIf\\_RxIndication\(\)](#page-108-1) and passing of software filtering and Data Length Check, [CanIf](#page-14-1) shall store the received [L-SDU](#page-14-3) in this receive [L-SDU](#page-14-3) buffer. During the call of [CanIf\\_ReadRxPduData\(\)](#page-84-5) the assigned receive [L-SDU](#page-14-3) buffer containing a recently received [L-SDU](#page-14-3), [CanIf](#page-14-1) shall avoid preemptive receive [L-SDU](#page-14-3) buffer access events (refer to [\[SWS\\_CANIF\\_00064\]](#page-51-2)) to that

51 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

back service (refer to multiplicity of [CanIfRxPduUserRxIndicationName](#page-188-1)).

• call upper layer receive indication callback service, if configured.

[RxIndication\(\)](#page-108-1).c*[\(SRS\\_BSW\\_00325\)](#page-24-1)*

• Data Length Check, if configured

<span id="page-50-0"></span>**7.15 Read received data**

I-PDU buffer.

• buffer received [L-SDU](#page-14-3) if configured

• Software Filtering (only BasicCAN), if configured

If needed, the receive indication can be enabled, too.

details please refer to [section](#page-149-0) [9.9](#page-149-0) ["Read received data"](#page-149-0).

receive [L-SDU](#page-14-3) buffer for this receive [L-SDU](#page-14-3).c*()*

receive [L-SDU](#page-14-3) buffer.c*()*

<span id="page-51-0"></span>**7.16 Read Tx/Rx notification status**

[fRxPduReadNotifyStatus](#page-187-2).

transmit [L-SDU](#page-14-3).c*()*

receive [L-SDU](#page-14-3).c*()*

last call of this service.

<span id="page-51-1"></span>**7.17 Data integrity**

network.

[L-PDU](#page-14-4)/[L-SDU](#page-14-3) buffer.

In addition to the notification callback functions [CanIf](#page-14-1) provides the API service [CanIf\\_ReadTxNotifStatus\(\)](#page-85-4) (see [\[SWS\\_CANIF\\_00202\]](#page-85-3)) to read the transmit confirmation status of any transmit [L-SDU](#page-14-3) and the API service [CanIf\\_ReadRxNo](#page-86-3)[tifStatus\(\)](#page-86-3) is provided to read the receive indication status of any receive [L-SDU](#page-14-3).

[CanIf](#page-14-1)'s API services [CanIf\\_ReadTxNotifStatus\(\)](#page-85-4) (see [\[SWS\\_CANIF\\_00202\]](#page-85-3)) and [CanIf\\_ReadRxNotifStatus\(\)](#page-86-3) (see [\[SWS\\_CANIF\\_00230\]](#page-86-2)) can be enabled/disabled globally or per [L-SDU](#page-14-3) at pre-compile time configuration using the configuration parameters [CanIfPublicReadTxPduNotifyStatusApi](#page-165-1), [CanIfPubli](#page-165-2)[cReadRxPduNotifyStatusApi](#page-165-2), [CanIfTxPduReadNotifyStatus](#page-177-0), and [CanI-](#page-187-2)

**[SWS\_CANIF\_00472]** dIf configuration parameter [CanIfPublicReadTxPduNoti](#page-165-1)[fyStatusApi](#page-165-1) is set to TRUE, [CanIf](#page-14-1) shall store the current notification status for each

**[SWS\_CANIF\_00473]** dIf configuration parameter [CanIfPublicReadRxPduNoti](#page-165-2)[fyStatusApi](#page-165-2) is set to TRUE, [CanIf](#page-14-1) shall store the current notification status for each

Rationale for [\[SWS\\_CANIF\\_00391\]](#page-107-2) and [\[SWS\\_CANIF\\_00393\]](#page-85-5) respectively [\[SWS\\_CANIF\\_00392\]](#page-108-6) and [\[SWS\\_CANIF\\_00394\]](#page-86-4): This 'read-and-consume' behavior ensures, that at least one successful transmit or receive event occurred after

<span id="page-51-2"></span>**[SWS\_CANIF\_00064] Shared code shall be reentrant** d[CanIf](#page-14-1) shall protect preemptive events, which access shared resources, that could be changed during [CanIf](#page-14-1)'s

Rationale: An attempt to update the data in the upper layer module buffers as well as in [CanIf](#page-14-1)'s internal buffers has to be done with respect to possible changes done in the context of an interrupt service routine or other preemptive events. Preemptive events probably occur either from preemptive tasks, multiple CAN interrupts, if multiple physical channels i.e. for gateways are used, or in case of other peripherals or network systems interrupts, which have the needs to transmit and receive [L-PDUs](#page-14-4) on the

Handling of shared transmit and receive [L-PDU](#page-14-4)/[L-SDU](#page-14-3) buffers are critical issues for the implementation of [CanIf](#page-14-1). Therefore [CanIf](#page-14-1) shall ensure data integrity and thus use appropriate mechanisms for access to shared resources like transmission/reception [L-PDU](#page-14-4)/[L-SDU](#page-14-3) buffers. Preemptive events, i.e. transmission and reception event from other [CAN Controllers](#page-14-2) could compromise data integrity by writing into the same

52 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

event handling, against each other.c*[\(SRS\\_BSW\\_00312\)](#page-24-2)*

[CanIf](#page-14-1) can e.g. use [CanDrv](#page-14-5) services to enable (Can\_EnableControllerInterrupts()) and disable (Can\_Disable-ControllerInterrupts()) CAN interrupts and its notifications at entry and exit of the critical sections separately for each [CAN](#page-14-2) [Controller](#page-14-2). If there are common resources for multiple [CAN Controllers](#page-14-2), the entire CAN Interrupts must be locked. These sections must not take a long time in order to prevent serious performance degradation. Thus copying of data, change of static variables, counters and semaphores should be carried out inside these critical sections. It is up to the implementation to use appropriate mechanisms to guarantee

The transmit request API [CanIf\\_Transmit\(\)](#page-81-4) must be able to operate re-entrant to allow multiple transmit request calls caused by different preemptive events of different [L-PDUs](#page-14-4)/[L-SDUs](#page-14-3). [CanDrv](#page-14-5)'s transmit request API Can\_Write() or CanXL\_Write()

[CanIf](#page-14-1) provides services for controlling the communication mode of all supported [CAN Controllers](#page-14-2) represented by the underlying [CanDrv](#page-14-5). This means that all [CAN](#page-14-2) [Controllers](#page-14-2) are controlled by the corresponding provided API services to request

The [CAN Controller](#page-14-2) status may be changed at request of the upper layer by the calling of [CanIf\\_SetControllerMode\(\)](#page-78-5) service. The request is passed by [CanIf](#page-14-1)

The consistent management of all [CAN Controllers](#page-14-2) connected at one CAN network is the task of [CanSm](#page-14-9). By this way [CanSm](#page-14-9) is responsible to set all [CAN Controllers](#page-14-2)

[CanIf](#page-14-1) accepts every state transition request by calling the function [CanIf\\_SetCon](#page-78-5)[trollerMode\(\)](#page-78-5) or [CanIf\\_ControllerBusOff\(\)](#page-110-7). [CanIf](#page-14-1) does not decide if a requested mode transition of the [CAN Controller](#page-14-2) is valid or not. [CanIf](#page-14-1) only interacts with [CanDrv](#page-14-5) by fetching the current mode and execution of requested mode transi-

This network related state machine is implemented in [CanSm](#page-14-9). Refer to [\[3\]](#page-16-4). [CanIf](#page-14-1) only

Hint: As optimisation to avoid frequent requests to [CanDrv](#page-14-5) for internal use the last state indicated by [CanIf\\_ControllerModeIndication\(\)](#page-115-1) and Can\_GetCon-

Hint: It has to be regarded that not only [CanSm](#page-14-9) is able to request CAN Controller Mode

53 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

data integrity, interrupt ability and reentrancy.

operates re-entrant as well.

<span id="page-52-0"></span>**7.18 CAN Controller Mode**

and read the current controller mode.

via the [CanDrv](#page-14-5) API to the addressed [CAN Controller](#page-14-2).

of one CAN network sequentially to sleep mode or to wake them up.

stores the requested mode and executes the requested transition.

trollerMode() could be stored per controller.

<span id="page-52-1"></span>**7.18.1 General Functionality**

tions.

changes.

<span id="page-53-0"></span>**7.18.2 CAN Controller Operation Modes**

*[Can\\_01162,](#page-26-3) [SRS\\_Can\\_02003\)](#page-26-4)*

[CAN Controller](#page-14-2) corresponding.c*()*

a TxConfirmation (see [\[SWS\\_CANIF\\_00740\]](#page-46-4)).c*()*

a *CDD* (see [\[SWS\\_CANIF\\_00691\]](#page-135-1), [\[SWS\\_CANIF\\_00692\]](#page-135-2)).c*()*

[Drvs](#page-14-5).

*()*

[eIndication>"](#page-134-0).

[eIndication>"](#page-134-0).

[eIndication>"](#page-134-0).

According to the requested operation mode by [CanSm](#page-14-9), [CanIf](#page-14-1) forwards request [Can-](#page-14-5)

<span id="page-53-1"></span>**[SWS\_CANIF\_00677]** dIf a controller mode referenced by ControllerId is in state CAN\_CS\_STOPPED and if the PduIdType parameter in a call of [CanIf\\_Transmit\(\)](#page-81-4) is assigned to that [CAN Controller](#page-14-2), then the call of [CanIf\\_Transmit\(\)](#page-81-4) does not result in a call of Can\_Write() or CanXL\_Write() and returns E\_NOT\_OK.c*[\(SRS\\_-](#page-26-3)*

**[SWS\_CANIF\_00485]** dIf a controller mode referenced by ControllerId enters state CAN\_CS\_STOPPED, then [CanIf](#page-14-1) shall clear the CanIf transmit buffers assigned to the

**[SWS\_CANIF\_00739]** dIf a controller mode referenced by ControllerId enters state CAN\_CS\_STOPPED, then [CanIf](#page-14-1) shall inform corresponding upper layer modules about failed transmission by calling [<User\\_TxConfirmation>\(id, E\\_NOT\\_OK\)](#page-123-1) for every outstanding TxConfirmation assigned to that CAN Controller. If [CanIfPublicTx-](#page-166-1)[ConfirmPollingSupport](#page-166-1) is enabled, [CanIf](#page-14-1) shall also clear the information about

Note: This ensures, that for each PDU, which shall be transmitted via [CanIf\\_Trans-](#page-81-4)

<span id="page-53-2"></span>**[SWS\_CANIF\_00724]** dWhen callback [CanIf\\_ControllerBusOff\(Control](#page-110-7)[lerId\)](#page-110-7) is called, the [CanIf](#page-14-1) shall call CanSM\_ControllerBusOff(ControllerId) of the [CanSm](#page-14-9) or a *CDD* (see [\[SWS\\_CANIF\\_00559\]](#page-129-1), [\[SWS\\_CANIF\\_00560\]](#page-129-2)).c

Note for [\[SWS\\_CANIF\\_00724\]](#page-53-2): See [subsubsection](#page-134-0) [8.6.3.10](#page-134-0) ["<User\\_ControllerMod-](#page-134-0)

<span id="page-53-3"></span>**[SWS\_CANIF\_00711]** dWhen callback [CanIf\\_ControllerModeIndication](#page-115-1) [\(ControllerId, ControllerMode\)](#page-115-1) is called, [CanIf](#page-14-1) shall call CanSm\_ControllerModeIndication(ControllerId, ControllerMode) of the [CanSm](#page-14-9) or

Note for [\[SWS\\_CANIF\\_00711\]](#page-53-3): See [subsubsection](#page-134-0) [8.6.3.10](#page-134-0) ["<User\\_ControllerMod-](#page-134-0)

<span id="page-53-4"></span>**[SWS\_CANIF\_00712]** dWhen callback [CanIf\\_TrcvModeIndication](#page-116-1) [\(Transceiver, TransceiverMode\)](#page-116-1) is called, [CanIf](#page-14-1) shall call CanSM\_- TransceiverModeIndication(TransceiverId, TransceiverMode) of the

Note for [\[SWS\\_CANIF\\_00712\]](#page-53-4): See [subsubsection](#page-134-0) [8.6.3.10](#page-134-0) ["<User\\_ControllerMod-](#page-134-0)

54 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[CanSm](#page-14-9) or a *CDD* (see [\[SWS\\_CANIF\\_00697\]](#page-136-0), [\[SWS\\_CANIF\\_00698\]](#page-136-1)).c*()*

[mit\(\)](#page-81-4), either a positive or negative [<User\\_TxConfirmation>\(\)](#page-123-1) is called.

<span id="page-54-0"></span>**7.18.3 Controller Mode Transitions**

[Mode\(\)](#page-78-5). This is implementation specific.

treated similar.

[ControllerMode\(\)](#page-79-4).

Sequences" of document [\[13\]](#page-16-14).

<span id="page-54-1"></span>**7.18.4 Wake-up**

can be enabled.

The API for state change requests to the [CAN Controller](#page-14-2) behaves in an asyn-

The real transition to the requested mode occurs asynchronously based on setting of transition requests in the CAN controller hardware, e.g. request for sleep transition CAN\_CS\_SLEEP. After successful change to e.g. CAN\_CS\_SLEEP mode [CanDrv](#page-14-5) calls function [CanIf\\_ControllerModeIndication\(\)](#page-115-1) and [CanIf](#page-14-1) in turn calls function [<User\\_ControllerModeIndication>\(\)](#page-134-1). If CAN transitions very fast, [CanIf\\_-](#page-115-1) [ControllerModeIndication\(\)](#page-115-1) can be called during [CanIf\\_SetController-](#page-78-5)

Unsuccessful or no mode transitions of the [CAN Controllers](#page-14-2) have to be tracked by upper layer modules. Mode transitions CAN\_CS\_STARTED and CAN\_CS\_STOPPED are

Upper layer modules of [CanIf](#page-14-1) can poll the current Controller Mode by [CanIf\\_Get-](#page-79-4)

Not all types of [CAN Controllers](#page-14-2) support *Sleep* and *Wake-Up Mode*. These modes are then encapsulated by [CanDrv](#page-14-5) by providing hardware independent oper-

Note: It is possible that during transition from CAN\_CS\_STOPPED to CAN\_CS\_SLEEP [CAN Controller](#page-14-2) may indicate a wake-up interrupt to the ECU Integration Code.

[CanIf](#page-14-1) distinguishes between internal initiated CAN controller wake-up request (internal request) and network wake-up request (external request). The internal request is initiated by call of [CanIf](#page-14-1)'s function [CanIf\\_SetControllerMode\(ControllerId,](#page-78-5) [CAN\\_CS\\_STARTED\)](#page-78-5) and it is an internal asynchronous request. The external request is a CAN controller event, which is notified by [CanDrv](#page-14-5) or [CanTrcv](#page-14-14) to the ECU Integration Code. For details see respective UML diagram in the chapter "CAN Wakeup

The ECU supports wake-up over CAN network, regardless of the used wake-up method (directly about [CAN Controller](#page-14-2) or [CAN Transceiver](#page-14-14)), only if the [CAN](#page-14-2) [Controller](#page-14-2) and [CAN Transceiver](#page-14-14) are set to some kind of "listen for wake-up" mode. This is usually a *Sleep Mode*, where the usual communication is disabled. Only this mode ensures that the [CAN Controller](#page-14-2) is stopped. Thus, the wake-up interrupt

55 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

ation modes via its interface, which has to be managed by [CanIf](#page-14-1).

chronous manner with asynchronous notification via callback services.

<span id="page-55-0"></span>**7.18.4.1 Wake-up detection**

(see CAN Wakeup Sequences of [\[13\]](#page-16-14)).

*BusOff recovery* or *wake-up procedure*.

caused the bus wake-up.c*()*

<span id="page-55-1"></span>**7.18.4.2 Wake-up Validation**

shall return E\_OK.c*()*

E\_NOT\_OK.c*()*

If *wake-up support* is enabled (see [ECUC\\_CanIf\\_00843\)](#page-169-0) [CanIf](#page-14-1) is notified by the Integration Code about a detected CAN wake-up by the service [CanIf\\_CheckWakeup\(\)](#page-95-3)

In case of a CAN bus "*wake-up*" event the function [CanIf\\_CheckWakeup\(Wakeup-](#page-95-3)[Source\)](#page-95-3) may be called during execution of EcuM\_CheckWakeup(WakeupSource) (see wake-up sequence diagrams of [EcuM](#page-14-10)). [CanIf](#page-14-1) in turn checks by configured input reference to EcuMWakeupSource in [CanDrvs](#page-14-5), which [CanDrvs](#page-14-5) have to be checked.

The Communication Service, which is called, belongs to the service defined during configuration (see [CanIfDispatchCfg](#page-194-1)). In this way [EcuM](#page-14-10) as well as [CanSm](#page-14-9) are able to change CAN Controller States and to control the system behavior concerning the

**[SWS\_CANIF\_00395]** dWhen [CanIf\\_CheckWakeup\(EcuM\\_WakeupSourceType](#page-95-3) [WakeupSource\)](#page-95-3) is invoked, [CanIf](#page-14-1) shall query [CanDrvs](#page-14-5) / [CanTrcvs](#page-14-14) via CanTrcv\_- CheckWakeup() or Can\_CheckWakeup(), which exact CAN hardware device

Note: It is implementation specific, which controllers and transceivers are queried.

**[SWS\_CANIF\_00720]** dIf at least one function call of Can\_CheckWakeup() or CanTrcv\_CheckWakeup() returns E\_OK to [CanIf](#page-14-1), then [CanIf\\_CheckWakeup\(\)](#page-95-3)

**[SWS\_CANIF\_00678]** dIf all calls of Can\_CheckWakeup() or CanTrcv\_Check-Wakeup() return E\_NOT\_OK to [CanIf](#page-14-1), then [CanIf\\_CheckWakeup\(\)](#page-95-3) shall return

Note: When a [CAN Controller](#page-14-2) / [CAN Transceiver](#page-14-14) detects a bus wake-up event, then this will be notified to the *ECU State Manager* directly. If such a *wake-up event* needs to be validated, the [EcuM](#page-14-10) (or a *CDD*) switches on the corresponding [CAN Con](#page-14-2)[troller](#page-14-2) ([CanIf\\_SetControllerMode\(\)](#page-78-5)) and [CAN Transceiver](#page-14-14) ([CanIf\\_Set-](#page-90-1)

Attention: [CanIf](#page-14-1) notifies the upper layer modules about received messages after the *PDU Channel Mode* has been set to CANIF\_ONLINE or CANIF\_TX\_OFFLINE. Thus, it is necessary that the *PDU Channel Mode* is not set to CANIF\_ONLINE or CANIF\_-

Note: As per [SWS\_CAN\_00411] and *CAN Controller State Diagram* (see [\[1\]](#page-16-2)) a direct

56 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

transition from mode CAN\_CS\_SLEEP to CAN\_CS\_STARTED is not allowed.

[CanIf](#page-14-1) gets this information via reference [CanIfCtrlCanCtrlRef](#page-205-0).

[CanIf](#page-14-1) just has to find out the exact CAN hardware device.

[TrcvMode\(\)](#page-90-1)) (For more details see chapter 9 of [\[13\]](#page-16-14)).

TX\_OFFLINE if wake-up validation is required.

<span id="page-56-3"></span>**[SWS\_CANIF\_00286]** dIf [CanIfPublicWakeupCheckValidSupport](#page-167-0) equals TRUE, [CanIf](#page-14-1) enables the detection for CAN wake-up validation. Therefore, [CanIf](#page-14-1) stores the event of the first valid call of [CanIf\\_RxIndication\(\)](#page-108-1) of a [CAN Controller](#page-14-2) which has been set to CAN\_CS\_STARTED. The first call of [CanIf\\_RxIndication\(\)](#page-108-1) is valid:

• only for received NM messages if [CanIfPublicWakeupCheckValidByNM](#page-167-1) is

• for all received messages corresponding to a configured Rx PDU if [CanIfPub-](#page-167-1)

<span id="page-56-2"></span>**[SWS\_CANIF\_00179]** d<User\_ValidateWakeupEvent>(sources) shall be called during [CanIf\\_CheckValidation\(WakeupSource\)](#page-96-3), whereas sources is set to WakeupSource, if the event of the first called [CanIf\\_RxIndication\(\)](#page-108-1) is

Note: The parameter of the function <User\_ValidateWakeupEvent>() is of type:

**[SWS\_CANIF\_00756]** dWhen controller mode is set to CAN\_CS\_SLEEP the stored event from previous wake-up (first call of [CanIf\\_RxIndication](#page-108-1)) shall be cleared

Each [L-PDU](#page-14-4) is assigned to one dedicated physical CAN channel connected to one [CAN Controller](#page-14-2) and one CAN network. By this way all [L-PDUs](#page-14-4) belonging to one [Physical Channel](#page-15-6) can be controlled on the view of handling logically single [L-PDU](#page-14-4) channel groups. Those logical groups represent all [L-PDUs](#page-14-4) of one ECU connected to

[Figure](#page-57-1) [7.7](#page-57-1) below shows one possible usage of [L-PDU](#page-14-4) channel group and its relation to

Typical users like [PduR](#page-14-6) or the Network Management are responsible for controlling the

57 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

stored in [CanIf](#page-14-1) at the corresponding [CAN Controller](#page-14-2).c*[\(SRS\\_Can\\_01136\)](#page-26-6)*

[licWakeupCheckValidByNM](#page-167-1) is FALSE.

• sources: EcuM\_WakeupSourceType (see [\[13\]](#page-16-14))

TRUE

c*[\(SRS\\_Can\\_01151\)](#page-26-5)*

(see [\[SWS\\_CANIF\\_00179\]](#page-56-2)).c*()*

<span id="page-56-1"></span>**7.19.1 PDU channel groups**

one underlying CAN network.

PDU operation modes.

the upper layers and/or networks.

An [L-PDU](#page-14-4) can only be assigned to one channel group.

<span id="page-56-0"></span>**7.19 PDU channel mode control**

<span id="page-57-1"></span>**Figure 7.7: Channel PDU groups**

[CanIf](#page-14-1) provides the services [CanIf\\_SetPduMode\(\)](#page-87-3) and [CanIf\\_GetPduMode\(\)](#page-88-5) to

• all [Transmit L-PDUs](#page-15-5) and [Receive L-PDUs](#page-15-1) belonging to one logical channel.

Changing the PDU channel mode is only allowed in case corresponding controller

While CANIF\_ONLINE and CANIF\_OFFLINE affecting the whole communicatoin the PDU channel modes CANIF\_TX\_OFFLINE and CANIF\_TX\_OFFLINE\_ACTIVE en-

[CanIf](#page-14-1) provides information about the current PDU channel mode via the service

58 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

• all [Transmit L-PDUs](#page-15-5) belonging to one logical channel,

mode equals CAN\_CS\_STARTED (refer to [\[SWS\\_CANIF\\_00874\]](#page-87-5)).

<span id="page-57-0"></span>**7.19.2 PDU channel modes**

able/disable transmission path seperately.

prevent the processing of

[CanIf\\_GetPduMode\(\)](#page-88-5).

<span id="page-58-1"></span>**Figure 7.8: PDU channel mode control**

[Figure](#page-58-1) [7.8](#page-58-1) shows a diagram with possible PDU channel modes. Each [L-PDU](#page-14-4) channel can be in CANIF\_OFFLINE (no communication), CANIF\_TX\_OFFLINE (passive mode => listen without sending), CANIF\_TX\_OFFLINE\_ACTIVE (simulated transmission with listening), and CANIF\_ONLINE (full communication). The default state is the

**[SWS\_CANIF\_00864]** dDuring initialization [CanIf](#page-14-1) shall switch every channel to

**[SWS\_CANIF\_00865]** dIf [CanIf\\_SetControllerMode\(ControllerId, CAN\\_-](#page-78-5) [CS\\_SLEEP\)](#page-78-5) is called, [CanIf](#page-14-1) shall set the PDU channel mode of the corresponding

**[SWS\_CANIF\_00073]** dFor [Physical Channels](#page-15-6) switching to CANIF\_OFFLINE

[-PDUs](#page-14-4) to [CanDrv](#page-14-5) (return E\_NOT\_OK to the calling upper layer modules),

• clear the corresponding [CanIf](#page-14-1) transmit buffers,

• prevent forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-81-4) of associated [L-](#page-14-4)

• prevent invocation of receive indication callback services of the upper layer mod-

• prevent invocation of transmit confirmation callback services of the upper layer

**[SWS\_CANIF\_00866]** dIf [CanIf\\_SetControllerMode\(ControllerId, CAN\\_-](#page-78-5) [CS\\_STOPPED\)](#page-78-5) or [CanIf\\_ControllerBusOff\(ControllerId\)](#page-110-7) is called, [CanIf](#page-14-1)

59 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CANIF\_OFFLINE mode.

CANIF\_OFFLINE.c*()*

mode [CanIf](#page-14-1) shall:

ules,

c*()*

modules.

<span id="page-58-0"></span>**7.19.2.1 CANIF\_OFFLINE**

channel to CANIF\_OFFLINE.c*()*

shall set the PDU channel mode of the corresponding channel to CANIF\_TX\_OF-

**[SWS\_CANIF\_00489]** dFor [Physical Channels](#page-15-6) switching to CANIF\_TX\_OFFLINE

[-PDUs](#page-14-4) to [CanDrv](#page-14-5) (return E\_NOT\_OK to the calling upper layer modules),

• clear the corresponding CanIf transmit buffers,

tion <User\_ControllerBusOff>(ControllerId).c*()*

• prevent forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-81-4) of associated [L-](#page-14-4)

• prevent invocation of transmit confirmation callback services of the upper layer

• enable invocation of receive indication callback services of the upper layer mod-

The *BusOff* notification is implicitly suppressed in case of CANIF\_OFFLINE and CANIF\_TX\_OFFLINE due to the fact, that no [L-PDUs](#page-14-4) can be transmitted and thus the [CAN Controller](#page-14-2) is not able to go in *BusOff* mode by newly requested [L-PDUs](#page-14-4)

**[SWS\_CANIF\_00118]** dIf those [Transmit L-PDUs](#page-15-5), which are already waiting for transmission in the [CAN Transmit Hardware Object](#page-15-2), will be transmitted immediately after change to CANIF\_TX\_OFFLINE or CANIF\_OFFLINE mode and a subsequent *BusOff* event occurs, [CanIf](#page-14-1) does not prohibit execution of the *BusOff* notifica-

The wake-up notification is not affected concerning PDU channel mode changes.

**[SWS\_CANIF\_00075]** dFor [Physical Channels](#page-15-6) switching to CANIF\_ONLINE mode

• enable forwarding of transmit requests [CanIf\\_Transmit\(\)](#page-81-4) of associated [L-](#page-14-4)

• enable invocation of receive indication callback services of the upper layer mod-

• enable invocation of transmit confirmation callback services of the upper layer

60 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

FLINE.c*()*

mode [CanIf](#page-14-1) shall:

modules.

ules.

for transmission.

<span id="page-59-0"></span>**7.19.2.2 CANIF\_ONLINE**

[-PDUs](#page-14-4) to [CanDrv](#page-14-5),

[CanIf](#page-14-1) shall:

ules,

c*()*

modules.

c*()*

<span id="page-60-0"></span>**7.19.2.3 CANIF\_OFFLINE\_ACTIVE**

and only affects the transmission path.

mode is typically used for diagnostic usage.

these [L-PDUs](#page-14-4) and prohibits further software processing.

it matches any received value.c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

<span id="page-60-1"></span>**7.20 Software receive filter**

ID shall not be used for filtering.

If CanIfTxOfflineActiveSupport = TRUE [CanIf](#page-14-1) provides simulation of successful transmission by CANIF\_TX\_OFFLINE\_ACTIVE mode. This mode is enabled by call of [CanIf\\_SetPduMode\(ControllerId, CANIF\\_TX\\_OFFLINE\\_ACTIVE\)](#page-87-3)

<span id="page-60-4"></span>**[SWS\_CANIF\_00072]** dFor every [L-PDU](#page-14-4) assigned to a channel which is in CANIF\_- TX\_OFFLINE\_ACTIVE mode [CanIf](#page-14-1) shall call the transmit confirmation callback services of the upper layer modules immediately instead of buffering or forwarding of the

Note: During CANIF\_TX\_OFFLINE\_ACTIVE mode the upper layer has to handle the execution of the transmit confirmations. The transmit confirmation handling is executed

Rational: This functionality is useful to realize special operating modes (i.e. diagnosis passive mode) to avoid bus traffic without impact to the notification mechanism. This

Not all [L-PDUs](#page-14-4), which may pass the hardware acceptance filter and therefore are successful received in *BasicCAN* [Hardware Objects](#page-15-2), are defined as [Receive L-](#page-15-1) [-PDUs](#page-15-1) and thus needed from the corresponding ECU. [CanIf](#page-14-1) optionally filters out

Certain software filter algorithms are provided to optimize software filter runtime. The approach of software filter mechanisms is to find out the corresponding [L-PDU](#page-14-4) from the [HRH](#page-14-18) and [CanId](#page-14-19) currently being processed. After the [L-PDU](#page-14-4) is found, [CanIf](#page-14-1) accepts

The following sections only apply to CAN 2.0 and [CAN FD](#page-14-21) frames, including those

Hint: For content based CAN XL frame (SDU Type 01h) the *PDU<sup>N</sup> identifier* which is contained in the Acceptance Field can be used for filtering, while the Priority

<span id="page-60-2"></span>**[SWS\_CANIF\_00951]** dWhen a CAN XL frame with SDU Type other than 03h is received, the CanIf shall compare the Acceptance Field, the Priority ID, the SDU Type, and the [VCID](#page-14-23) to the [CanIfXLAcceptanceField](#page-191-1), [CanIfXLPriorityId](#page-191-2), [CanIfXLSduType](#page-192-0), and [CanIfXLVcid](#page-192-1) configured in the [CanIfRxPduXLParams](#page-191-3) of all [CanIfRxPduCfg](#page-184-1)s. If a parameter is not configured in the [CanIfRxPduXLParams](#page-191-3),

<span id="page-60-3"></span>**[SWS\_CANIF\_00952]** dWhen a CAN XL frame with SDU Type 03h is received, the CanIf shall compare the Priority ID and the [VCID](#page-14-23) to the [CanIfXLPriorityId](#page-191-2)

61 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

the reception and enables upper layers to access [L-SDU](#page-14-3) information directly.

received over a tunneled CAN 2.0/[CAN FD](#page-14-21) frame (SDU Type 03h) on CAN XL.

immediately at the end of the transmit request (see [\[SWS\\_CANIF\\_00072\]](#page-60-4)).

[L-PDUs](#page-14-4) to [CanDrv](#page-14-5) during the call of [CanIf\\_Transmit\(\)](#page-81-4).c*()*

and [CanIfXLVcid](#page-192-1) configured in the [CanIfRxPduXLParams](#page-191-3) of all [CanIfRxPduCfg](#page-184-1)s where [CanIfXLSduType](#page-192-0) is set to 03h. If a parameter is not configured in the [CanI-](#page-191-3)

<span id="page-61-1"></span>**[SWS\_CANIF\_00953]** dWhen the CAN XL Params of a received frame with SDU Type other than 03h match the configured [CanIfRxPduXLParams](#page-191-3) of a [CanIfRxPduCfg](#page-184-1), the corresponding N-PDU shall be forwarded to the upper layer.c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

<span id="page-61-2"></span>**[SWS\_CANIF\_00954]** dWhen the CAN XL Params of a received frame with SDU Type 03h match the configured [CanIfRxPduXLParams](#page-191-3) of a [CanIfRxPduCfg](#page-184-1), the CAN ID

<span id="page-61-3"></span>**[SWS\_CANIF\_00955]** dWhen the CAN XL Params of a received frame do not match the [CanIfRxPduXLParams](#page-191-3) of any [CanIfRxPduCfg](#page-184-1), the frame shall be dropped.c

<span id="page-61-4"></span>**[SWS\_CANIF\_00956]** dIn case more than one [CanIfRxPduCfg](#page-184-1) matches a received frame according to the rules set up by [\[SWS\\_CANIF\\_00951\]](#page-60-2) and [\[SWS\\_CANIF\\_00952\]](#page-60-3), a matched parameter of [CanIfRxPduXLParams](#page-191-3) shall always be preferred over an unavailable configuration parameter. The matching shall then be

A match in a preceding element of this list shall always be preferred over a match in a following element, i.e. the look-up shall be executed based on an ordered list based

With this approach, a stable behavior of the assignment of received frames to [L-SDUs](#page-14-3) (N-PDUs) will be achieved: CanIfRxPduCfgs with a matched SDU Type come first, and the ones with an unavailable SDU Type come last. Within those two blocks, again two blocks will exist for matched Acceptance Field and unconfigured Acceptance

The configuration tool handles the information about hardware acceptance filter settings. The most important settings are the number of the L-PDU hardware objects and their range. The outlet range defines, which [Receive L-PDUs](#page-15-1) belongs to each

62 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Field, and so on down to the Priority ID blocks in the list.

[Hardware Receive Object](#page-15-2). The following definitions are possible:

• a single [Receive L-PDU](#page-15-1) (*FullCAN* reception),

[fRxPduXLParams](#page-191-3), it matches any received value.c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

shall be filtered according to the following sections.c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

*[\(SRS\\_Can\\_02003\)](#page-26-4)*

1. SDU Type

4. Priority ID

3. [VCID](#page-14-23)

executed in the following sequence:

on this sequence.c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

<span id="page-61-0"></span>**7.20.1 Software filtering concept**

• a list of [Receive L-PDUs](#page-15-1) or

2. Acceptance Field

• one or multiple ranges of [Receive L-PDUs](#page-15-1) can be linked to a [Hardware Re-](#page-15-2)

For definition of range reception it is necessary to define at least one [Rx L-PDU](#page-15-1) where

<span id="page-62-1"></span>**[SWS\_CANIF\_00645]** dA range of [CanIds](#page-14-19) which shall pass the software receive filter shall either be defined by its upper limit (see [CanIfHrhRangeRxPduUpperCanId](#page-216-0)) and lower limit (see [CanIfHrhRangeRxPduLowerCanId](#page-215-0)) [CanId](#page-14-19), or by a base ID (see [CanIfHrhRangeBaseId](#page-215-1)) and a mask that defines the relevant bits of the base

Note: Software receive filtering is optional (see multiplicity of 0..∗ in [Can-](#page-214-1)

**[SWS\_CANIF\_00646]** dEach configurable range of [CanIds](#page-14-19) (see [\[SWS\\_CANIF\\_00645\]](#page-62-1)), which shall pass the software receive filter, shall be configurable either for *Standard CAN IDs* or *Extended CAN IDs* via [Can-](#page-216-1)

[Receive L-PDUs](#page-15-1) are provided as constant structures statically generated from the communication matrix. They are arranged according to the corresponding hardware acceptance filter, so that there is one single list of receive [CanIds](#page-14-19) for every [Hardware](#page-15-2) [Receive Object](#page-15-2) ([HRH](#page-14-18)). The corresponding list can be derived by the [HRH](#page-14-18), if multiple *BasicCAN* objects are used. The subsequent filtering is the search through one list of multiple [CanIds](#page-14-19) by comparing them with the new received [CanId](#page-14-19). In case of a hit the

<span id="page-62-0"></span>**[SWS\_CANIF\_00030]** dIf the [CanId](#page-14-19) of the received [L-PDU](#page-14-4) in the [HRH](#page-14-18) is configured to be received, then [CanIf](#page-14-1) shall accept this [L-PDU](#page-14-4) and the software filtering algorithm shall derive the corresponding [Receive L-PDU](#page-15-1) from the found [CanId](#page-14-19).c*[\(SRS\\_Can\\_-](#page-25-5)*

**Figure 7.9: Software filtering example**

**[SWS\_CANIF\_00852]** dIf a range is (partly) contained in another range, or a single [CanId](#page-14-19) is contained in a range, the software filter shall select the [L-PDU](#page-14-4) based on the

63 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

• A single [CanId](#page-14-19) is always more relevant than a range.

• A smaller range is more relevant than a larger range.

[ceive Object](#page-15-2) (*BasicCAN* reception).

ID (see [CanIfHrhRangeMask](#page-215-2)).c*()*

[IfHrhRangeRxPduRangeCanIdType](#page-216-1).c*()*

[Receive L-PDU](#page-15-1) is derived from the found [CanId](#page-14-19).

[IfHrhRangeCfg](#page-214-1)).

*[01018\)](#page-25-5)*

following assumptions:

the [CanId](#page-14-19) or the complete ID range is inside the defined range.

c*()*

PDU.

module.c*()*

Length Check is passed.c*()*

[fRxPduDataLengthCheck](#page-186-1))c*()*

<span id="page-63-0"></span>**7.20.2 Software filter algorithms**

solution for most use cases.

<span id="page-63-1"></span>**7.21 Data Length Check**

by the sender of this CAN L-PDU.

PDU (see [CanIfRxPduDataLengthCheck](#page-186-1)).c*()*

The choice of suitable software search algorithms it is up to the implementation of [CanIf](#page-14-1). According to the wide range of possible receive *BasicCAN* operations provided by the [CAN Controller](#page-14-2) it is recommended to offer several search algorithms like linear search, table search and/or hash search variants to provide the most optimal

The received Data Length value is compared with the configured Data Length value of the received L-PDU. The configured Data Length value shall be derived from the size of used bytes inside this L-PDU. The configured Data Length value may not be necessarily that Data Length value defined in the CAN communication matrix and used

<span id="page-63-2"></span>**[SWS\_CANIF\_00026]** d[CanIf](#page-14-1) shall accept all received L-PDUs (see [\[SWS\\_CANIF\\_00390\]](#page-49-3)) with a Data Length value equal or greater then the configured Data Length value (see [CanIfRxPduDataLength](#page-186-0)).c*[\(SRS\\_Can\\_01005\)](#page-25-6)*

**[SWS\_CANIF\_00902]** dThe Data Length Check shall be processed if it is enabled globally (see [CanIfPrivateDataLengthCheck](#page-159-2)) and not disabled individually per

Hint: If the Data Length Check is disabled globally, it can't be enabled individually per

<span id="page-63-3"></span>**[SWS\_CANIF\_00168]** dIf the Data Length Check rejects a received L-PDU (see [\[SWS\\_CANIF\\_00026\]](#page-63-2)), [CanIf](#page-14-1) shall report runtime error code CANIF\_E\_IN-VALID\_DATA\_LENGTH to the Det\_ReportRuntimeError() service of the DET

**[SWS\_CANIF\_00829]** d[CanIf](#page-14-1) shall pass the received (see [\[SWS\\_CANIF\\_00006\]](#page-108-5)) length value to the target upper layer module (see [\[SWS\\_CANIF\\_00135\]](#page-49-0)), if the Data

**[SWS\_CANIF\_00830]** d[CanIf](#page-14-1) shall pass the received (see [\[SWS\\_CANIF\\_00006\]](#page-108-5)) length value to the target upper layer module (see [\[SWS\\_CANIF\\_00135\]](#page-49-0)), if the Data Length Check is not configured (see [CanIfPrivateDataLengthCheck](#page-159-2) and [CanI-](#page-186-1)

64 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-64-0"></span>**7.22 L-SDU dispatcher to upper layers**

depending on the layers that have to be served.

<span id="page-64-1"></span>**7.23 Polling mode**

[section](#page-105-1) [8.4](#page-105-1) ["Callback notifications"](#page-105-1)).

<span id="page-64-2"></span>**7.24 Multiple CAN Driver support**

[CanDrvs](#page-14-5).

Rationale: At transmission side the [L-SDU](#page-14-3) dispatcher has to find out the corresponding Tx confirmation callback service of the target upper layer module. At reception side each [L-SDU](#page-14-3) belongs to one single upper layer module as destination. This relation is assigned statically at configuration time. The task of the [L-SDU](#page-14-3) dispatcher inside of [CanIf](#page-14-1) is to find out the customer for a received [L-SDU](#page-14-3) and to dispatch the indications towards the found upper layer. These transmit confirmation as well as receive indication notification services may exist several times with different names defined in the notified upper layer modules. Those notification services are statically configured,

The polling mode provides handling of transmit, receive and error events occurred in the CAN hardware without the usage of hardware interrupts. Thus the CanIf and the CanDrv provides notification services for detection and execution corresponding hardware events. In polling mode the behavior of these CanIf notification services does not change. By this way upper layer modules are abstracted from the strategy to detect hardware events. If different CanDrvs are in use, the calling frequency has to

These notification services are able to detect new events that occurred in the CAN hardware objects since its last execution. The CanIf's notification services for forwarding of detected events by the CanDrv are the same like for interrupt operation (see

The user has to consider, that the CanIf has to be able to perform notification services triggered by interrupt on interrupt level as well as to perform invoked notification services on task level. If any access to the CAN controller's mailbox is blocked, subse-

The Polling and Interrupt mode can be configured for each underlying CAN controller.

[CanIf](#page-14-1) needs a specific mapping to cover multiple [CanDrv](#page-14-5) to provide a common interface to upper layers. Thus, [CanIf](#page-14-1) must dispatch all actions up-down to the APIs of the corresponding [CanDrv](#page-14-5) and underlying [CAN Controller](#page-14-2)(s). For the way down-up [CanIf](#page-14-1) has to provide adequate callback notifications to differentiate between multiple

Each [CanDrv](#page-14-5) supports a certain number of underlying [CAN Controllers](#page-14-2) and a fixed number of [HTHs](#page-14-17)/[HRHs](#page-14-18). Each [CanDrv](#page-14-5) has an own numbering area, which starts always [a](#page-14-5)t zero for [CAN Controllers](#page-14-2) and [HTHs](#page-14-17). [CanIf](#page-14-1) has to derive the corresponding

65 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

quent transmit buffering takes place (refer [section](#page-41-0) [7.11](#page-41-0) ["Transmit buffering"](#page-41-0)).

be harmonized during configuration setup and system integration.

Can

«Peripheral» CanController B: CanController

Copy L-PDU in CAN Hardware B()

Copy L-PDU in CAN Hardware B()

«Peripheral» CanController A: CanController

Copy L-PDU in CAN Hardware A()

Copy L-PDU in CAN Hardware A()

[CanDrv](#page-14-5) from the [L-SDU](#page-14-3) passed in the APIs. The parameters have to be translated

The support for multiple [CanDrvs](#page-14-5) can be enabled and disabled by the configuration

Each [Transmit L-PDU](#page-15-5) enables [CanIf](#page-14-1) to derive the corresponding [CAN Con](#page-14-2)[troller](#page-14-2) and implicitly [CanDrv](#page-14-5) serving the affected [Hardware Unit](#page-15-8). Resolving of these dependencies is possible because of the construction of the *CAN Controller Handle*: it combines *CanDrv Handle* and the corresponding [CAN Controller](#page-14-2) in the

At configuration time a CAN Controller Handle will be mapped to each [CAN Con](#page-14-2)[troller](#page-14-2). The sequence diagram [Figure](#page-65-1) [7.10](#page-65-1) below demonstrates two transmit requests directed to different [CanDrvs](#page-14-5). [CanIf](#page-14-1) needs only to select the corresponding

Note: [Figure](#page-65-1) [7.10](#page-65-1) and the following table serve only as an example. Finally, it is up to

Can\_99\_Ext1: Can

the implementation to access the correct APIs of underlying [CanDrvs](#page-14-5).

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

CanIf User Can\_99\_Ext2:

accordingly: i.e. L-SDU => HTH/HRH, CanId, Data Length."

<span id="page-65-0"></span>**7.24.1 Transmit requests by using multiple CAN Drivers**

parameter [CanIfPublicMultipleDrvSupport](#page-164-0).

[CanDrv](#page-14-5) in order to call the correct API service.

«mod... CanIf

const Can\_PduType\*)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const Can\_PduType\*)

Can\_Write()

Can\_Write()

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

**Figure 7.10: Transmission request with multiple CAN Drivers - simplified**

66 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[Hardware Unit](#page-15-8).

alt CAN Controller A/B [CAN Controller A used]

[CAN Controller B used]

CanIf\_Transmit()

<span id="page-65-1"></span>CanIf\_Transmit()

Upper layer initiates a *transmit request*. The PduId is used for tracing the requested [CAN Controller](#page-14-2) and then to serving the

The number of the [Hardware Unit](#page-15-8) is relevant for the dispatch as it is used as index for the array with pointer to functions. At first the number of the PDU channel group will be extracted from the PduId\_1. Each PDU channel group refers to a CAN channel and thus as well the *Hardware Unit Number* and the *CAN Controller*

The *Hardware Unit Number* points on an instance of [CanDrv](#page-14-5) and

therefore refers all API services configured for the used [Hardware Unit](#page-15-8)(s). One of these services is the requested

Request for transmission to the corresponding CAN\_Driver serving i.e. [CAN Controller](#page-14-2) #0 within the "A" Hardware Unit.

[Controller](#page-14-2) #0 within Hardware Unit "A" and the transmit

Upper layer initiates [Transmit Request](#page-15-0). The PduId leads to another [CAN Controller](#page-14-2) and then to another [Hardware](#page-15-8)

The number of the [Hardware Unit](#page-15-8) is relevant for the dispatch as it is used as index for the array with pointer to functions. At first the number of the PDU channel group will be extracted from the PduId\_2. Each PDU channel group refers to a CAN channel and

The *Hardware Unit Number* points on an instance of [CanDrv](#page-14-5) and

thus as well to the *Hardware Unit Number* and to the *CAN*

therefore refers all API services configured for the used [Hardware Unit](#page-15-8)(s). One of these services is the requested

Request for transmission to the corresponding CAN\_Driver serving i.e. [CAN Controller](#page-14-2) #1 within the "B" Hardware Unit.

[Controller](#page-14-2) #1 within Hardware Unit "B" and the transmit

**Operations called Description**

[Hardware Unit](#page-15-8).

*Number*.

transmit service.

Hardware request All [L-PDU](#page-14-4) data will be set in the Hardware of i.e. [CAN](#page-14-2)

request enabled.

*Controller Number*.

transmit service.

Hardware request All [L-PDU](#page-14-4) data will be set in the Hardware of i.e. [CAN](#page-14-2)

Even if multiple [CanDrvs](#page-14-5) are used in a single ECU Every notification callback service invoked by [CanDrvs](#page-14-5) at the [CanIf](#page-14-1) exists only once. This means, that [CanIf](#page-14-1) has to identify calling [CanDrv](#page-14-5) using the passed parameters. [CanIf](#page-14-1) identifies the calling

67 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[CanDrv](#page-14-5) from the ControllerId within the Mailbox (Can\_HwType) structure.

request enabled.

<span id="page-66-0"></span>**7.24.2 Notification mechanism using multiple CAN Drivers**

[Unit](#page-15-8).

[CanIf\\_Transmit](#page-81-4) [\(PduId\\_1,](#page-81-4) [PduInfoPtr\\_1\)](#page-81-4)

Can\_Write (Hth, PduInfoPtr)

[CanIf\\_Transmit](#page-81-4) [\(PduId\\_2,](#page-81-4) [PduInfoPtr\\_2\)](#page-81-4)

Can\_Write (Hth, PduInfoPtr\_2)

CanIf User «module»

<User\_RxIndication>(PduIdType, const PduInfoType\*)

<User\_RxIndication>()

<User\_RxIndication>(PduIdType, const PduInfoType\*)

<User\_RxIndication>()

**Operations called Description**

[CanIf\\_RxIndication](#page-108-1)

Validation check (SW Filtering, Data Length Check)

<User\_RxIndication> (CanRxPduId\_1, CanPduInfoPtr\_1)

[\(Mailbox\\_1,](#page-108-1) [PduInfoPtr\\_1\)](#page-108-1) CanIf

Can\_99\_Ext1: Can

CanIf\_RxIndication()

*receive interrupt*. The *ISR* of [CanDrv](#page-14-5) A is invoked.

[CanIf\\_RxIndication\(\)](#page-108-1). The pointer Mailbox\_1 identifies the [HRH](#page-14-18) and its corresponding CAN Controller, which contains

The Software Filtering checks, whether the [Received L-PDU](#page-15-1) will be processed on a local ECU. If not, the Received [L-SDU](#page-14-3) is not indicated to upper layers and further processing is suppressed. If the [L-PDU](#page-14-4) is found, the Data Length of the [Received L-PDU](#page-15-1) is compared with the expected, statically configured one for the

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter CanRxPduId\_1 specifies the ID of the received [L-SDU](#page-14-3). The second parameter is the reference on PduInfoType which provides access to the buffer containing the

The reception is indicated to [CanIf](#page-14-1) by calling of

the received [L-PDU](#page-14-4) specified by PduInfoPtr\_1.

Copy data()

**Figure 7.11: Receive interrupt with multiple [CanDrvs](#page-14-5) - simplified**

Receive Interrupt [CAN Controller](#page-14-2) 1 signals a successful reception and triggers a

68 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

received [L-PDU](#page-14-4).

[L-SDU](#page-14-3).

Copy data()

const PduInfoType\*)

Copy Data()

Check)

Copy Data()

CanIf\_RxIndication()

const PduInfoType\*)

CanIf\_RxIndication(const Can\_HwType\*,

Received L-PDU validation check (SW Filtering, Data Length

Received L-PDU validation check (SW Filtering, Data Length Check)

CanIf\_RxIndication(const Can\_HwType\*,

Can\_99\_Ext2: Can

> Receive Interrupt()

Receive Interrupt()

> Receive Interrupt()

Receive Interrupt()

AUTOSAR CP R23-11

«Peripheral» CanController

Receive Interrupt The [CAN Controller](#page-14-2) 2 signals a successful reception and

received [L-PDU](#page-14-4).

<span id="page-68-1"></span>**[SWS\_CANIF\_00747]** dIf *Partial Networking* (PN) is enabled (see [CanIfPublicPn-](#page-164-1)[Support](#page-164-1)), [CanIf](#page-14-1) shall support a PnTxFilter per [CAN Controller](#page-14-2) which overlays

<span id="page-68-2"></span>**[SWS\_CANIF\_00748]** dThe PnTxFilter of [\[SWS\\_CANIF\\_00747\]](#page-68-1) shall only have an effect and transition its modes (enabled/disabled) if more than zero [Tx L-PDUs](#page-15-5) per [CAN Controller](#page-14-2) are configured as CanIfTxPduPnFilterPdu (see [CanIfTx-](#page-176-2)

**[SWS\_CANIF\_00863]** dPnTxFilter shall be enabled during initialization (ref. to

**[SWS\_CANIF\_00749]** dIf [CanIf\\_SetControllerMode\(ControllerId, CAN\\_-](#page-78-5) [CS\\_SLEEP\)](#page-78-5) is called the PnTxFilter of the corresponding [CAN Controller](#page-14-2) shall

<span id="page-68-3"></span>**[SWS\_CANIF\_00750]** dIf the PnTxFilter of a [CAN Controller](#page-14-2) is enabled, [CanIf](#page-14-1) shall block all Tx requests to that [CAN Controller](#page-14-2) (return E\_NOT\_OK when [CanIf\\_-](#page-81-4) [Transmit\(\)](#page-81-4) is called), except if the requested [Tx L-PDUs](#page-15-5) is one of the configured CanIfTxPduPnFilterPdus of that [CAN Controller](#page-14-2). These CanIfTxPduPnFil-

**[SWS\_CANIF\_00751]** dIf [CanIf\\_TxConfirmation\(\)](#page-106-2) is called, the corresponding PnTxFilter shall be disabled (ref. to [\[SWS\\_CANIF\\_00747\]](#page-68-1) and

69 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

be enabled (ref. to [\[SWS\\_CANIF\\_00748\]](#page-68-2) and [\[SWS\\_CANIF\\_00747\]](#page-68-1)).c*()*

terPdus shall always be passed to the corresponding [CAN Driver](#page-14-5).c*()*

[L-SDU](#page-14-3).

[\[SWS\\_CANIF\\_00747\]](#page-68-1) and [\[SWS\\_CANIF\\_00748\]](#page-68-2)).c*()*

[CanIf\\_RxIndication](#page-108-1)

Validation check (SW Filtering, Data Length Check)

<User\_RxIndication> (CanRxPduId\_2, CanPduInfoPtr\_2)

<span id="page-68-0"></span>**7.25 Partial Networking**

the *PDU channel modes*.c*()*

[PduPnFilterPdu](#page-176-2)).c*()*

[\[SWS\\_CANIF\\_00748\]](#page-68-2)).c*()*

[\(Mailbox\\_2,](#page-108-1) [PduInfoPtr\\_2\)](#page-108-1) triggers a *receive interrupt*. The *ISR* of [CanDrv](#page-14-5) B is invoked.

[CanIf\\_RxIndication\(\)](#page-108-1). The pointer Mailbox\_2 identifies the [HRH](#page-14-18) and its corresponding CAN Controller, which contains

The Software Filtering checks, whether the [Received L-PDU](#page-15-1) will be processed on a local ECU. If not, the Received [L-SDU](#page-14-3) is not indicated to upper layers and further processing is suppressed. If the [L-PDU](#page-14-4) is found, the Data Length of the [Received L-PDU](#page-15-1) is compared with the expected, statically configured one for the

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter CanRxPduId\_2 specifies the ID of the received [L-SDU](#page-14-3). The second parameter is the reference on PduInfoType which provides access to the buffer containing the

The reception is indicated to [CanIf](#page-14-1) by calling of

the received [L-PDU](#page-14-4) specified by PduInfoPtr\_2.

**[SWS\_CANIF\_00896]** dIf [CanIf\\_RxIndication\(\)](#page-108-1) is called and PnTxFilter is enabled, the corresponding PnTxFilter shall be disabled (ref. to [\[SWS\\_CANIF\\_00747\]](#page-68-1)

**[SWS\_CANIF\_00752]** dIf the PnTxFilter of a [CAN Controller](#page-14-2) is disabled, [CanIf](#page-14-1) shall behave as requested via [CanIf\\_SetPduMode\(\)](#page-87-3) (see [\[SWS\\_CANIF\\_00008\]](#page-87-4)).c

**[SWS\_CANIF\_00878]** dIf [CanIf\\_SetPduMode\(ControllerId, CANIF\\_TX\\_OF-](#page-87-3)[FLINE\)](#page-87-3) is called and Partial Networking is enabled (ref. to [CanIfPublicPnSup](#page-164-1)[port](#page-164-1)) the PnTxFilter of the corresponding [CAN Controller](#page-14-2) shall be enabled (ref.

For performance reasons some [CAN Controllers](#page-14-2) allow to use a Flexible Data-Rate feature called [CAN FD](#page-14-21) (see [\[12,](#page-16-13) ISO 11898-1:2015]). Besides, the higher baud rate for the payload [CAN FD](#page-14-21) also supports an extended payload which allows the transmission of up to 64 bytes. If these features are available depends on the general [CAN FD](#page-14-21) support by the [CAN Controller](#page-14-2) and if the [CAN Controller](#page-14-2) is in [CAN FD](#page-14-21) mode

If an [L-SDU](#page-14-3) shall be sent as [CAN FD](#page-14-21) or conventional CAN 2.0 frame depends on the configured [CanIfTxPduCanIdType](#page-176-1). [CanIf](#page-14-1) indicates this to [CanDrv](#page-14-5) utilizing the second most significant bit of PduInfo->id (Can\_IdType) passed while calling

Note: If [CanDrv](#page-14-5) is not in [CAN FD](#page-14-21) mode (no CanControllerFdBaudrateConfig, the [L-PDU](#page-14-4) will be sent as conventional CAN 2.0 frame as long as the SduLength <=

Note: The arbitration phase of conventional CAN 2.0 frames and [CAN FD](#page-14-21) frames does not differ if the same [CanId](#page-14-19) is used. Therefore, even when using [CAN FD](#page-14-21) frames each

Which kind of frame was received by [CanDrv](#page-14-5) is also indicated utilizing the second most significant bit of the Can\_IdType passed with [CanIf\\_RxIndication\(\)](#page-108-1) (Mailbox- ->CanId). Based on this information [CanIf](#page-14-1) decides how to map to the configured

Note: If upper layers don't care if a message was received by conventional CAN 2.0 frame or [CAN FD](#page-14-21) frame, it is possible to use only one [CanIfRxPduCfg](#page-184-1) for both types (see [CanIfRxPduCanIdType](#page-185-1)). This might allow local optimization. However, from a system point of view, the format for each frame has to be configured. Otherwise the

70 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[L-SDU](#page-14-3) (CanIfRxPduCfg) as described in [\[SWS\\_CANIF\\_00877\]](#page-38-1).

sender wouldn't know which kind of frame shall be transmitted.

to [\[SWS\\_CANIF\\_00748\]](#page-68-2) and [\[SWS\\_CANIF\\_00747\]](#page-68-1)).c*()*

(valid CanControllerFdBaudrateConfig).

[CanId](#page-14-19) must not be used more than once.

and [\[SWS\\_CANIF\\_00748\]](#page-68-2)).c*()*

<span id="page-69-0"></span>**7.26 CAN FD Support**

Can\_Write().

8 bytes.

*()*

<span id="page-70-0"></span>**7.27 CAN XL Support**

to 2048 bytes.

CAN XL (see [\[14,](#page-16-15) CiA610-1]) is an evolution from previous existing CAN 2.0 and [CAN](#page-14-21) [FD](#page-14-21). It is more than just increased baudrate up to 20 MBit/s and increased payload up

AUTOSAR specification mostly references to [\[14,](#page-16-15) CiA610-1] and [\[15,](#page-16-16) CiA611-1]. For

• The Priority ID allows fully priority based bus access. In contrast to the previously used CAN ID of CAN 2.0 and [CAN FD](#page-14-21) it adds separation of concerns, because the priority of a frame is no longer linked to the identification of the con-

• The SDU Type indicates the type of the protocol embedded in the data field; this allows e.g. transmission of content based CAN XL messages on the same bus as (tunneled) CAN 2.0 and [CAN FD](#page-14-21) as well as tunneled Ethernet frames.

• The Virtual CAN Network ID allows to separate the traffic on bus into virtual networks. This allows e.g. enhanced separation of concerns and grouping of ECUs. Furthermore it enables even low powered ECUs to early filter out received

• The Acceptance Field interpretation is dependent of used SDU Type. E.g. for content based adressing this resembles the Message ID which is comparable to the CAN ID of CAN 2.0 and [CAN FD](#page-14-21). It may be also used for improved ingress

• Transceiver mode switching is used to allow baudrates above 8 Mbit/s. This switches the transceiver to use PWM coding in the XL Data phase, which allows bitrates up to 20 MBit/s. Please note, that in this case the interoperability with legacy CAN 2.0/[CAN FD](#page-14-21) nodes on same bus is not possible. Furthermore,

The CAN XL feature could be used if the [CAN Controller](#page-14-2) supports CAN XL and the CAN XL mode is enabled (existence of a CanControllerXLBaudrateConfig).

• All other nodes on the same bus are expected to at least support [CAN FD](#page-14-21).

71 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

tent. There is no further information encoded anymore other than priority.

overall picture, further specifications of following CiA series shall be considered:

• Series CiA 610: CAN XL specifications and test plans

• Series CiA 612: CAN XL guidelines and application notes

• Series CiA 611: CAN XL higher-layer services

CAN XL introduces game changing attributes new to CAN:

Supported types are defined in [\[15,](#page-16-16) CiA 611-1].

error signaling must currently be turned off.

messages of a VCID it is not participating.

filtering capabilites.

Constraints:

• Series CiA 613: CAN XL add-on services

• Due to different handling of possibly large CAN XL buffers with quite diverse range of sizes, L-PDU transmission buffering within [CanIf](#page-14-1) (see [section](#page-41-0) [7.11\)](#page-41-0)

Instead of configuring all relevant CAN XL parameters for a CAN XL frame, some

During reception, only those parameters are matched, that are configured for the corresponding CanIfRxPdu, while the not configured parameters shall be passed on to

During transmission, the actually used parameters are assembled from the passed

<span id="page-71-4"></span>**[SWS\_CANIF\_00937]** dWhen a CAN XL frame is received, the CAN XL parameters configured as MetaData items of type PRIORITYID\_16, VLAN\_16, SDUTYPE\_8, and ACCEPTANCEFIELD\_32 for the global PDU shall be extracted from the passed CanXL\_Params and collected into the MetaData of the PDU that is passed to the up-

<span id="page-71-5"></span>**[SWS\_CANIF\_00938]** dWhen a CAN XL frame shall be transmitted, the CanXL\_- Params shall be assembled from the CAN XL parameters passed as MetaData items of type PRIORITYID\_16, VLAN\_16, SDUTYPE\_8, and ACCEPTANCEFIELD\_32 from the upper layer, and the configured [CanIfTxPduXLParams](#page-182-1).c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

Please note: The configuration has to ensure that each CAN XL parameter of a received or transmitted CAN XL frame is either configured or passed as MetaData, never

*Name Description ID* SEV\_CAN\_TX\_ERROR\_DETECTED A transmission related error was detected. Depending on

SEV\_CAN\_ERRORSTATE\_PASSIVE The CAN controller transitioned to state passive. 21 SEV\_CAN\_ERRORSTATE\_BUSOFF The CAN controller transitioned to state busoff. 22

<span id="page-71-2"></span>**[SWS\_CANIF\_00913]** dIf security event reporting has been enabled for the [CanIf](#page-14-1) module ([CanIfEnableSecurityEventReporting](#page-162-0) = true) the respective security

72 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

SEV\_CAN\_RX\_ERROR\_DETECTED A reception related error was detected. Depending on the

the context data this could indicate suspicious CAN activity.

context data this could indicate suspicious CAN activity.

19

20

MetaData items and the parameters configured for the CanIfTxPdu.

is not available for CAN XL frames.

<span id="page-71-0"></span>**7.27.1 Dynamic Control of CAN XL Attributes**

parameters may also be passed as MetaData:

the upper layer as MetaData.

per layer.c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

both. See also [section](#page-221-0) [10.2.](#page-221-0)

<span id="page-71-1"></span>**7.28 Security Events**

c*[\(RS\\_Ids\\_00810\)](#page-24-3)*

<span id="page-71-3"></span>**[SWS\_CANIF\_91010] Security events for CanIf** d

events shall bereported to the IdsM via the interfaces defined in AUTOSAR\_SWS\_-

<span id="page-72-0"></span>**[SWS\_CANIF\_00915]** dIf [CanIf\\_ErrorNotification\(\)](#page-117-5) is called by [CanDrv](#page-14-5), the function shall evaluate whether a Tx related error was detected. If this is the case the

<span id="page-72-1"></span>**[SWS\_CANIF\_00916]** dIf [CanIf\\_ErrorNotification\(\)](#page-117-5) is called by [CanDrv](#page-14-5), the function shall evaluate whether a Rx related error was detected. If this is the case the

<span id="page-72-2"></span>**[SWS\_CANIF\_00917]** dIf [CanIf\\_ControllerErrorStatePassive\(\)](#page-117-6) is called by [CanDrv](#page-14-5), the [CanIf](#page-14-1) shall report the security event SEV\_CAN\_ERRORSTATE\_PASSIVE

73 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[CanIf](#page-14-1) shall report the security event SEV\_CAN\_RX\_ERROR\_DETECTED.

**–** CAN\_ERROR\_CHECK\_FORM\_FAILED (0x8)

**–** CAN\_ERROR\_CHECK\_CRC\_FAILED (0xA)

• TxErrorCounter > 127 and TxErrorCounter <= 255

• RxErrorCounter > 127 and TxErrorCounter <= 255

**–** CAN\_ERROR\_BUS\_LOCK (0xB)

**–** CAN\_ERROR\_CHECK\_STUFFING\_FAILED (0x9)

[CanIf](#page-14-1)shall report the security event SEV\_CAN\_TX\_ERROR\_DETECTED.

**–** CAN\_ERROR\_BIT\_MONITORING1 (0x1)

**–** CAN\_ERROR\_BIT\_MONITORING0 (0x2)

**–** CAN\_ERROR\_CHECK\_ACK\_FAILED (0x4)

**–** CAN\_ERROR\_ARBITRATION\_LOST (0x6)

**–** CAN\_ERROR\_ACK\_DELIMITER (0x5)

**–** CAN\_ERROR\_OVERLOAD (0x7)

BSWGeneral.c*[\(RS\\_Ids\\_00810\)](#page-24-3)*

Context Data (2 Byte)

c*[\(RS\\_Ids\\_00810\)](#page-24-3)*

Context Data (2 Byte)

c*[\(RS\\_Ids\\_00810\)](#page-24-3)*

in following cases:

• ControllerID (1 Byte)

• CanError (1 Byte)

• ControllerID (1 Byte)

• CanError (1 Byte)

The context data is structured as follows:

**–** CAN\_ERROR\_BIT (0x3)

The context data is structured as follows:

The context data is structured as follows:

• ErrorCounterThreshold (1 Byte)

**–** TxErrorCounter > 127 AND RxErrorCounter > 127(0x0)

**–** TxErrorCounter > 127 AND RxErrorCounter < 127 (0x1)

**–** RxErrorCounter > 127 AND TxErrorCounter < 127 (0x2)

**[SWS\_CANIF\_91006] Definiton of development errors in module CanIf** d

API service called with invalid CAN ID CANIF\_E\_PARAM\_CANID 10 API service called with invalid hardware object CANIF\_E\_PARAM\_HOH 12 API service called with invalid PDU ID CANIF\_E\_PARAM\_LPDU 13 API service called with invalid controller ID CANIF\_E\_PARAM\_CONTROLLERID 15 API service called with invalid wakeup source CANIF\_E\_PARAM\_WAKEUPSOURCE 16 API service called with invalid transceiver ID CANIF\_E\_PARAM\_TRCV 17 API service called with invalid transceiver mode CANIF\_E\_PARAM\_TRCVMODE 18

API service called with invalid pointer CANIF\_E\_PARAM\_POINTER 20 API service called with invalid controller mode CANIF\_E\_PARAM\_CTRLMODE 21 API service called with invalid PDU mode CANIF\_E\_PARAM\_PDU\_MODE 22 API services called with invalid parameter CANIF\_E\_PARAM\_CAN\_ERROR 23 API service used without module initialization CANIF\_E\_UNINIT 30 Transmit PDU ID invalid CANIF\_E\_INVALID\_TXPDUID 50 Receive PDU ID invalid CANIF\_E\_INVALID\_RXPDUID 60 CAN Interface initialisation failed CANIF\_E\_INIT\_FAILED 80

74 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Type of error Related error code Error value*

CANIF\_E\_PARAM\_TRCVWAKEUPMODE 19

<span id="page-73-2"></span>**[SWS\_CANIF\_00918]** dIf CanIf\_ControllerBusOff is called by [CanDrv](#page-14-5), the [CanIf](#page-14-1) shall report the security event SEV\_CAN\_ERRORSTATE\_BUSOFF. The context data is struc-

Context Data (2 Byte)

c*[\(RS\\_Ids\\_00810\)](#page-24-3)*

tured as follows:

c*[\(RS\\_Ids\\_00810\)](#page-24-3)*

Context Data (1 Byte)

• Controller ID (1 Byte)

<span id="page-73-0"></span>**7.29 Error classification**

API service called with invalid transceiver wakeup

mode

c*()*

<span id="page-73-1"></span>**7.29.1 Development Errors**

• ControllerID (1 Byte)

<span id="page-74-0"></span>**7.29.2 Runtime Errors**

Message length was exceeding the maximum

<span id="page-74-1"></span>**7.29.3 Transient Faults**

There are no transient faults.

<span id="page-74-2"></span>**7.29.4 Production Errors**

There are no production errors.

<span id="page-74-3"></span>**7.29.5 Extended Production Errors**

There are no extended production errors.

length

c*()*

**[SWS\_CANIF\_91007] Definiton of runtime errors in module CanIf** d

*Type of error Related error code Error value*

75 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CANIF\_E\_TXPDU\_LENGTH\_EXCEEDED 90

Failed Data Length Check CANIF\_E\_INVALID\_DATA\_LENGTH 61 Data Length CANIF\_E\_DATA\_LENGTH\_MISMATCH 62 Transmit requested on offline PDU channel CANIF\_E\_STOPPED 70

<span id="page-75-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed.

*Module Header File Imported Type*

<span id="page-75-4"></span>**[SWS\_CANIF\_00142] Definition of imported datatypes of module CanIf** d

Can\_GeneralTypes.h Can\_ControllerStateType Can\_GeneralTypes.h Can\_ErrorStateType Can\_GeneralTypes.h Can\_ErrorType Can\_GeneralTypes.h Can\_HwHandleType Can\_GeneralTypes.h Can\_HwType Can\_GeneralTypes.h Can\_IdType Can\_GeneralTypes.h Can\_PduType

Can\_GeneralTypes.h Can\_TimeStampType (draft) Can\_GeneralTypes.h CanTrcv\_TrcvModeType

Can\_GeneralTypes.h CanXL\_HwType Can\_GeneralTypes.h CanXL\_Params

Can\_GeneralTypes.h CanXL\_PduType ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Std\_Types.h Std\_VersionInfoType

**[SWS\_CANIF\_00144] Definition of datatype CanIf\_ConfigType** d

5

76 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-75-5"></span>*Type* –

EcuM EcuM.h EcuM\_WakeupSourceType IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

Std Std\_Types.h Std\_ReturnType

c*[\(SRS\\_BSW\\_00348,](#page-24-4) [SRS\\_BSW\\_00353\)](#page-24-5)*

<span id="page-75-2"></span>**8.2 Type definitions**

<span id="page-75-3"></span>**8.2.1 CanIf\_ConfigType**

*Kind* Structure

*Name* CanIf\_ConfigType

*Elements* implementation specific

Can\_GeneralTypes.h CanTrcv\_TrcvWakeupModeType

Can\_GeneralTypes.h CanTrcv\_TrcvWakeupReasonType

<span id="page-75-1"></span>**8.1 Imported types**

Can

CanTrcv

CanXL

ComStack\_Types

corresponding channel are disabled => no

CANIF\_00072). The receive path is enabled. This mode requires CanIfTxOfflineActive

corresponding channel are enabled => full

disabled. The receive path is enabled.

communication mode

0x02 Transmit path of the corresponding channel is in offline active mode (see SWS\_

Support = TRUE.

operation mode

4

specific *Description* This type defines a data structure for the post build parameters of the CAN interface for all

*Available via* CanIf.h

[L-SDU](#page-14-3) are specified in [chapter](#page-156-0) [10.](#page-156-0)

*Name* CanIf\_PduModeType

CANIF\_TX\_OFFLINE\_

ACTIVE

layers.

<span id="page-76-0"></span>**8.2.2 CanIf\_PduModeType**

*Kind* Enumeration

*Available via* CanIf.h

[L-PDU](#page-14-4)/[L-SDU](#page-14-3).c*()*

c*()*

*Range*

c*()*

access to its configuration data, which is necessary for initialization.

**[SWS\_CANIF\_00523]** dThe initialization data structure for a specific CanIf\_Config-Type shall include the definition of [CanIf](#page-14-1) public parameters and the definition for each

Note: The definition of [CanIf](#page-14-1) public parameters and the definition for each [L-PDU](#page-14-4)[/](#page-14-3)

<span id="page-76-1"></span>CANIF\_OFFLINE 0x00 = 0 Transmit and receive path of the

CANIF\_ONLINE 0x03 Transmit and receive path of the

(transmission and/or reception) of the channel can be controlled separately or together by upper

*Description* The PduMode of a channel defines its transmit or receive activity. Communication direction

77 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CANIF\_TX\_OFFLINE 0x01 Transmit path of the corresponding channel is

**[SWS\_CANIF\_00137] Definition of datatype CanIf\_PduModeType** d

*Comment* The contents of the initialization data structure are CAN interface

underlying CAN drivers. At initialization the CanIf gets a pointer to a structure of this type to get

<span id="page-77-5"></span>– The requested Rx/Tx CAN L-PDU was

requested L-PDU.

CANIF\_NO\_NOTIFICATION 0x00 No transmit or receive event occurred for the

successfully transmitted or received.

<span id="page-77-0"></span>**8.2.3 CanIf\_NotifStatusType**

*Name* CanIf\_NotifStatusType

CANIF\_TX\_RX\_ NOTIFICATION

*Description* Return value of CAN L-PDU notification status.

<span id="page-77-4"></span>**[SWS\_CANIF\_00001] Definition of API function CanIf\_Init** d

<span id="page-77-3"></span>[const CanIf\\_ConfigType\\*](#page-75-5) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to configuration parameter set, used e.g. for post build parameters

*Description* This service Initializes internal and external interfaces of the CAN Interface for the further

Note: All underlying CAN controllers and transceivers still remain not operational.

c*[\(SRS\\_BSW\\_00405,](#page-24-6) [SRS\\_BSW\\_00101,](#page-24-7) [SRS\\_BSW\\_00358,](#page-24-8) [SRS\\_BSW\\_00414,](#page-25-7)*

78 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Kind* Enumeration

*Available via* CanIf.h

<span id="page-77-1"></span>**8.3 Function definitions**

*Range*

c*()*

[\(\)](#page-77-3).c*()*

<span id="page-77-2"></span>**8.3.1 CanIf\_Init**

*Service Name* CanIf\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

*[SRS\\_Can\\_01021,](#page-25-8) [SRS\\_Can\\_01022\)](#page-25-9)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void CanIf\_Init (

)

processing.

Note: The service [CanIf\\_Init\(\)](#page-77-3) is called only by the [EcuM](#page-14-10).

**[SWS\_CANIF\_00201] Definition of datatype CanIf\_NotifStatusType** d

**[SWS\_CANIF\_00661]** dAll CanIf API services other than [CanIf\\_Init\(\)](#page-77-3) and [CanIf\\_GetVersionInfo\(\)](#page-88-6) shall not execute their normal operation and return E\_- NOT\_OK unless the [CanIf](#page-14-1) has been initialized with a preceding call of [CanIf\\_Init](#page-77-3)

<span id="page-78-4"></span>**[SWS\_CANIF\_00085]** dThe service [CanIf\\_Init\(\)](#page-77-3) shall initialize the global variables

Note: General behavior and constraints on de-initialization functions are specified by *[SWS\_BSW\_00152]*, *[SWS\_BSW\_00072]*, *[SWS\_BSW\_00232]*, *[SWS\_BSW\_00233]*.

Caveat: Caller of the [CanIf\\_DeInit\(\)](#page-78-6) function has to be sure there are no on-going

<span id="page-78-3"></span>**[SWS\_CANIF\_00003] Definition of API function CanIf\_SetControllerMode** d

<span id="page-78-5"></span>Can\_ControllerStateType ControllerMode

ControllerMode Requested mode transition

5

79 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller, which is requested for mode transition.

transmissions/receptions, nor any pending transmission confirmations.

and data structures of the [CanIf](#page-14-1) including flags and buffers.c*()*

<span id="page-78-2"></span>**[SWS\_CANIF\_91002] Definition of API function CanIf\_DeInit** d

<span id="page-78-0"></span>**8.3.2 CanIf\_DeInit**

*Service Name* CanIf\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

*Syntax* void CanIf\_DeInit (

*Description* De-initializes the CanIf module.

c*[\(SRS\\_Can\\_01168,](#page-26-7) [SRS\\_BSW\\_00336\)](#page-24-9)*

<span id="page-78-1"></span>**8.3.3 CanIf\_SetControllerMode**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous

*Service Name* CanIf\_SetControllerMode

)

*Reentrancy* Reentrant (Not for the same controller)

*Syntax* Std\_ReturnType CanIf\_SetControllerMode ( uint8 ControllerId,

<span id="page-78-6"></span>void )

E\_NOT\_OK: Controller mode request has not been accepted

4

Note: The service [CanIf\\_SetControllerMode\(\)](#page-78-5) initiates a transition to the requested CAN controller mode ControllerMode of the CAN controller which is as-

**[SWS\_CANIF\_00308]** dThe service [CanIf\\_SetControllerMode\(\)](#page-78-5) shall call Can\_SetControllerMode(Controller, Transition) for the requested CAN

<span id="page-79-1"></span>**[SWS\_CANIF\_00311]** dIf parameter ControllerId of [CanIf\\_SetController-](#page-78-5)[Mode\(\)](#page-78-5) has an invalid value, the CanIf shall report development error code CANIF\_- E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET module,

<span id="page-79-2"></span>**[SWS\_CANIF\_00774]** dIf parameter ControllerMode of [CanIf\\_SetController-](#page-78-5)[Mode\(\)](#page-78-5) has an invalid value (not CAN\_CS\_STARTED, CAN\_CS\_SLEEP or CAN\_CS\_- STOPPED), the CanIfshall report development error code CANIF\_E\_PARAM\_CTRLMODE to the Det\_ReportError service of the DET module, when [CanIf\\_SetCon-](#page-78-5)

Note: The ID of the CAN controller is published inside the configuration description of

<span id="page-79-3"></span>**[SWS\_CANIF\_00229] Definition of API function CanIf\_GetControllerMode** d

<span id="page-79-4"></span>Can\_ControllerStateType\* ControllerModePtr

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Parameters (out)* ControllerModePtr Pointer to a memory location, where the current mode of the CAN

5

80 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

controller will be stored.

controller, which is requested for current operation mode.

when [CanIf\\_SetControllerMode\(\)](#page-78-5) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

*Description* This service calls the corresponding CAN Driver service for changing of the CAN controller

*Return value* Std\_ReturnType E\_OK: Controller mode request has been accepted

mode.

[trollerMode\(\)](#page-78-5) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

<span id="page-79-0"></span>**8.3.4 CanIf\_GetControllerMode**

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanIf\_GetControllerMode

)

*Syntax* Std\_ReturnType CanIf\_GetControllerMode ( uint8 ControllerId,

signed by parameter ControllerId.

*Available via* CanIf.h

c*[\(SRS\\_Can\\_01027\)](#page-25-10)*

controller.c*()*

the CanIf.

E\_NOT\_OK: Controller mode request has not been accepted.

4

*Description* This service calls the corresponding CAN Driver service for obtaining the current status of the

<span id="page-80-1"></span>**[SWS\_CANIF\_00313]** dIf parameter ControllerId of [CanIf\\_GetController-](#page-79-4)[Mode\(\)](#page-79-4) has an invalid, the CanIf shall report development error code CANIF\_- E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when

<span id="page-80-2"></span>**[SWS\_CANIF\_00656]** dIf parameter ControllerModePtr of [CanIf\\_GetCon](#page-79-4)[trollerMode\(\)](#page-79-4) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET, when

Note: The ID of the CAN controller module is published inside the configuration de-

<span id="page-80-4"></span>**[SWS\_CANIF\_91001] Definition of API function CanIf\_GetControllerErrorState** d

*Return value* Std\_ReturnType E\_OK: Controller mode request has been accepted.

CAN controller.

[CanIf\\_GetControllerMode\(\)](#page-79-4) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

[CanIf\\_GetControllerMode\(\)](#page-79-4) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

*Syntax* Std\_ReturnType CanIf\_GetControllerErrorState ( uint8 ControllerId,

<span id="page-80-5"></span>Can\_ErrorStateType\* ErrorStatePtr

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Return value* Std\_ReturnType E\_OK: Error state request has been accepted.

*Parameters (out)* ErrorStatePtr Pointer to a memory location, where the error state of the CAN

*Description* This service calls the corresponding CAN Driver service for obtaining the error state of the CAN

<span id="page-80-3"></span>**[SWS\_CANIF\_00898]** dIf parameter ControllerId of [CanIf\\_GetCon](#page-80-5)[trollerErrorState\(\)](#page-80-5) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerErrorState\(\)](#page-80-5) is called.c

81 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

controller will be stored.

controller, which is requested for ErrorState.

E\_NOT\_OK: Error state request has not been accepted.

*Available via* CanIf.h

c*[\(SRS\\_Can\\_01028\)](#page-25-11)*

scription of the CanIf.

*Service ID [hex]* 0x4b

*Parameters (inout)* None

*Available via* CanIf.h

c*[\(SRS\\_Can\\_01169\)](#page-26-8)*

*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

*Sync/Async* Synchronous

<span id="page-80-0"></span>**8.3.5 CanIf\_GetControllerErrorState**

*Service Name* CanIf\_GetControllerErrorState

)

*Reentrancy* Non Reentrant for the same ControllerId

controller.

<span id="page-81-1"></span>**[SWS\_CANIF\_00899]** dIf parameter ErrorStatePtr of [CanIf\\_GetCon](#page-80-5)[trollerErrorState\(\)](#page-80-5) is a null pointer, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerErrorState\(\)](#page-80-5) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-81-2"></span>**[SWS\_CANIF\_00005] Definition of API function CanIf\_Transmit** d

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

Note: The corresponding [CAN Controller](#page-14-2) and [HTH](#page-14-17) have to be resolved by the Tx-

<span id="page-81-3"></span>**[SWS\_CANIF\_00939]** dWhen [CanIf\\_Transmit\(\)](#page-81-4) is called and the container CanIfTxPduCfg->CanIfTxPduXLParams is existing which indicates a CAN XL frame, then CanXL\_Write() shall be used for transmission. Otherwise Can\_Write() shall

**[SWS\_CANIF\_00317]** dThe service [CanIf\\_Transmit\(\)](#page-81-4) shall not accept a transmit request, if the controller mode referenced by ControllerId is different to CAN\_CS\_- STARTED and the channel mode at least for the transmit path is not online or offline

**[SWS\_CANIF\_00318]** d[CanIf\\_Transmit\(\)](#page-81-4) shall call Can\_Write() with the hardware transmit handle corresponding to the provided TxPduId and a Can\_PduType

• swPduHandle is set to the CanTxPduId used in the corresponding [CanIf\\_-](#page-106-2)

• length is set to the value provided as PduInfoPtr->SduLength, possibly

82 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-81-4"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

be used for transmission.c*[\(SRS\\_Can\\_01162,](#page-26-3) [SRS\\_Can\\_02003\)](#page-26-4)*

<span id="page-81-0"></span>**8.3.6 CanIf\_Transmit**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

c*[\(SRS\\_Can\\_01008\)](#page-25-12)*

PduId.

active.c*()*

structure where:

[TxConfirmation\(\)](#page-106-2) call

reduced according to [\[SWS\\_CANIF\\_00894\]](#page-83-3)

*Service Name* CanIf\_Transmit

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType CanIf\_Transmit (

)

*Description* Requests transmission of a PDU.

• id is set to the CAN ID associated with the TxPduId

dle and Data Length (see [\[1,](#page-16-2) Specification of CAN Driver]).

c*()*

PduType structure where:

c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

*[SRS\\_Can\\_02003\)](#page-26-4)*

*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

[TxConfirmation\(\)](#page-106-2) call

supported and always set to 0)

PduTriggerTransmit = TRUE.c*()*

responsible to repeat the transmit request.

• sdu is set to the pointer provided as PduInfoPtr->SduDataPtr

Note: PduInfoPtr is a pointer to a [L-SDU](#page-14-3) user memory, *CAN Identifier*, [L-SDU](#page-14-3) han-

<span id="page-82-2"></span>**[SWS\_CANIF\_00243]** d[CanIf](#page-14-1) shall set the two most significant bits ('IDentifier Extension flag' (see [\[12,](#page-16-13) ISO 11898-1:2015]) and 'CAN FD flag') of the *CanId* ( PduInfoPtr->id) before [CanIf](#page-14-1) passes the predefined *CanId* to [CanDrv](#page-14-5) at call of Can\_Write() (see [\[1,](#page-16-2) Specification of CAN Driver], definition of Can\_IdType [SWS\_Can\_00416]). The *CanId* format type of each [CAN L-PDU](#page-14-4) can be configured by [CanIfTxPduCanIdType](#page-176-1), refer to [CanIfTxPduCanIdType](#page-176-1).c*[\(SRS\\_Can\\_01141\)](#page-26-2)*

<span id="page-82-4"></span>**[SWS\_CANIF\_00957]** d[CanIf\\_Transmit\(\)](#page-81-4) shall call CanXL\_Write() with the hardware transmit handle corresponding to the provided TxPduId and a CanXL\_-

• swPduHandle is set to the CanTxPduId used in the corresponding [CanIf\\_-](#page-106-2)

• XLParams is set to a pointer to a CanXL\_Params structure containing the PriorityId, Vcid, SduType, AcceptanceField, and Sec (the Sec element is currently not

**[SWS\_CANIF\_00882]** d[CanIf\\_Transmit\(\)](#page-81-4) shall accept a NULL pointer as PduInfoPtr->SduDataPtr, if the PDU is configured for triggered transmission: CanIfTx-

<span id="page-82-3"></span>**[SWS\_CANIF\_00162]** dIf the call of Can\_Write()/CanXL\_Write() returns E\_OK the transmit request service [CanIf\\_Transmit\(\)](#page-81-4) shall return E\_OK.c*[\(SRS\\_Can\\_01162,](#page-26-3)*

Note: If the call of Can\_Write()/CanXL\_Write() returns E\_NOT\_OK, then the transmit request service [CanIf\\_Transmit\(\)](#page-81-4) shall return E\_NOT\_OK. If the transmit request service [CanIf\\_Transmit\(\)](#page-81-4) returns E\_NOT\_OK, then the upper layer module is

<span id="page-82-0"></span>**[SWS\_CANIF\_00319]** dIf parameter TxPduId of [CanIf\\_Transmit\(\)](#page-81-4) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_INVALID\_TXPDUID to the Det\_ReportError service of the DET, when [CanIf\\_Transmit\(\)](#page-81-4) is called.c

<span id="page-82-1"></span>**[SWS\_CANIF\_00320]** dIf parameter PduInfoPtr of [CanIf\\_Transmit\(\)](#page-81-4) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_POINTER to

83 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

• length is set to the value provided as PduInfoPtr->SduLength

• sdu is set to the pointer provided as PduInfoPtr->SduDataPtr

the Det\_ReportError service of the DET module, when [CanIf\\_Transmit\(\)](#page-81-4) is

<span id="page-83-0"></span>**[SWS\_CANIF\_00893]** dWhen [CanIf\\_Transmit\(\)](#page-81-4) is called with PduInfoPtr->Sd-

• SduLength > 2048 if the container CanIfTxPduCfg->CanIfTxPduXL-

[CanIf](#page-14-1) shall report runtime error code CANIF\_E\_DATA\_LENGTH\_MISMATCH to the Det\_ReportRuntimeError() service of the *DET*.c*[\(SRS\\_Can\\_01162,](#page-26-3) [SRS\\_Can\\_-](#page-26-4)*

<span id="page-83-1"></span>**[SWS\_CANIF\_00940]** dWhen [CanIf\\_Transmit\(\)](#page-81-4) is called with PduInfoPtr->SduLength less than 1 and the container CanIfTxPduCfg->CanIfTxPduXLParams is existing which indicates a CAN XL frame, and SDU Type is configured to a value different from 03h (tunneled CAN 2.0/FD frame), [CanIf](#page-14-1) shall report runtime error code CANIF\_E\_DATA\_LENGTH\_MISMATCH to the Det\_ReportRuntimeError() service

Note: Besides static configured transmissions there are dynamic transmissions, too. Therefore, the valid data length is always passed by PduInfoPtr->SduLength. Furthermore, even the frame type might change via [CanIf\\_SetDynamicTxId\(\)](#page-89-4). [\[SWS\\_CANIF\\_00893\]](#page-83-0) ensures that not matching transmit requests can be detected

<span id="page-83-3"></span>**[SWS\_CANIF\_00894]** dWhen [CanIf\\_Transmit\(\)](#page-81-4) is called with PduInfoPtr->SduLength exceeding the length of the global PDU (see [ECUC\_EcuC\_00078]) referenced by TxPduId and CanIfTxPduTruncation is enabled, [CanIf](#page-14-1) shall transmit data up to the length of the global PDU (see [ECUC\_EcuC\_00078]) and discard the

**[SWS\_CANIF\_00900]** dWhen [CanIf\\_Transmit\(\)](#page-81-4) is called with PduInfoPtr->SduLength exceeding the length of the global PDU (see [ECUC\_EcuC\_00078]) referenced by TxPduId and CanIfTxPduTruncation is disabled, [CanIf](#page-14-1) shall report the runtime error CANIF\_E\_TXPDU\_LENGTH\_EXCEEDED and return E\_NOT\_OK with-

Note: During the call of [CanIf\\_Transmit\(\)](#page-81-4) the buffer of PduInfoPtr is controlled by [CanIf](#page-14-1) and this buffer should not be accessed for read/write from another call con-

<span id="page-83-2"></span>**[SWS\_CANIF\_00941]** dWhen [CanIf\\_Transmit](#page-81-4) is called and the container [CanI](#page-174-1)[fTxPduCfg](#page-174-1).[CanIfTxPduXLParams](#page-182-1) is existing which indicates a CAN XL frame, the CanXL\_Params passed to CanXL\_Write shall be composed as described in

84 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

text. After return of this call the ownership changes to the upper layer.

uLength exceeding the maximum length of the PDU referenced by TxPduId:

• SduLength > 8 if the Can\_IdType indicates a classic CAN frame

• SduLength > 64 if the Can\_IdType indicates a CAN FD frame

Params is existing which indicates a CAN XL frame

called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

of the *DET*.c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

*[02003\)](#page-26-4)*

via DET.

rest.c*()*

out further actions.c*()*

[\[SWS\\_CANIF\\_00938\]](#page-71-5) of the CAN XL parameters configured in [CanIfTxPduXL-](#page-182-1)[Params](#page-182-1), and those passed as MetaData via the ->MetaDataPtr.c*[\(SRS\\_Can\\_-](#page-26-4)*

As mentioned in [subsection](#page-71-0) [7.27.1,](#page-71-0) each CAN XL Param is either configured or passed

<span id="page-84-3"></span>**[SWS\_CANIF\_00942]** dFor a tunneled CAN 2.0/FD frame (SDU Type 03h) the CAN ID shall by transmitted in the Acceptance Field. The CAN ID is either configured with the parameters [CanIfTxPduCanId](#page-175-0) and [CanIfTxPduCanIdType](#page-176-1) or passed as

<span id="page-84-4"></span>**[SWS\_CANIF\_00943]** dWhen [CanIf\\_Transmit](#page-81-4) is called and CanXL\_Write is used for transmission the parameter PduInfo->sec shall be set to 0.c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

*Parameters (in)* CanIfRxSduId Receive L-SDU handle specifying the corresponding CAN L-SDU

*Parameters (out)* CanIfRxInfoPtr Contains the length (SduLength) of the received PDU, a pointer

*Description* This service provides the Data Length and the received data of the requested CanIfRxSduId to

**[SWS\_CANIF\_00324]** dThe function [CanIf\\_ReadRxPduData\(\)](#page-84-5) shall not accept a request and return E\_NOT\_OK, if the corresponding controller mode refrenced by ControllerId is different to CAN\_CS\_STARTED and the channel mode is in the receive

<span id="page-84-1"></span>**[SWS\_CANIF\_00325]** dIf parameter CanIfRxSduId of [CanIf\\_ReadRxPduData\(\)](#page-84-5) has an invalid value, e.g. not configured to be stored within [CanIf](#page-14-1) via [CanIfRxP](#page-187-1)[duReadData](#page-187-1), [CanIf](#page-14-1) shall report development error code CANIF\_E\_INVALID\_RX-PDUID to the Det\_ReportError service of the DET, when [CanIf\\_ReadRxPdu-](#page-84-5)

85 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Return value* Std\_ReturnType E\_OK: Request for L-SDU data has been accepted

related to this PDU.

ID and implicitly the CAN Driver instance as well as the

to a buffer (SduDataPtr) containing the PDU, and the MetaData

corresponding CAN controller device.

E\_NOT\_OK: No valid data has been received

<span id="page-84-2"></span>**[SWS\_CANIF\_00194] Definition of API function CanIf\_ReadRxPduData** d

*[02003\)](#page-26-4)*

via MetaData.

MetaData.c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

<span id="page-84-0"></span>**8.3.7 CanIf\_ReadRxPduData**

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* CanIf.h

path online.c*()*

c*[\(SRS\\_Can\\_01125,](#page-25-13) [SRS\\_Can\\_01129\)](#page-26-9)*

[Data\(\)](#page-84-5) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanIf\_ReadRxPduData

)

*Syntax* Std\_ReturnType CanIf\_ReadRxPduData (

the calling upper layer.

<span id="page-84-5"></span>PduIdType CanIfRxSduId, PduInfoType\* CanIfRxInfoPtr

<span id="page-85-1"></span>**[SWS\_CANIF\_00326]** dIf parameter CanIfRxInfoPtr of [CanIf\\_ReadRxPduData](#page-84-5) [\(\)](#page-84-5) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_- PARAM\_POINTER to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00329]** d[CanIf\\_ReadRxPduData\(\)](#page-84-5) shall not be used for CanIfRxS-

Note: During the call of [CanIf\\_ReadRxPduData\(\)](#page-84-5) the buffer of CanIfRxInfoPtr is controlled by [CanIf](#page-14-1) and this buffer should not be accessed for read/write from another

**[SWS\_CANIF\_00330]** dConfiguration of [CanIf\\_ReadRxPduData\(\)](#page-84-5): This API can be enabled or disabled at pre-compile time configuration by the configuration parameter

duId, which are defined to receive multiple CAN-Ids (range reception).c*()*

call context. After return of this call the ownership changes to the upper layer.

<span id="page-85-3"></span>**[SWS\_CANIF\_00202] Definition of API function CanIf\_ReadTxNotifStatus** d

*Parameters (in)* CanIfTxSduId L-SDU handle to be transmitted. This handle specifies the

*Return value* [CanIf\\_NotifStatusType](#page-77-5) Current confirmation status of the corresponding CAN Tx L-PDU. *Description* This service returns the confirmation status (confirmation occurred or not) of a specific static or dynamic CAN Tx L-PDU, requested by the CanIfTxSduId.

Note: This function notifies the upper layer about any transmit confirmation event to

<span id="page-85-5"></span>**[SWS\_CANIF\_00393]** dIf configuration parameters [CanIfPublicReadTxPduNoti](#page-165-1)[fyStatusApi](#page-165-1) and [CanIfTxPduReadNotifyStatus](#page-177-0) for the transmitted [L-SDU](#page-14-3) are set to TRUE, and if [CanIf\\_ReadTxNotifStatus\(\)](#page-85-4) is called, the [CanIf](#page-14-1) shall reset

<span id="page-85-2"></span>**[SWS\_CANIF\_00331]** dIf parameter CanIfTxSduId of [CanIf\\_ReadTxNotifSta](#page-85-4)[tus\(\)](#page-85-4) is out of range or if no status information was configured for this CAN Tx [L-SDU](#page-14-3), [CanIf](#page-14-1) shall report development error code CANIF\_E\_INVALID\_TXPDUID to

86 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

corresponding CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller device.

*Syntax* [CanIf\\_NotifStatusType](#page-77-5) CanIf\_ReadTxNotifStatus ( PduIdType CanIfTxSduId

[CanIf\\_ReadRxPduData\(\)](#page-84-5) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

[CanIfPublicReadRxPduDataApi](#page-165-0).c*()*

*Service Name* CanIf\_ReadTxNotifStatus

<span id="page-85-4"></span>)

<span id="page-85-0"></span>**8.3.8 CanIf\_ReadTxNotifStatus**

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

the corresponding requested [L-SDU](#page-14-3).

the notification status for the transmitted [L-SDU](#page-14-3).c*()*

c*[\(SRS\\_Can\\_01130\)](#page-26-10)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

the Det\_ReportError service of the DET when [CanIf\\_ReadTxNotifStatus](#page-85-4)

**[SWS\_CANIF\_00335]** dConfiguration of CanIf\_ReadTxNotifyStatus(): This API can be enabled or disabled at pre-compile time configuration globally by the parameter

<span id="page-86-2"></span>**[SWS\_CANIF\_00230] Definition of API function CanIf\_ReadRxNotifStatus** d

*Parameters (in)* CanIfRxSduId Receive L-SDU handle specifying the corresponding CAN L-SDU

*Return value* [CanIf\\_NotifStatusType](#page-77-5) Current indication status of the corresponding CAN Rx L-PDU. *Description* This service returns the indication status (indication occurred or not) of a specific CAN Rx

Note: This function notifies the upper layer about any receive indication event to the

<span id="page-86-4"></span>**[SWS\_CANIF\_00394]** dIf configuration parameters [CanIfPublicReadRxPduNoti](#page-165-2)[fyStatusApi](#page-165-2) and [CanIfRxPduReadNotifyStatus](#page-187-2) are set to TRUE, and if [CanIf\\_ReadRxNotifStatus\(\)](#page-86-3) is called, then [CanIf](#page-14-1) shall reset the notification sta-

<span id="page-86-1"></span>**[SWS\_CANIF\_00336]** dIf parameter CanIfRxSduId of [CanIf\\_ReadRxNotifSta](#page-86-3)[tus\(\)](#page-86-3) is out of range or if status for CanRxPduId was requested whereas [CanIfRx-](#page-187-1)[PduReadData](#page-187-1) is disabled or if no status information was configured for this CAN Rx [L-SDU](#page-14-3), [CanIf](#page-14-1) shall report development error code CANIF\_E\_INVALID\_RXPDUID to the Det\_ReportError service of the DET, when [CanIf\\_ReadRxNotifStatus](#page-86-3)

Note: The function [CanIf\\_ReadRxNotifStatus\(\)](#page-86-3) must not be used for CanI-

87 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

fRxSduIds, which are defined to receive multiple CAN-Ids (range reception).

ID and implicitly the CAN Driver instance as well as the

corresponding CAN controller device.

*Syntax* [CanIf\\_NotifStatusType](#page-77-5) CanIf\_ReadRxNotifStatus ( PduIdType CanIfRxSduId

L-PDU, requested by the CanIfRxSduId.

[\(\)](#page-85-4) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

<span id="page-86-0"></span>**8.3.9 CanIf\_ReadRxNotifStatus**

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

c*[\(SRS\\_Can\\_01130,](#page-26-10) [SRS\\_Can\\_01131\)](#page-26-11)*

corresponding requested [L-SDU](#page-14-3).

tus for the received [L-SDU](#page-14-3).c*()*

[\(\)](#page-86-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanIf\_ReadRxNotifStatus

<span id="page-86-3"></span>)

[CanIfPublicReadTxPduNotifyStatusApi](#page-165-1).c*()*

**[SWS\_CANIF\_00340]** dConfiguration of [CanIf\\_ReadRxNotifStatus\(\)](#page-86-3): This API can be enabled or disabled at pre-compile time configuration globally by the parameter

<span id="page-87-4"></span>**[SWS\_CANIF\_00008] Definition of API function CanIf\_SetPduMode** d

[CanIf\\_PduModeType](#page-76-1) PduModeRequest

ControllerId All PDUs of the own ECU connected to the corresponding CanIf

addressed.

PduModeRequest Requested PDU mode change

*Description* This service sets the requested mode at the L-PDUs of a predefined logical PDU channel.

Note: The channel parameter denoting the predefined logical PDU channel can be

<span id="page-87-1"></span>**[SWS\_CANIF\_00341]** dIf [CanIf\\_SetPduMode\(\)](#page-87-3) is called with invalid ControllerId, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_CONTROL-LERID to the Det\_ReportError service of the DET module.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

<span id="page-87-2"></span>**[SWS\_CANIF\_00860]** dIf [CanIf\\_SetPduMode\(\)](#page-87-3) is called with invalid PduModeRequest, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_PDU\_MODE

<span id="page-87-5"></span>**[SWS\_CANIF\_00874]** dThe service [CanIf\\_SetPduMode\(\)](#page-87-3) shall not accept any request and shall return E\_NOT\_OK, if the controller mode referenced by ControllerId

88 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

to the Det\_ReportError service of the *DET* module.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

*Return value* Std\_ReturnType E\_OK: Request for mode transition has been accepted.

derived from parameter ControllerId of function [CanIf\\_SetPduMode\(\)](#page-87-3).

ControllerId, which is assigned to a physical CAN controller are

E\_NOT\_OK: Request for mode transition has not been accepted.

[CanIfPublicReadRxPduNotifyStatusApi](#page-165-2).c*()*

*Syntax* Std\_ReturnType CanIf\_SetPduMode (

<span id="page-87-3"></span>uint8 ControllerId,

<span id="page-87-0"></span>**8.3.10 CanIf\_SetPduMode**

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

is not in state CAN\_CS\_STARTED.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanIf\_SetPduMode

)

ControllerId, which is assigned to a physical CAN controller are

E\_NOT\_OK: PDU mode request has not been accepted

<span id="page-88-0"></span>**8.3.11 CanIf\_GetPduMode**

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Available via* CanIf.h

<span id="page-88-1"></span>**8.3.12 CanIf\_GetVersionInfo**

*Service ID [hex]* 0x0b

*Return value* None

*Available via* CanIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* CanIf\_GetVersionInfo

*Syntax* void CanIf\_GetVersionInfo (

)

c*()*

*Sync/Async* Synchronous

*Service Name* CanIf\_GetPduMode

)

*Reentrancy* Reentrant (Not for the same channel)

*Syntax* Std\_ReturnType CanIf\_GetPduMode (

<span id="page-88-5"></span>uint8 ControllerId,

**[SWS\_CANIF\_00009] Definition of API function CanIf\_GetPduMode** d

[CanIf\\_PduModeType\\*](#page-76-1) PduModePtr

*Return value* Std\_ReturnType E\_OK: PDU mode request has been accepted

*Description* This service reports the current mode of a requested PDU channel.

ReportError service of the DET module.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

<span id="page-88-4"></span>**[SWS\_CANIF\_00158] Definition of API function CanIf\_GetVersionInfo** d

<span id="page-88-6"></span>Std\_VersionInfoType\* VersionInfo

*Description* This service returns the version information of the called CAN Interface module.

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

89 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Parameters (in)* ControllerId All PDUs of the own ECU connected to the corresponding CanIf

*Parameters (out)* PduModePtr Pointer to a memory location, where the current mode of the

<span id="page-88-2"></span>**[SWS\_CANIF\_00346]** dIf [CanIf\\_GetPduMode\(\)](#page-88-5) is called with invalid ControllerId, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_CONTROL-LERID to the Det\_ReportError service of the DET module.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

<span id="page-88-3"></span>**[SWS\_CANIF\_00657]** dIf [CanIf\\_GetPduMode\(\)](#page-88-5) is called with invalid PduModePtr, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_-

addressed.

logical PDU channel will be stored.

c*[\(SRS\\_BSW\\_00407,](#page-25-14) [SRS\\_BSW\\_00411\)](#page-25-15)*

<span id="page-89-5"></span>**[SWS\_CANIF\_00189] Definition of API function CanIf\_SetDynamicTxId** d

*Description* This service reconfigures the corresponding CAN identifier of the requested CAN L-PDU.

Note: [CanIf\\_SetDynamicTxId\(\)](#page-89-4) may be interrupted by [CanIf\\_Transmit\(\)](#page-81-4) called by several modules in the communication stack. Therefore precautions for

<span id="page-89-3"></span>**[SWS\_CANIF\_00944]** dIf parameter CanIfTxSduId of [CanIf\\_SetDynamicTxId\(\)](#page-89-4) refers to a CanIfTxPduCfg with CanIfTxPduXLParams, [CanIf](#page-14-1) shall report development error code CANIF\_E\_INVALID\_TXPDUID to the Det\_ReportError service of the DET module, when [CanIf\\_SetDynamicTxId\(\)](#page-89-4) is called.c*[\(SRS\\_Can\\_-](#page-26-4)*

<span id="page-89-1"></span>**[SWS\_CANIF\_00352]** dIf parameter CanIfTxSduId of [CanIf\\_SetDynamicTxId](#page-89-4) [\(\)](#page-89-4) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_IN-VALID\_TXPDUID to the Det\_ReportError service of the DET module, when

<span id="page-89-2"></span>**[SWS\_CANIF\_00353]** dIf parameter CanId of [CanIf\\_SetDynamicTxId\(\)](#page-89-4) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_CANID to the Det\_ReportError service of the DET module, when [CanIf\\_SetDynamic-](#page-89-4)

**[SWS\_CANIF\_00355]** dIf [CanIf](#page-14-1) was not initialized before calling [CanIf\\_SetDynam](#page-89-4)[icTxId\(\)](#page-89-4), then the function [CanIf\\_SetDynamicTxId\(\)](#page-89-4) shall not execute a recon-

90 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIfTxSduId L-SDU handle to be transmitted. This handle specifies the

CanId Standard/Extended CAN ID of CAN L-SDU that shall be

corresponding CAN L-SDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller device.

transmitted as FD or conventional CAN frame.

<span id="page-89-4"></span>PduIdType CanIfTxSduId, Can\_IdType CanId

<span id="page-89-0"></span>**8.3.13 CanIf\_SetDynamicTxId**

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

*Parameters (in)*

c*()*

*[02003\)](#page-26-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanIf\_SetDynamicTxId

*Syntax* void CanIf\_SetDynamicTxId (

preventing inconsistency need to be considered.

[TxId\(\)](#page-89-4) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

figuration of Tx CanId.c*()*

[CanIf\\_SetDynamicTxId\(\)](#page-89-4) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

)

**[SWS\_CANIF\_00357]** dConfiguration of [CanIf\\_SetDynamicTxId\(\)](#page-89-4): This function shall be pre compile time configurable On/Off by the configuration parameter [CanIf-](#page-166-2)

<span id="page-90-2"></span>**[SWS\_CANIF\_00287] Definition of API function CanIf\_SetTrcvMode** d

CanTrcv\_TrcvModeType TransceiverMode

TransceiverMode Requested mode transition

*Return value* Std\_ReturnType E\_OK: Transceiver mode request has been accepted.

corresponding CAN Transceiver Driver service.

Note: The parameters of the service CanTrcv\_SetOpMode() are of type:

• OpMode: CanTrcv\_TrcvModeType(desired operation mode)

*Description* This service changes the operation mode of the tansceiver TransceiverId, via calling the

Note: For more details, please refer to the [\[2,](#page-16-3) Specification of CAN Transceiver Driver].

**[SWS\_CANIF\_00358]** dThe function [CanIf\\_SetTrcvMode\(\)](#page-90-1) shall call the function CanTrcv\_SetOpMode(Transceiver, OpMode) on the corresponding requested

• Transceiver: uint8 (Transceiver to which function call has to be applied)

<span id="page-90-3"></span>**[SWS\_CANIF\_00538]** dIf parameter TransceiverId of [CanIf\\_SetTrcvMode\(\)](#page-90-1) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_- TRCV to the Det\_ReportError service of the DET, when [CanIf\\_SetTrcvMode](#page-90-1)

Note: The mode of a transceiver can only be changed to CANTRCV\_TRCVMODE\_- STANDBY, when the former mode of the transceiver has been CANTRCV\_TRCVMODE\_-

91 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

TransceiverId Abstracted CanIf TransceiverId, which is assigned to a CAN

transceiver, which is requested for mode transition

E\_NOT\_OK: Transceiver mode request has not been accepted.

[PublicSetDynamicTxIdApi](#page-166-2).c*()*

*Service Name* CanIf\_SetTrcvMode

)

*Syntax* Std\_ReturnType CanIf\_SetTrcvMode (

<span id="page-90-1"></span>uint8 TransceiverId,

<span id="page-90-0"></span>**8.3.14 CanIf\_SetTrcvMode**

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

CAN Transceiver Driver module.c*()*

[\(\)](#page-90-1) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

(see [\[2,](#page-16-3) Specification of CAN Transceiver Driver])

NORMAL (see [\[2\]](#page-16-3)). But this is not checked by the CanIf.

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

Note: The mode of a transceiver can only be changed to CANTRCV\_TRCVMODE\_- SLEEP, when the former mode of the transceiver has been CANTRCV\_TRCVMODE\_-

<span id="page-91-1"></span>**[SWS\_CANIF\_00648]** dIf parameter TransceiverMode of [CanIf\\_SetTrcvMode\(\)](#page-90-1) has an invalid value (not CANTRCV\_TRCVMODE\_STANDBY, CANTRCV\_TRCVMODE\_- SLEEP or CANTRCV\_TRCVMODE\_NORMAL), the CanIf shall report development error code CANIF\_E\_PARAM\_TRCVMODE to the Det\_ReportError service of the DET

Note: The function [CanIf\\_SetTrcvMode\(\)](#page-90-1) should be applicable to all CAN transceivers with all values of TransceiverMode independent, if the transceiver hardware supports these modes or not. This is to ease up the view of the CanIf to the

**[SWS\_CANIF\_00362]** dConfiguration of [CanIf\\_SetTrcvMode\(\)](#page-90-1): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-208-2) and [CanIfTrcvDrvCfg](#page-207-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class the API shall

module, when [CanIf\\_SetTrcvMode\(\)](#page-90-1) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

**[SWS\_CANIF\_00288] Definition of API function CanIf\_GetTrcvMode** d

CanTrcv\_TrcvModeType\* TransceiverModePtr

*Parameters (in)* TransceiverId Abstracted CanIf TransceiverId, which is assigned to a CAN

*Parameters (out)* TransceiverModePtr Requested mode of requested network the Transceiver is

*Description* This function invokes CanTrcv\_GetOpMode and updates the parameter TransceiverModePtr

Note: For more details, please refer to the [\[2,](#page-16-3) Specification of CAN Transceiver Driver].

**[SWS\_CANIF\_00363]** dThe function [CanIf\\_GetTrcvMode\(\)](#page-91-2) shall call the function CanTrcv\_GetOpMode(Transceiver, OpMode) on the corresponding requested

92 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Return value* Std\_ReturnType E\_OK: Transceiver mode request has been accepted.

with the value OpMode provided by CanTrcv.

connected to.

transceiver, which is requested for current operation mode.

E\_NOT\_OK: Transceiver mode request has not been accepted.

STANDBY (see [\[2\]](#page-16-3)). But this is not checked by the CanIf.

assigned physical CAN channel.

return with E\_NOT\_OK.c*()*

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Available via* CanIf.h

CAN Transceiver Driver module.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-91-0"></span>**8.3.15 CanIf\_GetTrcvMode**

*Service Name* CanIf\_GetTrcvMode

)

*Syntax* Std\_ReturnType CanIf\_GetTrcvMode (

<span id="page-91-2"></span>uint8 TransceiverId,

Note: The parameters of the function CanTrcv\_GetOpMode are of type:

• OpMode: CanTrcv\_TrcvModeType (desired operation mode)

(see [\[2,](#page-16-3) Specification of CAN Transceiver Driver])

[CanIf\\_GetTrcvMode\(\)](#page-91-2) was called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

*Syntax* Std\_ReturnType CanIf\_GetTrcvWakeupReason ( uint8 TransceiverId,

[cvMode\(\)](#page-91-2) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

<span id="page-92-0"></span>**8.3.16 CanIf\_GetTrcvWakeupReason**

*Service Name* CanIf\_GetTrcvWakeupReason

)

return with E\_NOT\_OK.c*()*

*Service ID [hex]* 0x0f

*Parameters (inout)* None

*Available via* CanIf.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

• Transceiver: uint8 (Transceiver to which API call has to be applied)

<span id="page-92-1"></span>**[SWS\_CANIF\_00364]** dIf parameter TransceiverId of [CanIf\\_GetTrcvMode\(\)](#page-91-2) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_- TRCV to the Det\_ReportError service of the DET module, when [CanIf\\_GetTr-](#page-91-2)

<span id="page-92-2"></span>**[SWS\_CANIF\_00650]** dIf parameter TransceiverModePtr of [CanIf\\_GetTrcv-](#page-91-2)[Mode\(\)](#page-91-2) has an invalid value, the CanIf shall report development error code CANIF\_- E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00367]** dConfiguration of [CanIf\\_GetTrcvMode\(\)](#page-91-2): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-208-2) and [CanIfTrcvDrvCfg](#page-207-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class the API shall

**[SWS\_CANIF\_00289] Definition of API function CanIf\_GetTrcvWakeupReason** d

<span id="page-92-3"></span>CanTrcv\_TrcvWakeupReasonType\* TrcvWuReasonPtr

*Parameters (in)* TransceiverId Abstracted CanIf TransceiverId, which is assigned to a CAN

*Parameters (out)* TrcvWuReasonPtr provided pointer to where the requested transceiver wake up

corresponding CAN Transceiver Driver service.

*Return value* Std\_ReturnType E\_OK: Transceiver wake up reason request has been accepted.

accepted. *Description* This service returns the reason for the wake up of the transceiver TransceiverId, via calling the

93 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

reason shall be returned

transceiver, which is requested for wake up reason.

E\_NOT\_OK: Transceiver wake up reason request has not been

Note: The ability to detect and differentiate the possible wake up reasons depends strongly on the CAN transceiver hardware. For more details, please refer to the [\[2,](#page-16-3)

**[SWS\_CANIF\_00368]** dThe function [CanIf\\_GetTrcvWakeupReason\(\)](#page-92-3) shall call CanTrcv\_GetBusWuReason(Transceiver, Reason) on the corresponding re-

Note: The parameters of the function CanTrcv\_GetBusWuReason() are of type:

• Transceiver: uint8 (Transceiver to which API call has to be applied)

when [CanIf\\_GetTrcvWakeupReason\(\)](#page-92-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

ule, when [CanIf\\_GetTrcvWakeupReason\(\)](#page-92-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

<span id="page-93-0"></span>**[SWS\_CANIF\_00537]** dIf parameter TransceiverId of [CanIf\\_GetTrcvWake](#page-92-3)[upReason\(\)](#page-92-3) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET module,

<span id="page-93-1"></span>**[SWS\_CANIF\_00649]** dIf parameter TrcvWuReasonPtr of [CanIf\\_GetTrcvWake](#page-92-3)[upReason\(\)](#page-92-3) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET mod-

Note: Please be aware, that if more than one network is available, each network may report a different wake-up reason. E.g. if an ECU uses CAN, a wake-up by CAN may occur and the incoming data may cause an internal wake-up for another CAN network.

The service [CanIf\\_GetTrcvWakeupReason\(\)](#page-92-3) has a "per network" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver controls the power supply and the other is just powered or unpowered. Then one may be able to return CANIF\_TRCV\_WU\_POWER\_ON, whereas the other may state e.g. CANIF\_TRCV\_WU\_RESET. It is up to the calling module to decide,

**[SWS\_CANIF\_00371]** dConfiguration of [CanIf\\_GetTrcvWakeupReason\(\)](#page-92-3): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-208-2) and [CanIfTrcvDrvCfg](#page-207-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB

94 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Specification of CAN Transceiver Driver].

• Reason: CanTrcv\_TrcvWakeupReasonType

(see [\[2,](#page-16-3) Specification of CAN Transceiver Driver])

how to handle the wake-up information.

class the API shall return with E\_NOT\_OK.c*()*

quested [CanTrcv](#page-14-14).c*()*

<span id="page-94-0"></span>**8.3.17 CanIf\_SetTrcvWakeupMode**

*Service Name* CanIf\_SetTrcvWakeupMode

)

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

sponding requested [CanTrcv](#page-14-14).c*()*

CAN Transceiver Driver])

CANIF\_TRCV\_WU\_ENABLE:

CANIF\_TRCV\_WU\_DISABLE:

(see [\[2,](#page-16-3) Specification of CAN Transceiver Driver])

cvWakeupMode() (depending on the implementation).

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanIf\_SetTrcvWakeupMode ( uint8 TransceiverId,

*Description* This function shall call CanTrcv\_SetTrcvWakeupMode.

**[SWS\_CANIF\_00290] Definition of API function CanIf\_SetTrcvWakeupMode** d

<span id="page-94-1"></span>CanTrcv\_TrcvWakeupModeType TrcvWakeupMode

transition.

*Return value* Std\_ReturnType E\_OK: Will be returned, if the wake up notifications state has been

Note: For more details, please refer to [\[2,](#page-16-3) Specification of CAN Transceiver Driver].

Info: The parameters of the function CanTrcv\_SetWakeupMode() are of type:

• Transceiver: uint8 (Transceiver to which API call has to be applied)

transceiver wake-up mode, which is requested in parameter TrcvWakeupMode.

Note: The following three paragraphs are already described in the Specification of CanTrcv (see [\[2\]](#page-16-3)). They describe the behavior of a [CanTrcv](#page-14-14) in the respective

If the [CanTrcv](#page-14-14) has a stored wake-up event pending for the addressed CanNetwork, the notification is executed within or immediately after the function CanTrcv\_SetTr-

No notifications for wake-up events for the addressed CanNetwork are passed through the [CanTrcv](#page-14-14). The transceiver device and the underlying communication driver

95 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**[SWS\_CANIF\_00372]** dThe function [CanIf\\_SetTrcvWakeupMode\(\)](#page-94-1) shall call CanTrcv\_SetWakeupMode(Transceiver, TrcvWakeupMode) on the corre-

• TrcvWakeupMode: CanTrcv\_TrcvWakeupModeType (see [\[2,](#page-16-3) Specification of

TrcvWakeupMode Requested transceiver wake up notification mode

TransceiverId Abstracted CanIf TransceiverId, which is assigned to a CAN

changed to the requested mode.

The previous state has not been changed.

transceiver, which is requested for wake up notification mode

E\_NOT\_OK: Will be returned, if the wake up notifications state change has failed or the parameter is out of the allowed range.

has to buffer detected wake-up events and raise the event(s), when the wake-up noti-

If notification of wake-up events is disabled (see description of mode CANIF\_- TRCV\_WU\_DISABLE), detected wake-up events are buffered. Calling [CanIf\\_Set-](#page-94-1)[TrcvWakeupMode\(\)](#page-94-1) with parameter CANIF\_TRCV\_WU\_CLEAR clears these bufferd events. Clearing of wake-up events has to be used, when the wake-up notification is disabled to clear all stored wake-up events under control of the higher layers of the

<span id="page-95-1"></span>**[SWS\_CANIF\_00535]** dIf parameter TransceiverId of [CanIf\\_SetTrcvWakeup-](#page-94-1)[Mode\(\)](#page-94-1) has an invalid value, the CanIf shall report development error code CANIF\_- E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when

<span id="page-95-2"></span>**[SWS\_CANIF\_00536]** dIf parameter TrcvWakeupMode of [CanIf\\_SetTrcvWakeup-](#page-94-1)[Mode\(\)](#page-94-1) has an invalid value, the CanIf shall report development error code CANIF\_- E\_PARAM\_TRCVWAKEUPMODE to the Det\_ReportError service of the DET mod-

**[SWS\_CANIF\_00373]** dConfiguration of [CanIf\\_SetTrcvWakeupMode\(\)](#page-94-1): The number of supported transceiver types for each network is set up in the configuration phase (see [CanIfTrcvCfg](#page-208-2) and [CanIfTrcvDrvCfg](#page-207-1)). If no transceiver is used, this function may be omitted. Therefore, if no transceiver is configured in LT or PB class the API

ule, when [CanIf\\_SetTrcvWakeupMode\(\)](#page-94-1) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

**[SWS\_CANIF\_00219] Definition of API function CanIf\_CheckWakeup** d

<span id="page-95-3"></span>EcuM\_WakeupSourceType WakeupSource

*Parameters (in)* WakeupSource Source device, which initiated the wake up event: CAN controller

*Return value* Std\_ReturnType E\_OK: Will be returned, if the check wake up request has been accepted

5

96 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

or CAN transceiver

not been accepted

E\_NOT\_OK: Will be returned, if the check wake up request has

[CanIf\\_SetTrcvWakeupMode\(\)](#page-94-1) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

fication is enabled again.

CANIF\_TRCV\_WU\_CLEAR:

shall return with E\_NOT\_OK.c*()*

<span id="page-95-0"></span>**8.3.18 CanIf\_CheckWakeup**

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service Name* CanIf\_CheckWakeup

)

*Syntax* Std\_ReturnType CanIf\_CheckWakeup (

[CanTrcv](#page-14-14).

4 *Description* This service checks, whether an underlying CAN driver or a CAN transceiver driver already

<span id="page-96-1"></span>**[SWS\_CANIF\_00398]** dIf parameter WakeupSource of [CanIf\\_CheckWakeup\(\)](#page-95-3) has an invalid value, CanIf shall report development error code CANIF\_E\_PARAM\_WAKE-UPSOURCE to the Det\_ReportError service of the DET, when [CanIf\\_Check-](#page-95-3)

Note: The call context of [CanIf\\_CheckWakeup\(\)](#page-95-3) is either on interrupt level (interrupt

**[SWS\_CANIF\_00178] Definition of API function CanIf\_CheckValidation** d

<span id="page-96-3"></span>EcuM\_WakeupSourceType WakeupSource

*Parameters (in)* WakeupSource Source device which initiated the wake-up event and which has to

*Return value* Std\_ReturnType E\_OK: Will be returned, if the check validation request has been accepted.

<span id="page-96-2"></span>**[SWS\_CANIF\_00404]** dIf parameter WakeupSource of [CanIf\\_CheckValidation](#page-96-3) [\(\)](#page-96-3) has an invalid value, the CanIf shall report development error code CANIF\_E\_- PARAM\_WAKEUPSOURCE to the Det\_ReportError service of the DET module,

Note: The call context of [CanIf\\_CheckValidation\(\)](#page-96-3) is either on interrupt level

97 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

not been accepted.

be validated: CAN controller or CAN transceiver

E\_NOT\_OK: Will be returned, if the check validation request has

signals a wakeup event.

*Available via* CanIf.h

Note: *Integration Code* calls this function

[Wakeup\(\)](#page-95-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

mode) or on task level (polling mode).

*Service Name* CanIf\_CheckValidation

)

*Syntax* Std\_ReturnType CanIf\_CheckValidation (

*Description* This service is performed to validate a previous wakeup event.

when [CanIf\\_CheckValidation\(\)](#page-96-3) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

<span id="page-96-0"></span>**8.3.19 CanIf\_CheckValidation**

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

Note: *Integration Code* calls this function

(interrupt mode) or on task level (polling mode).

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

Caveat: The corresponding CAN controller and transceiver must be switched on via CanTrcv\_SetOpMode(Transceiver, CANTRCV\_TRCVMODE\_NORMAL) and Can\_SetControllerMode(Controller, CAN\_CS\_STARTED) and the corre-

**[SWS\_CANIF\_00408]** dConfiguration of [CanIf\\_CheckValidation\(\)](#page-96-3): If no validation is needed, this API can be omitted by disabling of [CanIfPublicWakeupCheck-](#page-167-0)

**[SWS\_CANIF\_00734] Definition of API function CanIf\_GetTxConfirmationState** d

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Return value* [CanIf\\_NotifStatusType](#page-77-5) Combined TX confirmation status for all TX PDUs of the CAN controller *Description* This service reports, if any TX confirmation has been done for the whole CAN controller since

**[SWS\_CANIF\_00736]** dIf parameter ControllerId of [CanIf\\_GetTxConfirma](#page-97-1)[tionState\(\)](#page-97-1) has an invalid value, the CanIf shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET

Note: The call context of [CanIf\\_GetTxConfirmationState\(\)](#page-97-1) is on task level

**[SWS\_CANIF\_00738]** dConfiguration of [CanIf\\_GetTxConfirmationState\(\)](#page-97-1): If BusOff Recovery of CanSm doesn't need the status of the Tx confirmations (see [\[SWS\\_CANIF\\_00740\]](#page-46-4)), this API can be omitted by disabling of [CanIfPublic-](#page-166-1)

98 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-97-1"></span>controller

*Syntax* [CanIf\\_NotifStatusType](#page-77-5) CanIf\_GetTxConfirmationState (

uint8 ControllerId

the last CAN controller start.

module, when [CanIf\\_GetTxConfirmationState\(\)](#page-97-1) is called.c*()*

sponding mode indications must have been called.

<span id="page-97-0"></span>**8.3.20 CanIf\_GetTxConfirmationState**

*Service Name* CanIf\_GetTxConfirmationState

)

*Reentrancy* Reentrant (Not for the same controller)

[ValidSupport](#page-167-0).c*()*

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

[TxConfirmPollingSupport](#page-166-1).c*()*

c*()*

(polling mode).

*Sync/Async* Synchronous

<span id="page-98-0"></span>**8.3.21 CanIf\_ClearTrcvWufFlag**

*Service ID [hex]* 0x1e

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

c*()*

[nEnable](#page-166-3).c*()*

*Sync/Async* Asynchronous

*Service Name* CanIf\_ClearTrcvWufFlag

<span id="page-98-2"></span>)

*Reentrancy* Reentrant for different CAN transceivers

CanTrcv\_ClearTrcvWufFlag() shall be called.c*()*

[CanIf\\_ClearTrcvWufFlag\(\)](#page-98-2) is caled.c*()*

<span id="page-98-1"></span>**8.3.22 CanIf\_CheckTrcvWakeFlag**

*Service Name* CanIf\_CheckTrcvWakeFlag

*Service ID [hex]* 0x1f

*Parameters (inout)* None

*Sync/Async* Asynchronous

<span id="page-98-3"></span>)

*Reentrancy* Reentrant for different CAN transceivers

*Syntax* Std\_ReturnType CanIf\_CheckTrcvWakeFlag ( uint8 TransceiverId

*Syntax* Std\_ReturnType CanIf\_ClearTrcvWufFlag ( uint8 TransceiverId

*Return value* Std\_ReturnType E\_OK: Request has been accepted

**[SWS\_CANIF\_00760] Definition of API function CanIf\_ClearTrcvWufFlag** d

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to the designated

**[SWS\_CANIF\_00766]** dWithin [CanIf\\_ClearTrcvWufFlag\(\)](#page-98-2) the function

**[SWS\_CANIF\_00769]** dIf parameter TransceiverId of [CanIf\\_ClearTrcvWuf-](#page-98-2)[Flag\(\)](#page-98-2) has an invalid value, the CanIf shall report development error code CANIF\_- E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when

<span id="page-98-4"></span>**[SWS\_CANIF\_00771]** dConfiguration of [CanIf\\_ClearTrcvWufFlag\(\)](#page-98-2): Whether the CanIf supports this function shall be pre compile time configurable On/Off by the configuration parameter [CanIfPublicPnSupport](#page-164-1) and [CanIfPublicTrcvP-](#page-166-3)

**[SWS\_CANIF\_00761] Definition of API function CanIf\_CheckTrcvWakeFlag** d

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to the designated

5

99 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CAN transceiver.

*Description* Requests the CanIf module to clear the WUF flag of the designated CAN transceiver.

CAN transceiver.

E\_NOT\_OK: Request has not been accepted

4

**[SWS\_CANIF\_00765]** dWithin [CanIf\\_CheckTrcvWakeFlag\(\)](#page-98-3) the function

**[SWS\_CANIF\_00770]** dIf parameter TransceiverId of [CanIf\\_CheckTrcvWake-](#page-98-3)[Flag\(\)](#page-98-3) has an invalid value, the CanIf shall report development error code CANIF\_- E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when

<span id="page-99-2"></span>**[SWS\_CANIF\_00813]** dConfiguration of [CanIf\\_CheckTrcvWakeFlag\(\)](#page-98-3): Whether the CanIf supports this function shall be pre compile time configurable On/Off by the configuration parameter [CanIfPublicPnSupport](#page-164-1) and [CanIfPublicTrcvP-](#page-166-3)

**[SWS\_CANIF\_00867] Definition of API function CanIf\_SetBaudrate** d

*Reentrancy* Reentrant for different ControllerIds. Non reentrant for the same ControllerId.

*Return value* Std\_ReturnType E\_OK: Service request accepted, setting of (new) baud rate started

*Description* This service shall set the baud rate configuration of the CAN controller. Depending on

necessary baud rate modifications the controller might have to reset.

100 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

ControllerId Abstract CanIf ControllerId which is assigned to a CAN controller, whose baud rate shall be set.

E\_NOT\_OK: Service request not accepted

BaudRateConfigID references a baud rate configuration by ID (see CanController

BaudRateConfigID)

*Description* Requests the CanIf module to check the Wake flag of the designated CAN transceiver.

E\_NOT\_OK: Request has not been accepted

*Return value* Std\_ReturnType E\_OK: Request has been accepted

CanTrcv\_CheckWakeFlag() shall be called.c*()*

[CanIf\\_CheckTrcvWakeFlag\(\)](#page-98-3) is caled.c*()*

*Parameters (out)* None

*Available via* CanIf.h

c*()*

[nEnable](#page-166-3).c*()*

<span id="page-99-0"></span>**8.3.23 CanIf\_SetBaudrate**

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Service Name* CanIf\_SetBaudrate

)

*Syntax* Std\_ReturnType CanIf\_SetBaudrate (

<span id="page-99-1"></span>uint8 ControllerId, uint16 BaudRateConfigID

**[SWS\_CANIF\_00868]** dThe service [CanIf\\_SetBaudrate\(\)](#page-99-1) shall call Can\_- SetBaudrate(Controller, BaudRateConfigID) for the requested [CAN Con-](#page-14-2)

<span id="page-100-1"></span>**[SWS\_CANIF\_00869]** dIf [CanIf\\_SetBaudrate\(\)](#page-99-1) is called with invalid ControllerId, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_CONTROL-LERID to the Det\_ReportError service of the DET module.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

Note: The parameter BaudRateConfigID of [CanIf\\_SetBaudrate\(\)](#page-99-1) is not

**[SWS\_CANIF\_00871]** dIf [CanIf](#page-14-1) supports changing baud rate and thus [CanIf\\_Set-](#page-99-1)

**[SWS\_CANIF\_91003] Definition of API function CanIf\_GetControllerRxError**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-100-4"></span>controller.

of the CAN controller will be stored.

E\_NOT\_OK: Wrong ControllerId, or Rx error counter not available.

*Parameters (out)* RxErrorCounterPtr Pointer to a memory location, where the current Rx error counter

*Description* This service calls the corresponding CAN Driver service for obtaining the Rx error counter of

<span id="page-100-2"></span>**[SWS\_CANIF\_00907]** dIf parameter ControllerId of [CanIf\\_GetControllerRx-](#page-100-4)[ErrorCounter\(\)](#page-100-4) has an invalid value, the [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerRxErrorCounter\(\)](#page-100-4) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

<span id="page-100-3"></span>**[SWS\_CANIF\_00908]** dIf parameter RxErrorCounterPtr of [CanIf\\_GetCon](#page-100-4)[trollerRxErrorCounter\(\)](#page-100-4) is a null pointer, the [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerRxErrorCounter\(\)](#page-100-4) is called.c*[\(SRS\\_BSW\\_-](#page-24-10)*

101 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Note: The call context of [CanIf\\_SetBaudrate\(\)](#page-99-1) is on task level (polling mode).

checked by [CanIf](#page-14-1). This has to be done by responsible [CanDrv](#page-14-5).

[Baudrate\(\)](#page-99-1), shall be configurable via [CanIfSetBaudrateApi](#page-168-0).c*()*

*Syntax* Std\_ReturnType CanIf\_GetControllerRxErrorCounter ( uint8 ControllerId, uint8\* RxErrorCounterPtr

*Return value* Std\_ReturnType E\_OK: Rx error counter available.

the CAN controller.

<span id="page-100-0"></span>**8.3.24 CanIf\_GetControllerRxErrorCounter**

*Service Name* CanIf\_GetControllerRxErrorCounter

*Reentrancy* Non Reentrant for the same ControllerId

)

*Service ID [hex]* 0x4d

*Parameters (inout)* None

*Available via* CanIf.h

c*()*

*[00323\)](#page-24-10)*

*Sync/Async* Synchronous

[troller](#page-14-2).c*()*

**Counter** d

<span id="page-101-0"></span>**8.3.25 CanIf\_GetControllerTxErrorCounter**

*Service Name* CanIf\_GetControllerTxErrorCounter

)

*Reentrancy* Non Reentrant for the same ControllerId

*Service ID [hex]* 0x4e

*Parameters (inout)* None

*Available via* CanIf.h

<span id="page-101-1"></span>**8.3.26 CanIf\_EnableBusMirroring**

*Service Name* CanIf\_EnableBusMirroring

)

*Service ID [hex]* 0x4c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType CanIf\_EnableBusMirroring ( uint8 ControllerId, boolean MirroringActive

c*()*

*[00323\)](#page-24-10)*

*Sync/Async* Synchronous

**Counter** d

**[SWS\_CANIF\_91004] Definition of API function CanIf\_GetControllerTxError**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-101-5"></span>controller.

of the CAN controller will be stored.

E\_NOT\_OK: Wrong ControllerId, or Tx error counter not available.

*Parameters (out)* TxErrorCounterPtr Pointer to a memory location, where the current Tx error counter

*Description* This service calls the corresponding CAN Driver service for obtaining the Tx error counter of

<span id="page-101-2"></span>**[SWS\_CANIF\_00909]** dIf parameter ControllerId of [CanIf\\_GetControllerTx-](#page-101-5)[ErrorCounter\(\)](#page-101-5) has an invalid value, the [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerTxErrorCounter\(\)](#page-101-5) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

<span id="page-101-3"></span>**[SWS\_CANIF\_00910]** dIf parameter TxErrorCounterPtr of [CanIf\\_GetCon](#page-101-5)[trollerTxErrorCounter\(\)](#page-101-5) is a null pointer, the [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET, when [CanIf\\_GetControllerTxErrorCounter\(\)](#page-101-5) is called.c*[\(SRS\\_BSW\\_-](#page-24-10)*

**[SWS\_CANIF\_91005] Definition of API function CanIf\_EnableBusMirroring** d

<span id="page-101-4"></span>5

102 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

*Syntax* Std\_ReturnType CanIf\_GetControllerTxErrorCounter ( uint8 ControllerId, uint8\* TxErrorCounterPtr

*Return value* Std\_ReturnType E\_OK: Tx error counter available.

the CAN controller.

4

<span id="page-102-2"></span>**[SWS\_CANIF\_00911]** dIf Bus Mirroring is not enabled (see [CanIfBusMirroring-](#page-161-1)[Support](#page-161-1)), the API [CanIf\\_EnableBusMirroring\(\)](#page-101-4) can be omitted.c*[\(SRS\\_Can\\_-](#page-26-0)*

<span id="page-102-1"></span>**[SWS\_CANIF\_00912]** dIf parameter ControllerId of [CanIf\\_EnableBusMirror](#page-101-4)[ing\(\)](#page-101-4) has an invalid value, the [CanIf](#page-14-1) shall report development error code CANIF\_- E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET, when

<span id="page-102-3"></span>**[SWS\_CANIF\_91014]**{DRAFT} **Definition of API function CanIf\_GetCurrentTime** d

E\_NOT\_OK: failed

*Description* This service calls the corresponding CAN Driver service to retrieve the current time value out of

103 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Can\_TimeStampType\* timeStampPtr

*Parameters (in)* Controller Index of the addresses CAN controller.

*Return value* Std\_ReturnType E\_OK: Mirroring mode was changed.

[CanIf\\_EnableBusMirroring\(\)](#page-101-4) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

*Description* Enables or disables mirroring for a CAN controller.

*Parameters (in)*

c*()*

*[01172\)](#page-26-0)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf.h

<span id="page-102-0"></span>**8.3.27 CanIf\_GetCurrentTime**

*Service ID [hex]* 0x51

*Parameters (inout)* None

*Available via* CanIf.h

c*[\(SRS\\_Can\\_01181\)](#page-26-12)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanIf\_GetCurrentTime (draft)

)

*Syntax* Std\_ReturnType CanIf\_GetCurrentTime ( uint8 Controller,

*Parameters (out)* timeStampPtr current time stamp *Return value* Std\_ReturnType E\_OK: successful

> the HW registers. **Tags:** atp.Status=draft

controller.

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

MirroringActive TRUE: Mirror\_ReportCanFrame will be called for each frame

(see CanIfBusMirroringSupport).

received or transmitted on the given controller. FALSE: Mirror\_ ReportCanFrame will not be called for the given controller.

E\_NOT\_OK: Wrong ControllerId, or mirroring globally disabled

**[SWS\_CANIF\_00922]**{DRAFT} dIf development error detection is enabled: the function shall check that the service [CanIf\\_Init\(\)](#page-77-3) was previously called. If the check

**[SWS\_CANIF\_00923]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter Controller for being valid. If the check fails, the

**[SWS\_CANIF\_00924]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter timeStampPtr for being valid. If the check fails, the

**[SWS\_CANIF\_00925]**{DRAFT} dThe function shall be pre compile time configurable

<span id="page-103-1"></span>**[SWS\_CANIF\_91011]**{DRAFT} **Definition of API function CanIf\_EnableEgress**

*Parameters (in)* TxPduId L-PDU handle of CAN L-PDU for which the time stamping shall be enabled.

*Description* This service calls the corresponding CAN Driver service to activate egress time stamping on a

**[SWS\_CANIF\_00926]**{DRAFT} dIf development error detection is enabled: the function shall check that the service [CanIf\\_Init\(\)](#page-77-3) was previously called. If the check

**[SWS\_CANIF\_00927]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter TxPduId for being valid. If the check fails, the function

**[SWS\_CANIF\_00928]**{DRAFT} dThe function shall be pre compile time configurable

104 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

fails, the function shall raise the development error CANIF\_E\_UNINITc*()*

On/Off by the configuration parameter: [CanIfGlobalTimeSupport](#page-162-1)c*()*

function shall raise the development error CANIF\_E\_PARAM\_CONTROLLERID.c*()*

fails, the function shall raise the development error CANIF\_E\_UNINITc*()*

function shall raise the development error CANIF\_E\_PARAM\_POINTER.c*()*

On/Off by the configuration parameter: [CanIfGlobalTimeSupport](#page-162-1)c*()*

<span id="page-103-0"></span>**8.3.28 CanIf\_EnableEgressTimeStamp**

*Service Name* CanIf\_EnableEgressTimeStamp (draft) *Syntax* void CanIf\_EnableEgressTimeStamp (

)

PduIdType TxPduId

dedicated message object. **Tags:** atp.Status=draft

shall raise the development error CANIF\_E\_PARAM\_LPDU.c*()*

**TimeStamp** d

*Service ID [hex]* 0x52

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf.h

c*[\(SRS\\_Can\\_01181\)](#page-26-12)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-104-0"></span>**8.3.29 CanIf\_GetEgressTimeStamp**

*Service Name* CanIf\_GetEgressTimeStamp (draft)

)

*Service ID [hex]* 0x53

*Parameters (inout)* None

*Available via* CanIf.h

c*[\(SRS\\_Can\\_01181\)](#page-26-12)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType CanIf\_GetEgressTimeStamp ( PduIdType TxPduId,

*Parameters (out)* timeStampPtr current time stamp *Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

shall raise the development error CANIF\_E\_PARAM\_LPDU.c*()*

Can\_TimeStampType\* timeStampPtr

*Reentrancy* Non Reentrant for the same TxPduId, Reentrant for different TxPduId

**Stamp** d

<span id="page-104-1"></span>**[SWS\_CANIF\_91012]**{DRAFT} **Definition of API function CanIf\_GetEgressTime**

*Parameters (in)* TxPduId L-PDU handle of CAN L-PDU for which the time stamp shall be returned.

*Description* This service calls the corresponding CAN Driver service to read back the egress time stamp on

**[SWS\_CANIF\_00929]**{DRAFT} dIf development error detection is enabled: the function shall check that the service [CanIf\\_Init\(\)](#page-77-3) was previously called. If the check

**[SWS\_CANIF\_00930]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter TxPduId for being valid. If the check fails, the function

**[SWS\_CANIF\_00931]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter timeStampPtr for being valid. If the check fails, the

**[SWS\_CANIF\_00932]**{DRAFT} dThe function shall be pre compile time configurable

105 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

fails, the function shall raise the development error CANIF\_E\_UNINITc*()*

function shall raise the development error CANIF\_E\_PARAM\_POINTER.c*()*

On/Off by the configuration parameter: [CanIfGlobalTimeSupport](#page-162-1)c*()*

E\_NOT\_OK: failed

a dedicated message object. It needs to be called within the TxConfirmation() function.

<span id="page-105-0"></span>**8.3.30 CanIf\_GetIngressTimeStamp**

*Service Name* CanIf\_GetIngressTimeStamp (draft)

)

*Service ID [hex]* 0x54

*Parameters (inout)* None

*Available via* CanIf.h

<span id="page-105-1"></span>**8.4 Callback notifications**

This is a list of functions provided for other modules.

c*[\(SRS\\_Can\\_01181\)](#page-26-12)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType CanIf\_GetIngressTimeStamp ( PduIdType RxPduId,

*Parameters (out)* timeStampPtr current time stamp *Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

shall raise the development error CANIF\_E\_PARAM\_LPDU.c*()*

Can\_TimeStampType\* timeStampPtr

*Parameters (in)* RxPduId ID of the received I-PDU for which the time stamp shall be

returned.

*Description* This service calls the corresponding CAN Driver service to reads back the ingress time stamp

**[SWS\_CANIF\_00933]**{DRAFT} dIf development error detection is enabled: the function shall check that the service [CanIf\\_Init\(\)](#page-77-3) was previously called. If the check

**[SWS\_CANIF\_00934]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter RxPduId for being valid. If the check fails, the function

**[SWS\_CANIF\_00935]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter timeStampPtr for being valid. If the check fails, the

**[SWS\_CANIF\_00936]**{DRAFT} dThe function shall be pre compile time configurable

106 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

fails, the function shall raise the development error CANIF\_E\_UNINITc*()*

function shall raise the development error CANIF\_E\_PARAM\_POINTER.c*()*

On/Off by the configuration parameter: [CanIfGlobalTimeSupport](#page-162-1)c*()*

E\_NOT\_OK: failed

on a dedicated message object. It needs to be called within the RxIndication() function.

*Reentrancy* Non Reentrant for the same RxPduId, Reentrant for different RxPduIds

**Stamp** d

<span id="page-105-2"></span>**[SWS\_CANIF\_91013]**{DRAFT} **Definition of API function CanIf\_GetIngressTime**

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-106-0"></span>**8.4.1 CanIf\_TriggerTransmit**

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* CanIf.h

<span id="page-106-1"></span>**8.4.2 CanIf\_TxConfirmation**

*Service ID [hex]* 0x13

*Sync/Async* Synchronous

*Service Name* CanIf\_TxConfirmation

*Syntax* void CanIf\_TxConfirmation (

)

<span id="page-106-2"></span>PduIdType CanTxPduId

[port](#page-168-1) = TRUE).c*()*

c*()*

*()*

*Sync/Async* Synchronous

*Service Name* CanIf\_TriggerTransmit

<span id="page-106-4"></span>)

*Syntax* Std\_ReturnType CanIf\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

**[SWS\_CANIF\_00884]** d[CanIf](#page-14-1) shall only provide the API function [CanIf\\_Trigger-](#page-106-4)[Transmit\(\)](#page-106-4) if TriggerTransmit support is enabled ([CanIfTriggerTransmitSup-](#page-168-1)

**[SWS\_CANIF\_00885]** dThe function [CanIf\\_TriggerTransmit\(\)](#page-106-4) shall call the corresponding [<User\\_TriggerTransmit>\(\)](#page-122-1) function, passing the translated TxPduId and the pointer to the PduInfo structure (PduInfoPtr). Upon return, [CanIf\\_Trig](#page-106-4)[gerTransmit\(\)](#page-106-4) shall return the return value of its [<User\\_TriggerTransmit>\(\)](#page-122-1).c

<span id="page-106-3"></span>**[SWS\_CANIF\_00007] Definition of callback function CanIf\_TxConfirmation** d

5

107 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

**[SWS\_CANIF\_00883] Definition of callback function CanIf\_TriggerTransmit** d

specifies the corresponding CAN L-PDU ID and implicitly the CAN Driver instance as well as the corresponding CAN controller

4

*Parameters (in)* CanTxPduId L-PDU handle of CAN L-PDU successfully transmitted. This ID

*Description* This service confirms a previously successfully processed transmission of a CAN TxPDU.

Note: The service [CanIf\\_TxConfirmation\(\)](#page-106-2) is implemented in [CanIf](#page-14-1) and called

Note: Due to the fact [CanDrv](#page-14-5) does not support the HandleId concept as described in [\[16,](#page-16-17) Specification of ECU Configuration]: Within the service [CanIf\\_TxConfirma](#page-106-2)[tion\(\)](#page-106-2), [CanDrv](#page-14-5) uses PduInfo->swPduHandle as CanTxPduId, which was preserved from Can\_Write(Hth, \*PduInfo) or CanXL\_Write(Hth, \*PduInfo).

<span id="page-107-2"></span>**[SWS\_CANIF\_00391]** dIf configuration parameters [CanIfPublicReadTxPduNoti](#page-165-1)[fyStatusApi](#page-165-1) and [CanIfTxPduReadNotifyStatus](#page-177-0) for the [Transmitted L-PDU](#page-15-5) are set to TRUE, and if [CanIf\\_TxConfirmation\(\)](#page-106-2) is called, CanIf shall set the

<span id="page-107-0"></span>**[SWS\_CANIF\_00410]** dIf parameter CanTxPduId of [CanIf\\_TxConfirmation\(\)](#page-106-2) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_- LPDU to the Det\_ReportError service of the DET module, when [CanIf\\_TxCon-](#page-106-2)

**[SWS\_CANIF\_00412]** dIf [CanIf](#page-14-1) was not initialized before calling [CanIf\\_TxConfir](#page-106-2)[mation\(\)](#page-106-2), [CanIf](#page-14-1) shall not call the service [<User\\_TxConfirmation>\(\)](#page-123-1) and shall not set the Tx confirmation status, when [CanIf\\_TxConfirmation\(\)](#page-106-2) is called.c*()*

Note: The call context of [CanIf\\_TxConfirmation\(\)](#page-106-2) is either on interrupt level (in-

<span id="page-107-1"></span>**[SWS\_CANIF\_00414]** dConfiguration of [CanIf\\_TxConfirmation\(\)](#page-106-2): Each [Tx L-](#page-15-5) [-PDU](#page-15-5) (see [CanIfTxPduCfg](#page-174-1)) has to be configured with a corresponding transmit confirmation service of an upper layer module (see [\[SWS\\_CANIF\\_00011\]](#page-123-2)) which is called

108 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

by the [CanDrv](#page-14-5) after the [CAN L-PDU](#page-14-4) has been transmitted on the CAN network.

device.

*Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Can\\_01009\)](#page-25-16)*

*Available via* CanIf\_Can.h

notification status for the [Transmitted L-PDU](#page-15-5).c*()*

[firmation\(\)](#page-106-2) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

terrupt mode) or on task level (polling mode).

in [CanIf\\_TxConfirmation\(\)](#page-106-2).c*()*

<span id="page-108-0"></span>**8.4.3 CanIf\_RxIndication**

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanIf\_Can.h

*Service Name* CanIf\_RxIndication

*Syntax* void CanIf\_RxIndication (

)

[CanDrv](#page-14-5) after a [CAN L-PDU](#page-14-4) has been received.

cation status for the [Received L-PDU](#page-15-1).c*()*

[tion\(\)](#page-108-1) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

[cation\(\)](#page-108-1) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

[CanIf\\_RxIndication\(\)](#page-108-1) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

(see [\[SWS\\_CANIF\\_00168\]](#page-63-3)).

<span id="page-108-5"></span>**[SWS\_CANIF\_00006] Definition of callback function CanIf\_RxIndication** d

*Parameters (in)* Mailbox Identifies the HRH and its corresponding CAN Controller PduInfoPtr Pointer to the received L-PDU

*Description* This service indicates a successful reception of a received CAN Rx L-PDU to the CanIf after

Note: The service [CanIf\\_RxIndication\(\)](#page-108-1) is implemented in [CanIf](#page-14-1) and called by

**[SWS\_CANIF\_00415]** dWithin the service [CanIf\\_RxIndication\(\)](#page-108-1) the [CanIf](#page-14-1)

<span id="page-108-6"></span>**[SWS\_CANIF\_00392]** dIf configuration parameters [CanIfPublicReadRxPduNoti](#page-165-2)[fyStatusApi](#page-165-2) and [CanIfRxPduReadNotifyStatus](#page-187-2) for the [Received L-PDU](#page-15-1) are set to TRUE, and if [CanIf\\_RxIndication\(\)](#page-108-1) is called, the [CanIf](#page-14-1) shall set the notifi-

<span id="page-108-2"></span>**[SWS\_CANIF\_00416]** dIf parameter Mailbox->Hoh of [CanIf\\_RxIndication\(\)](#page-108-1) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_- HOH to the Det\_ReportError service of the DET module, when [CanIf\\_RxIndica-](#page-108-1)

<span id="page-108-3"></span>**[SWS\_CANIF\_00417]** dIf parameter Mailbox->CanId of [CanIf\\_RxIndication\(\)](#page-108-1) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_- CANID to the Det\_ReportError service of the DET module, when [CanIf\\_RxIndi-](#page-108-1)

Note: If [CanIf\\_RxIndication\(\)](#page-108-1) is called with invalid PduInfoPtr-> SduLength, runtime error CANIF\_E\_INVALID\_DATA\_LENGTH is reported

<span id="page-108-4"></span>**[SWS\_CANIF\_00419]** dIf parameter PduInfoPtr or Mailbox of [CanIf\\_RxIndi](#page-108-1)[cation\(\)](#page-108-1) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_- E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when

109 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-108-1"></span>const Can\_HwType\* Mailbox, const PduInfoType\* PduInfoPtr

passing all filters and validation checks.

routes this indication to the configured upper layer target service(s).c*()*

**[SWS\_CANIF\_00421]** dIf [CanIf](#page-14-1) was not initialized before calling [CanIf\\_RxIndica](#page-108-1)[tion\(\)](#page-108-1), [CanIf](#page-14-1) shall not execute *Rx indication handling*, when [CanIf\\_RxIndica-](#page-108-1)

Note: The call context of [CanIf\\_RxIndication\(\)](#page-108-1) is either on interrupt level (inter-

**[SWS\_CANIF\_00423]** dConfiguration of [CanIf\\_RxIndication\(\)](#page-108-1): Each [Rx L-PDU](#page-15-1) (see [CanIfRxPduCfg](#page-184-1)) has to be configured with a corresponding receive indication service of an upper layer module (see [\[SWS\\_CANIF\\_00012\]](#page-125-1)) which is called in

**[SWS\_CANIF\_91015] Definition of API function CanIf\_XLRxIndication** d

*Parameters (in)* Mailbox Identifies the HRH and its corresponding CAN Controller PduInfoPtr Pointer to the received L-PDU

*Description* This service indicates a successful reception of a received CAN XL Rx L-PDU to the CanIf after

Note: The service [CanIf\\_XLRxIndication\(\)](#page-109-1) is implemented in [CanIf](#page-14-1) and called by CAN XL Driver after a CAN XL L-PDU has been received. Depending on received SDU Type this might indicate a content based CAN XL frame (SDU Type 01h) or a tunneled CAN 2.0/FD frame (SDU Type 03h) or any arbitratry SDU Type handled by a CDD. An exception to this are mapped tunneled 802.3 Ethernet frames (SDU Type 05h) which are already handled by CAN XL Driver itself and therefore not passed through to [CanIf](#page-14-1). Please note that unmapped tunneled 802.3 Ethernet frames (SDU

Note: The call context of [CanIf\\_XLRxIndication\(\)](#page-109-1) is either on interrupt level (in-

110 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

passing all filters and validation checks. It provides the CAN XL specific parameters besides

<span id="page-109-1"></span>const CanXL\_HwType\* Mailbox, const PduInfoType\* PduInfoPtr

the hardware and actual L-PDU information.

[tion\(\)](#page-108-1), is called.c*()*

rupt mode) or on task level (polling mode).

[CanIf\\_RxIndication\(\)](#page-108-1).c*()*

<span id="page-109-0"></span>**8.4.4 CanIf\_XLRxIndication**

*Service ID [hex]* 0x55

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanIf\_Can.h

c*()*

*Service Name* CanIf\_XLRxIndication

*Syntax* void CanIf\_XLRxIndication (

Type 04h) are not handled by CAN XL Driver.

terrupt mode) or on task level (polling mode).

)

<span id="page-110-1"></span>**[SWS\_CANIF\_00945]** dWithin the service [CanIf\\_XLRxIndication\(\)](#page-109-1) the [CanIf](#page-14-1) routes this indication to the configured upper layer target service(s).c*[\(SRS\\_Can\\_-](#page-26-4)*

<span id="page-110-2"></span>**[SWS\_CANIF\_00946]** dIn case received SDU Type equals a content based CAN XL frame (SDU Type 01h) the matching CanIfRxPduCfg shall be searched. In case it is found, it shall be processed as configured, otherwise it shall be dropped.c*[\(SRS\\_Can\\_-](#page-26-4)*

<span id="page-110-3"></span>**[SWS\_CANIF\_00947]** dIn case received SDU Type equals a tunneled CAN 2.0/FD frame (Sdu Type 03h), CAN ID, DLC and payload shall be extracted and then handled as defined in [CanIf\\_RxIndication\(\)](#page-108-1) after matching the the Priority ID and the

<span id="page-110-4"></span>**[SWS\_CANIF\_00948]** dIn case received SDU Type does neither equals a content based CAN XL frame (SDU Type 01h) or a tunneled CAN 2.0/FD frame (Sdu Type 03h), it shall not be further processed within [CanIf](#page-14-1). In case the matching CanIfRxPduCfg has configured CanIfRxPduCfg->CanIfRxPduUserRxIndicationUL equals CDD, it shall be passed further containing MetaData to the configured [<User\\_RxIndica-](#page-125-2)

<span id="page-110-5"></span>**[SWS\_CANIF\_00949]** dIf parameter Mailbox->Hoh of [CanIf\\_XLRxIndication\(\)](#page-109-1) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_- HOH to the Det\_ReportError service of the DET module, when [CanIf\\_XLRxIndi-](#page-109-1)

<span id="page-110-6"></span>**[SWS\_CANIF\_00950]** dIf parameter PduInfoPtr, Mailbox or Mailbox->XL-Params of [CanIf\\_XLRxIndication\(\)](#page-109-1) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET module, when [CanIf\\_RxIndication\(\)](#page-108-1) is called.c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

**[SWS\_CANIF\_00218] Definition of callback function CanIf\_ControllerBusOff** d

*Parameters (in)* ControllerId Abstract CanIf ControllerId which is assigned to a CAN controller,

5

111 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

where a BusOff occured.

[VCID](#page-14-23) as described in [\[SWS\\_CANIF\\_00952\]](#page-60-3).c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

*[02003\)](#page-26-4)*

*[02003\)](#page-26-4)*

[tion>\(\)](#page-125-2).c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

<span id="page-110-0"></span>**8.4.5 CanIf\_ControllerBusOff**

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* CanIf\_ControllerBusOff

*Syntax* void CanIf\_ControllerBusOff (

)

<span id="page-110-7"></span>uint8 ControllerId

[cation\(\)](#page-109-1) is called.c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

4 *Description* This service indicates a Controller BusOff event referring to the corresponding CAN Controller

Note: The callback service [CanIf\\_ControllerBusOff\(\)](#page-110-7) is called by [CanDrv](#page-14-5) and implemented in [CanIf](#page-14-1). It is called in case of a mode change notification of the [CanDrv](#page-14-5).

<span id="page-111-1"></span>**[SWS\_CANIF\_00429]** dIf parameter ControllerId of [CanIf\\_ControllerBusOff](#page-110-7) [\(\)](#page-110-7) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_- PARAM\_CONTROLLERID to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00431]** dIf [CanIf](#page-14-1) was not initialized before calling [CanIf\\_Con](#page-110-7)[trollerBusOff\(\)](#page-110-7), [CanIf](#page-14-1) shall not execute *BusOff notification*, when [CanIf\\_Con-](#page-110-7)

Note: The call context of [CanIf\\_ControllerBusOff\(\)](#page-110-7) is either on interrupt level

**[SWS\_CANIF\_00433]** dConfiguration of [CanIf\\_ControllerBusOff\(\)](#page-110-7): ID of the [CAN Controller](#page-14-2) is published inside the configuration description of the [CanIf](#page-14-1) (see

Note: This service always has to be available, so there does not exist an appropriate

**[SWS\_CANIF\_00815] Definition of callback function CanIf\_ConfirmPnAvailability**

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

*Description* This service indicates that the transceiver is running in PN communication mode referring to the corresponding CAN transceiver with the abstract CanIf TransceiverId.

112 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

transceiver, which was checked for PN availability.

with the abstract CanIf ControllerId.

[CanIf\\_ControllerBusOff\(\)](#page-110-7) is called.c*[\(SRS\\_BSW\\_00323\)](#page-24-10)*

*Available via* CanIf\_Can.h

[trollerBusOff\(\)](#page-110-7), is called.c*()*

[CanIfCtrlCfg](#page-204-2)).c*()*

d

c*()*

configuration parameter.

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanIf\_CanTrcv.h

<span id="page-111-0"></span>**8.4.6 CanIf\_ConfirmPnAvailability**

*Service Name* CanIf\_ConfirmPnAvailability

)

*Syntax* void CanIf\_ConfirmPnAvailability (

<span id="page-111-2"></span>uint8 TransceiverId

(interrupt mode) or on task level (polling mode).

c*()*

<span id="page-112-2"></span>**[SWS\_CANIF\_00753]** dIf [CanIf\\_ConfirmPnAvailability\(\)](#page-111-2) is called, [CanIf](#page-14-1)

Note: [CanIf](#page-14-1) passes the delivered parameter TransceiverId to the upper layer mod-

**[SWS\_CANIF\_00816]** dIf parameter TransceiverId of [CanIf\\_ConfirmPnAvail](#page-111-2)[ability\(\)](#page-111-2) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_- E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00817]** dIf [CanIf](#page-14-1) was not initialized before calling [CanIf\\_ConfirmP](#page-111-2)[nAvailability\(\)](#page-111-2), [CanIf](#page-14-1) shall not execute notification, when [CanIf\\_ConfirmP-](#page-111-2)

Note: The call context of [CanIf\\_ConfirmPnAvailability\(\)](#page-111-2) is either on interrupt

<span id="page-112-5"></span>**[SWS\_CANIF\_00754]** dConfiguration of [CanIf\\_ConfirmPnAvailability\(\)](#page-111-2): This function shall be pre compile time configurable ON/OFF by the configuration parameter

<span id="page-112-4"></span>**[SWS\_CANIF\_91016]**{DRAFT} **Definition of callback function CanIf\_ConfirmCtrl**

*Parameters (in)* ControllerId Abstract CanIf ControllerId, which is assigned to a CAN

*Description* This service indicates that the controller is running in PN communication mode referring to the corresponding CAN controller with the abstract CanIf ControllerId.

<span id="page-112-3"></span>**[SWS\_CANIF\_00963]** dIf [CanIf\\_ConfirmCtrlPnAvailability\(\)](#page-112-1) is called,

Note: [CanIf](#page-14-1) passes the delivered parameter ControllerId to the upper layer mod-

113 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-112-1"></span>Controller, which was checked for PN availability.

calls <User\_ConfirmPnAvailability>().c*()*

[CanIf\\_ConfirmPnAvailability\(\)](#page-111-2) is called.c*()*

level (interrupt mode) or on task level (polling mode).

<span id="page-112-0"></span>**8.4.7 CanIf\_ConfirmCtrlPnAvailability**

*Service Name* CanIf\_ConfirmCtrlPnAvailability (draft)

)

*Syntax* void CanIf\_ConfirmCtrlPnAvailability ( uint8 ControllerId

**Tags:** atp.Status=draft

[CanIf](#page-14-1) calls [<User\\_ConfirmCtrlPnAvailability>\(\)](#page-130-1).c*()*

**PnAvailability** d

*Service ID [hex]* 0x56

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

ule.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanIf\_CanDrv.h

[CanIfPublicPnSupport](#page-164-1) and [CanIfPublicTrcvPnEnable](#page-166-3).c*()*

[nAvailability\(\)](#page-111-2) is called.c*()*

ule.

<span id="page-113-3"></span>**[SWS\_CANIF\_00964]** dIf parameter ControllerId of [CanIf\\_ConfirmCtrlP](#page-112-1)[nAvailability\(\)](#page-112-1) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET

<span id="page-113-4"></span>**[SWS\_CANIF\_00965]** dIf [CanIf](#page-14-1) was not initialized before calling [CanIf\\_Confirm-](#page-112-1)[CtrlPnAvailability\(\)](#page-112-1), [CanIf](#page-14-1) shall not execute notification, when [CanIf\\_Con-](#page-112-1)

<span id="page-113-5"></span>**[SWS\_CANIF\_00966]** dConfiguration of [CanIf\\_ConfirmCtrlPnAvailability\(\)](#page-112-1) [:](#page-112-1) This function shall be pre compile time configurable ON/OFF by the configuration

**[SWS\_CANIF\_00762] Definition of callback function CanIf\_ClearTrcvWufFlagIn-**

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

*Description* This service indicates that the transceiver has cleared the WufFlag referring to the

[CanIf](#page-14-1) calls [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-131-1).c*()*

[CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-113-1) is called.c*()*

[ClearTrcvWufFlagIndication\(\)](#page-113-1) is called.c*()*

corresponding CAN transceiver with the abstract CanIf TransceiverId.

<span id="page-113-2"></span>**[SWS\_CANIF\_00757]** dIf [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-113-1) is called,

Note: [CanIf](#page-14-1) passes the delivered parameter TransceiverId to the upper layer mod-

**[SWS\_CANIF\_00805]** dIf parameter TransceiverId of [CanIf\\_ClearTrcvWuf-](#page-113-1)[FlagIndication\(\)](#page-113-1) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00806]** dIf [CanIf](#page-14-1) was not initialized before calling [CanIf\\_ClearTr](#page-113-1)[cvWufFlagIndication\(\)](#page-113-1), [CanIf](#page-14-1) shall not execute notification, when [CanIf\\_-](#page-113-1)

114 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-113-1"></span>transceiver, for which this function was called.

parameter [CanIfPublicPnSupport](#page-164-1) and [CanIfPublicCtrlPnEnable](#page-163-0).c*()*

module, when [CanIf\\_ConfirmCtrlPnAvailability\(\)](#page-112-1) is called.c*()*

[firmCtrlPnAvailability\(\)](#page-112-1) is called.c*()*

<span id="page-113-0"></span>**8.4.8 CanIf\_ClearTrcvWufFlagIndication**

*Service Name* CanIf\_ClearTrcvWufFlagIndication

)

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanIf\_CanTrcv.h

*Syntax* void CanIf\_ClearTrcvWufFlagIndication ( uint8 TransceiverId

**dication** d

c*()*

ule.

Note: The call context of [CanIf\\_ClearTrcvWufFlagIndication\(\)](#page-113-1) is either on

<span id="page-114-3"></span>**[SWS\_CANIF\_00808]** dConfiguration of [CanIf\\_ClearTrcvWufFlagIndication](#page-113-1) [\(\)](#page-113-1): This function shall be pre compile time configurable ON/OFF by the configuration

**[SWS\_CANIF\_00763] Definition of callback function CanIf\_CheckTrcvWakeFlag**

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

cope with the asynchronous transceiver communication.

[CanIf](#page-14-1) calls [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-132-1).c*()*

[CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-114-1) is called.c*()*

interrupt level (interrupt mode) or on task level (polling mode).

[CheckTrcvWakeFlagIndication\(\)](#page-114-1) is called.c*()*

*Description* This service indicates that the check of the transceiver's wake-up flag has been finished by the

<span id="page-114-2"></span>**[SWS\_CANIF\_00759]** dIf [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-114-1) is called,

Note: [CanIf](#page-14-1) passes the delivered parameter TransceiverId to the upper layer mod-

**[SWS\_CANIF\_00809]** dIf parameter TransceiverId of [CanIf\\_CheckTrcvWake-](#page-114-1)[FlagIndication\(\)](#page-114-1) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_TRCV to the Det\_ReportError service of the DET module, when

**[SWS\_CANIF\_00810]** dIf the CanIf was not initialized before calling [CanIf\\_Check-](#page-114-1)[TrcvWakeFlagIndication\(\)](#page-114-1), [CanIf](#page-14-1) shall not execute notification, when [CanIf\\_-](#page-114-1)

Note: The call context of [CanIf\\_CheckTrcvWakeFlagIndication\(\)](#page-114-1) is either on

115 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-114-1"></span>transceiver, for which this function was called.

corresponding CAN transceiver with the abstract CanIf TransceiverId. This indication is used to

parameter [CanIfPublicPnSupport](#page-164-1) and [CanIfPublicTrcvPnEnable](#page-166-3).c*()*

interrupt level (interrupt mode) or on task level (polling mode).

<span id="page-114-0"></span>**8.4.9 CanIf\_CheckTrcvWakeFlagIndication**

*Service Name* CanIf\_CheckTrcvWakeFlagIndication

)

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanIf\_CanTrcv.h

*Syntax* void CanIf\_CheckTrcvWakeFlagIndication ( uint8 TransceiverId

**Indication** d

c*()*

ule.

<span id="page-115-2"></span>**[SWS\_CANIF\_00812]** dConfiguration of [CanIf\\_CheckTrcvWakeFlagIndication](#page-114-1) [\(\)](#page-114-1): This function shall be pre compile time configurable ON/OFF by the configuration

**[SWS\_CANIF\_00699] Definition of callback function CanIf\_ControllerModeIndi-**

ControllerId Abstract CanIf ControllerId which is assigned to a CAN controller, which state has been transitioned.

ControllerMode Mode to which the CAN controller transitioned

*Description* This service indicates a controller state transition referring to the corresponding CAN controller

Note: The callback service [CanIf\\_ControllerModeIndication\(\)](#page-115-1) is called by [CanDrv](#page-14-5) and implemented in [CanIf](#page-14-1). It is called in case of a state transition notification

**[SWS\_CANIF\_00700]** dIf parameter ControllerId of [CanIf\\_ControllerMod](#page-115-1)[eIndication\(\)](#page-115-1) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET

**[SWS\_CANIF\_00702]** dIf [CanIf](#page-14-1) was not initialized before calling [CanIf\\_Con](#page-115-1)[trollerModeIndication\(\)](#page-115-1), [CanIf](#page-14-1) shall not execute state transition notification,

Note: The call context of [CanIf\\_ControllerModeIndication\(\)](#page-115-1) is either on inter-

116 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Can\_ControllerStateType ControllerMode

parameter [CanIfPublicPnSupport](#page-164-1) and [CanIfPublicTrcvPnEnable](#page-166-3).c*()*

<span id="page-115-0"></span>**8.4.10 CanIf\_ControllerModeIndication**

*Service Name* CanIf\_ControllerModeIndication

)

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanIf\_Can.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void CanIf\_ControllerModeIndication (

<span id="page-115-1"></span>uint8 ControllerId,

with the abstract CanIf ControllerId.

module, when [CanIf\\_ControllerModeIndication\(\)](#page-115-1) is called.c*()*

when [CanIf\\_ControllerModeIndication\(\)](#page-115-1) is called.c*()*

rupt level (interrupt mode) or on task level (polling mode).

**cation** d

*Parameters (in)*

of the [CanDrv](#page-14-5).

c*()*

<span id="page-116-0"></span>**8.4.11 CanIf\_TrcvModeIndication**

*Service Name* CanIf\_TrcvModeIndication

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Parameters (in)*

c*()*

[CanDrv](#page-14-5).

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanIf\_CanTrcv.h

[TrcvModeIndication\(\)](#page-116-1) is called.c*()*

[TrcvModeIndication\(\)](#page-116-1) is called.c*()*

rameter [CanIfTrcvId](#page-208-1).c*()*

(interrupt mode) or on task level (polling mode).

)

*Syntax* void CanIf\_TrcvModeIndication (

<span id="page-116-1"></span>uint8 TransceiverId,

**[SWS\_CANIF\_00764] Definition of callback function CanIf\_TrcvModeIndication** d

TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

TransceiverMode Mode to which the CAN transceiver transitioned

transceiver, which state has been transitioned.

CanTrcv\_TrcvModeType TransceiverMode

*Description* This service indicates a transceiver state transition referring to the corresponding CAN transceiver with the abstract CanIf TransceiverId.

Note: The callback service [CanIf\\_TrcvModeIndication\(\)](#page-116-1) is called by [CanDrv](#page-14-5) and implemented in [CanIf](#page-14-1). It is called in case of a state transition notification of the

**[SWS\_CANIF\_00706]** dIf parameter TransceiverId of [CanIf\\_TrcvModeIndica](#page-116-1)[tion\(\)](#page-116-1) has an invalid value, [CanIf](#page-14-1) shall report development error code CANIF\_E\_- PARAM\_TRCV to the Det\_ReportError service of the DET module, when [CanIf\\_-](#page-116-1)

**[SWS\_CANIF\_00708]** dIf [CanIf](#page-14-1) was not initialized before calling [CanIf\\_TrcvMod](#page-116-1)[eIndication\(\)](#page-116-1), [CanIf](#page-14-1) shall not execute state transition notification, when [CanIf\\_-](#page-116-1)

Note: The call context of [CanIf\\_TrcvModeIndication\(\)](#page-116-1) is either on interrupt level

**[SWS\_CANIF\_00710]** dConfiguration of [CanIf\\_TrcvModeIndication\(\)](#page-116-1): ID of the [CAN Transceiver](#page-14-14) is published inside the configuration description of [CanIf](#page-14-1) via pa-

**[SWS\_CANIF\_00730]** dConfiguration of [CanIf\\_TrcvModeIndication\(\)](#page-116-1): If transceivers are not supported (CanIfTrcvDrvCfg is not configured, see [CanIfTr](#page-207-1)[cvDrvCfg](#page-207-1)), [CanIf\\_TrcvModeIndication\(\)](#page-116-1) shall not be provided by [CanIf](#page-14-1).c*()*

117 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-117-0"></span>**8.4.12 CanIf\_ControllerErrorStatePassive**

*Service Name* CanIf\_ControllerErrorStatePassive

)

*Return value* void –

*Service ID [hex]* 0x4f

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanIf\_Can.h

is called.c*[\(RS\\_Ids\\_00810\)](#page-24-3)*

*Service ID [hex]* 0x50

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-117-1"></span>**8.4.13 CanIf\_ErrorNotification**

*Service Name* CanIf\_ErrorNotification

*Syntax* void CanIf\_ErrorNotification (

)

<span id="page-117-5"></span>uint8 ControllerId,

Can\_ErrorType Can\_ErrorType

Can\_ErrorType Reported CAN error

*Parameters (in)*

c*[\(RS\\_Ids\\_00810\)](#page-24-3)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void CanIf\_ControllerErrorStatePassive ( uint8 ControllerId, uint16 RxErrorCounter, uint16 TxErrorCounter

**sive** d

<span id="page-117-3"></span>**[SWS\_CANIF\_91008] Definition of API function CanIf\_ControllerErrorStatePas-**

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

and reports it to the IdsM as security event SEV\_CAN\_ERRORSTATE\_PASSIVE to the IdsM. It

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

controller.

5

118 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-117-6"></span>controller.

RxErrorCounter Value of the Rx error counter

TxErrorCounter Value of the Tx error counter

*Description* The function derives the ErrorCounterTreshold from RxErrorCounter/ TxErrorCounter values

also prepares the context data for the respective security event.

<span id="page-117-2"></span>**[SWS\_CANIF\_00919]** dIf parameter ControllerId of [CanIf\\_Con](#page-117-6)[trollerErrorStatePassive\(\)](#page-117-6) has an invalid value, the [CanIf](#page-14-1) shall report development error code CANIF\_E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET module when [CanIf\\_ControllerErrorStatePassive\(\)](#page-117-6)

<span id="page-117-4"></span>**[SWS\_CANIF\_91009] Definition of API function CanIf\_ErrorNotification** d

4

*Description* The function shall derive the bus error source rx or tx from the parameter CanError and report

<span id="page-118-3"></span>**[SWS\_CANIF\_00920]** dIf parameter ControllerId of [CanIf\\_ErrorNotifica](#page-117-5)[tion\(\)](#page-117-5) has an invalid value, the [CanIf](#page-14-1) shall report development error code CANIF\_- E\_PARAM\_CONTROLLERID to the Det\_ReportError service of the DET module,

<span id="page-118-4"></span>**[SWS\_CANIF\_00921]** dIf parameter CanError of [CanIf\\_ErrorNotification\(\)](#page-117-5) has an invalid value, the [CanIf](#page-14-1) shall report development error code CANIF\_E\_- PARAM\_CAN\_ERROR to the Det\_ReportError service of the DET module, when

Note: This section defines all interfaces, which are required to fulfill the core function-

119 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

when [CanIf\\_ErrorNotification\(\)](#page-117-5) is called.c*[\(RS\\_Ids\\_00810\)](#page-24-3)*

[CanIf\\_ErrorNotification\(\)](#page-117-5) is called.c*[\(RS\\_Ids\\_00810\)](#page-24-3)*

Note: [CanIf](#page-14-1) does not have scheduled functions or needs some.

In this chapter all interfaces required from other modules are listed.

the bus error as security event SEV\_CAN\_TX\_ERROR\_DETECTED or SEV\_CAN\_RX\_ ERROR\_DETECTED. It also prepares the context data for the respective security event.

*Parameters (out)* None

c*[\(RS\\_Ids\\_00810\)](#page-24-3)*

*Available via* CanIf\_Can.h

<span id="page-118-0"></span>**8.5 Scheduled functions**

<span id="page-118-1"></span>**8.6 Expected interfaces**

<span id="page-118-2"></span>**8.6.1 Mandatory interfaces**

ality of the module.

*Return value* void –

This value might not be available for all CAN controllers, in which case E\_NOT\_OK would be

This value might not be available for all CAN controllers, in which case E\_NOT\_OK would be

Please note that the value of the counter might not be correct at the moment the API returns it, because the Tx counter is handled asynchronously in hardware. Applications should not trust this value for any assumption about the current bus state.

transitions of the CAN controller State machine.

been configured then this callout shall be called.

the CAN controller. Depending on necessary baud rate modifications the controller might have to reset.

confirms the transmission of a PDU, or the failure to

message to CanDrv for transmission.

local exclusive area.

the given controller.

transmit a PDU.

communication interface module.

area.

Please note that the value of the counter might not be correct at the moment the API returns it, because the Rx counter is handled asynchronously in hardware. Applications should not trust this value for any assumption about the current bus state.

**[SWS\_CANIF\_00040] Definition of mandatory interfaces in module CanIf** d

Can\_GetControllerErrorState Can.h This service obtains the error state of the CAN

Can\_GetControllerRxErrorCounter Can.h Returns the Rx error counter for a CAN controller.

Can\_GetControllerTxErrorCounter Can.h Returns the Tx error counter for a CAN controller.

Can\_SetControllerMode Can.h This function performs software triggered state

Can\_Write Can.h This function is called by CanIf to pass a CAN

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

SchM\_Enter\_CanIf\_<ExclusiveArea> SchM\_<Mip>.h Invokes the SchM\_Enter function to enter a module

SchM\_Exit\_CanIf\_<ExclusiveArea> SchM\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive

This section defines all interfaces, which are required to fulfill an optional functionality

Can\_CheckWakeup Can.h This function checks if a wakeup has occurred for

Can\_SetBaudrate Can.h This service shall set the baud rate configuration of

CanNm\_RxIndication CanNm.h Indication of a received PDU from a lower layer

CanNm\_TxConfirmation CanNm.h The lower layer communication interface module

5

120 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**[SWS\_CANIF\_00294] Definition of optional interfaces in module CanIf** d

*API Function Header File Description*

controller.

returned.

returned.

*API Function Header File Description*

c*()*

<span id="page-119-0"></span>**8.6.2 Optional interfaces**

of the module.

TrcvWakeFlag API process end for the notified CAN

TrcvWufFlag API process end for the notified CAN

4

CanSM\_ClearTrcvWufFlagIndication CanSM\_CanIf.h This callback function shall indicate the CanIf\_Clear

CanSM\_ConfirmPnAvailability CanSM\_CanIf.h This callback function indicates that the transceiver

CanSM\_ControllerBusOff CanSM\_CanIf.h This callback function notifies the CanSM about a

CanSM\_ControllerModeIndication CanSM\_CanIf.h This callback shall notify the CanSM module about a

CanSM\_TransceiverModeIndication CanSM\_CanIf.h This callback shall notify the CanSM module about a

CanTp\_RxIndication CanTp.h Indication of a received PDU from a lower layer

CanTp\_TxConfirmation CanTp.h The lower layer communication interface module

CanTrcv\_CheckWakeFlag CanTrcv.h Requests to check the status of the wakeup flag

CanTrcv\_CheckWakeup CanTrcv.h Service is called by underlying CANIF in case a

CanTrcv\_GetBusWuReason CanTrcv.h Gets the wakeup reason for the Transceiver and

CanTrcv\_GetOpMode CanTrcv.h Gets the mode of the Transceiver and returns it in

CanTrcv\_SetOpMode CanTrcv.h Sets the mode of the Transceiver to the value Op

CanTrcv\_SetWakeupMode CanTrcv.h Enables, disables or clears wake-up events of the

CanTSyn\_RxIndication CanTSyn.h Indication of a received PDU from a lower layer

CanTSyn\_TxConfirmation CanTSyn.h The lower layer communication interface module

CanXL\_Write CanXL.h This function is called by CanIf to pass a CAN XL

EcuM\_ValidateWakeupEvent EcuM.h After wakeup, the ECU State Manager will stop the

J1939Nm\_RxIndication J1939Nm.h Indication of a received PDU from a lower layer

5

121 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Det\_ReportError Det.h Service to report development errors.

CanSM\_CanIf.h This callback function indicates the CanIf\_Check

CanSM\_CanIf.h This callback function indicates that the controller is

**Tags:** atp.Status=draft

running in PN communication mode.

is running in PN communication mode.

CAN controller mode change.

CAN transceiver mode change.

communication interface module.

from the transceiver hardware.

wake up interrupt is detected.

returns it in parameter Reason.

communication interface module.

Transceiver according to TrcvWakeupMode.

confirms the transmission of a PDU, or the failure to

message to the CAN XL driver for transmission. It provides the CAN XL specific parameters besides the hardware handle and actual PDU information.

process during the WAKEUP VALIDATION state/ sequence to wait for validation of the wakeup event.This API service is used to indicate to the ECU Manager module that the wakeup events indicated in the sources parameter have been validated.

security events with context data to the IdsM.

communication interface module.

transmit a PDU.

OpMode.

transmit a PDU.

IdsM.h This API is the application interface to report

Mode.

bus-off event on a certain CAN controller, which needs to be considered with the specified bus-off recovery handling for the impacted CAN network.

confirms the transmission of a PDU, or the failure to

Transceiver.

Transceiver.

*API Function Header File Description*

CanSM\_CheckTransceiverWakeFlag

CanSM\_ConfirmCtrlPnAvailability

IdsM\_SetSecurityEventWithContext

Data

Indication

(draft)

confirms the transmission of a PDU, or the failure to

confirms the transmission of a PDU, or the failure to

confirms the transmission of a PDU, or the failure to

confirms the transmission of a PDU, or the failure to

received CAN frames that pass the hardware acceptance filter are reported, independent of the software filter configuration. Transmitted CAN frames are reported when the transmission is

transmit a PDU.

transmit a PDU.

confirmed.

transmit a PDU.

transmit a PDU.

communication interface module.

communication interface module.

communication interface module.

4

J1939Nm\_TxConfirmation J1939Nm.h The lower layer communication interface module

J1939Tp\_RxIndication J1939Tp.h Indication of a received PDU from a lower layer

J1939Tp\_TxConfirmation J1939Tp.h The lower layer communication interface module

Mirror\_ReportCanFrame Mirror.h Reports a received or transmitted CAN frame. All

PduR\_CanIfRxIndication PduR\_CanIf.h Indication of a received PDU from a lower layer

PduR\_CanIfTxConfirmation PduR\_CanIf.h The lower layer communication interface module

Xcp\_CanIfRxIndication Xcp.h Indication of a received PDU from a lower layer

Xcp\_CanIfTxConfirmation Xcp.h The lower layer communication interface module

In this section all interfaces are listed, where the target function of any upper layer to be called has to be set up by configuration. These callback services are specified and implemented in the upper communication modules, which use [CanIf](#page-14-1) according to the AUTOSAR BSW architecture. The specific callback notification is specified in the

As far the interface name is not specified to be mandatory, no callback is performed, if no API name is configured. This section describes only the content of notification of

<User\_NotificationName> - This condition is applied for such interface services which will be implemented in the upper layer and called by [CanIf](#page-14-1). This condition displays the symbolic name of the functional group in a callback service in the corresponding upper layer module. Each upper layer module can define no, one or several callback services for the same functionality (i.e. *transmit confirmation*). The dispatch

122 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

corresponding SWS document (see [chapter](#page-16-0) [3](#page-16-0) ["Related documentation"](#page-16-0)).

the callback, the call context inside [CanIf](#page-14-1) and exact time by the call event.

The upper layer module provides the *Service ID* of the following functions.

*API Function Header File Description*

c*()*

<span id="page-121-0"></span>**8.6.3 Configurable interfaces**

is ensured by the [L-SDU](#page-14-3) ID.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-122-0"></span>**8.6.3.1 <User\_TriggerTransmit>**

*Service Name* <User\_TriggerTransmit>

*Sync/Async* Synchronous

*Parameters (out)* None

<span id="page-122-1"></span>)

*Syntax* Std\_ReturnType <User\_TriggerTransmit> ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Available via* Configuration parameter CanIfPublicCddHeaderFile

(interrupt mode) or on task level (polling mode).

[CanIfTxPduUserTriggerTransmitName](#page-178-1)).c*()*

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

Note: This callback service is called by [CanIf](#page-14-1) and implemented in the corresponding

Note: The call context of [<User\\_TriggerTransmit>\(\)](#page-122-1) is either on interrupt level

**[SWS\_CANIF\_00888]** dConfiguration of [<User\\_TriggerTransmit>\(\)](#page-122-1): The upper layer module, which provides the TriggerTransmit callback service, has to be configured by [CanIfTxPduUserTxConfirmationUL](#page-179-0) (see [CanIfTxPduUserTxCon](#page-179-0)[firmationUL](#page-179-0)). If no upper layer modules are configured, no TriggerTransmit callback service is executed and therefore *Trigger Transmit* functionality is not supported

**[SWS\_CANIF\_00889]** dConfiguration of [<User\\_TriggerTransmit>\(\)](#page-122-1): The name of the API [<User\\_TriggerTransmit>\(\)](#page-122-1) which is called by [CanIf](#page-14-1) shall be configured for [CanIf](#page-14-1) by parameter [CanIfTxPduUserTriggerTransmitName](#page-178-1) (see

Note: If [CanIfTxPduTriggerTransmit](#page-177-1) is not specified or FALSE, no upper layer modules have to be configured for *Trigger Transmit*. Therefore, [<User\\_Trigger-](#page-122-1)[Transmit>\(\)](#page-122-1) will not be called and [CanIfTxPduUserTxConfirmationUL](#page-179-0) as well

123 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

as [CanIfTxPduUserTriggerTransmitName](#page-178-1) need not to be configured.

upper layer module. It is called in case of a *Trigger Transmit* request of [CanDrv](#page-14-5).

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

**mit>** d

c*()*

for that PDU.c*()*

**[SWS\_CANIF\_00886] Definition of configurable interface <User\_TriggerTrans-**

**[SWS\_CANIF\_00890]** dConfiguration of [<User\\_TriggerTransmit>\(\)](#page-122-1): If [CanI](#page-179-0)[fTxPduUserTxConfirmationUL](#page-179-0) is set to PDUR, [CanIfTxPduUserTrigger-](#page-178-1)

**[SWS\_CANIF\_00891]** dConfiguration of [<User\\_TriggerTransmit>\(\)](#page-122-1): If [CanI](#page-179-0)[fTxPduUserTxConfirmationUL](#page-179-0) is set to CDD, the name of the API [<User\\_Trig](#page-122-1)[gerTransmit>\(\)](#page-122-1) has to be configured via parameter [CanIfTxPduUserTrigger-](#page-178-1)

<span id="page-123-2"></span>**[SWS\_CANIF\_00011] Definition of configurable interface <User\_TxConfirmation>**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

Note: This callback service is called by [CanIf](#page-14-1) and implemented in the corresponding

Note: This type of confirmation callback service is mainly designed for [PduR](#page-14-6), [CanNm](#page-14-7),

Note: The call context of [<User\\_TxConfirmation>\(\)](#page-123-1) is either on interrupt level

**[SWS\_CANIF\_00438]** dConfiguration of [<User\\_TxConfirmation>\(\)](#page-123-1): The upper layer module, which provides this callback service, has to be configured by [CanI](#page-179-0)[fTxPduUserTxConfirmationUL](#page-179-0). If no upper layer modules are configured for *transmit confirmation* using [<User\\_TxConfirmation>\(\)](#page-123-1), no *transmit confirmation* is ex-

124 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

upper layer module. It is called in case of a *transmit confirmation* of [CanDrv](#page-14-5).

Note: Parameter TxPduId is derived from <User> configuration.

(interrupt mode) or on task level (polling mode).

[TransmitName](#page-178-1) must be PduR\_CanIfTriggerTransmit.c*()*

[TransmitName](#page-178-1).c*()*

d

c*()*

ecuted.c*()*

<span id="page-123-0"></span>**8.6.3.2 <User\_TxConfirmation>**

*Service Name* <User\_TxConfirmation>

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

and [CanTp](#page-14-8), but not exclusive.

*Syntax* void <User\_TxConfirmation> (

)

<span id="page-123-1"></span>PduIdType TxPduId, Std\_ReturnType result

failure to transmit a PDU. *Available via* Configuration parameter CanIfPublicCddHeaderFile

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

**[SWS\_CANIF\_00542]** dConfiguration of [<User\\_TxConfirmation>\(\)](#page-123-1): The name of the API [<User\\_TxConfirmation>\(\)](#page-123-1) which is called by [CanIf](#page-14-1) shall be configured

Note: If *transmit confirmations* are not necessary or no upper layer modules are configured for *transmit confirmations* and thus [<User\\_TxConfirmation>\(\)](#page-123-1) shall not be called, [CanIfTxPduUserTxConfirmationUL](#page-179-0) and [CanIfTxPduUserTxConfir-](#page-179-1)

**[SWS\_CANIF\_00439]** dConfiguration of [<User\\_TxConfirmation>\(\)](#page-123-1): If [CanIfTx-](#page-179-0)[PduUserTxConfirmationUL](#page-179-0) is set to PDUR, [CanIfTxPduUserTxConfirmation-](#page-179-1)

**[SWS\_CANIF\_00543]** dConfiguration of [<User\\_TxConfirmation>\(\)](#page-123-1): If [CanIfTx-](#page-179-0)[PduUserTxConfirmationUL](#page-179-0) is set to CAN\_NM, [CanIfTxPduUserTxConfirma-](#page-179-1)

If at least one [CanIf](#page-14-1) Tx [L-SDU](#page-14-3) is configured with CanNm\_TxConfirmation(), which means [CanIfTxPduUserTxConfirmationUL](#page-179-0) equals CAN\_NM, the [CanNm](#page-14-7) configuration parameter CANNM\_IMMEDIATE\_TXCONF\_ENABLED must be set to FALSE (for [CanNm](#page-14-7) related details see [\[4,](#page-16-5) Specification of CAN Network Management],

**[SWS\_CANIF\_00858]** dConfiguration of [<User\\_TxConfirmation>\(\)](#page-123-1): If [CanIfTx-](#page-179-0)[PduUserTxConfirmationUL](#page-179-0) is set to J1939NM, [CanIfTxPduUserTxConfirma-](#page-179-1)

**[SWS\_CANIF\_00544]** dConfiguration of [<User\\_TxConfirmation>\(\)](#page-123-1): If [CanIfTx-](#page-179-0)[PduUserTxConfirmationUL](#page-179-0) is set to J1939TP, [CanIfTxPduUserTxConfirma-](#page-179-1)

**[SWS\_CANIF\_00550]** dConfiguration of [<User\\_TxConfirmation>\(\)](#page-123-1): If [CanIfTx-](#page-179-0)[PduUserTxConfirmationUL](#page-179-0) is set to CAN\_TP, [CanIfTxPduUserTxConfirma-](#page-179-1)

**[SWS\_CANIF\_00556]** dConfiguration of [<User\\_TxConfirmation>\(\)](#page-123-1): If [CanIfTx-](#page-179-0)[PduUserTxConfirmationUL](#page-179-0) is set to XCP, [CanIfTxPduUserTxConfirmation-](#page-179-1)

**[SWS\_CANIF\_00551]** dConfiguration of [<User\\_TxConfirmation>\(\)](#page-123-1): If [CanIfTx-](#page-179-0)[PduUserTxConfirmationUL](#page-179-0) is set to CDD, the name of the API [<User\\_TxCon](#page-123-1)[firmation>\(\)](#page-123-1) has to be configured via parameter [CanIfTxPduUserTxConfir-](#page-179-1)

**[SWS\_CANIF\_00879]** dConfiguration of [<User\\_TxConfirmation>\(\)](#page-123-1): If [CanIfTx-](#page-179-0)[PduUserTxConfirmationUL](#page-179-0) is set to CAN\_TSYN, [CanIfTxPduUserTxConfirma-](#page-179-1)

125 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

for [CanIf](#page-14-1) by parameter [CanIfTxPduUserTxConfirmationName](#page-179-1).c*()*

[mationName](#page-179-1) need not to be configured.

Hint (Dependency to another module):

[SWS\_CANNM\_00284]).

[mationName](#page-179-1).c*()*

[Name](#page-179-1) must be PduR\_CanIfTxConfirmation.c*()*

[tionName](#page-179-1) must be CanNm\_TxConfirmation.c*()*

[tionName](#page-179-1) must be J1939Nm\_TxConfirmation.c*()*

[tionName](#page-179-1) must be J1939Tp\_TxConfirmation.c*()*

[tionName](#page-179-1) must be CanTp\_TxConfirmation.c*()*

[Name](#page-179-1) must be Xcp\_CanIfTxConfirmation.c*()*

[tionName](#page-179-1) must be CanTSyn\_TxConfirmation.c*()*

<span id="page-125-0"></span>**8.6.3.3 <User\_RxIndication>**

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Can\\_01003\)](#page-25-17)*

<PduInfoPtr> is valid.

[UserRxIndicationUL](#page-188-0).c*()*

not to be configured.

*Service Name* <User\_RxIndication>

*Syntax* void <User\_RxIndication> (

)

<span id="page-125-2"></span>PduIdType RxPduId,

*Parameters (in)* RxPduId ID of the received PDU.

*Available via* Configuration parameter CanIfPublicCddHeaderFile

module after passing all filters and validation checks.

[CanIfRxPduUserRxIndicationUL](#page-188-0)).

*rupt mode*) or on task level (*polling mode*).

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

Note: This service indicates a successful *reception* of an *L-SDU* to the upper layer

Note: This callback service is called by [CanIf](#page-14-1) and implemented in the configured upper layer module (e.g. [PduR](#page-14-6), [CanNm](#page-14-7), [CanTp](#page-14-8), etc.) if configured accordingly (see

Note: Until [<User\\_RxIndication>\(\)](#page-125-2) returns, [CanIf](#page-14-1) will not access <PduInfoPtr>. The <PduInfoPtr> is only valid and can be used by upper layers, until the indication returns. [CanIf](#page-14-1) guarantees that the number of configured bytes for this

Note: The call context of [<User\\_RxIndication>\(\)](#page-125-2) is either on interrupt level (*inter-*

**[SWS\_CANIF\_00441]** dConfiguration of [<User\\_RxIndication>\(\)](#page-125-2): The upper layer module, which provides this callback service, has to be configured by [CanIfRxPdu-](#page-188-0)

**[SWS\_CANIF\_00552]** dConfiguration of [<User\\_RxIndication>\(\)](#page-125-2): The name of the API [<User\\_RxIndication>\(\)](#page-125-2) which will be called by [CanIf](#page-14-1) shall be configured

Note: If *receive indications* are not necessary or no upper layer modules are configured for *receive indications* and thus [<User\\_RxIndication>\(\)](#page-125-2) shall not be called, [Can-](#page-188-0)[IfRxPduUserRxIndicationUL](#page-188-0) and [CanIfRxPduUserRxIndicationName](#page-188-1) need

126 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

for [CanIf](#page-14-1) by parameter [CanIfRxPduUserRxIndicationName](#page-188-1).c*()*

<span id="page-125-1"></span>**[SWS\_CANIF\_00012] Definition of configurable interface <User\_RxIndication>** d

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

**[SWS\_CANIF\_00442]** dConfiguration of [<User\\_RxIndication>\(\)](#page-125-2): If [CanIfRxP](#page-188-0)[duUserRxIndicationUL](#page-188-0) is set to PDUR, [CanIfRxPduUserRxIndicationName](#page-188-1)

**[SWS\_CANIF\_00445]** dConfiguration of [<User\\_RxIndication>\(\)](#page-125-2): If [CanIfRxP](#page-188-0)[duUserRxIndicationUL](#page-188-0) is set to CAN\_NM, [CanIfRxPduUserRxIndicationName](#page-188-1)

The value passed to CanNm via the API parameter CanNmRxPduId refers to the CanNm channel handle within the CanNm module (for [CanNm](#page-14-7) related details see [\[4,](#page-16-5) Specifica-

**[SWS\_CANIF\_00859]** dConfiguration of [<User\\_RxIndication>\(\)](#page-125-2): If [CanIfRxP](#page-188-0)[duUserRxIndicationUL](#page-188-0) is set to J1939NM, [CanIfRxPduUserRxIndication-](#page-188-1)

**[SWS\_CANIF\_00448]** dConfiguration of [<User\\_RxIndication>\(\)](#page-125-2): If [CanIfRxP](#page-188-0)[duUserRxIndicationUL](#page-188-0) is set to CAN\_TP, [CanIfRxPduUserRxIndicationName](#page-188-1)

**[SWS\_CANIF\_00554]** dConfiguration of [<User\\_RxIndication>\(\)](#page-125-2): If [CanIfRxP](#page-188-0)[duUserRxIndicationUL](#page-188-0) is set to J1939TP, [CanIfRxPduUserRxIndication-](#page-188-1)

**[SWS\_CANIF\_00555]** dConfiguration of [<User\\_RxIndication>\(\)](#page-125-2): If [CanIfRx-](#page-188-0)[PduUserRxIndicationUL](#page-188-0) is set to XCP, [CanIfRxPduUserRxIndicationName](#page-188-1)

**[SWS\_CANIF\_00557]** dConfiguration of [<User\\_RxIndication>\(\)](#page-125-2): If [CanIfRxP](#page-188-0)[duUserRxIndicationUL](#page-188-0) is set to CDD the name of the API has to be configured via

**[SWS\_CANIF\_00880]** dConfiguration of [<User\\_RxIndication>\(\)](#page-125-2): If [CanIfRxP](#page-188-0)[duUserRxIndicationUL](#page-188-0) is set to CAN\_TSYN, [CanIfRxPduUserRxIndication-](#page-188-1)

<span id="page-126-1"></span>**[SWS\_CANIF\_00532] Definition of configurable interface <User\_ValidateWakeup**

5

127 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

EcuM\_WakeupSourceType sources

*Reentrancy* Non Reentrant (defined within providing upper layer module)

must be PduR\_CanIfRxIndication.c*()*

must be CanNm\_RxIndication.c*()*

tion of CAN Network Management]).

must be CanTp\_RxIndication.c*()*

[Name](#page-188-1) must be J1939Nm\_RxIndication.c*()*

[Name](#page-188-1) must be J1939Tp\_RxIndication.c*()*

[Name](#page-188-1) must be CanTSyn\_RxIndication.c*()*

<span id="page-126-0"></span>**8.6.3.4 <User\_ValidateWakeupEvent>**

*Service Name* <User\_ValidateWakeupEvent>

)

*Sync/Async* Synchronous

*Syntax* void <User\_ValidateWakeupEvent> (

**Event>** d

parameter [CanIfRxPduUserRxIndicationName](#page-188-1).c*()*

must be Xcp\_CanIfRxIndication.c*()*

4 *Parameters (in)* sources Validated CAN wakeup events. Every CAN controller or CAN

*Description* This service indicates if a wake up event initiated from the wake up source (CAN controller or

Note: This callback service is mainly implemented in and used by the *ECU State Man-*

Note: The [CanIf](#page-14-1) calls this callback service. It is implemented by the configured upper layer module. It is called only during the call of [CanIf\\_CheckValidation\(\)](#page-96-3) if a first CAN L-PDU reception event after a wake up event has been occurred at the

Note: The call context of <User\_ValidateWakeupEvent>() is either on interrupt

Note: The callback service <User\_ValidateWakeupEvent>() is in general re-

**[SWS\_CANIF\_00659]** dConfiguration of <User\_ValidateWakeupEvent>(): If no validation is needed, this API can be omitted by disabling [CanIfPublicWake-](#page-167-0)

**[SWS\_CANIF\_00456]** dConfiguration of <User\_ValidateWakeupEvent>(): The upper layer module which provides this callback service has to be configured by [Can-](#page-201-0)

• If no upper layer modules are configured for wake up notification using <User\_- ValidateWakeupEvent>(), no wake up notification needs to be configured. [CanIfDispatchUserValidateWakeupEventUL](#page-201-0) needs not to be configured.

• If wake up is not supported ([CanIfCtrlWakeupSupport](#page-204-3) and [CanIfTr](#page-209-0)[cvWakeupSupport](#page-209-0) equal FALSE, [CanIfDispatchUserValidateWakeu-](#page-201-0)

**[SWS\_CANIF\_00563]** dConfiguration of <User\_ValidateWakeupEvent>(): If [CanIfDispatchUserValidateWakeupEventUL](#page-201-0) is set to ECUM, [CanIfDis](#page-201-1)[patchUserValidateWakeupEventName](#page-201-1) must be EcuM\_ValidateWakeu-

**[SWS\_CANIF\_00564]** dConfiguration of <User\_ValidateWakeupEvent>(): If [CanIfDispatchUserValidateWakeupEventUL](#page-201-0) is set to CDD the name of the API

128 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

entrant for multiple CAN Controller usage, but not for the same CAN Controller

*Available via* Configuration parameter CanIfPublicCddHeaderFile

*ager* module (see [\[13,](#page-16-14) Specification of ECU State Manager]).

level (interrupt mode) or on task level (polling mode).

[IfDispatchUserValidateWakeupEventUL](#page-201-0), but:

[pEventUL](#page-201-0) is not configurable.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

corresponding [CAN Controller](#page-14-2).

[upCheckValidSupport](#page-167-0).c*()*

c*()*

c*()*

pEvent.c*()*

transceiver can be a separate wakeup source.

transceiver) after a former request to the CAN Driver or CAN Transceiver Driver module is valid.

has to be configured via parameter [CanIfDispatchUserValidateWakeupEvent-](#page-201-1)

<span id="page-128-1"></span>**[SWS\_CANIF\_00014] Definition of configurable interface <User\_ControllerBus**

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Description* This service indicates a bus-off event to the corresponding upper layer module (mainly the CAN

Note: This callback service is mainly implemented in and used by [CanSm](#page-14-9) (see [\[3,](#page-16-4)

Note: This callback service is called by [CanIf](#page-14-1) and implemented by the configured upper layer module. It is called in case of a *BusOff notification* via [CanIf\\_Controller-](#page-110-7)[BusOff\(\)](#page-110-7) of the [CanDrv](#page-14-5). The delivered parameter ControllerId of the service

Note: The call context of <User\_ControllerBusOff>() is either on interrupt level

Note: The callback service <User\_ControllerBusOff>() is in general re-entrant

Note: Before re-initialization/restart during *BusOff recovery* is executed <User\_ControllerBusOff>() is performed only once in case of multiple *BusOff events* at [CAN](#page-14-2)

**[SWS\_CANIF\_00450]** dConfiguration of <User\_ControllerBusOff>(): The upper layer module which provides this callback service has to be configured by [CanIfDis-](#page-199-0)

129 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

for multiple [CAN Controller](#page-14-2) usage, but not for the same [CAN Controller](#page-14-2).

[CanIf\\_ControllerBusOff\(\)](#page-110-7) is passed to the upper layer module.

controller, at which a BusOff occurred.

[Name](#page-201-1).c*()*

**Off>** d

<span id="page-128-0"></span>**8.6.3.5 <User\_ControllerBusOff>**

*Service Name* <User\_ControllerBusOff>

Specification of CAN State Manager]).

(*interrupt mode*) or on task level (*polling mode*).

**Configuration of <User\_ControllerBusOff>()**

[patchUserCtrlBusOffUL](#page-199-0).c*()*

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Can\\_01029\)](#page-25-18)*

[Controller](#page-14-2).

)

*Syntax* void <User\_ControllerBusOff> (

uint8 ControllerId

*Reentrancy* Non Reentrant (defined within providing upper layer module)

State Manager module). *Available via* Configuration parameter CanIfPublicCddHeaderFile

**[SWS\_CANIF\_00558]** dConfiguration of <User\_ControllerBusOff>(): The name of the API <User\_ControllerBusOff>() which will be called by CanIf shall be configured for CanIf by parameter [CanIfDispatchUserCtrlBusOffName](#page-198-0).c*()*

**[SWS\_CANIF\_00524]** dConfiguration of <User\_ControllerBusOff>(): At least one upper layer module and hence an API of <User\_ControllerBusOff>() has mandatorily to be configured, which CanIf can call in case of an occurred call of

<span id="page-129-1"></span>**[SWS\_CANIF\_00559]** dConfiguration of <User\_ControllerBusOff>(): If [Can-](#page-199-0)[IfDispatchUserCtrlBusOffUL](#page-199-0) is set to CAN\_SM, [CanIfDispatchUserCtrlBu-](#page-198-0)

<span id="page-129-2"></span>**[SWS\_CANIF\_00560]** dConfiguration of <User\_ControllerBusOff>(): If [Can-](#page-199-0)[IfDispatchUserCtrlBusOffUL](#page-199-0) is set to CDD the name of the API has to be config-

<span id="page-129-3"></span>**[SWS\_CANIF\_00821] Definition of configurable interface <User\_ConfirmPnAvail-**

*Parameters (in)* TransceiverId Abstract CanIf TransceiverId, which is assigned to a CAN

*Description* This service indicates that the CAN transceiver is running in PN communication mode.

Note: This callback service is mainly implemented in and used by [CanSm](#page-14-9) (see [\[3,](#page-16-4)

Note: The call context of <User\_ConfirmPnAvailability>() is either on interrupt

Note: The callback service <User\_ConfirmPnAvailability>() is in general re-

130 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

entrant for multiple CAN Controller usage, but not for the same CAN Controller

transceiver, which was checked for PN availability.

[CanIf\\_ControllerBusOff\(\)](#page-110-7).c*()*

<span id="page-129-0"></span>**8.6.3.6 <User\_ConfirmPnAvailability>**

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

c*()*

[sOffName](#page-198-0) must be CanSM\_ControllerBusOff.c*()*

ured via parameter [CanIfDispatchUserCtrlBusOffName](#page-198-0).c*()*

<span id="page-130-3"></span>**[SWS\_CANIF\_00823]** dConfiguration of <User\_ConfirmPnAvailability>(): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00753\]](#page-112-2)), has to be configurable by [CanIfDispatchUserConfirmPnAvailabilityUL](#page-198-1) if [CanIfPublicPn-](#page-164-1)

<span id="page-130-4"></span>**[SWS\_CANIF\_00824]** dConfiguration of <User\_ConfirmPnAvailability>() : The name of <User\_ConfirmPnAvailability>() shall be configurable by [CanIfDispatchUserConfirmPnAvailabilityName](#page-197-0) if [CanIfPublicPnSup-](#page-164-1)

<span id="page-130-5"></span>**[SWS\_CANIF\_00825]** dConfiguration of <User\_ConfirmPnAvailability>(): It shall be configurable by [CanIfPublicPnSupport](#page-164-1) and [CanIfPublicTrcvPnEn](#page-166-3)[able](#page-166-3), if [CanIf](#page-14-1) supports this service (False: not supported, True: supported)c*()*

**[SWS\_CANIF\_00826]** dConfiguration of <User\_ConfirmPnAvailability>(): If [CanIfDispatchUserConfirmPnAvailabilityUL](#page-198-1) is set to CAN\_SM, [CanIfDis](#page-197-0)[patchUserConfirmPnAvailabilityName](#page-197-0) must be CanSM\_ConfirmPnAvail-

**[SWS\_CANIF\_00827]** dConfiguration of <User\_ConfirmPnAvailability>(): If [CanIfDispatchUserConfirmPnAvailabilityUL](#page-198-1) is set to CDD, the name of the service has to be configurable via parameter [CanIfDispatchUserConfirmP-](#page-197-0)

<span id="page-130-2"></span>**[SWS\_CANIF\_91017]**{DRAFT} **Definition of configurable interface <User\_Confirm**

*Parameters (in)* ControllerId Abstract CanIf ControllerId, which is assigned to a CAN

*Description* This service indicates that the CAN controller is running in PN communication mode.

Note: This callback service is mainly implemented in and used by [CanSm](#page-14-9) (see [\[3,](#page-16-4)

131 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-130-1"></span>controller, which was checked for PN availability.

[Support](#page-164-1) equals True and [CanIfPublicTrcvPnEnable](#page-166-3) equals True.c*()*

[port](#page-164-1) equals True and [CanIfPublicTrcvPnEnable](#page-166-3) equals True.c*()*

ability.c*()*

[nAvailabilityName](#page-197-0).c*()*

**CtrlPnAvailability>** d

<span id="page-130-0"></span>**8.6.3.7 <User\_ConfirmCtrlPnAvailability>**

*Service Name* <User\_ConfirmCtrlPnAvailability> (draft)

)

*Sync/Async* Synchronous

*Available via* configurable

Specification of CAN State Manager]).

c*()*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <User\_ConfirmCtrlPnAvailability> ( uint8 ControllerId

**Tags:** atp.Status=draft

*Reentrancy* Non Reentrant (defined within providing upper layer module)

Note: The call context of [<User\\_ConfirmCtrlPnAvailability>\(\)](#page-130-1) is either on

<span id="page-131-2"></span>**[SWS\_CANIF\_00958]** dConfiguration of [<User\\_ConfirmCtrlPnAvailability>](#page-130-1) [\(\)](#page-130-1): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00963\]](#page-112-3)), has to be configurable by [CanIfDispatchUserConfirmCtrlPnAvailabilityUL](#page-197-1) if [CanIf-](#page-164-1)[PublicPnSupport](#page-164-1) equals True and [CanIfPublicCtrlPnEnable](#page-163-0) equals True.c

<span id="page-131-3"></span>**[SWS\_CANIF\_00959]** dConfiguration of [<User\\_ConfirmCtrlPnAvailability>](#page-130-1) [\(\)](#page-130-1): The name of [<User\\_ConfirmCtrlPnAvailability>\(\)](#page-130-1) shall be configurable by [CanIfDispatchUserConfirmCtrlPnAvailabilityName](#page-196-0) if [CanIfPublicP-](#page-164-1)

<span id="page-131-4"></span>**[SWS\_CANIF\_00960]** dConfiguration of [<User\\_ConfirmCtrlPnAvailability>](#page-130-1) [\(\)](#page-130-1): It shall be configurable by [CanIfPublicPnSupport](#page-164-1) and [CanIfPublicCtrlP](#page-163-0)[nEnable](#page-163-0), if [CanIf](#page-14-1) supports this service (False: not supported, True: supported)c

<span id="page-131-5"></span>**[SWS\_CANIF\_00961]** dConfiguration of [<User\\_ConfirmCtrlPnAvailability>](#page-130-1) [\(\)](#page-130-1): If [CanIfDispatchUserConfirmCtrlPnAvailabilityUL](#page-197-1) is set to CAN\_SM, [CanIfDispatchUserConfirmCtrlPnAvailabilityName](#page-196-0) must be CanSM\_Con-

<span id="page-131-6"></span>**[SWS\_CANIF\_00962]** dConfiguration of [<User\\_ConfirmCtrlPnAvailability>](#page-130-1) [\(\)](#page-130-1): If [CanIfDispatchUserConfirmCtrlPnAvailabilityUL](#page-197-1) is set to CDD, the name of the service has to be configurable via parameter [CanIfDispatchUserCon-](#page-196-0)

<span id="page-131-7"></span>**[SWS\_CANIF\_00788] Definition of configurable interface <User\_ClearTrcvWuf**

*Parameters (in)* TransceiverId Abstracted CanIf TransceiverId, for which this function was called.

*Description* This service indicates that the CAN transceiver has cleared the WufFlag. This function is called

132 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[nSupport](#page-164-1) equals True and [CanIfPublicCtrlPnEnable](#page-163-0) equals True.c*()*

interrupt level (interrupt mode) or on task level (polling mode).

*()*

*()*

firmCtrlPnAvailability.c*()*

**FlagIndication>** d

[firmCtrlPnAvailabilityName](#page-196-0).c*()*

<span id="page-131-0"></span>**8.6.3.8 <User\_ClearTrcvWufFlagIndication>**

*Service Name* <User\_ClearTrcvWufFlagIndication>

<span id="page-131-1"></span>)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

*Syntax* void <User\_ClearTrcvWufFlagIndication> ( uint8 TransceiverId

in CanIf\_ClearTrcvWufFlagIndication.

*Available via* Configuration parameter CanIfPublicCddHeaderFile

Note: This callback service is mainly implemented in and used by [CanSm](#page-14-9) (see [\[3,](#page-16-4)

Note: The call context of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-131-1) is either on

Note: The callback service [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-131-1) is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

<span id="page-132-2"></span>**[SWS\_CANIF\_00794]** dConfiguration of [<User\\_ClearTrcvWufFlagIndication>](#page-131-1) [\(\)](#page-131-1): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00757\]](#page-113-2)), has to be configurable by [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-196-1) if [CanIfPublicPnSupport](#page-164-1) equals True and [CanIfPublicTrcvPnEnable](#page-166-3) equals

<span id="page-132-3"></span>**[SWS\_CANIF\_00795]** dConfiguration of [<User\\_ClearTrcvWufFlagIndication>](#page-131-1) [\(\)](#page-131-1): The name of [<User\\_ClearTrcvWufFlagIndication>\(\)](#page-131-1) shall be configurable by [CanIfDispatchUserClearTrcvWufFlagIndicationName](#page-195-0) if [CanIf-](#page-164-1)[PublicPnSupport](#page-164-1) equals True and [CanIfPublicTrcvPnEnable](#page-166-3) equals True.c

<span id="page-132-4"></span>**[SWS\_CANIF\_00796]** dConfiguration of [<User\\_ClearTrcvWufFlagIndication>](#page-131-1) [\(\)](#page-131-1): It shall be configurable by [CanIfPublicPnSupport](#page-164-1) and [CanIfPublicTrcvP](#page-166-3)[nEnable](#page-166-3), if [CanIf](#page-14-1) supports this service (False: not supported, True: supported)c

**[SWS\_CANIF\_00797]** dConfiguration of [<User\\_ClearTrcvWufFlagIndication>](#page-131-1) [\(\)](#page-131-1): If [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-196-1) is set to CAN\_SM, [CanIfDispatchUserClearTrcvWufFlagIndicationName](#page-195-0) must be CanSM\_-

**[SWS\_CANIF\_00798]** dConfiguration of [<User\\_ClearTrcvWufFlagIndication>](#page-131-1) [\(\)](#page-131-1): If [CanIfDispatchUserClearTrcvWufFlagIndicationUL](#page-196-1) is set to CDD, the name of the service has to be configurable via parameter [CanIfDispatchUser-](#page-195-0)

<span id="page-132-5"></span>**[SWS\_CANIF\_00814] Definition of configurable interface <User\_CheckTrcvWake**

<span id="page-132-1"></span>5

133 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

interrupt level (interrupt mode) or on task level (polling mode).

Specification of CAN State Manager]).

ClearTrcvWufFlagIndication.c*()*

**FlagIndication>** d

[ClearTrcvWufFlagIndicationName](#page-195-0).c*()*

<span id="page-132-0"></span>**8.6.3.9 <User\_CheckTrcvWakeFlagIndication>**

*Service Name* <User\_CheckTrcvWakeFlagIndication>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void <User\_CheckTrcvWakeFlagIndication> ( uint8 TransceiverId

True.c*()*

*()*

*()*

4 *Parameters (in)* TransceiverId Abstracted CanIf TransceiverId, for which this function was called.

*Description* This service indicates that the wake up flag in the CAN transceiver is set. This function is called

Note: This callback service is mainly implemented in and used by [CanSm](#page-14-9) (see [\[3,](#page-16-4)

Note: The call context of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-132-1) is either on

Note: The callback service [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-132-1) is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

<span id="page-133-0"></span>**[SWS\_CANIF\_00800]** dConfiguration of [<User\\_CheckTrcvWakeFlagIndica](#page-132-1)[tion>\(\)](#page-132-1): The upper layer module, which is called (see [\[SWS\\_CANIF\\_00759\]](#page-114-2)), has to be configurable by [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-195-1) if [CanIfPublicPnSupport](#page-164-1) equals True and [CanIfPublicTrcvPnEnable](#page-166-3) equals

<span id="page-133-1"></span>**[SWS\_CANIF\_00801]** dConfiguration of [<User\\_CheckTrcvWakeFlagIndica](#page-132-1)[tion>\(\)](#page-132-1): The name of [<User\\_CheckTrcvWakeFlagIndication>\(\)](#page-132-1) shall be configurable by [CanIfDispatchUserCheckTrcvWakeFlagIndicationName](#page-194-2) if [CanIfPublicPnSupport](#page-164-1) equals True and [CanIfPublicTrcvPnEnable](#page-166-3) equals

<span id="page-133-2"></span>**[SWS\_CANIF\_00802]** dConfiguration of [<User\\_CheckTrcvWakeFlagIndica](#page-132-1)[tion>\(\)](#page-132-1): It shall be configurable by [CanIfPublicPnSupport](#page-164-1) and [CanIfPublic-](#page-166-3)[TrcvPnEnable](#page-166-3), if [CanIf](#page-14-1) supports this service (False: not supported, True: sup-

**[SWS\_CANIF\_00803]** dConfiguration of [<User\\_CheckTrcvWakeFlagIndica](#page-132-1)[tion>\(\)](#page-132-1): If [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-195-1) is set to CAN\_SM, [CanIfDispatchUserCheckTrcvWakeFlagIndicationName](#page-194-2) must be

**[SWS\_CANIF\_00804]** dConfiguration of [<User\\_CheckTrcvWakeFlagIndica](#page-132-1)[tion>\(\)](#page-132-1): If [CanIfDispatchUserCheckTrcvWakeFlagIndicationUL](#page-195-1) is set to CDD, the name of the service has to be configurable via parameter [CanIfDis-](#page-194-2)

134 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

in CanIf\_CheckTrcvWakeFlagIndication.

*Available via* Configuration parameter CanIfPublicCddHeaderFile

interrupt level (interrupt mode) or on task level (polling mode).

CanSM\_CheckTransceiverWakeFlagIndication.c*()*

[patchUserCheckTrcvWakeFlagIndicationName](#page-194-2).c*()*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

Specification of CAN State Manager]).

c*()*

True.c*()*

True.c*()*

ported)c*()*

<span id="page-134-0"></span>**8.6.3.10 <User\_ControllerModeIndication>**

*Service Name* <User\_ControllerModeIndication>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <User\_ControllerModeIndication> ( uint8 ControllerId,

*Available via* Configuration parameter CanIfPublicCddHeaderFile

Note: The upper layer module provides the Service ID.

[CanIfDispatchUserCtrlModeIndicationUL](#page-200-0).c*()*

Specification of CAN State Manager]).

**Indication>** d

*Parameters (in)*

(polling mode).

c*()*

<span id="page-134-2"></span>**[SWS\_CANIF\_00687] Definition of configurable interface <User\_ControllerMode**

ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

<span id="page-134-1"></span>controller, at which a controller state transition occurred.

Can\_ControllerStateType ControllerMode

ControllerMode Notified CAN controller mode

(mainly the CAN State Manager module).

ControllerMode of [<User\\_ControllerModeIndication>\(\)](#page-134-1).

Note: For different upper layer users different service names shall be used.

*Description* This service indicates a CAN controller state transition to the corresponding upper layer module

Note: This callback service is mainly implemented in and used by [CanSm](#page-14-9) (see [\[3,](#page-16-4)

Note: The [CanIf](#page-14-1) calls this callback service. It is implemented by the configured upper layer module. It is called in case of a *state transition notification* via [CanIf\\_-](#page-115-1) [ControllerModeIndication\(\)](#page-115-1) of the [CanDrv](#page-14-5). The delivered parameter ControllerId of the service [CanIf\\_ControllerModeIndication\(\)](#page-115-1) is passed to the upper layer module. The delivered parameter ControllerMode of the service [CanIf\\_ControllerModeIndication\(\)](#page-115-1) is mapped to the appropriate parameter

Note: The call context of [<User\\_ControllerModeIndication>\(\)](#page-134-1) is on task level

Note: The callback service [<User\\_ControllerModeIndication>\(\)](#page-134-1) is in general re-entrant for multiple CAN Controller usage, but not for the same CAN Controller

**[SWS\_CANIF\_00689]** dConfiguration of [<User\\_ControllerModeIndication>\(\)](#page-134-1) [:](#page-134-1) The upper layer module which provides this callback service has to be configured by

**[SWS\_CANIF\_00690]** dConfiguration of [<User\\_ControllerModeIndication>\(\)](#page-134-1) [:](#page-134-1) The name of [<User\\_ControllerModeIndication>\(\)](#page-134-1) which is called by [CanIf](#page-14-1)

135 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

shall be configured for [CanIf](#page-14-1) by parameter [CanIfDispatchUserCtrlModeIndi](#page-199-1)[cationName](#page-199-1). This is only necessary if *state transition notifications* are configured via

<span id="page-135-1"></span>**[SWS\_CANIF\_00691]** dConfiguration of [<User\\_ControllerModeIndication>\(\)](#page-134-1) [:](#page-134-1) If [CanIfDispatchUserCtrlModeIndicationUL](#page-200-0) is set to CAN\_SM, [CanIfDis](#page-199-1)[patchUserCtrlModeIndicationName](#page-199-1) must be CanSM\_ControllerModeIndi-

<span id="page-135-2"></span>**[SWS\_CANIF\_00692]** dConfiguration of [<User\\_ControllerModeIndication>\(\)](#page-134-1) [:](#page-134-1) If [CanIfDispatchUserCtrlModeIndicationUL](#page-200-0) is set to CDD the name of the function has to be configured via parameter [CanIfDispatchUserCtrlModeIndi-](#page-199-1)

<span id="page-135-4"></span>**[SWS\_CANIF\_00693] Definition of configurable interface <User\_TrcvModeIndica-**

TransceiverId Abstracted CanIf TransceiverId which is assigned to a CAN

transceiver, at which a transceiver state transition occurred.

CanTrcv\_TrcvModeType TransceiverMode

TransceiverMode Notified CAN transceiver mode

*Description* This service indicates a CAN transceiver state transition to the corresponding upper layer module (mainly the CAN State Manager module).

Note: This callback service is mainly implemented in and used by [CanSm](#page-14-9) (see [\[3,](#page-16-4)

Note: The [CanIf](#page-14-1) calls this callback service. It is implemented by the configured upper layer module. It is called in case of a *state transition notification* via [CanIf\\_TrcvMod](#page-116-1)[eIndication\(\)](#page-116-1) of the [CanTrcv](#page-14-14). The delivered parameter Transceiver of the service [CanIf\\_TrcvModeIndication\(\)](#page-116-1) is mapped (as configured) to the appropriate parameter TransceiverId which will be passed to the upper layer module. The de[l](#page-116-1)ivered parameter TransceiverMode of the service [CanIf\\_TrcvModeIndication](#page-116-1)

136 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[CanIfDispatchUserCtrlModeIndicationUL](#page-200-0).c*()*

<span id="page-135-0"></span>**8.6.3.11 <User\_TrcvModeIndication>**

*Service Name* <User\_TrcvModeIndication>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <User\_TrcvModeIndication> (

*Available via* Configuration parameter CanIfPublicCddHeaderFile

Note: The upper layer module provides the Service ID.

Specification of CAN State Manager]).

<span id="page-135-3"></span>uint8 TransceiverId,

cation.c*()*

**tion>** d

*Parameters (in)*

c*()*

[cationName](#page-199-1).c*()*

[\(\)](#page-116-1) is mapped to the appropriate parameter TransceiverMode of [<User\\_TrcvMod-](#page-135-3)

• This callback service is in general re-entrant for multiple [CAN Transceiver](#page-14-14) us-

**[SWS\_CANIF\_00695]** dConfiguration of [<User\\_TrcvModeIndication>\(\)](#page-135-3): The upper layer module which provides this callback service has to be configured by [Can-](#page-200-1)

• If no upper layer modules are configured for *transceiver mode indications* using [<User\\_TrcvModeIndication>\(\)](#page-135-3), no *transceiver mode indication* needs to be configured. [CanIfDispatchUserTrcvModeIndicationUL](#page-200-1) needs not to be

• If transceivers are not supported ([CanIfTrcvDrvCfg](#page-207-1) is not configured, [Can-](#page-200-1)

If no upper layer modules are configured for *state transition notifications* using [<User\\_TrcvModeIndication>\(\)](#page-135-3), no *state transition notification* needs to be con-

**[SWS\_CANIF\_00696]** dConfiguration of [<User\\_TrcvModeIndication>\(\)](#page-135-3): The name of [<User\\_TrcvModeIndication>\(\)](#page-135-3) which will be called by [CanIf](#page-14-1) shall be configured for [CanIf](#page-14-1) by parameter [CanIfDispatchUserTrcvModeIndication-](#page-200-2)[Name](#page-200-2). This is only necessary if *state transition notifications* are configured via [Can-](#page-200-1)

<span id="page-136-0"></span>**[SWS\_CANIF\_00697]** dConfiguration of [<User\\_TrcvModeIndication>\(\)](#page-135-3): If [CanIfDispatchUserTrcvModeIndicationUL](#page-200-1) is set to CAN\_SM, [CanIfDis](#page-200-2)[patchUserTrcvModeIndicationName](#page-200-2) must be CanSM\_TransceiverMod-

<span id="page-136-1"></span>**[SWS\_CANIF\_00698]** dConfiguration of [<User\\_TrcvModeIndication>\(\)](#page-135-3): If [Can-](#page-200-1)[IfDispatchUserTrcvModeIndicationUL](#page-200-1) is set to CDD the name of the API has to be configured via parameter [CanIfDispatchUserTrcvModeIndicationName](#page-200-2).c

137 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[IfDispatchUserTrcvModeIndicationUL](#page-200-1) is not configurable.

Note: For different upper layer users different service names shall be used.

**[SWS\_CANIF\_00694]** dCaveats of [<User\\_TrcvModeIndication>\(\)](#page-135-3):

• The [CanTrcv](#page-14-14) must be initialized after *Power ON*.

age, but not for the same [CAN Transceiver](#page-14-14).

[IfDispatchUserTrcvModeIndicationUL](#page-200-1), but:

[IfDispatchUserTrcvModeIndicationUL](#page-200-1).c*()*

• The call context is either on task level (*polling mode*).

[eIndication>\(\)](#page-135-3).

configured.

c*()*

c*()*

*()*

figured.

eIndication.c*()*

<span id="page-137-0"></span>**9 Sequence diagrams**

CanIf User «module»

[CAN controller hardware object is free]

[CAN controller hardware object is busy]

alt CAN Controller

**E\_OK from Can\_Write**

**CAN\_BUSY from Can\_Write**

**service**

**service**

<span id="page-137-1"></span>**9.1 Transmit request (single CAN Driver)**

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

SchM

CanIf\_Transmit()

**Activity Description**

The following sequence diagrams show the interactions between [CanIf](#page-14-1) and [CanDrv](#page-14-5).

«module» CanIf

const Can\_PduType\*)

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Can\_Write()

**Figure 9.1: Transmission request with a single CAN Driver**

**Transmission request** The upper layer initiates a transmit request via the service

**Start transmission** [CanIf\\_Transmit\(\)](#page-81-4) requests a transmission and calls the

**Hardware request** Can\_Write() writes all [L-PDU](#page-14-4) data in the [CAN Hardware](#page-15-8) (if it is

returns CAN\_BUSY to [CanIf](#page-14-1). **Copying into the buffer** The [L-PDU](#page-14-4) of the rejected transmit request will be inserted in the

138 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**E\_OK from [CanIf](#page-14-1)** [CanIf\\_Transmit\(\)](#page-81-4) returns E\_OK to the upper layer.

\*SduDataPtr.

the [HTH](#page-14-17).

Can\_Write()

Insert L-PDU in transmit buffer()

«module» Can

[CanIf\\_Transmit\(\)](#page-81-4). The parameter CanTxPduId identifies the

The second parameter \*PduInfoPtr is a pointer on the structure

[CanDrv](#page-14-5) service Can\_Write() with corresponding processing of

If [CanDrv](#page-14-5) detects, there are no free hardware objects available, it

transmit buffer of [CanIf](#page-14-1) until the next transmit confirmation.

requested [L-SDU](#page-14-3). The service performs following steps:

• definition of the [CAN Controller](#page-14-2) to be used

with transmit [L-SDU](#page-14-3) related data such as SduLength and

free) and sets the hardware request for transmission.

Can\_Write() returns E\_OK to [CanIf\\_Transmit\(\)](#page-81-4).

• validation of the input parameter

AUTOSAR CP R23-11

«Peripheral» CanController

Copy L-PDU into CAN Hardware()

Copy L-PDU into CAN Hardware()

Can\_99\_Ext2: Can

<span id="page-138-0"></span>**9.2 Transmit request (multiple CAN Drivers)**

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

const Can\_PduType\*)

CanIf

const Can\_PduType\*)

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Can\_Write()

Can\_Write()

Can\_Write()

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

Can\_Write()

Insert L-PDU in transmit buffer()

**Figure 9.2: Transmission request with multiple CAN Drivers**

[CanIf\\_Transmit\(\)](#page-81-4). The parameter CanTxPduId identifies the

• definition of the [CAN Controller](#page-14-2) to be used (here:

with transmit [L-SDU](#page-14-3) related data such as SduLength and

The second parameter \*PduInfoPtr is a pointer on the structure

requested [L-SDU](#page-14-3). The service performs following steps:

• validation of the input parameter

**Transmission request A** The upper layer initiates a transmit request via the service

Can\_99\_Ext1)

139 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

\*SduDataPtr.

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

First transmit request:

alt CAN Controller B hardware status [CAN Conroller hardware object is free]

[CAN controller hardware object is busy]

CanIf\_Transmit()

**Activity Description**

AUTOSAR CP R23-11

«Peripheral» CanController B: CanController

Copy L-PDU in CAN Hardware B()

Copy L-PDU in CAN Hardware B()

**Start transmission** [CanIf\\_Transmit\(\)](#page-81-4) requests a transmission and calls the

**Hardware request** Can\_Write\_99\_Ext1() writes all [L-PDU](#page-14-4) data in the [CAN](#page-15-8)

request for transmission.

**E\_OK from [CanIf](#page-14-1)** [CanIf\\_Transmit\(\)](#page-81-4) returns E\_OK to the upper layer.

**Transmission request B** The upper layer initiates a transmit request via the service

Can\_99\_Ext2)

**Start transmission** [CanIf\\_Transmit\(\)](#page-81-4) starts a transmission and calls the [CanDrv](#page-14-5)

**Copying into the buffer** The [L-PDU](#page-14-4) of the rejected transmit request will be inserted in the

140 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Hardware request** Can\_Write\_99\_Ext2() writes all [L-PDU](#page-14-4) data in the [CAN](#page-15-8)

request for transmission.

**E\_OK from [CanIf](#page-14-1)** [CanIf\\_Transmit\(\)](#page-81-4) returns E\_OK to the upper layer.

corresponding processing of the [HTH](#page-14-17).

\*SduDataPtr.

**Copying into the buffer** The [L-PDU](#page-14-4) of the rejected transmit request will be inserted in the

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

corresponding processing of the [HTH](#page-14-17).

[CanDrv](#page-14-5) Can\_99\_Ext1 service Can\_Write\_99\_Ext1() with

[Hardware](#page-15-8) of Controller A (if it is free) and sets the hardware

If [CanDrv](#page-14-5) Can\_99\_Ext1 detects, there are no free hardware

transmit buffers of [CanIf](#page-14-1) until the next transmit confirmation.

[CanIf\\_Transmit\(\)](#page-81-4). The parameter CanTxPduId identifies the

• definition of the [CAN Controller](#page-14-2) to be used (here:

with transmit [L-SDU](#page-14-3) related data such as SduLength and

[Hardware](#page-15-8) of Controller B (if it is free) and sets the hardware

If [CanDrv](#page-14-5) Can\_99\_Ext2 detects, there are no free hardware

transmit buffers of [CanIf](#page-14-1) until the next transmit confirmation.

objects available, it returns CAN\_BUSY to [CanIf](#page-14-1).

Can\_Write\_99\_Ext2() returns E\_OK to [CanIf\\_Transmit\(\)](#page-81-4).

Can\_99\_Ext2 service Can\_Write\_99\_Ext2() with

The second parameter \*PduInfoPtr is a pointer on the structure

requested [L-SDU](#page-14-3). The service performs following steps:

• validation of the input parameter

objects available, it returns CAN\_BUSY to [CanIf](#page-14-1).

Can\_Write\_99\_Ext1() returns E\_OK to [CanIf\\_Transmit\(\)](#page-81-4).

«module» Can

the receiving [CAN Controller](#page-14-2) and triggers the transmit interrupt.

parameter CanTxPduId specifies the [L-PDU](#page-14-4) previously sent by

[CanDrv](#page-14-5) must store the all in [HTHs](#page-14-17) pending [L-PDU](#page-14-4) Ids in an array organized per [HTH](#page-14-17) to avoid new search of the [L-PDU](#page-14-4) ID for call of

[<User\\_TxConfirmation>\(id, E\\_OK\)](#page-123-1). It signals a successful

Transmit Interrupt

Transmit Interrupt()

()

<span id="page-140-0"></span>**9.3 Transmit confirmation (interrupt mode)**

<User\_TxConfirmation>()

**Activity Description**

<User\_TxConfirmation>(PduIdType, Std\_ReturnType)

«module» CanIf

CanIf User «Peripheral»

CanIf\_TxConfirmation(PduIdType)

CanIf\_TxConfirmation()

**Figure 9.3: Transmit confirmation interrupt driven**

**Transmit interrupt** The acknowledged CAN frame signals a successful transmission to

**Confirmation to [CanIf](#page-14-1)** [CanDrv](#page-14-5) calls the service [CanIf\\_TxConfirmation\(\)](#page-106-2). The

[CanIf\\_TxConfirmation\(\)](#page-106-2). **Confirmation to upper layer** Calling of the corresponding upper layer confirmation service

[L-SDU](#page-14-3) transmission to the upper layer.

141 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Can\_Write().

AUTOSAR CP R23-11

CanController

Check for pending TX confirmations()

Check for pending TX confirmations()

«module» Can

CanIf\_TxConfirmation(PduIdType)

CanIf\_TxConfirmation()

Can\_MainFunction\_Write() checks the underlying [CAN](#page-14-2) [Controller](#page-14-2)(s) about pending transmit confirmations of

parameter CanTxPduId specifies the [L-PDU](#page-14-4) previously sent by

[CanDrv](#page-14-5) must store the all in [HTHs](#page-14-17) pending [L-PDU](#page-14-4) Ids in an array organized per [HTH](#page-14-17) to avoid new search of the [L-PDU](#page-14-4) ID for call of

[<User\\_TxConfirmation>\(id, E\\_OK\)](#page-123-1). It signals a successful

<span id="page-141-0"></span>**9.4 Transmit confirmation (polling mode)**

«module» CanIf

CanIf User

alt Pending Tx confirmation [Tx confirmation is pending ]

[No Tx confirmation is pending]

**Activity Description**

**Check for pending transmit**

**confirmations**

Can\_MainFunction\_Write()

Scheduler.

Can\_Write().

**Figure 9.4: Transmit confirmation polling driven**

**Cyclic Task [CanDrv](#page-14-5)** The service Can\_MainFunction\_Write() is called by the BSW

[CanIf\\_TxConfirmation\(\)](#page-106-2). **Confirmation to upper layer** Calling of the corresponding upper layer confirmation service

[L-SDU](#page-14-3) transmission to the upper layer.

142 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

previously succeeded transmit events. **Transmit Confirmation** The acknowledged CAN frame signals a successful transmission to the sending [CAN Controller](#page-14-2). **Confirmation to [CanIf](#page-14-1)** [CanDrv](#page-14-5) calls the service [CanIf\\_TxConfirmation\(\)](#page-106-2). The

Can\_MainFunction\_Write()

<User\_TxConfirmation>(PduIdType, Std\_ReturnType)

<User\_TxConfirmation>()

BSW Scheduler

loop Cyclic Task of Interface

AUTOSAR CP R23-11

«Peripheral» CanController

Write L-PDU into CAN Hardware()

Transmit Confirmation Interrupt()

Write L-PDU into CAN Hardware()

Transmit Confirmation Interrupt()

«module» Can

Remove L-PDU successfully requested for transmission from transmit buffer()

Can\_Write()

CanIf\_TxConfirmation()

receiving [CAN Controller](#page-14-2) and triggers transmit interrupt.

CanTxPduId specifies the [L-PDU](#page-14-4) previously transmitted by Can\_Write(). [CanDrv](#page-14-5) must store the all in [HTHs](#page-14-17) pending [L-PDU](#page-14-4) Ids in an array organized per [HTH](#page-14-17) to avoid new search of the

In case of pending [L-PDUs](#page-14-4) in the transmit buffers the highest priority order the latest [L-PDU](#page-14-4) is requested for transmission by Can\_Write(). It signals a successful [L-PDU](#page-14-4) transmission to the upper layer. Thus Can\_Write() can be called re-entrant.

The [L-PDU](#page-14-4) pending for transmission is removed from the

Calling of the corresponding upper layer confirmation service [<User\\_TxConfirmation>\(id, E\\_OK\)](#page-123-1). It signals a successful

[L-PDU](#page-14-4) ID for call of [CanIf\\_TxConfirmation\(\)](#page-106-2).

**Figure 9.5: Transmit confirmation with buffering**

**Transmit interrupt** Acknowledged CAN frame signals successful transmission to

**Confirmation to [CanIf](#page-14-1)** [CanDrv](#page-14-5) calls service [CanIf\\_TxConfirmation\(\)](#page-106-2). Parameter

**Check of transmit buffers** The transmit buffers of [CanIf](#page-14-1) checked, whether a pending [L-PDU](#page-14-4)

transmission buffers by [CanIf](#page-14-1).

[L-SDU](#page-14-3) transmission to the upper layer.

143 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

is stored or not.

Can\_HwHandleType, const Can\_PduType\*)

check transmit buffers for other pending L-PDU()

CanIf\_TxConfirmation(PduIdType)

Can\_Write(Std\_ReturnType,

<span id="page-142-0"></span>**9.5 Transmit confirmation (with buffering)**

«module» SchM

alt Transmit Buffering [Buffer is filled]

[Buffer is empty]

<User\_TxConfirmation>()

**Activity Description**

**Transmit request passed to**

**Remove transmitted [L-PDU](#page-14-4) from transmit buffers**

**Confirmation to the upper**

**[CanDrv](#page-14-5)**

**layer**

<User\_TxConfirmation>(PduIdType, Std\_ReturnType)

CanIf User

«module» CanIf

AUTOSAR CP R23-11

«Peripheral» CanController

<span id="page-143-0"></span>**9.6 Trigger Transmit Request**

Copy L-Pdu into CAN hardware Copy L-PDU into CAN hardware

CanIfUser «module»

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

> alt Controller HW Status [Controller HW object free]

<CanIfUser>\_CanIfTriggerTransmit(Std\_ReturnType,

PduIdType, PduInfoType\*)

[Controller HW object busy]

CanIf\_Transmit()

**Figure 9.6: Trigger Transmit Request**

144 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIf

- 

Can\_Write(Std\_ReturnType,

Can\_HwHandleType, const Can\_PduType\*)

CanIf\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

> -

 

CanIf\_TriggerTransmit()

Can\_Write()

Can\_Write()

«peripheral» CanController AUTOSAR CP R23-11

«module» Can

 

**Activity Description**

**E\_OK from Can\_Write()**

**Queuing of transmission**

**service**

**request**

**CAN\_BUSY from Can\_Write() service**

**Transmission request** The upper layer initiates a transmit request via the service

**Start transmission** [CanIf\\_Transmit\(\)](#page-81-4) requests a transmission and calls the

**Trigger transmission** If the CAN hardware is free Can\_Write() requests the SDU data

returns CAN\_BUSY to [CanIf](#page-14-1).

145 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

confirmation.

**E\_OK from [CanIf](#page-14-1)** [CanIf\\_Transmit\(\)](#page-81-4) returns E\_OK to the upper layer.

the [HTH](#page-14-17).

[CanIf\\_Transmit\(\)](#page-81-4). The parameter CanTxPduId identifies the

The second parameter \*PduInfoPtr is a pointer to the structure with the size (SduLength) of the [L-SDU](#page-14-3) to be transmitted. The actual SDU data has not been passed by the upper layer. Hence,

[CanDrv](#page-14-5) service Can\_Write() with corresponding processing of

from [CanIf](#page-14-1) by its service [CanIf\\_TriggerTransmit\(\)](#page-106-4) passing the [L-SDUs](#page-14-3) corresponding ID and a pointer to the CAN hardware's

corresponding upper layer (CanIfUser). [CanIf](#page-14-1) passes the buffer pointer received by [CanDrv](#page-14-5). The CanIfUser finally copies the SDU data to the buffer provided by [CanIf](#page-14-1) (the CAN hardware buffer) and returns status and number of bytes effectively written.

If [CanDrv](#page-14-5) detects, there are no free hardware objects available, it

The [Transmit Request](#page-15-0) for the [L-PDU](#page-14-4), which has been rejected

buffer. [CanIf](#page-14-1) forwards the trigger transmit request to the

Can\_Write() returns E\_OK to [CanIf\\_Transmit\(\)](#page-81-4).

by [CanDrv](#page-14-5), is queued by [CanIf](#page-14-1) until the next transmit

requested [L-SDU](#page-14-3). The service performs following steps:

• definition of the [CAN Controller](#page-14-2) to be used

• validation of the input parameter

the pointer \*SduDataPtr points to NULL.

<span id="page-145-0"></span>**9.7 Receive indication (interrupt mode)**

--

alt Temporary buffer usage

-

-

[Temp. buffer used = Data normalization necessary]

[Temp. buffer not used = Data normalization not necessary]

**Activity Description**

**Invalidation of CAN hardware object, provide CPU access to CAN**

**mailbox**

<User\_RxIndication>()

  -

<User\_RxIndication>(PduIdType, const PduInfoType\*)

-

-

«module» CanIf

CanIf User «Peripheral»

alt Temporary buffer usage

-

 ! -

Copy Data()

Copy Data()

const PduInfoType\*)

 - --

CanIf\_RxIndication()

**Figure 9.7: Receive indication interrupt driven**

146 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Receive Interrupt** The [CAN Controller](#page-14-2) indicates a successful reception and triggers a receive interrupt.

were received.

Copy Data()

Copy Data()

"

Software filtering (optional) and L-PDU assignment

[CAN L-PDU ID was found]: Data Length Check (optional)

CanIf\_RxIndication(const Can\_HwType\*,

[Temp. buffer used = Data normalization necessary]

[Temp. buffer not used = Data normalization not necessary]

Receive Interrupt()

The CPU ([CanDrv](#page-14-5)) get exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data

Validation of hardware object()

Validation of hardware object()

«module» Can

AUTOSAR CP R23-11

CanController

Invalidation of hardware object()

Invalidation of hardware object()

Receive Interrupt()

Copy received L-PDU into temporary buffer()

Copy received L-PDU into temporary buffer()

**Buffering, normalizing** The [L-PDU](#page-14-4) is normalized and is buffered in the temporary buffer

**Software Filtering** The Software Filtering checks, whether the received [L-PDU](#page-14-4) will be

**Data Length Check** If the [L-PDU](#page-14-4) is found, the Data Length of the received [L-PDU](#page-14-4) is

147 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

received [L-PDU](#page-14-4).

[L-SDU](#page-14-3).

buffer.

**Receive Indication to the**

**Validation of CAN hardware object, allow access of [CAN](#page-14-2)**

**[Controller](#page-14-2) to CAN**

**upper layer**

**mailbox**

necessary. **Indication to [CanIf](#page-14-1)** The reception is indicated to [CanIf](#page-14-1) by calling of

located in [CanDrv](#page-14-5). Each [CanDrv](#page-14-5) owns such a temporary buffer for every [Physical Channel](#page-15-6) only if normalizing of the data is

[CanIf\\_RxIndication\(\)](#page-108-1). The [HRH](#page-14-18) specifies the CAN RAM [Hardware Object](#page-15-2) and the corresponding [CAN Controller](#page-14-2), which contains the received [L-PDU](#page-14-4). The temporary buffer is referenced to [CanIf](#page-14-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-14-4) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-14-3), the second parameter is the reference on the temporary buffer within the

During is execution of this service the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-14-2) access.

The [CAN Controller](#page-14-2) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

Invalidation of hardware

Copy received L-PDU into temporary buffer()

Check for pending Rx indication()

object()

«module» Can

<span id="page-147-0"></span>**9.8 Receive indication (polling mode)**

«module» CanIf

alt Temporary buffer usage

Can\_MainFunction\_Read()

[Temp. buffer used = Data normalization necessary]

[Temp. buffer not used = Data normalization not necessary]

const PduInfoType\*)

-

Copy data()

CanIf\_RxIndication()

**Figure 9.8: Receive indication polling driven**

148 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Copy data()

Software filtering (optional) and L-PDU assignment

[CAN L-PDU ID was found]: Data Length Check (optional)

CanIf\_RxIndication(const Can\_HwType\*,

!

 - --

-

Validation of hardware

object()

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

BSW Scheduler

loop Cyclic Task of Interface

AUTOSAR CP R23-11

«Peripheral» CanController

**Activity Description**

**Check for new received**

**Receive Indication to the**

**Validation of CAN hardware object, allow access of [CAN](#page-14-2)**

**[Controller](#page-14-2) to CAN**

**upper layer**

**mailbox**

**Invalidation of CAN hardware object, provide CPU access to CAN**

**[L-PDU](#page-14-4)**

**mailbox**

**Cyclic Task [CanDrv](#page-14-5)** The service Can\_MainFunction\_Read() is called by the BSW

**Buffering, normalizing** In case of a new receive event the [L-PDU](#page-14-4) is normalized and is

if normalizing of the data is necessary.

**Software Filtering** The Software Filtering checks, whether the received [L-PDU](#page-14-4) will be

**Data Length Check** If the [L-PDU](#page-14-4) is found, the Data Length of the received [L-PDU](#page-14-4) is

149 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Can\_MainFunction\_Read() checks the underlying [CAN](#page-14-2)

In case of a new receive event the CPU ([CanDrv](#page-14-5)) get exclusive access rights to the CAN mailbox or at least to the corresponding

buffered in the temporary buffer located in [CanDrv](#page-14-5). Each [CanDrv](#page-14-5) owns such a temporary buffer for every [Physical Channel](#page-15-6) only

[CanIf\\_RxIndication\(\)](#page-108-1). The [HRH](#page-14-18) specifies the CAN RAM [Hardware Object](#page-15-2) and the corresponding [CAN Controller](#page-14-2), which contains the received [L-PDU](#page-14-4). The temporary buffer is referenced to [CanIf](#page-14-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-14-4) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

If configured, the corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-14-3), the second parameter is the reference on the temporary buffer

During is execution of this service the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-14-2) access.

The [CAN Controller](#page-14-2) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

[Controller](#page-14-2)(s) about new received [L-PDUs](#page-14-4).

hardware object, where new data were received.

Scheduler.

**Indication to [CanIf](#page-14-1)** The reception is indicated to [CanIf](#page-14-1) by calling of

received [L-PDU](#page-14-4).

within the [L-SDU](#page-14-3).

buffer.

«module» Can

Copy data to CANIF receive L-PDU

Copy data to CANIF receive L-PDU

buffer()

buffer()

Set Indication Flag()

CanIf\_RxIndication()

[CAN L-PDU ID was found]: Data Length Check()

assignment()

const PduInfoType\*)

[L-PDU reception in BasicCAN]: Software filtering and L-PDU

CanIf\_RxIndication(const Can\_HwType\*,

Read Indication flag()

Reset Indication flag()

Read data from CANIF Rx buffer()

The CPU ([CanDrv](#page-14-5)) get exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data

**Figure 9.9: Read received data**

150 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Receive Interrupt** The [CAN Controller](#page-14-2) indicates a successful reception and triggers a receive interrupt.

were received.

Receive Interrupt()

object()

object()

Validation of hardware

Validation of hardware

Invalidation of hardware

Receive Interrupt()

Invalidation of hardware

object()

object()

<span id="page-149-0"></span>**9.9 Read received data**

CanIf User «module»

«module» SchM

> --

 -

-

<User\_RxIndication>(PduIdType, const PduInfoType\*)

> !

CanIf\_ReadRxPduData()

**Activity Description**

CanIf\_ReadRxNotifStatus(CanIf\_NotifStatusType, PduIdType)

CanIf\_ReadRxPduData(Std\_ReturnType, PduIdType,

CanIf\_ReadRxNotifStatus()

-

--

"#\$-

**Invalidation of CAN hardware object, provide CPU access to CAN**

**mailbox**

()
 \* 

+,

%

PduInfoType\*\*)

 

-

<User\_RxIndication>()

 - 

& -

 !

-

 ' CanIf

AUTOSAR CP R23-11

«Peripheral» CanController

**Buffering, normalizing** The [L-PDU](#page-14-4) is normalized and is buffered in the temporary buffer

**Software Filtering** The Software Filtering checks, whether the received [L-PDU](#page-14-4) will be

**Data Length Check** If the [L-PDU](#page-14-4) is found, the Data Length of the received [L-PDU](#page-14-4) is

**Copy data** The data is copied out of the CAN hardware into the receive [CAN](#page-14-4)

**Read indication status** Times later the upper layer can read the indication status by call of

**Reset indication status** Before [CanIf\\_ReadRxNotifStatus\(\)](#page-86-3) returns, the indication

**Read received data** Times later the upper layer can read the received data by call of [CanIf\\_ReadRxPduData\(\)](#page-84-5). **Read CanIf Rx buffer** [CanIf\\_ReadRxPduData\(\)](#page-84-5) reads the data from [CanIf](#page-14-1) Rx buffer. **E\_OK from [CanIf](#page-14-1)** If [CanIf\\_ReadRxPduData\(\)](#page-84-5) was successful, the request returns E\_OK with valid PduInfoPtr.

151 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Indication Flag** Set indication status flag for the received [L-PDU](#page-14-4) in [CanIf](#page-14-1).

received [L-PDU](#page-14-4).

access.

[L-SDU](#page-14-3).

buffer.

status is reset.

**Receive Indication to the**

**Validation of CAN hardware object, allow access of [CAN](#page-14-2)**

**[Controller](#page-14-2) to CAN**

**upper layer**

**mailbox**

necessary. **Indication to [CanIf](#page-14-1)** The reception is indicated to [CanIf](#page-14-1) by calling of

located in [CanDrv](#page-14-5). Each [CanDrv](#page-14-5) owns such a temporary buffer for every [Physical Channel](#page-15-6) only if normalizing of the data is

[CanIf\\_RxIndication\(\)](#page-108-1). The [HRH](#page-14-18) specifies the CAN RAM [Hardware Object](#page-15-2) and the corresponding [CAN Controller](#page-14-2), which contains the received [L-PDU](#page-14-4). The temporary buffer is referenced to [CanIf](#page-14-1) by PduInfoPtr->SduDataPtr.

processed on a local ECU. If not, the received [L-PDU](#page-14-4) is not indicated to upper layers. Further processing is suppressed.

compared with the expected, statically configured one for the

[L-PDU](#page-14-4) buffers in [CanIf](#page-14-1). During access the CAN hardware buffers must be unlocked for CPU access/locked for [CAN Controller](#page-14-2)

The corresponding receive indication service of the upper layer is called. This signals a successful reception to the target upper layer. The parameter RxPduId specifies the [L-SDU](#page-14-3), the second parameter is the reference on the temporary buffer within the

The [CAN Controller](#page-14-2) get back exclusive access rights to the CAN mailbox or at least to the corresponding hardware object, where new data were already being copied into the upper layer

[CanIf\\_ReadRxNotifStatus\(\)](#page-86-3). This service can also be used for transmit [L-PDUs](#page-14-4). Then it return the confirmation status.

«module» Can

> --

Can\_MainFunction\_Mode()

-

-

-

Can\_SetControllerMode returns with E\_OK()

CanIf\_ControllerModeIndication()

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

Can\_SetControllerMode returns with E\_NOT\_OK()

**Figure 9.10: Start CAN network**

[\(Controller, ControllerMode\)](#page-115-1).

152 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

This sequence diagram resembles "Stop CAN network" or "Sleep CAN network".

Can\_SetControllerMode returns with E\_OK()

CanIf\_ControllerModeIndication()

CanIf\_ControllerModeIndication(Controller, ControllerMode)

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

CanIf\_ControllerModeIndication()

Can\_SetControllerMode returns with E\_OK()

Can\_SetControllerMode(Std\_ReturnType, uint8,

Can\_ControllerStateType)

<span id="page-151-0"></span>**9.10 Start CAN network**

alt CAN Controller Mode [STOPPED]

[STOPPED with direct indication]

CanIf\_ControllerMode returns with E\_OK()

CanIf\_SetControllerMode returns with E\_OK()

CanIf\_SetControllerMode returns with E\_NOT\_OK()

**Activity Description**

<User\_ControllerModeIndication>()

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

<User\_ControllerModeIndication>()

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

<User\_ControllerModeIndication>()

CanIf\_SetControllerMode returns with E\_OK()

[STARTED]

[SLEEP]

**Loop requesting CAN controller mode consecutively.**

CanIf User «module»

CanIf\_SetControllerMode(Std\_ReturnType, uint8,

Can\_ControllerStateType)

CanIf

loop Requesting CAN controller mode consecutively. If mode changed -> CanIf\_ControllerModeIndication()

AUTOSAR CP R23-11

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

 

The Can\_MainFunction\_Mode() is triggered consecutively. It checks the HW if a controller mode has changed. If so, it is notified via a function call of [CanIf\\_ControllerModeIndication](#page-115-1)

 -

 

Disable Wakeup interrupt, if supported()

 - 

The upper layer calls [CanIf\\_SetControllerMode](#page-78-5)

mode for the requested CAN controller.

on the controllers. The following reaction depends on the controller and its current operation mode

[\(ControllerId, CAN\\_CS\\_STARTED\)](#page-78-5) to request STARTED

This is only done in case of requesting "STARTED" mode. If " SLEEP" mode of CAN controller is requested, here the wake up interrupts are enabled. In case of "STOPPED", nothing happens.

During function call Can\_SetControllerMode(Controller, Can\_ControllerStateType), the CanDrv enters the request into the hardware of the CAN controller. This may mean that the controller mode transitions directly, but it could mean that it takes a few milliseconds until the controller changes its state. It depends

The former request Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request [CanIf\\_SetControllerMode\(\)](#page-78-5). The Can\_MainFunction\_Mode() detects the successful mode

asynchronously via [CanIf\\_ControllerModeIndication](#page-115-1)

During the former request Can\_SetControllerMode() the function [CanIf\\_ControllerModeIndication\(Controller,](#page-115-1) [CAN\\_CS\\_STARTED\)](#page-115-1) is called to inform the CanIf directly about the

Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request

During the former request Can\_SetControllerMode() the function [CanIf\\_ControllerModeIndication\(Controller,](#page-115-1) [CAN\\_CS\\_STARTED\)](#page-115-1) is called to inform the CanIf directly about the successful mode transition (because the mode was already started). When [CanIf\\_ControllerModeIndication](#page-115-1) [\(Controller, CAN\\_CS\\_STARTED\)](#page-115-1) returned, the request Can\_SetControllerMode() returns and informs CanIf about a successful request which in turn returns the upper layer request

[CanIf\\_ControllerModeIndication\(Controller,](#page-115-1)

transition of the CAN controller and inform the CanIf

[\(Controller, CAN\\_CS\\_STARTED\)](#page-115-1).

[CAN\\_CS\\_STARTED\)](#page-115-1) returned, the request

successful mode transition. When

[CanIf\\_SetControllerMode\(\)](#page-78-5).

[CanIf\\_SetControllerMode\(\)](#page-78-5).

153 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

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

<span id="page-153-0"></span>**9.11 BusOff notification**

<User\_ControllerBusOff>(uint8)

<User\_ControllerBusOff>()

**Activity Description**

**BusOff indication to CAN**

**BusOff indication to upper**

**Interface**

**layer (CanSM)**

<User\_ControllerBusOff>

«module» CanIf

> Reset transmit queue()

**BusOff detection interrupt** The CAN controller signals a BusOff event.

necessary.

CanIf\_ControllerBusOff()

**Figure 9.11: BusOff notification**

BusOff is notified to the CanIf by calling of

BusOff is notified to the upper layer by calling of

**Stop CAN controller** CAN controller is set to STOPPED mode by the CAN Driver, if

[CanIf\\_ControllerBusOff\(\)](#page-110-7)

<User\_ControllerBusOff>()

154 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIf\_ControllerBusOff(uint8)

«module» Can

> -

-

necessary()

necessary()

-

 -- --

 

 

Set CAN Controller to STOPPED mode, if

Set CAN Controller to STOPPED mode, if

BusOff Detection()

-

BusOff Detection()

AUTOSAR CP R23-11

«Peripheral» CanController

<span id="page-154-0"></span>**9.12 BusOff recovery**

<User\_ControllerBusOff>

opt CAN controller [BUSSOFF]

[STOPPED]

«module» CanIf

loop Requesting CAN controller mode consecutively. If mode changed -> CanIf\_ControllerModeIndication().

«module» Can

> -

-

Can\_SetControllerMode(Std\_ReturnType, uint8,

Can\_SetContollerMode()

CanIf\_ControllerModeIndication(uint8, Can\_ControllerStateType)

CanIf\_ControllerModeIndication()

**Figure 9.12: BusOff recovery**

155 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Reset transmit queue()

CanIf\_ControllerBusOff(uint8)

CanIf\_ControllerBusOff()

Can\_ControllerStateType)

CanIf\_SetControllerMode(Std\_ReturnType, uint8, Can\_ControllerStateType)

<User\_ControllerModeIndication>(uint8, Can\_ControllerStateType)

CanIf\_SetControllerMode()

<User\_ControllerBusOff>()

<User\_ControllerBusOff>(uint8)

<User\_ControllerModeIndication>()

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

AUTOSAR CP R23-11

«Peripheral» CanController

**Activity Description**

**BusOff indication to upper**

**Upper Layer (CanSM) initiates BusOff Recovery**

**layer**

**BusOff detection interrupt** The CAN controller signals a BusOff event.

necessary **BusOff indication to [CanIf](#page-14-1)** BusOff is notified to the [CanIf](#page-14-1) by calling of

.

**Stop CAN controller** CAN controller is set to STOPPED mode by the [CanDrv](#page-14-5), if

[CanIf](#page-14-1) will be reset.

[CAN\\_CS\\_STARTED\)](#page-78-5). **Restart of CAN controller** The driver restarts the CAN controller by call of

**CAN controller started** [CanDrv](#page-14-5) informs [CanIf](#page-14-1) about the successful start by calling

[CanIf\\_ControllerBusOff\(\)](#page-110-7). The transmit buffers inside

After a time specified by the BusOff Recovery algorithm the

Can\_SetControllerMode(Controller, CAN\_CS\_STARTED)

[CanIf\\_ControllerModeIndication\(\)](#page-115-1). [CanIf](#page-14-1) informs in turn

BusOff is notified to the upper layer by calling of

[CanIf\\_SetControllerMode\(ControllerId,](#page-78-5)

<User\_ControllerBusOff>()

Recovery process itself in initiated by

upper layers about the mode change.

156 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-156-0"></span>**10 Configuration specification**

SWS\_BSWGeneral].

[specification"](#page-75-0).

all information to configure the [CanIf](#page-14-1).

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the [\[9,](#page-16-10) chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe [chapter](#page-28-0) [7](#page-28-0) ["Functional specification"](#page-28-0) and [chapter](#page-75-0) [8](#page-75-0) ["API](#page-75-0)

The listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configuration tool shall extract

The CanIf has access to the [CanDrv](#page-14-5) configuration data. All public CanDrv configura-

157 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[section](#page-156-1) [10.1](#page-156-1) specifies the structure (containers) and the parameters of the CanIf.

<span id="page-156-1"></span>**10.1 Containers and configuration parameters**

tion data are described in [\[1,](#page-16-2) Specification of CAN Driver].

+subContainer

CanIfCtrlCfg: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 1

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

**Figure 10.1: Overview about CAN Interface configuration containers**

**Description** This container includes all necessary configuration sub-containers according the CAN Interface configuration structure.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[CanIfCtrlDrvCfg](#page-206-1) 1..\* Configuration parameters for all the underlying CAN Driver

provided. [CanIfDispatchCfg](#page-194-1) 1 Callback functions provided by upper layer modules of the CanIf.

5

158 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

+subContainer +subContainer

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTrcvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-157-2"></span>modules are aggregated under this container. For each CAN Driver module a seperate instance of this container has to be

The callback functions defined in this container are common to all configured CAN Driver / CAN Transceiver Driver modules.

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

+container

+container

CanIfDispatchCfg: EcucParamConfContainerDef

CanIfCtrlDrvCfg: EcucParamConfContainerDef

CanIfTrcvDrvCfg: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-157-1"></span>lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item [ECUC\_CanIf\_00244]**

**Container Name Multiplicity Scope / Dependency**

**Module Name** CanIf

**Post-Build Variant Support** true

+container

<span id="page-157-0"></span>**10.1.1 CanIf**

**Included Containers**

+container

+container

CanIfInitCfg: EcucParamConfContainerDef

CanIfPublicCfg: EcucParamConfContainerDef

CanIfPrivateCfg: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

upperMultiplicity = 1 lowerMultiplicity = 1

AUTOSAR CP R23-11

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhRangeCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

CanIfPrivateCfg: EcucParamConfContainerDef

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfBufferCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTrcvDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

4

[CanIfInitCfg](#page-171-1) 1 This container contains the init parameters of the CAN Interface. [CanIfPrivateCfg](#page-159-3) 1 This container contains the private configuration (parameters) of

[CanIfPublicCfg](#page-161-2) 1 This container contains the public configuration (parameters) of

[CanIfTrcvDrvCfg](#page-207-1) 0..\* This container contains the configuration (parameters) of all

CanIfPublicCfg: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

CanIfCtrlDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanIfInitCfg: EcucParamConfContainerDef

**Figure 10.2: AR\_EcucDef\_CanIf**

159 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

lowerMultiplicity = 1 upperMultiplicity = 1

CanIfDispatchCfg: EcucParamConfContainerDef

the CAN Interface.

the CAN Interface.

addressed CAN transceivers by each underlying CAN Transceiver Driver module. For each CAN transceiver Driver a seperate instance of this container shall be provided.

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+container

+container

**Container Name Multiplicity Scope / Dependency**

+container

+container

+container

+container

**Included Containers**

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-159-0"></span>**10.1.2 CanIfPrivateCfg**

**Configuration Parameters**

**Parent Container** [CanIf](#page-157-2)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanIf\_00617] Parameter Name** CanIfPrivateDataLengthCheck

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00619]**

**Parent Container** [CanIfPrivateCfg](#page-159-3)

**Parameter Name** CanIfPrivateSoftwareFilterType

**Parent Container** [CanIfPrivateCfg](#page-159-3)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00245] Container Name** CanIfPrivateCfg

**SWS Item [ECUC\_CanIf\_00827] Parameter Name** CanIfFixedBuffer **Parent Container** [CanIfPrivateCfg](#page-159-3)

**Type** EcucBooleanParamDef

**Description** This container contains the private configuration (parameters) of the CAN Interface.

**Description** This parameter defines if the buffer element length shall be fixed to 8 Bytes for buffers to which only PDUs < 8 Bytes are assigned.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-159-2"></span>True: Enabled False: Disabled

**Link time** –

**Post-build time** –

<span id="page-159-1"></span>5

160 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

EcuC\_00078).

**Description** Selects whether Data Length Check is supported.

<span id="page-159-3"></span>TRUE: Minimum buffer element length is fixed to 8 Bytes. FALSE: Buffer element length depends on the configured length of the referenced global PDUs (see ECUC\_

4 **Description** Selects the desired software filter mechanism for reception only. Each implemented

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanIf\_00675] Parameter Name** CanIfSupportTTCAN **Parent Container** [CanIfPrivateCfg](#page-159-3)

**Type** EcucBooleanParamDef

**Description** Defines whether TTCAN is supported.

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Range**

**Type** EcucEnumerationParamDef

Range: Types implemented software filtering methods

software filtering method is identified by this enumeration number.

BINARY Selects Binary Filter method. INDEX Selects Index Filter method. LINEAR Selects Linear Filter method.

TABLE Selects Table Filter method.

dependency: BasicCAN reception must be enabled by referenced parameter Can HandleType of the CAN Driver module via CanIfHrhIdSymRef for at least one HRH.

TRUE: TTCAN is supported. FALSE: TTCAN is not supported, only normal CAN

defines if and in which way TTCAN is supported.

This container is only included and valid if TTCAN is supported by the controller, enabled (see CanIfSupportTTCAN, ECUC\_Can

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

If\_00675), and used.

**Link time** –

**Post-build time** –

CanIfTTGeneral 0..1 CanIfTTGeneral is specified in the SWS TTCAN Interface and

161 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Link time** –

**Post-build time** –

communication is possible.

BINARY: EcucEnumerationLiteralDef

INDEX: EcucEnumerationLiteralDef

+literal

CanIfPrivateCfg: EcucParamConfContainerDef

+container

<span id="page-161-0"></span>**10.1.3 CanIfPublicCfg**

**Configuration Parameters**

**Value Configuration Class**

**Parent Container** [CanIf](#page-157-2)

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_CanIf\_00246] Container Name** CanIfPublicCfg

**SWS Item [ECUC\_CanIf\_00847] Parameter Name** CanIfBusMirroringSupport

**Type** EcucBooleanParamDef

**Description** Enable support for Bus Mirroring.

**Parent Container** [CanIfPublicCfg](#page-161-2)

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> CanIfPrivateDataLengthCheck: EcucBooleanParamDef defaultValue = True

TABLE: EcucEnumerationLiteralDef

> CanIfFixedBuffer: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-161-2"></span>**Figure 10.3: AR\_EcucDef\_CanIfPrivateCfg**

**Description** This container contains the public configuration (parameters) of the CAN Interface.

<span id="page-161-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

162 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

LINEAR: EcucEnumerationLiteralDef

+parameter

+literal

+parameter

+parameter

CanIfPrivateSoftwareFilterType: EcucEnumerationParamDef

+literal +literal

4

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

**Post-build time** –

**Description** Enables/Disables the Global Time APIs used when hardware timestamping is

**Link time** –

**Post-build time** –

163 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-162-1"></span>supported.

**Tags:** atp.Status=draft

<span id="page-162-0"></span>false: reporting is disabled. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00614] Parameter Name** CanIfDevErrorDetect **Parent Container** [CanIfPublicCfg](#page-161-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00848]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00854] Parameter Name** CanIfGlobalTimeSupport

**Type** EcucBooleanParamDef

**Parameter Name** CanIfEnableSecurityEventReporting

**SWS Item [ECUC\_CanIf\_00824] Parameter Name** CanIfMetaDataSupport

**Type** EcucBooleanParamDef

**Description** Enable support for dynamic ID handling using L-SDU MetaData.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Indicates whether Partial Network function is enabled or disabled in CanDrv.

5

164 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-163-0"></span>• True: Enabled • False: Disabled

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines header files for callback functions which shall be included in case of CDDs.

Range of characters is 1.. 32.

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 0..\*

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_CanIf\_00866] Parameter Name** CanIfPublicCtrlPnEnable

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00671] Parameter Name** CanIfPublicCddHeaderFile

**Type** EcucStringParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Description** This parameter is used to configure the Can\_HwHandleType. The Can\_HwHandleType

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

represents the hardware object handles of a CAN hardware unit. For CAN hardware units with more than 255 HW objects the extended range shall be used (UINT16).

**Link time** –

**Post-build time** –

UINT8 –

**Link time** –

**Post-build time** –

<span id="page-164-0"></span>dependency: Can\_HwHandleType

True: Enabled False: Disabled

**Link time** –

<span id="page-164-1"></span>**Post-build time** –

**Description** Selects support of Partial Network features in CanIf. True: Enabled False: Disabled

**Link time** –

**Post-build time** –

5

165 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00612]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00772] Parameter Name** CanIfPublicPnSupport **Parent Container** [CanIfPublicCfg](#page-161-2)

**Type** EcucBooleanParamDef

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parameter Name** CanIfPublicMultipleDrvSupport

**Description** Selects support for multiple CAN Drivers.

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00742] Parameter Name** CanIfPublicHandleTypeEnum

**Type** EcucEnumerationParamDef

**Range** UINT16 –

**Pre-compile time** X All Variants

<span id="page-165-0"></span>4

**Description** Enables / Disables the API CanIf\_ReadRxPduData() for reading received L-SDU data.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

True: Enabled False: Disabled

**Link time** –

**Post-build time** –

**Description** Enables and disables the API for reading the notification status of receive L-PDUs.

**Link time** –

**Post-build time** –

**Description** Enables and disables the API for reading the notification status of transmit L-PDUs.

**Link time** –

**Post-build time** –

166 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-165-1"></span>True: Enabled False: Disabled

<span id="page-165-2"></span>True: Enabled False: Disabled

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00607]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00608]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00609]**

**Type** EcucBooleanParamDef

**Parameter Name** CanIfPublicReadTxPduNotifyStatusApi

**Parameter Name** CanIfPublicReadRxPduNotifyStatusApi

**Parameter Name** CanIfPublicReadRxPduDataApi

**SWS Item [ECUC\_CanIf\_00610]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00865] Parameter Name** CanIfPublicTrcvPnEnable

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00618] Parameter Name** CanIfPublicTxBuffering

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00733]**

**Parameter Name** CanIfPublicTxConfirmPollingSupport

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Parameter Name** CanIfPublicSetDynamicTxIdApi

<span id="page-166-2"></span>L-PDU.

**Description** Enables and disables the API for reconfiguration of the CAN Identifier for each Transmit

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

True: Enabled False: Disabled

**Link time** –

**Post-build time** –

**Description** Indicates whether Partial Network function is enabled or disabled in CanTrcv.

**Link time** –

**Post-build time** –

**Description** Enables and disables the buffering of transmit L-PDUs (rejected by the CanDrv) within

**Link time** –

**Post-build time** –

<span id="page-166-1"></span>5

167 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X All Variants

<span id="page-166-0"></span>the CAN Interface module. True: Enabled False: Disabled

<span id="page-166-3"></span>True: Enabled False: Disabled

4 **Description** Configuration parameter to enable/disable the API to poll for Tx Confirmation state.

**Pre-compile time** X All Variants

disabled, all received messages corresponding to a configured Rx PDU shall validate such a wake-up event. This parameter depends on CanIfPublicWakeupCheckValid

**Link time** –

**Post-build time** –

<span id="page-167-1"></span>dependency: CAN State Manager module

**Description** If enabled, only NM messages shall validate a detected wake-up event in CanIf. If

True: Enabled False: Disabled

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

True: Enabled False: Disabled

**Link time** –

**Post-build time** –

168 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Support and shall only be configurable, if it is enabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-167-0"></span>dependency: CanIfPublicWakeupCheckValidSupport

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00741]**

**Type** EcucBooleanParamDef

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00611]**

**Type** EcucBooleanParamDef

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfPublicWakeupCheckValidSupport

**Description** Selects support for wake up validation

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CanIfPublicWakeupCheckValidByNM

**SWS Item [ECUC\_CanIf\_00838] Parameter Name** CanIfSetBaudrateApi **Parent Container** [CanIfPublicCfg](#page-161-2)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Default value** true **Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**SWS Item [ECUC\_CanIf\_00844] Parameter Name** CanIfTriggerTransmitSupport

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00837] Parameter Name** CanIfTxOfflineActiveSupport

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Configuration parameter to enable/disable the CanIf\_SetBaudrate API to change the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

CanIf. True: Enabled False: Disabled

**Link time** –

**Post-build time** –

169 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Description** Determines wether TxOffLineActive feature (see SWS\_CANIF\_00072) is supported by

**Pre-compile time** X All Variants

FALSE: Disabled

**Description** Enables the CanIf\_TriggerTransmit API at Pre-Compile-Time. Therefore, this parameter

**Pre-compile time** X All Variants

API shall be supported. Otherwise the API is not supported.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-168-0"></span>baud rate of a CAN Controller. If this parameter is set to true the CanIf\_SetBaudrate

<span id="page-168-1"></span>defines if there shall be support for trigger transmit transmissions. TRUE: Enabled

**SWS Item [ECUC\_CanIf\_00613] Parameter Name** CanIfVersionInfoApi **Parent Container** [CanIfPublicCfg](#page-161-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00843] Parameter Name** CanIfWakeupSupport **Parent Container** [CanIfPublicCfg](#page-161-2)

**Type** EcucBooleanParamDef

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Included Containers**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

Interface.

**Description** Enables and disables the API for reading the version information about the CAN

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[CanIfSecurityEventRefs](#page-219-1) 0..1 Container for the references to IdsMEvent elements representing

170 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Description** Enables the CanIf\_CheckWakeup API at Pre-Compile-Time. Therefore, this parameter

**Pre-compile time** X All Variants

<span id="page-169-0"></span>defines if there shall be support for wake-up. TRUE: Enabled FALSE: Disabled

by vendor-specific security events.

**Tags:** atp.Status=draft

the security events that the CanIf module shall report to the IdsM in case the coresponding security related event occurs (and if CanIfEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

**Pre-compile time** X All Variants

True: Enabled False: Disabled

CanIfPublicReadRxPduNotifyStatusApi: EcucBooleanParamDef defaultValue = False

CanIfPublicSetDynamicTxIdApi: EcucBooleanParamDef defaultValue = False

CanIfDevErrorDetect: EcucBooleanParamDef defaultValue = false

CanIfPublicTxBuffering: EcucBooleanParamDef defaultValue = False

CanIfPublicWakeupCheckValidByNM: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxOfflineActiveSupport: EcucBooleanParamDef defaultValue = False

UINT16: EcucEnumerationLiteralDef

CanIfGlobalTimeSupport: EcucBooleanParamDef

+parameter

+literal

+literal

UINT8: EcucEnumerationLiteralDef

CanIfWakeupSupport: EcucBooleanParamDef defaultValue = true

CanIfPublicCddHeaderFile: EcucStringParamDef minLength = 1 maxLength = 32 lowerMultiplicity = 0 upperMultiplicity = \*

CanIfPublicMultipleDrvSupport: EcucBooleanParamDef defaultValue = true

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

CanIfPublicCfg: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> CanIfVersionInfoApi: EcucBooleanParamDef defaultValue = false

CanIfPublicTxConfirmPollingSupport: EcucBooleanParamDef

> CanIfSetBaudrateApi: EcucBooleanParamDef defaultValue = False lowerMultiplicity = 0 upperMultiplicity = 1

CanIfBusMirroringSupport: EcucBooleanParamDef defaultValue = false

CanIfTriggerTransmitSupport: EcucBooleanParamDef defaultValue = true

CanIfPublicHandleTypeEnum: EcucEnumerationParamDef

CanIfEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

> CanIfSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.4: AR\_EcucDef\_CanIfPublicCfg**

171 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIfPublicPnSupport: EcucBooleanParamDef defaultValue = false

CanIfMetaDataSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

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

+parameter

CanIfPublicReadTxPduNotifyStatusApi: EcucBooleanParamDef defaultValue = False

CanIfPublicReadRxPduDataApi: EcucBooleanParamDef defaultValue = false

CanIfPublicWakeupCheckValidSupport: EcucBooleanParamDef defaultValue = False

CanIfPublicTrcvPnEnable: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

<span id="page-171-1"></span>**Figure 10.5: AR\_EcucDef\_CanIfPublicCfg2**

**Description** Selects the CAN Interface specific configuration setup. This type of the external data

**Description** Maximum total size of all Tx buffers. This parameter is needed only in case of

5

172 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

structure shall contain the post build initialization data for the CAN Interface for all

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

post-build loadable implementation using static memory allocation.

**Description** This container contains the init parameters of the CAN Interface.

underlying CAN Dirvers. constant to CanIf\_ConfigType CanIfPublicCtrlPnEnable: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

CanIfPublicCfg: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

<span id="page-171-0"></span>**10.1.4 CanIfInitCfg**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00247]**

**SWS Item [ECUC\_CanIf\_00623] Parameter Name** CanIfInitCfgSet **Parent Container** [CanIfInitCfg](#page-171-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_CanIf\_00828] Parameter Name** CanIfMaxBufferSize **Parent Container** [CanIfInitCfg](#page-171-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Container Name** CanIfInitCfg **Parent Container** [CanIf](#page-157-2)

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

**Description** Maximum number of Pdus. This parameter is needed only in case of post-build

**Post-build time** –

**Post-build time** –

**Description** Maximum number of Pdus. This parameter is needed only in case of post-build

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

173 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

loadable implementation using static memory allocation.

loadable implementation using static memory allocation.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfInitCfg](#page-171-1)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_CanIf\_00829] Parameter Name** CanIfMaxTxPduCfg **Parent Container** [CanIfInitCfg](#page-171-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00830] Parameter Name** CanIfMaxRxPduCfg

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity Configuration Class**

**Value Configuration Class**

VARIANT-POST-BUILD

buffers with different sizes could be configured. If CanIfBuffer Size (ECUC\_CanIf\_00834) equals 0, the CanIf Tx L-PDU only refers via this CanIfBufferCfg the corresponding CanIfHthCfg.

The SHORT-NAME of "CanIfRxPduConfig" container itself represents the symolic name of Receive L-PDU.

transmit CAN L-PDU. It has to be configured as often as a

The SHORT-NAME of "CanIfTxPduConfig" container represents

This L-SDU consumes a meta data item of type CAN\_ID\_32, and, depending on CanIfTxPduXLParams, meta data items of type PRIORITYID\_16, VLAN\_16, SDUTYPE\_8, and

PRIORITYID\_16, VLAN\_16, SDUTYPE\_8, and

This L-SDU produces a meta data item of type CAN\_ID\_32, and, depending on CanIfRxPduXLParams, meta data items of type

4

**Post-build time** –

[CanIfBufferCfg](#page-217-1) 0..\* This container contains the Txbuffer configuration. Multiple

[CanIfInitHohCfg](#page-210-1) 0..\* This container contains the references to the configuration setup

[CanIfRxPduCfg](#page-184-1) 0..\* This container contains the configuration (parameters) of each

[CanIfTxPduCfg](#page-174-1) 0..\* This container contains the configuration (parameters) of a

174 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

**Link time** X VARIANT-LINK-TIME,

of each underlying CAN Driver.

receive CAN L-PDU.

ACCEPTANCEFIELD\_32.

ACCEPTANCEFIELD\_32.

transmit CAN L-PDU is needed.

the symolic name of Transmit L-PDU.

CanIfInitCfgSet: EcucStringParamDef

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfMaxBufferSize: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CanIfMaxTxPduCfg: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CanIfMaxRxPduCfg: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

minLength = 1 maxLength = 32

+parameter

+subContainer

+subContainer

+subContainer

+parameter

+parameter

+parameter

**Figure 10.6: AR\_EcucDef\_CanIfInitCfg**

**Description** This container contains the configuration (parameters) of a transmit CAN L-PDU. It has

5

175 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

Transmit L-PDU.

and ACCEPTANCEFIELD\_32.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-174-1"></span>to be configured as often as a transmit CAN L-PDU is needed.

The SHORT-NAME of "CanIfTxPduConfig" container represents the symolic name of

This L-SDU consumes a meta data item of type CAN\_ID\_32, and, depending on CanIf TxPduXLParams, meta data items of type PRIORITYID\_16, VLAN\_16, SDUTYPE\_8,

CanIfInitCfg: EcucParamConfContainerDef

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-174-0"></span>**10.1.5 CanIfTxPduCfg**

**Post-Build Variant Multiplicity** true

**SWS Item [ECUC\_CanIf\_00248] Container Name** CanIfTxPduCfg **Parent Container** [CanIfInitCfg](#page-171-1)

+container

4

**Description** CAN Identifier of transmit CAN L-PDUs used by the CAN Driver for CAN L-PDU

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00823] Parameter Name** CanIfTxPduCanIdMask **Parent Container** [CanIfTxPduCfg](#page-174-1)

**Type** EcucIntegerParamDef **Range** 0 .. 3758096383 **Default value** 3758096383 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00592] Parameter Name** CanIfTxPduCanId **Parent Container** [CanIfTxPduCfg](#page-174-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

identifier

<span id="page-175-1"></span>is not 3.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-175-0"></span>transmission. Range: 11 Bit For Standard CAN Identifier ... 29 Bit For Extended CAN

The CAN Identifier may be omitted for dynamic transmit L-PDUs and CAN XL PDUs.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

11 bits for Standard CAN Identifier, 29 bits for Extended CAN Identifier.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

176 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Description** Identifier mask which denotes relevant bits in the CAN Identifier. This parameter may

dependency: Not relevant if CanIfTxPduXLParams is configured and CanIfXLSduType

be used to keep parts of the CAN Identifier of dynamic transmit L-PDUs static. Range:

**SWS Item [ECUC\_CanIf\_00590] Parameter Name** CanIfTxPduCanIdType **Parent Container** [CanIfTxPduCfg](#page-174-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** CanIfTxPduId **Parent Container** [CanIfTxPduCfg](#page-174-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**SWS Item [ECUC\_CanIf\_00773] Parameter Name** CanIfTxPduPnFilterPdu **Parent Container** [CanIfTxPduCfg](#page-174-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00591]**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Description** Type of CAN Identifier of the transmit CAN L-PDU used by the CAN Driver module for

EXTENDED\_CAN CAN frame with extended identifier (29 bits) EXTENDED\_FD\_CAN CAN FD frame with extended identifier (29 bits) STANDARD\_CAN CAN frame with standard identifier (11 bits)

STANDARD\_FD\_CAN CAN FD frame with standard identifier (11 bits)

dependency: Not relevant if CanIfTxPduXLParams is configured and CanIfXLSduType

which will pass the CanIfPnFilter. If there is no CanIfTxPduPnFilterPdu configured per

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-176-1"></span>CAN L-PDU transmission.

<span id="page-176-0"></span>is not 3, otherwise mandatory.

Range: 0..max. number of CantTxPduIds

**Link time** –

**Post-build time** –

**Description** If CanIfPublicPnFilterSupport is enabled, by this parameter PDUs could be configured

<span id="page-176-2"></span>5

177 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

controller, the corresponding controller applies no CanIfPnFilter.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** ECU wide unique, symbolic handle for transmit CAN L-SDU.

withAuto = true

4

**Description** Enables and disables transmit confirmation for each transmit CAN L-SDU for reading

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-177-1"></span>dependency: CanIfPublicReadTxPduNotifyStatusApi must be enabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If CanIfTxPduTriggerTransmit is TRUE then CanIfTxPduUserTx ConfirmationUL has to be either PDUR or CDD and CanIfTxPduUserTriggerTransmit

dependency: This parameter shall only be configurable if CanIfPublicPnSupport equals

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanIf\_00589] Parameter Name** CanIfTxPduReadNotifyStatus

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00840] Parameter Name** CanIfTxPduTriggerTransmit

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00845] Parameter Name** CanIfTxPduTruncation **Parent Container** [CanIfTxPduCfg](#page-174-1)

**Parent Container** [CanIfTxPduCfg](#page-174-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parent Container** [CanIfTxPduCfg](#page-174-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-177-0"></span>True.

its notification status.

True: Enabled False: Disabled

**Description** Determines if or if not CanIf shall use the trigger transmit API for this PDU.

Name has to be specified accordingly.

5

178 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-178-0"></span>**Post-build time** X VARIANT-POST-BUILD

STATIC CAN ID is defined at compile-time.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-178-1"></span>depends on the parameter CanIfTxPduUserTxConfirmationUL. If CanIfTxPduUserTx ConfirmationUL equals CAN\_TP, CAN\_NM, PDUR, XCP, CAN\_TSYN, J1939NM or J1939TP, the name of the <User\_TriggerTransmit> is fixed. If CanIfTxPduUserTx ConfirmationUL equals CDD, the name of the <User\_TxConfirmation> is selectable. Please be aware that this parameter depends on the same parameter as CanIfTxPdu UserTxConfirmationName. It shall be clear which upper layer is responsible for that

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Description** Enables/disables truncation of PDUs that exceed the configured size.

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-174-1)

**Multiplicity** 0..1

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_CanIf\_00842]**

**Type** EcucFunctionNameDef

**Parameter Name** CanIfTxPduUserTriggerTransmitName

PDU.

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00593] Parameter Name** CanIfTxPduType **Parent Container** [CanIfTxPduCfg](#page-174-1)

**Type** EcucEnumerationParamDef

**Description** Defines the type of each transmit CAN L-PDU.

**Range** DYNAMIC CAN ID is defined at runtime.

**Description** This parameter defines the name of the <User\_TriggerTransmit>. This parameter

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

179 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-179-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-179-0"></span>VARIANT-POST-BUILD

4

**Post-build time** –

ConfirmationUL to be either PDUR or CDD.

**Description** This parameter defines the name of the <User\_TxConfirmation>. This parameter

**Post-build time** –

**Post-build time** –

**Description** This parameter defines the upper layer (UL) module to which the confirmation of the

CAN\_NM CAN NM CAN\_TP CAN TP

CDD Complex Driver J1939NM J1939Nm J1939TP J1939Tp

PDUR PDU Router 5

180 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00528]**

**Type** EcucFunctionNameDef

**Parent Container** [CanIfTxPduCfg](#page-174-1)

**Multiplicity** 0..1

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfTxPduCfg](#page-174-1)

**Multiplicity** 0..1

**Range**

**SWS Item [ECUC\_CanIf\_00527]**

**Type** EcucEnumerationParamDef

**Parameter Name** CanIfTxPduUserTxConfirmationUL

**Value Configuration Class**

**Parameter Name** CanIfTxPduUserTxConfirmationName

**Link time** X VARIANT-LINK-TIME,

dependency: CanIfTxPduUserTriggerTransmitName requires CanIfTxPduUserTx

depends on the parameter CanIfTxPduUserTxConfirmationUL. If CanIfTxPduUserTx ConfirmationUL equals CAN\_TP, CAN\_NM, PDUR, XCP, CAN\_TSYN, J1939NM or J1939TP, the name of the <User\_TxConfirmation> is fixed. If CanIfTxPduUserTx ConfirmationUL equals CDD, the name of the <User\_TxConfirmation> is selectable.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

successfully transmitted CanTxPduId has to be routed via the <User\_TxConfirmation>. This <User\_TxConfirmation> has to be invoked when the confirmation of the configured CanTxPduId will be received by a Tx confirmation event from the CAN Driver module. If no upper layer (UL) module is configured, no <User\_TxConfirmation> has to be called in case of a Tx confirmation event of the CanTxPduId from the CAN Driver module.

CAN\_TSYN Global Time Synchronization over CAN

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

<span id="page-180-0"></span>**Post-build time** –

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

CanIfTTTxFrameTriggering 0..1 CanIfTTTxFrameTriggering is specified in the SWS TTCAN

[CanIfTxPduXLParams](#page-182-1) 0..1 CAN XL parameters. Identifies the CanIfTxPduCfg as CAN XL PDU.

181 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Description** Configurable reference to a CanIf buffer configuration.

<span id="page-180-1"></span>COM-Stack.

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Included Containers**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00603] Parameter Name** CanIfTxPduRef **Parent Container** [CanIfTxPduCfg](#page-174-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00831] Parameter Name** CanIfTxPduBufferRef **Parent Container** [CanIfTxPduCfg](#page-174-1)

**Type** Reference to [CanIfBufferCfg](#page-217-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

XCP Extended Calibration Protocol

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

If\_00675), and a joblist is used.

Interface and defines Frame trigger for TTCAN transmission. This container is only included and valid if TTCAN is supported by the controller, enabled (see CanIfSupportTTCAN, ECUC\_Can

PDUR: EcucEnumerationLiteralDef CAN\_NM: EcucEnumerationLiteralDef

J1939TP: EcucEnumerationLiteralDef

CDD: EcucEnumerationLiteralDef

J1939NM: EcucEnumerationLiteralDef

CAN\_TSYN: EcucEnumerationLiteralDef

XCP: EcucEnumerationLiteralDef

CanIfTxPduUserTxConfirmationName: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

STANDARD\_FD\_CAN: EcucEnumerationLiteralDef EXTENDED\_FD\_CAN: EcucEnumerationLiteralDef

STANDARD\_CAN: EcucEnumerationLiteralDef EXTENDED\_CAN: EcucEnumerationLiteralDef

CanIfTxPduPnFilterPdu: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxPduTruncation: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

CanIfBufferCfg: EcucParamConfContainerDef lowerMultiplicity = 0

CAN\_TP: EcucEnumerationLiteralDef

+destination

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> CanIfTxPduId: EcucIntegerParamDef

CanIfTxPduCanIdMask: EcucIntegerParamDef

CanIfTxPduCanIdType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxPduReadNotifyStatus: EcucBooleanParamDef defaultValue = false

CanIfTxPduUserTxConfirmationUL: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

CanIfTxPduRef: EcucReferenceDef

+literal

+literal

+parameter

+parameter

+parameter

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

CanIfTxPduType: EcucEnumerationParamDef

CanIfTxPduTriggerTransmit: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CanIfTxPduXLParams: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucReferenceDef

CanIfTxPduBufferRef: upperMultiplicity = \*

+destination

+parameter

+literal

**Figure 10.7: AR\_EcucDef\_CanIfTxPduCfg**

182 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

+literal

STATIC: EcucEnumerationLiteralDef DYNAMIC: EcucEnumerationLiteralDef

> CanIfTxPduUserTriggerTransmitName: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

min = 0 max = 4294967295 withAuto = true symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

+parameter

+subContainer

min = 0 max = 3758096383 defaultValue = 3758096383 lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-182-0"></span>**10.1.6 CanIfTxPduXLParams**

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 2047 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_CanIf\_00856] Parameter Name** CanIfXLPriorityId **Parent Container** [CanIfTxPduXLParams](#page-182-1)

**Type** EcucIntegerParamDef

**Description** Priority ID of a CAN XL message.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_CanIf\_00855] Container Name** CanIfTxPduXLParams **Parent Container** [CanIfTxPduCfg](#page-174-1)

**SWS Item [ECUC\_CanIf\_00859] Parameter Name** CanIfXLAcceptanceField **Parent Container** [CanIfTxPduXLParams](#page-182-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Acceptance field of a CAN XL message.

**Description** CAN XL parameters. Identifies the CanIfTxPduCfg as CAN XL PDU.

<span id="page-182-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-182-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

183 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-182-2"></span>dependency: Not relevant for CanIfXLSduType = 3.

<span id="page-183-0"></span>4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-183-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

184 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanIfXLVcid

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanIf\_00857]**

**Parent Container** [CanIfTxPduXLParams](#page-182-1)

**Type** EcucIntegerParamDef

**Description** Virtual CAN network ID of a CAN XL message.

**SWS Item [ECUC\_CanIf\_00858] Parameter Name** CanIfXLSduType **Parent Container** [CanIfTxPduXLParams](#page-182-1)

**Type** EcucIntegerParamDef

**Description** SDU type of a CAN XL message.

CanIfXLPriorityId: EcucIntegerParamDef

min = 0 max = 2047 lowerMultiplicity = 0 upperMultiplicity = 1 CanIfXLVcid: EcucIntegerParamDef

+parameter

+parameter

+parameter

**Figure 10.8: AR\_EcucDef\_CanIfTxPduXLParams**

**Description** This container contains the configuration (parameters) of each receive CAN L-PDU.

<span id="page-184-2"></span>5

185 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

name of Receive L-PDU.

and ACCEPTANCEFIELD\_32.

+parameter

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 CanIfXLSduType: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 CanIfXLAcceptanceField: EcucIntegerParamDef

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-184-1"></span>The SHORT-NAME of "CanIfRxPduConfig" container itself represents the symolic

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This L-SDU produces a meta data item of type CAN\_ID\_32, and, depending on CanIf RxPduXLParams, meta data items of type PRIORITYID\_16, VLAN\_16, SDUTYPE\_8,

CanIfTxPduXLParams: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-184-0"></span>**10.1.7 CanIfRxPduCfg**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_CanIf\_00249] Container Name** CanIfRxPduCfg **Parent Container** [CanIfInitCfg](#page-171-1)

**SWS Item [ECUC\_CanIf\_00598] Parameter Name** CanIfRxPduCanId **Parent Container** [CanIfRxPduCfg](#page-184-1)

CanIfTxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

4 **Description** CAN Identifier of Receive CAN L-PDUs used by the CAN Interface. Exa: Software

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**SWS Item [ECUC\_CanIf\_00596] Parameter Name** CanIfRxPduCanIdType **Parent Container** [CanIfRxPduCfg](#page-184-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00822] Parameter Name** CanIfRxPduCanIdMask **Parent Container** [CanIfRxPduCfg](#page-184-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911 **Default value** 536870911 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

Identifier.

<span id="page-185-1"></span>reception.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

Filtering. This parameter is used if exactly one Can Identifier is assigned to the Pdu. If a range is assigned then the CanIfRxPduCanIdRange parameter shall be used. Range: 11 Bit For Standard CAN Identifier ... 29 Bit For Extended CAN identifier

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-185-0"></span>defines a CAN Identifier range in an alternative way to CanIfRxPduCanIdRange. It identifies the bits of the configured CAN Identifier that must match the received CAN Identifier. Range: 11 bits for Standard CAN Identifier, 29 bits for Extended CAN

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

identifier (29 bits)

**Description** Identifier mask which denotes relevant bits in the CAN Identifier. This parameter

**Description** CAN Identifier of receive CAN L-PDUs used by the CAN Driver for CAN L-PDU

**Range** EXTENDED\_CAN CAN 2.0 or CAN FD frame with extended

5

186 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

4

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanIf\_00599] Parameter Name** CanIfRxPduDataLength

**Type** EcucIntegerParamDef

**Parent Container** [CanIfRxPduCfg](#page-184-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 2048 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00846] Parameter Name** CanIfRxPduDataLengthCheck

**Type** EcucBooleanParamDef

**Parent Container** [CanIfRxPduCfg](#page-184-1)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

EXTENDED\_FD\_CAN CAN FD frame with extended identifier (29 bits) EXTENDED\_NO\_FD\_CAN CAN 2.0 frame with extended identifier (29 bits) STANDARD\_CAN CAN 2.0 or CAN FD frame with standard

STANDARD\_FD\_CAN CAN FD frame with standard identifier (11 bits) STANDARD\_NO\_FD\_CAN CAN 2.0 frame with standard identifier (11 bits)

dependency: Not relevant if CanIfRxPduXLParams is configured and CanIfXLSduType

is used for Data Length Check. Additionally it might specify the valid bits in case of the

The data area size of a CAN L-PDU can have a range from 0 to 2048 bytes.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If CanIfRxPduDataLength > 8 then CanIfRxPduCanIdType must not be STANDARD\_NO\_FD\_CAN or EXTENDED\_NO\_FD\_CAN If CanIfRxPduDataLength >

check will be executed during the reception of this PDU. False: No data length check

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-186-0"></span>is not 3, otherwise mandatory.

**Description** Data length of the received CAN L-PDUs used by the CAN Interface. This information

<span id="page-186-1"></span>64 then CanIfRxPduXLParams must be present.

**Description** This parameter switches the message specific data length check. True: Data length

will be executed during the reception of this PDU.

5

187 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

discrete DLC for CAN FD L-PDUs > 8 bytes.

identifier (11 bits)

4

**Description** ECU wide unique, symbolic handle for receive CAN L-SDU. It shall fulfill ANSI/ AUTOSAR definitions for constant defines. Range: 0..max. number of defined CanRxPduIds

**Link time** –

**Post-build time** –

**Description** Enables and disables the Rx buffering for reading of received L-SDU data. True: Enabled False: Disabled

**Description** Enables and disables receive indication for each receive CAN L-SDU for reading its

<span id="page-187-2"></span>5

188 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

notification status.

True: Enabled False: Disabled

<span id="page-187-1"></span>is not 3. withAuto = true

**Pre-compile time** X All Variants

dependency: Not relevant if CanIfRxPduXLParams is configured and CanIfXLSduType

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** CanIfRxPduId **Parent Container** [CanIfRxPduCfg](#page-184-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00600] Parameter Name** CanIfRxPduReadData **Parent Container** [CanIfRxPduCfg](#page-184-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanIf\_00595] Parameter Name** CanIfRxPduReadNotifyStatus

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-184-1)

**Multiplicity** 1

**Default value** false

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00597]**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-187-0"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-188-1"></span>4

**Description** This parameter defines the name of the <User\_RxIndication>. This parameter depends

the name of the <User\_RxIndication> is selectable.

**Post-build time** –

**Post-build time** –

**Description** This parameter defines the upper layer (UL) module to which the indication of the

CAN\_NM CAN NM CAN\_TP CAN TP

CDD Complex Driver J1939NM J1939Nm J1939TP J1939Tp

PDUR PDU Router 5

189 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: CanIfPublicReadRxPduNotifyStatusApi must be enabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

successfully received CANRXPDUID has to be routed via <User\_RxIndication>. This <User\_RxIndication> has to be invoked when the indication of the configured CANRXPDUID will be received by an Rx indication event from the CAN Driver module. If no upper layer (UL) module is configured, no <User\_RxIndication> has to be called in case of an Rx indication event of the CANRXPDUID from the CAN Driver module.

CAN\_TSYN Global Time Synchronization over CAN

VARIANT-POST-BUILD

<span id="page-188-0"></span>VARIANT-POST-BUILD

on the parameter CanIfRxPduUserRxIndicationUL. If CanIfRxPduUserRxIndicationUL equals CAN\_TP, CAN\_NM, PDUR, XCP, CAN\_TSYN, J1939NM or J1939TP, the name of the <User\_RxIndication> is fixed. If CanIfRxPduUserRxIndicationUL equals CDD,

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanIf\_00530]**

**Type** EcucFunctionNameDef

**Parent Container** [CanIfRxPduCfg](#page-184-1)

**Multiplicity** 0..1

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfRxPduCfg](#page-184-1)

**Multiplicity** 0..1

**Range**

**SWS Item [ECUC\_CanIf\_00529]**

**Parameter Name** CanIfRxPduUserRxIndicationUL

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Parameter Name** CanIfRxPduUserRxIndicationName

**Value Configuration Class**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

**Description** The HRH to which Rx L-PDU belongs to, is referred through this parameter.

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

[CanIfRxPduCanIdRange](#page-193-1) 0..1 Optional container that allows to map a range of CAN Ids to one PduId. [CanIfRxPduXLParams](#page-191-3) 0..1 CAN XL parameters. Identifies the CanIfRxPduCfg as CAN XL PDU. CanIfTTRxFrameTriggering 0..1 CanIfTTRxFrameTriggering is specified in the SWS TTCAN

190 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

COM-Stack.

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanIf\_00601] Parameter Name** CanIfRxPduRef **Parent Container** [CanIfRxPduCfg](#page-184-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00602] Parameter Name** CanIfRxPduHrhIdRef **Parent Container** [CanIfRxPduCfg](#page-184-1)

**Type** Reference to [CanIfHrhCfg](#page-212-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

XCP Extended Calibration Protocol

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Interface and defines Frame trigger for TTCAN reception. This container is only included and valid if TTCAN is supported by the controller, enabled (see CanIfSupportTTCAN, ECUC\_Can

If\_00675), and a joblist is used for reception.

<span id="page-189-0"></span>dependency: This information has to be derived from the CAN Driver configuration.

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHrhIdSymRef: EcucChoiceReferenceDef requiresSymbolicNameValue = true

PDUR: EcucEnumerationLiteralDef

XCP: EcucEnumerationLiteralDef J1939NM: EcucEnumerationLiteralDef

CAN\_TSYN: EcucEnumerationLiteralDef

CAN\_NM: EcucEnumerationLiteralDef

J1939TP: EcucEnumerationLiteralDef

CAN\_TP: EcucEnumerationLiteralDef CDD: EcucEnumerationLiteralDef

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

STANDARD\_CAN: EcucEnumerationLiteralDef EXTENDED\_CAN: EcucEnumerationLiteralDef

STANDARD\_FD\_CAN: EcucEnumerationLiteralDef EXTENDED\_FD\_CAN: EcucEnumerationLiteralDef

STANDARD\_NO\_FD\_CAN: EcucEnumerationLiteralDef EXTENDED\_NO\_FD\_CAN: EcucEnumerationLiteralDef

+parameter

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> CanIfRxPduId: EcucIntegerParamDef

CanIfRxPduCanIdType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CanIfRxPduReadData: EcucBooleanParamDef defaultValue = false

CanIfRxPduHrhIdRef: EcucReferenceDef

CanIfRxPduReadNotifyStatus: EcucBooleanParamDef defaultValue = false

+parameter

+reference

+parameter

+reference

+parameter

CanIfRxPduRef: EcucReferenceDef

CanIfRxPduUserRxIndicationUL: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+parameter

AUTOSAR CP R23-11

CanIfRxPduCanId: EcucIntegerParamDef

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

CanIfRxPduDataLength: EcucIntegerParamDef

CanIfRxPduDataLengthCheck: EcucBooleanParamDef defaultValue = true

> min = 0 max = 2048

+literal

+literal

+literal

+parameter

+parameter

**Figure 10.9: AR\_EcucDef\_CanIfRxPduCfg**

191 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

+literal

+literal +literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+destination

+destination

<span id="page-191-0"></span>**10.1.8 CanIfRxPduXLParams**

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 2047 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_CanIf\_00856] Parameter Name** CanIfXLPriorityId **Parent Container** [CanIfRxPduXLParams](#page-191-3)

**Type** EcucIntegerParamDef

**Description** Priority ID of a CAN XL message.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_CanIf\_00860] Container Name** CanIfRxPduXLParams **Parent Container** [CanIfRxPduCfg](#page-184-1)

**SWS Item [ECUC\_CanIf\_00859] Parameter Name** CanIfXLAcceptanceField **Parent Container** [CanIfRxPduXLParams](#page-191-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Acceptance field of a CAN XL message.

**Description** CAN XL parameters. Identifies the CanIfRxPduCfg as CAN XL PDU.

<span id="page-191-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-191-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

192 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-191-2"></span>dependency: Not relevant for CanIfXLSduType = 3.

<span id="page-192-0"></span>4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-192-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

193 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanIfXLVcid

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanIf\_00857]**

**Parent Container** [CanIfRxPduXLParams](#page-191-3)

**Type** EcucIntegerParamDef

**Description** Virtual CAN network ID of a CAN XL message.

**SWS Item [ECUC\_CanIf\_00858] Parameter Name** CanIfXLSduType **Parent Container** [CanIfRxPduXLParams](#page-191-3)

**Type** EcucIntegerParamDef

**Description** SDU type of a CAN XL message.

CanIfXLPriorityId: EcucIntegerParamDef

min = 0 max = 2047 lowerMultiplicity = 0 upperMultiplicity = 1 CanIfXLVcid: EcucIntegerParamDef

CanIfRxPduXLParams: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-193-0"></span>**10.1.9 CanIfRxPduCanIdRange**

**SWS Item [ECUC\_CanIf\_00743] Container Name** CanIfRxPduCanIdRange

**SWS Item [ECUC\_CanIf\_00745]**

**Parent Container** [CanIfRxPduCanIdRange](#page-193-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Parameter Name** CanIfRxPduCanIdRangeLowerCanId

**Parent Container** [CanIfRxPduCfg](#page-184-1)

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 CanIfXLSduType: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 CanIfXLAcceptanceField: EcucIntegerParamDef

<span id="page-193-1"></span>min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**Figure 10.10: AR\_EcucDef\_CanIfRxPduXLParams**

**Description** Lower CAN Identifier of a receive CAN L-PDU for identifier range definition, in which all

194 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Optional container that allows to map a range of CAN Ids to one PduId.

CAN Ids are mapped to one PduId.

+parameter

+parameter

+parameter

**SWS Item [ECUC\_CanIf\_00744]**

**Parent Container** [CanIfRxPduCanIdRange](#page-193-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

<span id="page-194-0"></span>**10.1.10 CanIfDispatchCfg**

**Parent Container** [CanIf](#page-157-2)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanIf\_00250] Container Name** CanIfDispatchCfg

**SWS Item [ECUC\_CanIf\_00791]**

**Type** EcucFunctionNameDef

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Parameter Name** CanIfRxPduCanIdRangeUpperCanId

**Description** Upper CAN Identifier of a receive CAN L-PDU for identifier range definition, in which all

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-194-1"></span>functions defined in this container are common to all configured CAN Driver / CAN

DispatchUserCheckTrcvWakeFlagIndicationUL equals CAN\_SM the name of <User\_ CheckTrcvWakeFlagIndication> is fixed. If it equals CDD, the name is selectable. If Can IfPublicPnSupport equals True and CanIfPublicTrcvPnEnable equals True, this

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-194-2"></span>VARIANT-POST-BUILD

CAN Ids are mapped to one PduId.

**Description** Callback functions provided by upper layer modules of the CanIf. The callback

**Description** This parameter defines the name of <User\_CheckTrcvWakeFlagIndication>. If CanIf

Transceiver Driver modules.

parameter shall be configurable.

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

195 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Parameter Name** CanIfDispatchUserCheckTrcvWakeFlagIndicationName

<span id="page-195-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-195-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** This parameter defines the upper layer module to which the CheckTrcvWakeFlag

**Post-build time** –

**Post-build time** –

**Description** This parameter defines the name of <User\_ClearTrcvWufFlagIndication>. If CanIf

parameter shall be configurable.

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

196 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

DispatchUserClearTrcvWufFlagIndicationUL equals CAN\_SM the name of <User\_ ClearTrcvWufFlagIndication> is fixed. If it equals CDD, the name is selectable. If CanIf PublicPnSupport equals True and CanIfPublicTrcvPnEnable equals True, this

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanIfPublicPnSupport, CanIfPublicTrcvPnEnable

Support, CanIfPublicTrcvPnEnable

**Parameter Name** CanIfDispatchUserCheckTrcvWakeFlagIndicationUL

**Range** CAN\_SM CAN State Manager

**Parameter Name** CanIfDispatchUserClearTrcvWufFlagIndicationName

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00792]**

**Type** EcucEnumerationParamDef

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00789]**

**Type** EcucFunctionNameDef

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Link time** X VARIANT-LINK-TIME,

dependency: CanIfDispatchUserCheckTrcvWakeFlagIndicationUL, CanIfPublicPn

Indication from the Driver modules have to be routed. If CanIfPublicPnSupport equals True and CanIfPublicTrcvPnEnable equals True, this parameter shall be configurable.

<span id="page-196-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-196-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** This parameter defines the upper layer module to which the ClearTrcvWufFlag

**Post-build time** –

**Post-build time** –

**Description** This parameter defines the name of <User\_ConfirmCtrlPnAvailability>. If CanIf

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

197 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

DispatchUserConfirmCtrlPnAvailabilityUL equals CAN\_SM the name of <User\_Confirm CtrlPnAvailability> is fixed. If it equals CDD, the name is selectable. If CanIfPublicPn Support equals True and CanIfPublicCtrlPnEnable equals True, this parameter shall be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanIfPublicPnSupport, CanIfPublicTrcvPnEnable

Support, CanIfPublicTrcvPnEnable

**Parameter Name** CanIfDispatchUserClearTrcvWufFlagIndicationUL

**Range** CAN\_SM CAN State Manager

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00790]**

**Type** EcucEnumerationParamDef

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00867]**

**Type** EcucFunctionNameDef

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** CanIfDispatchUserConfirmCtrlPnAvailabilityName

configurable.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Link time** X VARIANT-LINK-TIME,

dependency: CanIfDispatchUserClearTrcvWufFlagIndicationUL, CanIfPublicPn

Indication from the Driver modules have to be routed. If CanIfPublicPnSupport equals True and CanIfPublicTrcvPnEnable equals True, this parameter shall be configurable.

<span id="page-197-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-197-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Description** This parameter defines the upper layer module to which the ConfirmCtrlPnAvailability

CDD Complex Driver

**Post-build time** –

**Post-build time** –

**Description** This parameter defines the name of <User\_ConfirmPnAvailability>. If CanIfDispatch

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

198 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

UserConfirmPnAvailabilityUL equals CAN\_SM the name of <User\_ConfirmPn Availability> is fixed. If it equals CDD, the name is selectable. If CanIfPublicPnSupport equals True and CanIfPublicTrcvPnEnable equals True, this parameter shall be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanIfPublicPnSupport, CanIfPublicCtrlPnEnable

**Post-build time** –

CanIfPublicCtrlPnEnable

**Range** CAN\_SM CAN State Manager

**Parameter Name** CanIfDispatchUserConfirmCtrlPnAvailabilityUL

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00868]**

**Type** EcucEnumerationParamDef

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00819]**

**Type** EcucFunctionNameDef

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** CanIfDispatchUserConfirmPnAvailabilityName

configurable.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Link time** X VARIANT-LINK-TIME,

dependency: CanIfDispatchUserConfirmCtrlPnAvailabilityUL,CanIfPublicPnSupport,

notification from the Driver modules have to be routed. If CanIfPublicPnSupport equals True and CanIfPublicCtrlPnEnable equals True, this parameter shall be configurable.

<span id="page-198-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-198-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** This parameter defines the upper layer module to which the ConfirmPnAvailability

**Post-build time** –

**Post-build time** –

**Description** This parameter defines the name of <User\_ControllerBusOff>. This parameter

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

199 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

depends on the parameter CanIfDispatchUserCtrlBusOffUL. If CanIfDispatchUserCtrl BusOffUL equals CAN\_SM the name of <User\_ControllerBusOff> is fixed. If CanIf DispatchUserCtrlBusOffUL equals CDD, the name of <User\_ControllerBusOff> is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: CanIfPublicPnSupport, CanIfPublicTrcvPnEnable

PublicTrcvPnEnable

**Range** CAN\_SM CAN State Manager

**Parameter Name** CanIfDispatchUserConfirmPnAvailabilityUL

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00820]**

**Type** EcucEnumerationParamDef

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00525]**

**Type** EcucFunctionNameDef

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 0..1

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** CanIfDispatchUserCtrlBusOffName

selectable.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Link time** X VARIANT-LINK-TIME,

dependency: CanIfDispatchUserConfirmPnAvailabilityUL, CanIfPublicPnSupport, CanIf

notification from the Driver modules have to be routed. If CanIfPublicPnSupport equals True and CanIfPublicTrcvPnEnable equals True, this parameter shall be configurable.

<span id="page-199-0"></span>VARIANT-POST-BUILD

<span id="page-199-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

dependency: CanIfDispatchUserCtrlBusOffUL

**Description** This parameter defines the upper layer (UL) module to which the notifications of all

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

depends on the parameter CanIfDispatchUserCtrlModeIndicationUL. If CanIfDispatch UserCtrlModeIndicationUL equals CAN\_SM the name of <User\_ControllerMode Indication> is fixed. If CanIfDispatchUserCtrlModeIndicationUL equals CDD, the name

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

the provider of <User\_ControllerBusOff>.

**Post-build time** –

**Description** This parameter defines the name of <User\_ControllerModeIndication>. This parameter

of <User\_ControllerModeIndication> is selectable.

**Post-build time** –

**Post-build time** –

dependency: CanIfDispatchUserCtrlModeIndicationUL

200 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Range** CAN\_SM CAN State Manager

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00547]**

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00683]**

**Type** EcucFunctionNameDef

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 0..1

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parameter Name** CanIfDispatchUserCtrlModeIndicationName

**Value Configuration Class**

**Parameter Name** CanIfDispatchUserCtrlBusOffUL

**Type** EcucEnumerationParamDef

**Link time** X VARIANT-LINK-TIME,

ControllerBusOff events from the CAN Driver modules have to be routed via <User\_ ControllerBusOff>. There is no possibility to configure no upper layer (UL) module as

<span id="page-200-2"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-200-1"></span>VARIANT-POST-BUILD

**SWS Item [ECUC\_CanIf\_00684]**

**Type** EcucEnumerationParamDef

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00685]**

**Type** EcucFunctionNameDef

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 0..1

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00686]**

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Parameter Name** CanIfDispatchUserTrcvModeIndicationUL

**Value Configuration Class**

**Parameter Name** CanIfDispatchUserTrcvModeIndicationName

**Value Configuration Class**

**Parameter Name** CanIfDispatchUserCtrlModeIndicationUL

**Description** This parameter defines the upper layer (UL) module to which the notifications of all

**Post-build time** –

**Description** This parameter defines the name of <User\_TrcvModeIndication>. This parameter

TrcvModeIndication> is selectable.

**Post-build time** –

**Post-build time** –

**Description** This parameter defines the upper layer (UL) module to which the notifications of all

5

201 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

callback function will be called.

dependency: CanIfDispatchUserTrcvModeIndicationUL

CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

ControllerModeIndication>.

**Range** CAN\_SM CAN State Manager

<span id="page-200-0"></span>ControllerTransition events from the CAN Driver modules have to be routed via <User\_

depends on the parameter CanIfDispatchUserTrcvModeIndicationUL. If CanIfDispatch UserTrcvModeIndicationUL equals CAN\_SM the name of <User\_TrcvModeIndication> is fixed. If CanIfDispatchUserTrcvModeIndicationUL equals CDD, the name of <User\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

TransceiverTransition events from the CAN Transceiver Driver modules have to be routed via <User\_TrcvModeIndication>. If no UL module is configured, no upper layer

VARIANT-POST-BUILD

<span id="page-201-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-201-0"></span>VARIANT-POST-BUILD

4

CDD Complex Driver

**Post-build time** –

**Post-build time** –

**Description** This parameter defines the name of <User\_ValidateWakeupEvent>. This parameter

**Post-build time** –

**Post-build time** –

**Description** This parameter defines the upper layer (UL) module to which the notifications about

5

202 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

dependency: CanIfDispatchUserValidateWakeupEventUL

name of <User\_ValidateWakeupEvent> is selectable.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

depends on the parameter CanIfDispatchUserValidateWakeupEventUL. If CanIf DispatchUserValidateWakeupEventUL equals ECUM, the name of <User\_Validate WakeupEvent> is fixed. If CanIfDispatchUserValidateWakeupEventUL equals CDD, the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

positive former requested wake up sources have to be routed via <User\_Validate

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00531]**

**Type** EcucFunctionNameDef

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 0..1

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00549]**

**Parent Container** [CanIfDispatchCfg](#page-194-1)

**Multiplicity** 0..1

**Parameter Name** CanIfDispatchUserValidateWakeupEventUL

WakeupEvent>.

**Value Configuration Class**

**Parameter Name** CanIfDispatchUserValidateWakeupEventName

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucEnumerationParamDef

**Range** CAN\_SM CAN State Manager

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

203 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

ECUM ECU State Manager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Type** EcucEnumerationParamDef

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** CDD Complex Driver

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

+literal

+literal

+literal

+parameter

+literal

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

204 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIfDispatchUserConfirmPnAvailabilityUL: EcucEnumerationParamDef

upperMultiplicity = 1 CDD: EcucEnumerationLiteralDef

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 minLength = 1 maxLength = 32

lowerMultiplicity = 1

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

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-204-0"></span>**10.1.11 CanIfCtrlCfg**

**SWS Item [ECUC\_CanIf\_00546]**

**SWS Item [ECUC\_CanIf\_00647]**

modules

<span id="page-204-3"></span>withAuto = true

**Parameter Name** CanIfCtrlId **Parent Container** [CanIfCtrlCfg](#page-204-2)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanIfCtrlCfg](#page-204-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00637] Parameter Name** CanIfCtrlWakeupSupport

**Type** EcucBooleanParamDef

**Description** This container contains the configuration (parameters) of an adressed CAN controller

**Link time** –

**Post-build time** –

**Description** This parameter abstracts from the CAN Driver specific parameter Controller. Each

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** This parameter defines if a respective controller of the referenced CAN Driver modules

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

is queriable for wake up events. True: Enabled False: Disabled

**Post-build time** –

205 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-204-2"></span>by an underlying CAN Driver module. This container is configurable per CAN controller.

VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-204-1"></span>controller of all connected CAN Driver modules shall be assigned to one specific ControllerId of the CanIf. Range: 0..number of configured controllers of all CAN Driver

**Container Name** CanIfCtrlCfg **Parent Container** [CanIfCtrlDrvCfg](#page-206-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

VARIANT-POST-BUILD

CanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> CanControllerId: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+destination

**SWS Item [ECUC\_CanIf\_00636] Parameter Name** CanIfCtrlCanCtrlRef **Parent Container** [CanIfCtrlCfg](#page-204-2)

**Type** Symbolic name reference to CanController

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

CanIfCtrlDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Scope / Dependency** scope: ECU

**Description** This parameter references to the logical handle of the underlying CAN controller from

ControllerId, CanWakeupSourceRef

**Post-build time** –

dependency: amount of CAN controllers

<span id="page-205-0"></span>the CAN Driver module to be served by the CAN Interface module. The following parameters of CanController config container shall be referenced by this link: Can

Range: 0..max. number of underlying supported CAN controllers

CanIfCtrlCanCtrlRef: EcucReferenceDef requiresSymbolicNameValue = true

CanIfCtrlId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

**Figure 10.12: AR\_EcucDef\_CanIfCtrlCfg**

206 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

+parameter

+parameter

+reference

CanIfCtrlWakeupSupport: EcucBooleanParamDef defaultValue = False

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-206-0"></span>**10.1.12 CanIfCtrlDrvCfg**

**Parent Container** [CanIf](#page-157-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00253] Container Name** CanIfCtrlDrvCfg

**SWS Item [ECUC\_CanIf\_00642] Parameter Name** CanIfCtrlDrvInitHohConfigRef

**Description** Reference to the Init Hoh Configuration

**Type** Reference to [CanIfInitHohCfg](#page-210-1)

**Parent Container** [CanIfCtrlDrvCfg](#page-206-1)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanIf\_00638] Parameter Name** CanIfCtrlDrvNameRef **Parent Container** [CanIfCtrlDrvCfg](#page-206-1)

**Description** CAN Interface Driver Reference.

**Type** Reference to CanGeneral

the CAN driver.

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration parameters for all the underlying CAN Driver modules are aggregated

**Link time** –

**Post-build time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[CanIfCtrlCfg](#page-204-2) 1..\* This container contains the configuration (parameters) of an

207 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

has to be provided.

<span id="page-206-1"></span>under this container. For each CAN Driver module a seperate instance of this container

VARIANT-LINK-TIME, VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

This reference can be used to get any information (Ex. Driver Name, Vendor ID) from

The CAN Driver name can be derived from the ShortName of the CAN driver module.

adressed CAN controller by an underlying CAN Driver module.

This container is configurable per CAN controller.

**Pre-compile time** X All Variants

CanGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

CanIfCtrlDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

-

 

**SWS Item [ECUC\_CanIf\_00273] Container Name** CanIfTrcvDrvCfg

 -

<span id="page-207-0"></span>**10.1.13 CanIfTrcvDrvCfg**

**Parent Container** [CanIf](#page-157-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

 

 -  

**Description** This container contains the configuration (parameters) of all addressed CAN

**Link time** –

**Post-build time** –

[CanIfTrcvCfg](#page-208-2) 1..\* This container contains the configuration (parameters) of one

208 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Container Name Multiplicity Scope / Dependency**

 

+reference

 -

**Figure 10.13: AR\_EcucDef\_CanIfCtrlDrvCfg**

CanIfCtrlDrvInitHohConfigRef: EcucReferenceDef

CanIfCtrlDrvNameRef: EcucReferenceDef

+reference +destination

 

<span id="page-207-1"></span>transceivers by each underlying CAN Transceiver Driver module. For each CAN transceiver Driver a seperate instance of this container shall be provided.

> VARIANT-LINK-TIME, VARIANT-POST-BUILD

addressed CAN transceiver by the underlying CAN Transceiver Driver module. For each CAN transceiver a seperate instance of

**Pre-compile time** X VARIANT-PRE-COMPILE,

this container has to be provided.

CanIfTrcvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-208-2"></span>transceiver by the underlying CAN Transceiver Driver module. For each CAN transceiver a seperate instance of this container has to be provided.

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-208-1"></span>Transceiver. Each transceiver of all connected CAN Transceiver Driver modules shall

Range: 0..number of configured transceivers of all CAN Transceiver Driver modules

VARIANT-LINK-TIME, VARIANT-POST-BUILD

+subContainer

**Figure 10.14: AR\_EcucDef\_CanIfTrcvDrvCfg**

**Description** This container contains the configuration (parameters) of one addressed CAN

**Link time** –

**Post-build time** –

**Description** This parameter abstracts from the CAN Transceiver Driver specific parameter

**Link time** –

**Post-build time** –

209 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

be assigned to one specific TransceiverId of the CanIf.

**Pre-compile time** X All Variants

CanIfTrcvDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

<span id="page-208-0"></span>**10.1.14 CanIfTrcvCfg**

**SWS Item [ECUC\_CanIf\_00587]**

**SWS Item [ECUC\_CanIf\_00654]**

**Parameter Name** CanIfTrcvId **Parent Container** [CanIfTrcvCfg](#page-208-2)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** CanIfTrcvCfg **Parent Container** [CanIfTrcvDrvCfg](#page-207-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**SWS Item [ECUC\_CanIf\_00606] Parameter Name** CanIfTrcvWakeupSupport

**Type** EcucBooleanParamDef

**Description** This parameter defines if a respective transceiver of the referenced CAN Transceiver Driver modules is queriable for wake up events.

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

the CAN transceiver driver module to be served by the CAN Interface module.

Range: 0..max. number of underlying supported CAN transceivers

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-209-0"></span>True: Enabled False: Disabled

**Post-build time** –

**Post-build time** –

dependency: amount of CAN transceivers

210 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Description** This parameter references to the logical handle of the underlying CAN transceiver from

**Parent Container** [CanIfTrcvCfg](#page-208-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00605] Parameter Name** CanIfTrcvCanTrcvRef **Parent Container** [CanIfTrcvCfg](#page-208-2)

**Type** Symbolic name reference to CanTrcvChannel

CanTrcvChannel: EcucParamConfContainerDef

CanTrcvChannelId: EcucIntegerParamDef max = 255 withAuto = true symbolicNameValue = true

upperMultiplicity = \* lowerMultiplicity = 1

+reference +parameter

VARIANT-LINK-TIME, VARIANT-POST-BUILD

CanTrcvWakeupSourceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

CanIfTrcvCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-210-0"></span>**10.1.15 CanIfInitHohCfg**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_CanIf\_00257] Container Name** CanIfInitHohCfg **Parent Container** [CanIfInitCfg](#page-171-1)

<span id="page-210-1"></span>CAN Driver.

**Container Name Multiplicity Scope / Dependency**

CanIfTrcvWakeupSupport: EcucBooleanParamDef defaultValue = false

CanIfTrcvId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+parameter

+reference

CanIfTrcvCanTrcvRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Figure 10.15: AR\_EcucDef\_CanIfTrcvCfg**

**Description** This container contains the references to the configuration setup of each underlying

**Link time** –

**Post-build time** –

[CanIfHrhCfg](#page-212-1) 0..\* This container contains configuration parameters for each

[CanIfHthCfg](#page-211-3) 0..\* This container contains parameters related to each HTH.

211 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE,

hardware receive object (HRH).

CanIfTrcvDrvCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

+subContainer

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-211-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to controller Id to which the HTH belongs to. A controller can contain one or

<span id="page-211-2"></span>5

212 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Figure 10.16: AR\_EcucDef\_CanIfInitHohCfg**

+subContainer

CanIfInitCfg: EcucParamConfContainerDef

CanIfInitHohCfg: EcucParamConfContainerDef

**Description** This container contains parameters related to each HTH.

<span id="page-211-1"></span>more HTHs.

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-211-0"></span>**10.1.16 CanIfHthCfg**

**SWS Item [ECUC\_CanIf\_00258]**

**SWS Item [ECUC\_CanIf\_00625] Parameter Name** CanIfHthCanCtrlIdRef

**Type** Reference to [CanIfCtrlCfg](#page-204-2)

**Parent Container** [CanIfHthCfg](#page-211-3)

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00627] Parameter Name** CanIfHthIdSymRef **Parent Container** [CanIfHthCfg](#page-211-3)

**Multiplicity** 1

**Post-Build Variant Value** true

**Container Name** CanIfHthCfg **Parent Container** [CanIfInitHohCfg](#page-210-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

+subContainer

CanHardwareObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

CanXLHardwareObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

4 **Description** The parameter refers to a particular HTH object in the CanDrv configuration (see Can HardwareObject or CanXLHardwareObject).

• CanHandleType (only for CAN 2.0 and CAN FD)

**Type** Choice symbolic name reference to [ CanHardwareObject, CanXLHardwareObject ]

CanIfHthIdSymRef: EcucChoiceReferenceDef requiresSymbolicNameValue = true

**Figure 10.17: AR\_EcucDef\_CanIfHthCfg**

**Description** This container contains configuration parameters for each hardware receive object

5

213 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Link time** X VARIANT-LINK-TIME

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

CanIfHthCanCtrlIdRef: EcucReferenceDef

• CanObjectId

+reference

+reference

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-212-0"></span>**10.1.17 CanIfHrhCfg**

**SWS Item [ECUC\_CanIf\_00259]**

<span id="page-212-1"></span>(HRH).

**Container Name** CanIfHrhCfg **Parent Container** [CanIfInitHohCfg](#page-210-1)

**Post-Build Variant Multiplicity** true

**Value Configuration Class**

**No Included Containers**

CanIf receives the following information of the CanDrv module by this reference:

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-213-0"></span>4

**Description** Selects the hardware receive objects by using the HRH range/list from CAN Driver

**Post-build time** –

**Description** Reference to controller Id to which the HRH belongs to. A controller can contain one or

**Description** The parameter refers to a particular HRH object in the CanDrv configuration (see Can HardwareObject or CanXLHardwareObject).

• CanHandleType (only CAN 2.0 and CAN FD)

**Type** Choice symbolic name reference to [ CanHardwareObject, CanXLHardwareObject ]

214 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

receive processing.

<span id="page-213-1"></span>more HRHs.

• CanObjectId

**Configuration Parameters**

**SWS Item [ECUC\_CanIf\_00632] Parameter Name** CanIfHrhSoftwareFilter

**Type** EcucBooleanParamDef

**Parent Container** [CanIfHrhCfg](#page-212-1)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanIfHrhCfg](#page-212-1)

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_CanIf\_00634] Parameter Name** CanIfHrhIdSymRef **Parent Container** [CanIfHrhCfg](#page-212-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00631] Parameter Name** CanIfHrhCanCtrlIdRef

**Type** Reference to [CanIfCtrlCfg](#page-204-2)

**Value Configuration Class**

**Post-build time** X VARIANT-POST-BUILD

True: Software filtering is enabled False: Software filtering is enabled

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-213-2"></span>**Post-build time** X VARIANT-POST-BUILD

CanIf receives the following information of the CanDrv module by this reference:

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

configuration to define, for which HRH a software filtering has to be performed at during

VARIANT-POST-BUILD

CanHardwareObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanXLHardwareObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfCtrlCfg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Included Containers**

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-214-0"></span>**10.1.18 CanIfHrhRangeCfg**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_CanIf\_00628] Container Name** CanIfHrhRangeCfg **Parent Container** [CanIfHrhCfg](#page-212-1)

+subContainer

CanIfInitHohCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Container Name Multiplicity Scope / Dependency**

[CanIfHrhRangeCfg](#page-214-1) 0..\* Defines the parameters required for configurating multiple

CanIfHrhIdSymRef: EcucChoiceReferenceDef requiresSymbolicNameValue = true

CanIfHrhSoftwareFilter: EcucBooleanParamDef defaultValue = True

CanIfHrhRangeCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.18: AR\_EcucDef\_CanIfHrhCfg**

**Description** Defines the parameters required for configurating multiple CANID ranges for a given

215 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

+subContainer

<span id="page-214-1"></span>same HRH.

+parameter

+reference

+reference

CanIfHrhCanCtrlIdRef: EcucReferenceDef

CANID ranges for a given same HRH.

+destination

+destination

+destination

**SWS Item [ECUC\_CanIf\_00825] Parameter Name** CanIfHrhRangeBaseId **Parent Container** [CanIfHrhRangeCfg](#page-214-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_CanIf\_00629]**

**Parent Container** [CanIfHrhRangeCfg](#page-214-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Parameter Name** CanIfHrhRangeRxPduLowerCanId

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00826] Parameter Name** CanIfHrhRangeMask **Parent Container** [CanIfHrhRangeCfg](#page-214-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** CAN Identifier used as base value in combination with CanIfHrhRangeMask for a

parameter is limited by CanIfHrhRangeRxPduRangeCanIdType.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-215-2"></span>in which all CAN Ids shall pass the software filtering. The size of this parameter is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Used as mask value in combination with CanIfHrhRangeBaseId for a masked ID range

limited by CanIfHrhRangeRxPduRangeCanIdType.

**Description** Lower CAN Identifier of a receive CAN L-PDU for identifier range definition, in which all CAN Ids shall pass the software filtering.

<span id="page-215-0"></span>5

216 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-215-1"></span>masked ID range in which all CAN Ids shall pass the software filtering. The size of this

4

**Description** Specifies whether a configured Range of CAN Ids shall only consider standard CAN

**Range** EXTENDED All the CANIDs are of type extended only (29 bit).

**Description** Upper CAN Identifier of a receive CAN L-PDU for identifier range definition, in which all CAN Ids shall pass the software filtering.

217 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-216-1"></span>Ids or extended CAN Ids.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

STANDARD All the CANIDs are of type standard only (11bit).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-216-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanIf\_00630]**

**Parent Container** [CanIfHrhRangeCfg](#page-214-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Parameter Name** CanIfHrhRangeRxPduUpperCanId

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00644]**

**Parent Container** [CanIfHrhRangeCfg](#page-214-1)

**Type** EcucEnumerationParamDef

**Parameter Name** CanIfHrhRangeRxPduRangeCanIdType

**Multiplicity Configuration Class**

**Value Configuration Class**

STANDARD: EcucEnumerationLiteralDef

EXTENDED: EcucEnumerationLiteralDef

+literal

+literal

CanIfHrhRangeRxPduLowerCanId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 536870911

CanIfHrhRangeRxPduRangeCanIdType: EcucEnumerationParamDef

> CanIfHrhRangeBaseId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 536870911

+parameter

+parameter

+parameter

+parameter

+parameter

CanIfHrhRangeMask: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 536870911

**Figure 10.19: AR\_EcucDef\_CanIfHrhRangeCfg**

**Description** This container contains the Txbuffer configuration. Multiple buffers with different sizes

<span id="page-217-2"></span>5

218 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-217-1"></span>could be configured. If CanIfBufferSize (ECUC\_CanIf\_00834) equals 0, the CanIf Tx

L-PDU only refers via this CanIfBufferCfg the corresponding CanIfHthCfg.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

CanIfHrhRangeRxPduUpperCanId: EcucIntegerParamDef

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

CanIfHrhRangeCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-217-0"></span>**10.1.19 CanIfBufferCfg**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_CanIf\_00832] Container Name** CanIfBufferCfg **Parent Container** [CanIfInitCfg](#page-171-1)

**SWS Item [ECUC\_CanIf\_00834] Parameter Name** CanIfBufferSize **Parent Container** [CanIfBufferCfg](#page-217-1)

CanIfHrhCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CanIfHthCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

4 **Description** This parameter defines the number of CanIf Tx L-PDUs which can be buffered in one

equals FULL, this parameter equals 0 for this TxBuffer.

<span id="page-218-0"></span>dependency: CanIfPublicTxBuffering, CanHandleType

this parameter to the HTHs if TxBuffering is enabled, or not. Each HTH shall not be assigned to more than one buffer.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to HTH, that defines the hardware object or the pool of hardware objects

CanIfBufferSize: EcucIntegerParamDef

**Figure 10.20: AR\_EcucDef\_CanIfBufferCfg**

219 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

CanIfBufferHthRef: EcucReferenceDef

min = 0 max = 255 defaultValue = 0

+parameter

+reference

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

CanIfBufferCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_CanIf\_00833] Parameter Name** CanIfBufferHthRef **Parent Container** [CanIfBufferCfg](#page-217-1)

**Type** Reference to [CanIfHthCfg](#page-211-3)

**Type** EcucIntegerParamDef

Txbuffer. If this value equals 0, the CanIf does not perform Txbuffering for the CanIf Tx L-PDUs which are assigned to this Txbuffer. If CanIfPublicTxBuffering equals False, this parameter equals 0 for all TxBuffer. If the CanHandleType of the referred HTH

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

configured for transmission. All the CanIf Tx L-PDUs refer via the CanIfBufferCfg and

<span id="page-219-0"></span>**10.1.20 CanIfSecurityEventRefs**

**Parent Container** [CanIfPublicCfg](#page-161-2)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_CanIf\_00852]**

**Parent Container** [CanIfSecurityEventRefs](#page-219-1)

**Parameter Name** SEV\_CAN\_ERRORSTATE\_PASSIVE

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_CanIf\_00849] Container Name** CanIfSecurityEventRefs

**SWS Item [ECUC\_CanIf\_00853]**

**Parent Container** [CanIfSecurityEventRefs](#page-219-1)

**Parameter Name** SEV\_CAN\_ERRORSTATE\_BUSOFF

**Type** Symbolic name reference to IdsMEvent

**Description** The CAN controller transitioned to state busoff.

**Tags:** atp.Status=draft

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A reception related error was detected. Depending on the context data this could

**Link time** –

**Post-build time** –

5

220 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

indicate suspicious CAN activity.

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

security events. **Tags:** atp.Status=draft

<span id="page-219-1"></span>that the CanIf module shall report to the IdsM in case the coresponding security related event occurs (and if CanIfEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

4

**Link time** – **Post-build time** –

**Description** A reception related error was detected. Depending on the context data this could

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A transmission related error was detected. Depending on the context data this could

indicate suspicious CAN activity.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

221 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

indicate suspicious CAN activity.

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_CanIf\_00850]**

**Parent Container** [CanIfSecurityEventRefs](#page-219-1)

**Parameter Name** SEV\_CAN\_TX\_ERROR\_DETECTED

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanIf\_00851]**

**Parent Container** [CanIfSecurityEventRefs](#page-219-1)

**Parameter Name** SEV\_CAN\_RX\_ERROR\_DETECTED

**Type** Symbolic name reference to IdsMEvent

CanIfPublicCfg: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

CanIfSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

*[Can\\_02003\)](#page-26-4)*

*[Can\\_02003\)](#page-26-4)*

AUTOSAR CP R23-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

+destination

+destination

+destination

SEV\_CAN\_TX\_ERROR\_DETECTED: EcucReferenceDef

CanIfEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

> SEV\_CAN\_RX\_ERROR\_DETECTED: EcucReferenceDef

SEV\_CAN\_ERRORSTATE\_PASSIVE: EcucReferenceDef

SEV\_CAN\_ERRORSTATE\_BUSOFF: EcucReferenceDef

**Figure 10.21: AR\_EcucDef\_CanIfSecurityEventRefs**

<span id="page-221-1"></span>**[SWS\_CANIF\_CONSTR\_00001]** dFor each [CanIfRxPduCfg](#page-184-1) that contains [CanI](#page-191-3)[fRxPduXLParams](#page-191-3), the CAN XL parameter Priority ID shall either be configured as MetaData item of type PRIORITYID\_16 for the global PDU referenced via [CanIfRxPduRef](#page-189-0), or as [CanIfRxPduXLParams](#page-191-3).[CanIfXLPriorityId](#page-191-2).c*[\(SRS\\_-](#page-26-4)*

<span id="page-221-2"></span>**[SWS\_CANIF\_CONSTR\_00002]** dFor each [CanIfTxPduCfg](#page-174-1) that contains [CanI](#page-182-1)[fTxPduXLParams](#page-182-1), the CAN XL parameter Priority ID shall either be configured as MetaData item of type PRIORITYID\_16 for the global PDU referenced via [CanIfTxPduRef](#page-180-1), or as [CanIfTxPduXLParams](#page-182-1).[CanIfXLPriorityId](#page-182-2).c*[\(SRS\\_-](#page-26-4)*

<span id="page-221-3"></span>**[SWS\_CANIF\_CONSTR\_00003]** dFor each [CanIfRxPduCfg](#page-184-1) that contains [CanI](#page-191-3)[fRxPduXLParams](#page-191-3), the CAN XL parameter SDU Type shall either be configured as MetaData item of type SDUTYPE\_8 for the global PDU referenced via [CanIfRxP-](#page-189-0)

<span id="page-221-4"></span>**[SWS\_CANIF\_CONSTR\_00004]** dFor each [CanIfTxPduCfg](#page-174-1) that contains [CanI](#page-182-1)[fTxPduXLParams](#page-182-1), the CAN XL parameter SDU Type shall either be configured as

222 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[duRef](#page-189-0), or as [CanIfRxPduXLParams](#page-191-3).[CanIfXLSduType](#page-192-0).c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

<span id="page-221-0"></span>**10.2 Configuration constraints**

+reference

+reference

+reference

+parameter

(from IdsM)

MetaData item of type SDUTYPE\_8 for the global PDU referenced via [CanIfTxP-](#page-180-1)

<span id="page-222-0"></span>**[SWS\_CANIF\_CONSTR\_00005]** dFor each [CanIfRxPduCfg](#page-184-1) that contains [CanI](#page-191-3)[fRxPduXLParams](#page-191-3), the CAN XL parameter Virtual CAN Network ID shall either be configured as MetaData item of type VLAN\_16 for the global PDU referenced via [CanIfRxPduRef](#page-189-0), or as [CanIfRxPduXLParams](#page-191-3).[CanIfXLVcid](#page-192-1).c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

<span id="page-222-1"></span>**[SWS\_CANIF\_CONSTR\_00006]** dFor each [CanIfTxPduCfg](#page-174-1) that contains [CanI](#page-182-1)[fTxPduXLParams](#page-182-1), the CAN XL parameter Virtual CAN Network ID shall either be configured as MetaData item of type VLAN\_16 for the global PDU referenced via [CanIfTxPduRef](#page-180-1), or as [CanIfTxPduXLParams](#page-182-1).[CanIfXLVcid](#page-183-1).c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

<span id="page-222-2"></span>**[SWS\_CANIF\_CONSTR\_00007]** dFor each [CanIfRxPduCfg](#page-184-1) that contains [CanI](#page-191-3)[fRxPduXLParams](#page-191-3) where the [CanIfRxPduXLParams](#page-191-3).[CanIfXLSduType](#page-192-0) is configured but not set to 03h, the CAN XL parameter Acceptance Field shall either be configured as MetaData item of type ACCEPTANCEFIELD\_32 for the global PDU referenced via [CanIfRxPduRef](#page-189-0), or as [CanIfRxPduXLParams](#page-191-3).[CanIfXLAcceptance-](#page-191-1)

<span id="page-222-3"></span>**[SWS\_CANIF\_CONSTR\_00008]** dFor each [CanIfTxPduCfg](#page-174-1) that contains [CanI](#page-182-1)[fTxPduXLParams](#page-182-1) where the [CanIfTxPduXLParams](#page-182-1).[CanIfXLSduType](#page-183-0) is configured but not set to 03h, the CAN XL parameter Acceptance Field shall either be configured as MetaData item of type ACCEPTANCEFIELD\_32 for the global PDU referenced via [CanIfTxPduRef](#page-180-1), or as [CanIfTxPduXLParams](#page-182-1).[CanIfXLAcceptance-](#page-182-3)

<span id="page-222-4"></span>**[SWS\_CANIF\_CONSTR\_00009]** dFor each [CanIfRxPduCfg](#page-184-1) that contains [CanI](#page-191-3)[fRxPduXLParams](#page-191-3) where the [CanIfRxPduXLParams](#page-191-3).[CanIfXLSduType](#page-192-0) is configured as 03h, the CAN XL parameter Acceptance Field shall neither be configured as MetaData item of type ACCEPTANCEFIELD\_32 for the global PDU referenced via [CanIfRxPduRef](#page-189-0), nor as [CanIfRxPduXLParams](#page-191-3).[CanIfXLAcceptanceField](#page-191-1).c

<span id="page-222-5"></span>**[SWS\_CANIF\_CONSTR\_00010]** dFor each [CanIfTxPduCfg](#page-174-1) that contains [CanI](#page-182-1)[fTxPduXLParams](#page-182-1) where the [CanIfTxPduXLParams](#page-182-1).[CanIfXLSduType](#page-183-0) is configured as 03h, the CAN XL parameter Acceptance Field shall neither be configured as MetaData item of type ACCEPTANCEFIELD\_32 for the global PDU referenced via [CanIfTxPduRef](#page-180-1), nor as [CanIfTxPduXLParams](#page-182-1).[CanIfXLAcceptanceField](#page-182-3).c

<span id="page-222-6"></span>**[SWS\_CANIF\_CONSTR\_00011]** dFor each [CanIfRxPduCfg](#page-184-1) that contains [CanI](#page-191-3)[fRxPduXLParams](#page-191-3) where the [CanIfRxPduXLParams](#page-191-3).[CanIfXLSduType](#page-192-0) is configured but not set to 03h, the parameters [CanIfRxPduCanId](#page-184-2), [CanIfRxPduCanId-](#page-185-1)[Type](#page-185-1), and [CanIfRxPduCanIdMask](#page-185-0) shall not be configured, and no MetaData item of type CAN\_ID\_32 shall be configured for the global PDU referenced via [CanIfRxP-](#page-189-0)

223 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[Field](#page-191-1).c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

[Field](#page-182-3).c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

*[\(SRS\\_Can\\_02003\)](#page-26-4)*

*[\(SRS\\_Can\\_02003\)](#page-26-4)*

[duRef](#page-189-0).c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

[duRef](#page-180-1), or as [CanIfTxPduXLParams](#page-182-1).[CanIfXLSduType](#page-183-0).c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

<span id="page-223-0"></span>**[SWS\_CANIF\_CONSTR\_00012]** dFor each [CanIfTxPduCfg](#page-174-1) that contains [CanI](#page-182-1)[fTxPduXLParams](#page-182-1) where the [CanIfTxPduXLParams](#page-182-1).[CanIfXLSduType](#page-183-0) is configured but not set to 03h, the parameters [CanIfTxPduCanId](#page-175-0), [CanIfTxPduCanId-](#page-176-1)[Type](#page-176-1), and [CanIfTxPduCanIdMask](#page-175-1) shall not be configured, and no MetaData item of type CAN\_ID\_32 shall be configured for the global PDU referenced via [CanIfTxP-](#page-180-1)

<span id="page-223-1"></span>**[SWS\_CANIF\_CONSTR\_00013]** dFor each [CanIfRxPduCfg](#page-184-1) that contains [CanI](#page-191-3)[fRxPduXLParams](#page-191-3) where the parameters [CanIfRxPduCanId](#page-184-2) and/or [CanIfRxPdu-](#page-185-0)[CanIdMask](#page-185-0) are configured or a MetaData item of type CAN\_ID\_32 is configured for the global PDU referenced via [CanIfRxPduRef](#page-189-0), the [CanIfTxPduXLParams](#page-182-1).[CanI-](#page-183-0)

<span id="page-223-2"></span>**[SWS\_CANIF\_CONSTR\_00014]** dFor each [CanIfTxPduCfg](#page-174-1) that contains [CanI](#page-182-1)[fTxPduXLParams](#page-182-1) where the parameters [CanIfTxPduCanId](#page-175-0) and/or [CanIfTxPdu-](#page-175-1)[CanIdMask](#page-175-1) are configured or a MetaData item of type CAN\_ID\_32 is configured for the global PDU referenced via [CanIfTxPduRef](#page-180-1), the [CanIfTxPduXLParams](#page-182-1).[CanI-](#page-183-0)

224 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[fXLSduType](#page-183-0) shall be configured as 03h.c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

[fXLSduType](#page-183-0) shall be configured as 03h.c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

[duRef](#page-180-1).c*[\(SRS\\_Can\\_02003\)](#page-26-4)*

<span id="page-224-0"></span>**A Not applicable requirements**

*BSW\_00334, SRS\_Can\_01139, SRS\_Can\_01014)*

<span id="page-224-1"></span>**[SWS\_CANIF\_NA\_00999]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_- BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_- BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00417, SRS\_BSW\_00164, SRS\_- BSW\_00007, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_00328, SRS\_- BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_- BSW\_00330, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00341, SRS\_-*

225 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-225-0"></span>**B Change History**

**lease R23-11**

**Number Heading**

[\[SWS\\_CANIF\\_00958\]](#page-131-2) [\[SWS\\_CANIF\\_00959\]](#page-131-3) [\[SWS\\_CANIF\\_00960\]](#page-131-4) [\[SWS\\_CANIF\\_00961\]](#page-131-5) [\[SWS\\_CANIF\\_00962\]](#page-131-6) [\[SWS\\_CANIF\\_00963\]](#page-112-3) [\[SWS\\_CANIF\\_00964\]](#page-113-3) [\[SWS\\_CANIF\\_00965\]](#page-113-4) [\[SWS\\_CANIF\\_00966\]](#page-113-5)

<span id="page-225-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-225-3"></span>**B.1.2 Changed Specification Items in R23-11**

**Number Heading**

[\[SWS\\_CANIF\\_00747\]](#page-68-1) [\[SWS\\_CANIF\\_00748\]](#page-68-2) [\[SWS\\_CANIF\\_00750\]](#page-68-3)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-225-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

[\[SWS\\_CANIF\\_91016\]](#page-112-4) Definition of callback function CanIf\_ConfirmCtrlPnAvailability

[\[SWS\\_CANIF\\_00011\]](#page-123-2) Definition of configurable interface <User\_TxConfirmation> [\[SWS\\_CANIF\\_00012\]](#page-125-1) Definition of configurable interface <User\_RxIndication> [\[SWS\\_CANIF\\_00014\]](#page-128-1) Definition of configurable interface <User\_ControllerBusOff> [\[SWS\\_CANIF\\_00532\]](#page-126-1) Definition of configurable interface <User\_ValidateWakeupEvent> [\[SWS\\_CANIF\\_00687\]](#page-134-2) Definition of configurable interface <User\_ControllerModeIndication>

[\[SWS\\_CANIF\\_00693\]](#page-135-4) Definition of configurable interface <User\_TrcvModeIndication>

5

226 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[\[SWS\\_CANIF\\_91017\]](#page-130-2) Definition of configurable interface <User\_ConfirmCtrlPnAvailability>

**Table B.1: Added Specification Items in R23-11**

specification items do not appear as hyperlinks in the document.

4

[\[SWS\\_CANIF\\_00788\]](#page-131-7) Definition of configurable interface <User\_ClearTrcvWufFlagIndication>

[\[SWS\\_CANIF\\_00814\]](#page-132-5) Definition of configurable interface <User\_CheckTrcvWakeFlagIndication>

**Table B.2: Changed Specification Items in R23-11**

227 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

[\[SWS\\_CANIF\\_00821\]](#page-129-3) Definition of configurable interface <User\_ConfirmPnAvailability>

**Number Heading**

[\[SWS\\_CANIF\\_00754\]](#page-112-5) [\[SWS\\_CANIF\\_00771\]](#page-98-4)

[\[SWS\\_CANIF\\_00794\]](#page-132-2) [\[SWS\\_CANIF\\_00795\]](#page-132-3) [\[SWS\\_CANIF\\_00796\]](#page-132-4) [\[SWS\\_CANIF\\_00800\]](#page-133-0) [\[SWS\\_CANIF\\_00801\]](#page-133-1) [\[SWS\\_CANIF\\_00802\]](#page-133-2) [\[SWS\\_CANIF\\_00808\]](#page-114-3) [\[SWS\\_CANIF\\_00812\]](#page-115-2) [\[SWS\\_CANIF\\_00813\]](#page-99-2)

[\[SWS\\_CANIF\\_00823\]](#page-130-3) [\[SWS\\_CANIF\\_00824\]](#page-130-4) [\[SWS\\_CANIF\\_00825\]](#page-130-5) [\[SWS\\_CANIF\\_00915\]](#page-72-0) [\[SWS\\_CANIF\\_00916\]](#page-72-1) [\[SWS\\_CANIF\\_00917\]](#page-72-2) [\[SWS\\_CANIF\\_00918\]](#page-73-2) [\[SWS\\_CANIF\\_NA\\_-](#page-224-1)

<span id="page-226-0"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-226-1"></span>**B.1.4 Added Constraints in R23-11**

<span id="page-226-2"></span>**B.1.5 Changed Constraints in R23-11**

[00999\]](#page-224-1)

none

none

none

<span id="page-227-0"></span>**B.1.6 Deleted Constraints in R23-11**

228 of 228 Document ID 12: AUTOSAR\_CP\_SWS\_CANInterface

none