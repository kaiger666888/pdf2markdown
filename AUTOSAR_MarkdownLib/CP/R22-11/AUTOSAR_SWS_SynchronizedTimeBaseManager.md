• Support for "Secured Time Synchronization" added

to query the Time Tuple • Restorage of Global Time from persistent memory enhanced

added

delay added

corrections

• API StbM\_GetCurrentTime modified

• Support for CAN HW timestamping

• API for cloning of timebases added • Rate correction of the sync reception

• Several minor clarifications and

**Document Title** Specification of Synchronized

**Document Change History**

1 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 421

Time-Base Manager

• New interface

parameters

Error from

corrected

RS\_TimeSync

• Time Validation (draft)

Final to published

Synchronization

• Clarification on StbM "Time Notifications" Feature

• Changed Document Status from

• Modifications to enhance the precision of Global Time

• Additional minor corrections /

details please refer to the ChangeDocumentation

to apply rate correction

and Time Leap behavior • Additional minor corrections /

details please refer to the ChangeDocumentation

clarifications / editorial changes; For

• Corrections and clarification on how

• Clarifications on Time Base Status

clarifications / editorial changes; For

• Update for Time Validation feature support for time gateways - ring buffer added to pDelay data

Set/GetBusProtocolParam added to

access bus specific protocol

• Attribute "Variation" of the R-Port MeasurementNotification and DET

StbM\_BusGetCurrentTime and StbM\_BusSetGlobalTime APIs

• Timesync definitions moved to

• Multicore Distribution support (draft) • Clarification regarding behavior when Time Stamp or User Data is invalid

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

• Time precision measurement

• Various enhancements and

• Time/status notification mechanism

• Config parameter argument added to

• StbM\_TimeStampRawType changed

• StbM\_BusSetGlobalTime allow

• "const" added to input arguments

Synchronization" incorporated to replace (and by that improve) original

functionality and to support new functionality, e.g. support of CAN

• Support for gateways to enable time domains spanning several busses • Due to deficiencies R4.0/1 content has been removed (e.g. customer API + polling of time-base providers). Exception: API to synchronize OS

• Clarification on Autonomous Time

• Debugging support marked as

NULL as userDataPtr

passed by pointer

• Concept "Global Time

• Rate Correction added

support added

added

corrections

StbM\_Init

to uint32

obsolete

and Ethernet

schedule tables

Maintenance

3 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

added

chapters

obsolete

removed

provision

Administration • Initial Release

4 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

• Editorial changes

documentation

General Rollout

SWS\_BSWGeneral

• Binding character of the

00035 removed

• Parameter StbMMainFunctionPeriod

• Requirements StbM\_0030 and

• Restructuring of and clarification w.r.t. Service Interface related

• Removed chapter(s) on change

• Added chapter service interfaces • Added Subchapter 3.x due to SWS

• Reworked according to the new

• Added functionality for absolute time

• SRS\_General: SRS\_BSW\_00004

Standardized AUTOSAR Interfaces mentioned in the SWS Documents. • Missing Port Driver DET Error Codes

• Added "Known Limitations" • Contradictions in error handling

• Parameters StbMFlexRayClusterRef / StbMTtcanClusterRef set to

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

AUTOSAR Release Management

Administration

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-10-0) 11

[2 Acronyms and Abbreviations](#page-14-0) 15

[3 Related documentation](#page-16-0) 17

[4 Constraints and assumptions](#page-17-0) 18

[5 Dependencies to other modules](#page-19-0) 20

[6 Requirements Tracing](#page-20-0) 21

[7 Functional specification](#page-31-0) 32

6 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[7.1 Startup behavior](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.1.1 Preconditions](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.1.2 Initialization](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.2 Shutdown behavior](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.3 Normal operation](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.3.1 Introduction](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.3.1.1 Virtual Local Time](#page-34-0) . . . . . . . . . . . . . . . . . . . 35 [7.3.1.2 Types of Time Bases](#page-36-0) . . . . . . . . . . . . . . . . . . 37 [7.3.1.3 Roles of the StbM](#page-36-1) . . . . . . . . . . . . . . . . . . . 37 [7.3.1.4 Interpolating the Global Time](#page-38-0) . . . . . . . . . . . . . 39 [7.3.2 Synchronized Time Bases](#page-41-0) . . . . . . . . . . . . . . . . . . . 42 [7.3.2.1 Global Time Master](#page-42-0) . . . . . . . . . . . . . . . . . . 43 [7.3.2.2 Time Slave](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . 43 [7.3.3 Offset Time Bases](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.3.3.1 Global Time Master](#page-44-0) . . . . . . . . . . . . . . . . . . 45 [7.3.3.2 Time Slave](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . 45

[5.1 Code file structure](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2 Header file structure](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[1.1 Use Cases](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.2 Functional Overview](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[2.1 Definitions](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.1.1 Time Base Customer](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-16-1) . . . . . . . . . . . . 17 [3.2 Related specification](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[4.1 Limitations](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.1.1 OS ScheduleTable](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.1.2 Synchronized Time Base Identifier](#page-17-3) . . . . . . . . . . . . . . . 18 [4.1.3 Mode switches](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.1.4 Configuration](#page-17-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.1.5 Out of scope](#page-17-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2 Applicability to car domains](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.3 Conflicts](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

**Contents**

[7.3.4 Pure Local Time Bases](#page-45-0) . . . . . . . . . . . . . . . . . . . . . 46 [7.3.5 Synchronization State](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . 47 [7.3.5.1 Global Time Master](#page-47-0) . . . . . . . . . . . . . . . . . . 48 [7.3.5.2 Time Slaves](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . 48 [7.3.6 Immediate Time Synchronization](#page-50-0) . . . . . . . . . . . . . . . . 51 [7.3.7 User Data](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.3.8 Time Correction](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.3.8.1 Rate Correction Measurement \(for Time Slaves\)](#page-51-1) . . 52

[7.3.8.2 Time Interpolation, Rate and Offset Correction \(for](#page-56-0)

[7.3.8.3 Time Interpolation and Rate Correction for Global](#page-59-0)

[7.3.9 Time Base Cloning](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . 63 [7.3.10 Notification of Customers](#page-64-0) . . . . . . . . . . . . . . . . . . . . 65 [7.3.10.1 Time Notifications](#page-64-1) . . . . . . . . . . . . . . . . . . . 65 [7.3.10.2 Status Notifications](#page-67-0) . . . . . . . . . . . . . . . . . . . 68 [7.3.11 Triggering Customers](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . 70 [7.3.12 Time Recording](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.3.12.1 General](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.3.12.2 Global Time Precision Measurement Support](#page-71-2) . . . . 72 [7.3.12.3 Time Validation Support](#page-76-0) . . . . . . . . . . . . . . . . 77 [7.3.13 Freshness Value](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . 86 [7.3.13.1 General](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . . 86 [7.3.14 Interaction with User Defined Timesync Module \(CDD\)](#page-86-0) . . . 87 [7.4 Multicore Distribution](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [7.5 Error Handling](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [7.6 Error Classification](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [7.6.1 Development Errors](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . 88 [7.6.2 Runtime Errors](#page-87-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [7.6.3 Transient Faults](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . 89 [7.6.4 Production Errors](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . 89 [7.6.5 Extended Production Errors](#page-88-2) . . . . . . . . . . . . . . . . . . . 89 [7.7 Version Check](#page-88-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89

[8 API specification](#page-89-0) 90

7 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[8.1 Imported types](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [8.2 Type definitions](#page-89-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [8.2.1 Extension to Std\\_ReturnType](#page-89-3) . . . . . . . . . . . . . . . . . . 90 [8.2.2 StbM\\_ConfigType](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . 91 [8.2.3 StbM\\_VirtualLocalTimeType](#page-90-1) . . . . . . . . . . . . . . . . . . 91 [8.2.4 StbM\\_MeasurementType](#page-90-2) . . . . . . . . . . . . . . . . . . . . 91 [8.3 Function definitions](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [8.3.1 StbM\\_GetVersionInfo](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . 92 [8.3.2 StbM\\_Init](#page-91-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [8.3.3 StbM\\_GetCurrentTime](#page-92-0) . . . . . . . . . . . . . . . . . . . . . 93 [8.3.4 StbM\\_GetCurrentTimeExtended](#page-93-0) . . . . . . . . . . . . . . . . 94

[Time Slaves\)](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . 57

[Time Masters](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . 60

[8.3.5 StbM\\_GetCurrentVirtualLocalTime](#page-93-1) . . . . . . . . . . . . . . . 94 [8.3.6 StbM\\_SetGlobalTime](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . 95 [8.3.7 StbM\\_UpdateGlobalTime](#page-95-0) . . . . . . . . . . . . . . . . . . . . 96 [8.3.8 StbM\\_SetUserData](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . 97 [8.3.9 StbM\\_SetOffset](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.3.10 StbM\\_GetOffset](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . 99 [8.3.11 StbM\\_BusGetCurrentTime](#page-99-0) . . . . . . . . . . . . . . . . . . . 100 [8.3.12 StbM\\_BusSetGlobalTime](#page-99-1) . . . . . . . . . . . . . . . . . . . . 100 [8.3.13 StbM\\_GetRateDeviation](#page-101-0) . . . . . . . . . . . . . . . . . . . . 102 [8.3.14 StbM\\_SetRateCorrection](#page-101-1) . . . . . . . . . . . . . . . . . . . . 102 [8.3.15 StbM\\_GetTimeLeap](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . 103 [8.3.16 StbM\\_GetTimeBaseStatus](#page-103-0) . . . . . . . . . . . . . . . . . . . 104 [8.3.17 StbM\\_CloneTimeBase](#page-104-0) . . . . . . . . . . . . . . . . . . . . . 105 [8.3.18 StbM\\_StartTimer](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . 106 [8.3.19 StbM\\_GetSyncTimeRecordHead](#page-106-0) . . . . . . . . . . . . . . . . 107 [8.3.20 StbM\\_GetOffsetTimeRecordHead](#page-107-0) . . . . . . . . . . . . . . . 108 [8.3.21 StbM\\_TriggerTimeTransmission](#page-108-0) . . . . . . . . . . . . . . . . 109 [8.3.22 StbM\\_GetTimeBaseUpdateCounter](#page-108-1) . . . . . . . . . . . . . . 109 [8.3.23 StbM\\_GetMasterConfig](#page-109-0) . . . . . . . . . . . . . . . . . . . . . 110 [8.3.24 StbM\\_CanSetSlaveTimingData](#page-110-0) . . . . . . . . . . . . . . . . . 111 [8.3.25 StbM\\_ FrSetSlaveTimingData](#page-110-1) . . . . . . . . . . . . . . . . . 111 [8.3.26 StbM\\_EthSetSlaveTimingData](#page-111-0) . . . . . . . . . . . . . . . . . 112 [8.3.27 StbM\\_CanSetMasterTimingData](#page-112-0) . . . . . . . . . . . . . . . . 113 [8.3.28 StbM\\_FrSetMasterTimingData](#page-112-1) . . . . . . . . . . . . . . . . . 113 [8.3.29 StbM\\_EthSetMasterTimingData](#page-113-0) . . . . . . . . . . . . . . . . 114 [8.3.30 StbM\\_EthSetPdelayInitiatorData](#page-114-0) . . . . . . . . . . . . . . . . 115 [8.3.31 StbM\\_EthSetPdelayResponderData](#page-115-0) . . . . . . . . . . . . . . 116 [8.3.32 StbM\\_GetBusProtocolParam](#page-116-0) . . . . . . . . . . . . . . . . . . 117 [8.3.33 StbM\\_SetBusProtocolParam](#page-116-1) . . . . . . . . . . . . . . . . . . 117 [8.3.34 StbM\\_GetTxFreshness](#page-117-0) . . . . . . . . . . . . . . . . . . . . . 118 [8.3.35 StbM\\_GetTxFreshnessTruncData](#page-118-0) . . . . . . . . . . . . . . . 119 [8.3.36 StbM\\_SPduTxConfirmation](#page-119-0) . . . . . . . . . . . . . . . . . . . 120 [8.3.37 StbM\\_GetRxFreshness](#page-120-0) . . . . . . . . . . . . . . . . . . . . . 121 [8.4 Callback notifications](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.5 Scheduled functions](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.5.1 StbM\\_MainFunction](#page-121-2) . . . . . . . . . . . . . . . . . . . . . . . 122 [8.6 Expected interfaces](#page-121-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.6.1 Mandatory interfaces](#page-121-4) . . . . . . . . . . . . . . . . . . . . . . 122 [8.6.2 Optional interfaces](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . 123 [8.6.3 Configurable interfaces](#page-123-0) . . . . . . . . . . . . . . . . . . . . . 124 [8.6.3.1 SyncTimeRecordBlockCallback](#page-123-1) . . . . . . . . . . . . 124 [8.6.3.2 OffsetTimeRecordBlockCallback](#page-123-2) . . . . . . . . . . . 124 [8.6.3.3 StatusNotificationCallback](#page-124-0) . . . . . . . . . . . . . . . 125 [8.6.3.4 <Customer>\\_TimeNotificationCallback](#page-125-0) . . . . . . . . 126 [8.6.3.5 SPduTxConfirmationFct](#page-125-1) . . . . . . . . . . . . . . . . 126 [8.6.3.6 GetTxFreshnessTruncDataFct](#page-126-0) . . . . . . . . . . . . . 127

8 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[8.6.3.7 GetTxFreshnessFct](#page-126-1) . . . . . . . . . . . . . . . . . . 127 [8.6.3.8 GetRxFreshnessFct](#page-127-0) . . . . . . . . . . . . . . . . . . 128

[8.7 Service Interfaces](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [8.7.1 Provided Ports](#page-128-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [8.7.1.1 GlobalTime\\_Master](#page-128-2) . . . . . . . . . . . . . . . . . . 129 [8.7.1.2 GlobalTime\\_Slave](#page-129-0) . . . . . . . . . . . . . . . . . . . 130 [8.7.1.3 GlobalTime\\_StatusEvent](#page-129-1) . . . . . . . . . . . . . . . . 130 [8.7.1.4 StartTimer](#page-129-2) . . . . . . . . . . . . . . . . . . . . . . . . 130 [8.7.2 Required Ports](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [8.7.2.1 GlobalTime\\_TimeEvent](#page-130-1) . . . . . . . . . . . . . . . . 131 [8.7.2.2 GlobalTime\\_Measurement](#page-130-2) . . . . . . . . . . . . . . . 131 [8.7.2.3 TimeBaseProviderNotification\\_Eth](#page-130-3) . . . . . . . . . . 131 [8.7.2.4 TimeBaseProviderNotification\\_Fr](#page-131-0) . . . . . . . . . . . 132 [8.7.2.5 TimeBaseProviderNotification\\_Can](#page-131-1) . . . . . . . . . . 132 [8.7.2.6 FreshnessManagement](#page-131-2) . . . . . . . . . . . . . . . . 132 [8.7.3 Sender-Receiver Interfaces](#page-132-0) . . . . . . . . . . . . . . . . . . . 133 [8.7.3.1 StatusNotification](#page-132-1) . . . . . . . . . . . . . . . . . . . . 133 [8.7.4 Client-Server-Interfaces](#page-132-2) . . . . . . . . . . . . . . . . . . . . . 133 [8.7.4.1 GlobalTime\\_Master](#page-132-3) . . . . . . . . . . . . . . . . . . 133 [8.7.4.2 GlobalTime\\_Slave](#page-135-0) . . . . . . . . . . . . . . . . . . . 136 [8.7.4.3 StartTimer](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . 139 [8.7.4.4 TimeNotification](#page-139-0) . . . . . . . . . . . . . . . . . . . . 140 [8.7.4.5 MeasurementNotification](#page-139-1) . . . . . . . . . . . . . . . 140 [8.7.4.6 TimeBaseProviderNotification\\_Eth](#page-140-0) . . . . . . . . . . 141 [8.7.4.7 TimeBaseProviderNotification\\_Fr](#page-142-0) . . . . . . . . . . . 143 [8.7.4.8 TimeBaseProviderNotification\\_Can](#page-143-0) . . . . . . . . . . 144 [8.7.4.9 FreshnessManagement](#page-144-0) . . . . . . . . . . . . . . . . 145 [8.7.5 Implementation Data Types](#page-146-0) . . . . . . . . . . . . . . . . . . . 147 [8.7.5.1 StbM\\_PortIdType](#page-147-0) . . . . . . . . . . . . . . . . . . . . 148 [8.7.5.2 StbM\\_SynchronizedTimeBaseType](#page-147-1) . . . . . . . . . . 148 [8.7.5.3 StbM\\_TimeBaseStatusType](#page-147-2) . . . . . . . . . . . . . . 148 [8.7.5.4 StbM\\_TimeStampShortType](#page-148-0) . . . . . . . . . . . . . . 149 [8.7.5.5 StbM\\_TimeStampType](#page-149-0) . . . . . . . . . . . . . . . . . 150 [8.7.5.6 StbM\\_TimeStampExtendedType](#page-149-1) . . . . . . . . . . . 150 [8.7.5.7 StbM\\_TimeTupleType](#page-150-0) . . . . . . . . . . . . . . . . . 151 [8.7.5.8 StbM\\_TimeDiffType](#page-150-1) . . . . . . . . . . . . . . . . . . 151 [8.7.5.9 StbM\\_RateDeviationType](#page-151-0) . . . . . . . . . . . . . . . 152 [8.7.5.10 StbM\\_CloneConfigType](#page-151-1) . . . . . . . . . . . . . . . . 152 [8.7.5.11 StbM\\_UserDataType](#page-152-0) . . . . . . . . . . . . . . . . . . 153 [8.7.5.12 StbM\\_CustomerIdType](#page-152-1) . . . . . . . . . . . . . . . . . 153 [8.7.5.13 StbM\\_TimeBaseNotificationType](#page-153-0) . . . . . . . . . . . 154 [8.7.5.14 StbM\\_SyncRecordTableHeadType](#page-154-0) . . . . . . . . . . 155 [8.7.5.15 StbM\\_SyncRecordTableBlockType](#page-154-1) . . . . . . . . . . 155 [8.7.5.16 StbM\\_OffsetRecordTableHeadType](#page-155-0) . . . . . . . . . . 156 [8.7.5.17 StbM\\_OffsetRecordTableBlockType](#page-155-1) . . . . . . . . . . 156 [8.7.5.18 StbM\\_MasterConfigType](#page-156-0) . . . . . . . . . . . . . . . . 157

9 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[8.7.5.19 StbM\\_EthTimeMasterMeasurementType](#page-156-1) . . . . . . . 157 [8.7.5.20 StbM\\_FrTimeMasterMeasurementType](#page-157-0) . . . . . . . 158 [8.7.5.21 StbM\\_CanTimeMasterMeasurementType](#page-158-0) . . . . . . 159 [8.7.5.22 StbM\\_EthTimeSlaveMeasurementType](#page-158-1) . . . . . . . 159 [8.7.5.23 StbM\\_FrTimeSlaveMeasurementType](#page-159-0) . . . . . . . . 160 [8.7.5.24 StbM\\_CanTimeSlaveMeasurementType](#page-160-0) . . . . . . . 161 [8.7.5.25 StbM\\_PdelayInitiatorMeasurementType](#page-161-0) . . . . . . . 162 [8.7.5.26 StbM\\_PdelayResponderMeasurementType](#page-162-0) . . . . . 163 [8.7.5.27 StbM\\_TimeSyncType](#page-163-0) . . . . . . . . . . . . . . . . . . 164 [8.7.5.28 StbM\\_ProtocolParamType](#page-163-1) . . . . . . . . . . . . . . . 164 [8.7.5.29 StbM\\_FreshnessArrayType](#page-164-0) . . . . . . . . . . . . . . 165

[9 Sequence diagrams](#page-165-0) 166

[10 Configuration specification](#page-168-0) 169

[A Not applicable requirements](#page-200-0) 201

10 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[10.1 How to read this chapter](#page-168-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 169 [10.2 Containers and configuration parameters](#page-168-2) . . . . . . . . . . . . . . . . . 169 [10.2.1 StbM](#page-168-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 169 [10.2.2 StbMGeneral](#page-170-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [10.2.3 StbMSynchronizedTimeBase](#page-173-0) . . . . . . . . . . . . . . . . . . 174 [10.2.4 StbMTimeCorrection](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . 182 [10.2.5 StbMLocalTimeClock](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . 186 [10.2.6 StbMTimeRecording](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . 188 [10.2.7 StbMTimeValidation](#page-190-0) . . . . . . . . . . . . . . . . . . . . . . . 191 [10.2.8 StbMNotificationCustomer](#page-191-0) . . . . . . . . . . . . . . . . . . . 192 [10.2.9 StbMTriggeredCustomer](#page-192-0) . . . . . . . . . . . . . . . . . . . . 193 [10.2.10 StbMFreshnessValueInformation](#page-194-0) . . . . . . . . . . . . . . . . 195 [10.2.11 StbMFreshnessValue](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . 199 [10.3 Constraints](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 200 [10.4 Published Information](#page-199-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 200

[9.1 StbM Initialization](#page-165-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 166 [9.2 Immediate Time Synchronisation](#page-166-0) . . . . . . . . . . . . . . . . . . . . . 167 [9.3 Explicit synchronization of OS ScheduleTable](#page-167-0) . . . . . . . . . . . . . . 168

<span id="page-10-0"></span>**1 Introduction and functional overview**

• **Synchronization of RunnableEntities**

• **Provision of absolute or relative time value**

Typical examples of this use case are:

tem.

<span id="page-10-1"></span>**1.1 Use Cases**

progression of it.

<span id="page-10-2"></span>**1.2 Functional Overview**

modules.

This document specifies the functionality, API and the configuration of the Synchronized Time-Base Manager (StbM) module. The purpose of the Synchronized Time-Base Manager is to provide Synchronized Time Bases to its customers, i.e., time bases, which are synchronized with time bases on other nodes of a distributed sys-

Two main use cases are supported by the Synchronized Time-Base Manager:

synchronous actuator triggering by different RunnableEntities.

multi-purpose cameras can be temporally correlated.

An arbitrary number of RunnableEntities must be executed synchronously. Synchronous means that they shall start with a well-defined and guaranteed relative offset (e.g. relative offset "0", means the execution shall occur at the same point in time). Such a requirement can be specified by the [\[1,](#page-16-3) AUTOSAR Timing Extensions] and must be fulfilled independently of the actual deployment of the software components. Typcial examples of this use case are the sensor data read out or

The application (and other BSW modules) shall provide a central module that is responsible for the provision of information about absolute or relative time and

**–** Sensor data fusion: Data from various sensor systems like radar or stereo

**–** Event data recording: In some cases, e.g. crash, it is desirable to store data about the events and the internal state of different ECUs. For a temporal correlation of these events and states a common time base is required.

**–** Access to synchronized calendar time for diagnostic events storage.

Figure 1 illustrates how the Synchronized Time-Base Manager interacts with other

11 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Figure 1.1: Synchronized Time-Base Manager as broker**

The Synchronized Time-Base Manager itself does not provide means like network time protocols or time agreement protocols to synchronize its (local) Time Bases to Time Bases on other nodes. It interacts with the <Bus>TSyn modules of the BSW to achieve such synchronization. Those modules take as shown in Figure 1 the role of a Time

With the information retrieved from the provider modules, the Synchronized Time-Base

BSW modules and SW-C, which take the role of a customer, consume the time information provided and managed by the Synchronized Time-Base Manager. Three types

For a detailed description of those three types refer to chapter [2.1.1](#page-14-2) ["Time Base Cus-](#page-14-2)

Thus, the Synchronized Time-Base Manager acts as Time Base broker by offering the customers access to Synchronized Time Bases. Doing so, the Synchronized Time-

Providing access to any Synchronized Time Base between the updates by the Time Base Providers is usually realized by using a Hardware Reference Clock; often in combination with a Software Counter which keeps track of the Hardware Reference Clock's overflows. Together Software Counter and Hardware Reference clock form the Virtual

12 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Manager is able to synchronize its Time Bases to Time Bases on other nodes.

Base Provider and support above mentioned time protocols.

Base Manager abstracts from the "real" Time Base provider.

of customers may be distingushed:

1. Triggered customer

3. Notification customer

2. Active customer

[tomer"](#page-14-2).

Local Time (despite the name the Virtual Local Time is an actually realized implemen-

This time is subsequently used to drive the time of the Time Bases, taking account

**Figure 1.2: Abstract Working Principle of the Synchronized Time-Base Manager**

The Synchronized Time-Base Manager will be the interface between the Freshness Value Manager (FVM) and the <Bus>TSyn modules. Once requested, the Freshness Value is provided to the <Bus>TSyn modules, and then used to secure the Time Syn-

13 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

chronization Messages. The FVM can either be a SW-C or a CDD.

their Rate Deviations and Offsets to the underlying Virtual Local Time.

tation).

**Figure 1.3: StbM as interface for the Freshness Value**

The API for accessing the Synchronized Time Bases is provided to application software

TOSAR interfaces are specified in chapter [8](#page-89-0) ["API specification"](#page-89-0).

• For the interaction with application software components, standardized AU-

• For the interaction with other BSW modules, respective interfaces are specified

14 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

components as well as to other BSW modules:

in chapter [8.7](#page-128-0) ["Service Interfaces"](#page-128-0).

<span id="page-14-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[2,](#page-16-4) AUTOSAR glossary].

GTM Global Time Master (G)TD (Global) Time Domain (G)TM (Global)Time Master

AVB Audio Video Bridging

DET Default Error Tracer ECU Electronic Control Unit

FV Freshness Value

<span id="page-14-3"></span>NvM Non-volatile Memory

PTP Precision Time Protocol

Timesync Time Synchronization

TG Time Gateway

TS Time Slave

<span id="page-14-1"></span>**2.1 Definitions**

either

<span id="page-14-2"></span>**2.1.1 Time Base Customer**

• **Active Customer**

StbM Synchronized Time-Base Manager

TSP Time Synchronization Provider

FVM Freshness Value Manager GM(C) Grand Master (Clock)

GTS Global Time Synchronization

ETH Ethernet

FR FlexRay

BMCA Best Master Clock Algorithm CAN Controller Area Network

**Abbreviation Description**

The glossary below includes acronyms and abbreviations relevant to the StbM module

<Bus>TSyn A bus specific Time Synchronization Provider module

CanTSyn Time Synchronization Provider module for CAN

EthTSyn Time Synchronization Provider module for Ethernet

FrTSyn Time Synchronization Provider module for FlexRay FUP message Follow-Up message for a Synchronized Time Base

OFNS message Time Synchronization message for an Offset Time Base (con-

SYNC message Time Synchronization message for a Synchronized Time Base

The Synchronized Time-Base Manager supports 3 types of Time Base Customers:

This kind of customer autonomously calls the Synchronized Time-Base Manager

**–** to read time information from the Synchronized Time-Base Manager or

15 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

OFS message Time Synchronization message for an Offset Time Base

taining the nanosecond part of the time)

**–** to update the Time Base maintained by the Synchronized Time-Base Man-

This kind of customer is triggered by the Synchronized Time-Base Manager. Thus, the Synchronized Time-Base Manager itself is aware of the required functionality of the customer and uses the defined interface of the customer to access it. This functionality is currently limited to synchronization of OS ScheduleTables.

This kind of customer is notified by the Synchronized Time-Base Manager, if the

**–** Time Base status has changed (e.g. a timeout has occurred for a Time

**–** Time Base value has reached a given value, which has been previously set

16 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

ager according to application information.

following Time Base related events occur:

• **Triggered Customer**

• **Notification Customer**

by the customer.

Base)

<span id="page-16-0"></span>**3 Related documentation**

<span id="page-16-3"></span>[1] Specification of Timing Extensions AUTOSAR\_TPS\_TimingExtensions

AUTOSAR\_SWS\_BSWGeneral

<span id="page-16-6"></span>[4] Specification of Operating System

AUTOSAR\_SRS\_BSWGeneral

AUTOSAR\_TPS\_SystemTemplate

<span id="page-16-7"></span>[5] Requirements on Time Synchronization

<span id="page-16-5"></span>[3] General Specification of Basic Software Modules

<span id="page-16-8"></span>[6] General Requirements on Basic Software Modules

<span id="page-16-10"></span>[8] Specification of Secure Onboard Communication AUTOSAR\_SWS\_SecureOnboardCommunication

<span id="page-16-11"></span>[9] Complex Driver design and integration guideline

AUTOSAR\_EXP\_BSWDistributionGuide

AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-16-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

17 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_OS

<span id="page-16-12"></span>[10] Guide to BSW Distribution

<span id="page-16-13"></span>[11] IEEE Standard 802.1AS-2011

<span id="page-16-2"></span>**3.2 Related specification**

quired specification for StbM.

General], which is also valid for StbM.

<span id="page-16-9"></span>[7] System Template

AUTOSAR\_RS\_TimeSync

<span id="page-16-4"></span>[2] Glossary

<span id="page-16-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-17-0"></span>**4 Constraints and assumptions**

<span id="page-17-3"></span>**4.1.2 Synchronized Time Base Identifier**

[temWideGlobalTimeMaster](#page-174-0) ).

Legacy applications will then no longer be supported.

Synchronized Time-Base Manager within an AUTOSAR system.

The current module proposal has a number of limitations for the application of the

The Synchronized Time-Base Manager shall perform the functionality of synchronizing OS ScheduleTables with a respective Synchronized Time Base. However, the Stb M considers only the case when the targeted OS ScheduleTable is explicitly synchronized. The implicit synchronization does not affect the StbM, because the synchronization mechanism bypasses the module (for more information about the difference between explicit and implicit synchronization, please refer to [\[4\]](#page-16-6). Thus, when talking in the following about synchronization of OS ScheduleTables, always the explicit one is

The [StbMSynchronizedTimeBaseIdentifier](#page-176-0) range (128 .. 65535) is currently reserved and might still be used by legacy applications (implementing Triggered Customers). The ID range will however be reassigned to new features in the next release.

The Synchronized Time-Base Manager does not deal with mode switches during run-

• Postbuild configuration of the StbM is limited to enabling or disabling the functionality of a system wide Global Time Master for a Time Base (refer to [StbMIsSys-](#page-174-0)

18 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-17-1"></span>**4.1 Limitations**

<span id="page-17-2"></span>**4.1.1 OS ScheduleTable**

<span id="page-17-4"></span>**4.1.3 Mode switches**

<span id="page-17-5"></span>**4.1.4 Configuration**

<span id="page-17-6"></span>**4.1.5 Out of scope**

meant.

time.

• Errors, which occurred during Global Time establishment and which are not caused by the module itself (e.g. loss of FlexRay global time is a FlexRay is-

Example: Calling the explicit OS ScheduleTable synchronization may cause an exception, because the delta between the submitted parameter counterValue and the OS internal counter is higher than the tolerance range of affected expiry points. Dealing with this exception is an OS issue, not an issue of the Synchronized Time-Base Man-

The concept is targeted at supporting time-critical and safety-related automotive applications such as airbag systems and braking systems. This doesn't mean that the concept has all that is required by such systems though, but crucial timing-related fea-

19 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

sue and is not an issue of the Synchronized Time-Base Manager).

• Errors, which occurred during interaction with customers.

tures that cannot be deferred to implementation are considered.

<span id="page-18-0"></span>**4.2 Applicability to car domains**

ager.

<span id="page-18-1"></span>**4.3 Conflicts**

None.

<span id="page-19-0"></span>**5 Dependencies to other modules**

the interface of the EthIf module.c*[\(SRS\\_BSW\\_00384\)](#page-28-0)*

For details refer to the chapter 5.1.6 "Code file structure" in [\[3,](#page-16-5) SWS BSW General].

For details, refer to the section 5.1.7 "Header file structure" of the [\[3,](#page-16-5) SWS BSW Gen-

In addition to the files defined in section 5.1.7 "Header file structure" of the [\[3,](#page-16-5) SWS BSW General], the StbM needs to include the file Os.h, CanIf.h, EthIf.h and Gpt.h.

<span id="page-19-5"></span>**[SWS\_StbM\_00065]** dIf a triggered customer is configured (refer to [StbMTriggered-](#page-192-1)[Customer](#page-192-1)), StbM.c shall include Os.h to have access to the schedule table interface

<span id="page-19-6"></span>**[SWS\_StbM\_00246]** dIf time stamping via Ethernet shall be supported (refer to EthIfGlobalTimeSupport, which is referenced via [StbMLocalTimeHardware](#page-185-1), if set to EthTSynGlobalTimeDomain), StbM.c shall include EthIf.h to have access to

<span id="page-19-4"></span>**[SWS\_StbM\_00538]**{DRAFT} dIf CAN hardware timestamping is supported (refer to configuration parameter CanIfGlobalTimeSupport in CanIf, which is referenced via [StbMLocalTimeHardware](#page-185-1), if set to CanTSynGlobalTimeDomain), StbM.c shall include CanIf.h to have access to the interface of the CanIf module.c*[\(SRS\\_BSW\\_-](#page-28-0)*

<span id="page-19-3"></span>**[SWS\_StbM\_00426]** dIf time stamping via GPT shall be supported (which is referenced via [StbMLocalTimeHardware](#page-185-1), if set to GptChannelConfiguration), StbM.c shall include Gpt.h to have access to the interface of the GPT module.c*[\(RS\\_-](#page-21-0)*

20 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-19-1"></span>**5.1 Code file structure**

<span id="page-19-2"></span>**5.2 Header file structure**

of the OS.c*[\(SRS\\_BSW\\_00384\)](#page-28-0)*

*[00384,](#page-28-0) [RS\\_TS\\_20070\)](#page-25-0)*

*[TS\\_00017,](#page-21-0) [RS\\_TS\\_00002\)](#page-20-1)*

eral].

[\[SWS\\_StbM\\_00178\]](#page-35-0) [\[SWS\\_StbM\\_00180\]](#page-41-1) [\[SWS\\_StbM\\_00342\]](#page-42-2) [\[SWS\\_StbM\\_00413\]](#page-45-1) [\[SWS\\_StbM\\_00426\]](#page-19-3) [\[SWS\\_StbM\\_00433\]](#page-41-2)

[\[SWS\\_StbM\\_00142\]](#page-147-3) [\[SWS\\_StbM\\_00173\]](#page-41-3) [\[SWS\\_StbM\\_00195\]](#page-92-1) [\[SWS\\_StbM\\_00200\]](#page-93-2) [\[SWS\\_StbM\\_00240\]](#page-132-4) [\[SWS\\_StbM\\_00244\]](#page-128-3) [\[SWS\\_StbM\\_00247\]](#page-135-1) [\[SWS\\_StbM\\_00248\]](#page-129-3) [\[SWS\\_StbM\\_00261\]](#page-46-1) [\[SWS\\_StbM\\_00262\]](#page-46-2) [\[SWS\\_StbM\\_00263\]](#page-103-1) [\[SWS\\_StbM\\_00267\]](#page-102-1) [\[SWS\\_StbM\\_00434\]](#page-41-4) [\[SWS\\_StbM\\_00436\]](#page-41-5) [\[SWS\\_StbM\\_91005\]](#page-99-2) [\[SWS\\_StbM\\_91013\]](#page-150-2)

[\[SWS\\_StbM\\_00173\]](#page-41-3) [\[SWS\\_StbM\\_00195\]](#page-92-1) [\[SWS\\_StbM\\_00434\]](#page-41-4) [\[SWS\\_StbM\\_00436\]](#page-41-5) [\[SWS\\_StbM\\_00437\]](#page-35-1) [\[SWS\\_StbM\\_91005\]](#page-99-2)

[\[SWS\\_StbM\\_00179\]](#page-43-1) [\[SWS\\_StbM\\_00233\]](#page-99-3) [\[SWS\\_StbM\\_00393\]](#page-45-2) [\[SWS\\_StbM\\_00438\]](#page-43-2) [\[SWS\\_StbM\\_00439\]](#page-45-3) [\[SWS\\_StbM\\_00528\]](#page-44-2)

[\[SWS\\_StbM\\_00178\]](#page-35-0) [\[SWS\\_StbM\\_00180\]](#page-41-1) [\[SWS\\_StbM\\_00413\]](#page-45-1) [\[SWS\\_StbM\\_00433\]](#page-41-2) [\[SWS\\_StbM\\_00437\]](#page-35-1) [\[SWS\\_StbM\\_00512\]](#page-34-1) [\[SWS\\_StbM\\_00515\]](#page-35-2) [\[SWS\\_StbM\\_00539\]](#page-35-3)

[\[SWS\\_StbM\\_00179\]](#page-43-1) [\[SWS\\_StbM\\_00181\]](#page-47-2) [\[SWS\\_StbM\\_00182\]](#page-47-3) [\[SWS\\_StbM\\_00183\]](#page-49-0) [\[SWS\\_StbM\\_00184\]](#page-49-1) [\[SWS\\_StbM\\_00185\]](#page-49-2) [\[SWS\\_StbM\\_00187\]](#page-49-3) [\[SWS\\_StbM\\_00239\]](#page-147-4) [\[SWS\\_StbM\\_00305\]](#page-48-0) [\[SWS\\_StbM\\_00393\]](#page-45-2) [\[SWS\\_StbM\\_00399\]](#page-46-3) [\[SWS\\_StbM\\_00425\]](#page-48-1) [\[SWS\\_StbM\\_00438\]](#page-43-2) [\[SWS\\_StbM\\_00439\]](#page-45-3) [\[SWS\\_StbM\\_00528\]](#page-44-2) [\[SWS\\_StbM\\_00529\]](#page-42-3) [\[SWS\\_StbM\\_00540\]](#page-49-4) [\[SWS\\_StbM\\_91003\]](#page-90-3)

[\[SWS\\_StbM\\_00213\]](#page-94-1) [\[SWS\\_StbM\\_00240\]](#page-132-4) [\[SWS\\_StbM\\_00244\]](#page-128-3) [\[SWS\\_StbM\\_00300\]](#page-150-3) [\[SWS\\_StbM\\_00342\]](#page-42-2) [\[SWS\\_StbM\\_00385\]](#page-95-1)

[\[SWS\\_StbM\\_00240\]](#page-132-4) [\[SWS\\_StbM\\_00344\]](#page-31-6) [\[SWS\\_StbM\\_00346\]](#page-108-2) [\[SWS\\_StbM\\_00347\]](#page-108-3) [\[SWS\\_StbM\\_00350\]](#page-50-2) [\[SWS\\_StbM\\_00351\]](#page-50-3)

[\[SWS\\_StbM\\_00512\]](#page-34-1)

[\[SWS\\_StbM\\_00170\]](#page-31-4)

[\[SWS\\_StbM\\_00171\]](#page-31-5)

[\[SWS\\_StbM\\_91006\]](#page-93-3)

[\[SWS\\_StbM\\_00529\]](#page-42-3)

[\[SWS\\_StbM\\_91006\]](#page-93-3)

[\[SWS\\_StbM\\_00414\]](#page-50-4)

The following tables reference the requirements specified in [\[5,](#page-16-7) RS TimeSync] and [\[6,](#page-16-8) SRS BSWGeneral] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

<span id="page-20-0"></span>**6 Requirements Tracing**

<span id="page-20-1"></span>**[RS\_TS\_00002]** The Implementation of Time

acting role.

startup value.

<span id="page-20-2"></span>**[RS\_TS\_00003]** The TS shall initialize the Local Time

value

<span id="page-20-4"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-20-7"></span>**[RS\_TS\_00005]** The Implementation of Time

<span id="page-20-6"></span>**[RS\_TS\_00006]** The Implementation of Time

<span id="page-20-9"></span>**[RS\_TS\_00007]** The Implementation of Time

<span id="page-20-5"></span>**[RS\_TS\_00008]** The Implementation of Time

<span id="page-20-10"></span>**[RS\_TS\_00009]** The Implementation of Time

<span id="page-20-8"></span>**[RS\_TS\_00010]** The Implementation of Time

<span id="page-20-3"></span>**[RS\_TS\_00011]** The Implementation of Time

Base

**Requirement Description Satisfied by**

Synchronization shall maintain its own Time Base independently of the

Base with a configurable startup

Synchronization shall initialize the Global Time Base with a configurable

Synchronization shall provide time information to TSP modules

Synchronization shall synchronize the Time Base of a Time Slave, on reception of a Time Master value

Synchronization shall continuously maintain its Time Bases based on a Time Base reference clock

Synchronization shall maintain the synchronization status of a Time

Synchronization shall allow customer on master side to set the Global Time

5

21 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Synchronization shall allow customers on master side to trigger time transmission by the TSP module

Synchronization shall allow customers to have access to the Synchronized Time Base

not fulfilled by this document.

[\[SWS\\_StbM\\_00191\]](#page-43-3) [\[SWS\\_StbM\\_00228\]](#page-98-1)

[\[SWS\\_StbM\\_00177\]](#page-43-4) [\[SWS\\_StbM\\_00190\]](#page-44-3) [\[SWS\\_StbM\\_00191\]](#page-43-3) [\[SWS\\_StbM\\_00192\]](#page-44-4) [\[SWS\\_StbM\\_00223\]](#page-97-1) [\[SWS\\_StbM\\_00240\]](#page-132-4) [\[SWS\\_StbM\\_00244\]](#page-128-3) [\[SWS\\_StbM\\_00304\]](#page-44-5)

[\[SWS\\_StbM\\_00173\]](#page-41-3) [\[SWS\\_StbM\\_00192\]](#page-44-4) [\[SWS\\_StbM\\_00195\]](#page-92-1) [\[SWS\\_StbM\\_00200\]](#page-93-2) [\[SWS\\_StbM\\_00243\]](#page-152-2) [\[SWS\\_StbM\\_00247\]](#page-135-1) [\[SWS\\_StbM\\_00248\]](#page-129-3) [\[SWS\\_StbM\\_00434\]](#page-41-4) [\[SWS\\_StbM\\_00436\]](#page-41-5) [\[SWS\\_StbM\\_91005\]](#page-99-2)

[\[SWS\\_StbM\\_00190\]](#page-44-3) [\[SWS\\_StbM\\_00218\]](#page-96-1) [\[SWS\\_StbM\\_00240\]](#page-132-4) [\[SWS\\_StbM\\_00243\]](#page-152-2) [\[SWS\\_StbM\\_00244\]](#page-128-3) [\[SWS\\_StbM\\_00381\]](#page-51-2) [\[SWS\\_StbM\\_00398\]](#page-46-4) [\[SWS\\_StbM\\_00427\]](#page-32-1)

[\[SWS\\_StbM\\_00277\]](#page-67-1) [\[SWS\\_StbM\\_00279\]](#page-68-0) [\[SWS\\_StbM\\_00280\]](#page-69-1) [\[SWS\\_StbM\\_00284\]](#page-68-1) [\[SWS\\_StbM\\_00285\]](#page-124-1) [\[SWS\\_StbM\\_00286\]](#page-132-5) [\[SWS\\_StbM\\_00287\]](#page-153-1) [\[SWS\\_StbM\\_00288\]](#page-152-3) [\[SWS\\_StbM\\_00290\]](#page-129-4) [\[SWS\\_StbM\\_00299\]](#page-124-2) [\[SWS\\_StbM\\_00345\]](#page-31-7) [\[SWS\\_StbM\\_00526\]](#page-67-2)

[\[SWS\\_StbM\\_00247\]](#page-135-1) [\[SWS\\_StbM\\_00270\]](#page-65-0) [\[SWS\\_StbM\\_00271\]](#page-66-0) [\[SWS\\_StbM\\_00272\]](#page-105-1) [\[SWS\\_StbM\\_00273\]](#page-125-2) [\[SWS\\_StbM\\_00274\]](#page-125-3) [\[SWS\\_StbM\\_00275\]](#page-139-2) [\[SWS\\_StbM\\_00276\]](#page-130-4) [\[SWS\\_StbM\\_00288\]](#page-152-3) [\[SWS\\_StbM\\_00301\]](#page-151-2) [\[SWS\\_StbM\\_00335\]](#page-65-1) [\[SWS\\_StbM\\_00336\]](#page-66-1) [\[SWS\\_StbM\\_00337\]](#page-67-3) [\[SWS\\_StbM\\_00409\]](#page-138-1) [\[SWS\\_StbM\\_00421\]](#page-65-2) [\[SWS\\_StbM\\_00426\]](#page-19-3) [\[SWS\\_StbM\\_00432\]](#page-66-2) [\[SWS\\_StbM\\_91004\]](#page-129-5)

[\[SWS\\_StbM\\_00352\]](#page-34-2) [\[SWS\\_StbM\\_00353\]](#page-59-1) [\[SWS\\_StbM\\_00355\]](#page-57-0) [\[SWS\\_StbM\\_00356\]](#page-58-0) [\[SWS\\_StbM\\_00359\]](#page-57-1) [\[SWS\\_StbM\\_00360\]](#page-55-0) [\[SWS\\_StbM\\_00361\]](#page-54-0) [\[SWS\\_StbM\\_00362\]](#page-55-1) [\[SWS\\_StbM\\_00364\]](#page-54-1) [\[SWS\\_StbM\\_00366\]](#page-54-2) [\[SWS\\_StbM\\_00367\]](#page-54-3) [\[SWS\\_StbM\\_00368\]](#page-53-0) [\[SWS\\_StbM\\_00370\]](#page-53-1) [\[SWS\\_StbM\\_00371\]](#page-53-2) [\[SWS\\_StbM\\_00372\]](#page-53-3) [\[SWS\\_StbM\\_00373\]](#page-52-0) [\[SWS\\_StbM\\_00374\]](#page-52-1) [\[SWS\\_StbM\\_00375\]](#page-52-2) [\[SWS\\_StbM\\_00376\]](#page-52-3) [\[SWS\\_StbM\\_00377\]](#page-52-4) [\[SWS\\_StbM\\_00378\]](#page-101-2) [\[SWS\\_StbM\\_00390\]](#page-101-3) [\[SWS\\_StbM\\_00395\]](#page-60-0) [\[SWS\\_StbM\\_00396\]](#page-60-1) [\[SWS\\_StbM\\_00397\]](#page-55-2) [\[SWS\\_StbM\\_00400\]](#page-59-2) [\[SWS\\_StbM\\_00411\]](#page-60-2) [\[SWS\\_StbM\\_00412\]](#page-55-3) [\[SWS\\_StbM\\_00422\]](#page-61-0) [\[SWS\\_StbM\\_00424\]](#page-60-3) [\[SWS\\_StbM\\_00431\]](#page-61-1) [\[SWS\\_StbM\\_00440\]](#page-58-1) [\[SWS\\_StbM\\_00441\]](#page-58-2) [\[SWS\\_StbM\\_00442\]](#page-61-2) [\[SWS\\_StbM\\_00443\]](#page-61-3) [\[SWS\\_StbM\\_00527\]](#page-55-4)

[\[SWS\\_StbM\\_00356\]](#page-58-0)

[\[SWS\\_StbM\\_00262\]](#page-46-2)

[\[SWS\\_StbM\\_CONSTR\\_00003\]](#page-199-2)

[\[SWS\\_StbM\\_CONSTR\\_00003\]](#page-199-2)

4

**Requirement Description Satisfied by**

Synchronization shall allow customers and TSP modules to read the offset value of an Offset Time

Synchronization shall allow the customers and TSP modules to set the offset value of an Offset Master

Synchronization shall allow customers to read User Data propagated via the TSP modules.

Synchronization shall allow customers to set User Data propagated via the TSP modules.

Synchronization shall notify customers about status events

Synchronization shall notify customers about elapsed pre-defined

Synchronization shall support rate

Synchronization shall support damping offset correction

Synchronization shall provide interfaces to query the synchronization status

5

22 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-21-5"></span>**[RS\_TS\_00012]** The Implementation of Time

<span id="page-21-6"></span>**[RS\_TS\_00013]** The Implementation of Time

<span id="page-21-4"></span>**[RS\_TS\_00014]** The Implementation of Time

<span id="page-21-2"></span>**[RS\_TS\_00015]** The Implementation of Time

<span id="page-21-1"></span>**[RS\_TS\_00016]** The Implementation of Time

<span id="page-21-0"></span>**[RS\_TS\_00017]** The Implementation of Time

<span id="page-21-3"></span>**[RS\_TS\_00018]** The Implementation of Time

<span id="page-21-8"></span>**[RS\_TS\_00019]** The Implementation of Time

<span id="page-21-7"></span>**[RS\_TS\_00021]** The Implementation of Time

time span.

correction

Base

Time Base

[\[SWS\\_StbM\\_00172\]](#page-32-2) [\[SWS\\_StbM\\_00555\]](#page-32-3)

[\[SWS\\_StbM\\_00031\]](#page-70-0) [\[SWS\\_StbM\\_00183\]](#page-49-0) [\[SWS\\_StbM\\_00187\]](#page-49-3) [\[SWS\\_StbM\\_00199\]](#page-87-4)

[\[SWS\\_StbM\\_00195\]](#page-92-1) [\[SWS\\_StbM\\_00213\]](#page-94-1) [\[SWS\\_StbM\\_00223\]](#page-97-1) [\[SWS\\_StbM\\_00228\]](#page-98-1) [\[SWS\\_StbM\\_00244\]](#page-128-3) [\[SWS\\_StbM\\_00408\]](#page-38-1) [\[SWS\\_StbM\\_00490\]](#page-112-2) [\[SWS\\_StbM\\_00491\]](#page-112-3) [\[SWS\\_StbM\\_00492\]](#page-113-1) [\[SWS\\_StbM\\_91001\]](#page-156-2) [\[SWS\\_StbM\\_91002\]](#page-109-1) [\[SWS\\_StbM\\_91005\]](#page-99-2)

[\[SWS\\_StbM\\_00195\]](#page-92-1) [\[SWS\\_StbM\\_00233\]](#page-99-3) [\[SWS\\_StbM\\_00248\]](#page-129-3) [\[SWS\\_StbM\\_00484\]](#page-110-2) [\[SWS\\_StbM\\_00485\]](#page-110-3) [\[SWS\\_StbM\\_00486\]](#page-111-1)

[\[SWS\\_StbM\\_00195\]](#page-92-1) [\[SWS\\_StbM\\_00228\]](#page-98-1) [\[SWS\\_StbM\\_00233\]](#page-99-3) [\[SWS\\_StbM\\_00248\]](#page-129-3) [\[SWS\\_StbM\\_00484\]](#page-110-2) [\[SWS\\_StbM\\_00485\]](#page-110-3) [\[SWS\\_StbM\\_00486\]](#page-111-1) [\[SWS\\_StbM\\_00490\]](#page-112-2) [\[SWS\\_StbM\\_00491\]](#page-112-3) [\[SWS\\_StbM\\_00492\]](#page-113-1)

[\[SWS\\_StbM\\_00020\]](#page-70-1) [\[SWS\\_StbM\\_00022\]](#page-70-2) [\[SWS\\_StbM\\_00077\]](#page-70-3) [\[SWS\\_StbM\\_00084\]](#page-70-4) [\[SWS\\_StbM\\_00092\]](#page-71-3) [\[SWS\\_StbM\\_00093\]](#page-70-5) [\[SWS\\_StbM\\_00107\]](#page-121-5) [\[SWS\\_StbM\\_00142\]](#page-147-3) [\[SWS\\_StbM\\_00302\]](#page-70-6) [\[SWS\\_StbM\\_00303\]](#page-70-7)

[\[SWS\\_StbM\\_00233\]](#page-99-3) [\[SWS\\_StbM\\_00247\]](#page-135-1) [\[SWS\\_StbM\\_00306\]](#page-32-4) [\[SWS\\_StbM\\_00307\]](#page-71-4) [\[SWS\\_StbM\\_00308\]](#page-72-0) [\[SWS\\_StbM\\_00309\]](#page-73-0) [\[SWS\\_StbM\\_00310\]](#page-73-1) [\[SWS\\_StbM\\_00311\]](#page-73-2) [\[SWS\\_StbM\\_00312\]](#page-74-0) [\[SWS\\_StbM\\_00313\]](#page-74-1) [\[SWS\\_StbM\\_00314\]](#page-75-0) [\[SWS\\_StbM\\_00315\]](#page-75-1) [\[SWS\\_StbM\\_00316\]](#page-76-1) [\[SWS\\_StbM\\_00317\]](#page-76-2) [\[SWS\\_StbM\\_00318\]](#page-76-3) [\[SWS\\_StbM\\_00319\]](#page-106-1) [\[SWS\\_StbM\\_00320\]](#page-106-2) [\[SWS\\_StbM\\_00322\]](#page-123-3) [\[SWS\\_StbM\\_00323\]](#page-123-4) [\[SWS\\_StbM\\_00325\]](#page-107-1) [\[SWS\\_StbM\\_00326\]](#page-107-2) [\[SWS\\_StbM\\_00328\]](#page-123-5) [\[SWS\\_StbM\\_00329\]](#page-124-3) [\[SWS\\_StbM\\_00331\]](#page-154-2) [\[SWS\\_StbM\\_00332\]](#page-154-3) [\[SWS\\_StbM\\_00333\]](#page-155-2) [\[SWS\\_StbM\\_00334\]](#page-155-3) [\[SWS\\_StbM\\_00339\]](#page-139-3) [\[SWS\\_StbM\\_00382\]](#page-73-3) [\[SWS\\_StbM\\_00383\]](#page-74-2) [\[SWS\\_StbM\\_00384\]](#page-90-4) [\[SWS\\_StbM\\_00387\]](#page-130-5) [\[SWS\\_StbM\\_00388\]](#page-75-2) [\[SWS\\_StbM\\_00428\]](#page-72-1) [\[SWS\\_StbM\\_00458\]](#page-130-6) [\[SWS\\_StbM\\_00459\]](#page-131-3) [\[SWS\\_StbM\\_00460\]](#page-131-4) [\[SWS\\_StbM\\_00461\]](#page-140-1) [\[SWS\\_StbM\\_00462\]](#page-142-1) [\[SWS\\_StbM\\_00463\]](#page-143-1) [\[SWS\\_StbM\\_00465\]](#page-77-0) [\[SWS\\_StbM\\_00466\]](#page-77-1) [\[SWS\\_StbM\\_00467\]](#page-78-0) [\[SWS\\_StbM\\_00468\]](#page-78-1) [\[SWS\\_StbM\\_00469\]](#page-79-0) [\[SWS\\_StbM\\_00470\]](#page-81-0) [\[SWS\\_StbM\\_00471\]](#page-81-1) [\[SWS\\_StbM\\_00472\]](#page-82-0) [\[SWS\\_StbM\\_00473\]](#page-82-1) [\[SWS\\_StbM\\_00474\]](#page-82-2) [\[SWS\\_StbM\\_00475\]](#page-82-3) [\[SWS\\_StbM\\_00476\]](#page-82-4) [\[SWS\\_StbM\\_00477\]](#page-84-0) [\[SWS\\_StbM\\_00478\]](#page-83-0)

5

[\[SWS\\_StbM\\_CONSTR\\_00004\]](#page-199-3)

[\[SWS\\_StbM\\_00540\]](#page-49-4)

[\[SWS\\_StbM\\_91005\]](#page-99-2)

[\[SWS\\_StbM\\_00437\]](#page-35-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

4

**Requirement Description Satisfied by**

configured as Time Master

detection mechanisms

Synchronization shall support storage of the Time Base value at shutdown if

Synchronization shall provide fault

independent customer interface

Synchronization implementation shall allow the implementation to behave as a (vehicle wide) Time Master

Synchronization implementation shall allow the implementation to behave

Synchronization implementation shall allow the implementation to behave

<span id="page-22-1"></span>**[RS\_TS\_00024]** The Implementation of Time

<span id="page-22-4"></span>**[RS\_TS\_00025]** The Implementation of Time

<span id="page-22-8"></span>**[RS\_TS\_00027]** The TS shall provide a bus

<span id="page-22-3"></span>**[RS\_TS\_00029]** The configuration of the Time

<span id="page-22-6"></span>**[RS\_TS\_00030]** The configuration of the Time

<span id="page-22-7"></span>**[RS\_TS\_00031]** The configuration of the Time

<span id="page-22-5"></span>**[RS\_TS\_00032]** The Implementation of Time

<span id="page-22-2"></span>**[RS\_TS\_00033]** The Implementation of Time

<span id="page-22-0"></span>**[RS\_TS\_00034]** The Implementation of Time

as a Time Slave

as a Time Gateway

Synchronization shall trigger registered customers

Synchronization shall use a time format with a resolution of 1 ns

Synchronization shall provide measurement data to the application

5

23 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

4

[\[SWS\\_StbM\\_00479\]](#page-83-1) [\[SWS\\_StbM\\_00480\]](#page-84-1) [\[SWS\\_StbM\\_00481\]](#page-84-2) [\[SWS\\_StbM\\_00482\]](#page-148-1) [\[SWS\\_StbM\\_00483\]](#page-147-5) [\[SWS\\_StbM\\_00484\]](#page-110-2) [\[SWS\\_StbM\\_00485\]](#page-110-3) [\[SWS\\_StbM\\_00486\]](#page-111-1) [\[SWS\\_StbM\\_00487\]](#page-111-2) [\[SWS\\_StbM\\_00490\]](#page-112-2) [\[SWS\\_StbM\\_00491\]](#page-112-3) [\[SWS\\_StbM\\_00492\]](#page-113-1) [\[SWS\\_StbM\\_00493\]](#page-113-2) [\[SWS\\_StbM\\_00496\]](#page-114-1) [\[SWS\\_StbM\\_00497\]](#page-114-2) [\[SWS\\_StbM\\_00500\]](#page-115-1) [\[SWS\\_StbM\\_00501\]](#page-115-2) [\[SWS\\_StbM\\_00503\]](#page-115-3) [\[SWS\\_StbM\\_00504\]](#page-156-3) [\[SWS\\_StbM\\_00505\]](#page-157-1) [\[SWS\\_StbM\\_00506\]](#page-158-2) [\[SWS\\_StbM\\_00507\]](#page-159-1) [\[SWS\\_StbM\\_00508\]](#page-161-1) [\[SWS\\_StbM\\_00509\]](#page-162-1) [\[SWS\\_StbM\\_00510\]](#page-160-1) [\[SWS\\_StbM\\_00511\]](#page-158-3) [\[SWS\\_StbM\\_00522\]](#page-80-0) [\[SWS\\_StbM\\_00523\]](#page-80-1) [\[SWS\\_StbM\\_00524\]](#page-83-2) [\[SWS\\_StbM\\_00525\]](#page-84-3)

[\[SWS\\_StbM\\_00142\]](#page-147-3) [\[SWS\\_StbM\\_00240\]](#page-132-4) [\[SWS\\_StbM\\_00244\]](#page-128-3) [\[SWS\\_StbM\\_00247\]](#page-135-1) [\[SWS\\_StbM\\_00248\]](#page-129-3) [\[SWS\\_StbM\\_00275\]](#page-139-2) [\[SWS\\_StbM\\_00276\]](#page-130-4) [\[SWS\\_StbM\\_00286\]](#page-132-5) [\[SWS\\_StbM\\_00287\]](#page-153-1) [\[SWS\\_StbM\\_00288\]](#page-152-3)

[\[SWS\\_StbM\\_00241\]](#page-149-2) [\[SWS\\_StbM\\_00242\]](#page-149-3)

[\[SWS\\_StbM\\_00020\]](#page-70-1) [\[SWS\\_StbM\\_00022\]](#page-70-2) [\[SWS\\_StbM\\_00093\]](#page-70-5) [\[SWS\\_StbM\\_00277\]](#page-67-1) [\[SWS\\_StbM\\_00278\]](#page-68-2) [\[SWS\\_StbM\\_00279\]](#page-68-0) [\[SWS\\_StbM\\_00282\]](#page-69-2) [\[SWS\\_StbM\\_00285\]](#page-124-1) [\[SWS\\_StbM\\_00303\]](#page-70-7) [\[SWS\\_StbM\\_00526\]](#page-67-2)

[\[SWS\\_StbM\\_00240\]](#page-132-4) [\[SWS\\_StbM\\_00530\]](#page-62-1) [\[SWS\\_StbM\\_00531\]](#page-62-2) [\[SWS\\_StbM\\_00532\]](#page-63-0) [\[SWS\\_StbM\\_00533\]](#page-63-1) [\[SWS\\_StbM\\_00534\]](#page-63-2) [\[SWS\\_StbM\\_00535\]](#page-64-2) [\[SWS\\_StbM\\_00536\]](#page-64-3) [\[SWS\\_StbM\\_91011\]](#page-151-3) [\[SWS\\_StbM\\_91012\]](#page-104-1)

[\[SWS\\_StbM\\_00541\]](#page-85-2) [\[SWS\\_StbM\\_00542\]](#page-85-3) [\[SWS\\_StbM\\_00543\]](#page-86-2) [\[SWS\\_StbM\\_00551\]](#page-125-4) [\[SWS\\_StbM\\_00552\]](#page-126-2) [\[SWS\\_StbM\\_00553\]](#page-127-1) [\[SWS\\_StbM\\_00554\]](#page-128-4) [\[SWS\\_StbM\\_91014\]](#page-118-1) [\[SWS\\_StbM\\_91016\]](#page-120-1) [\[SWS\\_StbM\\_91017\]](#page-89-4) [\[SWS\\_StbM\\_91018\]](#page-117-1) [\[SWS\\_StbM\\_91019\]](#page-131-5) [\[SWS\\_StbM\\_91021\]](#page-164-1) [\[SWS\\_StbM\\_91022\]](#page-125-5) [\[SWS\\_StbM\\_91023\]](#page-126-3) [\[SWS\\_StbM\\_91024\]](#page-126-4) [\[SWS\\_StbM\\_91025\]](#page-127-2) [\[SWS\\_StbM\\_91026\]](#page-144-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_00290\]](#page-129-4)

4

**Requirement Description Satisfied by**

Synchronization shall provide a system service interface to

Synchronization shall provide a bus independent customer interface

Synchronization implementation shall allow the interaction with different

Synchronization shall copy Time Base information upon user request

Synchronization shall provide Freshness Value (FV) to TSP modules required to secure the time

trigger Time Base Synchronization

provide the Time Base after reception of a valid Timesync/TS messages

support means to protect the Time

5

24 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

detect and handle timeout and integrity errors in the Time Synchronization protocol

synchronization protocol

<span id="page-23-3"></span>**[RS\_TS\_00035]** The Implementation of Time

<span id="page-23-4"></span>**[RS\_TS\_00036]** The Implementation of Time

<span id="page-23-1"></span>**[RS\_TS\_00037]** The configuration of the Time

<span id="page-23-0"></span>**[RS\_TS\_00038]** The Implementation of Time

<span id="page-23-2"></span>**[RS\_TS\_00039]** The implementation of Time

information

<span id="page-23-5"></span>**[RS\_TS\_20031]** The Timesync over CAN module shall

<span id="page-23-6"></span>**[RS\_TS\_20032]** The Timesync over CAN module shall

<span id="page-23-7"></span>**[RS\_TS\_20033]** The Timesync over CAN module shall

<span id="page-23-8"></span>**[RS\_TS\_20034]** The Timesync over CAN module shall

transmission

applications

types of customers

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

4

**Requirement Description Satisfied by**

support a protocol for precise time measurement and synchronization

use the time measurement and synchronization protocol to transmit and receive an offset value

time measurement and synchronization protocol

shall trigger Time Base Synchronization transmission

configuration shall allow the Implementation of Time

support user specific data within the

Synchronization for CAN to support different roles for a Time Base

shall provide a Time Base after reception of a valid protocol

shall support means to protect the Time Synchronization protocol

shall detect and handle timeout and integrity errors in the Time Synchronization protocol

shall support a protocol for precise

shall use the time measurement and synchronization protocol to transmit and receive an offset value

shall support user specific data within

synchronization over FlexRay shall

Synchronization module to support different roles for a Time Base

shall support IEEE 802.1AS as well

shall detect and handle errors in synchronization protocol /

5

25 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

the time measurement and synchronization protocol

allow the FlexRay Time

shall trigger Time Base Synchronization transmission

as AUTOSAR extensions

time measurement and synchronization over FlexRay

<span id="page-24-0"></span>**[RS\_TS\_20035]** The Timesync over CAN module shall

over CAN

<span id="page-24-1"></span>**[RS\_TS\_20036]** The Timesync over CAN module shall

<span id="page-24-2"></span>**[RS\_TS\_20037]** The Timesync over CAN module shall

<span id="page-24-3"></span>**[RS\_TS\_20038]** The Timesync over CAN module

<span id="page-24-4"></span>**[RS\_TS\_20039]** The Timesync over FlexRay module

<span id="page-24-5"></span>**[RS\_TS\_20040]** The Timesync over FlexRay module

<span id="page-24-6"></span>**[RS\_TS\_20041]** The Timesync over FlexRay module

<span id="page-24-7"></span>**[RS\_TS\_20042]** The Timesync over FlexRay module

<span id="page-24-8"></span>**[RS\_TS\_20043]** The Timesync over FlexRay module

<span id="page-24-9"></span>**[RS\_TS\_20044]** The Timesync over FlexRay module

<span id="page-24-10"></span>**[RS\_TS\_20045]** The Timesync over FlexRay module

<span id="page-24-12"></span>**[RS\_TS\_20047]** The Timesync over Ethernet module

<span id="page-24-13"></span>**[RS\_TS\_20048]** The Timesync over Ethernet module

<span id="page-24-14"></span>**[RS\_TS\_20051]** The Timesync over Ethernet module

communication

<span id="page-24-11"></span>**[RS\_TS\_20046]** The configuration for Time

information

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_00240\]](#page-132-4) [\[SWS\\_StbM\\_00247\]](#page-135-1) [\[SWS\\_StbM\\_00516\]](#page-42-4) [\[SWS\\_StbM\\_00517\]](#page-43-5) [\[SWS\\_StbM\\_91007\]](#page-116-2) [\[SWS\\_StbM\\_91008\]](#page-116-3) [\[SWS\\_StbM\\_91009\]](#page-163-2) [\[SWS\\_StbM\\_91010\]](#page-163-3)

[\[SWS\\_StbM\\_00538\]](#page-19-4) [\[SWS\\_StbM\\_00539\]](#page-35-3)

4

**Requirement Description Satisfied by**

Synchronization over Ethernet module shall allow the module to work as a Time Master

Synchronization over Ethernet module shall allow the module to

Synchronization shall evaluate and propagate Time Gateway relevant

shall access all communication ports belonging to Time Synchronization

shall provide a Time Base after reception of a valid protocol

shall support means to protect the Time Synchronization protocol

shall support user specific data within

shall use the Time Synchronization protocol for Synchronized Time Bases to transmit and receive Offset

(pre)configuration of IEEE 802.1AS

support classic CAN and CAN FD

shall provide read / write access to bus protocol specific parameters

support hardware and software

shall enable time synchronization on peer-to-peer and multidrop topologies

shall support means to secure the Time Synchronization protocol

support means to secure the Time Synchronization protocol

5

26 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

the time measurement and synchronization protocol

shall provide the precision of Synchronized Time Bases

work as a Time Slave

<span id="page-25-2"></span>**[RS\_TS\_20052]** The configuration of the Time

<span id="page-25-3"></span>**[RS\_TS\_20053]** The configuration of the Time

<span id="page-25-4"></span>**[RS\_TS\_20054]** The Implementation of the Time

information

<span id="page-25-5"></span>**[RS\_TS\_20058]** The Timesync over Ethernet module

<span id="page-25-6"></span>**[RS\_TS\_20059]** The Timesync over Ethernet module

<span id="page-25-7"></span>**[RS\_TS\_20060]** The Timesync over Ethernet module

<span id="page-25-8"></span>**[RS\_TS\_20061]** The Timesync over Ethernet module

<span id="page-25-9"></span>**[RS\_TS\_20062]** The Timesync over Ethernet module

<span id="page-25-10"></span>**[RS\_TS\_20063]** The Timesync over Ethernet module

Time Bases

shall support a static

<span id="page-25-11"></span>**[RS\_TS\_20066]** The Timesync over Ethernet module

Pdelay

<span id="page-25-12"></span>**[RS\_TS\_20068]** The Timesync over CAN module shall

<span id="page-25-1"></span>**[RS\_TS\_20069]** The TimeSync over Ethernet module

<span id="page-25-0"></span>**[RS\_TS\_20070]** The Timesync over CAN module shall

<span id="page-25-13"></span>**[RS\_TS\_20071]** The Timesync over Ethernet module

<span id="page-25-14"></span>**[RS\_TS\_20072]** The Timesync over Ethernet module

<span id="page-25-15"></span>**[RS\_TS\_20073]** The Timesync over CAN module shall

timestamping

information

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_00052\]](#page-91-3)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_00059\]](#page-122-2)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_00057\]](#page-121-6) [\[SWS\\_StbM\\_00407\]](#page-121-7)

[\[SWS\\_StbM\\_00051\]](#page-89-5) [\[SWS\\_StbM\\_00058\]](#page-122-1)

4

**Requirement Description Satisfied by**

horizontal interfaces

compiler dependent.

C 2012 Standard.

shall support means to secure the Time Synchronization protocol

(MCAL) may not have hard coded

above the µC Abstraction Layer (MCAL) shall not be processor and

language shall conform to the MISRA

documented according to a common

SW Modules shall be documented for a defined configuration for all supported platforms.

able to initialize variables and hardware in a separate initialization

Basic SW module shall be readable

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

service routines shall be done by the Operating System, complex drivers or

function defined in a common API in

shall provide information about their dependency from faults, signal qualities, driver demands

inside the Basic Software Modules shall be compatible with the strategy

Modules shall only import the necessary information

Modules shall use only AUTOSAR data types instead of native C data

<span id="page-26-17"></span><span id="page-26-3"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_StbM\\_00142\]](#page-147-3) **[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

5

27 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-26-4"></span>**[RS\_TS\_20074]** The Timesync over FlexRay module

<span id="page-26-5"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-26-6"></span>**[SRS\_BSW\_00006]** The source code of software modules

<span id="page-26-7"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

<span id="page-26-8"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

standard.

<span id="page-26-9"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic

<span id="page-26-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-26-11"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-26-12"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

modules

<span id="page-26-14"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a

<span id="page-26-15"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-26-2"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-26-0"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-26-16"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

types

the Basis-SW

used in the system

<span id="page-26-13"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

for human beings

<span id="page-26-10"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_00550\]](#page-120-3)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_00285\]](#page-124-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_00107\]](#page-121-5) [\[SWS\\_StbM\\_00273\]](#page-125-2)

[\[SWS\\_StbM\\_00041\]](#page-87-5) [\[SWS\\_StbM\\_00196\]](#page-92-2) [\[SWS\\_StbM\\_00197\]](#page-92-3) [\[SWS\\_StbM\\_00214\]](#page-94-2) [\[SWS\\_StbM\\_00215\]](#page-94-3) [\[SWS\\_StbM\\_00219\]](#page-96-2) [\[SWS\\_StbM\\_00220\]](#page-96-3) [\[SWS\\_StbM\\_00224\]](#page-97-2) [\[SWS\\_StbM\\_00225\]](#page-97-3) [\[SWS\\_StbM\\_00229\]](#page-98-2) [\[SWS\\_StbM\\_00230\]](#page-98-3) [\[SWS\\_StbM\\_00234\]](#page-100-0) [\[SWS\\_StbM\\_00235\]](#page-100-1) [\[SWS\\_StbM\\_00264\]](#page-103-2) [\[SWS\\_StbM\\_00268\]](#page-103-3) [\[SWS\\_StbM\\_00269\]](#page-103-4) [\[SWS\\_StbM\\_00296\]](#page-105-2) [\[SWS\\_StbM\\_00298\]](#page-105-3) [\[SWS\\_StbM\\_00327\]](#page-107-3) [\[SWS\\_StbM\\_00340\]](#page-95-2) [\[SWS\\_StbM\\_00341\]](#page-96-4) [\[SWS\\_StbM\\_00348\]](#page-109-2) [\[SWS\\_StbM\\_00349\]](#page-108-4) [\[SWS\\_StbM\\_00379\]](#page-101-4) [\[SWS\\_StbM\\_00380\]](#page-101-5) [\[SWS\\_StbM\\_00386\]](#page-104-2) [\[SWS\\_StbM\\_00391\]](#page-102-2) [\[SWS\\_StbM\\_00392\]](#page-102-3) [\[SWS\\_StbM\\_00394\]](#page-106-3) [\[SWS\\_StbM\\_00404\]](#page-107-4) [\[SWS\\_StbM\\_00405\]](#page-106-4) [\[SWS\\_StbM\\_00406\]](#page-105-4) [\[SWS\\_StbM\\_00415\]](#page-109-3) [\[SWS\\_StbM\\_00416\]](#page-110-4) [\[SWS\\_StbM\\_00444\]](#page-93-4) [\[SWS\\_StbM\\_00445\]](#page-94-4) [\[SWS\\_StbM\\_00448\]](#page-95-3) [\[SWS\\_StbM\\_00449\]](#page-95-4) [\[SWS\\_StbM\\_00451\]](#page-96-5) [\[SWS\\_StbM\\_00452\]](#page-96-6) [\[SWS\\_StbM\\_00453\]](#page-97-4) [\[SWS\\_StbM\\_00454\]](#page-98-4) [\[SWS\\_StbM\\_00455\]](#page-100-2) [\[SWS\\_StbM\\_00456\]](#page-100-3) [\[SWS\\_StbM\\_00457\]](#page-97-5) [\[SWS\\_StbM\\_00488\]](#page-111-3) [\[SWS\\_StbM\\_00489\]](#page-111-4) [\[SWS\\_StbM\\_00494\]](#page-113-3) [\[SWS\\_StbM\\_00495\]](#page-113-4) [\[SWS\\_StbM\\_00498\]](#page-114-3) [\[SWS\\_StbM\\_00499\]](#page-114-4) [\[SWS\\_StbM\\_00502\]](#page-115-4) [\[SWS\\_StbM\\_00503\]](#page-115-3) [\[SWS\\_StbM\\_00518\]](#page-116-4) [\[SWS\\_StbM\\_00519\]](#page-116-5) [\[SWS\\_StbM\\_00520\]](#page-117-2) [\[SWS\\_StbM\\_00521\]](#page-117-3) [\[SWS\\_StbM\\_00537\]](#page-104-3) [\[SWS\\_StbM\\_00544\]](#page-117-4) [\[SWS\\_StbM\\_00545\]](#page-118-2) [\[SWS\\_StbM\\_00546\]](#page-118-3) [\[SWS\\_StbM\\_00547\]](#page-119-1) [\[SWS\\_StbM\\_00548\]](#page-119-2) [\[SWS\\_StbM\\_00549\]](#page-120-2)

4

**Requirement Description Satisfied by**

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

<span id="page-27-5"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

separate the interrupt frame definition

Modules shall check passed API

from the service routine

parameters for validity

<span id="page-27-3"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-27-4"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

<span id="page-27-6"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

<span id="page-27-1"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-27-7"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-27-8"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

code

<span id="page-27-9"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

<span id="page-27-2"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

context or not

meta data

kept short

routines and functions that are running in interrupt context shall be

<span id="page-27-0"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_StbM\\_00041\]](#page-87-5)

Modules shall avoid the duplication of

specified if it is called from interrupt

provide an XML file that contains the

5

28 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[\[SWS\\_StbM\\_00058\]](#page-122-1) [\[SWS\\_StbM\\_00059\]](#page-122-2)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_00052\]](#page-91-3)

[\[SWS\\_StbM\\_00057\]](#page-121-6)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_00538\]](#page-19-4)

[\[SWS\\_StbM\\_00273\]](#page-125-2) [\[SWS\\_StbM\\_00285\]](#page-124-1)

[\[SWS\\_StbM\\_00065\]](#page-19-5) [\[SWS\\_StbM\\_00246\]](#page-19-6)

[\[SWS\\_StbM\\_00041\]](#page-87-5) [\[SWS\\_StbM\\_00094\]](#page-91-4) [\[SWS\\_StbM\\_00196\]](#page-92-2) [\[SWS\\_StbM\\_00197\]](#page-92-3) [\[SWS\\_StbM\\_00214\]](#page-94-2) [\[SWS\\_StbM\\_00215\]](#page-94-3) [\[SWS\\_StbM\\_00219\]](#page-96-2) [\[SWS\\_StbM\\_00220\]](#page-96-3) [\[SWS\\_StbM\\_00224\]](#page-97-2) [\[SWS\\_StbM\\_00225\]](#page-97-3) [\[SWS\\_StbM\\_00229\]](#page-98-2) [\[SWS\\_StbM\\_00230\]](#page-98-3) [\[SWS\\_StbM\\_00234\]](#page-100-0) [\[SWS\\_StbM\\_00235\]](#page-100-1) [\[SWS\\_StbM\\_00264\]](#page-103-2) [\[SWS\\_StbM\\_00268\]](#page-103-3) [\[SWS\\_StbM\\_00269\]](#page-103-4) [\[SWS\\_StbM\\_00296\]](#page-105-2) [\[SWS\\_StbM\\_00298\]](#page-105-3) [\[SWS\\_StbM\\_00327\]](#page-107-3) [\[SWS\\_StbM\\_00340\]](#page-95-2) [\[SWS\\_StbM\\_00341\]](#page-96-4) [\[SWS\\_StbM\\_00348\]](#page-109-2) [\[SWS\\_StbM\\_00349\]](#page-108-4) [\[SWS\\_StbM\\_00379\]](#page-101-4) [\[SWS\\_StbM\\_00380\]](#page-101-5) [\[SWS\\_StbM\\_00386\]](#page-104-2) [\[SWS\\_StbM\\_00391\]](#page-102-2) [\[SWS\\_StbM\\_00392\]](#page-102-3) [\[SWS\\_StbM\\_00394\]](#page-106-3) [\[SWS\\_StbM\\_00404\]](#page-107-4) [\[SWS\\_StbM\\_00405\]](#page-106-4) [\[SWS\\_StbM\\_00406\]](#page-105-4) [\[SWS\\_StbM\\_00415\]](#page-109-3)

5

4

<span id="page-28-1"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_StbM\\_00041\]](#page-87-5) [\[SWS\\_StbM\\_00094\]](#page-91-4)

**Requirement Description Satisfied by**

all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

instances of BSW drivers shall be in

and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be void

callback functions are allowed to

AUTOSAR Basic Software Module shall be named according the defined

specifications shall specify at least in the description which other modules

<span id="page-28-2"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_StbM\\_00041\]](#page-87-5)

configuration and conditions for

5

29 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-28-8"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-28-6"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-28-9"></span>**[SRS\_BSW\_00341]** Module documentation shall contains

even mixed

<span id="page-28-11"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-28-12"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-28-13"></span>**[SRS\_BSW\_00353]** All integer type definitions of target

header

<span id="page-28-7"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-28-5"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

they require

detecting an error

<span id="page-28-14"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-28-15"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-28-0"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-28-3"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

have parameters

<span id="page-28-4"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-28-10"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

4

[\[SWS\\_StbM\\_00416\]](#page-110-4) [\[SWS\\_StbM\\_00444\]](#page-93-4) [\[SWS\\_StbM\\_00445\]](#page-94-4) [\[SWS\\_StbM\\_00448\]](#page-95-3) [\[SWS\\_StbM\\_00449\]](#page-95-4) [\[SWS\\_StbM\\_00451\]](#page-96-5) [\[SWS\\_StbM\\_00452\]](#page-96-6) [\[SWS\\_StbM\\_00453\]](#page-97-4) [\[SWS\\_StbM\\_00454\]](#page-98-4) [\[SWS\\_StbM\\_00455\]](#page-100-2) [\[SWS\\_StbM\\_00456\]](#page-100-3) [\[SWS\\_StbM\\_00457\]](#page-97-5) [\[SWS\\_StbM\\_00488\]](#page-111-3) [\[SWS\\_StbM\\_00489\]](#page-111-4) [\[SWS\\_StbM\\_00494\]](#page-113-3) [\[SWS\\_StbM\\_00495\]](#page-113-4) [\[SWS\\_StbM\\_00498\]](#page-114-3) [\[SWS\\_StbM\\_00499\]](#page-114-4) [\[SWS\\_StbM\\_00502\]](#page-115-4) [\[SWS\\_StbM\\_00503\]](#page-115-3) [\[SWS\\_StbM\\_00518\]](#page-116-4) [\[SWS\\_StbM\\_00519\]](#page-116-5) [\[SWS\\_StbM\\_00520\]](#page-117-2) [\[SWS\\_StbM\\_00521\]](#page-117-3) [\[SWS\\_StbM\\_00537\]](#page-104-3) [\[SWS\\_StbM\\_00544\]](#page-117-4) [\[SWS\\_StbM\\_00545\]](#page-118-2) [\[SWS\\_StbM\\_00546\]](#page-118-3) [\[SWS\\_StbM\\_00547\]](#page-119-1) [\[SWS\\_StbM\\_00548\]](#page-119-2) [\[SWS\\_StbM\\_00549\]](#page-120-2) [\[SWS\\_StbM\\_00550\]](#page-120-3)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_00066\]](#page-91-5)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_00100\]](#page-92-4) [\[SWS\\_StbM\\_00121\]](#page-92-5)

[\[SWS\\_StbM\\_00052\]](#page-91-3) [\[SWS\\_StbM\\_00249\]](#page-90-5)

4

**Requirement Description Satisfied by**

achieved on object code basis in the stage after compiling and before

multiple sets of parameters after code has been loaded and started

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

instances of BSW modules shall be

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

SW-C shall report error events only after the Dem is fully operational.

information is done within the Dem

consistency of data which is shared

5

30 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

between BSW modules

initialized shall be configurable

separate segment and shall be loaded after the code

post-build configuration

<span id="page-29-3"></span>**[SRS\_BSW\_00398]** The link-time configuration is

linking

<span id="page-29-4"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located in a

<span id="page-29-5"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-29-7"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-29-2"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-29-1"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-29-8"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-29-9"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-29-10"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-29-11"></span>**[SRS\_BSW\_00417]** Software which is not part of the

<span id="page-29-12"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

<span id="page-29-13"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

<span id="page-29-0"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

implementation

<span id="page-29-6"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

[\[SWS\\_StbM\\_00273\]](#page-125-2) [\[SWS\\_StbM\\_00285\]](#page-124-1)

[\[SWS\\_StbM\\_00513\]](#page-86-3) [\[SWS\\_StbM\\_00514\]](#page-87-6)

4

<span id="page-30-0"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_StbM\\_00020\]](#page-70-1) [\[SWS\\_StbM\\_00092\]](#page-71-3)

**Requirement Description Satisfied by**

description template

documented in the BSW module

processing function(s) has to be executed in a specific order or

processing functions for read/receive and write/transmit data path

allowed to be called from task bodies provided by the BSW Scheduler

possibility to define RAM segments which are not to be initialized during

the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

software components shall be invoked by the Basis SW

<span id="page-30-11"></span>**[SRS\_BSW\_00453]** BSW Modules shall be harmonized [\[SWS\\_StbM\\_NA\\_00140\]](#page-200-1)

execute a service offered by a BSW module in different partitions

**Table 6.1: RequirementsTracing**

31 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-30-3"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and

<span id="page-30-4"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

sequence

<span id="page-30-5"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-30-6"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-30-7"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

<span id="page-30-9"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts

<span id="page-30-10"></span>**[SRS\_BSW\_00440]** The callback function invocation by

<span id="page-30-2"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-30-1"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-30-8"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-31-0"></span>**7 Functional specification**

This chapter describes the actions, which shall be performed during [StbM\\_Init](#page-91-6).

actual functionality of providing Global Time Bases to the customers.

Details of StbM initialization are considered implementation specific.

tion status timeBaseStatus shall be set to 0.c*[\(RS\\_TS\\_00003\)](#page-20-2)*

event status NotificationEvents with 0.c*[\(RS\\_TS\\_00016\)](#page-21-1)*

update counter timeBaseUpdateCounter with 0.c*[\(RS\\_TS\\_00011\)](#page-20-3)*

<span id="page-31-5"></span>**[SWS\_StbM\_00171]** dFor each Synchronized Time Base configured

not stopped/reconfigured before ECU shutdown.

[StbM\\_Init](#page-91-6) shall establish the initial state of the module to prepare the module for the

Required basic software modules for the Synchronized Time-Base Manager must be available (running) before the Synchronized Time-Base Manager accesses them.

If StbM relies on the GPT driver, assumption is, that GPT is initialized by GPT driver before [StbM\\_Init](#page-91-6). [StbM\\_Init](#page-91-6) starts the GPT timer, which is selected by [StbMLo](#page-185-1)[calTimeHardware](#page-185-1) and configured in GPT\_CH\_MODE\_CONTINUOUS mode with Gpt ChannelTickValueMax as target time. Timer overflows are counted by the notification function Gpt\_Notification for updating the Virtual Local Time. This timer is

<span id="page-31-4"></span>**[SWS\_StbM\_00170]** dOn invocation of [StbM\\_Init](#page-91-6) each configured Time Base (refer to [StbMSynchronizedTimeBase](#page-173-1)) shall be initialized with zero and its synchroniza-

<span id="page-31-7"></span>**[SWS\_StbM\_00345]** dFor each Time Base the StbM shall initialize the corresponding

<span id="page-31-6"></span>**[SWS\_StbM\_00344]** dFor each Time Base the StbM shall initialize the corresponding

• and to be stored non-volatile (i.e., [StbMStoreTimebaseNonVolatile](#page-176-1) ==

the StbM shall load the stored backup time from [NvM](#page-14-3) (refer to [\[SWS\\_StbM\\_00172\]](#page-32-2)

Immediately after loading the stored backup time from [NvM](#page-14-3), the StbM shall store a new backup time (= loaded (old) backup time + [StbMCyclicBackupInterval](#page-174-1))

32 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-31-1"></span>**7.1 Startup behavior**

<span id="page-31-2"></span>**7.1.1 Preconditions**

<span id="page-31-3"></span>**7.1.2 Initialization**

• for a Time Master

and [\[SWS\\_StbM\\_00555\]](#page-32-3)).

[STORAGE](#page-176-2)),

to [NvM](#page-14-3).

In case the restorage is not successful, the Time Base shall start with zero.c*[\(RS\\_TS\\_-](#page-20-4)*

**Note:** The further details on the [NvM](#page-14-3) handling are intentionally left open. The imple-

<span id="page-32-4"></span>**[SWS\_StbM\_00306]** dIf [StbMTimeRecordingSupport](#page-171-0) is set to TRUE, the StbM shall initialize all Block Elements of the measurement recording tables with zero.c*[\(RS\\_TS\\_-](#page-22-0)*

**Note:** For details on the measurement recording tables Synchronized Time Base Record Table and Offset Time Base Record Table refer to chapter [7.3.12.2](#page-71-2) ["](#page-71-2)

<span id="page-32-1"></span>**[SWS\_StbM\_00427]** dFor each Time Base the StbM shall initialize all of the corre-

• and to be stored non-volatile (i.e., [StbMStoreTimebaseNonVolatile](#page-176-1) ==

the StbM shall cyclically, with a cycle interval of [StbMCyclicBackupInterval](#page-174-1), store

The initial value of the backup time in the [NvM](#page-14-3) shall be set to 0.c*[\(RS\\_TS\\_00024\)](#page-22-1)*

**Rationale:** By adding the offset value [StbMCyclicBackupInterval](#page-174-1) to the current time, when storing the backup value to [NvM](#page-14-3), it is ensured that the Global Time increases (strictly) monotonously even in the case of a reset, when the backup time is restored

<span id="page-32-3"></span>**[SWS\_StbM\_00555]** dUpon a graceful shutdown, for each Synchronized Time Base

33 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

• current time of the Time Base + [StbMCyclicBackupInterval](#page-174-1).

*[00004\)](#page-20-4)*

*[00034\)](#page-22-0)*

menter could choose e.g. between

Also, block restore could be

• via callback

• or via constant.

• the ReadAll/WriteAll functionality from [NvM](#page-14-3)

[Global Time Precision Measurement Support"](#page-71-2)

<span id="page-32-0"></span>**7.2 Shutdown behavior**

• for a Time Master

[STORAGE](#page-176-2))

from [NvM](#page-14-3).

configured

a backup time to [NvM](#page-14-3).

sponding User Data bytes with 0.c*[\(RS\\_TS\\_00015\)](#page-21-2)*

<span id="page-32-2"></span>**[SWS\_StbM\_00172]** dFor each Synchronized Time Base configured

The StbM shall calculate the value of the backup time as:

• or explicit [NvM](#page-14-3)-Block configuration and synchronization

• and to be stored non-volatile (i.e., [StbMStoreTimebaseNonVolatile](#page-176-1) ==

A Global Time network contains of a Time Master and at least one Time Slave. The Time Master is distributing via Time Synchronization messages the Global Time Base to the connected Time Slaves for each Time Domain. For CAN and Ethernet, the Time Slave corrects the received Global Time Base by considering the Time Stamp at the transmitter side and the own generated receiver Time Stamp. For FlexRay, the Time

The local instance of the Time Base (derived from a HW reference clock) will be updated with the latest received valid value of the Global Time Base and runs au-

34 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Synchronization mechanism is based on the local time of the FlexRay bus.

tonomously until the next value of the Global Time Base is received.

the StbM shall store the following value as backup time to [NvM](#page-14-3):

• for a Time Master

<span id="page-33-0"></span>**7.3 Normal operation**

• current time of the Time Base

[STORAGE](#page-176-2)),

c*[\(RS\\_TS\\_00024\)](#page-22-1)*

<span id="page-33-1"></span>**7.3.1 Introduction**

<span id="page-34-3"></span>**Figure 7.1: Global Time Base Distribution**

Virtual Local Time Bases is derived from a hardware reference clock (see [Figure](#page-34-3) [7.1\)](#page-34-3).

• Ethernet freerunning counter (used for ingress and egress timestamping)

<span id="page-34-1"></span>**[SWS\_StbM\_00512]** dIf [StbMLocalTimeHardware](#page-185-1) references a Gpt Channel as local time source for a Synchronized Time Base, the StbM shall derive the Virtual Local

The elapsed timer value shall be read via Gpt\_GetTimeElapsed.c*[\(RS\\_TS\\_00008,](#page-20-5)*

<span id="page-34-2"></span>**[SWS\_StbM\_00352]** dThe StbM shall use the factor ([StbMClockPrescaler](#page-185-2)/[StbM-](#page-185-3)[ClockFrequency](#page-185-3)) to convert the time of its local hardware reference clock to the actual time of the Virtual Local Time (refer to [StbM\\_VirtualLocalTimeType](#page-90-6)), if the

35 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-34-0"></span>**7.3.1.1 Virtual Local Time**

• OS counter

• GPT counter

*[RS\\_TS\\_00002\)](#page-20-1)*

The following hardware reference clocks are supported:

Time from the value of the corresponding GPT timer.

It is possible to use different Virtual Local Time Bases in parallel.

Virtual Local Time is derived from a GPT or OsCounter (refer to [StbMLocalTime-](#page-185-1)

**Note:** Rationale is that a tick duration of the hardware reference clock does not neces-

<span id="page-35-2"></span>**[SWS\_StbM\_00515]** dIf the range of the corresponding HW reference counter is less than that of the Virtual Local Time (refer to [StbM\\_VirtualLocalTimeType](#page-90-6)), the

**Note:** Depending on the HW reference clock one way of extending the range is to

<span id="page-35-0"></span>**[SWS\_StbM\_00178]** dIf EthIf\_GlobalTimeSupport (referenced via [StbMLocal-](#page-185-1)[TimeHardware](#page-185-1), if set to EthTSynGlobalTimeDomain) is set to TRUE for a Synchronized Time Base, the StbM shall derive the current value of the Virtual Local Time (see [StbM\\_VirtualLocalTimeType](#page-90-6)) from the freerunning HW counter from the corre-

If EthIf\_GetCurrentTime returns either ETH\_UNCERTAIN or ETH\_INVALID for parameter timeQualPtr, the time value returned by EthIf\_GetCurrentTime shall be

<span id="page-35-3"></span>**[SWS\_StbM\_00539]** dIf CanIfGlobalTimeSupport (referenced via [StbMLocal-](#page-185-1)[TimeHardware](#page-185-1), if set to CanTSynGlobalTimeDomain) is set to TRUE for a Synchronized Time Base, the StbM shall derive the current value of the Virtual Local Time (see [StbM\\_VirtualLocalTimeType](#page-90-6)) from the freerunning HW counter from the cor-

If CanIf\_GetCurrentTime returns E\_NOT\_OK, the time value returned by CanIf\_-

**Note:** If CanIf\_GetCurrentTime or EthIf\_GetCurrentTime fail, this means the corresponding Virtual Local Time is not available. Hence, related Time Bases cannot be interpolated anymore. APIs for Time Bases, which depend on that Virtual Local

<span id="page-35-1"></span>**[SWS\_StbM\_00437]** d[StbM\\_GetCurrentVirtualLocalTime](#page-93-5) shall return the value

For Offset Time Bases the Virtual Local Time of the referenced Synchronized Time

If the Virtual Local Time could not be determined (e.g., the underlying hardware counter has not been activated yet), [StbM\\_GetCurrentVirtualLocalTime](#page-93-5) shall return E\_-

**Note:** [StbM\\_GetCurrentVirtualLocalTime](#page-93-5) is called by the Timesync modules

36 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

sarily have to match the resolution of the Virtual Local Time.

StbM shall extend the range accordingly.c*[\(RS\\_TS\\_00008\)](#page-20-5)*

sponding Ethernet Controller via EthIf\_GetCurrentTime.

responding CAN Controller via CanIf\_GetCurrentTime.

of the Virtual Local Time of the associated Time Base.

NOT\_OK.c*[\(RS\\_TS\\_00006,](#page-20-6) [RS\\_TS\\_00008,](#page-20-5) [RS\\_TS\\_00033\)](#page-22-2)*

with an established protection against interruptions.

GetCurrentTime shall be ignored.c*[\(RS\\_TS\\_20070,](#page-25-0) [RS\\_TS\\_00008\)](#page-20-5)*

count overflows of the HW reference clock.

ignored.c*[\(RS\\_TS\\_00008,](#page-20-5) [RS\\_TS\\_00002\)](#page-20-1)*

Time, would return E\_NOT\_OK.

Base shall be returned.

[Hardware](#page-185-1)).c*[\(RS\\_TS\\_00018\)](#page-21-3)*

<span id="page-36-0"></span>**7.3.1.2 Types of Time Bases**

**Example**:

**7.3.1.2.1 Synchronized and Offset Time Bases**

in time, e.g. after GPS time becomes available.

**7.3.1.2.2 Pure Local Time Bases**

<span id="page-36-1"></span>**7.3.1.3 Roles of the StbM**

• Global Time Master

a Time Base:

The Time Domains 0 to 15 are Synchronized Time Bases.

a Synchronized Time Base only by system wide configuration.

The Time Domains 16 to 31 are Offset Time Bases. An Offset Time Base is linked to

**Figure 7.2: Offset Time Base to Synchronized Time Base relationship**

For an Offset Time Base with Time Domain number 17 the OFFSET Timesync messages on CAN and FR always contain 17-16 = 1 in the Time Domain field. However, the underlying Synchronized Time Base could have Time Domain number 0, i.e., SYNC and FUP Timesync messages contain 0 in the Time Domain field. Another Offset Time Base with Time Domain number 18 (2 in the Time Domain field), may also be based on the underlying Synchronized Time Base 0. An Offset Time Base might have leaps

For details of Pure Local Time Bases refer to chapter [7.3.4](#page-45-0) ["Pure Local Time Bases"](#page-45-0).

Depending on its configuration the StbM may take one of the following three roles for

37 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

• Time Slave

• Time Gateway

In each role specific functionality is supported or not supported.

<span id="page-37-0"></span>**Figure 7.3: Configuration of the StbM Role per Time Base**

**Example:** In [Figure](#page-37-0) [7.3](#page-37-0) the Time Base StbMSynchronizedTimeBase1 is referenced by two Time Domains CanTSynGlobalTimeDomain 1 and FrTSynGlobal TimeDomain 1 from within a CanTSyn and a FrTSyn Timesync module, respectively.

CanTSynGlobalTimeDomain 1 is configured as a Time Master and FrTSynGlobal TimeDomain 1 as a Time Slave. This makes the StbM a Time Gateway for Time Base

If Time Base StbMSynchronizedTimeBase1 would have been referenced by only one of the Time Domains - CanTSynGlobalTimeDomain 1 or FrTSynGlobalTime

38 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

StbMSynchronizedTimeBase1.

Domain 1 - the StbM would have become a Time Master or a Time Slave for Time

**Note:** For system level representation of roles refer to figure 9.1 ("Big Picture of AU-

A Global Time Master is the system wide origin for a given Time Base. Its Time Base

<span id="page-38-1"></span>**[SWS\_StbM\_00408]** d[StbM\\_GetMasterConfig](#page-109-4) shall return the value of the configuration parameter [StbMIsSystemWideGlobalTimeMaster](#page-174-0) for the Time Base [time-](#page-109-5)[BaseId](#page-109-5). This is to check, if the StbM is configured as system wide Global Time Master

In the role of a Time Slave the StbM updates its internally maintained local Time Base based on Global Time Base values, which are provided by the corresponding Timesync

A Time Gateway in the StbM is a Time Base which is referenced by one Time Slave and one or more Time Masters. The Time Slave, which references a StbM Time Gateway receives Timesync messages on the corresponding bus and passes the received Time Base values to the StbM (refer to chapter [7.3.1](#page-33-1) ["Introduction"](#page-33-1) for the basic mechanisms). Every Time Master referencing the Time Gateway retrieves the Gateway Time Base values from the StbM and transmits those on the bus. Depending on configuration the reception on slave side can or cannot automatically trigger the transmission on

So, Timesync messages are not routed directly through an AUTOSAR Time Gateway.

The Synchronized Time-Base Manager has to interpolate the local instance of the

39 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Base StbMSynchronizedTimeBase1, respectively.

values are distributed via the network to the Time Slaves.

This is because routing delays need to be compensated.

• from the Timesync Modules (for a Time Slave) and

**7.3.1.3.1 Global Time Master**

**7.3.1.3.2 Time Slave**

**7.3.1.3.3 Time Gateway**

the master side automatically.

<span id="page-38-0"></span>**7.3.1.4 Interpolating the Global Time**

Global Time Base between the updates

• from the application (for a Time Master)

module.

for a specific Time Base.c*[\(RS\\_TS\\_00029\)](#page-22-3)*

TOSAR global time synchronization") in [\[7,](#page-16-9) TPS System Template]

Interpolation is done based on the Virtual Local Time, which is a local time reference derived from some kind of HW counter (refer to [StbMLocalTimeClock](#page-185-4)). Interpolation

• r: optional Rate and Offset-By-Rate correction - if not used set to 1 for Synchro-

For every Time Base there are multiple Time Tuples but there is only one Time Tuple which is used to interpolate the local instance of the Time Base. This Time Tuple is

• for a Time Slave or Time Gateway: how is it received and processed by the Timesync Modules and how it was transmitted by the Timesync Modules of the

Regarding the interpolation by the StbM it is obvious that the precision depends in

If requesting a Global Time by the application would always lead to an update of the Main Tuple, the frequency of those requests would influence the precision due to the aforementioned rounding effects as well. It is therefore necessary to ensure that up-

The Main Time Tuple shall be updated however in accordance with

• a new Global Time or a new Rate Correction value is set by the application

• every time a Global Time value is requested by [StbM\\_GetCurrentTime](#page-92-6)

Once a new Time Tuple (denoted as **Rx Time Tuple** [TGRx;TVRx]) is obtained from a Timesync Module (i.e., after reception of Timesync message(s)), and which is then

40 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

addition on rounding effects and the granularity of the HW counters.

dates of the Main Time Tuple don't happen unnecessarily often.

• a new Time Tuple is obtained from a Timesync Module

• on every invocation of [StbM\\_MainFunction](#page-121-8)

The precision of a Time Base depends on the handling of the Main Time Tuple:

• TL: Current value of the local instance of the Global Time

• TGSync: Global Time value (part of the Main Time Tuple)

• TVSync: Virtual Local Time value (part of the Main Time Tuple)

• TV: Current value of the Virtual Local Time

TGSync and TVSync form the **Main Time Tuple**.

• when and how is it interpolated by the StbM

Time Master and Time Gateways

denoted as the Main Time Tuple.

[\[SWS\\_StbM\\_00433\]](#page-41-2), when, e.g.

The Main Time Tuple shall not be updated:

nized Time Bases and 0 for Offset Time Bases

is done in principle according to the formula

TL = TGSync + (TV - TVSync) \* r

With

updated to become the Updated Rx Time Tuple, the StbM determines a Time Tuple (denoted as **Synclocal Time Tuple** [TLSync;TVSync]) of the local instance of the Global Time by using the Virtual Local Time of the Updated Rx Time Tuple as reference (i.e.,

<span id="page-40-0"></span>**Figure 7.4: Example for Rx Time Tuple (sent by EthTSyn) processing**

In case of actually performing Offset Correction By Rate Adaption (i.e., the mechanism is enabled and the prerequisites are fulfilled), the Main Time Tuple is not overwritten by the Updated Rx Time Tuple, instead the Main Time Tuple is overwritten by the Synclocal

The Main Time Tuple can be updated if a certain time has elapsed since the last update

The Main Time Tuple [TGSync;TVSync] is managed by the StbM. Each time TGSync is

Below the application, in the BSW, the Time of a Time Base is always managed via the

• Timesync Modules obtain the Global Time to transmit as a Time Tuple

Tuple by adding the current value of the Virtual Local Time

It is essential to always adhere to the integrity of the Time Tuple.

• Timesync Modules provide the received Global Time in form of a Time Tuple to

• A Global Time value set by the application is immediately extended to a Time

41 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Otherwise, the Main Time Tuple is overwritten by the Updated Rx Time Tuple.

TV = TVURx). Refer to [Figure](#page-40-0) [7.4](#page-40-0) for an example.

Time Tuple of the local instance of the Global Time.

updated, TVSync has to be updated as well and vice versa.

(refer to [\[SWS\\_StbM\\_00433\]](#page-41-2)).

Time Tuple structure:

the StbM

<span id="page-41-2"></span>**[SWS\_StbM\_00433]** dThe Main Time Tuple shall only be updated

than 3s.c*[\(RS\\_TS\\_00008,](#page-20-5) [RS\\_TS\\_00002\)](#page-20-1)*

accumulation of rounding errors.

<span id="page-41-0"></span>**7.3.2 Synchronized Time Bases**

[TimeClock](#page-185-4)).c*[\(RS\\_TS\\_00008,](#page-20-5) [RS\\_TS\\_00002\)](#page-20-1)*

setting of [StbMStoreTimebaseNonVolatile](#page-176-1)).

either set to 0 or to the value restored from [NvM](#page-14-3).

*[\(RS\\_TS\\_00005,](#page-20-7) [RS\\_TS\\_00006,](#page-20-6) [RS\\_TS\\_00014\)](#page-21-4)*

related hardware counter was not yet activated.

*[RS\\_TS\\_00014\)](#page-21-4)*

• after setting a new Global Time or a new Rate Correction value by the application

• after obtaining a Rx Time Tuple (i.e., a new Time Tuple) from a Timesync Module

• after the Offset Correction By Rate Adaption interval (see [\[SWS\\_StbM\\_00353\]](#page-59-1))

However, the Main Time Tuple may be updated if there has been no update for more

**Note:** The 3s interval is derived from the value range of 32 bit results (e.g., when calculating the Virtual Local Time difference, i.e., 4.29 sec) with some safety margin. This is to prevent too frequent updates of the Main Time Tuple, which would lead to

<span id="page-41-1"></span>**[SWS\_StbM\_00180]** dAfter initialization the StbM shall maintain the Local Time of each Time Base autonomously via a hardware reference clock (referenced by [StbMLocal-](#page-185-4)

**Note:** While no Global Time Base value has yet been set/received ([GLOBAL\\_TIME\\_-](#page-148-2) [BASE](#page-148-2) bit is not yet set), the StbM shall maintain the Local Time of each Time Base (i.e., progress the time) starting at the value restored from [NvM](#page-14-3) or at value 0 (depending on

**Note:** Progressing the time means that the Virtual Local Time as part of the Main Time Tuple needs to be retrieved once the Global Time part of the Main Time Tuple was

<span id="page-41-3"></span>**[SWS\_StbM\_00173]** dFor Time Bases 0 to 15 [StbM\\_GetCurrentTime](#page-92-6) shall return for the requested Time Base the current Time Tuple [TL; TV], the related Status and the User Data, where TL is the current value of the local instance of the Time Base as calculated by [\[SWS\\_StbM\\_00355\]](#page-57-0).c*[\(RS\\_TS\\_00005,](#page-20-7) [RS\\_TS\\_00006,](#page-20-6) [RS\\_TS\\_00014\)](#page-21-4)*

<span id="page-41-4"></span>**[SWS\_StbM\_00434]** dFor Time Domains 0 to 15 [StbM\\_GetCurrentTime](#page-92-6) shall return E\_NOT\_OK if the value of the associated Virtual Local Time could not be retrieved.c

**Note:** Retrieving a Virtual Local Time value may fail for several reasons, e.g., if the

<span id="page-41-5"></span>**[SWS\_StbM\_00436]** dAlthough [StbM\\_GetCurrentTime](#page-92-6) calculates and returns a new Time Tuple [TL; TV], this tuple shall only replace the Main Time Tuple if the requirements as specified in [\[SWS\\_StbM\\_00433\]](#page-41-2) are met.c*[\(RS\\_TS\\_00005,](#page-20-7) [RS\\_TS\\_00006,](#page-20-6)*

42 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Note:** Prohibiting the update of the Main Time Tuple after e.g. every invocation of [StbM\\_GetCurrentTime](#page-92-6) prevents worsening the precision of the requested Time

<span id="page-42-2"></span>**[SWS\_StbM\_00342]** dOn a valid invocation of [StbM\\_SetGlobalTime](#page-94-5) or [StbM\\_Up](#page-95-5)[dateGlobalTime](#page-95-5) the StbM shall update the Main Time Tuple of the corresponding

Within the functions [StbM\\_SetGlobalTime](#page-94-5) and [StbM\\_UpdateGlobalTime](#page-95-5) the StbM shall retrieve the value of the Virtual Local Time (as part of the Local Time tuple) **as soon as possible** in order to improve precision of the Time Base.c*[\(RS\\_TS\\_00010,](#page-20-8)*

**Note:** In order to improve precision further it may be beneficial for applications to call

<span id="page-42-4"></span>**[SWS\_StbM\_00516]** dOn invocation of [StbM\\_SetBusProtocolParam](#page-116-6) for a Time Master of Time Bases 0 to 15, the StbM shall forward the values provided in argu-

• member [protocolType](#page-163-4) of argument [protocolParam](#page-116-7) is not set to [STBM\\_-](#page-163-5)

<span id="page-42-3"></span>**[SWS\_StbM\_00529]** dFor Time Bases 0 to 15 each invocation of [StbM\\_BusSetGlob-](#page-99-4)

2. Calculate the time interval TFRD = TVRx - TVSync based on the Local Virtual Time value of the Rx Time Tuple (TVRx) as provided by the member [virtualLocal-](#page-150-4)

3. Apply the current rate value of the Synchronized Time Base r = rrc to the time

4. Add the rate corrected interval r\*TFRD to the Global Time of the Rx Time Tuple (TGRx) as provided by member the [globalTime](#page-150-5) of input parameter [timeTu-](#page-99-5)

43 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[StbM\\_SetGlobalTime](#page-94-5) or [StbM\\_UpdateGlobalTime](#page-95-5) with locked interrupts.

ment [protocolParam](#page-116-7) by calling EthTSyn\_SetProtocolParam.

• the corresponding Time Base is not mapped to Ethernet or

[alTime](#page-99-4) shall update the Rx Time Tuple [TGRx; TVRx] as follows:

1. Retrieve the current Virtual Local Time value as TVSync

[Time](#page-150-4) of input parameter [timeTuplePtr](#page-99-5).

[StbM\\_SetBusProtocolParam](#page-116-6) shall return E\_NOT\_OK.c*[\(RS\\_TS\\_20069\)](#page-25-1)*

Base due to rounding errors.

<span id="page-42-0"></span>**7.3.2.1 Global Time Master**

[TIMESYNC\\_ETHERNET](#page-163-5)

<span id="page-42-1"></span>**7.3.2.2 Time Slave**

interval TFRD

[plePtr](#page-99-5)

Synchronized Time Base.

*[RS\\_TS\\_00002\)](#page-20-1)*

If

The resulting Time Tuple [TGRx + r\*TFRD; TVSync] is denoted as Updated Rx Time Tuple [TGURx; TVURx] of the Synchronized Time Base.c*[\(RS\\_TS\\_00007,](#page-20-9) [RS\\_TS\\_00009\)](#page-20-10)*

**Note:** [Figure](#page-40-0) [7.4](#page-40-0) illustrates the sequence of actions how a Time Slave calculates the

<span id="page-43-1"></span>**[SWS\_StbM\_00179]** dFor Time Bases 0 to 15 each invocation of [StbM\\_BusSetGlob](#page-99-4)[alTime](#page-99-4) shall update the corresponding Main Time Tuple and set the User Data and

**Note:** To update the Main Time Tuple does not mean to automatically overwrite the

<span id="page-43-2"></span>**[SWS\_StbM\_00438]** dThe StbM shall determine for Time Bases 0 to 15 on each invocation of [StbM\\_BusSetGlobalTime](#page-99-4) the Synclocal Time Tuple [TLSync;TVSync] by using the value of the Virtual Local Time of the Updated Rx Time Tuple as reference (i.e., TVRx is used for TV when calculating TL in [\[SWS\\_StbM\\_00355\]](#page-57-0)). The Synclocal Time Tuple shall be determined using the Main Time Tuple before the Main Time Tuple

<span id="page-43-5"></span>**[SWS\_StbM\_00517]** dOn invocation of [StbM\\_GetBusProtocolParam](#page-116-8) for Time Bases 0 to 15, the StbM shall read the structure values referenced by argument [pro](#page-116-9)[tocolParam](#page-116-9) by calling EthTSyn\_GetProtocolParam, if member [protocolType](#page-163-4)

• member [protocolType](#page-163-4) of argument [protocolParam](#page-116-9) is not set to [STBM\\_-](#page-163-5)

An Offset Time Base only exists in combination with its underlying Synchronized Time

The **Absolute Time** value of an Offset Time Base is given by adding the **Offset Time** value of an Offset Time Base to the time value of the underlying Synchronized Time

<span id="page-43-3"></span>**[SWS\_StbM\_00191]** d[StbM\\_SetOffset](#page-97-6) and [StbM\\_GetOffset](#page-98-5) shall only accept Offset Time Bases with a [timeBaseId](#page-97-7) 16 to 31.c*[\(RS\\_TS\\_00012,](#page-21-5) [RS\\_TS\\_00013\)](#page-21-6)*

<span id="page-43-4"></span>**[SWS\_StbM\_00177]** dFor Time Bases 16 to 31 [StbM\\_GetCurrentTime](#page-92-6) shall return for the requested Time Base the current Time Tuple [TLabs, TV], the related Status and the User Data, where TLabs is the absolute time value calculated by adding the Offset

44 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

the Time Base Status accordingly.c*[\(RS\\_TS\\_00007,](#page-20-9) [RS\\_TS\\_00009\)](#page-20-10)*

of argument [protocolParam](#page-116-9) is set to [STBM\\_TIMESYNC\\_ETHERNET](#page-163-5).

• the corresponding Time Base is not mapped to Ethernet or

[StbM\\_GetBusProtocolParam](#page-116-8) shall return E\_NOT\_OK.c*[\(RS\\_TS\\_20069\)](#page-25-1)*

Updated Rx Time Tuple [TGURx; TVURx].

Main Time Tuple with the Updated Rx Time Tuple.

itself is updated.c*[\(RS\\_TS\\_00007,](#page-20-9) [RS\\_TS\\_00009\)](#page-20-10)*

[TIMESYNC\\_ETHERNET](#page-163-5)

<span id="page-43-0"></span>**7.3.3 Offset Time Bases**

If

Base.

Base.

Value of the Offset Time Base to the current value TL of the underlying Synchronized

<span id="page-44-3"></span>**[SWS\_StbM\_00190]** dEach valid invocation of [StbM\\_SetOffset](#page-97-6) shall update the Main Time Tuple of the corresponding Offset Time Base. The Offset Time value and

<span id="page-44-4"></span>**[SWS\_StbM\_00192]** dEach invocation of [StbM\\_GetOffset](#page-98-5) shall return the Offset Time value and the User Data of the corresponding Offset Time Base.c*[\(RS\\_TS\\_00013,](#page-21-6)*

<span id="page-44-5"></span>**[SWS\_StbM\_00304]** dOn invocation of [StbM\\_SetGlobalTime](#page-94-5) or [StbM\\_Update-](#page-95-5)[GlobalTime](#page-95-5) for Time Bases 16 to 31 the StbM shall check the [GLOBAL\\_TIME\\_BASE](#page-148-2) bit within timeBaseStatus of the underlying Synchronized Time Base and shall re-

1. the StbM shall calculate the Offset Time by obtaining the actual Time Base value of the underlying Synchronized Time Base and subtract that from the Absolute Time value which is passed by [StbM\\_SetGlobalTime](#page-94-5) or [StbM\\_UpdateGlob-](#page-95-5)

2. (a) if the calculated Offset Time value is equal or greater than zero, the StbM

shall update the corresponding Offset Time Base with the calculated Offset Time value and the User Data that was passed by [StbM\\_SetGlobalTime](#page-94-5)

(b) otherwise (calculated Offset Time value is less than zero) the StbM shall return E\_NOT\_OK via [StbM\\_SetGlobalTime](#page-94-5) or [StbM\\_UpdateGlobal-](#page-95-5)

<span id="page-44-2"></span>**[SWS\_StbM\_00528]** dFor Time Bases 16 to 31 each invocation of [StbM\\_BusSet-](#page-99-4)

2. Calculate the time interval TFRD = TVRx - TVSync based on the Local Virtual Time value of the Rx Time Tuple (TVRx) as provided by the member [virtualLocal-](#page-150-4)

45 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[GlobalTime](#page-99-4) shall update the Rx Time Tuple [TGRx; TVRx] as follows:

1. Retrieve the current Virtual Local Time value as TVSync

[Time](#page-150-4) of the input parameter [timeTuplePtr](#page-99-5)

Time Base referenced via [StbMOffsetTimeBase](#page-178-0).c*[\(RS\\_TS\\_00013\)](#page-21-6)*

the User Data shall be set accordingly.c*[\(RS\\_TS\\_00013,](#page-21-6) [RS\\_TS\\_00015\)](#page-21-2)*

<span id="page-44-0"></span>**7.3.3.1 Global Time Master**

turn E\_NOT\_OK if is not set.

[alTime](#page-95-5)

c*[\(RS\\_TS\\_00013\)](#page-21-6)*

<span id="page-44-1"></span>**7.3.3.2 Time Slave**

If the [GLOBAL\\_TIME\\_BASE](#page-148-2) bit is set:

or [StbM\\_UpdateGlobalTime](#page-95-5),

[Time](#page-95-5), respectively.

*[RS\\_TS\\_00014\)](#page-21-4)*

3. Apply the current rate value of the Offset Time Base r = (rorc - 1) to the time

4. Add the rate corrected interval r\*TFRD to the Global Time of the Rx Time Tuple (TGRx) as provided by the member [globalTime](#page-150-5) of the input parameter [time-](#page-99-5)

The resulting Time Tuple [TGRx + r\*TFRD; TVSync] is denoted as Updated Rx Time Tuple

**Note:** [Figure](#page-40-0) [7.4](#page-40-0) illustrates the sequence of actions how a Time Slave calculates the

**Note:** The calculation of the Updated Rx Time Tuple [TGURx; TVURx] ensures, that the delay between the ingress of the SYNC/OFS Message and the actual processing in

<span id="page-45-2"></span>**[SWS\_StbM\_00393]** dFor Time Bases 16 to 31 each invocation of [StbM\\_BusSet-](#page-99-4)[GlobalTime](#page-99-4) shall update the corresponding Main Time Tuple and set the User Data

**Note:** To update the Main Time Tuple does not mean to automatically overwrite the

<span id="page-45-3"></span>**[SWS\_StbM\_00439]** dThe StbM shall determine for Time Bases 16 to 31 on each invocation of [StbM\\_BusSetGlobalTime](#page-99-4) the Synclocal Time Tuple [TLSync;TVSync] by using the value of the Virtual Local Time of the Updated Rx Time Tuple as reference (i.e., TVRx is used for TV when calculating TL in [\[SWS\\_StbM\\_00355\]](#page-57-0)). The Synclocal Time Tuple shall be determined using the Main Time Tuple before the Main Time Tuple

A Pure Local Time Base will only locally be set and read. A Pure Local Time Base behaves like a Synchronized Time Base since it progresses in time, however it is not synchronized via Timesync modules. So, only a subset of APIs is supported by Pure Local Time Base. Pure Local Time Bases behaving like an Offset Time Bases are not

<span id="page-45-1"></span>**[SWS\_StbM\_00413]** dAfter initialization the StbM shall maintain the Time of each Pure Local Time Base autonomously via a hardware reference clock (referenced by [StbM-](#page-185-4)

**Note:** While no Time Base value has yet been set ([GLOBAL\\_TIME\\_BASE](#page-148-2) bit is not yet set), the StbM shall maintain the time value of each Pure Local Time Base (i.e.,

46 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

the StbM is rate corrected. Otherwise, precision could be significantly impaired.

and the Time Base Status accordingly.c*[\(RS\\_TS\\_00007,](#page-20-9) [RS\\_TS\\_00009\)](#page-20-10)*

[TGURx; TVURx] of the Offset Time Base.c*[\(RS\\_TS\\_00007,](#page-20-9) [RS\\_TS\\_00009\)](#page-20-10)*

interval TFRD

[TuplePtr](#page-99-5)

Updated Rx Time Tuple [TGURx; TVURx].

Main Time Tuple with the Updated Rx Time Tuple.

is updated.c*[\(RS\\_TS\\_00007,](#page-20-9) [RS\\_TS\\_00009\)](#page-20-10)*

[LocalTimeClock](#page-185-4)).c*[\(RS\\_TS\\_00008,](#page-20-5) [RS\\_TS\\_00002\)](#page-20-1)*

progress the time) starting at the value 0.

<span id="page-45-0"></span>**7.3.4 Pure Local Time Bases**

supported.

1: Timeout occurred for Offset or for referenced Synchronized

1: Local Offset or referenced Synchronized Time Base updates are based on a Time Gateway below the Global Time Master

on Local Time Base reference clock only (never synchronized

1: Local Offset and referenced Synchronized Time Base have been synchronized with Global Time Base at least once

1: Leap into the future within the received time for the Offset or referenced Synchronized Time Base exceeds a configured

1: Leap into the past within the received time for the Offset or referenced Synchronized Time Base exceeds a configured

synchronuous to Global Offset Time Master

and referenced Synchronized Time Base

and referenced Synchronized Time Base

<span id="page-46-4"></span>**[SWS\_StbM\_00398]** dFor Pure Local Time Bases [StbM\\_GetCurrentTime](#page-92-6) shall return the User Data as set by [StbM\\_SetGlobalTime](#page-94-5), [StbM\\_UpdateGlobalTime](#page-95-5) or

<span id="page-46-3"></span>**[SWS\_StbM\_00399]** dFor Pure Local Time Bases all bits of the Time Base status time

[GLOBAL\\_TIME\\_BASE](#page-148-2) shall be set to 1, by a valid invocation of [StbM\\_SetGlobalTime](#page-94-5) or [StbM\\_UpdateGlobalTime](#page-95-5) and only set to 0 by [StbM\\_Init](#page-91-6).c*[\(RS\\_TS\\_00009\)](#page-20-10)*

<span id="page-46-1"></span>**[SWS\_StbM\_00261]** dFor Offset Time Bases [StbM\\_GetCurrentTime](#page-92-6) shall derive the status timeBaseStatus to be returned with the actual time value as follows from the status of the actual Offset Time Base and the Synchronized Time Base (referenced

[TIMEOUT](#page-148-3) Bit 0 (LSB) 0: No Timeout occurred - neither for Offset nor for referenced Synchronized Time Base

[SYNC\\_TO\\_GATEWAY](#page-148-4) Bit 2 0: Local Offset and referenced Synchronized Time Base is

[GLOBAL\\_TIME\\_BASE](#page-148-2) Bit 3 0: Local Offset or referenced Synchronized Time Base are based

with Global Time Base)

[TIMELEAP\\_FUTURE](#page-148-5) Bit 4 0: No leap into the future within the received time for the Offset

[TIMELEAP\\_PAST](#page-148-6) Bit 5 0: No leap into the past within the received time for the Offset

**Table 7.1: Synchronization States**

<span id="page-46-2"></span>**[SWS\_StbM\_00262]** dFor Synchronized Time Bases [StbM\\_GetTimeBaseStatus](#page-103-5)

47 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Time Base

threshold

threshold

Reserved Bit 1 Always 0 (reserved for future usage)

[StbM\\_SetUserData](#page-96-7) by the Pure Local Time Master.c*[\(RS\\_TS\\_00015\)](#page-21-2)*

BaseStatus shall be set to 0, except for bit [GLOBAL\\_TIME\\_BASE](#page-148-2).

<span id="page-46-0"></span>**7.3.5 Synchronization State**

c*[\(RS\\_TS\\_00005\)](#page-20-7)*

shall return

via parameter [StbMOffsetTimeBase](#page-178-0)):

**Bit Name Bit Description Position**

• the status of the corresponding Synchronized Time Base via [syncTimeBaseS-](#page-103-6)

• the status of the corresponding Offset Time Base via [offsetTimeBaseStatus](#page-103-7)

• the status of the related Synchronized Time Base (referenced by [StbMOffset-](#page-178-0)

• the status of the corresponding Time Base (refer to [\[SWS\\_StbM\\_00399\]](#page-46-3)) via

<span id="page-47-2"></span>**[SWS\_StbM\_00181]** dOn a valid invocation of [StbM\\_SetGlobalTime](#page-94-5), [StbM\\_Up](#page-95-5)[dateGlobalTime](#page-95-5), or [StbM\\_SetOffset](#page-97-6) the StbM shall set the [GLOBAL\\_TIME\\_BASE](#page-148-2) bit within timeBaseStatus of the corresponding Time Base and shall clear all other

Usually, a Time Slave starts its local Time Base from 0. So, after initialization the 1st check against [StbMTimeLeapFutureThreshold](#page-177-0) / [StbMTimeLeapPastThresh](#page-177-1)[old](#page-177-1) would most likely always fail and the [TIMELEAP\\_FUTURE](#page-148-5) / [TIMELEAP\\_PAST](#page-148-6) bit would be always set. To avoid this, threshold monitoring will start only after a first valid

<span id="page-47-3"></span>**[SWS\_StbM\_00182]** dFor Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of [StbM\\_BusSetGlobal-](#page-99-4)[Time](#page-99-4) shall check, if the Global Time difference between the Updated Received Time (i.e., the updated Time Base value) and the Synclocal Time (i.e., the current Time Base value) exceeds the configured threshold of [StbMTimeLeapFutureThreshold](#page-177-0), i.e., TGRx - TLSync > [StbMTimeLeapFutureThreshold](#page-177-0), if at least one Time Base value

48 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[tatus](#page-103-6) and

and

• 0 via [offsetTimeBaseStatus](#page-103-7)

[syncTimeBaseStatus](#page-103-6) and

• 0 via [offsetTimeBaseStatus](#page-103-7)

c*[\(RS\\_TS\\_00005,](#page-20-7) [RS\\_TS\\_00021\)](#page-21-7)*

<span id="page-47-0"></span>**7.3.5.1 Global Time Master**

bits.c*[\(RS\\_TS\\_00009\)](#page-20-10)*

<span id="page-47-1"></span>**7.3.5.2 Time Slaves**

With:

Time Base value has been received.

has been successfully received before.

• TLSync = Global Time part of the Synclocal Time Tuple

For Offset Time Bases [StbM\\_GetTimeBaseStatus](#page-103-5) shall return

For Pure Local Time Bases [StbM\\_GetTimeBaseStatus](#page-103-5) shall return

[TimeBase](#page-178-0) ) via [syncTimeBaseStatus](#page-103-6).

• TGRx = Global Time part of the Updated Rx Time Tuple

A threshold of 0 shall deactivate this check.c*[\(RS\\_TS\\_00009\)](#page-20-10)*

• TLSync = Global Time part of the Synclocal Time Tuple

• TGRx = Global Time part of the Updated Rx Time Tuple

A threshold of 0 shall deactivate this check.c*[\(RS\\_TS\\_00009\)](#page-20-10)*

[TimeLeapPastThreshold](#page-177-1) have not yet happened.

Slaves continues operating while a Time Master performs a restart.

of [StbM\\_BusSetGlobalTime](#page-99-4) for the corresponding Time Base.

timeBaseStatus of the Time Base.

timeBaseStatus of the Time Base.

successfully received before.

timeBaseStatus of the Time Base.

BaseStatus of the Time Base.

With:

With

In case the threshold is exceeded the StbM shall set the [TIMELEAP\\_FUTURE](#page-148-5) bit within

If the next [StbMClearTimeleapCount](#page-173-2) updates are within the threshold of [StbM-](#page-177-0)[TimeLeapFutureThreshold](#page-177-0) the StbM shall clear the [TIMELEAP\\_FUTURE](#page-148-5) bit within

<span id="page-48-0"></span>**[SWS\_StbM\_00305]** dFor Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of [StbM\\_BusSetGlobal-](#page-99-4)[Time](#page-99-4) shall check, if the Global Time difference between the Synclocal Time (i.e., the current Time Base value) and the Received Time (i.e., the updated Time Base value) exceeds the configured threshold of [StbMTimeLeapPastThreshold](#page-177-1), i.e., TLSync - TGRx > [StbMTimeLeapPastThreshold](#page-177-1), if at least one Time Base value has been

In case the threshold is exceeded the StbM shall set the [TIMELEAP\\_PAST](#page-148-6) bit within

If the next [StbMClearTimeleapCount](#page-173-2) updates are within the threshold of [StbM-](#page-177-1)[TimeLeapPastThreshold](#page-177-1) the StbM shall clear the [TIMELEAP\\_PAST](#page-148-6) bit within time

**Note:** After a longer timeout a time leap is likely to be detected (either [StbMTime-](#page-177-0)[LeapFutureThreshold](#page-177-0) or [StbMTimeLeapPastThreshold](#page-177-1) is exceeded), although the time drift was within the acceptable range. A time leap could also occur if a Time

Additional measures could be taken on application level to cope with those situations.

**Note:** If set, a [TIMELEAP\\_FUTURE](#page-148-5)/[TIMELEAP\\_PAST](#page-148-6) bit remains set while a timeout is active (i.e., while the [TIMEOUT](#page-148-3) bit is set) and also beyond, if [StbMClearTimeleap-](#page-173-2)[Count](#page-173-2) updates within the threshold of [StbMTimeLeapFutureThreshold](#page-177-0)/[StbM-](#page-177-1)

<span id="page-48-1"></span>**[SWS\_StbM\_00425]** dFor Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway [StbM\\_GetTimeLeap](#page-102-4)() shall return the Global Time difference between the Updated Received Time and the Synclocal Time, i.e., TGRx - TLSync, which is calculated upon each, except the very first, valid invocation

49 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

• TLSync = Global Time part of the Synclocal Time Tuple

• TGRx = Global Time part of the Updated Rx Time Tuple

[StbM\\_TimeDiffType](#page-150-6)).

[StbM\\_BusSetGlobalTime](#page-99-4).

the Time Base.

*[00025,](#page-22-4) [RS\\_TS\\_00009\)](#page-20-10)*

[StbM\\_MainFunction](#page-121-8)

• either based on the Virtual Local Time

• or by counting the main function calls

[\[SWS\\_StbM\\_00183\]](#page-49-0)).c*[\(RS\\_TS\\_00025,](#page-22-4) [RS\\_TS\\_00009\)](#page-20-10)*

passed to [StbM\\_BusSetGlobalTime](#page-99-4).c*[\(RS\\_TS\\_00009\)](#page-20-10)*

Base. Once set, the bit is never cleared.c*[\(RS\\_TS\\_00009\)](#page-20-10)*

c*[\(RS\\_TS\\_00025,](#page-22-4) [RS\\_TS\\_00009\)](#page-20-10)*

If the calculated time difference exceeds the value range of the [timeJump](#page-102-5) parameter of [StbM\\_GetTimeLeap](#page-102-4) the returned time difference shall be limited to either the maximum negative or the maximum positive value of the type of [timeJump](#page-102-5) (refer to

[StbM\\_GetTimeLeap](#page-102-4) shall return E\_NOT\_OK until the second valid invocation of [StbM\\_BusSetGlobalTime](#page-99-4) for the corresponding Time Base.c*[\(RS\\_TS\\_00009\)](#page-20-10)*

<span id="page-49-0"></span>**[SWS\_StbM\_00183]** dFor Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, the StbM shall observe the timeout [StbMSyncLossTimeout](#page-177-2). The timeout shall be measured from last invocation of

If the timeout occurs, the StbM shall set the [TIMEOUT](#page-148-3) bit within timeBaseStatus of

An invocation of [StbM\\_BusSetGlobalTime](#page-99-4) shall clear the [TIMEOUT](#page-148-3) bit.c*[\(RS\\_TS\\_-](#page-22-4)*

<span id="page-49-4"></span>**[SWS\_StbM\_00540]** dThe StbM shall check for a timeout of a Time Base within

<span id="page-49-3"></span>**[SWS\_StbM\_00187]** dFor Synchronized and Offset Time Bases for which the StbM is configured as Time Gateway, the StbM shall set the [SYNC\\_TO\\_GATEWAY](#page-148-4) bit within timeBaseStatus of the Time Base when a timeout occurs (refer to

<span id="page-49-1"></span>**[SWS\_StbM\_00184]** dEvery invocation of [StbM\\_BusSetGlobalTime](#page-99-4) shall set the [SYNC\\_TO\\_GATEWAY](#page-148-4) bit within timeBaseStatus of the Time Base to the value of the [SYNC\\_TO\\_GATEWAY](#page-148-4) bit within [timeBaseStatus](#page-150-7) of the [timeTuplePtr](#page-99-5) argument

<span id="page-49-2"></span>**[SWS\_StbM\_00185]** dFor Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of [StbM\\_BusSetGlob](#page-99-4)[alTime](#page-99-4) shall set the [GLOBAL\\_TIME\\_BASE](#page-148-2) bit within timeBaseStatus of the Time

50 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

All Timesync Modules are working independently of the StbM regarding the handling of the bus-specific Time Synchronization protocol (i.e., autonomous transmission of

Nevertheless it is necessary, that the StbM provides an interface, based on a time-BaseUpdateCounter, to allow the Timesync Modules to detect, if a Time Base has been updated or not and thus may perform an immediate transmission of Timesync

[StbM\\_GetTimeBaseUpdateCounter](#page-108-5) allows the Timesync Modules to detect, whether a Time Base should be transmitted immediately in the subsequent <Bus>

<span id="page-50-4"></span>**[SWS\_StbM\_00414]** d[StbM\\_GetTimeBaseUpdateCounter](#page-108-5) shall return the value of the timeBaseUpdateCounter of the corresponding Time Base.c*[\(RS\\_TS\\_00011\)](#page-20-3)*

<span id="page-50-3"></span>**[SWS\_StbM\_00351]** dFor Synchronized and Offset Time Bases, the timeBaseUpdateCounter of a Time Base shall have the value range 0 to 255.c*[\(RS\\_TS\\_00011\)](#page-20-3)*

• For Synchronized and Offset Time Bases on a valid invocation of [StbM\\_Set-](#page-94-5)[GlobalTime](#page-94-5), [StbM\\_BusSetGlobalTime](#page-99-4), or [StbM\\_TriggerTimeTrans-](#page-108-6)

the StbM shall increment the timeBaseUpdateCounter of the corresponding Time

**Note:** For Offset Time Bases the term "corresponding Time Base" refers to the Offset

**Note:** [StbM\\_UpdateGlobalTime](#page-95-5) can be used instead of [StbM\\_SetGlobalTime](#page-94-5), if the StbM shall not increment the timeBaseUpdateCounter of the corresponding

User Data is part of each Global Time Base. User Data is set by the Global Time

User Data can be used to characterize the Time Base, e.g., regarding the quality of the

User Data consists of up to three bytes. Due to the frame format of various Timesync messages it is not possible to transmit all three bytes on every bus system. It is the

51 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Master of each Time Base and distributed as part of the Timesync messages.

underlying clock source or regarding the progress of time.

At 255 the timeBaseUpdateCounter shall wrap around to 0.c*[\(RS\\_TS\\_00011\)](#page-20-3)*

• for Offset Time Bases on a valid invocation of [StbM\\_SetOffset](#page-97-6),

Time Base only and not to the underlying Synchronized Time Base.

<span id="page-50-0"></span>**7.3.6 Immediate Time Synchronization**

messages, e.g. to speed up re-synchronization.

Timesync messages on the bus).

TSyn\_MainFunction cycle.

<span id="page-50-2"></span>**[SWS\_StbM\_00350]** d

[mission](#page-108-6) and

Base by 1 (one).

Time Base.

<span id="page-50-1"></span>**7.3.7 User Data**

responsibility of the system designer to only use those User Data bytes that can be

<span id="page-51-2"></span>**[SWS\_StbM\_00381]** dAll functions that are setting User Data shall only set as many User Data bytes as defined within the [userDataLength](#page-152-4) element of the [StbM\\_User-](#page-152-5)

If [userDataLength](#page-152-4) is equal to 0, no User Data bytes shall be set. User Data bytes

The Synchronized Time-Base Manager provides the ability for Time Slaves to perform

Rate Correction detects and eliminates rate deviations of local instances of Time Bases. Rate Correction determines the rate deviation in the scope of a measurement. This rate deviation is used as correction factor which the StbM uses to correct the Time Base's time whenever it is determined (e.g., in the scope of [StbM\\_GetCurrentTime](#page-92-6)).

**Note:** Applying rate correction is inaccurate for short intervals (and for small rate devi-

52 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

that are not set shall remain at their previous value.c*[\(RS\\_TS\\_00015\)](#page-21-2)*

For Global Time Masters the StbM provides the ability to perform

Time Correction can be configured individually for each Time Base.

<span id="page-51-1"></span>**7.3.8.1 Rate Correction Measurement (for Time Slaves)**

distributed inside the vehicle network.

[DataType](#page-152-5) structure.

<span id="page-51-0"></span>**7.3.8 Time Correction**

• Rate Correction and

• Offset Correction.

of their Time Base(s).

• Rate Correction

of their Time Base(s).

ation values).

**Figure 7.5: Rate Correction**

<span id="page-52-4"></span>**[SWS\_StbM\_00377]** dThe StbM shall not perform Rate Correction when the measurement duration [StbMRateCorrectionMeasurementDuration](#page-182-0) is set to 0.c*[\(RS\\_TS\\_-](#page-21-3)*

<span id="page-52-3"></span>**[SWS\_StbM\_00376]** dFor Rate Correction measurements, the StbM shall evaluate the [TIMELEAP\\_FUTURE](#page-148-5) and [TIMELEAP\\_PAST](#page-148-6) flags during measurements. The StbM

<span id="page-52-2"></span>**[SWS\_StbM\_00375]** dFor Rate Correction measurements, the StbM shall evaluate state changes of the [SYNC\\_TO\\_GATEWAY](#page-148-4) flag during measurements. The StbM shall

<span id="page-52-1"></span>**[SWS\_StbM\_00374]** dFor Rate Correction measurements, the StbM shall evaluate the [TIMEOUT](#page-148-3) flag. The StbM shall discard the measurement, if the flag is set.c*[\(RS\\_TS\\_-](#page-21-3)*

<span id="page-52-0"></span>**[SWS\_StbM\_00373]** dFor Rate Correction, the StbM shall evaluate the [TIMELEAP\\_-](#page-148-5) [FUTURE](#page-148-5)/ [TIMELEAP\\_PAST](#page-148-6) flags at the start of a measurement. The StbM shall not start a Rate Correction measurement, when any of these flags is set.c*[\(RS\\_TS\\_00018\)](#page-21-3)*

53 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

shall discard the measurement, if any of these flags is set.c*[\(RS\\_TS\\_00018\)](#page-21-3)*

discard the measurement if the flag state changes.c*[\(RS\\_TS\\_00018\)](#page-21-3)*

*[00018\)](#page-21-3)*

*[00018\)](#page-21-3)*

<span id="page-53-3"></span>**[SWS\_StbM\_00372]** dUnless Rate Correction is disabled [\[SWS\\_StbM\\_00377\]](#page-52-4), the StbM shall perform Rate Correction measurements to determine the rate deviation

<span id="page-53-2"></span>**[SWS\_StbM\_00371]** dThe StbM shall perform Rate Correction measurements contin-

The start and end of measurements are always triggered by and aligned to the recep-

**Figure 7.6: Visualization of two parallel measurements**

<span id="page-53-1"></span>**[SWS\_StbM\_00370]** dDuring runtime the StbM shall determine the timespan of a Rate Correction measurement on the basis of the Virtual Local Time.c*[\(RS\\_TS\\_00018\)](#page-21-3)*

**Note:** Simply counting [StbM\\_BusSetGlobalTime](#page-99-4) calls (caused by incoming Timesync messages) and deriving the timespan, which has passed from the cycle time, may lead to incorrect results, because the Timesync cycle time is allowed to vary.

The Global Time is only suitable as a time reference for determining the timespan of a Rate Correction measurement, if time leap detection is configured appropriately -

In the latter case, when determining the number of invocations based on [StbMMain-](#page-170-1)[FunctionPeriod](#page-170-1) and [StbMRateCorrectionMeasurementDuration](#page-182-0), it has to be ensured, that the resulting timespan is not shorter than [StbMRateCorrectionMea-](#page-182-0)

**Note:** For implementation details of the timespan measurement refer to Note after

<span id="page-53-0"></span>**[SWS\_StbM\_00368]** dThe StbM shall perform as many simultaneous Rate Correction measurements as configured by parameter [StbMRateCorrectionsPerMeasure-](#page-183-0)

54 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

otherwise time leaps may shorten or lengthen the time interval unacceptably.

• by counting invocations of the main function [StbM\\_MainFunction](#page-121-8)

[mentDuration](#page-183-0) for each configured Time Base.c*[\(RS\\_TS\\_00018\)](#page-21-3)*

Instead the timespan should be determined either

• based on the Virtual Local Time or

[surementDuration](#page-182-0).

[\[SWS\\_StbM\\_00370\]](#page-53-1).

uously. The end of a measurement marks the start of the next measurement.

tion of time values for Synchronized or Offset Time Bases.c*[\(RS\\_TS\\_00018\)](#page-21-3)*

of each configured Time Base.c*[\(RS\\_TS\\_00018\)](#page-21-3)*

<span id="page-54-3"></span>**[SWS\_StbM\_00367]** dSimultaneous Rate Correction measurements shall be started with a defined offset (ton) to yield Rate Corrections evenly distributed over the mea-

• to<sup>n</sup> = n \* ([StbMRateCorrectionMeasurementDuration](#page-182-0) / [StbMRateCor-](#page-183-0)

**Note:** If a Rate Correction measurement start is delayed e.g. due to a late reception of time values for Synchronized or Offset Time Bases (refer also to [\[SWS\\_StbM\\_00371\]](#page-53-2)) such, that it would coincide with the start of a later simultaneous Rate Correction measurement, then the delayed measurement should be discarded and only the most recent one should be started. That is, only one of the simultaneous measurements is

**Note:** The implementation can, e.g., be realized by storing the relevant time snapshots in chained lists. Alternatively, measurements can be seen as objects, which store their

<span id="page-54-2"></span>**[SWS\_StbM\_00366]** dAt the start of a Rate Correction measurement, the StbM shall store the Updated Rx Time Tuple. The elements of the stored Time Tuple have the

**Note:** This is equivalent to an atomic Time Tuple assigment: [TGStart;TVStart] =

<span id="page-54-1"></span>**[SWS\_StbM\_00364]** dAt the end of the Rate Correction measurement, the StbM shall store the Updated Rx Time Tuple. The elements of the stored Time Tuple have the

**Note:** This is equivalent to an atomic Time Tuple assigment: [TGStop;TVStop] =

<span id="page-54-0"></span>**[SWS\_StbM\_00361]** dAt the end of a Rate Correction measurement, the StbM shall calculate the resulting correction rate (rrc) for Synchronized Time Bases as shown:

55 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

started at any reception of time values for Synchronized or Offset Time Bases.

• TGStart - Global Time part of the Updated Rx Time Tuple

• TGStop - Global Time part of the Updated Rx Time Tuple

• rrc = (TGStop - TGStart) / (TVStop- TVStart)

• TVStop - Virtual Local Time part of the Updated Rx Time Tuple

• TVStart - Virtual Local Time part of the Updated Rx Time Tuple

surement duration:

c*[\(RS\\_TS\\_00018\)](#page-21-3)*

following denotation:

c*[\(RS\\_TS\\_00018\)](#page-21-3)*

following denotation:

c*[\(RS\\_TS\\_00018\)](#page-21-3)*

[TGRx;TVRx]

[TGRx;TVRx]

with

[rectionsPerMeasurementDuration](#page-183-0))

relevant data and can be used independently.

• n: zero-based index of the current measurement

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

<span id="page-55-1"></span>**[SWS\_StbM\_00362]** dThe StbM shall use the same value for rrc and rorc until a new

**Note:** A newly calculated Rate Correction rrc or rorc is only applied to following time

<span id="page-55-0"></span>**[SWS\_StbM\_00360]** dAt the end of a Rate Correction measurement, the StbM shall

**Note:** TGStop and TGStart refer to the Offset value of the Offset Time Base at the end and start of the measurement respectively, not to the corresponding absolute values of the Offset Time Base (i.e., Offset value + value of underlying Synchronized Time Base). Since the Offset value is almost constant over time, TGStop - TGStart is close to

The rate for Offset Time Bases (rorc) would therefore be close to 0, while rrc for Synchronized Time Bases is close to 1 (refer to [\[SWS\\_StbM\\_00361\]](#page-54-0)), if +1 was not added. By adding +1 in the formula for rorc value ranges for rate correction rorc and rrc and the corresponding rate deviation values can be aligned which allows for more generic ex-

However, when doing the actual rate correction for Offset Time Bases the extra +1

<span id="page-55-2"></span>**[SWS\_StbM\_00397]** dFor Time Bases with [StbMSynchronizedTimeBaseIdenti](#page-176-0)[fier](#page-176-0) 0 to 31 and [StbMIsSystemWideGlobalTimeMaster](#page-174-0) = False, the StbM shall return on invocation of [StbM\\_GetRateDeviation](#page-101-6) the rate deviation rDev, which has

If no rate deviation has been calculated, [StbM\\_GetRateDeviation](#page-101-6) shall return E\_-

<span id="page-55-3"></span>**[SWS\_StbM\_00412]** dFor a Synchronized Time Base the StbM shall use rrc = 1, if a valid correction rate (rrc) has not yet been calculated or is not being calculated (refer

56 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

needs to be ignored (refer to [\[SWS\\_StbM\\_00441\]](#page-58-2) and [\[SWS\\_StbM\\_00424\]](#page-60-3))

<span id="page-55-4"></span>**[SWS\_StbM\_00527]** dThe StbM shall calculate the rate deviation rDev as

calculate the resulting correction rate (rorc) for Offset Time Bases as shown:

c*[\(RS\\_TS\\_00018\)](#page-21-3)*

calculations.

c*[\(RS\\_TS\\_00018\)](#page-21-3)*

c*[\(RS\\_TS\\_00018\)](#page-21-3)*

0 for Offset Time Bases.

pressions, e.g. in [\[SWS\\_StbM\\_00355\]](#page-57-0).

• rorc - 1 for Offset Time Bases.

been calculated for that Time Base.

[\[SWS\\_StbM\\_00377\]](#page-52-4)) but shall be applied.

NOT\_OK.c*[\(RS\\_TS\\_00018\)](#page-21-3)*

• rrc -1 for Synchronized Time Bases and

value has been calculated.c*[\(RS\\_TS\\_00018\)](#page-21-3)*

• rorc = (TGStop - TGStart) / (TVStop - TVStart) + 1

rrc.

For an Offset Time Base the StbM shall use rorc = 1, if a valid correction rate (rorc) has not yet been calculated or is not being calculated (refer [\[SWS\\_StbM\\_00377\]](#page-52-4)) but shall

Time interpolation happens whenever the current value of the local instance of a Time

If Rate Correction is enabled for a given Time Base the calculation includes the Calculated Rate Correction value (rrc for Synchronized Time Bases, rorc for Offset Time

Whenever a new Global Time Tuple is received, there is a difference between the received Global Time and the Global Time of the Synclocal Time Tuple (see

the Main Time Tuple is overwritten by the Updated Rx Time Tuple, i.e., the time of the local instance of the Time Base jumps to the value of the received Global Time (refer to [Figure](#page-56-1) [7.7\)](#page-56-1).

<span id="page-56-1"></span>**Figure 7.7: Offset Jump Correction**

the Main Time Tuple is not overwritten by the Updated Rx Time Tuple, instead the applied Rate Correction is adapted such that the existing offset is steadily reduced to zero within a configured time span. Offset Correction By Rate Adaption

57 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[\[SWS\\_StbM\\_00438\]](#page-43-2), [\[SWS\\_StbM\\_00439\]](#page-45-3)). This difference is denoted as offset.

<span id="page-56-0"></span>**7.3.8.2 Time Interpolation, Rate and Offset Correction (for Time Slaves)**

Base shall be determined. The calculation is based on the Main Time Tuple.

be applied.c*[\(RS\\_TS\\_00018\)](#page-21-3)*

Offset Correction can be done in two ways:

• **Offset Correction By Rate Adaption:**

• **Offset Correction By Jump:**

Bases).

can only be applied if Rate Correction is enabled, of course (refer to [Figure](#page-57-2) [7.8\)](#page-57-2).

<span id="page-57-2"></span>**Figure 7.8: Offset Rate Adaption**

<span id="page-57-1"></span>**[SWS\_StbM\_00359]** dThe StbM shall calculate the Global Time offset (i.e., difference) between the Received Time and the Synclocal Time upon each, except the very first, valid invocation of [StbM\\_BusSetGlobalTime](#page-99-4). The elements of the Time Tuples used

<span id="page-57-0"></span>**[SWS\_StbM\_00355]** dThe StbM shall calculate the current value of a Time Base based

for calculating the Global Time offset have the following denotation:

• TLSync = Global Time part of the Synclocal Time Tuple

• TGRx = Global Time part of the Updated Rx Time Tuple

on the Main Tuple and the current rate correction term according to:

• TVSync = Virtual Local Time part of the Main Time Tuple

• r = Current rate for correcting the local instance of the Time Base

58 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

• TGSync = Global Time part of the Main Time Tuple

c*[\(RS\\_TS\\_00018\)](#page-21-3)*

c*[\(RS\\_TS\\_00018\)](#page-21-3)*

With:

• TL = TGSync + (TV - TVSync) \* r

• TL = Current value of the Time Base

• TV = Current value of the Virtual Local Time

**Note:** For Offset Time Bases TGSync and TL refer to the Offset values of the Offset Time Base respectively, not to the corresponding absolute values of the Offset Time

<span id="page-58-1"></span>**[SWS\_StbM\_00440]** dFor Synchronized Time Bases and if rate correction is enabled (see [\[SWS\\_StbM\\_00377\]](#page-52-4)) and if the absolute value of the time offset between the Received Time and the Synclocal Time (abs(TGRx - TLSync)) is equal or greater than [StbMOffsetCorrectionJumpThreshold](#page-182-1), the StbM shall use the factor rrc for the

Otherwise r shall be set to 1, unless r shall be set accordingly to [\[SWS\\_StbM\\_00356\]](#page-58-0)

<span id="page-58-2"></span>**[SWS\_StbM\_00441]** dFor Offset Time Bases and if rate correction is enabled (see [\[SWS\\_StbM\\_00377\]](#page-52-4)) and if the absolute value of the time offset between the Received Time and the Synclocal Time (abs(TGRx - TLSync)) is equal or greater than [StbMOff](#page-182-1)[setCorrectionJumpThreshold](#page-182-1), the StbM shall use the factor rorc for the rate cor-

Otherwise r shall be set to 0, unless r shall be set accordingly to [\[SWS\\_StbM\\_00356\]](#page-58-0)

<span id="page-58-0"></span>**[SWS\_StbM\_00356]** dIf rate correction is enabled (see [\[SWS\\_StbM\\_00377\]](#page-52-4)) and if the absolute value of the time offset between the Received Time and the Synclocal Time (abs(TGRx - TLSync)) is smaller than [StbMOffsetCorrectionJumpThreshold](#page-182-1), the StbM shall correct the time offset by temporarily applying an additional rate (roc) to r:

This rate correction term shall be applied for the duration defined by parameter [Stb-](#page-182-2)[MOffsetCorrectionAdaptionInterval](#page-182-2), starting when obtaining the Updated Rx Time Tuple (i.e., it shall be applied as long as (TV - TVSync) is smaller than [StbMOff-](#page-182-2)

59 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

• TCorrInt = [StbMOffsetCorrectionAdaptionInterval](#page-182-2)

• TLSync = Global Time part of the Synclocal Time Tuple

• TGRx = Global Time part of the Updated Time Tuple

Base (i.e., Offset value + value of underlying Synchronized Time Base)

rate correction term r:

or [\[SWS\\_StbM\\_00353\]](#page-59-1).c*[\(RS\\_TS\\_00018\)](#page-21-3)*

or [\[SWS\\_StbM\\_00353\]](#page-59-1).c*[\(RS\\_TS\\_00018\)](#page-21-3)*

• for Synchronized Time Bases: r = rrc + roc

• for Offset Time Bases: r = (rorc - 1) + roc

[setCorrectionAdaptionInterval](#page-182-2)).

• roc = (TGRx - TLSync) / (TCorrInt)

c*[\(RS\\_TS\\_00018,](#page-21-3) [RS\\_TS\\_00019\)](#page-21-8)*

roc shall be calculated as:

With:

• r = rrc

rection term r:

• r = rorc - 1

<span id="page-59-1"></span>**[SWS\_StbM\_00353]** dIf an additional rate has been applied (Offset Correction By Rate Adaption according to [\[SWS\\_StbM\\_00356\]](#page-58-0)), the StbM shall after the period of [StbMOffsetCorrectionAdaptionInterval](#page-182-2) (i.e., (TV - TVSync) (see [\[SWS\\_StbM\\_00355\]](#page-57-0)) is larger or equal than [StbMOffsetCorrectionAdaption-](#page-182-2)[Interval](#page-182-2) insert the following two steps if it needs to calculate the current value of a

• It shall first calculate a temporary Time Tuple [TLTemp;TVTemp] using the formula in

**–** TV = TVTemp = TVSync + [StbMOffsetCorrectionAdaptionInterval](#page-182-2)

• Afterwards the Main Time Tuple [TGSync;TVSync] shall be set by an atomic opera-

Then, the calculation in [\[SWS\\_StbM\\_00355\]](#page-57-0) shall be done by using the updated Main Time Tuple, the current value of the Virtual Local Time and r = rrc or, respectively, r =

**Note:** It is possible for the StbM to perform the first two steps (i.e., to update the Main Time Tuple) in its Main Function after expiration of [StbMOffsetCorrectionAdap](#page-182-2)[tionInterval](#page-182-2) without being requested to calculate the current time. However, since a request to calculate the current time might occur after expiration of [StbMOffset-](#page-182-2)[CorrectionAdaptionInterval](#page-182-2) but before the next Main Function invocation, it is

Imprecisions arising from using Rate Adaption have to be considered by the user.

set Correction shall be performed by Jump Correction only.c*[\(RS\\_TS\\_00018\)](#page-21-3)*

<span id="page-59-0"></span>**7.3.8.3 Time Interpolation and Rate Correction for Global Time Masters**

<span id="page-59-2"></span>**[SWS\_StbM\_00400]** dIf [StbMOffsetCorrectionJumpThreshold](#page-182-1) is set to 0, Off-

Rate correction in Global Time Masters can be applied to Synchronized and Offset

Use cases are setting the rate of a Pure Local Time Base to the rate of a received Synchronized Time Base or adjusting the rate of Synchronized Time Bases to external

Rate correction is applied by setting a correction factor which the StbM uses to correct the Time Base's time whenever it is read (e.g., in the scope of [StbM\\_GetCurrent-](#page-92-6)

60 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

∗ for Synchronized Time Bases: r = rrc + roc

tion to the values of the temporary Time Tuple [TLTemp;TVTemp].

not possible to always decouple the first two steps from the last one.

Time Bases (including Pure Local Time Bases).

∗ for Offset Time Bases: r = (rorc - 1) + roc

**–** TLTemp shall be set to the resulting value TL

Time Base as defined by [\[SWS\\_StbM\\_00355\]](#page-57-0):

[\[SWS\\_StbM\\_00355\]](#page-57-0) with

**–** r set to

(rorc - 1).c*[\(RS\\_TS\\_00018\)](#page-21-3)*

time sources (e.g., GPS).

[Time](#page-92-6)).

The interpolation of the Time Base is based on the Main Time Tuple, the current value

<span id="page-60-0"></span>**[SWS\_StbM\_00395]** dIf [StbMAllowMasterRateCorrection](#page-181-1) equals TRUE, an invocation of [StbM\\_SetRateCorrection](#page-101-7) shall set the rate correction value. Otherwise [StbM\\_SetRateCorrection](#page-101-7) shall do nothing and return E\_NOT\_OK.c*[\(RS\\_TS\\_-](#page-21-3)*

<span id="page-60-2"></span>**[SWS\_StbM\_00411]** dThe StbM shall apply rate correction to a Time Base, if [Stb-](#page-181-1)[MAllowMasterRateCorrection](#page-181-1) equals True and a valid rate correction value has

<span id="page-60-1"></span>**[SWS\_StbM\_00396]** dIf the absolute value of the rate correction parameter [rateDe](#page-102-6)[viation](#page-102-6), which is passed to [StbM\\_SetRateCorrection](#page-101-7), is greater than [StbMMas](#page-181-2)[terRateDeviationMax](#page-181-2), [StbM\\_SetRateCorrection](#page-101-7) shall set the actually applied rate correction value to either ([StbMMasterRateDeviationMax](#page-181-2)) or (-[StbMMaster-](#page-181-2)[RateDeviationMax](#page-181-2))(depending on sign of [rateDeviation](#page-102-6)).c*[\(RS\\_TS\\_00018\)](#page-21-3)*

• for Synchronized Time Bases: r = [rateDeviation](#page-102-6) + 1 (= rrc as given in

• for Offset Time Bases: r = [rateDeviation](#page-102-6) (= rorc - 1 as given in

If aligning the rate of one Time Base to the rate of another one, it is possible to use [StbM\\_GetRateDeviation](#page-101-6) and pass the value as argument to [StbM\\_SetRateCor-](#page-101-7)

<span id="page-60-3"></span>**[SWS\_StbM\_00424]** dThe StbM shall calculate the (rate corrected) time (TL) of its

of the Virtual Local Time and the current Rate Correction value.

been set by [StbM\\_SetRateCorrection](#page-101-7).c*[\(RS\\_TS\\_00018\)](#page-21-3)*

**Note:** The actual applied resulting rate correction r will be

• TV = Current value of the Virtual Local Time

• r = Rate for correcting the Time Base

• TVSync = Virtual Local Time part of the Main Time Tuple

If [StbMAllowMasterRateCorrection](#page-181-1) equals FALSE, r shall be set to

61 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

• TGSync = Global Time part of the Main Time Tuple

**–** for Synchronized Time Bases: r = rrc

**–** for Offset Time Bases: r = rorc -1

• 1 for Synchronized Time Bases

[\[SWS\\_StbM\\_00424\]](#page-60-3))

[\[SWS\\_StbM\\_00424\]](#page-60-3))

local instance of the Time Base as:

TL = TGSync + (TV - TVSync) \* r

*[00018\)](#page-21-3)*

[rection](#page-101-7).

With:

with

• 0 for Offset Time Bases

[tion](#page-101-7).c*[\(RS\\_TS\\_00018\)](#page-21-3)*

[tion](#page-101-7).c*[\(RS\\_TS\\_00018\)](#page-21-3)*

<span id="page-61-0"></span>**[SWS\_StbM\_00422]** d

and

*[\(RS\\_TS\\_00018\)](#page-21-3)*

(i.e., no rate correction is applied).c*[\(RS\\_TS\\_00018\)](#page-21-3)*

**Note:** TL and TV form a new temporary Time Tuple.

**Note:** For Offset Time Bases TGSync and TL refer to the Offset values of the Offset Time Base respectively, **not** to the corresponding absolute values of the Offset Time

<span id="page-61-2"></span>**[SWS\_StbM\_00442]** dFor Synchronized Time Bases the Main Time Tuple shall be

Upon invocation of [StbM\\_SetRateCorrection](#page-101-7) the StbM shall calculate a temporary Time Tuple according to [\[SWS\\_StbM\\_00424\]](#page-60-3) and replace the Main Time Tuple by this temporary Time Tuple. For calculation of the temporary Time Tuple StbM shall use the r value, which is valid before it is updated by current call of [StbM\\_SetRateCorrec-](#page-101-7)

<span id="page-61-3"></span>**[SWS\_StbM\_00443]** dFor Offset Time Bases the Main Time Tuple shall be updated according to [\[SWS\\_StbM\\_00441\]](#page-58-2), [\[SWS\\_StbM\\_00190\]](#page-44-3) and [\[SWS\\_StbM\\_00304\]](#page-44-5).

Upon invocation of [StbM\\_SetRateCorrection](#page-101-7) the StbM shall calculate a temporary Time Tuple according to [\[SWS\\_StbM\\_00424\]](#page-60-3) and replace the Main Time Tuple by this temporary Time Tuple. For calculation of the temporary Time Tuple StbM shall use the r value, which is valid before it is updated by current call of [StbM\\_SetRateCorrec-](#page-101-7)

• For Time Bases with [StbMSynchronizedTimeBaseIdentifier](#page-176-0) 32 to 127

• for Time Bases with [StbMSynchronizedTimeBaseIdentifier](#page-176-0) 0 to 31 and

the StbM shall return on invocation of [StbM\\_GetRateDeviation](#page-101-6) the rate deviation

If no rate deviation has been set, [StbM\\_GetRateDeviation](#page-101-6) shall return E\_NOT\_OK.c

<span id="page-61-1"></span>**[SWS\_StbM\_00431]** dFor the Time Master of a Synchronized Time Base the StbM

For the Time Master of an Offset Time Base the StbM shall use rorc = 1, if a valid

62 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[StbMIsSystemWideGlobalTimeMaster](#page-174-0) equals TRUE

that has been set by [StbM\\_SetRateCorrection](#page-101-7) for that Time Base.

shall use rrc = 1, if a valid correction rate (rrc) has not yet been set.

correction rate (rorc) has not yet been set.c*[\(RS\\_TS\\_00018\)](#page-21-3)*

Base (i.e., Offset value + value of underlying Synchronized Time Base)

updated according to [\[SWS\\_StbM\\_00440\]](#page-58-1) and [\[SWS\\_StbM\\_00342\]](#page-42-2).

The StbM provides an API to clone a Time Base (denoted as Source Time Base) by copying its current value, User Data and rate correction to another Time Base (denoted as Destination Time Base). The cloning API avoids loss of precision when copying the Time Bases. Possible use cases for cloning are fallback scenarios as well as

The StbM will clone the Time Base only if the Source Time Base's current status

The StbM supports cloning for Synchronized and Pure Local Time Bases. Offset Time

<span id="page-62-1"></span>**[SWS\_StbM\_00530]** dFor Synchronized Time Bases and Pure Local Time Bases upon

**–** the Destination Time Base (given by input parameter [timeBaseId](#page-104-5)) and

• store the clone request together with the parameters passed by [StbM\\_Clone-](#page-104-4)

• replace any pending deferred clone request of the same [Source;Destination]

• remove any pending deferred clone request of the same [Source;Destination]

<span id="page-62-2"></span>**[SWS\_StbM\_00531]** dFor Synchronized Time Bases and Pure Local Time Bases, the StbM shall check on every change of the [TIMEOUT](#page-148-3) bit in the timeBaseStatus if a pending deferred clone request exists for which the Source part of the

If such a pending deferred clone request exists it shall be removed.c*[\(RS\\_TS\\_00038\)](#page-23-0)*

63 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[Source;Destination] tuple is the same as the respective Time Base.

**–** the Source Time Base (given by configuration parameter [StbMSource-](#page-178-1)

matches certain criteria (e.g., if no timeleap or timeout is present).

[TimeBase](#page-178-1) of the given Destination Time Base)

• and then check the [DEFERRED\\_COPY](#page-151-4) flag in [cloneCfg](#page-104-6).

• then derive a [Source;Destination] time tuple from the Time Bases

invocation of [StbM\\_CloneTimeBase](#page-104-4), the StbM shall

If the [DEFERRED\\_COPY](#page-151-4) flag is set, the StbM shall

tuple by the actual deferred clone request

If the [DEFERRED\\_COPY](#page-151-4) flag is not set, the StbM shall

• immediately process the clone request.

[TimeBase](#page-104-4) as 'deferred' and

<span id="page-62-0"></span>**7.3.9 Time Base Cloning**

Bases are not supported.

• first determine

• return E\_OK.

tuple and

c*[\(RS\\_TS\\_00038\)](#page-23-0)*

redundancy.

**Note:** As a result any pending deferred clone request is removed when the related

If the Source Time Base is already in [TIMEOUT](#page-148-3) state when [StbM\\_CloneTimeBase](#page-104-4) is invoked with the [DEFERRED\\_COPY](#page-151-4) flag being set, then the effect of removing the request when leaving the [TIMEOUT](#page-148-3) state later on is equivalent to not storing the pending

<span id="page-63-0"></span>**[SWS\_StbM\_00532]** dFor Synchronized Time Bases and Pure Local Time Bases, the StbM shall check on every invocation of [StbM\\_BusSetGlobalTime](#page-99-4) if a pending deferred clone request exists for which the Source part of the [Source;Destination] tuple

If such a pending deferred clone request exists it shall be processed once [StbM\\_Bus-](#page-99-4)[SetGlobalTime](#page-99-4) has been processed completely, i.e., the Time Base Status has been updated, the Updated Rx Time Tuple has been subject to rate correction calculations

After processing the pending deferred clone request it shall be removed.c*[\(RS\\_TS\\_-](#page-23-0)*

**Note:** [Figure](#page-40-0) [7.4](#page-40-0) illustrates the sequence of Time Tuple updates upon invocation of

<span id="page-63-1"></span>**[SWS\_StbM\_00533]** dTo process an immediate or deferred clone request the StbM shall first mask (logical AND) the current Time Base Status with the [statusMask](#page-104-7)

If the masked value is equal to the [statusValue](#page-104-8) parameter of the clone request, the

When processing an immediate clone request in the course of [StbM\\_CloneTime-](#page-104-4)[Base](#page-104-4), the StbM shall return E\_OK if the clone request was successfully performed,

<span id="page-63-2"></span>**[SWS\_StbM\_00534]** dWhen performing the clone operation the StbM shall copy the

If both, Source and Destination Time Base, are using the same Virtual Local Time

• retrieve the current Virtual Local Time TVSource for the Source Time Base

• establish a protection against interruptions and run the next two steps directly

• retrieve the current Virtual Local Time TVDestination for the Destination Time Base

64 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Source, then the Main Time Tuple shall be copied, otherwise the StbM shall

and the Main Time Tuple has been overwritten by the Updated Rx Time Tuple.

Source Time Base enters [TIMEOUT](#page-148-3) state.

is the same as the respective Time Base.

deferred clone request at all.

[StbM\\_BusSetGlobalTime](#page-99-4)

parameter of the clone request.

afterwards:

StbM shall perform the clone operation.

otherwise the StbM shall return E\_NOT\_OK.c*[\(RS\\_TS\\_00038\)](#page-23-0)*

• the protection against interruptions can be removed now

• determine a temporary Time Tuple [TLSource;TVSource]

Time Base value and the Time Base User Bytes.

*[00038\)](#page-23-0)*

• create a Time Tuple [TLSource;TVDestination] which then replaces the Main Time Tu-

<span id="page-64-2"></span>**[SWS\_StbM\_00535]** dWhen performing the clone operation the StbM shall check the

If the flag is set, the StbM shall copy the Rate Correction value of the Source Time

**Note:** The Destination Time Base will apply the Rate Correction value only if [StbMAl-](#page-181-1)

<span id="page-64-3"></span>**[SWS\_StbM\_00536]** dWhen performing the clone operation the StbM shall check the

If the flag is set, StbM shall increment the timeBaseUpdateCounter of the Destination Time Base after having copied the Time Base value and User Data to the Destination Time Base (refer to [\[SWS\\_StbM\\_00534\]](#page-63-2)) to force an immediate transmission of

**Note:** If [IMMEDIATE\\_TX](#page-151-6) flag is not set, the Destination Time Base will be transmitted on the bus with the next cyclic transmission of the corresponding Timesync module(s).

For a Pure Local Time Base the [IMMEDIATE\\_TX](#page-151-6) flag has no effect since Pure Local

The StbM allows Notification Customers (i.e., SW-Cs or other BSW modules) either to register to be notified of status change events for a Time Base or to be notified if an

The StbM allows Notification Customers to register to be notified if a Customer specific

65 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

flag [APPLY\\_RATE](#page-151-5) of the [cloneCfg](#page-104-6) parameter of the clone request.

flag [IMMEDIATE\\_TX](#page-151-6) of the [cloneCfg](#page-104-6) parameter of the clone request.

ple of the Destination Time Base.

Base to the Destination Time Base.c*[\(RS\\_TS\\_00038\)](#page-23-0)*

[lowMasterRateCorrection](#page-181-1) is set to TRUE.

the Time Base on the bus.c*[\(RS\\_TS\\_00038\)](#page-23-0)*

<span id="page-64-0"></span>**7.3.10 Notification of Customers**

<span id="page-64-1"></span>**7.3.10.1 Time Notifications**

alarm expires.

alarm expires.

Time Bases don't have a timeBaseUpdateCounter.

c*[\(RS\\_TS\\_00038\)](#page-23-0)*

**Figure 7.9: Basic mechanism of Time Notification**

<span id="page-65-2"></span>**[SWS\_StbM\_00421]** dIf any [StbMNotificationCustomer](#page-191-1) is configured, the StbM shall use one additional GPT source (referenced by [StbMGptTimerRef](#page-172-0)), which is not

<span id="page-65-0"></span>**[SWS\_StbM\_00270]** dOn invocation of [StbM\\_StartTimer](#page-105-5) for a Time Notification Customer of a Time Base the StbM shall calculate the time CustomerTimerExpire Time when that Customer Timer will expire based on the corresponding Time Base. If a Customer Timer for the same Customer is already running, [StbM\\_StartTimer](#page-105-5)

<span id="page-65-1"></span>**[SWS\_StbM\_00335]** dFor currently active Time Notification Customers the StbM shall cyclically calculate and monitor in its [StbM\\_MainFunction](#page-121-8) the difference between the current value of the corresponding Time Base and the expiration time Customer

**Note:** Cyclic recalculation accounts for asynchronous updates of the Time Base e.g.

66 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

used for other purposes.c*[\(RS\\_TS\\_00017\)](#page-21-0)*

shall return E\_NOT\_OK.c*[\(RS\\_TS\\_00017\)](#page-21-0)*

TimerExpireTime.c*[\(RS\\_TS\\_00017\)](#page-21-0)*

by [StbM\\_BusSetGlobalTime](#page-99-4).

<span id="page-66-1"></span>**[SWS\_StbM\_00336]** dA time interval [StbMTimerStartThreshold](#page-171-1) before a Customer Timer expires, the StbM shall calculate the time difference between Customer

The StbM shall then start a GPT timer via Gpt\_StartTimer to be notified, when the

**Note:** [StbMTimerStartThreshold](#page-171-1) should be set to a value greater than [StbM-](#page-170-1)

If the GPT timer expires for a Time Notification Customer, StbM\_TimerCallback is

<span id="page-66-0"></span>**[SWS\_StbM\_00271]** dUpon invocation of StbM\_TimerCallback, the StbM shall calculate the time difference between CustomerTimerExpireTime and the current

If the calculated time difference exceeds the value range of the deviationTime parameter of <Customer>\_TimeNotificationCallback the returned time difference shall be limited to either the maximum negative or the maximum positive value of

• the StbM shall call the function <Customer>\_TimeNotificationCallback

• the StbM shall call the service operation [NotifyTime](#page-139-4) of the required port [Glob-](#page-130-7)

to inform the corresponding Time Notification Customer and return the value of the

**Note:** StbM\_TimerCallback is called in interrupt context. The operation [Noti](#page-139-4)[fyTime](#page-139-4) may however only be called from task context. Therefore, the StbM has to decouple the interrupt context from the task context (e.g. by triggering an External TriggerOccurredEvent). The details are considered to be implementation spe-

**Note:** The StbM\_TimerCallback notification function, which is implemented by the StbM and called by the Gpt, conforms to the Gpt\_Notification\_<channel> prototype. The configured notification function StbM\_TimerCallback is declared via Gpt

<span id="page-66-2"></span>**[SWS\_StbM\_00432]** dWhen the StbM detects for an active customer, while monitoring

67 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

the difference to CustomerTimerExpireTime (see [\[SWS\\_StbM\\_00335\]](#page-65-1)), that

• the CustomerTimerExpireTime has already been passed and

• the GPT timer has not yet been started,

calculated time difference in the parameter [deviationTime](#page-139-5).c*[\(RS\\_TS\\_00017\)](#page-21-0)*

TimerExpireTime and the current value of the corresponding Time Base.

[MainFunctionPeriod](#page-170-1) to account for the jitter of the [StbM\\_MainFunction](#page-121-8).

time difference has elapsed.c*[\(RS\\_TS\\_00017\)](#page-21-0)*

value of the corresponding Time Base.

If [StbMTimeNotificationCallback](#page-192-2) is not NULL,

type [StbM\\_TimeDiffType](#page-150-6)).

[alTime\\_TimeEvent](#page-130-7)

<TimeBase>

else

cific.

header.

called by the GPT.

the StbM shall call <Customer>\_TimeNotificationCallback<TimeBase> im-

**Note:** This can happen, if the Time Base jumps over the expiration time (i.e., CustomerTimerExpireTime) due to an invocation of [StbM\\_BusSetGlobalTime](#page-99-4) but

**Note:** If GPT timer is already running, StbM will call <Customer>\_TimeNotifica-

<span id="page-67-3"></span>**[SWS\_StbM\_00337]** dIf multiple Customer Timers run and expire within the same interval [StbMTimerStartThreshold](#page-171-1), the StbM shall calculate all expiry points within the [StbMTimerStartThreshold](#page-171-1) interval and re-start the same GPT timer for next

**Caveat:** If a [StbM\\_BusSetGlobalTime](#page-99-4) function call occurs and updates the Time Base, for which a GPT timer is running, the newly received Global Time value could be in the future relative to the Local Time of the Time Base. Depending on how far, that value is in the future, it could mean, that the timer expires too late (based on the new

The StbM allows Notification Customers to register to be notified of status change events for a Time Base. The StbM tracks for each registered Notification Customer the occurence of various Time Base related events. Notification Customers can configure the StbM such, that they will be informed by a notification callback, if one or more

• If parameter [StbMNotificationInterface](#page-174-2) is set to either [SR\\_INTERFACE](#page-175-0) or [CALLBACK\\_AND\\_SR\\_INTERFACE](#page-175-1), the StbM shall notify the application via the

• If parameter [StbMNotificationInterface](#page-174-2) is set to either [CALLBACK](#page-175-2) or [CALLBACK\\_AND\\_SR\\_INTERFACE](#page-175-1), the StbM shall use the callback Status-NotificationCallback<TimeBase> to notify a CDD about status related

• If parameter [StbMNotificationInterface](#page-174-2) is set to [NO\\_NOTIFICATION](#page-175-3) the

The callback StatusNotificationCallback<TimeBase> shall be set via configuration parameter [StbMNotificationInterface](#page-174-2).c*[\(RS\\_TS\\_00037,](#page-23-1) [RS\\_TS\\_00016\)](#page-21-1)*

<span id="page-67-2"></span>**[SWS\_StbM\_00526]** dThe StbM shall call the Status Notification callback from [StbM\\_-](#page-121-8)

68 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-67-1"></span>**[SWS\_StbM\_00277]** dFor Synchronized, Offset and Pure Local Time Bases:

notification mechanism shall be disabled for the given Time Base.

StatusNotification service interface.

[MainFunction](#page-121-8).c*[\(RS\\_TS\\_00037,](#page-23-1) [RS\\_TS\\_00016\)](#page-21-1)*

expiry point after the previous expiry point has been reached.c*[\(RS\\_TS\\_00017\)](#page-21-0)*

tionCallback<TimeBase> only when GPT timer expires.

mediately.c*[\(RS\\_TS\\_00017\)](#page-21-0)*

Global Time).

events occur.

events.

the GPT timer was not yet started.

<span id="page-67-0"></span>**7.3.10.2 Status Notifications**

**Note:** Since a Status Notification is triggered inside [StbM\\_MainFunction](#page-121-8), the other functions like e.g [StbM\\_GetTimeBaseStatus](#page-103-5) might detect a timeout condition sooner than the corresponding Status Notification is actually triggered. Such a delayed

<span id="page-68-0"></span>**[SWS\_StbM\_00279]** dFor each Time Base the StbM has a configurable mask [StbM-](#page-175-4)[StatusNotificationMask](#page-175-4), which allows to mask individually status event notifica-

[EV\\_GLOBAL\\_TIME](#page-153-2) 1: [GLOBAL\\_TIME\\_BASE](#page-148-2) in timeBaseStatus

0: otherwise

0: otherwise

0: otherwise [EV\\_TIMELEAP\\_FUTURE](#page-153-5) 1: [TIMELEAP\\_FUTURE](#page-148-5) bit in timeBaseStatus

0: otherwise [EV\\_TIMELEAP\\_FUTURE\\_REMOVED](#page-153-6) 1: [TIMELEAP\\_FUTURE](#page-148-5) bit in timeBaseStatus

0: otherwise [EV\\_TIMELEAP\\_PAST](#page-153-7) 1: [TIMELEAP\\_PAST](#page-148-6) bit in timeBaseStatus

0: otherwise [EV\\_TIMELEAP\\_PAST\\_REMOVED](#page-153-8) 1: [TIMELEAP\\_PAST](#page-148-6) bit in timeBaseStatus

0: otherwise [EV\\_SYNC\\_TO\\_SUBDOMAIN](#page-153-9) 1: [SYNC\\_TO\\_GATEWAY](#page-148-4) bit in timeBaseStatus

0: otherwise [EV\\_SYNC\\_TO\\_GLOBAL\\_MASTER](#page-153-10) 1: [SYNC\\_TO\\_GATEWAY](#page-148-4) bit in timeBaseStatus

0: otherwise

0: otherwise [EV\\_RATECORRECTION](#page-153-12) 1: a valid rate correction (not beyond limits)

0: otherwise

**Table 7.2: Status Event Table**

<span id="page-68-2"></span>**[SWS\_StbM\_00278]** dFor Synchronized and Offset Time Bases the StbM shall use a variable NotificationEvents of type [StbM\\_TimeBaseNotificationType](#page-153-13) to keep track, if any status event (refer to [\[SWS\\_StbM\\_00284\]](#page-68-1)) for the referenced Time

69 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

has been calculated

[EV\\_RESYNC](#page-153-11) 1: resynchronization has occurred and

has changed from 0 to 1

in has changed from 0 to 1

in has changed from 1 to 0

in has changed from 0 to 1

in has changed from 1 to 0

in has changed from 0 to 1

in has changed from 1 to 0

in has changed from 0 to 1

in has changed from 1 to 0

a new time value has been applied

<span id="page-68-1"></span>**[SWS\_StbM\_00284]** dThe StbM shall detect the following status events:

[EV\\_TIMEOUT\\_OCCURRED](#page-153-3) 1: [TIMEOUT](#page-148-3) bit in timeBaseStatus

[EV\\_TIMEOUT\\_REMOVED](#page-153-4) 1: [TIMEOUT](#page-148-3) bit in timeBaseStatus

**Status Event Name Status Event Set Condition**

Status Notification is considered acceptable.

tions.c*[\(RS\\_TS\\_00037,](#page-23-1) [RS\\_TS\\_00016\)](#page-21-1)*

c*[\(RS\\_TS\\_00016\)](#page-21-1)*

Base occurs.

If any status event occurs and the corresponding bit in the [StbMStatusNoti](#page-175-4)[ficationMask](#page-175-4) mask is set, the corresponding bit in the NotificationEvents variable is set, i.e., NotificationEvents can only contain bits for the events, which are enabled within the [StbMStatusNotificationMask](#page-175-4) mask (refer to

<span id="page-69-2"></span>**[SWS\_StbM\_00282]** dIf any status event (refer to [\[SWS\\_StbM\\_00284\]](#page-68-1)) occurs and the corresponding bit in the [StbMStatusNotificationMask](#page-175-4) mask is set, the StbM shall

• via the callback function StatusNotificationCallback<TimeBase> (refer

• via [StatusNotification](#page-132-6) service interface (refer to data element [eventNo-](#page-132-7)

If multiple status events occur simultaneously for the same Time Base, the StbM shall trigger the callback function StatusNotificationCallback<TimeBase> and the

**Note:** If e.g. a (re)synchronization takes place several of the following events may

<span id="page-69-1"></span>**[SWS\_StbM\_00280]** dAfter reporting a status event via the StatusNotification-Callback<TimeBase> API and the [StatusNotification](#page-132-6) service interface the

The OS provides the API SyncScheduleTable to synchronize a schedule table to a

70 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

StbM shall reset NotificationEvents to 0.c*[\(RS\\_TS\\_00016\)](#page-21-1)*

depending on the setting of parameter [StbMNotificationInterface](#page-174-2).

[StatusNotification](#page-132-6) service interface only once.c*[\(RS\\_TS\\_00037\)](#page-23-1)*

[\[SWS\\_StbM\\_00284\]](#page-68-1)).c*[\(RS\\_TS\\_00037\)](#page-23-1)*

[tification](#page-132-7))

occur simultaneously:

• [EV\\_RESYNC](#page-153-11),

• [EV\\_TIMEOUT\\_REMOVED](#page-153-4),

• [EV\\_TIMELEAP\\_FUTURE](#page-153-5),

• [EV\\_TIMELEAP\\_FUTURE\\_REMOVED](#page-153-6),

• [EV\\_TIMELEAP\\_PAST\\_REMOVED](#page-153-8),

• [EV\\_SYNC\\_TO\\_SUBDOMAIN](#page-153-9) and

• [EV\\_SYNC\\_TO\\_GLOBAL\\_MASTER](#page-153-10).

• [EV\\_TIMELEAP\\_PAST](#page-153-7),

• [EV\\_RATECORRECTION](#page-153-12),

<span id="page-69-0"></span>**7.3.11 Triggering Customers**

counter value.

• [EV\\_GLOBAL\\_TIME](#page-153-2),

report the value of the NotificationEvents variable

to parameter eventNotification) and/or

<span id="page-70-1"></span>**[SWS\_StbM\_00020]** dThe Synchronized Time-Base Manager must be able to interact with the OS as Triggered Customer. The module calls the OS API for synchronizing

<span id="page-70-2"></span>**[SWS\_StbM\_00022]** dThe Synchronized Time-Base Manager shall provide means to configure the Time Base to which the OS ScheduleTable should be synchronized (see

The schedule table to be synchronized is given by [StbMOSScheduleTableRef](#page-193-0) and the Time Base, which synchronizes the schedule table, is given by [StbMSynchro-](#page-193-1)

It is configurable at pre-compile time if an OS ScheduleTable shall be synchronized

<span id="page-70-4"></span>**[SWS\_StbM\_00084]** dCustomers of type Triggered Customer shall be invoked period-

<span id="page-70-0"></span>**[SWS\_StbM\_00031]** dIf a Triggered Customer is configured (refer to [StbMTrig](#page-192-1)[geredCustomer](#page-192-1)), the Synchronized Time-Base Manager shall monitor the cyclic ex-

This is to guarantee cyclic synchronization of OS schedule tables.c*[\(RS\\_TS\\_00025\)](#page-22-4)*

be configurable for each Triggered Customer.c*[\(RS\\_TS\\_00037,](#page-23-1) [RS\\_TS\\_00032\)](#page-22-5)*

<span id="page-70-5"></span>**[SWS\_StbM\_00093]** dThe triggering period [StbMTriggeredCustomerPeriod](#page-193-2) shall

Based on the configuration, the Synchronized Time-Base Manager synchronizes the

<span id="page-70-6"></span>**[SWS\_StbM\_00302]** dThe StbM shall set the synchronization count of the OS Sched-

The Synchronized Time-Base Manager is not responsible for starting and stopping the

<span id="page-70-7"></span>**[SWS\_StbM\_00303]** dThe StbM shall derive the synchronization count of the OS ScheduleTable in microseconds by calculating the modulus of the current Time Base value (converted to microseconds) and OsScheduleTableDuration (refer to Os-ScheduleTable container referenced via [StbMOSScheduleTableRef](#page-193-0)).c*[\(RS\\_TS\\_-](#page-23-1)*

**Note:** This requires, that the ticks of an OS counter, which drives a schedule table,

<span id="page-70-3"></span>**[SWS\_StbM\_00077]** dThe Synchronized Time-Base Manager shall synchronize OS ScheduleTables only when the associated Synchronized Time Base is synchronized,

71 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

OS ScheduleTables.c*[\(SRS\\_BSW\\_00429,](#page-30-0) [RS\\_TS\\_00037,](#page-23-1) [RS\\_TS\\_00032\)](#page-22-5)*

container [StbMTriggeredCustomer](#page-192-1)).c*[\(RS\\_TS\\_00037,](#page-23-1) [RS\\_TS\\_00032\)](#page-22-5)*

ically by the Synchronized Time-Base Manager.c*[\(RS\\_TS\\_00032\)](#page-22-5)*

OS counter value of the associated OS ScheduleTable.

uleTable via SyncScheduleTable.c*[\(RS\\_TS\\_00032\)](#page-22-5)*

[nizedTimeBaseRef](#page-193-1).

with a Synchronized Time Base.

ecution of the [StbM\\_MainFunction](#page-121-8).

execution of OS ScheduleTables.

• [GLOBAL\\_TIME\\_BASE](#page-148-2) = 1 and

*[00037,](#page-23-1) [RS\\_TS\\_00032\)](#page-22-5)*

have a duration of 1 us.

• [TIMEOUT](#page-148-3) = 0 and

i.e., if

<span id="page-71-3"></span>**[SWS\_StbM\_00092]** dThe Synchronized Time-Base Manager shall check the OS for the status of the OS ScheduleTable by calling GetScheduleTableStatus before

The Synchronized Time-Base Manager shall synchronize only OS ScheduleTables that

**Note:** The Synchronized Time-Base Manager should ignore possible errors caused by

(e.g., someone else might have called a service to stop the OS ScheduleTable in the

<span id="page-71-4"></span>**[SWS\_StbM\_00307]** dThe StbM shall support the Global Time precision measurement for a Time Base, if [StbMTimeRecordingSupport](#page-171-0) is set to TRUE.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

To verify the precision of each Local Time Base compared to the Global Time Base a recording mechanism shall be optionally supported for Time Slaves and Time Gate-

In principle, the StbM takes a snapshot of all required data at the point in time, where a synchronization event takes place. The StbM provides access to those values by an actively pushed API function on each successful assembled data block. An Off-Board

72 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

• [SYNC\\_TO\\_GATEWAY](#page-148-4) = 0 and

• [TIMELEAP\\_FUTURE](#page-148-5) = 0 and

• [TIMELEAP\\_PAST](#page-148-6) = 0

performing the synchronization.

• SCHEDULETABLE\_WAITING,

c*[\(SRS\\_BSW\\_00429,](#page-30-0) [RS\\_TS\\_00032\)](#page-22-5)*

1. getting OS ScheduleTable status and

2. performing the synchronization

the sequential execution of

<span id="page-71-0"></span>**7.3.12 Time Recording**

<span id="page-71-1"></span>**7.3.12.1 General**

meantime).

ways.

• SCHEDULETABLE\_RUNNING or

• SCHEDULETABLE\_RUNNING\_SYNCHRONOUS.

<span id="page-71-2"></span>**7.3.12.2 Global Time Precision Measurement Support**

are in one of the states

c*[\(RS\\_TS\\_00032\)](#page-22-5)*

Tester collects each block and calculates the precision afterwards and maintains a

How and by which protocol the data will be transferred to the Off-Board Tester will be

**Figure 7.10: Simplified view how the recorded Time Base related snapshot data are taken**

<span id="page-72-1"></span>**[SWS\_StbM\_00428]** dThe StbM shall do Global Time precision measurement only for Synchronized Time Bases and Offset Time Bases, for which [StbMIsSystemWide-](#page-174-0)

<span id="page-72-0"></span>**[SWS\_StbM\_00308]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1) and [\[SWS\\_StbM\\_00307\]](#page-71-4)) for the Time Base, the StbM shall establish a table to record values depending on the Synchronized Time Base with the

4294967295

4294967295

73 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Synchronized- 1 0 .. 15 1 uint8

HWprescaler 1 0 .. 4 uint32

**Record Table Multi- Range Bytes Type Unit**

HWfrequency 1 0 .. 4 uint32 Hz

GlbSeconds 1 0 .. 4 StbM\_TimeStampType sec 4294967295 .seconds

history of recorded blocks and their elements accordingly.

[GlobalTimeMaster](#page-174-0) is set to FALSE.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

**7.3.12.2.1 Synchronized Time Base Record Table**

**Element plicity**

TimeDomain

**Header** 1 9

**Block 0** 1 27

following structure:

specified by the Application.

GlbNanoSeconds 1 0 .. 4 StbM\_TimeStampType ns

RateDeviation 1 0 .. 2 StbM\_Rate- ppm

LocSeconds 1 0 .. 4 StbM\_TimeStampType sec 4294967295 .seconds

LocNanoSeconds 1 0 .. 4 StbM\_TimeStampType ns

PathDelay 1 0 .. 4 uint32 ns

TimeBaseStatus 1 0 .. 255 1 StbM\_TimeBaseStatusType VirtualLocalTimeLow 1 0 .. 4 uint32 ns

4294967295

4294967295

**Table 7.3: Synchronized Time Base Record Table**

<span id="page-73-0"></span>**[SWS\_StbM\_00309]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1) and [\[SWS\\_StbM\\_00307\]](#page-71-4)) for the Time Base, [StbMClockFre](#page-185-3)[quency](#page-185-3) shall be mapped to the Header Element HWfrequency of the table belonging to the Synchronized Time Base unless the Virtual Local Time for the Time Base is provided by a Timesync module. In this case, HWfrequency shall be set to 1000000000.c

<span id="page-73-1"></span>**[SWS\_StbM\_00310]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1) and [\[SWS\\_StbM\\_00307\]](#page-71-4)) for the Time Base, StbMClockprescaler shall be mapped to the Header Element HWprescaler of the table belonging to the Synchronized Time Base unless the Virtual Local Time for the Time Base is provided by a Timesync module. In this case, HWprescaler shall be set to

<span id="page-73-3"></span>**[SWS\_StbM\_00382]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1) and [\[SWS\\_StbM\\_00307\]](#page-71-4)) for the Time Base, the Synchronized Time Base Record Table (refer to [\[SWS\\_StbM\\_00308\]](#page-72-0)) shall contain a history of as many blocks as configured by [StbMSyncTimeRecordTableBlockCount](#page-189-0).c*[\(RS\\_-](#page-22-0)*

<span id="page-73-2"></span>**[SWS\_StbM\_00311]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1) and [\[SWS\\_StbM\\_00307\]](#page-71-4)) for the Time Base, the StbM shall establish a table to record values depending on the Offset Time Base with the following

74 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Block 1** ... 1 ... 1 **Block** ... 1

(Block-Count-1)

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*[\(RS\\_TS\\_00034\)](#page-22-0)*

1.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

**7.3.12.2.2 Offset Time Base Record Table**

*[TS\\_00034\)](#page-22-0)*

structure:

9999999999 .nanoseconds

+/-32000 DeviationType

9999999999 .nanoseconds

**Record Table Multi- Range Bytes Type Unit**

GlbSeconds 1 0 .. 4 StbM\_TimeStampType sec 4294967295 .seconds GlbNanoSeconds 1 0 .. 4 StbM\_TimeStampType ns

TimeBaseStatus 1 0 .. 255 1 StbM\_TimeBaseStatusType

**Table 7.4: Offset Time Base Record Table**

<span id="page-74-2"></span>**[SWS\_StbM\_00383]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1)) for the Time Base, the Offset Time Base Record Table (refer to [\[SWS\\_StbM\\_00311\]](#page-73-2)) shall contain a history of as many blocks as configured

<span id="page-74-0"></span>**[SWS\_StbM\_00312]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1) for the Time Base, on an invocation of [StbM\\_BusSetGlobal-](#page-99-4)

has yet occurred to pass all blocks with their elements to the application, the StbM shall again overwrite the block containing the oldest measurement data with the incoming

**Note:** From the implementation point of view, this mechanism belongs to a ring buffer

<span id="page-74-1"></span>**[SWS\_StbM\_00313]** dFor Synchronized Time Bases, if Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1) and [\[SWS\\_StbM\\_00307\]](#page-71-4)) for the Time Base, on an invocation of [StbM\\_BusSetGlobalTime](#page-99-4) the StbM shall write the

75 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

concept in case data cannot be forwarded to the Application fast enough.

[Time](#page-99-4) the StbM shall update all elements of the block of the recording table.

by [StbMOffsetTimeRecordTableBlockCount](#page-188-0).c*[\(RS\\_TS\\_00034\)](#page-22-0)*

9999999999 .nanoseconds

**Element plicity**

**Block 1** ... 1 ... 1 **Block** ... 1

**7.3.12.2.3 Snapshot Conditions**

measurement data.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

block elements

• LocSeconds and

If all blocks have been written and no notification via

• SyncTimeRecordBlockCallback<TimeBase> or

• OffsetTimeRecordBlockCallback<TimeBase>

(Block-Count-1)

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

**Header** 1 9

**Block 0** 1 27

OffsetTimeDomain 1 16 .. 31 1 uint8

to the related Synchronized Time Base Record Table (refer to [\[SWS\\_StbM\\_00308\]](#page-72-0) before updating the Main Time Tuple (i.e., updating the Lo-

LocSeconds and LocNanoSeconds are the elements of the Global Time part of the

<span id="page-75-0"></span>**[SWS\_StbM\_00314]** dFor Synchronized Time Bases, if Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1) and [\[SWS\\_StbM\\_00307\]](#page-71-4)) for the Time Base, on an invocation of [StbM\\_BusSetGlobalTime](#page-99-4) the StbM shall write the

to the related Synchronized Time Base Record Table (refer to [\[SWS\\_StbM\\_00308\]](#page-72-0) after updating the Main Time Tuple (i.e., after updating the

GlbSeconds and GlbNanoSeconds are the elements of the Global Time part of the Updated Rx Time Tuple (i.e., TGRx); VirtualLocalTimeLow is the [nanosecondsLo](#page-90-7) element of the Virtual Local Time part of the Updated Rx Time Tuple (i.e., TVRx).c

**Note:** PathDelay will be retrieved from the <Bus>TSyn module as [pathDelay](#page-90-8) mem-

<span id="page-75-2"></span>**[SWS\_StbM\_00388]** dFor Offset Time Bases, if Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1) and [\[SWS\\_StbM\\_00307\]](#page-71-4)) for the Time Base, on an invocation of [StbM\\_BusSetGlobalTime](#page-99-4)() the StbM shall write the block elements

to the related Offset Time Base Record Table (refer to [\[SWS\\_StbM\\_00311\]](#page-73-2).c

<span id="page-75-1"></span>**[SWS\_StbM\_00315]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1) and [\[SWS\\_StbM\\_00307\]](#page-71-4)) for the Time Base, the application collects the contents of the header of the Synchronized Time Base Record Table

76 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

ber of parameter [measureDataPtr](#page-99-6) of [StbM\\_BusSetGlobalTime](#page-99-4).

Synclocal Time Tuple (i.e., TLSync , see [\[SWS\\_StbM\\_00438\]](#page-43-2)).c*[\(RS\\_TS\\_00034\)](#page-22-0)*

• LocNanoSeconds

block elements

• GlbSeconds,

• GlbNanoSeconds,

• RateDeviation,

• timeBaseStatus

• PathDelay

*[\(RS\\_TS\\_00034\)](#page-22-0)*

• GlbSeconds,

*[\(RS\\_TS\\_00034\)](#page-22-0)*

• GlbNanoSeconds

• and timeBaseStatus

• VirtualLocalTimeLow,

Local Time Base by the Global Time Base).

cal Time Base by the Global Time Base).

(refer to [\[SWS\\_StbM\\_00308\]](#page-72-0) by calling [StbM\\_GetSyncTimeRecordHead](#page-106-5).c*[\(RS\\_-](#page-22-0)*

<span id="page-76-1"></span>**[SWS\_StbM\_00316]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1) and [\[SWS\\_StbM\\_00307\]](#page-71-4)) for the Time Base, the application collects the contents of the header of the Offset Time Base Record Table (refer to [\[SWS\\_StbM\\_00311\]](#page-73-2) by calling [StbM\\_GetOffsetTimeRecordHead](#page-107-5).c*[\(RS\\_TS\\_-](#page-22-0)*

<span id="page-76-2"></span>**[SWS\_StbM\_00317]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1) and [\[SWS\\_StbM\\_00307\]](#page-71-4)) for the Time Base, the StbM shall notify the Application by calling SyncTimeRecordBlockCallback<TimeBase> in the next [StbM\\_MainFunction](#page-121-8) call cycle block by block (i.e., repeatedly) for all unread blocks (i.e., containing data that has yet not been passed to the Application), starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order), the block containing the newest data shall be

The StbM shall ensure data integrity: a block shall not be passed if it currently being overwritten and a block that is passed shall be prevented from being overwritten until

<span id="page-76-3"></span>**[SWS\_StbM\_00318]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-72-1) and [\[SWS\\_StbM\\_00307\]](#page-71-4)) for the Time Base, the StbM shall notify the Application by calling OffsetTimeRecordBlockCallback<TimeBase> in the next [StbM\\_MainFunction](#page-121-8) call cycle block by block (i.e., repeatedly) for all unread blocks (i.e., containing data that has yet not been passed to the Application), starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order), the block containing the newest data

The StbM shall ensure data integrity: a block shall not be passed if it currently being overwritten and a block that is passed shall be prevented from being overwritten until

[Figure](#page-77-2) [7.11](#page-77-2) outlines the basic concept of the "Time Validation" feature. Time Slaves, Time Masters and Time Gateways collect information on the time synchronization process from the corresponding Timesync modules, to allow for, e.g. predicting the Global Time of Sync ingress events based on their local instance of the Global Time (by using the Synclocal Time Tuple) and make this information available to the application (i.e. to an SWC). In doing so one application can check peer-wise whether a Master and a

The predictions, etc. may be locally analyzed by the application to detect any impairments quickly with the desired safety integrity. Furthermore, information on the time synchronization process between all Time Masters and Slaves that participate in the

77 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*[TS\\_00034\)](#page-22-0)*

*[00034\)](#page-22-0)*

passed last.

shall be passed last.

processed by the Application.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

processed by the Application.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

neighboring Slave agree upon the current Global Time.

<span id="page-76-0"></span>**7.3.12.3 Time Validation Support**

"Time Validation" is also shared with a Validator SWC which may run anywhere in the network, e.g. on the Global Time Master. The Validator SWC has therefore global system view which allows the Validator to check whether a coherent time base is established among all peers or not. The Validator constitutes simultaneously a single authorization instance that can assess the safety integrity of the overall system with the desired ASIL. The Validator receives the necessary information from all entities via

The Time Validation feature only provides service interfaces to the application. The feedback channel and the actual validation performed by the respective SWCs is not

<span id="page-77-2"></span>**Figure 7.11: : Concept of Time Validation**

<span id="page-77-0"></span>**[SWS\_StbM\_00465]** dThe StbM shall record timing data for Time Validation for Synchronized Time Bases (refer to [StbMSynchronizedTimeBase](#page-173-1)), which have Time Validation enabled (i.e., [StbMTimeValidation](#page-190-1) is configured).c*[\(RS\\_TS\\_00034\)](#page-22-0)*

• which has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-77-0)) and

• which is mapped to a Slave Communication Port in a Timesync module

78 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

standardized in AUTOSAR. It is done in a user defined way on application level.

a user defined feedback channel.

**7.3.12.3.1 Record Tables**

**7.3.12.3.1.1 Time Slave/Master**

<span id="page-77-1"></span>**[SWS\_StbM\_00466]** dFor each Time Base,

the StbM shall manage a Time Slave Validation Record Table (refer to [Ta-](#page-78-2)

• of type StbM\_<bus>TimeSlaveMeasurementType (refer to

**Block Structure Type Description**

TimingData[0] MeasurementType to capture Time Slave

**Block 0** <bus>Slave- StbM\_<bus>TimeSlave- Bus specific structure

**Table 7.5: Time Slave Validation Record Table**

<span id="page-78-0"></span>**[SWS\_StbM\_00467]** dThe type of the blocks in the Time Slave Validation Record Table (refer to [\[SWS\\_StbM\\_00466\]](#page-77-1)) shall depend on the Timesync Module, which provides the data for the Time Slave Validation Record Table of

(which provides timing record data) (of block in the "Slave Validation Record Table") **CanTSyn** [StbM\\_CanTimeSlaveMeasurementType](#page-160-2)

**FrTSyn** [StbM\\_FrTimeSlaveMeasurementType](#page-159-2)

**EthTSyn** [StbM\\_EthTimeSlaveMeasurementType](#page-158-4)

• which has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-77-0)) and

• which is mapped to a Master Communication Port in a Timesync module

the StbM shall manage a Time Master Validation Record Table (refer to [Ta-](#page-79-1)

79 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Table 7.6: Type Mapping for Time Slave Validation Record Table**

[ble](#page-78-2) ["Time Slave Validation Record Table"](#page-78-2)), which holds

• N blocks (refer to [\[SWS\\_StbM\\_00470\]](#page-81-0)

**Element**

**Block 1** <bus>Slave- StbM\_<bus>TimeSlave-

TimingData[1] MeasurementType

[\[SWS\\_StbM\\_00467\]](#page-78-0).

the corresponding Time Base.

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

**Timesync Module Type**

(by [StbM\\_CanSetSlaveTimingData](#page-110-5))

(by [StbM\\_FrSetSlaveTimingData](#page-110-6))

(by [StbM\\_EthSetSlaveTimingData](#page-111-5))

<span id="page-78-1"></span>**[SWS\_StbM\_00468]** dFor each Time Base,

[ble](#page-79-1) ["Time Master Validation Record Table"](#page-79-1)), which holds

<span id="page-78-2"></span>c*[\(RS\\_TS\\_00034\)](#page-22-0)*

... **Block N** (= StbMTime-Validation-RecordTable-BlockCount-1) AUTOSAR CP R22-11

Validation recording

data

• of type StbM\_<bus>TimeMasterMeasurementType (refer to

**Block Structure Type Description**

TimingData[0] MeasurementType to capture Validation

**Block 0** <bus>Master- StbM\_<bus>TimeMaster- Bus specific structure

**Table 7.7: Time Master Validation Record Table**

<span id="page-79-0"></span>**[SWS\_StbM\_00469]** dThe type of the blocks in the Time Master Validation Record Table (refer to [\[SWS\\_StbM\\_00468\]](#page-78-1)) shall depend on the Timesync Module, which provides the data for the Time Master Validation Record Table of

(which provides timing record data) (of block in the "Master Validation Record Table") **CanTSyn** [StbM\\_CanTimeMasterMeasurementType](#page-158-5)

**FrTSyn** [StbM\\_FrTimeMasterMeasurementType](#page-157-2)

**EthTSyn** [StbM\\_EthTimeMasterMeasurementType](#page-156-4)

**Table 7.8: Type Mapping for Time Master Validation Record Table**

**Note:** The <bus>TSynSynchronizedTimeBaseRef parameter in the configuration of the Timesync Modules defines, which Timesync module is linked to which Time Base in the StbM, and hence determines which Timesync Module provides the data for the Time Master Validation Record Table / Time Slave Validation

**Note:** If the StbM is configured to be a Time Gateway for a Time Base with Time

80 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

• N blocks (refer to [\[SWS\\_StbM\\_00470\]](#page-81-0)

**Element**

**Block 1** <bus>Master- StbM\_<bus>TimeMaster-

TimingData[1] MeasurementType

[\[SWS\\_StbM\\_00469\]](#page-79-0)).

the corresponding Time Base.

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

**Timesync Module Type**

(by [StbM\\_CanSetMasterTimingData](#page-112-4))

(by [StbM\\_FrSetMasterTimingData](#page-112-5))

(by [StbM\\_EthSetMasterTimingData](#page-113-5))

Record Table of the Time Base.

Validation enabled, the StbM maintains

• one Time Master Validation Record Table

<span id="page-79-1"></span>c*[\(RS\\_TS\\_00034\)](#page-22-0)*

... **Block N** (= StbMTime-Validation-RecordTable-BlockCount-1) AUTOSAR CP R22-11

recording data of a Time Master

MeasurementType Time Validation

recording data of a PdelayInitiator

• and one Time Slave Validation Record Table

• has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-77-0)) and

to [Table](#page-80-2) ["Pdelay Initiator Validation Record Table"](#page-80-2)), which holds

• of type [StbM\\_PdelayInitiatorMeasurementType](#page-161-2).

**Block 1** pdelayInitiatorData[1] StbM\_PdelayInitiator-

• has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-77-0)) and

to [Table](#page-81-2) ["Pdelay Responder Validation Record Table"](#page-81-2)), which holds

• of type [StbM\\_PdelayResponderMeasurementType](#page-162-2).

• is mapped to a Slave Communication Port on an Ethernet Time Domain

the StbM shall manage a Pdelay Initiator Validation Record Table (refer

**Block Structure Type Description**

MeasurementType

<span id="page-80-2"></span>**Block 0** pdelayInitiatorData[0] StbM\_PdelayInitiator- Structure to capture

**Table 7.9: Pdelay Initiator Validation Record Table**

• is mapped to a Master Communication Port on an Ethernet Time Domain

the StbM shall manage a Pdelay Responder Validation Record Table (refer

81 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**7.3.12.3.1.2 Pdelay Initiator/Responder**

<span id="page-80-0"></span>**[SWS\_StbM\_00522]** dFor each Time Base, which

• N blocks (refer to [\[SWS\\_StbM\\_00470\]](#page-81-0)

<span id="page-80-1"></span>**[SWS\_StbM\_00523]** dFor each Time Base, which

• N blocks (refer to [\[SWS\\_StbM\\_00470\]](#page-81-0)

**Element**

for that Time Base.

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

... **Block N** (= StbMTime-Validation-RecordTable-BlockCount-1)

MeasurementType Time Validation

**Block Structure Type Description**

MeasurementType

<span id="page-81-2"></span>**Block 0** pdelayResponderData[0] StbM\_PdelayResponder- Structure to capture

**Table 7.10: Pdelay Responder Validation Record Table**

shall contain as many blocks as configured by [StbMTimeValidation-](#page-190-2)

<span id="page-81-1"></span>**[SWS\_StbM\_00471]** dIf Time Validation is enabled for a Time Base (refer to [\[SWS\\_StbM\\_00465\]](#page-77-0)), upon invocation of StbM\_<bus>SetSlaveTimingData() the StbM shall copy the content of the structure, which is passed by parameter measure DataPtr, to the next free <bus>SlaveTimingData block of the "Slave Validation

82 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Block 1** pdelayResponderData[1] StbM\_PdelayResponder-

**Element**

... **Block N** (= StbMTime-Validation-RecordTable-BlockCount-1)

**7.3.12.3.1.3 Common**

<span id="page-81-0"></span>**[SWS\_StbM\_00470]** dEach

• Slave Validation Record Table

• Master Validation Record Table

• Pdelay Initiator Validation Record Table

• Pdelay Responder Validation Record Table

Record Table" of that Time Base (refer to [\[SWS\\_StbM\\_00466\]](#page-77-1).

The StbM shall then shall set the value of the block element

(refer to [\[SWS\\_StbM\\_00466\]](#page-77-1))

(refer to [\[SWS\\_StbM\\_00468\]](#page-78-1))

(refer to [\[SWS\\_StbM\\_00522\]](#page-80-0))

(refer to [\[SWS\\_StbM\\_00523\]](#page-80-1))

**7.3.12.3.2.1 Time Slave/Master**

[RecordTableBlockCount](#page-190-2).c*[\(RS\\_TS\\_00034\)](#page-22-0)*

**7.3.12.3.2 Time Validation Snapshot Conditions**

AUTOSAR CP R22-11

recording data of a PdelayResponder

• <bus>SlaveTimingData.referenceGlobalTimestamp as TLSYNC (refer to

• <bus>SlaveTimingData.referenceLocalTimestamp as TVSYNC (refer to

(i.e., to the value of the Synclocal Time Tuple as set by the preceding call of [StbM\\_-](#page-99-4)

<span id="page-82-0"></span>**[SWS\_StbM\_00472]** dIf no free block is available in the Slave Validation Record Table of a Time Base (refer to [\[SWS\\_StbM\\_00466\]](#page-77-1) (i.e., all blocks have been written and no notification via operation SetSlaveTimingData of port TimeBaseProvider Notification\_{bus}\_{TimeBase} has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data

<span id="page-82-1"></span>**[SWS\_StbM\_00473]** dIf Time Validation is enabled for a Time Base (refer to [\[SWS\\_StbM\\_00465\]](#page-77-0)), upon invocation of StbM\_<bus>SetMasterTimingData the StbM shall copy the content of the structure, which is passed by parameter measure DataPtr, to the next free block <bus>MasterTimingData of the Master Validation Record Table of that Time Base (refer to [\[SWS\\_StbM\\_00468\]](#page-78-1).c*[\(RS\\_TS\\_-](#page-22-0)*

<span id="page-82-2"></span>**[SWS\_StbM\_00474]** dIf no free block is available in a Master Validation Record Table of a Time Base (refer to [\[SWS\\_StbM\\_00468\]](#page-78-1) (i.e., all blocks have been written and no notification via SetMasterTimingData of port TimeBaseProviderNotification\_{bus}\_{TB\_Name} has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invo-

**Note:** From the implementation point of view, this mechanism belongs to a ring buffer

the StbM shall check within each [StbM\\_MainFunction](#page-121-8) call, if new blocks (i.e., containing data that has not yet been passed to the application) have been written in the

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation SetSlaveTimingData of port TimeBaseProviderNoti-

The StbM shall pass the blocks starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

83 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

upon invocation of StbM\_<bus>SetSlaveTimingData.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

cation of StbM\_<bus>SetMasterTimingData.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-82-3"></span>**[SWS\_StbM\_00475]** dFor each Time Base,

fication\_{bus}\_{TimeBase}.

<span id="page-82-4"></span>**[SWS\_StbM\_00476]** dFor each Time Base,

concept in case data cannot be forwarded to the application fast enough.

• which has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-77-0)) and

• for which the StbM is configured as a Time Slave or Time Gateway

Slave Validation Record Table (refer to [\[SWS\\_StbM\\_00466\]](#page-77-1).

block containing the newest data shall be passed last.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

[\[SWS\\_StbM\\_00438\]](#page-43-2)) and

[BusSetGlobalTime](#page-99-4)).c*[\(RS\\_TS\\_00034\)](#page-22-0)*

[\[SWS\\_StbM\\_00438\]](#page-43-2)).

*[00034\)](#page-22-0)*

• which has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-77-0)) and

• for which the StbM is configured as a Time Master or Time Gateway

Validation Record Table (refer to [\[SWS\\_StbM\\_00468\]](#page-78-1).

fication\_{bus}\_{TimeBase}.

**7.3.12.3.2.2 Pdelay Initiator/Responder**

[\[SWS\\_StbM\\_00522\]](#page-80-0).c*[\(RS\\_TS\\_00034\)](#page-22-0)*

[\[SWS\\_StbM\\_00522\]](#page-80-0).

[Notification\\_Eth](#page-130-8).

<span id="page-83-1"></span>**[SWS\_StbM\_00479]** dFor each Time Base, which

the StbM shall check within each [StbM\\_MainFunction](#page-121-8), if new blocks (i.e., containing data that has not yet been passed to the application) have been written to the Master

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation SetMasterTimingData of port TimeBaseProviderNoti-

The StbM shall pass the blocks starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

<span id="page-83-0"></span>**[SWS\_StbM\_00478]** dIf Time Validation is enabled for a Time Base (refer to [\[SWS\\_StbM\\_00465\]](#page-77-0)), upon invocation of [StbM\\_EthSetPdelayInitiatorData](#page-114-5) the StbM shall write the content of the structure, which is passed by parameter [mea](#page-114-6)[sureDataPtr](#page-114-6), to the next free block pdelayInitiatorData of the corresponding Pdelay Initiator Validation Record Table of that Time Base (refer to

<span id="page-83-2"></span>**[SWS\_StbM\_00524]** dIf no free block is available in the Pdelay Initiator Validation Record Table of a Time Base (refer to [\[SWS\\_StbM\\_00522\]](#page-80-0) (i.e., all blocks have been written and no notification via operation [SetPdelayInitiatorData](#page-141-0) of port [TimeBaseProviderNotification\\_Eth](#page-130-8) has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invocation of [StbM\\_EthSetPdelayInitiatorData](#page-114-5).c*[\(RS\\_TS\\_00034\)](#page-22-0)*

block containing the newest data shall be passed last.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

• has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-77-0)) and

block containing the newest data shall be passed last.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

• is mapped to a Slave Communication Port on an Ethernet Time Domain,

the StbM shall check within each [StbM\\_MainFunction](#page-121-8), if new blocks (i.e., containing data that has not yet been passed to the application) have been written to the Pdelay Initiator Validation Record Table of a Time Base (refer to

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation [SetPdelayInitiatorData](#page-141-0) of port [TimeBaseProvider-](#page-130-8)

The StbM shall pass the blocks starting with the block containing the oldest data and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

84 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-84-1"></span>**[SWS\_StbM\_00480]** dIf Time Validation is enabled for a Time Base (refer to [\[SWS\\_StbM\\_00465\]](#page-77-0)), upon invocation of [StbM\\_EthSetPdelayResponderData](#page-115-5) the StbM shall write the content of the structure, which is passed by parameter [mea](#page-115-6)[sureDataPtr](#page-115-6), to the next free block PdelayResponderData of the corresponding Pdelay Responder Validation Record Table of that Time Base (refer to

<span id="page-84-3"></span>**[SWS\_StbM\_00525]** dIf no free block is available in the Pdelay Responder Validation Record Table of a Time Base (refer to [\[SWS\\_StbM\\_00523\]](#page-80-1) (i.e., all blocks have been written and no notification via operation [SetPdelayResponderData](#page-141-1) of port [TimeBaseProviderNotification\\_Eth](#page-130-8) has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invocation of [StbM\\_EthSetPdelayResponderData](#page-115-5).c*[\(RS\\_TS\\_00034\)](#page-22-0)*

• has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-77-0)) and

Responder Validation Record Table (refer to [\[SWS\\_StbM\\_00523\]](#page-80-1).

block containing the newest data shall be passed last.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-84-0"></span>**[SWS\_StbM\_00477]** dThe StbM shall ensure data integrity of the blocks in the

If a block is currently being overwritten, it shall not be passed to the application.

85 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

• is mapped to a Master Communication Port on an Ethernet Time Domain,

the StbM shall check within each [StbM\\_MainFunction](#page-121-8), if new blocks (i.e., containing data that has not yet been passed to the application) have been written to the Pdelay

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation [SetPdelayResponderData](#page-141-1) of port [TimeBaseProvider-](#page-130-8)

The StbM shall pass the blocks starting with the block containing the oldest data and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

[\[SWS\\_StbM\\_00523\]](#page-80-1).c*[\(RS\\_TS\\_00034\)](#page-22-0)*

[Notification\\_Eth](#page-130-8).

**7.3.12.3.2.3 Common**

<span id="page-84-2"></span>**[SWS\_StbM\_00481]** dFor each Time Base, which

• Slave Validation Record Table

• Master Validation Record Table

• Pdelay Initiator Validation Record Table

• Pdelay Responder Validation Record Table

(refer to [\[SWS\\_StbM\\_00466\]](#page-77-1))

(refer to [\[SWS\\_StbM\\_00468\]](#page-78-1))

(refer to [\[SWS\\_StbM\\_00522\]](#page-80-0))

(refer to [\[SWS\\_StbM\\_00523\]](#page-80-1)).

If a block is currently passed to the application, it shall not be overwritten until

The Freshness Value (FV) refers to a monotonic counter that is used to ensure freshness of the authenticated time synchronization messages. Such a monotonic counter could be realized by means of individual message counters, called Freshness Counter, or by a time stamp value called Freshness Timestamp. Freshness Values are to be derived from a Freshness Value Manager (FVM). The role of StbM here is to act as an

More information about handling the FV can be found in [\[8,](#page-16-10) AUTOSAR Specification of

The FVM can be a SWC with which StbM will communicate through an Rte interface, or it can be a CDD, in which case the Api's need to be explicitly added in the StbM

<span id="page-85-2"></span>**[SWS\_StbM\_00541]**{DRAFT} dThe StbM shall support the Freshness Values for a Time Base, if [StbMQueryFreshnessValue](#page-196-0) is set to a value different than NONE.

<span id="page-85-3"></span>**[SWS\_StbM\_00542]**{DRAFT} dIf [StbMQueryFreshnessValue](#page-196-0) is set to CFUNC, the

86 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

shall call the corresponding configurable interfaces (refer to chapter 8.6.3):

processed by the application.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

interface between the <Bus>TSyn modules and the FVM.

<span id="page-85-0"></span>**7.3.13 Freshness Value**

Secure Onboard Communication]

• [StbM\\_GetTxFreshness](#page-117-5)

• [StbM\\_GetRxFreshness](#page-120-4)

• [GetTxFreshnessFct](#page-126-5)

• [GetRxFreshnessFct](#page-127-3)

• [SPduTxConfirmationFct](#page-125-6)

• [StbM\\_SPduTxConfirmation](#page-119-3)

• [GetTxFreshnessTruncDataFct](#page-126-6)

and return the same return value as those.c*[\(RS\\_TS\\_00039\)](#page-23-2)*

• [StbM\\_GetTxFreshnessTruncData](#page-118-4)

<span id="page-85-1"></span>**7.3.13.1 General**

configuration.

c*[\(RS\\_TS\\_00039\)](#page-23-2)*

functions:

<span id="page-86-2"></span>**[SWS\_StbM\_00543]**{DRAFT} dIf [StbMQueryFreshnessValue](#page-196-0) is set to SERVICE,

Rationale: StbM should not take any action on the return of the configurable/service

User defined Time Base Providers are implemented by a CDD module. Details of the interaction between the StbM and such a CDD module are described in section "Interfacing with StbM module" of [\[9,](#page-16-11) "Complex Driver Design and Integration Guideline"].

The StbM needs to ensure the precision of Synchronized Time Bases (i.e. the Global Time). Therefore, it needs to ensure processing APIs reporting current timestamps without any delay, even so APIs need to support Master/Satellite-approach according to [\[10,](#page-16-12) "Guide to BSW Distribution"]. This is only possible in a synchronous processing directly in the caller context. Means all these APIs are executed in different context and StbM needs to protect the access to according data with multi-core capable means.

<span id="page-86-3"></span>**[SWS\_StbM\_00513]** dThe StbM module shall apply appropriate mechanisms to allow calls of its APIs from other partitions than its main function, e.g. by providing a StbM

**Note:** Parameter [StbMEcucPartitionRef](#page-172-1) references the partition, which the

87 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

shall call the corresponding service interfaces (refer to chapter 8.7.4):

and return the same return value as those.c*[\(RS\\_TS\\_00039\)](#page-23-2)*

<span id="page-86-0"></span>**7.3.14 Interaction with User Defined Timesync Module (CDD)**

interfaces, but return it, exactly as received, to the caller.

the functions:

• [StbM\\_GetTxFreshness](#page-117-5)

• [StbM\\_GetRxFreshness](#page-120-4)

• [GetTxFreshness](#page-145-0)

• [GetRxFreshness](#page-144-2)

• [SPduTxConfirmation](#page-146-1)

<span id="page-86-1"></span>**7.4 Multicore Distribution**

satellite.c*[\(SRS\\_BSW\\_00459\)](#page-30-1)*

[StbM\\_MainFunction](#page-121-8) function is allocated to.

• [StbM\\_SPduTxConfirmation](#page-119-3)

• [GetTxFreshnessTruncData](#page-145-1)

• [StbM\\_GetTxFreshnessTruncData](#page-118-4)

<span id="page-87-6"></span>**[SWS\_StbM\_00514]** dThe StbM module shall ensure to keep the synchronous contract of its APIs, even so they are called in other partitions than StbM module is assigned

<span id="page-87-4"></span>**[SWS\_StbM\_00199]** dFor any StbM API service other than [StbM\\_Init](#page-91-6) and [StbM\\_-](#page-91-7) [GetVersionInfo](#page-91-7) all out parameters shall remain untouched, if an error occurs during

**Note:** For further details refer to the chapter 7.2 "Error Handling" in [\[3,](#page-16-5) SWS BSW

Section "Error Handling" of the document [\[3,](#page-16-5) SWS BSW General] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* API called with invalid time base ID STBM\_E\_PARAM 0x0A API called while StbM is not initialized STBM\_E\_UNINIT 0x0B API called with invalid pointer in parameter list STBM\_E\_PARAM\_POINTER 0x10

API disabled by configuration STBM\_E\_SERVICE\_DISABLED 0x12 API called with invalid timestamp STBM\_E\_PARAM\_TIMESTAMP 0x25 API called with invalid user data STBM\_E\_PARAM\_USERDATA 0x26

c*[\(SRS\\_BSW\\_00337,](#page-28-1) [SRS\\_BSW\\_00385,](#page-28-2) [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00327,](#page-27-0)*

88 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-87-10"></span><span id="page-87-9"></span><span id="page-87-8"></span><span id="page-87-7"></span>STBM\_E\_INIT\_FAILED 0x11

to.c*[\(SRS\\_BSW\\_00459\)](#page-30-1)*

<span id="page-87-0"></span>**7.5 Error Handling**

<span id="page-87-1"></span>**7.6 Error Classification**

the respective subsections below.

<span id="page-87-2"></span>**7.6.1 Development Errors**

StbM\_Init called with an invalid configuration

<span id="page-87-5"></span>**[SWS\_StbM\_00041]** d

*[SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-87-3"></span>**7.6.2 Runtime Errors**

There are no runtime errors.

pointer

execution of that API service.c*[\(RS\\_TS\\_00025\)](#page-22-4)*

General] and [chapter](#page-89-0) [8](#page-89-0) for API specific error handling.

consisting of five error types which may occur in BSW modules.

<span id="page-88-0"></span>**7.6.3 Transient Faults**

There are no transient faults.

<span id="page-88-1"></span>**7.6.4 Production Errors**

<span id="page-88-3"></span>**7.7 Version Check**

There are no production errors.

<span id="page-88-2"></span>**7.6.5 Extended Production Errors**

There are no extended production errors.

For details refer to the chapter 5.1.8 "Version Check" in [\[3,](#page-16-5) SWS BSW General].

89 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-89-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

Can Can\_GeneralTypes.h Can\_TimeStampType (draft) Eth Eth\_GeneralTypes.h Eth\_TimeStampQualType

Eth\_GeneralTypes.h Eth\_TimeStampType

Os.h ScheduleTableStatusRefType Os.h ScheduleTableStatusType Os.h ScheduleTableType

Gpt.h Gpt\_ValueType

Os.h StatusType Os.h TickRefType Os.h TickType

Rte\_Os\_Type.h CounterType

Std\_Types.h Std\_VersionInfoType

*Range* STBM\_E\_BUSY 0x02 The function call failed because

90 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Module Header File Imported Type*

Gpt Gpt.h Gpt\_ChannelType

Std Std\_Types.h Std\_ReturnType

**Tags:** atp.Status=draft

<span id="page-89-1"></span>**8.1 Imported types**

<span id="page-89-5"></span>**[SWS\_StbM\_00051]** d

c*[\(SRS\\_BSW\\_00301\)](#page-26-0)*

*Description* –

c*[\(RS\\_TS\\_00039\)](#page-23-2)*

*Available via* StbM.h

<span id="page-89-2"></span>**8.2 Type definitions**

<span id="page-89-4"></span>**[SWS\_StbM\_91017]**{DRAFT} d

<span id="page-89-3"></span>**8.2.1 Extension to Std\_ReturnType**

Os

AUTOSAR CP R22-11

the service is still busy

<span id="page-90-0"></span>**8.2.2 StbM\_ConfigType**

*Kind* Structure

*Available via* StbM.h

c*[\(SRS\\_BSW\\_00414\)](#page-29-0)*

<span id="page-90-3"></span>**[SWS\_StbM\_91003]** d

*Variation* – *Available via* StbM.h

<span id="page-90-4"></span>**[SWS\_StbM\_00384]** d

*Elements*

*Kind* Structure

*Available via* StbM.h

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-90-2"></span>**8.2.4 StbM\_MeasurementType**

*Name* StbM\_MeasurementType

<span id="page-90-10"></span><span id="page-90-8"></span>pathDelay

*Type* uint32

*Description* Structure which contains additional measurement data

c*[\(RS\\_TS\\_00009\)](#page-20-10)*

*Kind* Structure

*Name* StbM\_ConfigType

<span id="page-90-1"></span>**8.2.3 StbM\_VirtualLocalTimeType**

*Name* StbM\_VirtualLocalTimeType

<span id="page-90-7"></span><span id="page-90-6"></span>nanosecondsLo

nanosecondsHi

*Type* uint32

*Type* uint32

*Comment* Least significant 32 bits of the 64 bit Virtual Local Time

*Comment* Most significant 32 bits of the 64 bit Virtual Local Time

*Description* Variables of this type store time stamps of the Virtual Local Time. The unit is nanoseconds.

*Comment* Propagation delay in nanoseconds

91 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-90-9"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the StbM module.

<span id="page-90-5"></span>**[SWS\_StbM\_00249]** d

*Elements*

*Elements*

<span id="page-91-0"></span>**8.3 Function definitions**

<span id="page-91-1"></span>**8.3.1 StbM\_GetVersionInfo**

*Service Name* StbM\_GetVersionInfo

*Syntax* void StbM\_GetVersionInfo (

*Description* Returns the version information of this module.

)

<span id="page-91-5"></span>**[SWS\_StbM\_00066]** d

*Service ID [hex]* 0x05

*Return value* None

*Available via* StbM.h

*[BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00337\)](#page-28-1)*

c*[\(SRS\\_BSW\\_00407\)](#page-29-1)*

<span id="page-91-2"></span>**8.3.2 StbM\_Init**

<span id="page-91-3"></span>**[SWS\_StbM\_00052]** d

*Service Name* StbM\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* StbM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void StbM\_Init (

)

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

This is a list of functions provided for upper layer modules.

<span id="page-91-7"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to the memory location holding the version information of the module.

<span id="page-91-4"></span>**[SWS\_StbM\_00094]** dIf development error detection for the StbM module is enabled the function [StbM\\_GetVersionInfo](#page-91-7) shall raise the development error [STBM\\_E\\_](#page-87-7) [PARAM\\_POINTER](#page-87-7) and return if versioninfo is a NULL pointer (NULL\_PTR).c*[\(SRS\\_-](#page-28-3)*

<span id="page-91-6"></span>[const StbM\\_ConfigType\\*](#page-90-9) ConfigPtr

92 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

*Description* Initializes the Synchronized Time-base Manager

c*[\(SRS\\_BSW\\_00101,](#page-26-1) [SRS\\_BSW\\_00358,](#page-28-4) [SRS\\_BSW\\_00414\)](#page-29-0)* The ECU State Manager calls the function [StbM\\_Init](#page-91-6) during the startup phase of the ECU in order to initialize the module. The StbM is not functional until this function has been called.

<span id="page-92-4"></span>**[SWS\_StbM\_00100]** dA static status variable denoting if the StbM is initialized shall be initialized with value 0 before any APIs of the StbM are called.c*[\(SRS\\_BSW\\_00406\)](#page-29-2)*

<span id="page-92-5"></span>**[SWS\_StbM\_00121]** d[StbM\\_Init](#page-91-6) shall set the static status variable to a value not

<span id="page-92-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

[StbM\\_TimeTupleType\\*](#page-150-8) timeTuple, [StbM\\_UserDataType\\*](#page-152-5) userData

*Parameters (out)* timeTuple Current time tuple that is valid at this time

<span id="page-92-9"></span><span id="page-92-8"></span><span id="page-92-7"></span>userData User data of the Time Base

*Description* Returns a time value (Local Time Base derived from Global Time Base) in standard format.

c*[\(RS\\_TS\\_00005,](#page-20-7) [RS\\_TS\\_00006,](#page-20-6) [RS\\_TS\\_00029,](#page-22-3) [RS\\_TS\\_00030,](#page-22-6) [RS\\_TS\\_00031,](#page-22-7)*

<span id="page-92-2"></span>**[SWS\_StbM\_00196]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-92-6) [GetCurrentTime](#page-92-6) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if

<span id="page-92-3"></span>**[SWS\_StbM\_00197]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-92-6) [GetCurrentTime](#page-92-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-87-7) [POINTER,](#page-87-7) if called with a NULL pointer for parameter [timeTuple](#page-92-8) or [userData](#page-92-9).c

93 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the function call).

equal to 0.c*[\(SRS\\_BSW\\_00406\)](#page-29-2)*

<span id="page-92-0"></span>**8.3.3 StbM\_GetCurrentTime**

*Service Name* StbM\_GetCurrentTime

)

*Syntax* Std\_ReturnType StbM\_GetCurrentTime (

*Parameters (in)* timeBaseId time base reference

*Return value* Std\_ReturnType E\_OK: successful

called with a parameter [timeBaseId](#page-92-7), which is

• within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-92-1"></span>**[SWS\_StbM\_00195]** d

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* StbM.h

• not configured or

*[RS\\_TS\\_00014\)](#page-21-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-93-0"></span>**8.3.4 StbM\_GetCurrentTimeExtended**

)

*Service Name* StbM\_GetCurrentTimeExtended (obsolete)

*Parameters (in)* timeBaseId time base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=obsolete

*Syntax* Std\_ReturnType StbM\_GetCurrentVirtualLocalTime (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

*Parameters (out)* localTimePtr Current Virtual Local Time value

*Description* Returns the Virtual Local Time of the referenced Time Base.

*Syntax* Std\_ReturnType StbM\_GetCurrentTimeExtended (

[StbM\\_UserDataType\\*](#page-152-5) userData

*Parameters (out)* timeStamp Current time stamp that is valid at this time

userData User data of the Time Base

*Description* Returns a time value (Local Time Base derived from Global Time Base) in extended format.

<span id="page-93-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId, [StbM\\_VirtualLocalTimeType\\*](#page-90-6) localTimePtr

<span id="page-93-6"></span>E\_NOT\_OK: failed

<span id="page-93-4"></span>**[SWS\_StbM\_00444]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-93-5) [GetCurrentVirtualLocalTime](#page-93-5) shall report to DET the development error [STBM\\_](#page-87-7)

94 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the function call).

<span id="page-93-8"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId, [StbM\\_TimeStampExtendedType\\*](#page-149-4) timeStamp,

<span id="page-93-2"></span>**[SWS\_StbM\_00200]**{OBSOLETE} d

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* StbM.h

<span id="page-93-3"></span>**[SWS\_StbM\_91006]** d

*Service ID [hex]* 0x1e

*Parameters (inout)* None

*Available via* StbM.h

c*[\(RS\\_TS\\_00006,](#page-20-6) [RS\\_TS\\_00008\)](#page-20-5)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(RS\\_TS\\_00005,](#page-20-7) [RS\\_TS\\_00014\)](#page-21-4)*

<span id="page-93-1"></span>**8.3.5 StbM\_GetCurrentVirtualLocalTime**

*Service Name* StbM\_GetCurrentVirtualLocalTime

<span id="page-93-7"></span>)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

[E\\_PARAM\\_POINTER,](#page-87-7) if called with a NULL pointer for parameter [localTimePtr](#page-93-6).c

<span id="page-94-4"></span>**[SWS\_StbM\_00445]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-93-5) [GetCurrentVirtualLocalTime](#page-93-5) shall report to DET the development error [STBM\\_](#page-87-8)

> <span id="page-94-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId, [const StbM\\_TimeStampType\\*](#page-149-5) timeStamp, [const StbM\\_UserDataType\\*](#page-152-5) userData

<span id="page-94-7"></span><span id="page-94-6"></span>timeBaseId time base reference timeStamp New time stamp

<span id="page-94-8"></span>userData New user data (if not NULL)

*Description* Allows the Customers to set the new global time that has to be valid for the system, which will

<span id="page-94-2"></span>**[SWS\_StbM\_00214]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-94-5) [SetGlobalTime](#page-94-5) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if

<span id="page-94-3"></span>**[SWS\_StbM\_00215]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-94-5) [SetGlobalTime](#page-94-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-87-7)

95 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

be sent to the busses. This function will be used if a Time Master is present in this ECU.

*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

• is not configured or

<span id="page-94-0"></span>**8.3.6 StbM\_SetGlobalTime**

*Service Name* StbM\_SetGlobalTime

)

<span id="page-94-1"></span>**[SWS\_StbM\_00213]** d

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• not configured or

c*[\(RS\\_TS\\_00029,](#page-22-3) [RS\\_TS\\_00010\)](#page-20-8)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

[E\\_PARAM,](#page-87-8) if called with a parameter [timeBaseId](#page-93-7), which

*Syntax* Std\_ReturnType StbM\_SetGlobalTime (

*Return value* Std\_ReturnType E\_OK: successful

called with a parameter [timeBaseId](#page-94-6), which is

• within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

[POINTER,](#page-87-7) if called with a NULL pointer for parameter [timeStamp](#page-94-7).c*[\(SRS\\_BSW\\_-](#page-28-3)*

<span id="page-95-3"></span>**[SWS\_StbM\_00448]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-94-5) [SetGlobalTime](#page-94-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-87-9) [TIMESTAMP,](#page-87-9) if called with a parameter [timeStamp](#page-94-7) that contains invalid elements (e.g., nanoseconds part > 999999999 ns).c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-95-4"></span>**[SWS\_StbM\_00449]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-94-5) [SetGlobalTime](#page-94-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_USER-](#page-87-10)[DATA,](#page-87-10) if called with an invalid value of parameter [userData](#page-94-8), i.e., userDataLength

> <span id="page-95-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId, [const StbM\\_TimeStampType\\*](#page-149-5) timeStamp, [const StbM\\_UserDataType\\*](#page-152-5) userData

<span id="page-95-7"></span><span id="page-95-6"></span>timeBaseId time base reference timeStamp New time stamp

immediate transmission of the Global Time.

<span id="page-95-8"></span>userData New user data (if not NULL)

E\_NOT\_OK: failed

used if a Time Master is present in this ECU. Using UpdateGlobalTime will not lead to an

*Description* Allows the Customers to set the Global Time that will be sent to the buses. This function will be

<span id="page-95-2"></span>**[SWS\_StbM\_00340]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-95-5) [UpdateGlobalTime](#page-95-5) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if

96 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*[00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

> 3.c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-95-0"></span>**8.3.7 StbM\_UpdateGlobalTime**

*Service Name* StbM\_UpdateGlobalTime

)

*Syntax* Std\_ReturnType StbM\_UpdateGlobalTime (

*Return value* Std\_ReturnType E\_OK: successful

called with a parameter [timeBaseId](#page-95-6), which is

• within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-95-1"></span>**[SWS\_StbM\_00385]** d

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• not configured or

c*[\(RS\\_TS\\_00010\)](#page-20-8)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-96-4"></span>**[SWS\_StbM\_00341]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-95-5) [UpdateGlobalTime](#page-95-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-87-7) [POINTER,](#page-87-7) if called with a NULL pointer for parameter [timeStamp](#page-95-7).c*[\(SRS\\_BSW\\_-](#page-28-3)*

<span id="page-96-5"></span>**[SWS\_StbM\_00451]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-95-5) [UpdateGlobalTime](#page-95-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-87-9) [TIMESTAMP,](#page-87-9) if called with a parameter [timeStamp](#page-95-7) that contains invalid elements (e.g., nanoseconds part > 999999999 ns).c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-96-6"></span>**[SWS\_StbM\_00452]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-95-5) [UpdateGlobalTime](#page-95-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-87-10) [USERDATA,](#page-87-10) if called with an invalid value of parameter [userData](#page-95-8), i.e., userDataL-

<span id="page-96-7"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

E\_NOT\_OK: failed

*Description* Allows the Customers to set the new User Data that has to be valid for the system, which will be

<span id="page-96-2"></span>**[SWS\_StbM\_00219]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-96-7) [SetUserData](#page-96-7) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if called

<span id="page-96-3"></span>**[SWS\_StbM\_00220]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_Se](#page-96-7)[tUserData](#page-96-7) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER,](#page-87-7)

97 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[const StbM\\_UserDataType\\*](#page-152-5) userData

<span id="page-96-9"></span><span id="page-96-8"></span>userData New User Data

*[00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-96-0"></span>**8.3.8 StbM\_SetUserData**

*Service Name* StbM\_SetUserData

)

<span id="page-96-1"></span>**[SWS\_StbM\_00218]** d

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• is not configured or

with a parameter [timeBaseId](#page-96-8), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

c*[\(RS\\_TS\\_00015\)](#page-21-2)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

ength > 3.c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*Syntax* Std\_ReturnType StbM\_SetUserData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

sent to the busses.

if called with a NULL pointer for parameter [userData](#page-96-9).c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_-](#page-27-1)*

<span id="page-97-5"></span>**[SWS\_StbM\_00457]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_Se](#page-96-7)[tUserData](#page-96-7) shall report to DET the development error [STBM\\_E\\_PARAM\\_USERDATA,](#page-87-10) if called with an invalid value of parameter [userData](#page-96-9), i.e., userDataLength > 3.c

> <span id="page-97-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId, [const StbM\\_TimeStampType\\*](#page-149-5) timeStamp, [const StbM\\_UserDataType\\*](#page-152-5) userData

<span id="page-97-9"></span>userData New User Data (Or NULL if no new user data is provided)

E\_NOT\_OK: failed

*Description* Allows the Customers and the Timesync Modules to set the Offset Time and the User Data.

<span id="page-97-2"></span>**[SWS\_StbM\_00224]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-97-6) [SetOffset](#page-97-6) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if called with

<span id="page-97-3"></span>**[SWS\_StbM\_00225]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-97-6) [SetOffset](#page-97-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER,](#page-87-7) if called with a NULL pointer for parameter [timeStamp](#page-97-8).c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_-](#page-27-1)*

<span id="page-97-4"></span>**[SWS\_StbM\_00453]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-97-6) [SetOffset](#page-97-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_TIMES-](#page-87-9)

98 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-97-8"></span><span id="page-97-7"></span>timeBaseId time base reference timeStamp New offset time stamp

*[BSW\\_00323\)](#page-27-1)*

<span id="page-97-0"></span>**8.3.9 StbM\_SetOffset**

<span id="page-97-1"></span>**[SWS\_StbM\_00223]** d

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

c*[\(RS\\_TS\\_00029,](#page-22-3) [RS\\_TS\\_00013\)](#page-21-6)*

a parameter [timeBaseId](#page-97-7), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

• is not configured or

*[BSW\\_00323\)](#page-27-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* StbM\_SetOffset

*Syntax* Std\_ReturnType StbM\_SetOffset (

*Return value* Std\_ReturnType E\_OK: successful

• refers to a Synchronized or Pure Local Time Base or

)

*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

[TAMP,](#page-87-9) if called with a parameter [timeStamp](#page-97-8) that contains invalid elements (e.g.,

<span id="page-98-4"></span>**[SWS\_StbM\_00454]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-97-6) [SetOffset](#page-97-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_USERDATA,](#page-87-10) if called with an invalid value of parameter [userData](#page-97-9), i.e., userDataLength > 3.c

<span id="page-98-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

[StbM\\_TimeStampType\\*](#page-149-5) timeStamp, [StbM\\_UserDataType\\*](#page-152-5) userData

<span id="page-98-8"></span><span id="page-98-7"></span><span id="page-98-6"></span>userData Current User Data

*Description* Allows the Timesync Modules to get the current Offset Time and User Data.

E\_NOT\_OK: failed

<span id="page-98-2"></span>**[SWS\_StbM\_00229]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-98-5) [GetOffset](#page-98-5) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if called with

<span id="page-98-3"></span>**[SWS\_StbM\_00230]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-98-5) [GetOffset](#page-98-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER,](#page-87-7) if called with a NULL pointer for parameter [timeStamp](#page-98-7) or [userData](#page-98-8).c*[\(SRS\\_BSW\\_-](#page-28-3)*

99 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

nanoseconds part > 999999999 ns).c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-98-0"></span>**8.3.10 StbM\_GetOffset**

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Available via* StbM.h

a parameter [timeBaseId](#page-98-6), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

• is not configured or

*[00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* StbM\_GetOffset

*Syntax* Std\_ReturnType StbM\_GetOffset (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

c*[\(RS\\_TS\\_00012,](#page-21-5) [RS\\_TS\\_00029,](#page-22-3) [RS\\_TS\\_00031\)](#page-22-7)*

*Parameters (out)* timeStamp Current Offset Time value

• refers to a Synchronized or Pure Local Time Base or

)

<span id="page-98-1"></span>**[SWS\_StbM\_00228]** d

<span id="page-99-0"></span>**8.3.11 StbM\_BusGetCurrentTime**

<span id="page-99-2"></span>**[SWS\_StbM\_91005]**{OBSOLETE} d

*Service ID [hex]* 0x1f

*Parameters (inout)* None

*Available via* StbM.h

<span id="page-99-3"></span>**[SWS\_StbM\_00233]** d

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-99-1"></span>**8.3.12 StbM\_BusSetGlobalTime**

*Service Name* StbM\_BusSetGlobalTime

)

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* StbM\_BusGetCurrentTime (obsolete)

)

*Syntax* Std\_ReturnType StbM\_BusGetCurrentTime (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=obsolete

*Syntax* Std\_ReturnType StbM\_BusSetGlobalTime (

[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId, [StbM\\_TimeStampType\\*](#page-149-5) globalTimePtr, [StbM\\_VirtualLocalTimeType\\*](#page-90-6) localTimePtr,

<span id="page-99-7"></span>globalTimePtr Value of the local instance of the Global Time, which is sampled when the function is called localTimePtr Value of the Virtual Local Time, which is sampled when the

function is called

E\_NOT\_OK: failed

userData User data of the Time Base

c*[\(RS\\_TS\\_00005,](#page-20-7) [RS\\_TS\\_00006,](#page-20-6) [RS\\_TS\\_00029,](#page-22-3) [RS\\_TS\\_00031,](#page-22-7) [RS\\_TS\\_00014\)](#page-21-4)*

<span id="page-99-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId, [const StbM\\_TimeTupleType\\*](#page-150-8) timeTuplePtr, [const StbM\\_UserDataType\\*](#page-152-5) userDataPtr, [const StbM\\_MeasurementType\\*](#page-90-10) measureDataPtr

<span id="page-99-8"></span><span id="page-99-5"></span>timeBaseId Time Base reference timeTuplePtr Rx Time Tuple

<span id="page-99-9"></span>userDataPtr New User Data (if not NULL)

5

100 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-99-6"></span>measureDataPtr New measurement data

*Description* Returns the current Time Tuple, status and User Data of the Time Base.

[StbM\\_UserDataType\\*](#page-152-5) userData

4

<span id="page-100-0"></span>**[SWS\_StbM\_00234]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-99-4) [BusSetGlobalTime](#page-99-4) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if

**Note:** A parameter [timeBaseId](#page-99-8) within the reserved value range indicates legacy use.

<span id="page-100-1"></span>**[SWS\_StbM\_00235]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-99-4) [BusSetGlobalTime](#page-99-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-87-7)

<span id="page-100-2"></span>**[SWS\_StbM\_00455]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-99-4) [BusSetGlobalTime](#page-99-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-87-9) [TIMESTAMP,](#page-87-9) if called with a parameter [timeTuplePtr](#page-99-5) that references invalid timestamps (e.g., nanoseconds part > 999999999 ns).c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_-](#page-27-1)*

<span id="page-100-3"></span>**[SWS\_StbM\_00456]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-99-4) [BusSetGlobalTime](#page-99-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-87-10) [USERDATA,](#page-87-10) if called with a parameter [userDataPtr](#page-99-9) that references an invalid length,

101 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

i.e., userDataLength > 3.c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*Description* Allows the Time Base Provider Modules to forward the Rx Time Tuple to the StbM.

c*[\(RS\\_TS\\_00007,](#page-20-9) [RS\\_TS\\_00030,](#page-22-6) [RS\\_TS\\_00031,](#page-22-7) [RS\\_TS\\_00034\)](#page-22-0)*

E\_NOT\_OK: failed

*Return value* Std\_ReturnType E\_OK: successful

called with a parameter [timeBaseId](#page-99-7), which

• refers to a Pure Local Time Base or

• is within the reserved value range

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

[POINTER,](#page-87-7) if called with a NULL pointer for parameter

*Available via* StbM.h

• is not configured or

• [timeTuplePtr](#page-99-5)

*[00323\)](#page-27-1)*

• [measureDataPtr](#page-99-6)

<span id="page-101-0"></span>**8.3.13 StbM\_GetRateDeviation**

*Service Name* StbM\_GetRateDeviation

<span id="page-101-8"></span>)

called with a parameter [timeBaseId](#page-101-8), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*Syntax* Std\_ReturnType StbM\_GetRateDeviation (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

*Description* Returns value of the current rate deviation of a Time Base

<span id="page-101-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId, [StbM\\_RateDeviationType\\*](#page-151-7) rateDeviation

*Parameters (out)* rateDeviation Value of the current rate deviation of a Time Base

<span id="page-101-9"></span>E\_NOT\_OK: failed

<span id="page-101-4"></span>**[SWS\_StbM\_00379]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-101-6) [GetRateDeviation](#page-101-6) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if

<span id="page-101-5"></span>**[SWS\_StbM\_00380]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-101-6) [GetRateDeviation](#page-101-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-87-7) [POINTER,](#page-87-7) if called with a NULL pointer for parameter [rateDeviation](#page-101-9).c*[\(SRS\\_BSW\\_-](#page-28-3)*

> <span id="page-101-7"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId, [StbM\\_RateDeviationType](#page-151-7) rateDeviation

> > 5

102 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-101-2"></span>**[SWS\_StbM\_00378]** d

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Available via* StbM.h

• is not configured or

*[00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-101-3"></span>**[SWS\_StbM\_00390]** d

*Service ID [hex]* 0x12

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-101-1"></span>**8.3.14 StbM\_SetRateCorrection**

*Service Name* StbM\_SetRateCorrection

)

*Syntax* Std\_ReturnType StbM\_SetRateCorrection (

c*[\(RS\\_TS\\_00018\)](#page-21-3)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

<span id="page-102-7"></span><span id="page-102-6"></span>rateDeviation Value of the applied rate deviation

*Description* Allows to set the rate of a Synchronized Time Base (being either a Pure Local Time Base or

<span id="page-102-2"></span>**[SWS\_StbM\_00391]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-101-7) [SetRateCorrection](#page-101-7) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8)

<span id="page-102-3"></span>**[SWS\_StbM\_00392]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-101-7) [SetRateCorrection](#page-101-7) shall report to DET the development error STBM\_E\_SER-VICE\_DISABLED, if [StbMAllowMasterRateCorrection](#page-181-1) is set to FALSE for the corresponding Time Base, i.e., it is not allowed to call [StbM\\_SetRateCorrection](#page-101-7).c

<span id="page-102-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

<span id="page-102-5"></span>E\_NOT\_OK: failed

103 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[StbM\\_TimeDiffType\\*](#page-150-6) timeJump

E\_NOT\_OK: failed

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

not).

if called with a parameter [timeBaseId](#page-102-7), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-102-0"></span>**8.3.15 StbM\_GetTimeLeap**

*Service Name* StbM\_GetTimeLeap

<span id="page-102-8"></span>)

*Description* Returns value of Time Leap.

*Syntax* Std\_ReturnType StbM\_GetTimeLeap (

*Parameters (in)* timeBaseId Time Base reference

*Parameters (out)* timeJump Time leap value *Return value* Std\_ReturnType E\_OK: successful

<span id="page-102-1"></span>**[SWS\_StbM\_00267]** d

*Service ID [hex]* 0x13

*Parameters (inout)* None

*Available via* StbM.h

c*[\(RS\\_TS\\_00005\)](#page-20-7)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• is not configured or

c*[\(RS\\_TS\\_00018\)](#page-21-3)*

<span id="page-103-3"></span>**[SWS\_StbM\_00268]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-102-4) [GetTimeLeap](#page-102-4) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if called

<span id="page-103-4"></span>**[SWS\_StbM\_00269]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-102-4) [GetTimeLeap](#page-102-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-87-7) [POINTER,](#page-87-7) if called with a NULL pointer for parameter [timeJump](#page-102-5).c*[\(SRS\\_BSW\\_00386,](#page-28-3)*

> <span id="page-103-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId, [StbM\\_TimeBaseStatusType\\*](#page-147-7) syncTimeBaseStatus, [StbM\\_TimeBaseStatusType\\*](#page-147-7) offsetTimeBaseStatus

*Parameters (out)* syncTimeBaseStatus Status of the Synchronized (or Pure Local) Time Base offsetTimeBaseStatus Status of the Offset Time Base

<span id="page-103-7"></span><span id="page-103-6"></span>E\_NOT\_OK: failed

for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

*Description* Returns detailed status information for a Synchronized (or Pure Local) Time Base and, if called

<span id="page-103-2"></span>**[SWS\_StbM\_00264]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-103-5) [GetTimeBaseStatus](#page-103-5) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8)

104 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

with a parameter [timeBaseId](#page-102-8), which

• refers to a Pure Local Time Base or

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-103-0"></span>**8.3.16 StbM\_GetTimeBaseStatus**

*Service Name* StbM\_GetTimeBaseStatus

<span id="page-103-8"></span>)

*Syntax* Std\_ReturnType StbM\_GetTimeBaseStatus (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

if called with a parameter [timeBaseId](#page-103-8), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

• is not configured or

*[SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-103-1"></span>**[SWS\_StbM\_00263]** d

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Available via* StbM.h

• is not configured or

c*[\(RS\\_TS\\_00005\)](#page-20-7)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-104-2"></span>**[SWS\_StbM\_00386]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-103-5) [GetTimeBaseStatus](#page-103-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-87-7) [POINTER,](#page-87-7) if called with a NULL pointer for parameter [syncTimeBaseStatus](#page-103-6) or [off-](#page-103-7)

<span id="page-104-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

<span id="page-104-5"></span>timeBaseId Destination Time Base for cloning

*Description* Copies Time Base data (current time, user data, rate corrction) from Source Time Base to

asynchronuously (deferred copy of Time Base).

<span id="page-104-7"></span><span id="page-104-6"></span>cloneCfg Refines how source Time Base is cloned to destination statusMask Status flags mask for definition of relevant status flags

<span id="page-104-8"></span>statusValue Status flags value define whether cloning shall take place

Destination Time Base. The Source Time Base is identified by the parameter StbMSourceTime

E\_NOT\_OK: failed

transmission of cloned Time Base value on the bus occurs asynchronuously.

<span id="page-104-3"></span>**[SWS\_StbM\_00537]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-104-4) [CloneTimeBase](#page-104-4) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if

105 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Stb?M\_?CloneTimeBase behaves synchronuously (immediate copy of Time Base) if DEFERRED\_COPY flag of parameter cloneCfg is set to true, otherwise it behaves

Note: Even, if configured to behave synchronuously (immediate copy of Time Base), actual

[StbM\\_CloneConfigType](#page-151-8) cloneCfg, [StbM\\_TimeBaseStatusType](#page-147-7) statusMask, [StbM\\_TimeBaseStatusType](#page-147-7) statusValue

[setTimeBaseStatus](#page-103-7).c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-104-0"></span>**8.3.17 StbM\_CloneTimeBase**

*Service Name* StbM\_CloneTimeBase

)

*Sync/Async* Depends on Configuration

*Syntax* Std\_ReturnType StbM\_CloneTimeBase (

*Return value* Std\_ReturnType E\_OK: successful

Base (ECUC\_StbM\_00074).

<span id="page-104-1"></span>**[SWS\_StbM\_91012]** d

*Service ID [hex]* 0x2b

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• is not configured or

called with a parameter [timeBaseId](#page-104-5), which

• refers to an Offset Time Base or

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

• is within the reserved value range.

c*[\(RS\\_TS\\_00038\)](#page-23-0)*

*Parameters (in)*

*Reentrancy* Non Reentrant

<span id="page-105-0"></span>**8.3.18 StbM\_StartTimer**

*Service Name* StbM\_StartTimer

*Syntax* Std\_ReturnType StbM\_StartTimer (

*Return value* Std\_ReturnType E\_OK: successful

*Description* Sets a time value, which the Time Base value is compared against

)

<span id="page-105-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

<span id="page-105-7"></span>customerId Status of the Synchronized Time Base

<span id="page-105-2"></span>**[SWS\_StbM\_00296]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-105-5) [StartTimer](#page-105-5) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if called

<span id="page-105-4"></span>**[SWS\_StbM\_00406]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-105-5) [StartTimer](#page-105-5) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if called with a parameter [customerId](#page-105-7), which is not configured.c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_-](#page-27-1)*

<span id="page-105-3"></span>**[SWS\_StbM\_00298]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-105-5) [StartTimer](#page-105-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER,](#page-87-7) if called with an invalid pointer of parameter [expireTime](#page-105-8).c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_-](#page-27-1)*

106 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

<span id="page-105-8"></span>expireTime Time value relative to current Time Base value of the Notification Customer, when the Timer shall expire

[StbM\\_CustomerIdType](#page-152-6) customerId, [const StbM\\_TimeStampType\\*](#page-149-5) expireTime

<span id="page-105-6"></span>timeBaseId Time Base reference

<span id="page-105-1"></span>**[SWS\_StbM\_00272]** d

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• is not configured or

with a parameter [timeBaseId](#page-105-6), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

c*[\(RS\\_TS\\_00017\)](#page-21-0)*

*[BSW\\_00323\)](#page-27-1)*

*[BSW\\_00323\)](#page-27-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-106-7"></span>E\_NOT\_OK: Table contains no data or access invalid

<span id="page-106-0"></span>**8.3.19 StbM\_GetSyncTimeRecordHead**

*Service Name* StbM\_GetSyncTimeRecordHead

<span id="page-106-6"></span>)

*Syntax* Std\_ReturnType StbM\_GetSyncTimeRecordHead (

*Parameters (in)* timeBaseId Time Base reference

*Parameters (out)* syncRecordTableHead Header of the table *Return value* Std\_ReturnType E\_OK: Table access done

[PARAM,](#page-87-8) if called with a parameter [timeBaseId](#page-106-6), which

• refers to a Pure Local or an Offset Time Base or

• is within the reserved value range.

[Head](#page-106-7).c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

Time Base.

<span id="page-106-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

*Description* Accesses to the recorded snapshot data Header of the table belonging to the Synchronized

<span id="page-106-2"></span>**[SWS\_StbM\_00320]** dThe function [StbM\\_GetSyncTimeRecordHead](#page-106-5) shall be pre compile time configurable ON/OFF by the configuration parameter [StbMTimeRecord-](#page-171-0)

<span id="page-106-3"></span>**[SWS\_StbM\_00394]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-106-5) [GetSyncTimeRecordHead](#page-106-5) shall report to DET the development error [STBM\\_E\\_](#page-87-8)

<span id="page-106-4"></span>**[SWS\_StbM\_00405]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-106-5) [GetSyncTimeRecordHead](#page-106-5) shall report to DET the development error [STBM\\_E\\_](#page-87-7) [PARAM\\_POINTER,](#page-87-7) if called with an invalid pointer of parameter [syncRecordTable-](#page-106-7)

107 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[StbM\\_SyncRecordTableHeadType\\*](#page-154-4) syncRecordTableHead

<span id="page-106-1"></span>**[SWS\_StbM\_00319]** d

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Available via* StbM.h

[ingSupport](#page-171-0).c*[\(RS\\_TS\\_00034\)](#page-22-0)*

• is not configured or

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-107-7"></span>E\_NOT\_OK: Table contains no data or access invalid

<span id="page-107-0"></span>**8.3.20 StbM\_GetOffsetTimeRecordHead**

*Service Name* StbM\_GetOffsetTimeRecordHead

<span id="page-107-6"></span>)

*Syntax* Std\_ReturnType StbM\_GetOffsetTimeRecordHead (

*Parameters (in)* timeBaseId Time Base reference

*Parameters (out)* offsetRecordTableHead Header of the table *Return value* Std\_ReturnType E\_OK: Table access done

[PARAM,](#page-87-8) if called with a parameter [timeBaseId](#page-107-6), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

• refers to a Pure Local or a Synchronized Time Base or

[tRecordTableHead](#page-107-7).c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-107-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

*Description* Accesses to the recorded snapshot data Header of the table belonging to the Offset Time Base.

<span id="page-107-2"></span>**[SWS\_StbM\_00326]** dThe function [StbM\\_GetOffsetTimeRecordHead](#page-107-5) shall be pre compile time configurable ON/OFF by the configuration parameter [StbMTimeRecord-](#page-171-0)

<span id="page-107-3"></span>**[SWS\_StbM\_00327]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-107-5) [GetOffsetTimeRecordHead](#page-107-5) shall report to DET the development error [STBM\\_E\\_](#page-87-8)

<span id="page-107-4"></span>**[SWS\_StbM\_00404]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_GetOffsetTimeRecordHead](#page-107-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER,](#page-87-7) if called with an invalid pointer of parameter [offse-](#page-107-7)

108 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[StbM\\_OffsetRecordTableHeadType\\*](#page-155-4) offsetRecordTableHead

<span id="page-107-1"></span>**[SWS\_StbM\_00325]** d

*Service ID [hex]* 0x17

*Parameters (inout)* None

*Available via* StbM.h

[ingSupport](#page-171-0).c*[\(RS\\_TS\\_00034\)](#page-22-0)*

• is not configured or

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

E\_NOT\_OK: Operation not successful

<span id="page-108-0"></span>**8.3.21 StbM\_TriggerTimeTransmission**

*Service Name* StbM\_TriggerTimeTransmission

<span id="page-108-7"></span>)

*Syntax* Std\_ReturnType StbM\_TriggerTimeTransmission (

*Parameters (in)* timeBaseId Time Base reference

[PARAM,](#page-87-8) if called with a parameter [timeBaseId](#page-108-7), which

• refers to a Pure Local Time Base or

• is within the reserved value range.

<span id="page-108-1"></span>**8.3.22 StbM\_GetTimeBaseUpdateCounter**

*Service Name* StbM\_GetTimeBaseUpdateCounter

<span id="page-108-8"></span>)

*Syntax* uint8 StbM\_GetTimeBaseUpdateCounter (

*Parameters (in)* timeBaseId Time Base reference

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*Return value* Std\_ReturnType E\_OK: Operation successful

<span id="page-108-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId

*Description* Called by the <Upper Layer> to force the Timesync Modules to transmit the current Time Base again due to an incremented timeBaseUpdateCounter[timeBaseId]

<span id="page-108-4"></span>**[SWS\_StbM\_00349]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-108-6) [TriggerTimeTransmission](#page-108-6) shall report to DET the development error [STBM\\_E\\_](#page-87-8)

<span id="page-108-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId

*Return value* uint8 Counter value belonging to the Time Base, that indicates a Time

5

109 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Base update to the Timesync Modules

<span id="page-108-2"></span>**[SWS\_StbM\_00346]** d

*Service ID [hex]* 0x1c

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• is not configured or

<span id="page-108-3"></span>**[SWS\_StbM\_00347]** d

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*[\(RS\\_TS\\_00011\)](#page-20-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

<span id="page-109-2"></span>**[SWS\_StbM\_00348]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-108-5) [GetTimeBaseUpdateCounter](#page-108-5) shall report to DET the development error [STBM\\_E\\_](#page-87-8)

> <span id="page-109-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId, [StbM\\_MasterConfigType\\*](#page-156-5) masterConfig

*Parameters (out)* masterConfig Indicates, if system wide master functionality is supported

*Description* Indicates if the functionality for a system wide master (e.g. StbM\_SetGlobalTime) for a given

<span id="page-109-3"></span>**[SWS\_StbM\_00415]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-109-4) [GetMasterConfig](#page-109-4) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if

110 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-109-6"></span>E\_NOT\_OK: failed

*Description* Allows the Timesync Modules to detect, whether a Time Base should be transmitted

[PARAM,](#page-87-8) if called with a parameter [timeBaseId](#page-108-8), which

*Syntax* Std\_ReturnType StbM\_GetMasterConfig (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

Time Base is available or not.

• refers to a Pure Local Time Base or

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-109-0"></span>**8.3.23 StbM\_GetMasterConfig**

*Service Name* StbM\_GetMasterConfig

<span id="page-109-5"></span>)

called with a parameter [timeBaseId](#page-109-5), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-109-1"></span>**[SWS\_StbM\_91002]** d

*Service ID [hex]* 0x1d

*Parameters (inout)* None

*Available via* StbM.h

• is not configured or

c*[\(RS\\_TS\\_00029\)](#page-22-3)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* StbM.h

• is not configured or

c*[\(RS\\_TS\\_00011\)](#page-20-3)*

<span id="page-110-4"></span>**[SWS\_StbM\_00416]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-109-4) [GetMasterConfig](#page-109-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-87-7) [POINTER,](#page-87-7) if called with a NULL pointer for parameter [masterConfig](#page-109-6).c*[\(SRS\\_BSW\\_-](#page-28-3)*

<span id="page-110-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

measureDataPtr New measurement data

<span id="page-110-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

measureDataPtr New measurement data

[const StbM\\_FrTimeSlaveMeasurementType\\*](#page-159-2) measureDataPtr

E\_NOT\_OK: failed

5

111 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Description* Allows the CanTSyn Module to forward CAN specific details to the StbM.

[const StbM\\_CanTimeSlaveMeasurementType\\*](#page-160-2) measureDataPtr

E\_NOT\_OK: failed

*[00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-110-2"></span>**[SWS\_StbM\_00484]**{DRAFT} d

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_CanTSyn.h

<span id="page-110-3"></span>**[SWS\_StbM\_00485]**{DRAFT} d

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-110-1"></span>**8.3.25 StbM\_ FrSetSlaveTimingData**

*Service Name* StbM\_FrSetSlaveTimingData (draft)

)

<span id="page-110-0"></span>**8.3.24 StbM\_CanSetSlaveTimingData**

*Service Name* StbM\_CanSetSlaveTimingData (draft)

)

*Syntax* Std\_ReturnType StbM\_CanSetSlaveTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

c*[\(RS\\_TS\\_00030,](#page-22-6) [RS\\_TS\\_00031,](#page-22-7) [RS\\_TS\\_00034\)](#page-22-0)*

**Tags:** atp.Status=draft

*Syntax* Std\_ReturnType StbM\_FrSetSlaveTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

4

<span id="page-111-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

<span id="page-111-6"></span>measureDataPtr New measurement data

*Description* Allows the EthTSyn Module to forward Ethernet specific details to the StbM.

[const StbM\\_EthTimeSlaveMeasurementType\\*](#page-158-4) measureDataPtr

E\_NOT\_OK: failed

<span id="page-111-2"></span>**[SWS\_StbM\_00487]** dThe function StbM\_<bus>SetSlaveTimingData shall be pre compile time configurable ON/OFF. If the corresponding <bus>TSyn module is configured with Time Validation Support enabled (refer to parameter <bus>TSynTimeValidationSupport in <bus>TSyn module) StbM\_<bus>SetSlaveTimingData shall

<span id="page-111-3"></span>**[SWS\_StbM\_00488]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, StbM\_- <bus>SetSlaveTimingData shall report to DET the development error [STBM\\_E\\_](#page-87-8) [PARAM,](#page-87-8) if called with a parameter timeBaseId, which does not refer to a Synchro-

**Note:** A parameter [timeBaseId](#page-111-6) within the reserved value range indicates legacy use.

<span id="page-111-4"></span>**[SWS\_StbM\_00489]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, StbM\_- <bus>SetSlaveTimingData shall report to DET the development error [STBM\\_E\\_](#page-87-7) [PARAM\\_POINTER,](#page-87-7) if called with a NULL pointer for parameter measureDataPtr.c

112 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Description* Allows the FrTSyn Module to forward Flexray specific details to the StbM.

**Tags:** atp.Status=draft

c*[\(RS\\_TS\\_00030,](#page-22-6) [RS\\_TS\\_00031,](#page-22-7) [RS\\_TS\\_00034\)](#page-22-0)*

*Service Name* StbM\_EthSetSlaveTimingData (draft)

)

*Syntax* Std\_ReturnType StbM\_EthSetSlaveTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

c*[\(RS\\_TS\\_00030,](#page-22-6) [RS\\_TS\\_00031,](#page-22-7) [RS\\_TS\\_00034\)](#page-22-0)*

**Tags:** atp.Status=draft

nized Time Base.c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-111-0"></span>**8.3.26 StbM\_EthSetSlaveTimingData**

*Available via* StbM\_FrTSyn.h

<span id="page-111-1"></span>**[SWS\_StbM\_00486]**{DRAFT} d

*Service ID [hex]* 0x28

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_EthTSyn.h

be ON, otherwise OFF.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-112-0"></span>**8.3.27 StbM\_CanSetMasterTimingData**

)

*Service Name* StbM\_CanSetMasterTimingData (draft)

*Syntax* Std\_ReturnType StbM\_CanSetMasterTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

c*[\(RS\\_TS\\_00029,](#page-22-3) [RS\\_TS\\_00031,](#page-22-7) [RS\\_TS\\_00034\)](#page-22-0)*

*Service Name* StbM\_FrSetMasterTimingData (draft)

)

*Syntax* Std\_ReturnType StbM\_FrSetMasterTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

c*[\(RS\\_TS\\_00029,](#page-22-3) [RS\\_TS\\_00031,](#page-22-7) [RS\\_TS\\_00034\)](#page-22-0)*

**Tags:** atp.Status=draft

<span id="page-112-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

measureDataPtr Measurement data

*Description* Provides Flexray Timesyn module specific data for a Time Master to the StbM.

[const StbM\\_FrTimeMasterMeasurementType\\*](#page-157-2) measureDataPtr

E\_NOT\_OK: failed

113 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Tags:** atp.Status=draft

<span id="page-112-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

measureDataPtr Measurement data

*Description* Provides CAN Timesyn module specific data for a Time Master to the StbM.

[const StbM\\_CanTimeMasterMeasurementType\\*](#page-158-5) measureDataPtr

E\_NOT\_OK: failed

<span id="page-112-2"></span>**[SWS\_StbM\_00490]**{DRAFT} d

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_CanTSyn.h

<span id="page-112-3"></span>**[SWS\_StbM\_00491]**{DRAFT} d

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_FrTSyn.h

<span id="page-112-1"></span>**8.3.28 StbM\_FrSetMasterTimingData**

<span id="page-113-0"></span>**8.3.29 StbM\_EthSetMasterTimingData**

*Service Name* StbM\_EthSetMasterTimingData (draft)

)

*Syntax* Std\_ReturnType StbM\_EthSetMasterTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

c*[\(RS\\_TS\\_00029,](#page-22-3) [RS\\_TS\\_00031,](#page-22-7) [RS\\_TS\\_00034\)](#page-22-0)*

ingData shall be ON, otherwise .c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

nized Time Basec*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

**Tags:** atp.Status=draft

<span id="page-113-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

measureDataPtr Measurement data

*Description* Provides Ethernet Timesyn module specific data for a Time Master to the StbM.

[const StbM\\_EthTimeMasterMeasurementType\\*](#page-156-4) measureDataPtr

E\_NOT\_OK: failed

<span id="page-113-2"></span>**[SWS\_StbM\_00493]** dThe function StbM\_<bus>SetMasterTimingData shall be pre compile time configurable ON/OFF. If the corresponding <bus>TSyn module is configured with Time Validation Support enabled (refer to parameter <bus>TSyn TimeValidationSupport in <bus>TSyn module), StbM\_<bus>SetMasterTim-

<span id="page-113-3"></span>**[SWS\_StbM\_00494]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, StbM\_- <bus>SetMasterTimingData shall report to DET the development error [STBM\\_E\\_](#page-87-8) [PARAM,](#page-87-8) if called with a parameter timeBaseId, which does not refer to a Synchro-

<span id="page-113-4"></span>**[SWS\_StbM\_00495]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, StbM\_- <bus>SetMasterTimingData shall report to DET the development error [STBM\\_E\\_](#page-87-7) [PARAM\\_POINTER,](#page-87-7) if called with a NULL pointer for parameter measureDataPtr.c

114 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-113-1"></span>**[SWS\_StbM\_00492]**{DRAFT} d

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_EthTSyn.h

<span id="page-114-0"></span>**8.3.30 StbM\_EthSetPdelayInitiatorData**

)

*Service Name* StbM\_EthSetPdelayInitiatorData (draft)

*Syntax* Std\_ReturnType StbM\_EthSetPdelayInitiatorData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

chronized Time Basec*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-114-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

<span id="page-114-7"></span><span id="page-114-6"></span>measureDataPtr Measurement data

[const StbM\\_PdelayInitiatorMeasurementType\\*](#page-161-2) measureDataPtr

E\_NOT\_OK: failed

<span id="page-114-2"></span>**[SWS\_StbM\_00497]** dThe function [StbM\\_EthSetPdelayInitiatorData](#page-114-5) shall be pre compile time configurable ON/OFF. If the EthTSyn module is configured with Time Validation Support enabled (refer to parameter EthTSynTimeValidationSupport in EthTSyn module), [StbM\\_EthSetPdelayInitiatorData](#page-114-5) shall be ON, otherwise

<span id="page-114-3"></span>**[SWS\_StbM\_00498]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-114-5) [EthSetPdelayInitiatorData](#page-114-5) shall report to DET the development error [STBM\\_](#page-87-8) [E\\_PARAM,](#page-87-8) if called with a parameter [timeBaseId](#page-114-7), which does not refer to a Syn-

<span id="page-114-4"></span>**[SWS\_StbM\_00499]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-114-5) [EthSetPdelayInitiatorData](#page-114-5) shall report to DET the development error [STBM\\_](#page-87-7) [E\\_PARAM\\_POINTER,](#page-87-7) if called with a NULL pointer for parameter [measureDataPtr](#page-114-6).c

115 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-114-1"></span>**[SWS\_StbM\_00496]**{DRAFT} d

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Description* –

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

OFF.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_EthTSyn.h

*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-115-0"></span>**8.3.31 StbM\_EthSetPdelayResponderData**

)

*Service Name* StbM\_EthSetPdelayResponderData (draft)

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

chronized Time Basec*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323,](#page-27-1) [RS\\_TS\\_00034\)](#page-22-0)*

*Syntax* Std\_ReturnType StbM\_EthSetPdelayResponderData (

<span id="page-115-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId,

<span id="page-115-7"></span><span id="page-115-6"></span>measureDataPtr Measurement data

[const StbM\\_PdelayResponderMeasurementType\\*](#page-162-2) measureDataPtr

E\_NOT\_OK: failed

<span id="page-115-2"></span>**[SWS\_StbM\_00501]** dThe function [StbM\\_EthSetPdelayResponderData](#page-115-5) shall be pre compile time configurable ON/OFF. If the EthTSyn module is configured with Time Validation Support enabled (refer to parameter EthTSynTimeValidationSupport in EthTSyn module), [StbM\\_EthSetPdelayResponderData](#page-115-5) shall be ON, otherwise

<span id="page-115-4"></span>**[SWS\_StbM\_00502]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-115-5) [EthSetPdelayResponderData](#page-115-5) shall report to DET the development error [STBM\\_](#page-87-8) [E\\_PARAM,](#page-87-8) if called with a parameter [timeBaseId](#page-115-7), which does not refer to a Syn-

<span id="page-115-3"></span>**[SWS\_StbM\_00503]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-115-5) [EthSetPdelayResponderData](#page-115-5) shall report to DET the development error [STBM\\_](#page-87-7) [E\\_PARAM\\_POINTER,](#page-87-7) if called with a NULL pointer for parameter [measureDataPtr](#page-115-6)c

116 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-115-1"></span>**[SWS\_StbM\_00500]**{DRAFT} d

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Description* –

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

OFF.c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_EthTSyn.h

<span id="page-116-0"></span>**8.3.32 StbM\_GetBusProtocolParam**

*Service Name* StbM\_GetBusProtocolParam

<span id="page-116-10"></span>)

*Syntax* Std\_ReturnType StbM\_GetBusProtocolParam (

*Parameters (in)* timeBaseId Id of referenced Time Base

*Return value* Std\_ReturnType E\_OK: successful

nized Time Base.c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*Syntax* Std\_ReturnType StbM\_SetBusProtocolParam (

*Parameters (in)* timeBaseId Id of referenced Time Base

*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-116-1"></span>**8.3.33 StbM\_SetBusProtocolParam**

*Service Name* StbM\_SetBusProtocolParam

)

<span id="page-116-3"></span>**[SWS\_StbM\_91008]** d

*Service ID [hex]* 0x2a

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-116-8"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId, [StbM\\_ProtocolParamType\\*](#page-163-6) protocolParam

*Parameters (out)* protocolParam structure to store received Follow\_Up information TLV parameters

<span id="page-116-4"></span>**[SWS\_StbM\_00518]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-116-8) [GetBusProtocolParam](#page-116-8) shall report to DET the development error [STBM\\_E\\_](#page-87-8) [PARAM,](#page-87-8) if called with a parameter [timeBaseId](#page-116-10), which is not referring to a Synchro-

<span id="page-116-5"></span>**[SWS\_StbM\_00519]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-116-8) [GetBusProtocolParam](#page-116-8) shall report to DET the development error [STBM\\_E\\_](#page-87-7) [PARAM\\_POINTER,](#page-87-7) if called with a NULL pointer for parameter [protocolParam](#page-116-9).c

> <span id="page-116-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-147-6) timeBaseId, [const StbM\\_ProtocolParamType\\*](#page-163-6) protocolParam

> > 5

117 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-116-11"></span><span id="page-116-7"></span>protocolParam structure with Follow\_Up information TLV parameters

*Description* This API is used to get bus specific parameters from received Follow\_Up message

<span id="page-116-9"></span>E\_NOT\_OK: failed

<span id="page-116-2"></span>**[SWS\_StbM\_91007]** d

*Service ID [hex]* 0x29

*Parameters (inout)* None

*Available via* StbM.h

c*[\(RS\\_TS\\_20069\)](#page-25-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-117-8"></span><span id="page-117-6"></span>Holds the length of the provided freshness in bits

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this Freshness

STBM\_E\_BUSY: The Freshness information can temporarily not

4

<span id="page-117-2"></span>**[SWS\_StbM\_00520]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-116-6) [SetBusProtocolParam](#page-116-6) shall report to DET the development error [STBM\\_E\\_](#page-87-8) [PARAM,](#page-87-8) if called with a parameter [timeBaseId](#page-116-11), which is not referring to a Synchro-

<span id="page-117-3"></span>**[SWS\_StbM\_00521]** dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_-](#page-116-6) [SetBusProtocolParam](#page-116-6) shall report to DET the development error [STBM\\_E\\_](#page-87-7) [PARAM\\_POINTER,](#page-87-7) if called with a NULL pointer for parameter [protocolParam](#page-116-7).c

E\_NOT\_OK: failed

*Return value* Std\_ReturnType E\_OK: successful

nized Time Base.c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*Service Name* StbM\_GetTxFreshness (draft)

)

<span id="page-117-7"></span>Length

ured.c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*Syntax* Std\_ReturnType StbM\_GetTxFreshness (

<span id="page-117-5"></span>uint16 StbMFreshnessValueId, uint32\* StbMFreshnessValueLength,

uint8\* StbMFreshnessValue

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

ValueId

<span id="page-117-4"></span>**[SWS\_StbM\_00544]**{DRAFT} dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_GetTxFreshness](#page-117-5) shall report to DET the development error [STBM\\_E\\_](#page-87-8) [PARAM,](#page-87-8) if called with a parameter [StbMFreshnessValueId](#page-117-6), which is not config-

118 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Description* This API returns the freshness value from the Most Significant Bits in the first byte, of the

be provided.

*Parameters (out)* StbMFreshnessValue Holds the current freshness value *Return value* Std\_ReturnType E\_OK: request successful

Freshness array, in big endian format.

**Tags:** atp.Status=draft

<span id="page-117-0"></span>**8.3.34 StbM\_GetTxFreshness**

<span id="page-117-1"></span>**[SWS\_StbM\_91018]**{DRAFT} d

*Service ID [hex]* 0x2c

*Available via* StbM.h

c*[\(RS\\_TS\\_00039\)](#page-23-2)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* StbMFreshnessValue

*Available via* StbM.h

c*[\(RS\\_TS\\_20069\)](#page-25-1)*

*Description* This API is used to set bus specific parameters of a Time Master

Provides the truncated freshness length configured for this freshness. The caller may adapt the value if needed or can leave it unchanged if the configured length and provided length is the

Holds the truncated freshness to be included into the Secured

STBM\_E\_BUSY: The Freshness information can temporarily not

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this Freshness

<span id="page-118-2"></span>**[SWS\_StbM\_00545]**{DRAFT} dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_GetTxFreshness](#page-117-5) shall report to DET the development error [STBM\\_E\\_](#page-87-7)

[PARAM\\_POINTER,](#page-87-7) if called with a NULL pointer for parameter

*Syntax* Std\_ReturnType StbM\_GetTxFreshnessTruncData (

<span id="page-118-4"></span>uint16 StbMFreshnessValueId, uint32\* StbMFreshnessValueLength,

uint8\* StbMFreshnessValue,

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

*Parameters (inout)* Holds the length of the provided freshness in bits

StbMFreshnessValue

StbMTruncatedFreshness

*Return value* Std\_ReturnType E\_OK: request successful

**Tags:** atp.Status=draft

configured.c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*Parameters (out)* StbMFreshnessValue Holds the current freshness value StbMTruncatedFreshness

uint8\* StbMTruncatedFreshnessValue

uint32\* StbMTruncatedFreshnessValueLength,

<span id="page-118-6"></span>same.

ValueId

<span id="page-118-3"></span>**[SWS\_StbM\_00546]**{DRAFT} dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_GetTxFreshnessTruncData](#page-118-4) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-87-8) if called with a parameter [StbMFreshnessValueId](#page-117-6), which is not

119 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

be provided. *Description* This interface is used by the StbM to obtain the current freshness value. The interface function provides also the truncated freshness transmitted in the secured PDU.

PDU. The parameter is optional.

• [StbMFreshnessValueLength](#page-117-7)

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-118-0"></span>**8.3.35 StbM\_GetTxFreshnessTruncData**

)

<span id="page-118-5"></span>Length

<span id="page-118-8"></span>Value

<span id="page-118-7"></span>ValueLength

*Service Name* StbM\_GetTxFreshnessTruncData (draft)

• [StbMFreshnessValue](#page-117-8)

<span id="page-118-1"></span>**[SWS\_StbM\_91014]**{DRAFT} d

*Service ID [hex]* 0x2d

*Available via* StbM.h

c*[\(RS\\_TS\\_00039\)](#page-23-2)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-119-1"></span>**[SWS\_StbM\_00547]**{DRAFT} dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_GetTxFreshnessTruncData](#page-118-4) shall report to DET the development error

[STBM\\_E\\_PARAM\\_POINTER,](#page-87-7) if called with a NULL pointer for parameter

<span id="page-119-4"></span><span id="page-119-3"></span>uint16 StbMFreshnessValueId

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

has been initiated for transmission.

**Tags:** atp.Status=draft

ured.c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

*Description* This interface is used by the StbM to indicate that the Secured Time Synchronization Message

<span id="page-119-2"></span>**[SWS\_StbM\_00548]**{DRAFT} dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_SPduTxConfirmation](#page-119-3) shall report to DET the development error [STBM\\_E\\_](#page-87-8) [PARAM,](#page-87-8) if called with a parameter [StbMFreshnessValueId](#page-119-4), which is not config-

120 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

• [StbMFreshnessValueLength](#page-118-5)

• [StbMTruncatedFreshnessValue](#page-118-8)

*Service Name* StbM\_SPduTxConfirmation (draft) *Syntax* void StbM\_SPduTxConfirmation (

)

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

<span id="page-119-0"></span>**8.3.36 StbM\_SPduTxConfirmation**

**[SWS\_StbM\_91015]**{DRAFT} d

*Service ID [hex]* 0x2e

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* StbM.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

• [StbMTruncatedFreshnessValueLength](#page-118-7)

• [StbMFreshnessValue](#page-118-6)

Holds the truncated freshness value that was contained in the

since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification attempt.

Holds the length in bits of the truncated freshness value.

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this Freshness

STBM\_E\_BUSY: The Freshness information can temporarily not

<span id="page-120-0"></span>**8.3.37 StbM\_GetRxFreshness**

<span id="page-120-1"></span>**[SWS\_StbM\_91016]**{DRAFT} d

*Service ID [hex]* 0x2f

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* StbMFreshnessValue

*Available via* StbM.h

c*[\(RS\\_TS\\_00039\)](#page-23-2)*

*Service Name* StbM\_GetRxFreshness (draft)

)

Value

<span id="page-120-5"></span>Length

ured.c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

• [StbMFreshnessValueLength](#page-120-5)

c*[\(SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323\)](#page-27-1)*

• [StbMFreshnessValue](#page-120-6)

ValueLength

*Syntax* Std\_ReturnType StbM\_GetRxFreshness (

StbMTruncatedFreshness

StbMTruncatedFreshness

*Parameters (out)* StbMFreshnessValue Holds the current freshness value *Return value* Std\_ReturnType E\_OK: request successful

*Description* This interface is used by the StbM to query the current freshness value.

**Tags:** atp.Status=draft

[PARAM\\_POINTER,](#page-87-7) if called with a NULL pointer for parameter

<span id="page-120-4"></span>uint16 StbMFreshnessValueId,

uint16 StbMAuthVerifyAttempts, uint32\* StbMFreshnessValueLength,

uint8\* StbMFreshnessValue

const uint8\* StbMTruncatedFreshnessValue, uint32 StbMTruncatedFreshnessValueLength,

StbMFreshnessValueId Holds the identifier of the freshness value.

Secured PDU.

ValueId

<span id="page-120-2"></span>**[SWS\_StbM\_00549]**{DRAFT} dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_GetRxFreshness](#page-120-4) shall report to DET the development error [STBM\\_E\\_](#page-87-8) [PARAM,](#page-87-8) if called with a parameter [StbMFreshnessValueId](#page-117-6), which is not config-

<span id="page-120-3"></span>**[SWS\_StbM\_00550]**{DRAFT} dIf the switch [StbMDevErrorDetect](#page-170-2) is set to TRUE, [StbM\\_GetRxFreshness](#page-120-4) shall report to DET the development error [STBM\\_E\\_](#page-87-7)

121 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

be provided.

StbMAuthVerifyAttempts Holds the number of authentication verify attempts of this PDU

<span id="page-120-6"></span>Holds the length in bits of the freshness value

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

*Description* This function will be called cyclically by a task body provided by the BSW Schedule. It will

<span id="page-121-7"></span>**[SWS\_StbM\_00407]** dThe frequency of invocations of [StbM\\_MainFunction](#page-121-8) is determined by the configuration parameter [StbMMainFunctionPeriod](#page-170-1).c*[\(SRS\\_BSW\\_-](#page-26-2)*

<span id="page-121-5"></span>**[SWS\_StbM\_00107]** dIf OS is configured as triggered customer, the function [StbM\\_-](#page-121-8) [MainFunction](#page-121-8) shall synchronize the referenced OS ScheduleTable.c*[\(RS\\_TS\\_00032,](#page-22-5)*

**Note:** This section defines all interfaces, which are required to fulfill the core function-

122 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

In this chapter all interfaces required from other modules are listed.

<span id="page-121-8"></span>invoke the triggered customers and synchronize the referenced OS ScheduleTables.

<span id="page-121-0"></span>**8.4 Callback notifications**

No callback notifications defined.

<span id="page-121-1"></span>**8.5 Scheduled functions**

<span id="page-121-2"></span>**8.5.1 StbM\_MainFunction**

*Service Name* StbM\_MainFunction

*Syntax* void StbM\_MainFunction ( void )

c*[\(SRS\\_BSW\\_00172,](#page-26-2) [SRS\\_BSW\\_00373\)](#page-28-5)*

<span id="page-121-6"></span>**[SWS\_StbM\_00057]** d

*Service ID [hex]* 0x04

*[00172\)](#page-26-2)*

*[SRS\\_BSW\\_00333\)](#page-27-2)*

ality of the module.

*Available via* SchM\_StbM.h

<span id="page-121-3"></span>**8.6 Expected interfaces**

<span id="page-121-4"></span>**8.6.1 Mandatory interfaces**

parameters from received Follow\_Up message.

service to retrieve the current time value out of the

according to the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range, the remaining bits will be

Important Note: EthIf\_GetCurrentTime may be

counter (returning either the hardware timer ticks if counter is driven by hardware or the software ticks

current tick value and a previously read tick value.

synchronization count and start synchronization.

(also with respect to synchronization).

called within an exclusive area.

when user drives counter).

parameters of a Follow\_Up message prior transmission. The API is called within StbM\_SetBus ProtocolParam which provides the content of the

structure protocolParam.

HW registers.

filled with 0.

**Tags:** atp.Status=draft

<span id="page-122-1"></span>**[SWS\_StbM\_00058]** d

*API Function Header File Description*

*API Function Header File Description*

c*[\(SRS\\_BSW\\_00301,](#page-26-0) [SRS\\_BSW\\_00339\)](#page-28-6)*

<span id="page-122-0"></span>**8.6.2 Optional interfaces**

of the module.

<span id="page-122-2"></span>**[SWS\_StbM\_00059]** d

Det\_ReportError Det.h Service to report development errors.

EthTSyn\_GetProtocolParam EthTSyn.h This API is used to read FollowUp information TLV

EthTSyn\_SetProtocolParam EthTSyn.h This API is used to set FollowUp information TLV

This section defines all interfaces, which are required to fulfill an optional functionality

CanIf\_GetCurrentTime (draft) CanIf.h This service calls the corresponding CAN Driver

EthIf\_GetCurrentTime EthIf.h Returns a time value out of the HW registers

GetCounterValue Os.h This service reads the current count value of a

GetElapsedValue Os.h This service gets the number of ticks between the

GetScheduleTableStatus Os.h This service queries the state of a schedule table

SyncScheduleTable Os.h This service provides the schedule table with a

123 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Gpt\_GetTimeElapsed Gpt.h Returns the time already elapsed.

Gpt\_StartTimer Gpt.h Starts a timer channel.

c*[\(SRS\\_BSW\\_00301,](#page-26-0) [SRS\\_BSW\\_00339\)](#page-28-6)*

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

**Note:** The return value of the callback C-APIs is defined as Std\_ReturnType to follow the signature of the corresponding service APIs. According to chapter 8.4 of [\[3,](#page-16-5) SWS BSW General] the caller, i.e. the StbM, can assume, that the callback will always

[const StbM\\_SyncRecordTableBlockType\\*](#page-154-5) syncRecordTableBlock

E\_NOT\_OK: Table contains no data or access invalid

<span id="page-123-0"></span>**8.6.3 Configurable interfaces**

return E\_OK.

<span id="page-123-3"></span>**[SWS\_StbM\_00322]** d

are not fixed because they are configurable.

<span id="page-123-1"></span>**8.6.3.1 SyncTimeRecordBlockCallback**

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

<span id="page-123-2"></span>**8.6.3.2 OffsetTimeRecordBlockCallback**

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* OffsetTimeRecordBlockCallback<TimeBase>

*Syntax* Std\_ReturnType OffsetTimeRecordBlockCallback<TimeBase> (

*Parameters (inout)* None *Parameters (out)* None

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-123-5"></span>**[SWS\_StbM\_00328]** d

*[TS\\_00034\)](#page-22-0)*

*Service Name* SyncTimeRecordBlockCallback<TimeBase>

*Parameters (in)* syncRecordTableBlock Block of the table

*Return value* Std\_ReturnType E\_OK: Table access done

Synchronized Time Base.

*Syntax* Std\_ReturnType SyncTimeRecordBlockCallback<TimeBase> (

*Description* Provides a recorded snapshot data block of the measurement data table belonging to the

<span id="page-123-4"></span>**[SWS\_StbM\_00323]** dThe function SyncTimeRecordBlockCallback<timeBaseId>shall be set by the parameter [StbMSyncTimeRecordBlockCallback](#page-188-1).c*[\(RS\\_-](#page-22-0)*

5

124 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[const StbM\\_OffsetRecordTableBlockType\\*](#page-155-5) offsetRecordTableBlock

E\_NOT\_OK: Table contains no data or access invalid

4

*Description* Provides a recorded snapshot data block of the measurement data table belonging to the Offset

<span id="page-124-3"></span>**[SWS\_StbM\_00329]** dThe function OffsetTimeRecordBlockCallback<timeBaseId> shall set by the parameter [StbMOffsetTimeRecordBlockCallback](#page-188-2).c*[\(RS\\_-](#page-22-0)*

[StbM\\_TimeBaseNotificationType](#page-153-13) eventNotification

E\_NOT\_OK: failed

*Parameters (in)* eventNotification Holds the notification bits for the different Time Base related events

*Description* The callback notifies the customers, when a <TimeBase> related event occurs, which is

c*[\(RS\\_TS\\_00037,](#page-23-1) [RS\\_TS\\_00016,](#page-21-1) [SRS\\_BSW\\_00457,](#page-30-2) [SRS\\_BSW\\_00360,](#page-28-7) [SRS\\_-](#page-27-2)*

<span id="page-124-2"></span>**[SWS\_StbM\_00299]** dThe status notification callback function shall be set by the pa-

**Note:** The event notification callback might be called in interrupt context only, if there

125 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Parameters (in)* offsetRecordTableBlock Block of the table

Time Base.

*Return value* Std\_ReturnType E\_OK: Table access done

*Parameters (inout)* None *Parameters (out)* None

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-124-1"></span>**[SWS\_StbM\_00285]** d

*[TS\\_00034\)](#page-22-0)*

*Available via* StbM\_Externals.h

<span id="page-124-0"></span>**8.6.3.3 StatusNotificationCallback**

*Service Name* StatusNotificationCallback<TimeBase>

*Return value* Std\_ReturnType E\_OK: successful

enabled by the notification mask

rameter [StbMTimeNotificationCallback](#page-192-2).c*[\(RS\\_TS\\_00016\)](#page-21-1)*

is no callback configured in StbM which belongs to a SW-C.

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

*Parameters (inout)* None *Parameters (out)* None

*[BSW\\_00333\)](#page-27-2)*

*Syntax* Std\_ReturnType StatusNotificationCallback<TimeBase> (

<span id="page-125-0"></span>**8.6.3.4 <Customer>\_TimeNotificationCallback**

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

<span id="page-125-1"></span>**8.6.3.5 SPduTxConfirmationFct**

*Service Name* SPduTxConfirmationFct (draft) *Syntax* void SPduTxConfirmationFct (

)

<span id="page-125-5"></span>**[SWS\_StbM\_91022]**{DRAFT} d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* StbM\_Externals.h

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(RS\\_TS\\_00039\)](#page-23-2)*

*Parameters (inout)* None *Parameters (out)* None

*Service Name* <Customer>\_TimeNotificationCallback<TimeBase>

*Return value* Std\_ReturnType E\_OK: successful

StartTimer for the <TimeBase>

rameter [StbMTimeNotificationCallback](#page-192-2)c*[\(RS\\_TS\\_00017\)](#page-21-0)*

<span id="page-125-6"></span>uint16 StbMFreshnessValueId

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

has been initiated for transmission.

**Tags:** atp.Status=draft

*Syntax* Std\_ReturnType <Customer>\_TimeNotificationCallback<TimeBase> ( [StbM\\_TimeDiffType](#page-150-6) deviationTime

*Parameters (in)* deviationTime Difference time value when callback is called by StbM.

c*[\(RS\\_TS\\_00017,](#page-21-0) [SRS\\_BSW\\_00457,](#page-30-2) [SRS\\_BSW\\_00360,](#page-28-7) [SRS\\_BSW\\_00333\)](#page-27-2)*

E\_NOT\_OK: failed

*Description* This callback notifies the <Customer>, when a Time Base reaches the time value set by StbM\_

<span id="page-125-3"></span>**[SWS\_StbM\_00274]** dThe event notification callback function shall be set by the pa-

*Description* This interface is used by the StbM to indicate that the Secured Time Synchronization Message

<span id="page-125-4"></span>**[SWS\_StbM\_00551]**{DRAFT} dThe [SPduTxConfirmationFct](#page-125-6) function shall be set by the parameter [StbMGetTxConfFreshnessValueFuncName](#page-195-0).c*[\(RS\\_TS\\_00039\)](#page-23-2)*

126 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-125-2"></span>**[SWS\_StbM\_00273]** d

Provides the truncated freshness length configured for this freshness. The caller may adapt the value if needed or can leave it unchanged if the configured length and provided length is the

Holds the truncated freshness to be included into the Secured

STBM\_E\_BUSY: The Freshness information can temporarily not

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this Freshness

<span id="page-126-0"></span>**8.6.3.6 GetTxFreshnessTruncDataFct**

*Service Name* GetTxFreshnessTruncDataFct (draft)

)

Length

Value

*Available via* StbM\_Externals.h

<span id="page-126-1"></span>**8.6.3.7 GetTxFreshnessFct**

<span id="page-126-4"></span>**[SWS\_StbM\_91024]**{DRAFT} d

*Sync/Async* Synchronous

*Service Name* GetTxFreshnessFct (draft)

)

*Syntax* Std\_ReturnType GetTxFreshnessFct (

uint16 StbMFreshnessValueId, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength

c*[\(RS\\_TS\\_00039\)](#page-23-2)*

*[00039\)](#page-23-2)*

ValueLength

*Syntax* Std\_ReturnType GetTxFreshnessTruncDataFct (

StbMFreshnessValue

StbMTruncatedFreshness

*Return value* Std\_ReturnType E\_OK: request successful

**Tags:** atp.Status=draft

*Parameters (out)* StbMFreshnessValue Holds the current freshness value StbMTruncatedFreshness

<span id="page-126-6"></span>uint16 StbMFreshnessValueId, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength, uint8\* StbMTruncatedFreshnessValue, uint32\* StbMTruncatedFreshnessValueLength

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

*Parameters (inout)* Holds the length of the provided freshness in bits

same.

ValueId

<span id="page-126-2"></span>**[SWS\_StbM\_00552]**{DRAFT} dThe [GetTxFreshnessTruncDataFct](#page-126-6) function shall be set by the parameter [StbMGetTxTruncFreshnessValueFuncName](#page-195-1).c*[\(RS\\_TS\\_-](#page-23-2)*

<span id="page-126-5"></span>5

127 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

be provided. *Description* This interface is used by the StbM to obtain the current freshness value. The interface function provides also the truncated freshness transmitted in the secured PDU.

PDU. The parameter is optional.

<span id="page-126-3"></span>**[SWS\_StbM\_91023]**{DRAFT} d

*Sync/Async* Synchronous *Reentrancy* Reentrant

Holds the length of the provided freshness in bits

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this Freshness

STBM\_E\_BUSY: The Freshness information can temporarily not

Holds the truncated freshness value that was contained in the

since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification attempt.

Holds the length in bits of the truncated freshness value.

4

ValueId

<span id="page-127-1"></span>**[SWS\_StbM\_00553]**{DRAFT} dThe [GetTxFreshnessFct](#page-126-5) function shall be set by the

*Description* This API returns the freshness value from the Most Significant Bits in the first byte, of the

be provided.

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

*Parameters (out)* StbMFreshnessValue Holds the current freshness value *Return value* Std\_ReturnType E\_OK: request successful

Freshness array, in big endian format

parameter [StbMGetTxFreshnessValueFuncName](#page-195-2).c*[\(RS\\_TS\\_00039\)](#page-23-2)*

<span id="page-127-3"></span>uint16 StbMFreshnessValueId,

uint16 StbMAuthVerifyAttempts, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength

const uint8\* StbMTruncatedFreshnessValue, uint32 StbMTruncatedFreshnessValueLength,

StbMFreshnessValueId Holds the identifier of the freshness value.

Secured PDU.

5

128 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

StbMAuthVerifyAttempts Holds the number of authentication verify attempts of this PDU

Holds the length in bits of the freshness value

**Tags:** atp.Status=draft

*Reentrancy* Reentrant

*Parameters (inout)* StbMFreshnessValue

*Available via* StbM\_Externals.h

<span id="page-127-0"></span>**8.6.3.8 GetRxFreshnessFct**

<span id="page-127-2"></span>**[SWS\_StbM\_91025]**{DRAFT} d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* StbMFreshnessValue

*Parameters (in)*

*Service Name* GetRxFreshnessFct (draft)

)

Value

Length

ValueLength

*Syntax* Std\_ReturnType GetRxFreshnessFct (

StbMTruncatedFreshness

StbMTruncatedFreshness

*Parameters (out)* StbMFreshnessValue Holds the current freshness value

c*[\(RS\\_TS\\_00039\)](#page-23-2)*

Length

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this Freshness

STBM\_E\_BUSY: The Freshness information can temporarily not

4

ValueId

<span id="page-128-4"></span>**[SWS\_StbM\_00554]**{DRAFT} dThe [GetRxFreshnessFct](#page-127-3) function shall be set by the

This chapter defines the AUTOSAR Interfaces and Ports of the AUTOSAR Service

The interfaces and ports described here will be visible on the VFB and are used to generate the RTE between application software components and the Synchronized

be provided

*Return value* Std\_ReturnType E\_OK: request successful

**Tags:** atp.Status=draft

*Available via* StbM\_Externals.h

<span id="page-128-0"></span>**8.7 Service Interfaces**

Time-Base Manager.

<span id="page-128-1"></span>**8.7.1 Provided Ports**

<span id="page-128-3"></span>**[SWS\_StbM\_00244]** d

*Description* –

*[RS\\_TS\\_00015\)](#page-21-2)*

<span id="page-128-2"></span>**8.7.1.1 GlobalTime\_Master**

*Name* GlobalTime\_Master\_{Name}

"Synchronized Time-base Manager" (StbM).

c*[\(RS\\_TS\\_00039\)](#page-23-2)*

*Description* This interface is used by the StbM to query the current freshness value.

parameter [StbMGetRxFreshnessValueFuncName](#page-194-1).c*[\(RS\\_TS\\_00039\)](#page-23-2)*

*Kind* ProvidedPort *Interface* [GlobalTime\\_Master\\_{Name}](#page-132-8)

*Argument Value(s) Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase Identifier.value)}

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == TRUE )

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

c*[\(RS\\_TS\\_00005,](#page-20-7) [RS\\_TS\\_00035,](#page-23-3) [RS\\_TS\\_00029,](#page-22-3) [RS\\_TS\\_00010,](#page-20-8) [RS\\_TS\\_00013,](#page-21-6)*

129 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

||({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == TRUE ))&& ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128)

*Port Defined Type* [StbM\\_SynchronizedTimeBaseType](#page-147-6)

<span id="page-129-0"></span>**8.7.1.2 GlobalTime\_Slave**

*Name* GlobalTime\_Slave\_{Name}

<span id="page-129-1"></span>**8.7.1.3 GlobalTime\_StatusEvent**

c*[\(RS\\_TS\\_00035,](#page-23-3) [RS\\_TS\\_00016\)](#page-21-1)*

*Name* GlobalTime\_StatusEvent\_{TBName}

Identifier)} < 128)

*Name* StartTimer\_{TimeBase}\_{Customer}

*Kind* ProvidedPort *Interface* [StartTimer](#page-138-2)

*Kind* ProvidedPort *Interface* [GlobalTime\\_Slave\\_{Name}](#page-135-2)

*Variation* Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Argument Value(s) Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase Identifier.value)}

c*[\(RS\\_TS\\_00005,](#page-20-7) [RS\\_TS\\_00030,](#page-22-6) [RS\\_TS\\_00031,](#page-22-7) [RS\\_TS\\_00035,](#page-23-3) [RS\\_TS\\_00014\)](#page-21-4)*

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationInterface)} == SR\_INTERFACE ||

TBName = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Type* [StbM\\_SynchronizedTimeBaseType](#page-147-6)

Identifier.value)}

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128 TimeBase = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Type* [StbM\\_CustomerIdType](#page-152-6)

{ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationInterface)} == CALLBACK\_AND\_SR\_ INTERFACE)) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

*Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

*Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer/Stb

Customer = {ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer.SHORT-NAME)}

MNotificationCustomerId.value)}

130 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Port Defined Type* [StbM\\_SynchronizedTimeBaseType](#page-147-6)

*Kind* ProvidedPort *Interface* [StatusNotification](#page-132-6)

<span id="page-129-3"></span>**[SWS\_StbM\_00248]** d

*Description* –

<span id="page-129-4"></span>**[SWS\_StbM\_00290]** d

*Description* –

<span id="page-129-2"></span>**8.7.1.4 StartTimer**

<span id="page-129-5"></span>**[SWS\_StbM\_91004]** d

*Description* –

c*[\(RS\\_TS\\_00017\)](#page-21-0)*

*Port Defined Argument Value(s)*

<span id="page-130-0"></span>**8.7.2 Required Ports**

<span id="page-130-4"></span>**[SWS\_StbM\_00276]** d

*Description* –

<span id="page-130-5"></span>**[SWS\_StbM\_00387]** d

*Description* –

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Description* –

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-130-1"></span>**8.7.2.1 GlobalTime\_TimeEvent**

c*[\(RS\\_TS\\_00035,](#page-23-3) [RS\\_TS\\_00017\)](#page-21-0)*

<span id="page-130-2"></span>**8.7.2.2 GlobalTime\_Measurement**

*Name* MeasurementNotification\_{TBName}

Callback)}==NULL))

<span id="page-130-3"></span>**8.7.2.3 TimeBaseProviderNotification\_Eth**

*Name* TimeBaseProviderNotification\_Eth\_{TB\_Name} (draft)

<span id="page-130-8"></span>**Tags:** atp.Status=draft

<span id="page-130-6"></span>**[SWS\_StbM\_00458]**{DRAFT} d

*Name* GlobalTime\_TimeEvent\_{TBName}\_{CName}

Identifier)} < 128)

*Kind* RequiredPort *Interface* [TimeNotification](#page-139-6)

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer/StbMTimeNotification

*Kind* RequiredPort *Interface* [MeasurementNotification\\_{TB\\_Name}](#page-140-2)

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE) &&

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Kind* RequiredPort *Interface* [TimeBaseProviderNotification\\_Eth\\_{TB\\_Name}](#page-140-3)

TimeBaseRef->StbMSynchronizedTimeBase)}))

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

131 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

MSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) && ({ecuc(StbM/Stb MSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynSynchronized

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-130-7"></span>Callback)}==NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

CName={ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer.SHORT-NAME)}

({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == FALSE)) && ({ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) && ({ecuc(StbM/Stb MSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32) && (({ecuc(StbM/Stb MSynchronizedTimeBase/StbMTimeRecording/StbMSyncTimeRecordBlockCallback)}==NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeRecording/StbMOffsetTimeRecordBlock

<span id="page-131-0"></span>**8.7.2.4 TimeBaseProviderNotification\_Fr**

*Name* TimeBaseProviderNotification\_Fr\_{TB\_Name} (draft)

**Tags:** atp.Status=draft

<span id="page-131-1"></span>**8.7.2.5 TimeBaseProviderNotification\_Can**

*Name* TimeBaseProviderNotification\_Can\_{TB\_Name} (draft)

**Tags:** atp.Status=draft

*Kind* RequiredPort *Interface* [TimeBaseProviderNotification\\_Fr\\_{TB\\_Name}](#page-142-2)

TimeBaseRef->StbMSynchronizedTimeBase)})

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Kind* RequiredPort *Interface* [TimeBaseProviderNotification\\_Can\\_{TB\\_Name}](#page-143-2)

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

SynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}) TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Variation* ({ecuc(StbM/StbMFreshnessValueInformation/StbMQueryFreshnessValue)} == SERVICE })

132 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

MSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) && ({ecuc(StbM/Stb MSynchronizedTimeBase)} == {ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynSynchronized

MSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) && ({ecuc(StbM/Stb MSynchronizedTimeBase)} == {ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSyn

<span id="page-131-3"></span>**[SWS\_StbM\_00459]**{DRAFT} d

<span id="page-131-4"></span>**[SWS\_StbM\_00460]**{DRAFT} d

<span id="page-131-2"></span>**8.7.2.6 FreshnessManagement**

*Name* FreshnessManagement (draft)

*Description* Port for the provision of freshness for StbM. **Tags:** atp.Status=draft

*Kind* RequiredPort *Interface* [FreshnessManagement](#page-144-3)

<span id="page-131-5"></span>**[SWS\_StbM\_91019]**{DRAFT} d

*Description* –

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Description* –

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

c*[\(RS\\_TS\\_00039\)](#page-23-2)*

<span id="page-132-0"></span>**8.7.3 Sender-Receiver Interfaces**

*Name* StatusNotification

c*[\(RS\\_TS\\_00035,](#page-23-3) [RS\\_TS\\_00016\)](#page-21-1)*

<span id="page-132-2"></span>**8.7.4 Client-Server-Interfaces**

*Name* GlobalTime\_Master\_{Name}

< 128)

cloneCfg

*Direction* IN

*Variation* – statusMask

*Direction* IN

*Possible Errors* 0 E\_OK Operation successful

Base (ECUC\_StbM\_00074)

*Type* [StbM\\_CloneConfigType](#page-151-8)

*Type* [StbM\\_TimeBaseStatusType](#page-147-7)

<span id="page-132-3"></span>**8.7.4.1 GlobalTime\_Master**

<span id="page-132-4"></span>**[SWS\_StbM\_00240]** d

*Comment* – *IsService* true

*Operation* Clone

*Parameters*

*Mapped to API* [StbM\\_CloneTimeBase](#page-104-4)

*Comment* Notification about a Time Base related status change

*Type* [StbM\\_TimeBaseNotificationType](#page-153-13)

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == TRUE )

<span id="page-132-9"></span>Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-132-10"></span>1 E\_NOT\_OK Operation failed

*Comment* Copies Time Base data (current time, user data, rate correction) from Source Time Base to

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) ||

*Comment* Refines how source Time Base is cloned to destination

5

133 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-132-8"></span>|| ({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == TRUE )) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)}

Destination Time Base. The Source Time Base is identified by the parameter StbMSourceTime

({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} > 31)

<span id="page-132-7"></span><span id="page-132-6"></span>eventNotification

*Variation* –

<span id="page-132-1"></span>**8.7.3.1 StatusNotification**

<span id="page-132-5"></span>**[SWS\_StbM\_00286]** d

*IsService* false *Variation* –

*Data Elements*

4 *Comment* Status flags mask for definition of relevant status flags

*Comment* Status flags value define whether cloning shall take place

*Comment* Indicates in postbuild use case, if the StbM is actually configured as system wide master

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16)

EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}))

*Comment* Structure with Follow\_Up information TLV parameters

*Comment* Allows the Customers to set the Global Time that will be sent to the buses and modify HW

5

134 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

&&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSynGlobalTimeDomain/

registers behind the providers, if supported. This function will be used if a Time Master is

Using SetGlobalTimecan lead to an immediate transmission of the Global Time.

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} != NULL

*Type* [StbM\\_TimeBaseStatusType](#page-147-7)

*Type* [StbM\\_MasterConfigType](#page-156-5)

*Comment* Operation is used to set bus specific parameters for a Time Master

*Type* [StbM\\_ProtocolParamType](#page-163-6)

*Type* [StbM\\_TimeStampType](#page-149-5)

*Variation* – statusValue

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-132-10)

masterConfig

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-132-10)

protocolParams

*Direction* IN

*Variation* –

present in this ECU.

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-132-10)

timeStamp

*Possible Errors* [E\\_OK](#page-132-9)

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-132-9)

*Possible Errors* [E\\_OK](#page-132-9)

*Variation* –

*Parameters*

*Operation* SetGlobalTime

*Mapped to API* [StbM\\_SetGlobalTime](#page-94-5)

*Operation* SetBusProtocolParam

*Mapped to API* [StbM\\_SetBusProtocolParam](#page-116-6)

*Parameters*

*Parameters*

*Operation* GetMasterConfig

4

userData

[E\\_NOT\\_OK](#page-132-10)

timeStamp

userData

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-132-10)

rateDeviation

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-132-10)

userData

*Direction* IN

*Variation* –

not).

*Mapped to API* [StbM\\_SetRateCorrection](#page-101-7)

*Possible Errors* [E\\_OK](#page-132-9)

*Operation* SetOffset

*Possible Errors* [E\\_OK](#page-132-9)

*Variation* –

*Possible Errors* [E\\_OK](#page-132-9)

*Variation* –

*Operation* SetUserData

*Mapped to API* [StbM\\_SetUserData](#page-96-7)

*Parameters*

*Parameters*

*Operation* SetRateCorrection

*Parameters*

*Mapped to API* [StbM\\_SetOffset](#page-97-6)

*Direction* IN *Comment* – *Variation* –

*Type* [StbM\\_UserDataType](#page-152-5)

*Comment* Allows the Customers and the Timesync Modules to set the Offset Time.

*Type* [StbM\\_TimeStampType](#page-149-5)

*Type* [StbM\\_UserDataType](#page-152-5)

*Type* [StbM\\_RateDeviationType](#page-151-7)

*Comment* Allows the Customers to set the User Data that will be sent to the buses.

*Type* [StbM\\_UserDataType](#page-152-5)

5

135 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* New user data

*Comment* Value of the applied rate deviation

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} > 15 &&

*Comment* Allows to set the rate of a Synchronized Time Base (being either a Pure Local Time Base or

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32

4

*Comment* Allows the Customers to force the Timesync Modules to transmit the current Time Base due to

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32

*Comment* Allows the Customers to set the Global Time that will be sent to the buses and modify HW

c*[\(RS\\_TS\\_00005,](#page-20-7) [RS\\_TS\\_00035,](#page-23-3) [RS\\_TS\\_00010,](#page-20-8) [RS\\_TS\\_00013,](#page-21-6) [RS\\_TS\\_00015,](#page-21-2)*

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128 Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-135-4"></span><span id="page-135-3"></span><span id="page-135-2"></span>1 E\_NOT\_OK Operation failed

136 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Possible Errors* 0 E\_OK Operation successful

registers behind the providers, if supported. This function will be used if a Time Master is

Using UpdateGlobalTime will not lead to an immediate transmission of the Global Time.

an incremented timeBaseUpdateCounter

*Type* [StbM\\_TimeStampType](#page-149-5)

*Type* [StbM\\_UserDataType](#page-152-5)

*Possible Errors* [E\\_OK](#page-132-9)

*Possible Errors* [E\\_OK](#page-132-9)

*Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-132-9)

<span id="page-135-0"></span>**8.7.4.2 GlobalTime\_Slave**

<span id="page-135-1"></span>**[SWS\_StbM\_00247]** d

*Comment* – *IsService* true

*Parameters*

*Operation* UpdateGlobalTime

[E\\_NOT\\_OK](#page-132-10)

[E\\_NOT\\_OK](#page-132-10)

timeStamp

userData

present in this ECU.

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-132-10)

*[RS\\_TS\\_00011,](#page-20-3) [RS\\_TS\\_20069,](#page-25-1) [RS\\_TS\\_00038\)](#page-23-0)*

*Name* GlobalTime\_Slave\_{Name}

*Operation* TriggerTimeTransmission

*Mapped to API* [StbM\\_TriggerTimeTransmission](#page-108-6)

&&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSynGlobalTimeDomain/

*Operation* GetBusProtocolParam

*Parameters*

*Parameters*

*Parameters*

*Possible Errors* [E\\_OK](#page-135-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-135-3)

*Operation* GetCurrentTime

*Mapped to API* [StbM\\_GetCurrentTime](#page-92-6)

*Mapped to API* [StbM\\_GetBusProtocolParam](#page-116-8)

protocolParams

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-135-4)

timeTuple

userData

*Direction* OUT *Comment* – *Variation* –

*Direction* OUT *Comment* –

**Tags:** atp.Status=obsolete

*Direction* OUT *Comment* – *Variation* –

*Direction* OUT *Comment* –

*Variation* –

*Variation* {ecuc(StbM/StbMGeneral/StbMGetCurrentTimeExtendedAvailable)}

*Type* [StbM\\_UserDataType](#page-152-5)

*Type* [StbM\\_TimeStampExtendedType](#page-149-4)

*Variation* –

[E\\_NOT\\_OK](#page-135-4)

*Operation* GetCurrentTimeExtended

*Mapped to API* [StbM\\_GetCurrentTimeExtended](#page-93-8)

timeStamp

userData

*Comment* Operation is used to get bus specific parameters for a Time Master or Time Slave

*Type* [StbM\\_ProtocolParamType](#page-163-6)

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16)

EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}))

*Comment* Structure with Follow\_Up information TLV parameters

*Comment* Returns the current Time Tuple [Local Time Base derived from Global Time Base; Virtual Local

*Comment* Returns a time value (Local Time Base derived from Global Time Base) in extended format.

5

137 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Time] together with the user data of the Time Base

*Type* [StbM\\_TimeTupleType](#page-150-8)

*Type* [StbM\\_UserDataType](#page-152-5)

4

*Comment* Reads the header of the table with recorded measurement data belonging to the Offset Time

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE)

*Type* [StbM\\_OffsetRecordTableHeadType](#page-155-4)

MSynchronizedTimeBase/StbMTimeRecording/StbMOffsetTimeRecordBlock

&& ({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == FALSE)) && ({ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) && ({ecuc(Stb M/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} > 15) && {ecuc(StbM/ StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32 && ({ecuc(StbM/Stb

*Possible Errors* [E\\_OK](#page-135-3)

*Possible Errors* [E\\_OK](#page-135-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-135-3)

*Possible Errors* [E\\_OK](#page-135-3)

*Operation* GetRateDeviation

*Mapped to API* [StbM\\_GetRateDeviation](#page-101-6)

*Operation* GetSyncTimeRecordHead

*Parameters*

*Parameters*

*Parameters*

[E\\_NOT\\_OK](#page-135-4)

Callback)}==NULL) offsetRecordTableHead

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-135-4)

rateDeviation

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-135-4)

Time Base *Mapped to API* [StbM\\_GetSyncTimeRecordHead](#page-106-5)

> Callback)}==NULL) syncRecordTableHead

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-135-4)

*Comment* Header of the table

*Comment* Header of the table

*Comment* Returns value of the current rate deviation of a Time Base

*Type* [StbM\\_RateDeviationType](#page-151-7)

*Comment* Value of the current rate deviation of a Time Base

*Comment* Reads the header of the table with recorded measurement data belonging to the Synchronized

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE)

138 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Type* [StbM\\_SyncRecordTableHeadType](#page-154-4)

&& ({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == FALSE)) && ({ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) && ({ecuc(Stb M/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) && ({ecuc(StbM/

StbMSynchronizedTimeBase/StbMTimeRecording/StbMSyncTimeRecordBlock

*Operation* GetOffsetTimeRecordHead

Base *Mapped to API* [StbM\\_GetOffsetTimeRecordHead](#page-107-5)

*Comment* Returns detailed status information for a Synchronized (or Pure Local) Time Base and, if called

*Comment* Status of the Synchronized (or Pure Local) Time Base

for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

*Operation* GetTimeBaseStatus

*Variation* –

*Possible Errors* [E\\_OK](#page-135-3)

*Possible Errors* [E\\_OK](#page-135-3)

*Operation* GetTimeLeap

*Comment* Returns value of time leap. *Mapped to API* [StbM\\_GetTimeLeap](#page-102-4)

*Parameters*

*Parameters*

*[RS\\_TS\\_20069\)](#page-25-1)*

<span id="page-138-0"></span>**8.7.4.3 StartTimer**

<span id="page-138-1"></span>**[SWS\_StbM\_00409]** d

*IsService* true *Variation* –

*Name* StartTimer

*Mapped to API* [StbM\\_GetTimeBaseStatus](#page-103-5)

syncTimeBaseStatus

*Direction* OUT

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-135-4)

timeJump

*Direction* OUT

*Variation* –

*Comment* Interface, which starts a timer for a Time Base

*Possible Errors* 0 E\_OK Operation successful

[E\\_NOT\\_OK](#page-135-4)

*Variation* – offsetTimeBaseStatus

*Type* [StbM\\_TimeBaseStatusType](#page-147-7)

*Type* [StbM\\_TimeBaseStatusType](#page-147-7)

*Comment* Status of the Offset Time Base.

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32

c*[\(RS\\_TS\\_00005,](#page-20-7) [RS\\_TS\\_00035,](#page-23-3) [RS\\_TS\\_00014,](#page-21-4) [RS\\_TS\\_00017,](#page-21-0) [RS\\_TS\\_00034,](#page-22-0)*

<span id="page-138-4"></span><span id="page-138-3"></span><span id="page-138-2"></span>1 E\_NOT\_OK Operation failed

139 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Type* [StbM\\_TimeDiffType](#page-150-6)

*Comment* Time leap value

*Comment* Starts a StbM internal timer, which expires at the given expireTime and which triggers a time

*Comment* Notification, which indicates, that the timer has expired, which has been set by StartTimer

<span id="page-139-8"></span><span id="page-139-7"></span><span id="page-139-6"></span><span id="page-139-4"></span>1 E\_NOT\_OK Operation failed

*Comment* Notification, which indicates, that the timer has expired, which has been set by StbM\_StartTimer

140 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Possible Errors* 0 E\_OK Operation successful

*Type* [StbM\\_TimeDiffType](#page-150-6)

*Mapped to API* <Customer>\_TimeNotificationCallback<TimeBase>

<span id="page-139-5"></span>deviationTime

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-139-8)

*Operation* StartTimer

*Variation* –

*Possible Errors* [E\\_OK](#page-138-3)

<span id="page-139-0"></span>**8.7.4.4 TimeNotification**

*Name* TimeNotification

<span id="page-139-2"></span>**[SWS\_StbM\_00275]** d

*IsService* true *Variation* –

*Operation* NotifyTime

*Variation* –

*Possible Errors* [E\\_OK](#page-139-7)

<span id="page-139-3"></span>**[SWS\_StbM\_00339]** d

c*[\(RS\\_TS\\_00035,](#page-23-3) [RS\\_TS\\_00017\)](#page-21-0)*

<span id="page-139-1"></span>**8.7.4.5 MeasurementNotification**

*Parameters*

c*[\(RS\\_TS\\_00017\)](#page-21-0)*

*Parameters*

*Mapped to API* [StbM\\_StartTimer](#page-105-5)

notification callback.

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-138-4)

*Type* [StbM\\_TimeStampType](#page-149-5)

expireTime

*Name* MeasurementNotification\_{TB\_Name}

<span id="page-140-2"></span>Base.

*Operation* SetOffsetTimeRecordTable

*Mapped to API* OffsetTimeRecordBlockCallback<TimeBase>

offsetRecordTableBlock

*Comment* Header of the table

*Direction* IN

*Variation* –

syncRecordTableBlock

*Comment* Block of the table

*Direction* IN

*Variation* –

*Name* TimeBaseProviderNotification\_Eth\_{TB\_Name} (draft)

**Tags:** atp.Status=draft

[E\\_NOT\\_OK](#page-140-5)

<span id="page-140-0"></span>**8.7.4.6 TimeBaseProviderNotification\_Eth**

[E\\_NOT\\_OK](#page-140-5)

Base. *Mapped to API* SyncTimeRecordBlockCallback<TimeBase>

*Operation* SetSyncTimeRecordTable

*IsService* true

*Possible Errors* [E\\_OK](#page-140-4)

*Possible Errors* [E\\_OK](#page-140-4)

<span id="page-140-1"></span>**[SWS\_StbM\_00461]**{DRAFT} d

*IsService* true

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Parameters*

*Parameters*

*Comment* Notifies about the availability of a new recorded measurement data block belonging to the Time

<span id="page-140-4"></span>MSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32) TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Variation* (ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) && ({ecuc(StbM/Stb

<span id="page-140-5"></span>1 E\_NOT\_OK Operation failed

*Comment* Provides to the recorded snapshot data Block of the table belonging to the Offset Time Base.

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} > 15 &&

*Comment* Provides the recorded snapshot data Block of the table belonging to the Synchronized Time

*Comment* Notifies about the availability of a new Ethernet specific data block recorded for the Time Base.

<span id="page-140-3"></span>5

141 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16

*Type* [StbM\\_SyncRecordTableBlockType](#page-154-5)

*Type* [StbM\\_OffsetRecordTableBlockType](#page-155-5)

{ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 32

*Possible Errors* 0 E\_OK Operation successful

4 *Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

> <span id="page-141-2"></span>SynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}) TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-141-3"></span>1 E\_NOT\_OK Operation failed

*Variation* ({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* [StbM\\_EthTimeMasterMeasurementType](#page-156-4)

*Possible Errors* 0 E\_OK Operation successful

*Comment* Block of the table

*Comment* Provides the recorded data block for the pDelay Initiator of the Time Base.

*Variation* (({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* [StbM\\_PdelayInitiatorMeasurementType](#page-161-2)

*Comment* Provides the recorded data block for the pDelay Responder of the Time Base.

*Variation* (({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* [StbM\\_PdelayResponderMeasurementType](#page-162-2)

142 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Master)}!=NULL) measurementData

*Direction* IN

*Variation* –

<span id="page-141-0"></span>[E\\_NOT\\_OK](#page-141-3)

Slave)}!=NULL) measurementData

*Direction* IN

*Variation* –

Master)}!=NULL) measurementData

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-141-3)

*Comment* Block of the table

<span id="page-141-1"></span>[E\\_NOT\\_OK](#page-141-3)

*Operation* SetPdelayResponderData

*Comment* Block of the table

*Comment* Provides the recorded data block for the Time Master of the Time Base.

*Operation* SetMasterTimingData

*Operation* SetPdelayInitiatorData

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-141-2)

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-141-2)

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-141-2)

*Parameters*

*Parameters*

*Parameters*

MSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) && ({ecuc(StbM/Stb MSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSyn

*Operation* SetSlaveTimingData

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-141-2)

<span id="page-142-1"></span>**[SWS\_StbM\_00462]**{DRAFT} d

*Operation* SetMasterTimingData

*IsService* true

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-142-3)

*Mapped to API* –

*Operation* SetSlaveTimingData

*Parameters*

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Parameters*

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

Slave)}!=NULL) measurementData

*Direction* IN

*Variation* –

*Name* TimeBaseProviderNotification\_Fr\_{TB\_Name} (draft)

<span id="page-142-2"></span>**Tags:** atp.Status=draft

measurementData

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-142-4)

[E\\_NOT\\_OK](#page-141-3)

<span id="page-142-0"></span>**8.7.4.7 TimeBaseProviderNotification\_Fr**

*Comment* Block of the table

*Variation* ({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* [StbM\\_EthTimeSlaveMeasurementType](#page-158-4)

*Comment* Notifies about the availability of a new Flexray specific data block recorded for the Time Base.

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

<span id="page-142-4"></span>1 E\_NOT\_OK Operation failed

<span id="page-142-3"></span>TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

TimeBaseRef->StbMSynchronizedTimeBase)})

*Possible Errors* 0 E\_OK Operation successful

*Comment* Block of the table

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

*Variation* ({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeSlave)}!=NULL)

5

143 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Provides the recorded data block for the Time Master of the Time Base.

*Variation* ({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL)

*Type* [StbM\\_FrTimeMasterMeasurementType](#page-157-2)

MSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) && ({ecuc(StbM/Stb MSynchronizedTimeBase)} == {ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynSynchronized

4

*Type* [StbM\\_FrTimeSlaveMeasurementType](#page-159-2)

*Comment* Notifies about the availability of a new CAN specific data block recorded for the Time Base.

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

<span id="page-143-3"></span>SynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}) TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-143-4"></span>1 E\_NOT\_OK Operation failed

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeMaster)}!=NULL)

*Type* [StbM\\_CanTimeMasterMeasurementType](#page-158-5)

MSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 16) && ({ecuc(StbM/Stb MSynchronizedTimeBase)} == {ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSyn

measurementData

*Parameters*

*Possible Errors* [E\\_OK](#page-142-3)

<span id="page-143-1"></span>**[SWS\_StbM\_00463]**{DRAFT} d

*Operation* SetMasterTimingData

*IsService* true

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-143-3)

*Mapped to API* –

*Operation* SetSlaveTimingData

*Parameters*

*Parameters*

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-142-4)

<span id="page-143-0"></span>**8.7.4.8 TimeBaseProviderNotification\_Can**

*Name* TimeBaseProviderNotification\_Can\_{TB\_Name} (draft)

<span id="page-143-2"></span>**Tags:** atp.Status=draft

measurementData

*Direction* IN

*Variation* –

measurementData

*Direction* IN

[E\\_NOT\\_OK](#page-143-4)

*Possible Errors* 0 E\_OK Operation successful

*Comment* Block of the table

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

*Comment* Block of the table

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeSlave)}!=NULL)

*Type* [StbM\\_CanTimeSlaveMeasurementType](#page-160-2)

5

144 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Provides the recorded data block for the Time Master of the Time Base.

*Comment* Block of the table

4

*Variation* ({ecuc(StbM/StbMFreshnessValueInformation/StbMQueryFreshnessValue)} == SERVICE) 0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeSlave)}!=NULL) || ({ecuc(Fr

GlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTimeSlave)}!=NULL)

*Comment* The truncated freshness value from the received Secured-IPDU

*Comment* The number of authentication verify attempts for the current PDU

*Comment* Length in bits of the truncated freshness value

5

145 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* This interface is used by the StbM to obtain the current freshness value.

*Comment* Identifier of the freshness

*Type* [StbM\\_FreshnessArrayType](#page-164-2)

<span id="page-144-4"></span><span id="page-144-2"></span>2 STBM\_E\_BUSY Operation temporary failed, a freshness cannot be

TSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeSlave)}!=NULL) || ({ecuc(EthTSyn/EthTSyn

<span id="page-144-6"></span><span id="page-144-5"></span>provided at the moment.

*Variation* –

[E\\_NOT\\_OK](#page-143-4)

*Possible Errors* [E\\_OK](#page-143-3)

<span id="page-144-0"></span>**8.7.4.9 FreshnessManagement**

*Name* FreshnessManagement (draft) *Comment* Freshness Management for StbM

<span id="page-144-3"></span>**Tags:** atp.Status=draft

freshnessValueId *Type* uint16 *Direction* IN

*Variation* – truncatedFreshnessValue

*Direction* IN

*Variation* –

*Variation* – authVerifyAttempts *Type* uint16 *Direction* IN

*Type* uint32 *Direction* IN

truncatedFreshnessValueLength

<span id="page-144-1"></span>**[SWS\_StbM\_91026]**{DRAFT} d

*Operation* GetRxFreshness

*Mapped to API* [GetRxFreshnessFct](#page-127-3)

*IsService* true

*Possible Errors*

*Parameters*

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

4

*Type* [StbM\\_FreshnessArrayType](#page-164-2)

*Comment* The freshness value for this PDU

*Comment* The freshness value length in bits

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeMaster)}!=NULL) ||

*Comment* Identifier of the freshness

*Type* [StbM\\_FreshnessArrayType](#page-164-2)

*Comment* Length in bits of the freshness value

*Comment* This operation is used by the StbM to obtain the freshness that corresponds to the freshness

5

146 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeMaster)}!=NULL) ||

<span id="page-145-1"></span>ValueId. The operation provides the freshness and also the truncated freshness that shall be

({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL) || ({ecuc(Eth TSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTimeMaster)}!=NULL)

({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL) || ({ecuc(Eth TSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTimeMaster)}!=NULL)

*Variation* – freshnessValue

*Direction* OUT

*Variation* – freshnessValueLength *Type* uint32 *Direction* INOUT

*Variation* –

*Comment* Returns the freshness value in big endian format.

freshnessValueId *Type* uint16 *Direction* IN

*Variation* – freshnessValue

*Direction* OUT

*Variation* – freshnessValueLength *Type* uint32 *Direction* INOUT

*Variation* –

[E\\_NOT\\_OK](#page-144-5) [STBM\\_E\\_BUSY](#page-144-6)

*Operation* GetTxFreshnessTruncData

*Mapped to API* [GetTxFreshnessTruncDataFct](#page-126-6)

*Parameters* freshnessValueId

*Comment* Freshness value

placed into the Secured-IPDU.

<span id="page-145-0"></span>[E\\_NOT\\_OK](#page-144-5) [STBM\\_E\\_BUSY](#page-144-6)

*Possible Errors* [E\\_OK](#page-144-4)

*Possible Errors* [E\\_OK](#page-144-4)

*Parameters*

*Operation* GetTxFreshness

*Mapped to API* [GetTxFreshnessFct](#page-126-5)

4

*Type* uint16 *Direction* IN

*Variation* – freshnessValue

*Direction* OUT

*Variation* – freshnessValueLength *Type* uint32 *Direction* INOUT

*Variation* – truncatedFreshnessValue

*Direction* OUT

*Type* uint32 *Direction* INOUT

truncatedfreshnessValueLength

<span id="page-146-1"></span>has been initiated for transmission.

*Comment* Identifier of the freshness

*Variation* –

*Variation* –

freshnessValueId *Type* uint16 *Direction* IN

*Variation* –

for accessing the Synchronized Time-Base Manager service.

[E\\_NOT\\_OK](#page-144-5) [STBM\\_E\\_BUSY](#page-144-6)

*Possible Errors* [E\\_OK](#page-144-4)

*Possible Errors* [E\\_OK](#page-144-4)

c*[\(RS\\_TS\\_00039\)](#page-23-2)*

*Parameters*

*Operation* SPduTxConfirmation

*Mapped to API* [SPduTxConfirmationFct](#page-125-6)

<span id="page-146-0"></span>**8.7.5 Implementation Data Types**

*Comment* Freshness value

*Comment* Identifier of the freshness

*Type* [StbM\\_FreshnessArrayType](#page-164-2)

*Comment* Length in bits of the freshness value

*Comment* The length in bits for the truncated freshness.

*Comment* This operation is used by the StbM to indicate that the Secured Time Synchronization Message

This chapter specifies the data types which will be used for the service port interfaces

147 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeMaster)}!=NULL) ||

*Comment* The truncated freshness value that has to be placed into the Secured-IPDU

({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL) || ({ecuc(Eth TSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTimeMaster)}!=NULL)

*Type* [StbM\\_FreshnessArrayType](#page-164-2)

The implementation header defines additionally those data types, which are listed in

chapter [8.2](#page-89-2) ["Type definitions"](#page-89-2), if not included by the application types header.

<span id="page-147-0"></span>**8.7.5.1 StbM\_PortIdType**

*Kind* Structure

*Name* StbM\_PortIdType

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-147-3"></span>**[SWS\_StbM\_00142]** d

*Kind* Type *Derived from* uint16

*Variation* –

<span id="page-147-4"></span>**[SWS\_StbM\_00239]** d

*Kind* Bitfield *Derived from* uint8

*Available via* Rte\_StbM\_Type.h

<span id="page-147-2"></span>**8.7.5.3 StbM\_TimeBaseStatusType**

*Name* StbM\_TimeBaseStatusType

<span id="page-147-8"></span>clockIdentity

portNumber

*Description* Structure which contains port identity data

<span id="page-147-1"></span>**8.7.5.2 StbM\_SynchronizedTimeBaseType**

*Name* StbM\_SynchronizedTimeBaseType

*Type* uint64

*Type* uint16

*Range* 0..2ˆ16-1 – –

*Description* Variables of this type are used to represent the kind of synchronized time-base.

c*[\(SRS\\_BSW\\_00305,](#page-26-3) [RS\\_TS\\_00005,](#page-20-7) [RS\\_TS\\_00032,](#page-22-5) [RS\\_TS\\_00035\)](#page-23-3)*

*Elements Kind Name Mask Description*

<span id="page-147-7"></span>5

148 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* ClockIdentity of the clock

<span id="page-147-6"></span>*Comment* Number of Ethernet port

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

<span id="page-147-5"></span>**[SWS\_StbM\_00483]** d

*Elements*

<span id="page-148-4"></span><span id="page-148-3"></span>4

bit TIMEOUT 0x01 Bit 0 (LSB): 0x00: No Timeout on

bit SYNC\_TO\_GATEWAY 0x04 Bit 2 0x00: Local Time Base is

bit GLOBAL\_TIME\_BASE 0x08 Bit 3 0x00: Local Time Base is

bit TIMELEAP\_FUTURE 0x10 Bit 4 0x00: No leap into the

<span id="page-148-6"></span>bit TIMELEAP\_PAST 0x20 Bit 5 0x00: No leap into the past

Variables of this type are used to express if and how a Local Time Base is synchronized to the Global Time Master. The type is a bitfield of individual status bits, although not every combination is possible, i.e. any of the bits TIMEOUT, TIMELEAP\_FUTURE, TIMELEAP\_PAST and SYNC\_TO\_

GATEWAY can only be set if the GLOBAL\_TIME\_BASE bit is set.

*Description* Bit 1, 6, and 7 are always 0 (reserved for future usage)

*Variation* –

<span id="page-148-1"></span>**[SWS\_StbM\_00482]** d

*Elements*

*Kind* Structure

c*[\(RS\\_TS\\_00009\)](#page-20-10)*

*Available via* Rte\_StbM\_Type.h

<span id="page-148-0"></span>**8.7.5.4 StbM\_TimeStampShortType**

*Name* StbM\_TimeStampShortType

<span id="page-148-7"></span>nanoseconds

seconds

*Type* uint32

*Type* uint32

*Comment* Nanoseconds part of the time

*Comment* 32 bit LSB of the 48 bits Seconds part of the time 5

149 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

AUTOSAR CP R22-11

receiving Synchronisation Messages 0x01: Timeout on receiving Synchronisation

synchronous to Global Time Master 0x04: Local Time Base updates are based on a Time Gateway below the Global Time

based on Local Time Base reference clock only (never synchronized with Global Time Base) 0x08: Local Time Base was at least synchronized with Global Time Base one time

<span id="page-148-5"></span>future within the received time for Time Base 0x10: Leap into the future within the received time for Time Base exceeds a configured

within the received time for Time Base 0x20: Leap into the past within the received time for Time Base exceeds a configured

Messages

<span id="page-148-2"></span>Master

threshold

threshold

4 *Description* Variables of this type are used for expressing time stamps with a limited range including relative

~ 136 years

*Variation* –

<span id="page-149-2"></span>**[SWS\_StbM\_00241]** d

*Variation* –

*Available via* Rte\_StbM\_Type.h

*Elements*

*Kind* Structure

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Available via* Rte\_StbM\_Type.h

<span id="page-149-0"></span>**8.7.5.5 StbM\_TimeStampType**

*Name* StbM\_TimeStampType

<span id="page-149-5"></span>nanoseconds

seconds

secondsHi

<span id="page-149-1"></span>**8.7.5.6 StbM\_TimeStampExtendedType**

*Name* StbM\_TimeStampExtendedType (obsolete)

timeBaseStatus

nanoseconds

<span id="page-149-3"></span>**[SWS\_StbM\_00242]**{OBSOLETE} d

*Kind* Structure

*Elements*

*Type* uint32

*Type* uint32

*Type* uint16

*Comment* Nanoseconds part of the time

*Comment* 32 bit LSB of the 48 bits Seconds part of the time

*Comment* 16 bit MSB of the 48 bits Seconds part of the time

calendar time. The absolute time starts from 1970-01-01. 0 to 281474976710655s == 3257812230d [0xFFFF FFFF FFFF] 0 to 999999999ns [0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF FFFF] Bit 30 and 31 reserved, default: 0

*Description* Variables of this type are used for expressing time stamps including relative time and absolute

c*[\(RS\\_TS\\_00036\)](#page-23-4)* Note: Start of absolute time (1970-01-01) is according to [\[11,](#page-16-13) IEEE

802.1 AS], Annex C/C1 (refer to parameter "approximate epoch" for PTP)

*Type* [StbM\\_TimeBaseStatusType](#page-147-7) *Comment* Status of the Time Base

<span id="page-149-4"></span>5

150 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

FFFF] Bit 30 and 31 reserved, default: 0

time and absolute calendar time. The absolute time starts from 1970-01-01. 0 to 4.294.967.295 s

0 to 999999999ns [0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF

4

*Comment* Nanoseconds part of the time

*Comment* 48 bit Seconds part of the time

802.1 AS], Annex C/C1 (refer to parameter "approximate epoch" for PTP)

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6)

*Type* [StbM\\_TimeStampType](#page-149-5)

*Type* [StbM\\_TimeBaseStatusType](#page-147-7)

*Comment* Status of the Time Base

*Comment* Virtual Local Time value of the Time Tuple

*Comment* Global Time part of the Time Tuple

*Description* Variables of this type are used for expressing time tuples, which include the global time (as

<span id="page-150-6"></span>5

151 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

received from the Global Time Master or interpolated locally) and the virtual local time

*Description* Variables of this type are used for expressing time stamps including relative time and absolute calendar time. The absolute time starts from 1970-01-01.

c*[\(RS\\_TS\\_00036\)](#page-23-4)* Note: Start of absolute time (1970-01-01) is according to [\[11,](#page-16-13) IEEE

*Type* uint32

*Type* uint64

**Tags:** atp.Status=obsolete

seconds

*Variation* –

<span id="page-150-2"></span>**[SWS\_StbM\_91013]** d

*Variation* –

c*[\(RS\\_TS\\_00005\)](#page-20-7)*

*Available via* Rte\_StbM\_Type.h

<span id="page-150-1"></span>**8.7.5.8 StbM\_TimeDiffType**

*Name* StbM\_TimeDiffType

<span id="page-150-3"></span>**[SWS\_StbM\_00300]** d

*Kind* Type *Derived from* sint32

*Elements*

*Kind* Structure

*Available via* Rte\_StbM\_Type.h

<span id="page-150-0"></span>**8.7.5.7 StbM\_TimeTupleType**

*Name* StbM\_TimeTupleType

<span id="page-150-8"></span><span id="page-150-4"></span>virtualLocalTime

<span id="page-150-5"></span>globalTime

<span id="page-150-7"></span>timeBaseStatus

2147483647)

4 *Range* -2147483647..2147483647 – nanoseconds (-2147483647 ..

*Range* -32000..32000 – parts per million (-32000..32000)

<span id="page-151-8"></span>*Kind Name Mask Description*

<span id="page-151-6"></span><span id="page-151-5"></span>5

152 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

bit DEFERRED\_COPY 0x01 True: copy of time information to

bit IMMEDIATE\_TX 0x02 True: time information is

bit APPLY\_RATE 0x04 True: Rate correction value of

<span id="page-151-4"></span>destination is deferred until Source Time base is updated next time by <bus>TSyn module False: time information copied immediately to Destination Time

transmitted on destination bus immediately after cloning False: time information is transmitted on destination bus only on next cyclic transmission after cloning

SOurce Time Base shall be applied to Destination Time Base

Base

*Description* Variables of this type are used to express a rate deviation in ppm.

*Description* Variables of this type are used to express time differences / offsets as signed values in in

<span id="page-151-7"></span>nanoseconds

*Variation* –

<span id="page-151-2"></span>**[SWS\_StbM\_00301]** d

*Kind* Type *Derived from* sint16

*Variation* –

<span id="page-151-3"></span>**[SWS\_StbM\_91011]** d

*Kind* Bitfield *Derived from* uint8

*Elements*

c*[\(RS\\_TS\\_00017\)](#page-21-0)*

c*[\(RS\\_TS\\_00010\)](#page-20-8)*

*Available via* Rte\_StbM\_Type.h

<span id="page-151-0"></span>**8.7.5.9 StbM\_RateDeviationType**

*Name* StbM\_RateDeviationType

*Available via* Rte\_StbM\_Type.h

<span id="page-151-1"></span>**8.7.5.10 StbM\_CloneConfigType**

*Name* StbM\_CloneConfigType

4

*Comment* User Data Length in bytes, value range: 0..3

Bit 3 .. 7 are always 0 (reserved for future usage).

*Description* Bitfield to configure the cloning process.

*Variation* –

<span id="page-152-2"></span>**[SWS\_StbM\_00243]** d

*Variation* –

<span id="page-152-3"></span>**[SWS\_StbM\_00288]** d

*Kind* Type *Derived from* uint16

*Variation* –

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00014,](#page-21-4) [RS\\_TS\\_00015\)](#page-21-2)*

<span id="page-152-1"></span>**8.7.5.12 StbM\_CustomerIdType**

<span id="page-152-6"></span>*Name* StbM\_CustomerIdType

*Available via* Rte\_StbM\_Type.h

*Description* unique identifier of a notification customer

c*[\(RS\\_TS\\_00035,](#page-23-3) [RS\\_TS\\_00016,](#page-21-1) [RS\\_TS\\_00017\)](#page-21-0)*

*Elements*

*Kind* Structure

c*[\(RS\\_TS\\_00038\)](#page-23-0)*

*Available via* Rte\_StbM\_Type.h

<span id="page-152-0"></span>**8.7.5.11 StbM\_UserDataType**

*Name* StbM\_UserDataType

<span id="page-152-5"></span><span id="page-152-4"></span>userDataLength

userByte0

userByte1

userByte2

*Description* Current user data of the Time Base

*Type* uint8

*Type* uint8 *Comment* User Byte 0

*Type* uint8 *Comment* User Byte 1

*Type* uint8

*Comment* User Byte 2

*Range* 0..65535 – (0x00..0xFFFF)

153 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-153-13"></span>*Kind Name Mask Description*

<span id="page-153-6"></span>bit EV\_TIMELEAP\_FUTURE\_ REMOVED

<span id="page-153-8"></span>bit EV\_TIMELEAP\_PAST\_ REMOVED

<span id="page-153-10"></span>bit EV\_SYNC\_TO\_GLOBAL\_ MASTER

be raised.

*Variation* –

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00035,](#page-23-3) [RS\\_TS\\_00016\)](#page-21-1)*

bit EV\_GLOBAL\_TIME 0x01 Bit 0 (LSB): 0: synchronization to

bit EV\_TIMEOUT\_OCCURRED 0x02 Bit 1: 1: TIMEOUT bit in time

bit EV\_TIMEOUT\_REMOVED 0x04 Bit 2 1: TIMEOUT bit in time

bit EV\_TIMELEAP\_FUTURE 0x08 Bit 3 1: TIMELEAP\_FUTURE bit

bit EV\_TIMELEAP\_PAST 0x20 Bit 5 1: TIMELEAP\_PAST bit in

bit EV\_SYNC\_TO\_SUBDOMAIN 0x80 Bit 7 1: SYNC\_TO\_GATEWAY

bit EV\_RESYNC 0x0200 Bit 9: 1: A synchronization of the

bit EV\_RATECORRECTION 0x0400 Bit 10 1: a valid rate correction

definition is used for storing the events in the status variable NotificationEvents and for setting the mask variable NotificationMask which defines a subset of events for which an interrupt request shall

*Description* The StbM\_TimeBaseNotificationType type defines a number of global time related events. The type

154 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-153-0"></span>**8.7.5.13 StbM\_TimeBaseNotificationType**

*Name* StbM\_TimeBaseNotificationType

<span id="page-153-1"></span>**[SWS\_StbM\_00287]** d

*Kind* Bitfield *Derived from* uint32

*Elements*

AUTOSAR CP R22-11

<span id="page-153-2"></span>global time master not changed 1: GLOBAL\_TIME\_BASE in Stb M\_TimeBaseStatusType has changed from 0 to 1

<span id="page-153-3"></span>BaseStatus has changed from 0

BaseStatus has changed from 1

in timeBaseStatus has changed from 0 to 1 0: otherwise

in timeBaseStatus has changed from 1 to 0 0: otherwise

timeBaseStatus has changed from 0 to 1 0: otherwise

timeBaseStatus has changed from 1 to 0 0: otherwise

bit of Time Domain changes from

has been calculated (not beyond limits) 0: No rate correction

local time to the valid Global Time value has occured 0: No resynchronization event occured

bit in timeBaseStatus has changed from 0 to 1 0: otherwise

to 1 0: otherwise

to 0 0: otherwise

<span id="page-153-7"></span><span id="page-153-5"></span><span id="page-153-4"></span>0x10 Bit 4 1: TIMELEAP\_FUTURE bit

<span id="page-153-9"></span>0x40 Bit 6 1: TIMELEAP\_PAST bit in

<span id="page-153-12"></span><span id="page-153-11"></span>0x100 Bit 8 1: SYNC\_TO\_GATEWAY

calculated

1 to 0 0: otherwise

<span id="page-154-0"></span>**8.7.5.14 StbM\_SyncRecordTableHeadType**

*Name* StbM\_SyncRecordTableHeadType

HWfrequency

HWprescaler

<span id="page-154-1"></span>**8.7.5.15 StbM\_SyncRecordTableBlockType**

*Name* StbM\_SyncRecordTableBlockType

GlbSeconds

GlbNanoSeconds

TimeBaseStatus

VirtualLocalTimeLow

RateDeviation

LocSeconds

*Type* uint32

*Type* uint32

*Type* uint32

*Comment* Seconds of the Local Time Base directly after synchronization with the

*Comment* Nanoseconds of the Local Time Base directly after synchronization

*Comment* Time Base Status of the Local Time Base directly after synchronization

<span id="page-154-5"></span>Global Time Base

*Type* [StbM\\_TimeBaseStatusType](#page-147-7)

*Type* [StbM\\_RateDeviationType](#page-151-7)

5

155 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

with the Global Time Base

with the Global Time Base

*Comment* Least significant 32 bit of the Virtual Local Time directly after synchronization with the Global Time Base

*Comment* Calculated Rate Deviation directly after rate deviation measurement

*Description* Synchronized Time Base Record Table Header

<span id="page-154-4"></span>SynchronizedTimeDomain *Type* uint8

*Type* uint32

*Type* uint32

*Comment* Time Domain 0..15

*Comment* HW Frequency in Hz

*Comment* Prescaler value

<span id="page-154-2"></span>**[SWS\_StbM\_00331]** d

*Variation* –

<span id="page-154-3"></span>**[SWS\_StbM\_00332]** d

*Elements*

*Kind* Structure

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Available via* Rte\_StbM\_Type.h

*Elements*

*Kind* Structure

4

the Global Time Base

with the Global Time Base

*Comment* Current propagation delay in nanoseconds

*Comment* Seconds of the Local Time Base directly before synchronization with

*Comment* Nanoseconds of the Local Time Base directly before synchronization

*Type* uint32

*Type* uint32

*Type* uint32

LocNanoSeconds

*Description* Synchronized Time Base Record Table Block

<span id="page-155-0"></span>**8.7.5.16 StbM\_OffsetRecordTableHeadType**

*Name* StbM\_OffsetRecordTableHeadType

<span id="page-155-4"></span>OffsetTimeDomain

*Description* Offset Time Base Record Table Header

<span id="page-155-1"></span>**8.7.5.17 StbM\_OffsetRecordTableBlockType**

*Name* StbM\_OffsetRecordTableBlockType

GlbSeconds

GlbNanoSeconds

TimeBaseStatus

*Type* uint32

*Type* uint32

*Comment* Seconds of the Offset Time Base

*Comment* Nanoseconds of the Offset Time Base

<span id="page-155-5"></span>5

156 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Type* uint8

*Comment* Time Domain 16..31

PathDelay

*Variation* –

<span id="page-155-2"></span>**[SWS\_StbM\_00333]** d

*Variation* –

<span id="page-155-3"></span>**[SWS\_StbM\_00334]** d

*Kind* Structure

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Elements*

*Elements*

*Kind* Structure

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Available via* Rte\_StbM\_Type.h

<span id="page-156-5"></span>0x00 not configured as System Wide Master

Master

0x01 configured as System Wide

4

*Description* This type indicates if an ECU is configured for a system wide master for a given Time Base is

*Comment* sequenceId of sent Ethernet frame

*Comment* sourcePortId of sending Ethernet port

5

157 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6) *Comment* Egress timestamp of Sync frame

*Type* [StbM\\_TimeStampShortType](#page-148-7)

with the Global Time Base

*Comment* Time Base Status of the Local Time Base directly after synchronization

*Type* [StbM\\_TimeBaseStatusType](#page-147-7)

*Description* Offset Time Base Record Table Block

*Variation* –

<span id="page-156-2"></span>**[SWS\_StbM\_91001]** d

*Kind* Type *Derived from* uint8

*Variation* –

<span id="page-156-3"></span>**[SWS\_StbM\_00504]** d

*Elements*

*Kind* Structure

c*[\(RS\\_TS\\_00029\)](#page-22-3)*

*Available via* Rte\_StbM\_Type.h

*Range*

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

*Available via* Rte\_StbM\_Type.h

<span id="page-156-0"></span>**8.7.5.18 StbM\_MasterConfigType**

*Name* StbM\_MasterConfigType

STBM\_SYSTEM\_WIDE\_ MASTER\_DISABLED

STBM\_SYSTEM\_WIDE\_ MASTER\_ENABLED

<span id="page-156-1"></span>**8.7.5.19 StbM\_EthTimeMasterMeasurementType**

*Type* uint16

*Type* [StbM\\_PortIdType](#page-147-8)

*Name* StbM\_EthTimeMasterMeasurementType

<span id="page-156-4"></span>sequenceId

sourcePortId

syncEgressTimestamp

preciseOriginTimestamp

available or not.

4

correctionField

<span id="page-157-0"></span>**8.7.5.20 StbM\_FrTimeMasterMeasurementType**

*Name* StbM\_FrTimeMasterMeasurementType

sequenceCounter

referenceTimestamp

preciseOriginTimestamp

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint16

*Type* uint32

segmentId

currentCycle

currentMacroticks

macrotickDuration

cycleLength

*Available via* Rte\_StbM\_Type.h

*Type* uint16

*Comment* sequence counter of sent Sync frame

<span id="page-157-2"></span>value of the Time Base

*Comment* (future) time value of the Time Base in Global Time

message has been sent

*Comment* network segment id of the physical channel on which the Sync

*Comment* Value of current?Cycle upon transmission of the Sync message

*Comment* Value of Current?Macroticks upon transmission of the Sync message

*Comment* Retrieved reference Virtual Local Time used to calculate (future) time

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6)

*Type* [StbM\\_TimeStampShortType](#page-148-7)

*Comment* Duration of one Macrotick in ns

*Description* Structure with detailed data for Time Validation of the Time Master on Flexray *Variation* ({ecuc(FrTSyn/FrTSynGeneral/FrTSynTimeValidationSupport)} == True)

*Comment* Flexray cycle length in nanoseconds

158 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-157-1"></span>**[SWS\_StbM\_00505]** d

*Elements*

*Kind* Structure

*Type* sint64

*Description* Structure with detailed data for Time Validation of the Time Master on Ethernet *Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

*Comment* the preciseOriginTime as copied to the Follow\_Up frame

*Comment* the correctionField as copied to the Follow\_Up frame

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-158-3"></span>**[SWS\_StbM\_00511]** d

*Elements*

*Kind* Structure

<span id="page-158-0"></span>**8.7.5.21 StbM\_CanTimeMasterMeasurementType**

*Name* StbM\_CanTimeMasterMeasurementType

<span id="page-158-5"></span>sequenceCounter

syncEgressTimestamp

preciseOriginTimestamp

*Type* uint8

segmentId

<span id="page-158-1"></span>**8.7.5.22 StbM\_EthTimeSlaveMeasurementType**

*Name* StbM\_EthTimeSlaveMeasurementType

<span id="page-158-4"></span>sequenceId

sourcePortId

syncIngressTimestamp

preciseOriginTimestamp

*Type* uint16

*Type* [StbM\\_PortIdType](#page-147-8)

*Comment* Sequence Id of received Sync frame

*Comment* sourcePortId from received Sync frame

5

159 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Ingress timestamp of Sync frame converted to Virtual Local Time

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6)

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-158-2"></span>**[SWS\_StbM\_00506]** d

*Elements*

*Kind* Structure

*Type* uint16

*Comment* Sequence counter of sent CAN frame

*Comment* preciseOriginTimestamp as sent in the Follow up frame

message has been sent

*Comment* network segment id of the physical channel on which the Sync

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6) *Comment* Egress timestamp of Sync frame

*Type* [StbM\\_TimeStampShortType](#page-148-7)

*Description* Structure with detailed data for Time Validation of the Time Master on CAN *Variation* ({ecuc(CanTSyn/CanTSynGeneral/CanTSynTimeValidationSupport)} == True)

4

*Comment* preciseOriginTimestamp taken from the received Follow\_Up frame

*Comment* correctionField taken from the received Follow\_Up frame

*Comment* SyncLocal Time Tuple (Virtual Local Time part)

*Comment* SyncLocal Time Tuple (Global Time part)

*Comment* Sequence counter of received Sync frame

<span id="page-159-2"></span>value of the Time Base

*Comment* Timestamp contained in received Sync frame

of the Time Base

5

160 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Retrieved reference Virtual Local Time used to calculate (future) time

*Comment* Value of currentCycle used to update the Time Slave's local instance

*Comment* Value of CurrentMacroticks used to update the Time Slave's local

instance of the Time Base

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6)

*Type* [StbM\\_TimeStampShortType](#page-148-7)

*Type* [StbM\\_TimeStampShortType](#page-148-7)

*Comment* Currently valid pDelay value

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6)

*Type* [StbM\\_TimeStampShortType](#page-148-7)

*Description* Structure with detailed data for Time Validation of the Time Slave on Ethernet *Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

correctionField

pDelay

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-159-1"></span>**[SWS\_StbM\_00507]** d

*Elements*

*Kind* Structure

*Type* sint64

*Type* uint32

referenceLocalTimestamp

referenceGlobalTimestamp

<span id="page-159-0"></span>**8.7.5.23 StbM\_FrTimeSlaveMeasurementType**

sequenceCounter

syncIngressTimestamp

preciseOriginTimestampSec

*Type* uint8

*Type* uint16

currentCycle

CurrentMacroticks

*Type* uint16

*Name* StbM\_FrTimeSlaveMeasurementType

4

*Comment* FCNT of received Sync frame

*Comment* Duration of one Macrotick in ns

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6)

*Type* [StbM\\_TimeStampShortType](#page-148-7)

*Description* Structure with detailed data for Time Validation of the Time Slave on Flexray *Variation* ({ecuc(FrTSyn/FrTSynGeneral/FrTSynTimeValidationSupport)} == True)

*Comment* Flexray cycle length in nanoseconds

*Comment* SyncLocal Time Tuple (Virtual Local Time part)

*Comment* network segment id of the physical channel on which the Sync message has been received

*Comment* SyncLocal Time Tuple (Global Time part)

*Comment* sequence counter of received Sync frame

*Comment* SyncLocal Time Tuple (Virtual Local Time part) 5

161 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* preciseOriginTimestamp taken from the received Follow\_Up frame

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6) *Comment* Ingress timestamp of Sync frame

*Type* [StbM\\_TimeStampShortType](#page-148-7)

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6)

FCNT

macrotickDuration

cycleLength

segmentId

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-160-1"></span>**[SWS\_StbM\_00510]** d

*Elements*

*Kind* Structure

*Type* uint8

*Type* uint16

*Type* uint32

referenceLocalTimestamp

referenceGlobalTimestampSec

*Type* uint8

<span id="page-160-0"></span>**8.7.5.24 StbM\_CanTimeSlaveMeasurementType**

*Name* StbM\_CanTimeSlaveMeasurementType

<span id="page-160-2"></span>sequenceCounter

syncIngressTimestamp

preciseOriginTimestamp

referenceLocalTimestamp

*Type* uint16

4

*Comment* SyncLocal Time Tuple (Global Time part)

*Comment* Sequence Id of sent Pdelay\_Req frame

*Comment* sourcePortId of sent Pdelay\_Req frame

*Comment* sourcePortId of received Pdelay\_Resp frame

*Comment* Egress timestamp of Pdelay\_Req in Virtual Local Time

*Comment* Ingress timestamp of Pdelay\_Resp in Virtual Local Time

received Pdelay\_Resp

5

162 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* Ingress timestamp of Pdelay\_Req in Global Time taken from the

*Comment* Egress timestamp of Pdelay\_Resp in Global Time taken from the received Pdelay\_Resp\_Follow\_Up

*Comment* network segment id of the physical channel on which the Sync message has been received

*Type* [StbM\\_TimeStampShortType](#page-148-7)

*Variation* ({ecuc(CanTSyn/CanTSynGeneral/CanTSynTimeValidationSupport)} == True)

referenceGlobalTimestamp

*Type* uint8

*Description* Structure with detailed timing data for the Time Slave on CAN

<span id="page-161-0"></span>**8.7.5.25 StbM\_PdelayInitiatorMeasurementType**

*Type* uint16

*Type* [StbM\\_PortIdType](#page-147-8)

*Type* [StbM\\_PortIdType](#page-147-8)

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6)

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6)

*Type* [StbM\\_TimeStampShortType](#page-148-7)

*Type* [StbM\\_TimeStampShortType](#page-148-7)

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6)

*Name* StbM\_PdelayInitiatorMeasurementType

<span id="page-161-2"></span>sequenceId

requestPortId

responsePortId

requestOriginTimestamp

responseReceiptTimestamp

requestReceiptTimestamp

responseOriginTimestamp

referenceLocalTimestamp

segmentId

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-161-1"></span>**[SWS\_StbM\_00508]** d

*Elements*

*Kind* Structure

4

*Type* [StbM\\_TimeStampShortType](#page-148-7)

*Comment* Currently valid Pdelay value

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

Time Tuple

*Comment* sequenceId of received Pdelay\_Req frame

*Comment* sourcePortId of received Pdelay\_Req frame

*Comment* sourcePortId of sent Pdelay\_Resp frame

*Comment* Ingress timestamp of Pdelay\_Req converted to Virtual Local Time

*Comment* Egress timestamp of Pdelay\_Resp converted to Virtual Local Time

*Comment* Value of the Virtual Local Time of the reference Global Time Tuple

Timestamp into Global Time

5

163 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

used to convert requestReceiptTimestamp and responseOrigin

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6)

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6)

*Type* [StbM\\_VirtualLocalTimeType](#page-90-6)

*Type* [StbM\\_TimeStampShortType](#page-148-7)

referenceGlobalTimestamp

*Type* uint32

*Description* Structure with detailed timing data for the pDelay Initiator

<span id="page-162-0"></span>**8.7.5.26 StbM\_PdelayResponderMeasurementType**

*Type* uint16

*Type* [StbM\\_PortIdType](#page-147-8)

*Type* [StbM\\_PortIdType](#page-147-8)

*Name* StbM\_PdelayResponderMeasurementType

<span id="page-162-2"></span>sequenceId

requestPortId

responsePortId

requestReceiptTimestamp

responseOriginTimestamp

referenceLocalTimestamp

referenceGlobalTimestamp

pdelay

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-162-1"></span>**[SWS\_StbM\_00509]** d

*Elements*

*Kind* Structure

*Comment* Value of the Virtual Local Time of the reference Global Time Tuple

*Comment* Value of the local instance of the Global Time of the reference Global

Time Tuple used to convert requestReceiptTimestamp and response

<span id="page-163-7"></span>0x01 Indicates Time Synchronization on Ethernet

0x03 Indicates Time Synchronization on Flexray

4

*Description* Structure with detailed timing data for the pDelay Responder

*Available via* Rte\_StbM\_Type.h

<span id="page-163-0"></span>**8.7.5.27 StbM\_TimeSyncType**

*Name* StbM\_TimeSyncType

*Available via* Rte\_StbM\_Type.h

<span id="page-163-1"></span>**8.7.5.28 StbM\_ProtocolParamType**

*Name* StbM\_ProtocolParamType

<span id="page-163-6"></span><span id="page-163-4"></span>protocolType

cumulativeScaledRateOffset *Type* sint32

*Type* uint16

*Type* sint32

gmTimeBaseIndicator

lastGmPhaseChange

*Type* [StbM\\_TimeSyncType](#page-163-7)

*Comment* Indicates the underlying Time Sync module.

IEEE 802.1AS

5

164 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

*Comment* The cumulative rate offset of the Time Master acc. to IEEE 802.1AS

*Comment* The time base indicator of the current Global Time Master acc. to

<span id="page-163-5"></span>STBM\_TIMESYNC\_ ETHERNET

STBM\_TIMESYNC\_

*Description* Indicates the underlying Time Sync module

FLEXRAY

*Kind* Enumeration

c*[\(RS\\_TS\\_00034\)](#page-22-0)*

<span id="page-163-2"></span>**[SWS\_StbM\_91009]** d

*Variation* –

<span id="page-163-3"></span>**[SWS\_StbM\_91010]** d

*Elements*

*Kind* Structure

c*[\(RS\\_TS\\_20069\)](#page-25-1)*

*Range*

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

*Comment* Value of the local instance of the Global Time of the reference Global

OriginTimestamp into Global Time

STBM\_TIMESYNC\_CAN 0x02 Indicates Time Synchronization on CAN

4

IEEE 802.1AS *Description* This structure defines TimeSync protocol specific parameters relevant for the individual TimeSync modules (only EthTSyn specific parameters are known so far)

*Description* An Array that has as many elements as the max value of the Freshness Value has in bytes.

*Variation* (ecuc(StbM/StbMFreshnessValueInformation/StbMQueryFreshnessValue) == SERVICE)

165 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

802.1AS

scaledLastGmFreqChange *Type* uint32

*Variation* –

c*[\(RS\\_TS\\_20069\)](#page-25-1)*

c*[\(RS\\_TS\\_00039\)](#page-23-2)*

*Available via* Rte\_StbM\_Type.h

<span id="page-164-1"></span>**[SWS\_StbM\_91021]**{DRAFT} d

*Available via* Rte\_StbM\_Type.h

<span id="page-164-0"></span>**8.7.5.29 StbM\_FreshnessArrayType**

*Name* StbM\_FreshnessArrayType (draft)

*Kind* Array *Element type* uint8 *Size* STBM\_MAX\_FRESHNESS\_VALUE\_SIZE Elements Elements

<span id="page-164-2"></span>**Tags:** atp.Status=draft

*Comment* The phase change of the current Global Time Master acc. to IEEE

*Comment* The scaled last frequency change of the Global Time Master acc. to

«module» StbM

The sequence diagrams in this chapter show the basic operations of the Synchronized

Please note that the sequence diagrams are an extension for illustrational purposes to

StbM\_Init()

**Figure 9.1: StbM Initialization**

166 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

StbM\_Init()

<span id="page-165-0"></span>**9 Sequence diagrams**

ease understanding of the specification.

«module» EcuM

<span id="page-165-1"></span>**9.1 StbM Initialization**

Time-Base Manager.

<span id="page-166-0"></span>**9.2 Immediate Time Synchronisation**

StbM\_TriggerTimeTransmission(Std\_ReturnType, StbM\_SynchronizedTimeBaseType)

opt Immediate Synchronization [<Bus>TSynImmediateTimeSynch==On]

StbM\_GetTimeBaseStatus(Std\_ReturnType, StbM\_SynchronizedTimeBaseType,

StbM\_TimeBaseStatusType\*\*, StbM\_TimeBaseStatusType\*\*)

«module» :StbM <UpperLayer> <Bus>TSyn

StbM\_BusSetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeStampType\*, const

timeBaseUpdateCounter[timeBaseId]++

StbM\_GetTimeBaseUpdateCounter(uint8, StbM\_SynchronizedTimeBaseType)

StbM\_SetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeStampType\*, const StbM\_UserDataType\*)

timeBaseUpdateCounter[timeBaseId]++

timeBaseUpdateCounter[timeBaseId]++

StbM\_UserDataType\*, const StbM\_MeasurementType\*, const StbM\_VirtualLocalTimeType\*)

**Figure 9.2: Immediate time synchronization sequence (StbM API)**

167 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

AUTOSAR CP R22-11

<Bus>

[timeBaseUpdateCounter[timeBaseId]++ changed]:

TransmitMessage()

<BusTSyn> specific calculations

(syncTimeBaseStatusPtr | offsetTimeBaseStatusPtr) &= 0x08

[GLOBAL\_TIME\_BASE was set once]:

<Bus>TSyn\_MainFunction()

«module» Os

<span id="page-167-0"></span>**9.3 Explicit synchronization of OS ScheduleTable**

[ScheduleStatus == SCHEDULETABLE\_WAITING or SCHEDULETABLE\_RUNNING or SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS]

**Figure 9.3: Explicit synchronization of OS Schedule Table**

168 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

GetScheduleTableStatus(StatusType, ScheduleTableType, ScheduleTableStatusRefType\*)

SyncScheduleTable() SyncScheduleTable(ScheduleTableType, GlobalTimeTickType)

«module» StbM

BSW Task (OS task or cyclic call)

alt

[else]

StbM\_MainFunction()

StbM\_MainFunction()

<span id="page-168-0"></span>**10 Configuration specification**

specification to guarantee comprehension.

<span id="page-168-1"></span>**10.1 How to read this chapter**

**SWS Item [ECUC\_StbM\_00065]**

**Supported Config Variants** VARIANT-PRE-COMPILE

<span id="page-168-4"></span>**Module Name** StbM

**Post-Build Variant Support** true

StbM.

SWS BSW General].

[specification"](#page-89-0).

<span id="page-168-3"></span>**10.2.1 StbM**

time.

tainers) and the parameters of the module StbM.

<span id="page-168-2"></span>**10.2 Containers and configuration parameters**

lectable configuration sets), but not post-build loadable configuration.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-168-1) ["How to read this chapter"](#page-168-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave chapter [10.1](#page-168-1) ["How to read this chapter"](#page-168-1) in the

Chapter [10.2](#page-168-2) ["Containers and configuration parameters"](#page-168-2) specifies the structure (con-

Chapter [10.4](#page-199-1) ["Published Information"](#page-199-1) specifies published information of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3,](#page-16-5)

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe chapter [7](#page-31-0) ["Functional specification"](#page-31-0) and chapter [8](#page-89-0) ["API](#page-89-0)

The module supports different post-build variants (previously known as post-build se-

The configuration tool must check the consistency of the configuration at configuration

**Description** Configuration of the Synchronized Time-base Manager (StbM) module.

169 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

Time-base Manager by getting synchronized with the current

StbMDevErrorDetect: EcucBooleanParamDef

StbMVersionInfoApi: EcucBooleanParamDef

StbMMainFunctionPeriod: EcucFloatParamDef

StbMGetCurrentTimeExtendedAvailable: EcucBooleanParamDef

> StbMTimeRecordingSupport: EcucBooleanParamDef

StbMGptTimerRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

StbMTimerStartThreshold: EcucFloatParamDef

StbMEcucPartitionRef: EcucReferenceDef

+destination

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF

+reference

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Included Containers**

StbM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name Multiplicity Scope / Dependency**

+container

+container

+container

+container

[StbMFreshnessValueInformation](#page-194-2) 1 Container with the Freshness Value configurations

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTriggeredCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

StbMGeneral: EcucParamConfContainerDef

StbMFreshnessValueInformation: EcucParamConfContainerDef

**Figure 10.1**

170 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

[StbMGeneral](#page-170-3) 1 This container holds the general parameters of the Synchronized

[StbMSynchronizedTimeBase](#page-173-1) 1..\* Synchronized time.base collects the information about a specific

[StbMTriggeredCustomer](#page-192-1) 0..\* The triggered customer is directly triggered by the Synchronized

**Tags:** atp.Status=draft

Time-base Manager

time-base provider within the system.

(global) definition of time and passage of time.

<span id="page-170-0"></span>**10.2.2 StbMGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [StbMGeneral](#page-170-3)

**Scope / Dependency** scope: local

**Parent Container** [StbMGeneral](#page-170-3)

**Multiplicity** 1

**SWS Item [ECUC\_StbM\_00027] Parameter Name** StbMMainFunctionPeriod

**Type** EcucFloatParamDef

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00002]**

**SWS Item [ECUC\_StbM\_00012] Parameter Name** StbMDevErrorDetect **Parent Container** [StbMGeneral](#page-170-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_StbM\_00032]** (Obsolete) **Parameter Name** StbMGetCurrentTimeExtendedAvailable

**Description** This container holds the general parameters of the Synchronized Time-base Manager

<span id="page-170-3"></span><span id="page-170-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

bit argument is provided. **Tags:** atp.Status=obsolete

**Description** This allows to define whether an additional variant of the API GetCurrentTime with a 64

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-170-1"></span>5

171 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Description** Schedule period of the main function StbM\_MainFunction. Unit: [s].

**Description** Switches the development error detection and notification on or off.

**Container Name** StbMGeneral **Parent Container** [StbM](#page-168-4)

4

**Link time** –

**Post-build time** –

**Description** Enables/Disables the usage of the recording functionality for Synchronized and Offset

**Link time** –

**Post-build time** –

**Description** This interval defines, when a GPT Timer shall be started for Time Notification

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Activate/Deactivate the version information API (StbM\_GetVersionInfo). True: version

5

172 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

information API activated False: version information API deactivated.

<span id="page-171-0"></span>timebases for Global Time precision measurement purpose.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-171-1"></span>Customers for which the corresponding Customer Timer is running [unit: seconds].

**Pre-compile time** X All Variants

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [StbMGeneral](#page-170-3)

**Scope / Dependency** scope: local

**Parent Container** [StbMGeneral](#page-170-3)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_StbM\_00013] Parameter Name** StbMVersionInfoApi **Parent Container** [StbMGeneral](#page-170-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00038] Parameter Name** StbMTimeRecordingSupport

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_StbM\_00063] Parameter Name** StbMTimerStartThreshold

**Type** EcucFloatParamDef

**Value Configuration Class**

4

**Link time** –

<span id="page-172-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents an optional sub-container in case any Time Notification Customer is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

173 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Description** Reference to EcucPartition, where StbM module is assigned to.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

The designated GPT timer has to be configured to have a tick duration of one micro

**Default value** false **Post-Build Variant Value** false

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

**SWS Item [ECUC\_StbM\_00039] Parameter Name** StbMGptTimerRef **Parent Container** [StbMGeneral](#page-170-3)

<span id="page-172-0"></span>configured.

**Type** Symbolic name reference to GptChannelConfiguration

second.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00069] Parameter Name** StbMEcucPartitionRef **Parent Container** [StbMGeneral](#page-170-3)

**Type** Reference to EcucPartition

**Value Configuration Class**

<span id="page-173-0"></span>**10.2.3 StbMSynchronizedTimeBase**

**Parent Container** [StbM](#page-168-4)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 1 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Range** 1 .. 65535

**SWS Item [ECUC\_StbM\_00037] Parameter Name** StbMClearTimeleapCount **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00003] Container Name** StbMSynchronizedTimeBase

**SWS Item [ECUC\_StbM\_00066]**

**Type** EcucBooleanParamDef

**Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**Parameter Name** StbMAllowSystemWideGlobalTimeMaster

**Description** Synchronized time.base collects the information about a specific time-base provider

**Link time** –

**Post-build time** –

service ports/interfaces is provided.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This attribute describes the required number of updates to the Time Base where the

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Link time** –

5

174 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Description** For postbuild variant of the StbM this parameter has to be set to true for a Global Time

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-173-2"></span>time difference to the previous value has to remain below StbMTimeLeapPast Threshold/StbMTimeLeapFutureThreshold until the TIMELEAP\_PAST/TIMELEAP\_

FUTURE bit within timeBaseStatus of the Time Base is cleared.

<span id="page-173-3"></span>Master that may act as a system-wide source of time. Otherwise no corresponding

The Global Time Master functionality behind the service ports/interfaces has to be enabled/disabled separately via parameter StbMIsSystemWideGlobalTimeMaster.

**Pre-compile time** X All Variants

<span id="page-173-1"></span>within the system.

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

<span id="page-174-1"></span>**Post-build time** –

**Description** Time interval to calculate the "backup" time to be stored in NvM [unit: seconds].

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-174-0"></span>**Post-build time** –

**Description** This parameter shall be set to true for a Global Time Master that acts as a system-wide source of time information with respect to Global Time.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** The parameter defines what type of interface shall be used to notify a customer of a

<span id="page-174-2"></span>5

175 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

It is possible that several Global Time Masters exist that have set this parameter set to true because the Global Time Masters exist once per Global Time Domain and one ECU may own several Global Time Domains on different buses it is connected to.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00086] Parameter Name** StbMCyclicBackupInterval **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**Type** EcucFloatParamDef

**Range** ]0 .. 65535]

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00036]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_StbM\_00068] Parameter Name** StbMNotificationInterface **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

status event.

**Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**Parameter Name** StbMIsSystemWideGlobalTimeMaster

<span id="page-175-3"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: StbMStatusNotificationCallback shall be available, if and only if Stb MNotificationInterface is set to either CALLBACK or CALLBACK\_AND\_SR\_

events for which the event notification callback function shall be called.

–

<span id="page-175-2"></span>CALLBACK –

NO\_NOTIFICATION –

<span id="page-175-0"></span>SR\_INTERFACE –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Name of the customer specific status notification callback function, which shall be called, if a non-masked status event occurs.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The parameter defines the initial value for NotificationMask mask, which defines the

5

176 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-175-4"></span>INTERFACE.

CALLBACK\_AND\_SR\_

<span id="page-175-1"></span>INTERFACE

**Type** EcucEnumerationParamDef

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 0 **Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_StbM\_00045] Parameter Name** StbMStatusNotificationMask **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00046]**

**Type** EcucFunctionNameDef

**Parameter Name** StbMStatusNotificationCallback **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-176-1"></span>**Post-build time** –

**Description** This allows for specifying that the Time Base shall be stored in the NvRam.

<span id="page-176-2"></span>STORAGE –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-176-0"></span>• 0 .. 15: Synchronized Time Bases • 16 .. 31: Offset Time Bases • 32 .. 127: Pure Local Time Bases

**Pre-compile time** X All Variants

• 128 .. 65535: Reserved

**Link time** –

**Post-build time** –

177 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Identification of a Synchronized TimeBase via a unique identifier.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00021]**

**Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**Parameter Name** StbMSynchronizedTimeBaseIdentifier

Range:

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00031]**

**Parameter Name** StbMStoreTimebaseNonVolatile **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**Type** EcucEnumerationParamDef

**Range** NO\_STORAGE –

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** This attribute describes the timeout for the situation that the time synchronization gets lost in the scope of the time domain. Unit: seconds

<span id="page-177-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-177-0"></span>Global Time Base value and the current Local Time Base value [unit: seconds].

Time Base value and a newly received Global Time Base value [unit: seconds].

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the maximum allowed positive difference between a newly received

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the maximum allowed negative difference between the current Local

<span id="page-177-1"></span>5

178 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**SWS Item [ECUC\_StbM\_00028] Parameter Name** StbMSyncLossTimeout **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** [0 .. INF[ **Default value** –

**SWS Item [ECUC\_StbM\_00042] Parameter Name** StbMTimeLeapPastThreshold **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**Type** EcucFloatParamDef

**SWS Item [ECUC\_StbM\_00041]**

**Type** EcucFloatParamDef

**Parameter Name** StbMTimeLeapFutureThreshold **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This is the reference to the Synchronized Time-Base this Offset Time-Base is based

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This is a reference to a Time Base, which the current Time Base is cloned from. This

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Time the destination Time Base for cloning.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

179 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-178-0"></span>on. This reference makes the containing StbMSynchronizedTimeBase an Offset

<span id="page-178-1"></span>makes the referenced Time Base the source Time Base for cloning and the current

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00074] Parameter Name** StbMSourceTimeBase **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00030] Parameter Name** StbMOffsetTimeBase **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

Time-Base.

**Type** Reference to [StbMSynchronizedTimeBase](#page-173-1)

**Type** Reference to [StbMSynchronizedTimeBase](#page-173-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

which is notified is informed about the occurance of a Time-base

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

[StbMLocalTimeClock](#page-185-4) 0..1 References the hardware reference clock of this Synchronized Time Base. [StbMNotificationCustomer](#page-191-1) 0..\* This container holds the configuration of a notification customer,

[StbMTimeCorrection](#page-181-3) 0..1 Collects the information relevant for the rate- and offset

[StbMTimeRecording](#page-187-1) 0..1 Collects the information relevant for configuration of the

[StbMTimeValidation](#page-190-1) 0..1 Container with Time Validation configuration for Time Base.

180 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

related event.

correction of a Time Base.

precision measurement of a Time Base.

+literal +literal

NO\_STORAGE: EcucEnumerationLiteralDef

STORAGE: EcucEnumerationLiteralDef

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

StbMSynchronizedTimeBaseIdentifier: EcucIntegerParamDef

StbMTimeLeapFutureThreshold: EcucFloatParamDef

StbMStoreTimebaseNonVolatile: EcucEnumerationParamDef

StbMSyncLossTimeout: EcucFloatParamDef

StbMOffsetTimeBase: EcucReferenceDef

StbMSourceTimeBase: EcucReferenceDef

StbMStatusNotificationCallback: EcucFunctionNameDef

StbMNotificationInterface: EcucEnumerationParamDef

StbMClearTimeleapCount: EcucIntegerParamDef

EcucParamConfContainerDef

EcucParamConfContainerDef

**Figure 10.2**

181 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

min = 1 max = 65535 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 symbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+parameter

+parameter

+parameter

+reference

+reference

+parameter

+parameter

+parameter

+parameter

+subContainer

+subContainer

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R22-11

StbMIsSystemWideGlobalTimeMaster: EcucBooleanParamDef

> StbMCyclicBackupInterval: EcucFloatParamDef

StbMAllowSystemWideGlobalTimeMaster: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

> StbMStatusNotificationMask: EcucIntegerParamDef

> StbMLocalTimeClock: EcucParamConfContainerDef

SR\_INTERFACE: EcucEnumerationLiteralDef

CALLBACK\_AND\_SR\_INTERFACE: EcucEnumerationLiteralDef

NO\_NOTIFICATION: EcucEnumerationLiteralDef CALLBACK: EcucEnumerationLiteralDef

EcucParamConfContainerDef

StbMTimeValidation: EcucParamConfContainerDef

lowerMultiplicity = 0

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

StbMTimeCorrection: upperMultiplicity = 1

upperMultiplicity = 1 StbMTimeRecording:

+subContainer

+subContainer

+subContainer

+literal

+literal

+literal

+literal

StbMNotificationCustomer: upperMultiplicity = 1

min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0.0 max = 65535.0 lowerMultiplicity = 0 upperMultiplicity = 1

StbMTimeLeapPastThreshold: EcucFloatParamDef

<span id="page-181-0"></span>**10.2.4 StbMTimeCorrection**

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Range** 0 .. 32000

**SWS Item [ECUC\_StbM\_00044]**

**Parent Container** [StbMTimeCorrection](#page-181-3)

**Type** EcucIntegerParamDef

**Parameter Name** StbMMasterRateDeviationMax

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00048] Container Name** StbMTimeCorrection **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**SWS Item [ECUC\_StbM\_00043]**

**Parent Container** [StbMTimeCorrection](#page-181-3)

**Type** EcucBooleanParamDef

**Parameter Name** StbMAllowMasterRateCorrection

**Description** Collects the information relevant for the rate- and offset correction of a Time Base.

**Link time** –

**Post-build time** –

StbM\_SetRateCorrection():

**Description** This attribute describes whether the rate correction value of a Time Base can be set by

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-181-2"></span>**Post-build time** –

**Description** This attribute describes the maximum allowed absolute value of the rate deviation value to be set by StbM\_SetRateCorrection() [unit: ppm].

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

5

182 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-181-1"></span>• false: the rate correction value can not be set by StbM\_SetRateCorrection() • true: the rate correction value can be set by StbM\_SetRateCorrection()

<span id="page-181-3"></span>**Pre-compile time** X All Variants

<span id="page-182-2"></span>4

**Description** Defines the interval during which the adaptive rate correction cancels out the rate- and

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Threshold for the correction method. Deviations below this value will be corrected by a

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Definition of the time span [s] which is used to calculate the rate deviation.

<span id="page-182-0"></span>5

183 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-182-1"></span>linear reduction over a defined timespan. Values equal- and greater than this value will be corrected by immediately setting the correct time- and rate in form of a jump [unit:

**Post-build time** –

time deviation [unit: seconds].

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_StbM\_00054]**

**Parent Container** [StbMTimeCorrection](#page-181-3)

**Parameter Name** StbMRateCorrectionMeasurementDuration

**SWS Item [ECUC\_StbM\_00056]**

**Parent Container** [StbMTimeCorrection](#page-181-3)

**Type** EcucFloatParamDef

**Parameter Name** StbMOffsetCorrectionJumpThreshold

seconds].

**SWS Item [ECUC\_StbM\_00057]**

**Parent Container** [StbMTimeCorrection](#page-181-3)

**Type** EcucFloatParamDef

**Parameter Name** StbMOffsetCorrectionAdaptionInterval

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-183-0"></span>**Post-build time** –

**Description** Number of simultaneous rate measurements to determine the current rate deviation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

184 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Type** EcucFloatParamDef

**Range** [0 .. INF[ **Default value** 1 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 1 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00055]**

**Parent Container** [StbMTimeCorrection](#page-181-3)

**Type** EcucIntegerParamDef

**Parameter Name** StbMRateCorrectionsPerMeasurementDuration

**Multiplicity Configuration Class**

**Value Configuration Class**

StbMRateCorrectionMeasurementDuration: EcucFloatParamDef

StbMRateCorrectionsPerMeasurementDuration: EcucIntegerParamDef

> StbMOffsetCorrectionJumpThreshold: EcucFloatParamDef

StbMOffsetCorrectionAdaptionInterval: EcucFloatParamDef

StbMAllowMasterRateCorrection: EcucBooleanParamDef

StbMMasterRateDeviationMax: EcucIntegerParamDef

min = 0.0 max = INF defaultValue = 1.0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

min = 1 max = 65535 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

min = 0 max = 32000 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

**Figure 10.3**

185 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTimeCorrection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-185-0"></span>**10.2.5 StbMLocalTimeClock**

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00053] Parameter Name** StbMLocalTimeHardware **Parent Container** [StbMLocalTimeClock](#page-185-4)

**Description** Reference to the local time hardware.

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00052] Parameter Name** StbMClockPrescaler **Parent Container** [StbMLocalTimeClock](#page-185-4)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00047] Container Name** StbMLocalTimeClock **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**SWS Item [ECUC\_StbM\_00051] Parameter Name** StbMClockFrequency **Parent Container** [StbMLocalTimeClock](#page-185-4)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** References the hardware reference clock of this Synchronized Time Base.

**Link time** –

<span id="page-185-3"></span>**Post-build time** –

**Description** Represents the frequency [Hz] of the HW reference clock used by the StbM.

**Link time** –

**Post-build time** –

**Description** Represents the prescaler to calculate the resulting frequency of the HW reference

**Link time** –

**Post-build time** –

<span id="page-185-1"></span>5

186 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-185-2"></span>clock used by the StbM.

<span id="page-185-4"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4 **Type** Choice reference to [ CanTSynGlobalTimeDomain, EthTSynGlobalTimeDomain, Gpt

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ChannelConfiguration, OsCounter ]

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

187 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

StbMClockFrequency: EcucIntegerParamDef

StbMClockPrescaler: EcucIntegerParamDef

StbMLocalTimeHardware: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.4**

**Description** Collects the information relevant for configuration of the precision measurement of a

<span id="page-187-1"></span>5

188 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+parameter

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMLocalTimeClock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-187-0"></span>**10.2.6 StbMTimeRecording**

**SWS Item [ECUC\_StbM\_00049] Container Name** StbMTimeRecording

**Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

Time Base.

+subContainer

AUTOSAR CP R22-11

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

+destination

+destination

+destination

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-188-2"></span>4

**Link time** –

**Post-build time** –

**Description** Name of the customer specific callback function, which shall be called, if a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Represents the number of Blocks used for queing time measurement events for the

<span id="page-188-0"></span>Offset Time Base Record Table.

**Link time** –

**Post-build time** –

**Description** Name of the customer specific callback function, which shall be called, if a

<span id="page-188-1"></span>5

189 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

measurement data for a Offset Time Base are available.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

measurement data for a Synchronized Time Base are available.

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_StbM\_00060]**

**Parent Container** [StbMTimeRecording](#page-187-1)

**Type** EcucFunctionNameDef

**Parameter Name** StbMSyncTimeRecordBlockCallback

**SWS Item [ECUC\_StbM\_00059]**

**Parent Container** [StbMTimeRecording](#page-187-1)

**Type** EcucIntegerParamDef

**Parameter Name** StbMOffsetTimeRecordTableBlockCount

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00061]**

**Parent Container** [StbMTimeRecording](#page-187-1)

**Type** EcucFunctionNameDef

**Parameter Name** StbMOffsetTimeRecordBlockCallback

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-189-0"></span>**Post-build time** –

**Description** Represents the number of Blocks used for queing time measurement events for the Synchronized Time Base Record Table.

**Link time** –

**Post-build time** –

190 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00058]**

**Parent Container** [StbMTimeRecording](#page-187-1)

**Type** EcucIntegerParamDef

**Parameter Name** StbMSyncTimeRecordTableBlockCount

**Value Configuration Class**

StbMSyncTimeRecordTableBlockCount: EcucIntegerParamDef

StbMOffsetTimeRecordTableBlockCount: EcucIntegerParamDef

StbMSyncTimeRecordBlockCallback: EcucFunctionNameDef

StbMOffsetTimeRecordBlockCallback: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535

min = 0 max = 65535

+parameter

+parameter

**Figure 10.5**

<span id="page-190-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-190-2"></span>5

191 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

+parameter

+parameter

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTimeRecording: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-190-0"></span>**10.2.7 StbMTimeValidation**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Range** 0 .. 65535

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00072] Container Name** StbMTimeValidation

**SWS Item [ECUC\_StbM\_00073]**

**Parent Container** [StbMTimeValidation](#page-190-1)

**Type** EcucIntegerParamDef

**Parameter Name** StbMTimeValidationRecordTableBlockCount

**Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**Description** Container with Time Validation configuration for Time Base.

**Description** Size of record table for Time Validation (number of blocks).

StbMTimeValidationRecordTableBlockCount: EcucIntegerParamDef

4

**Link time** –

**Post-build time** –

+parameter

**Figure 10.6**

**Description** This container holds the configuration of a notification customer, which is notified is

**Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

5

192 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-191-1"></span>informed about the occurance of a Time-base related event.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

min = 0 max = 65535

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

+subContainer

<span id="page-191-0"></span>**10.2.8 StbMNotificationCustomer**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00050] Container Name** StbMNotificationCustomer **Parent Container** [StbMSynchronizedTimeBase](#page-173-1)

**SWS Item [ECUC\_StbM\_00062] Parameter Name** StbMNotificationCustomerId **Parent Container** [StbMNotificationCustomer](#page-191-1)

**Description** Identification of a event notification customer.

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTimeValidation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Value Configuration Class**

**No Included Containers**

StbMNotificationCustomerId: EcucIntegerParamDef

symbolicNameValue = true

StbMTimeNotificationCallback: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

by getting synchronized with the current (global) definition of time and passage of time.

min = 0 max = 65535

+parameter

+parameter

**Figure 10.7**

**Description** The triggered customer is directly triggered by the Synchronized Time-base Manager

<span id="page-192-1"></span>5

193 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-192-2"></span>4

**Description** Name of the customer specific notification callback function, which shall be called, if the time previously set by the customer is reached.

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_StbM\_00064] Parameter Name** StbMTimeNotificationCallback **Parent Container** [StbMNotificationCustomer](#page-191-1)

**Type** EcucFunctionNameDef

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMNotificationCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-192-0"></span>**10.2.9 StbMTriggeredCustomer**

**Parent Container** [StbM](#page-168-4)

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_StbM\_00004] Container Name** StbMTriggeredCustomer

<span id="page-193-2"></span>4

**Link time** –

**Post-build time** –

**Description** The triggering period of the triggered customer, called by the StbM\_MainFunction. The period is documented in microseconds.

**Link time** –

**Post-build time** –

**Description** Mandatory reference to synchronized OS ScheduleTable, which will be explicitly

**Link time** –

<span id="page-193-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

194 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-193-0"></span>synchronized by the StbM.

**Description** Mandatory reference to the required synchronized time-base.

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00010]**

**Parent Container** [StbMTriggeredCustomer](#page-192-1)

**Parameter Name** StbMSynchronizedTimeBaseRef

**Type** Reference to [StbMSynchronizedTimeBase](#page-173-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00007] Parameter Name** StbMOSScheduleTableRef **Parent Container** [StbMTriggeredCustomer](#page-192-1)

**Type** Reference to OsScheduleTable

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00020]**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parameter Name** StbMTriggeredCustomerPeriod **Parent Container** [StbMTriggeredCustomer](#page-192-1)

**Configuration Parameters**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

+destination

StbMOSScheduleTableRef: EcucReferenceDef

+destination +reference

StbMSynchronizedTimeBaseRef: EcucReferenceDef

StbMTriggeredCustomerPeriod: EcucIntegerParamDef

<span id="page-194-2"></span>**Figure 10.8**

min = 0 max = 4294967295

+parameter

<span id="page-194-0"></span>**10.2.10 StbMFreshnessValueInformation**

**Container Name** StbMFreshnessValueInformation

**Parameter Name** StbMGetRxFreshnessValueFuncName **Parent Container** [StbMFreshnessValueInformation](#page-194-2)

**Description** Container with the Freshness Value configurations

<span id="page-194-1"></span>**Tags:** atp.Status=draft

**Description** Function pointer to call within StbM\_GetRxFreshness() context. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

195 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**SWS Item [ECUC\_StbM\_00075]**

**SWS Item [ECUC\_StbM\_00081]**

**Type** EcucFunctionNameDef

**Parent Container** [StbM](#page-168-4)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Configuration Parameters**

+reference

StbMTriggeredCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP R22-11

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**SWS Item [ECUC\_StbM\_00080]**

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** –

**SWS Item [ECUC\_StbM\_00079]**

**Type** EcucFunctionNameDef

**Parameter Name** StbMGetTxTruncFreshnessValueFuncName

**Parent Container** [StbMFreshnessValueInformation](#page-194-2)

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00078]**

**Type** EcucFunctionNameDef

**Parameter Name** StbMGetTxFreshnessValueFuncName **Parent Container** [StbMFreshnessValueInformation](#page-194-2)

**Value Configuration Class**

**Parameter Name** StbMGetTxConfFreshnessValueFuncName

**Description** Function pointer to call within StbM\_SPduTxConfirmation() context. **Tags:** atp.Status=draft

<span id="page-195-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Function pointer to call within StbM\_GetTxFreshnessTruncData() context.

<span id="page-195-1"></span>5

196 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-195-2"></span>**Post-build time** –

**Description** Function pointer to call within StbM\_GetTxFreshness() context. **Tags:** atp.Status=draft

**Parent Container** [StbMFreshnessValueInformation](#page-194-2)

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter specifies if the freshness value shall be determined through a

**Tags:** atp.Status=draft

<span id="page-196-0"></span>C-function (CD) or a software component (SW-C).

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

[StbMFreshnessValue](#page-198-1) 0..\* Container with the Freshness Value configurations

197 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

CFUNC The StbM queries the freshness for every PDU

<span id="page-196-1"></span>NONE The StbM does not use the freshness value.

SERVICE The StbM queries the freshness for every PDU

Management.

using a C function API. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

using the Rte service port Freshness

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** [NONE](#page-196-1) **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Included Containers**

**Range**

**SWS Item [ECUC\_StbM\_00076] Parameter Name** StbMQueryFreshnessValue **Parent Container** [StbMFreshnessValueInformation](#page-194-2)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

+literal

+literal

+literal

StbMFreshnessValueInformation:

StbMFreshnessValue: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

EcucParamConfContainerDef StbMQueryFreshnessValue:

+parameter

EcucEnumerationParamDef defaultValue = NONE

StbMGetTxTruncFreshnessValueFuncName: EcucFunctionNameDef

StbMGetTxConfFreshnessValueFuncName: EcucFunctionNameDef

StbMGetRxFreshnessValueFuncName: EcucFunctionNameDef

> StbMFreshnessValueTruncLength: EcucIntegerParamDef

StbMFreshnessValueLength: EcucIntegerParamDef

StbMFreshnessValueId: EcucIntegerParamDef

> min = 0 max = 64 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 64 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+parameter

**Figure 10.9** 198 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

+parameter

StbMGetTxFreshnessValueFuncName: EcucFunctionNameDef

> lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R22-11

NONE: EcucEnumerationLiteralDef

CFUNC: EcucEnumerationLiteralDef

SERVICE: EcucEnumerationLiteralDef

<span id="page-198-0"></span>**10.2.11 StbMFreshnessValue**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 64 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00084] Parameter Name** StbMFreshnessValueLength **Parent Container** [StbMFreshnessValue](#page-198-1)

**Type** EcucIntegerParamDef

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00082] Container Name** StbMFreshnessValue

**SWS Item [ECUC\_StbM\_00083] Parameter Name** StbMFreshnessValueId **Parent Container** [StbMFreshnessValue](#page-198-1)

**Parent Container** [StbMFreshnessValueInformation](#page-194-2)

**Description** Container with the Freshness Value configurations

<span id="page-198-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

normal counter or a time value.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** This parameter defines the complete length in bits of the Freshness Value. As long as

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

199 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

the key doesn't change the counter shall not overflow. The length of the counter shall be determined based on the expected life time of the corresponding key and frequency

**Tags:** atp.Status=draft

of usage of the counter. **Tags:** atp.Status=draft

**Description** This parameter defines the Id of the Freshness Value. The Freshness Value might be a

**Pre-compile time** X All Variants

payload of the Secured Time Synchronization Messages. This length is specific to the least significant bits of the complete Freshness Counter. If the parameter is 0 no Freshness Value is included in the Secured Time Synchronization Messages.

**SWS Item [ECUC\_StbM\_00085]**

**Parent Container** [StbMFreshnessValue](#page-198-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-199-0"></span>**10.3 Constraints**

*[RS\\_TS\\_00013\)](#page-21-6)*

**Range** 0 .. 64 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

[GlobalTimeMaster](#page-173-3) is set to TRUE.c*()*

<span id="page-199-1"></span>**10.4 Published Information**

[upInterval](#page-174-1) shall be set to 0.c*[\(RS\\_TS\\_00024\)](#page-22-1)*

**Parameter Name** StbMFreshnessValueTruncLength

**Description** This parameter defines the length in bits of the Freshness Value to be included in the

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[SWS\_StbM\_CONSTR\_00001]** dIf variant is VARIANT-POST-BUILD, [StbMAl-](#page-173-3)

**[SWS\_StbM\_CONSTR\_00002]** dIf variant is VARIANT-POST-BUILD, [StbMIsSys](#page-174-0)[temWideGlobalTimeMaster](#page-174-0) can only be set to TRUE, if [StbMAllowSystemWide-](#page-173-3)

<span id="page-199-2"></span>**[SWS\_StbM\_CONSTR\_00003]** dThe parameter [StbMOffsetTimeBase](#page-178-0) shall only be valid for [StbMSynchronizedTimeBaseIdentifier](#page-176-0) 16 to 31.c*[\(RS\\_TS\\_00012,](#page-21-5)*

<span id="page-199-3"></span>**[SWS\_StbM\_CONSTR\_00004]**{DRAFT} dIf parameter [StbMSynchronizedTime-](#page-176-0)[BaseIdentifier](#page-176-0) is greater than 15, multiplicity of parameter [StbMCyclicBack-](#page-174-1)

For details refer to the chapter 10.3 "Published Information" in [\[3,](#page-16-5) SWS BSW General].

200 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager

**Tags:** atp.Status=draft

[lowSystemWideGlobalTimeMaster](#page-173-3) shall be mandatory.c*()*

<span id="page-200-0"></span>**A Not applicable requirements**

<span id="page-200-1"></span>**[SWS\_StbM\_NA\_00140]** dThese requirements are not applicable to this specification.c*[\(RS\\_TS\\_00027,](#page-22-8) [RS\\_TS\\_20031,](#page-23-5) [RS\\_TS\\_20032,](#page-23-6) [RS\\_TS\\_20033,](#page-23-7) [RS\\_TS\\_20034,](#page-23-8) [RS\\_TS\\_20035,](#page-24-0) [RS\\_TS\\_20036,](#page-24-1) [RS\\_TS\\_20037,](#page-24-2) [RS\\_TS\\_20038,](#page-24-3) [RS\\_TS\\_20039,](#page-24-4) [RS\\_TS\\_20040,](#page-24-5) [RS\\_TS\\_20041,](#page-24-6) [RS\\_TS\\_20042,](#page-24-7) [RS\\_TS\\_20043,](#page-24-8) [RS\\_TS\\_20044,](#page-24-9) [RS\\_TS\\_20045,](#page-24-10) [RS\\_TS\\_20046,](#page-24-11) [RS\\_TS\\_20047,](#page-24-12) [RS\\_TS\\_20048,](#page-24-13) [RS\\_TS\\_20051,](#page-24-14) [RS\\_TS\\_20052,](#page-25-2) [RS\\_TS\\_20053,](#page-25-3) [RS\\_TS\\_20054,](#page-25-4) [RS\\_TS\\_20058,](#page-25-5) [RS\\_TS\\_20059,](#page-25-6) [RS\\_TS\\_20060,](#page-25-7) [RS\\_TS\\_20061,](#page-25-8) [RS\\_TS\\_20062,](#page-25-9) [RS\\_TS\\_20063,](#page-25-10) [RS\\_TS\\_20066,](#page-25-11) [RS\\_TS\\_20068,](#page-25-12) [RS\\_TS\\_20071,](#page-25-13) [RS\\_TS\\_20072,](#page-25-14) [RS\\_TS\\_20073,](#page-25-15) [RS\\_TS\\_20074,](#page-26-4) [SRS\\_BSW\\_00005,](#page-26-5) [SRS\\_BSW\\_00006,](#page-26-6) [SRS\\_BSW\\_00007,](#page-26-7) [SRS\\_BSW\\_00009,](#page-26-8) [SRS\\_-](#page-26-9) [BSW\\_00010,](#page-26-9) [SRS\\_BSW\\_00160,](#page-26-10) [SRS\\_BSW\\_00161,](#page-26-11) [SRS\\_BSW\\_00162,](#page-26-12) [SRS\\_-](#page-26-13) [BSW\\_00164,](#page-26-13) [SRS\\_BSW\\_00168,](#page-26-14) [SRS\\_BSW\\_00170,](#page-26-15) [SRS\\_BSW\\_00304,](#page-26-16) [SRS\\_-](#page-26-17) [BSW\\_00307,](#page-26-17) [SRS\\_BSW\\_00308,](#page-27-3) [SRS\\_BSW\\_00309,](#page-27-4) [SRS\\_BSW\\_00312,](#page-27-5) [SRS\\_-](#page-27-6) [BSW\\_00314,](#page-27-6) [SRS\\_BSW\\_00325,](#page-27-7) [SRS\\_BSW\\_00328,](#page-27-8) [SRS\\_BSW\\_00334,](#page-27-9) [SRS\\_-](#page-28-8) [BSW\\_00336,](#page-28-8) [SRS\\_BSW\\_00341,](#page-28-9) [SRS\\_BSW\\_00342,](#page-28-10) [SRS\\_BSW\\_00344,](#page-28-11) [SRS\\_-](#page-28-12) [BSW\\_00347,](#page-28-12) [SRS\\_BSW\\_00353,](#page-28-13) [SRS\\_BSW\\_00375,](#page-28-14) [SRS\\_BSW\\_00378,](#page-28-15) [SRS\\_-](#page-29-3) [BSW\\_00398,](#page-29-3) [SRS\\_BSW\\_00399,](#page-29-4) [SRS\\_BSW\\_00400,](#page-29-5) [SRS\\_BSW\\_00404,](#page-29-6) [SRS\\_-](#page-29-7) [BSW\\_00405,](#page-29-7) [SRS\\_BSW\\_00413,](#page-29-8) [SRS\\_BSW\\_00415,](#page-29-9) [SRS\\_BSW\\_00416,](#page-29-10) [SRS\\_-](#page-29-11) [BSW\\_00417,](#page-29-11) [SRS\\_BSW\\_00422,](#page-29-12) [SRS\\_BSW\\_00426,](#page-29-13) [SRS\\_BSW\\_00427,](#page-30-3) [SRS\\_-](#page-30-4) [BSW\\_00428,](#page-30-4) [SRS\\_BSW\\_00432,](#page-30-5) [SRS\\_BSW\\_00433,](#page-30-6) [SRS\\_BSW\\_00437,](#page-30-7) [SRS\\_-](#page-30-8)*

*[BSW\\_00438,](#page-30-8) [SRS\\_BSW\\_00439,](#page-30-9) [SRS\\_BSW\\_00440,](#page-30-10) [SRS\\_BSW\\_00453\)](#page-30-11)*

201 of 201 Document ID 421: AUTOSAR\_SWS\_SynchronizedTimeBaseManager