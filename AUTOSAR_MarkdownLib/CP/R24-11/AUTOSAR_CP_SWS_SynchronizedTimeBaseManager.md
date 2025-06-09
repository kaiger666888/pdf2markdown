• Offset Time Bases removed

• Cloning of Time Bases enhanced

• Support for a Disciplined HW Clock

• Time Validation enhanced: Fallback Virtual Local Time, rate validation and time progression monitoring added

• Validation findings for "Secured Time Synchronization" incorporated

• Type of Time Base no longer depends on the ID but on the newly introduced

• API StbM\_GetCurrentTime modified to

• Several minor clarifications and

corrections

Type parameter

• Support for "Secured Time Synchronization" added

query the Time Tuple

• Restorage of Global Time from persistent memory enhanced

added

**Document Title** Specification of Synchronized

**Document Change History**

5

1 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 421

Time-Base Manager

• Support for CAN HW timestamping

• API for cloning of timebases added

• Rate correction of the sync reception

• Update for Time Validation feature support for time gateways - ring buffer

• Attribute "Variation" of the R-Port

• Timesync definitions moved to

• Multicore Distribution support (draft)

• Clarification regarding behavior when Time Stamp or User Data is invalid

• Changed Document Status from Final to

• Modifications to enhance the precision of Global Time Synchronization

clarifications / editorial changes; For

• New interface Set/GetBusProtocolParam added to access bus specific protocol

MeasurementNotification and DET Error from StbM\_BusGetCurrentTime and StbM\_BusSetGlobalTime APIs corrected

• Several minor clarifications and

added to pDelay data

4

added

delay added

corrections

parameters

RS\_TimeSync

published

5

2 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• Time Validation (draft)

• Clarification on StbM "Time Notifications" Feature

• Additional minor corrections /

details please refer to the ChangeDocumentation

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

apply rate correction

Time Leap behavior

• Additional minor corrections /

details please refer to the ChangeDocumentation

• Rate Correction added

added

added

StbM\_Init

userDataPtr

passed by pointer

CAN and Ethernet

schedule tables

5

3 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

uint32

• Corrections and clarification on how to

• Clarifications on Time Base Status and

clarifications / editorial changes; For

• Time precision measurement support

• Time/status notification mechanism

• Various enhancements and corrections

• StbM\_TimeStampRawType changed to

• StbM\_BusSetGlobalTime allow NULL as

• Debugging support marked as obsolete

• Concept "Global Time Synchronization" incorporated to replace (and by that improve) original functionality and to support new functionality, e.g. support of

• Support for gateways to enable time domains spanning several busses

• Due to deficiencies R4.0/1 content has been removed (e.g. customer API + polling of time-base providers). Exception: API to synchronize OS

• "const" added to input arguments

• Config parameter argument added to

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

• Clarification on Autonomous Time

• Parameter StbMMainFunctionPeriod

• Requirements StbM\_0030 and 00035

• Restructuring of and clarification w.r.t. Service Interface related chapters

• Parameters StbMFlexRayClusterRef / StbMTtcanClusterRef set to obsolete

• Contradictions in error handling removed

• Removed chapter(s) on change

• Added chapter service interfaces

• Reworked according to the new

• Added Subchapter 3.x due to SWS

• Added functionality for absolute time

• Binding character of the Standardized AUTOSAR Interfaces mentioned in the

• Missing Port Driver DET Error Codes

• SRS\_General: SRS\_BSW\_00004

• Added "Known Limitations"

Maintenance

added

removed

• Editorial changes

documentation

General Rollout

provision

Administration • Initial Release

4 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

SWS\_BSWGeneral

SWS Documents.

4

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-11-0) 12

[2 Acronyms, Abbreviations and Definitions](#page-15-0) 16

[3 Related documentation](#page-19-0) 20

[4 Constraints and assumptions](#page-20-0) 21

[5 Dependencies to other modules](#page-22-0) 23

[6 Requirements Tracing](#page-23-0) 24

[7 Functional specification](#page-30-0) 31

[7.1 Overview](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.1.1 Types of Time Bases](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . 31 [7.1.1.1 Synchronized Time Bases](#page-31-0) . . . . . . . . . . . . . . . 32 [7.1.1.2 Pure Local Time Bases](#page-31-1) . . . . . . . . . . . . . . . . 32 [7.1.2 Roles of the StbM](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.1.2.1 Global Time Master](#page-33-0) . . . . . . . . . . . . . . . . . . 34 [7.1.2.2 Time Slave](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . 34 [7.1.2.3 Time Gateway](#page-33-2) . . . . . . . . . . . . . . . . . . . . . 34

[7.2 Virtual Local Time](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.2.1 Primary Virtual Local Time](#page-34-0) . . . . . . . . . . . . . . . . . . . 35 [7.2.2 Fallback Virtual Local Time](#page-36-0) . . . . . . . . . . . . . . . . . . . 37 [7.3 Local Instance of the Global Time](#page-38-0) . . . . . . . . . . . . . . . . . . . . . 39 [7.3.1 Progressing the Local Instance of the Global Time by a free-](#page-39-0)

6 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[running HW clock](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . 40

[7.3.1.1 Main Time Tuple](#page-39-1) . . . . . . . . . . . . . . . . . . . . 40

[5.1 Code file structure](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.2 Header file structure](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[1.1 Use Cases](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.2 Functional Overview](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Acronyms and Abbreviation](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2 Definitions](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-19-1) . . . . . . . . . . . . 20 [3.2 Related specification](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[4.1 Limitations](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.1 OS ScheduleTable](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.2 Synchronized Time Base Identifier](#page-20-3) . . . . . . . . . . . . . . . 21 [4.1.3 Mode switches](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.4 Configuration](#page-20-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.5 Fallback Virtual Local Time](#page-20-6) . . . . . . . . . . . . . . . . . . . 21 [4.1.6 Out of scope](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.2 Applicability to car domains](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.3 Conflicts](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

**Contents**

[7.3.1.2 Main Time Triple](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42

[ciplined HW clock](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43

[Primary Virtual Local Time](#page-44-0) . . . . . . . . . . . . . . . . . . . 45

[7.3.2 Progressing the Local Instance of the Global Time by a dis-](#page-42-0)

[7.3.3 Handling the Local Instance of the Global Time in absence of](#page-44-0)

[7.4 Synchronized Time Bases](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.4.1 Global Time Master](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50 [7.4.2 Time Slave](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.4.2.1 Calculation of the SyncLocal Time Tuple](#page-52-0) . . . . . . . 53 [7.4.2.2 Calculation of the Updated Rx Time Tuple](#page-53-0) . . . . . . 54 [7.4.2.3 General](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . 54

[7.5 Pure Local Time Bases](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.6 Synchronization State](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.6.1 Global Time Master](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . 57 [7.6.2 Time Slaves](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.7 User Data](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.8 Startup behavior](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.8.1 Preconditions](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.8.2 Initialization](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.9 Shutdown behavior](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.10 Immediate Time Synchronization](#page-63-0) . . . . . . . . . . . . . . . . . . . . . 64 [7.11 Time Correction](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.11.1 Rate Correction Measurement \(for Time Slaves\)](#page-64-1) . . . . . . . 65 [7.11.1.1 Rate Measurement by Timesync Module](#page-65-0) . . . . . . . 66 [7.11.1.2 Rate Measurement by StbM](#page-66-0) . . . . . . . . . . . . . . 67 [7.11.2 Rate and Offset Correction \(for Time Slaves\)](#page-72-0) . . . . . . . . . 73 [7.11.2.1 Offset Correction by Jump](#page-73-0) . . . . . . . . . . . . . . . 74 [7.11.2.2 Offset Correction by Rate Adaption](#page-74-0) . . . . . . . . . . 75

[7.11.3 Time Extrapolation and Rate Correction for Global Time Mas-](#page-77-0)

[7.12 Time Base Cloning](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [7.13 Notification of Customers](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . 86 [7.13.1 Time Notifications](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . . 86 [7.13.2 Status Notifications](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . 90 [7.14 Triggering Customers](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [7.15 Time Recording](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [7.15.1 General](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [7.15.2 Global Time Precision Measurement Support](#page-95-2) . . . . . . . . . 96 [7.15.2.1 Synchronized Time Base Record Table](#page-96-0) . . . . . . . . 97 [7.15.2.2 Snapshot Conditions](#page-98-0) . . . . . . . . . . . . . . . . . . 99

[7.16 Time Validation](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [7.16.1 Record Tables](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [7.16.1.1 Time Slave/Master](#page-101-1) . . . . . . . . . . . . . . . . . . . 102 [7.16.1.2 Pdelay Initiator/Responder](#page-104-0) . . . . . . . . . . . . . . . 105 [7.16.1.3 Common](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . 107 [7.16.2 Time Validation Snapshot Conditions](#page-107-0) . . . . . . . . . . . . . 108

7 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[ters](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78

[7.16.2.1 Time Slave/Master](#page-107-1) . . . . . . . . . . . . . . . . . . . 108 [7.16.2.2 Pdelay Initiator/Responder](#page-109-0) . . . . . . . . . . . . . . . 110 [7.16.2.3 Common](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . 111 [7.16.3 Monitoring the progression of the Local Instance of Global Time1](#page-111-0)12 [7.16.4 Rate validation](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [7.16.4.1 Calculation of Rate Jitter](#page-114-0) . . . . . . . . . . . . . . . . 115 [7.16.4.2 Calculation of Rate Wander](#page-116-0) . . . . . . . . . . . . . . 117

[7.17 Freshness Value](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [7.18 Interaction with User Defined Timesync Module \(CDD\)](#page-121-0) . . . . . . . . . 122 [7.19 Multicore Distribution](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [7.20 Error Handling](#page-122-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [7.21 Error Classification](#page-122-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [7.21.1 Development Errors](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . 124 [7.21.2 Runtime Errors](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [7.21.3 Production Errors](#page-123-2) . . . . . . . . . . . . . . . . . . . . . . . . 124 [7.21.4 Extended Production Errors](#page-123-3) . . . . . . . . . . . . . . . . . . . 124 [7.22 Version Check](#page-123-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124

[8 API specification](#page-124-0) 125

8 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[8.1 Imported types](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [8.2 Type definitions](#page-124-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [8.2.1 Extension to Std\\_ReturnType](#page-124-3) . . . . . . . . . . . . . . . . . . 125 [8.2.2 StbM\\_ConfigType](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . . 126 [8.2.3 StbM\\_MeasurementType](#page-125-1) . . . . . . . . . . . . . . . . . . . . 126 [8.3 Function definitions](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [8.3.1 StbM\\_GetVersionInfo](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . 127 [8.3.2 StbM\\_Init](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [8.3.3 StbM\\_GetCurrentTime](#page-128-0) . . . . . . . . . . . . . . . . . . . . . 129 [8.3.4 StbM\\_GetCurrentSafeTime](#page-129-0) . . . . . . . . . . . . . . . . . . . 130 [8.3.5 StbM\\_GetCurrentVirtualLocalTime](#page-130-0) . . . . . . . . . . . . . . . 131 [8.3.6 StbM\\_GetFallbackVirtualLocalTime](#page-131-0) . . . . . . . . . . . . . . 132 [8.3.7 StbM\\_SetGlobalTime](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . 133 [8.3.8 StbM\\_UpdateGlobalTime](#page-133-0) . . . . . . . . . . . . . . . . . . . . 134 [8.3.9 StbM\\_SetUserData](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . 136 [8.3.10 StbM\\_BusSetGlobalTime](#page-136-0) . . . . . . . . . . . . . . . . . . . . 137 [8.3.11 StbM\\_GetRateDeviation](#page-138-0) . . . . . . . . . . . . . . . . . . . . 139 [8.3.12 StbM\\_SetRateCorrection](#page-139-0) . . . . . . . . . . . . . . . . . . . . 140 [8.3.13 StbM\\_GetTimeLeap](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . 141 [8.3.14 StbM\\_GetTimeBaseStatus](#page-141-0) . . . . . . . . . . . . . . . . . . . 142 [8.3.15 StbM\\_CloneTimeBase](#page-142-0) . . . . . . . . . . . . . . . . . . . . . 143 [8.3.16 StbM\\_SetCloningOffset](#page-143-0) . . . . . . . . . . . . . . . . . . . . . 144 [8.3.17 StbM\\_StartTimer](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . 145 [8.3.18 StbM\\_GetSyncTimeRecordHead](#page-145-0) . . . . . . . . . . . . . . . . 146 [8.3.19 StbM\\_TriggerTimeTransmission](#page-146-0) . . . . . . . . . . . . . . . . 147 [8.3.20 StbM\\_GetTimeBaseUpdateCounter](#page-147-0) . . . . . . . . . . . . . . 148 [8.3.21 StbM\\_GetMasterConfig](#page-148-0) . . . . . . . . . . . . . . . . . . . . . 149

[8.3.22 StbM\\_CanSetSlaveTimingData](#page-149-0) . . . . . . . . . . . . . . . . . 150 [8.3.23 StbM\\_ FrSetSlaveTimingData](#page-150-0) . . . . . . . . . . . . . . . . . 151 [8.3.24 StbM\\_EthSetSlaveTimingData](#page-150-1) . . . . . . . . . . . . . . . . . 151 [8.3.25 StbM\\_CanSetMasterTimingData](#page-152-0) . . . . . . . . . . . . . . . . 153 [8.3.26 StbM\\_FrSetMasterTimingData](#page-152-1) . . . . . . . . . . . . . . . . . 153 [8.3.27 StbM\\_EthSetMasterTimingData](#page-153-0) . . . . . . . . . . . . . . . . 154 [8.3.28 StbM\\_EthSetPdelayInitiatorData](#page-154-0) . . . . . . . . . . . . . . . . 155 [8.3.29 StbM\\_EthSetPdelayResponderData](#page-155-0) . . . . . . . . . . . . . . 156 [8.3.30 StbM\\_GetBusProtocolParam](#page-156-0) . . . . . . . . . . . . . . . . . . 157 [8.3.31 StbM\\_SetBusProtocolParam](#page-157-0) . . . . . . . . . . . . . . . . . . 158 [8.3.32 StbM\\_GetTxFreshness](#page-158-0) . . . . . . . . . . . . . . . . . . . . . 159 [8.3.33 StbM\\_GetTxFreshnessTruncData](#page-159-0) . . . . . . . . . . . . . . . 160 [8.3.34 StbM\\_SPduTxConfirmation](#page-161-0) . . . . . . . . . . . . . . . . . . . 162 [8.3.35 StbM\\_GetRxFreshness](#page-162-0) . . . . . . . . . . . . . . . . . . . . . 163 [8.4 Callback notifications](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [8.5 Scheduled functions](#page-163-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [8.5.1 StbM\\_MainFunction](#page-163-2) . . . . . . . . . . . . . . . . . . . . . . . 164 [8.6 Expected interfaces](#page-164-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 165 [8.6.1 Mandatory interfaces](#page-164-1) . . . . . . . . . . . . . . . . . . . . . . 165 [8.6.2 Optional interfaces](#page-164-2) . . . . . . . . . . . . . . . . . . . . . . . . 165 [8.6.3 Configurable interfaces](#page-165-0) . . . . . . . . . . . . . . . . . . . . . 166 [8.6.3.1 SyncTimeRecordBlockCallback](#page-166-0) . . . . . . . . . . . . 167 [8.6.3.2 StatusNotificationCallback](#page-166-1) . . . . . . . . . . . . . . . 167 [8.6.3.3 <Customer>\\_TimeNotificationCallback](#page-167-0) . . . . . . . . 168 [8.6.3.4 SPduTxConfirmationFct](#page-168-0) . . . . . . . . . . . . . . . . 169 [8.6.3.5 GetTxFreshnessTruncDataFct](#page-169-0) . . . . . . . . . . . . . 170 [8.6.3.6 GetTxFreshnessFct](#page-170-0) . . . . . . . . . . . . . . . . . . 171 [8.6.3.7 GetRxFreshnessFct](#page-171-0) . . . . . . . . . . . . . . . . . . 172

[8.7 Service Interfaces](#page-171-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [8.7.1 Provided Ports](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 173 [8.7.1.1 GlobalTime\\_Master](#page-172-1) . . . . . . . . . . . . . . . . . . 173 [8.7.1.2 GlobalTime\\_Slave](#page-172-2) . . . . . . . . . . . . . . . . . . . 173 [8.7.1.3 GlobalTime\\_StatusEvent](#page-173-0) . . . . . . . . . . . . . . . . 174 [8.7.1.4 StartTimer](#page-173-1) . . . . . . . . . . . . . . . . . . . . . . . . 174 [8.7.2 Required Ports](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 175 [8.7.2.1 GlobalTime\\_TimeEvent](#page-174-1) . . . . . . . . . . . . . . . . 175 [8.7.2.2 GlobalTime\\_Measurement](#page-174-2) . . . . . . . . . . . . . . . 175 [8.7.2.3 TimeBaseProviderNotification\\_Eth](#page-175-0) . . . . . . . . . . 176 [8.7.2.4 TimeBaseProviderNotification\\_Fr](#page-176-0) . . . . . . . . . . . 177 [8.7.2.5 TimeBaseProviderNotification\\_Can](#page-176-1) . . . . . . . . . . 177 [8.7.2.6 FreshnessManagement](#page-177-0) . . . . . . . . . . . . . . . . 178 [8.7.3 Sender-Receiver Interfaces](#page-177-1) . . . . . . . . . . . . . . . . . . . 178 [8.7.3.1 StatusNotification](#page-177-2) . . . . . . . . . . . . . . . . . . . . 178 [8.7.4 Client-Server-Interfaces](#page-178-0) . . . . . . . . . . . . . . . . . . . . . 179 [8.7.4.1 GlobalTime\\_Master](#page-178-1) . . . . . . . . . . . . . . . . . . 179 [8.7.4.2 GlobalTime\\_Slave](#page-181-0) . . . . . . . . . . . . . . . . . . . 182

9 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[8.7.4.3 StartTimer](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . . . 185 [8.7.4.4 TimeNotification](#page-184-1) . . . . . . . . . . . . . . . . . . . . 185 [8.7.4.5 MeasurementNotification](#page-185-0) . . . . . . . . . . . . . . . 186 [8.7.4.6 TimeBaseProviderNotification\\_Eth](#page-186-0) . . . . . . . . . . 187 [8.7.4.7 TimeBaseProviderNotification\\_Fr](#page-187-0) . . . . . . . . . . . 188 [8.7.4.8 TimeBaseProviderNotification\\_Can](#page-188-0) . . . . . . . . . . 189 [8.7.4.9 FreshnessManagement](#page-189-0) . . . . . . . . . . . . . . . . 190 [8.7.5 Implementation Data Types](#page-192-0) . . . . . . . . . . . . . . . . . . . 193 [8.7.5.1 StbM\\_PortIdType](#page-193-0) . . . . . . . . . . . . . . . . . . . . 194 [8.7.5.2 StbM\\_SynchronizedTimeBaseType](#page-193-1) . . . . . . . . . . 194 [8.7.5.3 StbM\\_TimeBaseStatusType](#page-194-0) . . . . . . . . . . . . . . 195 [8.7.5.4 StbM\\_TimeBaseNotificationType](#page-195-0) . . . . . . . . . . . 196 [8.7.5.5 StbM\\_VirtualLocalTimeType](#page-197-0) . . . . . . . . . . . . . . 198 [8.7.5.6 StbM\\_TimeStampShortType](#page-198-0) . . . . . . . . . . . . . . 199 [8.7.5.7 StbM\\_TimeStampType](#page-198-1) . . . . . . . . . . . . . . . . . 199 [8.7.5.8 StbM\\_TimeTupleType](#page-199-0) . . . . . . . . . . . . . . . . . 200 [8.7.5.9 StbM\\_TimeTripleType](#page-200-0) . . . . . . . . . . . . . . . . . 201 [8.7.5.10 StbM\\_TimeDiffType](#page-200-1) . . . . . . . . . . . . . . . . . . 201 [8.7.5.11 StbM\\_RateDeviationType](#page-201-0) . . . . . . . . . . . . . . . 202 [8.7.5.12 StbM\\_CloneConfigType](#page-201-1) . . . . . . . . . . . . . . . . 202 [8.7.5.13 StbM\\_UserDataType](#page-202-0) . . . . . . . . . . . . . . . . . . 203 [8.7.5.14 StbM\\_CustomerIdType](#page-203-0) . . . . . . . . . . . . . . . . . 204 [8.7.5.15 StbM\\_SyncRecordTableHeadType](#page-203-1) . . . . . . . . . . 204 [8.7.5.16 StbM\\_SyncRecordTableBlockType](#page-204-0) . . . . . . . . . . 205 [8.7.5.17 StbM\\_MasterConfigType](#page-205-0) . . . . . . . . . . . . . . . . 206 [8.7.5.18 StbM\\_EthTimeMasterMeasurementType](#page-205-1) . . . . . . . 206 [8.7.5.19 StbM\\_FrTimeMasterMeasurementType](#page-206-0) . . . . . . . 207 [8.7.5.20 StbM\\_CanTimeMasterMeasurementType](#page-207-0) . . . . . . 208 [8.7.5.21 StbM\\_EthTimeSlaveMeasurementType](#page-208-0) . . . . . . . 209 [8.7.5.22 StbM\\_FrTimeSlaveMeasurementType](#page-209-0) . . . . . . . . 210 [8.7.5.23 StbM\\_CanTimeSlaveMeasurementType](#page-210-0) . . . . . . . 211 [8.7.5.24 StbM\\_PdelayInitiatorMeasurementType](#page-211-0) . . . . . . . 212 [8.7.5.25 StbM\\_PdelayResponderMeasurementType](#page-212-0) . . . . . 213 [8.7.5.26 StbM\\_TimeSyncType](#page-213-0) . . . . . . . . . . . . . . . . . . 214 [8.7.5.27 StbM\\_ProtocolParamType](#page-214-0) . . . . . . . . . . . . . . . 215 [8.7.5.28 StbM\\_FreshnessArrayType](#page-215-0) . . . . . . . . . . . . . . 216

[9 Sequence diagrams](#page-216-0) 217

[10 Configuration specification](#page-225-0) 226

10 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[10.1 How to read this chapter](#page-225-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 226 [10.2 Containers and configuration parameters](#page-225-2) . . . . . . . . . . . . . . . . . 226 [10.2.1 StbM](#page-225-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 226

[9.1 StbM Initialization](#page-216-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 217 [9.2 Immediate Time Synchronisation](#page-217-0) . . . . . . . . . . . . . . . . . . . . . 218 [9.3 Explicit synchronization of OS ScheduleTable](#page-219-0) . . . . . . . . . . . . . . 220 [9.4 Rx Time Tuple Processing Sequence](#page-220-0) . . . . . . . . . . . . . . . . . . . 221

[10.2.2 StbMGeneral](#page-227-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 228 [10.2.3 StbMSynchronizedTimeBase](#page-230-0) . . . . . . . . . . . . . . . . . . 231 [10.2.4 StbMTimeCorrection](#page-240-0) . . . . . . . . . . . . . . . . . . . . . . . 241 [10.2.5 StbMLocalTimeClock](#page-247-0) . . . . . . . . . . . . . . . . . . . . . . 248 [10.2.6 StbMDisciplinedClock](#page-250-0) . . . . . . . . . . . . . . . . . . . . . . 251 [10.2.7 StbMFallbackTimeClock](#page-251-0) . . . . . . . . . . . . . . . . . . . . . 252 [10.2.8 StbMTimeRecording](#page-254-0) . . . . . . . . . . . . . . . . . . . . . . . 255 [10.2.9 StbMTimeValidation](#page-256-0) . . . . . . . . . . . . . . . . . . . . . . . 257 [10.2.10 StbMNotificationCustomer](#page-260-0) . . . . . . . . . . . . . . . . . . . 261 [10.2.11 StbMTriggeredCustomer](#page-262-0) . . . . . . . . . . . . . . . . . . . . 263 [10.2.12 StbMFreshnessValueInformation](#page-264-0) . . . . . . . . . . . . . . . . 265 [10.2.13 StbMFreshnessValue](#page-269-0) . . . . . . . . . . . . . . . . . . . . . . 270 [10.3 Constraints](#page-271-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 272 [10.4 Published Information](#page-271-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 272

[A Not applicable requirements](#page-272-0) 273

[B Change history of AUTOSAR traceable itemss](#page-273-0) 274

[lease R24-11](#page-273-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 274 [B.1.1 Added Specification Items in R24-11](#page-273-2) . . . . . . . . . . . . . . 274 [B.1.2 Changed Specification Items in R24-11](#page-273-3) . . . . . . . . . . . . 274 [B.1.3 Deleted Specification Items in R24-11](#page-274-0) . . . . . . . . . . . . . 275 [B.1.4 Added Constraints in R24-11](#page-274-1) . . . . . . . . . . . . . . . . . . 275 [B.1.5 Changed Constraints in R24-11](#page-274-2) . . . . . . . . . . . . . . . . 275 [B.1.6 Deleted Constraints in R24-11](#page-274-3) . . . . . . . . . . . . . . . . . 275

[lease R23-11](#page-274-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 275 [B.2.1 Added Specification Items in R23-11](#page-274-5) . . . . . . . . . . . . . . 275 [B.2.2 Changed Specification Items in R23-11](#page-275-0) . . . . . . . . . . . . 276 [B.2.3 Deleted Specification Items in R23-11](#page-275-1) . . . . . . . . . . . . . 276 [B.2.4 Added Constraints in R23-11](#page-275-2) . . . . . . . . . . . . . . . . . . 276 [B.2.5 Changed Constraints in R23-11](#page-276-0) . . . . . . . . . . . . . . . . 277 [B.2.6 Deleted Constraints in R23-11](#page-276-1) . . . . . . . . . . . . . . . . . 277

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-273-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-274-4)

11 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-11-0"></span>**1 Introduction and functional overview**

• **Synchronization of RunnableEntities**

• **Provision of absolute or relative time value**

Typical examples of this use case are:

tem.

<span id="page-11-1"></span>**1.1 Use Cases**

progression of it.

<span id="page-11-2"></span>**1.2 Functional Overview**

modules.

This document specifies the functionality, API and the configuration of the Synchronized Time-Base Manager (StbM) module. The purpose of the Synchronized Time-Base Manager is to provide Synchronized Time Bases to its customers, i.e., time bases, which are synchronized with time bases on other nodes of a distributed sys-

Two main use cases are supported by the Synchronized Time-Base Manager:

synchronous actuator triggering by different RunnableEntities.

multi-purpose cameras can be temporally correlated.

An arbitrary number of RunnableEntities must be executed synchronously. Synchronous means that they shall start with a well-defined and guaranteed relative offset (e.g. relative offset "0", means the execution shall occur at the same point in time). Such a requirement can be specified by the [\[1,](#page-19-3) AUTOSAR Timing Extensions] and must be fulfilled independently of the actual deployment of the software components. Typcial examples of this use case are the sensor data read out or

The application (and other BSW modules) shall provide a central module that is responsible for the provision of information about absolute or relative time and

**–** Sensor data fusion: Data from various sensor systems like radar or stereo

**–** Event data recording: In some cases, e.g. crash, it is desirable to store data about the events and the internal state of different ECUs. For a temporal correlation of these events and states a common time base is required.

**–** Access to synchronized calendar time for diagnostic events storage.

[Figure](#page-12-0) [1.1](#page-12-0) illustrates how the Synchronized Time-Base Manager interacts with other

12 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-12-0"></span>**Figure 1.1: Synchronized Time-Base Manager as broker**

The Synchronized Time-Base Manager itself does not provide means like network time protocols or time agreement protocols to synchronize its (local) Time Bases to Time Bases on other nodes. It interacts with the <Bus>TSyn modules of the BSW to achieve such synchronization. Those modules take as shown in [Figure](#page-12-0) [1.1](#page-12-0) the role of a Time

With the information retrieved from the provider modules, the Synchronized Time-Base

BSW modules and SW-C, which take the role of a customer, consume the time information provided and managed by the Synchronized Time-Base Manager. Three types

Thus, the Synchronized Time-Base Manager acts as Time Base broker by offering the customers access to Synchronized Time Bases. Doing so, the Synchronized Time-

Providing access to any Synchronized Time Base between the updates by the Time Base Providers is usually realized by using a Hardware Reference Clock; often in combination with a Software Counter which keeps track of the Hardware Reference Clock's overflows. Together Software Counter and Hardware Reference clock form the [Vir](#page-18-1)[tual Local Time](#page-18-1) (despite the name the [Virtual Local Time](#page-18-1) is an actually re-

13 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Manager is able to synchronize its Time Bases to Time Bases on other nodes.

Base Provider and support above mentioned time protocols.

Base Manager abstracts from the "real" Time Base provider.

of customers may be distingushed:

3. [Notification Customer](#page-17-0)

1. [Triggered Customer](#page-18-0)

2. [Active Customer](#page-16-0)

alized implementation).

This time is subsequently used to drive the time of the Time Bases, denoted as the [Local Instance of the Global Time](#page-16-1), taking account their Rate Deviations and

**Figure 1.2: Abstract Working Principle of the Synchronized Time-Base Manager**

The Synchronized Time-Base Manager will be the interface between the Freshness Value Manager (FVM) and the <Bus>TSyn modules. Once requested, the Freshness Value is provided to the <Bus>TSyn modules, and then used to secure the Time Syn-

14 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

chronization Messages. The FVM can either be a SW-C or a CDD.

Offsets to the underlying Virtual Local Time.

**Figure 1.3: StbM as interface for the Freshness Value**

The API for accessing the Synchronized Time Bases is provided to application software

TOSAR interfaces are specified in chapter [8](#page-124-0) ["API specification"](#page-124-0).

• For the interaction with application software components, standardized AU-

• For the interaction with other BSW modules, respective interfaces are specified

15 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

components as well as to other BSW modules:

in chapter [8.7](#page-171-1) ["Service Interfaces"](#page-171-1).

<span id="page-15-0"></span>**2 Acronyms, Abbreviations and Definitions**

that are not included in

• the [\[2,](#page-19-4) AUTOSAR glossary]

• and [\[3,](#page-19-5) RS Time Synchronization]

<span id="page-15-1"></span>**2.1 Acronyms and Abbreviation**

**Abbreviation Description**

ETH Ethernet

FR FlexRay

CAN Controller Area Network

DET Default Error Tracer ECU Electronic Control Unit

FV Freshness Value

TG [Global Time](#page-16-2) Timesync Time Synchronization

<span id="page-15-8"></span><span id="page-15-6"></span>r (Applied) rate

roc

<span id="page-15-2"></span>**2.2 Definitions**

<span id="page-15-5"></span>FVM Freshness Value Manager GTM Global Time Master NvM Non-volatile Memory ooc Offset correction value PTP Precision Time Protocol

<span id="page-15-9"></span>StbM Synchronized Time-Base Manager

<span id="page-15-4"></span>TSP Time Synchronization Provider TV [Virtual Local Time](#page-18-1) TGRx Global Time of Rx Time Tuple TGURx Global Time of Updated Rx Time

TL [Local Instance of the Global Time](#page-16-1)

The glossary below includes acronyms and abbreviations relevant to the StbM module

<span id="page-15-3"></span><Bus>TSyn A bus specific Time Synchronization Provider module

CanTSyn Time Synchronization Provider module for CAN

EthTSyn Time Synchronization Provider module for Ethernet

FrTSyn Time Synchronization Provider module for FlexRay FUP message Follow-Up message for a Synchronized Time Base

SYNC message Time Synchronization message for a Synchronized Time Base

**Table 2.1: Acronyms and Abbreviation**

16 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Rate offset as derived by [Offset Correction by Rate](#page-17-1)

<span id="page-15-7"></span>TLSync Local Instance of the Global Time at re-synchronization

rrc Rate (correction) as derived by rate measurement

[Adaption](#page-17-1)

A [Time Base Customer](#page-17-2) that autonomously calls the Synchro-

• to read time information for a Time Base from the Syn-

• to update the Time Base maintained by the Synchronized Time-Base Manager according to application information

• For a Time Master of a Synchronized Time Base and for Pure Local Time Bases it is the same as the [Rate Cor-](#page-17-3)

• For a Time Slave of a Synchronized Time Base it is calcu-

[Time Tuple](#page-18-2) which holds the current [Local Instance of](#page-16-1) [the Global Time](#page-16-1) and the corresponding current [Virtual](#page-18-1)

Secondary Virtual Local Time derived from a HW clock different than that one used for deriving the primary Virtual Local Time. The Fallback Virtual Local Time can be used to monitor the primary Virtual Local Time and as local replacement of the primary

reference time for the time synchronization across the network.

A scenario, where the main time source is (typically) temporarily not available and a another time source provides a (possibly

Local extrapolation of the current value of the time between two time value samples received from the Global Time Master by means of the [Virtual Local Time](#page-18-1) or a [Disciplined HW](#page-16-3)

Reference Time Triple [TLMain, TVMain, TVFallback] which extends the [Main Time Tuple](#page-16-4) [TLMain, TVMain] by a third member TVFallback, i.e., the Fallback [Virtual Local Time](#page-18-1) sampled at the point in time when the [Main Time Tuple](#page-16-4) is updated. The Main Time Triple allows to calculate, [Local Instance of](#page-16-1) [the Global Time](#page-16-1), if no Primary [Virtual Local Time](#page-18-1) is

Reference Time Tuple [TLMain, TVMain] to calculate the [Local](#page-16-1) [Instance of the Global Time](#page-16-1) based on the Primary [Vir](#page-18-1)[tual Local Time](#page-18-1), if no [Disciplined HW Clock](#page-16-3) is sup-

available (but the Fallback [Virtual Local Time](#page-18-1) is).

Rate that is applied for setting/calculating the [Local Instance](#page-16-1)

nized Time-Base Manager either

[of the Global Time](#page-16-1).

[rection](#page-17-3) rrc

<span id="page-16-3"></span>Disciplined HW Clock A HW clock, that can be adjusted in rate and offset to follow a

<span id="page-16-2"></span>Global Time Time value that is provided by the Global Time Master, i.e., the

degraded) time information

17 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[Local Time](#page-18-1)

[Clock](#page-16-3)

ported

reference clock.

lated by adding rrc and roc

Virtual Local Time, if that one is not available.

chronized Time-Base Manager or

**Term Definition**

<span id="page-16-0"></span>Active Time Base Customer

<span id="page-16-8"></span>Applied Rate

<span id="page-16-5"></span>Current Time Tuple

<span id="page-16-7"></span>hold-over

Time

<span id="page-16-9"></span>Main Time Triple

<span id="page-16-4"></span>Main Time Tuple

<span id="page-16-6"></span>Fallback Virtual Local Time

<span id="page-16-1"></span>Local Instance of the Global

A [Time Base Customer](#page-17-2) that is notified by the Synchronized Time-Base Manager, if the following Time Base related events

curred for a Time Base)

been previously set by the customer.

Correction by Rate Adaption is configured.

dicted time TLSync and the time value TGURx

deviates from the rate of a reference clock

the StbM by [StbM\\_BusSetGlobalTime](#page-136-1)

Time Tuple [TLSync, TVSync] which is derived at TVSync

• either based on [\[SWS\\_StbM\\_00355\]](#page-39-2)

• Time Base status has changed (e.g. a timeout has oc-

• Time Base value has reached a given value, which has

A offset value is applied at re-synchronization. This is to compensate a [Time Offset](#page-17-4) between StbM Local Instance of the Global Time TL and the time value TGURx reveived from the Time

Time interval [StbMOffsetCorrectionAdaptionInterval](#page-242-0) during which an additional rate adaption roc is applied, if Offset

A rate offset is applied additionally to the [Rate Correction](#page-17-3). This is to smoothly reduce a [Time Offset](#page-17-4) between StbM pre-

Time Tuple [TGRx, TVRx] derived upon ingress of a Follow-up message and handed over by the [BusTSyn](#page-15-3) modules to the StbM

Time interval on Timesync Module side between ingress of SYNC message and the forwarding of the [Rx Time Tuple](#page-17-6) to

• or derived from the [Disciplined HW Clock](#page-16-3), if sup-

The Synchronized Time-Base Manager supports 3 types of Time

**Term Definition**

occur:

Master.

<span id="page-17-9"></span>Offset Correction Offset value needed to compensate a [Time Offset](#page-17-4)

<span id="page-17-3"></span>Rate Correction Factor needed to compensate a [Rate Deviation](#page-17-5)

ported.

Base Customers:

<span id="page-17-5"></span>Rate Deviation A rate deviation value tells how much the frequence of a clock

by [StbM\\_BusSetGlobalTime](#page-136-1)

• [Active Customer](#page-16-0)

<span id="page-17-4"></span>Time Offset Time offset that remains after applying a [Rate Correction](#page-17-3)

18 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• [Triggered Customer](#page-18-0)

• [Notification Customer](#page-17-0)

<span id="page-17-0"></span>Notification Time Base Cus-

<span id="page-17-11"></span>Offset Correction by Jump

<span id="page-17-10"></span>Offset Correction Adaption Inter-

<span id="page-17-1"></span>Offset Correction by Rate Adap-

<span id="page-17-8"></span>SYNC Ingress Processing Delay

<span id="page-17-7"></span>SyncLocal Time Tuple

<span id="page-17-2"></span>Time Base Customer

tomer

val

tion

<span id="page-17-6"></span>Rx Time Tuple

The Timesync stack manages the time of a Time Base always via a Time Tuple structure, i.e., a Global Time sample and the corresponding sample of the Virtual Local Time, which are both sampled at the very same point in time. This is relevant for

1. Timesync Modules provide the received [Global Time](#page-16-2) in

2. Timesync Modules obtains the [Global Time](#page-16-2) to transmit

3. The application sets the [Global Time](#page-16-2), which is immediately extended by the StbM to a Time Tuple by adding the

4. The application reads the current time as a Time Tuple The StbM defines 5 special Time Tuples, which a sampled at

• [Updated Rx Time Tuple](#page-18-3) (relevant for use case 1) • [SyncLocal Time Tuple](#page-17-7) (relevant for use case 1)

It is essential to guarantee to the integrity of the Time Tuple.

A [Time Base Customer](#page-17-2) that is triggered by the Synchronized Time-Base Manager. Thus, the Synchronized Time-Base Manager itself is aware of the required functionality of the customer and uses the defined interface of the customer to access it. This functionality is currently limited to synchronization of OS Sched-

Time Tuple [TGURx, TVURx] derived from the [Rx Time Tuple](#page-17-6) by adding the rate corrected value of the [SYNC Ingress Pro](#page-17-8)[cessing Delay](#page-17-8) when [StbM\\_BusSetGlobalTime](#page-136-1) is called by

for progressing the [Local Instance of the Global Time](#page-16-1)

[back Virtual Local Time](#page-16-6) as a third member

• [Current Time Tuple](#page-16-5) (relevant for use case 2, 3 and 4)

current value of the [Virtual Local Time](#page-18-1)

• [Main Time Tuple](#page-16-4) (relevant for all use cases)

• [Rx Time Tuple](#page-17-6) (relevant for use case 1)

form of a Time Tuple to the StbM

the following use cases:

as a Time Tuple

well-defined points in time:

Time Triple Derived from a [Time Tuple](#page-18-2) by adding the corresponding [Fall-](#page-16-6)

uleTables.

<span id="page-18-1"></span>the [BusTSyn](#page-15-3) modules. Virtual Local Time Local time reference of the StbM derived from a HW clock used

**Table 2.2: Definitions**

19 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Term Definition**

<span id="page-18-2"></span>Time Tuple

<span id="page-18-0"></span>Triggered Time Base Customer

<span id="page-18-3"></span>Updated Rx Time Tuple

<span id="page-19-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-19-5"></span>[3] Requirements on Time Synchronization AUTOSAR\_FO\_RS\_TimeSync

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-19-7"></span>[5] Specification of Operating System AUTOSAR\_CP\_SWS\_OS

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_TPS\_SystemTemplate

<span id="page-19-9"></span>[7] System Template

<span id="page-19-12"></span>[10] Guide to BSW Distribution

<span id="page-19-13"></span>[11] IEEE Std 802.1AS-2011

quired specification for StbM.

<span id="page-19-2"></span>**3.2 Related specification**

General], which is also valid for StbM.

<span id="page-19-6"></span>[4] General Specification of Basic Software Modules

<span id="page-19-8"></span>[6] General Requirements on Basic Software Modules

<span id="page-19-10"></span>[8] Specification of Secure Onboard Communication

<span id="page-19-11"></span>[9] Complex Driver design and integration guideline

AUTOSAR\_CP\_EXP\_BSWDistributionGuide

AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-19-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

20 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-19-4"></span>[2] Glossary

<span id="page-19-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-19-3"></span>[1] Specification of Timing Extensions for Classic Platform

AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-20-0"></span>**4 Constraints and assumptions**

<span id="page-20-3"></span>**4.1.2 Synchronized Time Base Identifier**

Legacy applications will then no longer be supported.

Synchronized Time-Base Manager within an AUTOSAR system.

The current module proposal has a number of limitations for the application of the

The Synchronized Time-Base Manager shall perform the functionality of synchronizing OS ScheduleTables with a respective Synchronized Time Base. However, the Stb M considers only the case when the targeted OS ScheduleTable is explicitly synchronized. The implicit synchronization does not affect the StbM, because the synchronization mechanism bypasses the module (for more information about the difference between explicit and implicit synchronization, please refer to [\[5\]](#page-19-7). Thus, when talking in the following about synchronization of OS ScheduleTables, always the explicit one is

The [StbMSynchronizedTimeBaseIdentifier](#page-236-0) range (128 .. 65535) is currently reserved and might still be used by legacy applications (implementing Triggered Customers). The ID range will however be reassigned to new features in the next release.

The Synchronized Time-Base Manager does not deal with mode switches during run-

Postbuild configuration of the StbM is limited to enabling or disabling the functionality of a system wide Global Time Master for a Time Base (refer to [StbMIsSystemWide-](#page-233-0)

The Synchronized Time-Base Manager allows to configure a Fallback [Virtual Lo](#page-18-1)[cal Time](#page-18-1). If the Primary [Virtual Local Time](#page-18-1) fails, the Fallback [Virtual Lo-](#page-18-1)

21 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-20-1"></span>**4.1 Limitations**

<span id="page-20-2"></span>**4.1.1 OS ScheduleTable**

<span id="page-20-4"></span>**4.1.3 Mode switches**

<span id="page-20-5"></span>**4.1.4 Configuration**

[GlobalTimeMaster](#page-233-0) ).

<span id="page-20-6"></span>**4.1.5 Fallback Virtual Local Time**

meant.

time.

[cal Time](#page-18-1) provides only a [hold-over](#page-16-7) capability to the local application. That means, that time information derived from that Fallback [Virtual Local Time](#page-18-1) is not distributed on the network. In the next releases of the StbM the behavior of the Fallback

• Errors, which occurred during Global Time establishment and which are not caused by the module itself (e.g. loss of FlexRay global time is a FlexRay is-

Example: Calling the explicit OS ScheduleTable synchronization may cause an exception, because the delta between the submitted parameter counterValue and the OS internal counter is higher than the tolerance range of affected expiry points. Dealing with this exception is an OS issue, not an issue of the Synchronized Time-Base Man-

The concept is targeted at supporting time-critical and safety-related automotive applications such as airbag systems and braking systems. This doesn't mean that the concept has all that is required by such systems though, but crucial timing-related fea-

22 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[Virtual Local Time](#page-18-1) might be extended to support additional use cases.

sue and is not an issue of the Synchronized Time-Base Manager).

• Errors, which occurred during interaction with customers.

tures that cannot be deferred to implementation are considered.

<span id="page-21-1"></span>**4.2 Applicability to car domains**

<span id="page-21-0"></span>**4.1.6 Out of scope**

ager.

<span id="page-21-2"></span>**4.3 Conflicts**

None.

<span id="page-22-0"></span>**5 Dependencies to other modules**

For details refer to the chapter 5.1.6 "Code file structure" in [\[4,](#page-19-6) SWS BSW General].

For details, refer to the section 5.1.7 "Header file structure" of the [\[4,](#page-19-6) SWS BSW Gen-

In addition to the files defined in section 5.1.7 "Header file structure" of the [\[4,](#page-19-6) SWS BSW General], the StbM needs to include the file Os.h, CanIf.h, EthIf.h and Gpt.h.

dIf a triggered customer is configured (refer to [StbMTriggeredCustomer](#page-262-1)), StbM.c

dIf time stamping via Ethernet shall be supported (refer to EthIfGlobalTimeSupport, which is referenced via [StbMLocalTimeHardware](#page-248-0) or [StbMFallbackTime-](#page-253-0)[Hardware](#page-253-0), if set to EthTSynGlobalTimeDomain), StbM.c shall include EthIf.h to

dIf CAN hardware timestamping is supported (refer to configuration parameter CanIfGlobalTimeSupport in CanIf, which is referenced via [StbMLocalTimeHardware](#page-248-0) or [StbMFallbackTimeHardware](#page-253-0), if set to CanTSynGlobalTimeDomain), StbM.c

dIf time stamping via GPT shall be supported (which is referenced via [StbMLocal-](#page-248-0)[TimeHardware](#page-248-0) or [StbMFallbackTimeHardware](#page-253-0), if set to GptChannelConfiguration), StbM.c shall include Gpt.h to have access to the interface of the GPT mod-

23 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

shall include CanIf.h to have access to the interface of the CanIf module.c

shall include Os.h to have access to the schedule table interface of the OS.c

<span id="page-22-1"></span>**5.1 Code file structure**

<span id="page-22-2"></span>**5.2 Header file structure**

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-28-0)

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-28-0)

have access to the interface of the EthIf module.c

*Upstream requirements:* [SRS\\_BSW\\_00384,](#page-28-0) [RS\\_TS\\_20070](#page-27-0)

*Upstream requirements:* [RS\\_TS\\_00017,](#page-24-0) [RS\\_TS\\_00002](#page-23-1)

<span id="page-22-5"></span>**[SWS\_StbM\_00065]**

<span id="page-22-6"></span>**[SWS\_StbM\_00246]**

<span id="page-22-4"></span>**[SWS\_StbM\_00538]**

<span id="page-22-3"></span>**[SWS\_StbM\_00426]**

ule.c

*Status:* DRAFT

eral].

[\[SWS\\_StbM\\_00178\]](#page-35-0) [\[SWS\\_StbM\\_00180\]](#page-47-1) [\[SWS\\_StbM\\_00342\]](#page-49-1) [\[SWS\\_StbM\\_00413\]](#page-54-1) [\[SWS\\_StbM\\_00426\]](#page-22-3) [\[SWS\\_StbM\\_00433\]](#page-40-0) [\[SWS\\_StbM\\_00512\]](#page-34-1) [\[SWS\\_StbM\\_00574\]](#page-42-1) [\[SWS\\_StbM\\_00575\]](#page-43-0) [\[SWS\\_StbM\\_00579\]](#page-49-2)

[\[SWS\\_StbM\\_00171\]](#page-61-2) [\[SWS\\_StbM\\_00578\]](#page-62-1)

[\[SWS\\_StbM\\_00142\]](#page-193-2) [\[SWS\\_StbM\\_00173\]](#page-47-2) [\[SWS\\_StbM\\_00195\]](#page-128-1) [\[SWS\\_StbM\\_00240\]](#page-178-2) [\[SWS\\_StbM\\_00244\]](#page-172-3) [\[SWS\\_StbM\\_00247\]](#page-181-1) [\[SWS\\_StbM\\_00248\]](#page-172-4) [\[SWS\\_StbM\\_00262\]](#page-55-1) [\[SWS\\_StbM\\_00263\]](#page-141-1) [\[SWS\\_StbM\\_00267\]](#page-140-1) [\[SWS\\_StbM\\_00434\]](#page-48-0) [\[SWS\\_StbM\\_00436\]](#page-48-1) [\[SWS\\_StbM\\_91013\]](#page-199-1) [\[SWS\\_StbM\\_91027\]](#page-129-1)

[\[SWS\\_StbM\\_00173\]](#page-47-2) [\[SWS\\_StbM\\_00195\]](#page-128-1) [\[SWS\\_StbM\\_00434\]](#page-48-0) [\[SWS\\_StbM\\_00436\]](#page-48-1) [\[SWS\\_StbM\\_00437\]](#page-35-1) [\[SWS\\_StbM\\_91006\]](#page-130-1) [\[SWS\\_StbM\\_91027\]](#page-129-1) [\[SWS\\_StbM\\_91029\]](#page-131-1)

[\[SWS\\_StbM\\_00179\]](#page-53-2) [\[SWS\\_StbM\\_00233\]](#page-136-2) [\[SWS\\_StbM\\_00438\]](#page-52-1) [\[SWS\\_StbM\\_00529\]](#page-53-3)

[\[SWS\\_StbM\\_00178\]](#page-35-0) [\[SWS\\_StbM\\_00180\]](#page-47-1) [\[SWS\\_StbM\\_00413\]](#page-54-1) [\[SWS\\_StbM\\_00433\]](#page-40-0) [\[SWS\\_StbM\\_00437\]](#page-35-1) [\[SWS\\_StbM\\_00512\]](#page-34-1) [\[SWS\\_StbM\\_00515\]](#page-34-2) [\[SWS\\_StbM\\_00539\]](#page-35-2) [\[SWS\\_StbM\\_00574\]](#page-42-1) [\[SWS\\_StbM\\_00575\]](#page-43-0) [\[SWS\\_StbM\\_91006\]](#page-130-1) [\[SWS\\_StbM\\_91029\]](#page-131-1)

[\[SWS\\_StbM\\_00179\]](#page-53-2) [\[SWS\\_StbM\\_00181\]](#page-56-2) [\[SWS\\_StbM\\_00182\]](#page-57-0) [\[SWS\\_StbM\\_00183\]](#page-58-0) [\[SWS\\_StbM\\_00184\]](#page-59-1) [\[SWS\\_StbM\\_00185\]](#page-59-2) [\[SWS\\_StbM\\_00187\]](#page-59-3) [\[SWS\\_StbM\\_00239\]](#page-194-1) [\[SWS\\_StbM\\_00305\]](#page-57-1) [\[SWS\\_StbM\\_00399\]](#page-54-2) [\[SWS\\_StbM\\_00425\]](#page-58-1) [\[SWS\\_StbM\\_00438\]](#page-52-1) [\[SWS\\_StbM\\_00529\]](#page-53-3) [\[SWS\\_StbM\\_00540\]](#page-59-4) [\[SWS\\_StbM\\_00568\]](#page-80-1) [\[SWS\\_StbM\\_00569\]](#page-71-0) [\[SWS\\_StbM\\_00570\]](#page-71-1) [\[SWS\\_StbM\\_00571\]](#page-55-2) [\[SWS\\_StbM\\_00572\]](#page-55-3) [\[SWS\\_StbM\\_00573\]](#page-52-2)

[\[SWS\\_StbM\\_00213\]](#page-132-1) [\[SWS\\_StbM\\_00240\]](#page-178-2) [\[SWS\\_StbM\\_00244\]](#page-172-3) [\[SWS\\_StbM\\_00300\]](#page-200-3) [\[SWS\\_StbM\\_00342\]](#page-49-1) [\[SWS\\_StbM\\_00385\]](#page-133-1)

[\[SWS\\_StbM\\_00170\]](#page-61-1)

[\[SWS\\_StbM\\_91028\]](#page-200-2)

[\[SWS\\_StbM\\_00573\]](#page-52-2)

[\[SWS\\_StbM\\_91003\]](#page-197-1)

[\[SWS\\_StbM\\_00579\]](#page-49-2)

The following tables reference the requirements specified in [\[3,](#page-19-5) RS TimeSync] and [\[6,](#page-19-8) SRS BSWGeneral] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

<span id="page-23-0"></span>**6 Requirements Tracing**

<span id="page-23-1"></span>**[RS\_TS\_00002]** The Implementation of Time

acting role.

startup value.

<span id="page-23-8"></span>**[RS\_TS\_00003]** The TS shall initialize the Local Time

value

<span id="page-23-9"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-23-4"></span>**[RS\_TS\_00005]** The Implementation of Time

<span id="page-23-3"></span>**[RS\_TS\_00006]** The Implementation of Time

<span id="page-23-6"></span>**[RS\_TS\_00007]** The Implementation of Time

<span id="page-23-2"></span>**[RS\_TS\_00008]** The Implementation of Time

<span id="page-23-7"></span>**[RS\_TS\_00009]** The Implementation of Time

<span id="page-23-5"></span>**[RS\_TS\_00010]** The Implementation of Time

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

24 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Synchronization shall allow customers to have access to the Synchronized Time Base

not fulfilled by this document.

[\[SWS\\_StbM\\_00240\]](#page-178-2) [\[SWS\\_StbM\\_00344\]](#page-61-3) [\[SWS\\_StbM\\_00346\]](#page-146-1) [\[SWS\\_StbM\\_00347\]](#page-147-1) [\[SWS\\_StbM\\_00350\]](#page-63-1) [\[SWS\\_StbM\\_00351\]](#page-63-2)

[\[SWS\\_StbM\\_00173\]](#page-47-2) [\[SWS\\_StbM\\_00195\]](#page-128-1) [\[SWS\\_StbM\\_00243\]](#page-202-1) [\[SWS\\_StbM\\_00247\]](#page-181-1) [\[SWS\\_StbM\\_00248\]](#page-172-4) [\[SWS\\_StbM\\_00434\]](#page-48-0) [\[SWS\\_StbM\\_00436\]](#page-48-1) [\[SWS\\_StbM\\_91027\]](#page-129-1)

[\[SWS\\_StbM\\_00218\]](#page-135-1) [\[SWS\\_StbM\\_00240\]](#page-178-2) [\[SWS\\_StbM\\_00243\]](#page-202-1) [\[SWS\\_StbM\\_00244\]](#page-172-3) [\[SWS\\_StbM\\_00381\]](#page-60-2) [\[SWS\\_StbM\\_00398\]](#page-54-3)

[\[SWS\\_StbM\\_00277\]](#page-89-1) [\[SWS\\_StbM\\_00279\]](#page-89-2) [\[SWS\\_StbM\\_00280\]](#page-92-0) [\[SWS\\_StbM\\_00284\]](#page-90-0) [\[SWS\\_StbM\\_00285\]](#page-166-2) [\[SWS\\_StbM\\_00286\]](#page-177-3) [\[SWS\\_StbM\\_00287\]](#page-195-1) [\[SWS\\_StbM\\_00288\]](#page-203-2) [\[SWS\\_StbM\\_00290\]](#page-173-2) [\[SWS\\_StbM\\_00299\]](#page-167-1) [\[SWS\\_StbM\\_00345\]](#page-61-4) [\[SWS\\_StbM\\_00526\]](#page-89-3)

[\[SWS\\_StbM\\_00247\]](#page-181-1) [\[SWS\\_StbM\\_00270\]](#page-86-0) [\[SWS\\_StbM\\_00271\]](#page-87-0) [\[SWS\\_StbM\\_00272\]](#page-144-1) [\[SWS\\_StbM\\_00273\]](#page-167-2) [\[SWS\\_StbM\\_00274\]](#page-168-1) [\[SWS\\_StbM\\_00275\]](#page-184-2) [\[SWS\\_StbM\\_00276\]](#page-174-3) [\[SWS\\_StbM\\_00288\]](#page-203-2) [\[SWS\\_StbM\\_00301\]](#page-201-2) [\[SWS\\_StbM\\_00335\]](#page-87-1) [\[SWS\\_StbM\\_00336\]](#page-87-2) [\[SWS\\_StbM\\_00337\]](#page-88-0) [\[SWS\\_StbM\\_00409\]](#page-184-3) [\[SWS\\_StbM\\_00421\]](#page-86-1) [\[SWS\\_StbM\\_00426\]](#page-22-3) [\[SWS\\_StbM\\_00432\]](#page-88-1) [\[SWS\\_StbM\\_91004\]](#page-173-3)

[\[SWS\\_StbM\\_00352\]](#page-34-3) [\[SWS\\_StbM\\_00353\]](#page-75-0) [\[SWS\\_StbM\\_00355\]](#page-39-2) [\[SWS\\_StbM\\_00356\]](#page-74-1) [\[SWS\\_StbM\\_00359\]](#page-72-1) [\[SWS\\_StbM\\_00361\]](#page-70-0) [\[SWS\\_StbM\\_00362\]](#page-70-1) [\[SWS\\_StbM\\_00364\]](#page-70-2) [\[SWS\\_StbM\\_00366\]](#page-69-0) [\[SWS\\_StbM\\_00367\]](#page-69-1) [\[SWS\\_StbM\\_00368\]](#page-69-2) [\[SWS\\_StbM\\_00370\]](#page-68-0) [\[SWS\\_StbM\\_00371\]](#page-68-1) [\[SWS\\_StbM\\_00372\]](#page-68-2) [\[SWS\\_StbM\\_00373\]](#page-67-0) [\[SWS\\_StbM\\_00374\]](#page-67-1) [\[SWS\\_StbM\\_00375\]](#page-67-2) [\[SWS\\_StbM\\_00376\]](#page-67-3) [\[SWS\\_StbM\\_00377\]](#page-66-1) [\[SWS\\_StbM\\_00378\]](#page-138-1) [\[SWS\\_StbM\\_00390\]](#page-139-1) [\[SWS\\_StbM\\_00395\]](#page-78-0) [\[SWS\\_StbM\\_00396\]](#page-78-1) [\[SWS\\_StbM\\_00397\]](#page-71-2) [\[SWS\\_StbM\\_00400\]](#page-73-1) [\[SWS\\_StbM\\_00412\]](#page-71-3) [\[SWS\\_StbM\\_00422\]](#page-80-2) [\[SWS\\_StbM\\_00424\]](#page-77-1) [\[SWS\\_StbM\\_00431\]](#page-78-2) [\[SWS\\_StbM\\_00440\]](#page-74-2) [\[SWS\\_StbM\\_00527\]](#page-71-4) [\[SWS\\_StbM\\_00576\]](#page-66-2) [\[SWS\\_StbM\\_00577\]](#page-66-3) [\[SWS\\_StbM\\_00580\]](#page-79-0) [\[SWS\\_StbM\\_00581\]](#page-78-3) [\[SWS\\_StbM\\_00583\]](#page-78-4) [\[SWS\\_StbM\\_00586\]](#page-76-0) [\[SWS\\_StbM\\_00587\]](#page-76-1)

[\[SWS\\_StbM\\_00414\]](#page-63-3)

[\[SWS\\_StbM\\_00427\]](#page-62-2)

[\[SWS\\_StbM\\_00588\]](#page-73-2)

[\[SWS\\_StbM\\_00356\]](#page-74-1)

[\[SWS\\_StbM\\_00262\]](#page-55-1)

[\[SWS\\_StbM\\_00172\]](#page-50-1) [\[SWS\\_StbM\\_00555\]](#page-62-3)

4

**Requirement Description Satisfied by**

Synchronization shall allow customers on master side to trigger time transmission by the TSP module

Synchronization shall allow customers to read User Data propagated via the TSP modules.

Synchronization shall allow customers to set User Data propagated via the TSP modules.

Synchronization shall notify customers about status events

Synchronization shall notify customers about elapsed pre-defined

Synchronization shall support rate

Synchronization shall support damping offset correction

Synchronization shall provide interfaces to query the synchronization status

configured as Time Master

Synchronization shall support storage of the Time Base value at shutdown if

5

25 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-24-7"></span>**[RS\_TS\_00011]** The Implementation of Time

<span id="page-24-2"></span>**[RS\_TS\_00014]** The Implementation of Time

<span id="page-24-4"></span>**[RS\_TS\_00015]** The Implementation of Time

<span id="page-24-6"></span>**[RS\_TS\_00016]** The Implementation of Time

<span id="page-24-0"></span>**[RS\_TS\_00017]** The Implementation of Time

<span id="page-24-1"></span>**[RS\_TS\_00018]** The Implementation of Time

<span id="page-24-8"></span>**[RS\_TS\_00019]** The Implementation of Time

<span id="page-24-5"></span>**[RS\_TS\_00021]** The Implementation of Time

<span id="page-24-3"></span>**[RS\_TS\_00024]** The Implementation of Time

time span.

correction

[\[SWS\\_StbM\\_00031\]](#page-93-1) [\[SWS\\_StbM\\_00183\]](#page-58-0) [\[SWS\\_StbM\\_00187\]](#page-59-3) [\[SWS\\_StbM\\_00199\]](#page-122-3)

[\[SWS\\_StbM\\_00195\]](#page-128-1) [\[SWS\\_StbM\\_00213\]](#page-132-1) [\[SWS\\_StbM\\_00244\]](#page-172-3) [\[SWS\\_StbM\\_00408\]](#page-33-4) [\[SWS\\_StbM\\_00490\]](#page-152-2) [\[SWS\\_StbM\\_00491\]](#page-152-3) [\[SWS\\_StbM\\_00492\]](#page-153-1) [\[SWS\\_StbM\\_91001\]](#page-205-2) [\[SWS\\_StbM\\_91002\]](#page-148-1) [\[SWS\\_StbM\\_91027\]](#page-129-1)

[\[SWS\\_StbM\\_00195\]](#page-128-1) [\[SWS\\_StbM\\_00233\]](#page-136-2) [\[SWS\\_StbM\\_00248\]](#page-172-4) [\[SWS\\_StbM\\_00484\]](#page-149-1) [\[SWS\\_StbM\\_00485\]](#page-150-2) [\[SWS\\_StbM\\_00486\]](#page-150-3)

[\[SWS\\_StbM\\_00195\]](#page-128-1) [\[SWS\\_StbM\\_00233\]](#page-136-2) [\[SWS\\_StbM\\_00248\]](#page-172-4) [\[SWS\\_StbM\\_00484\]](#page-149-1) [\[SWS\\_StbM\\_00485\]](#page-150-2) [\[SWS\\_StbM\\_00486\]](#page-150-3) [\[SWS\\_StbM\\_00490\]](#page-152-2) [\[SWS\\_StbM\\_00491\]](#page-152-3) [\[SWS\\_StbM\\_00492\]](#page-153-1) [\[SWS\\_StbM\\_91027\]](#page-129-1)

[\[SWS\\_StbM\\_00020\]](#page-93-2) [\[SWS\\_StbM\\_00022\]](#page-93-3) [\[SWS\\_StbM\\_00077\]](#page-94-0) [\[SWS\\_StbM\\_00084\]](#page-93-4) [\[SWS\\_StbM\\_00092\]](#page-94-1) [\[SWS\\_StbM\\_00093\]](#page-93-5) [\[SWS\\_StbM\\_00107\]](#page-164-3) [\[SWS\\_StbM\\_00142\]](#page-193-2) [\[SWS\\_StbM\\_00302\]](#page-94-2) [\[SWS\\_StbM\\_00303\]](#page-94-3)

[\[SWS\\_StbM\\_00233\]](#page-136-2) [\[SWS\\_StbM\\_00247\]](#page-181-1) [\[SWS\\_StbM\\_00306\]](#page-62-4) [\[SWS\\_StbM\\_00307\]](#page-95-3) [\[SWS\\_StbM\\_00308\]](#page-96-1) [\[SWS\\_StbM\\_00309\]](#page-97-0) [\[SWS\\_StbM\\_00310\]](#page-97-1) [\[SWS\\_StbM\\_00312\]](#page-98-1) [\[SWS\\_StbM\\_00313\]](#page-98-2) [\[SWS\\_StbM\\_00314\]](#page-99-0) [\[SWS\\_StbM\\_00315\]](#page-99-1) [\[SWS\\_StbM\\_00317\]](#page-99-2) [\[SWS\\_StbM\\_00319\]](#page-145-1) [\[SWS\\_StbM\\_00320\]](#page-145-2) [\[SWS\\_StbM\\_00322\]](#page-166-3) [\[SWS\\_StbM\\_00323\]](#page-166-4) [\[SWS\\_StbM\\_00331\]](#page-203-3) [\[SWS\\_StbM\\_00332\]](#page-204-1) [\[SWS\\_StbM\\_00339\]](#page-185-1) [\[SWS\\_StbM\\_00382\]](#page-98-3) [\[SWS\\_StbM\\_00384\]](#page-125-2) [\[SWS\\_StbM\\_00387\]](#page-174-4) [\[SWS\\_StbM\\_00428\]](#page-96-2) [\[SWS\\_StbM\\_00458\]](#page-175-1) [\[SWS\\_StbM\\_00459\]](#page-176-2) [\[SWS\\_StbM\\_00460\]](#page-176-3) [\[SWS\\_StbM\\_00461\]](#page-186-1) [\[SWS\\_StbM\\_00462\]](#page-187-1) [\[SWS\\_StbM\\_00463\]](#page-188-1) [\[SWS\\_StbM\\_00465\]](#page-101-2) [\[SWS\\_StbM\\_00466\]](#page-101-3) [\[SWS\\_StbM\\_00467\]](#page-102-0) [\[SWS\\_StbM\\_00468\]](#page-103-0) [\[SWS\\_StbM\\_00469\]](#page-103-1) [\[SWS\\_StbM\\_00470\]](#page-106-1) [\[SWS\\_StbM\\_00471\]](#page-107-2) [\[SWS\\_StbM\\_00472\]](#page-107-3) [\[SWS\\_StbM\\_00473\]](#page-107-4) [\[SWS\\_StbM\\_00474\]](#page-107-5) [\[SWS\\_StbM\\_00475\]](#page-108-0) [\[SWS\\_StbM\\_00476\]](#page-108-1) [\[SWS\\_StbM\\_00477\]](#page-110-1) [\[SWS\\_StbM\\_00478\]](#page-109-1) [\[SWS\\_StbM\\_00479\]](#page-109-2) [\[SWS\\_StbM\\_00480\]](#page-109-3) [\[SWS\\_StbM\\_00481\]](#page-110-2) [\[SWS\\_StbM\\_00482\]](#page-198-2) [\[SWS\\_StbM\\_00483\]](#page-193-3) [\[SWS\\_StbM\\_00484\]](#page-149-1) [\[SWS\\_StbM\\_00485\]](#page-150-2) [\[SWS\\_StbM\\_00486\]](#page-150-3) [\[SWS\\_StbM\\_00487\]](#page-151-0) [\[SWS\\_StbM\\_00490\]](#page-152-2) [\[SWS\\_StbM\\_00491\]](#page-152-3) [\[SWS\\_StbM\\_00492\]](#page-153-1) [\[SWS\\_StbM\\_00493\]](#page-153-2) [\[SWS\\_StbM\\_00496\]](#page-154-1) [\[SWS\\_StbM\\_00497\]](#page-155-1) [\[SWS\\_StbM\\_00500\]](#page-155-2) [\[SWS\\_StbM\\_00501\]](#page-156-1) [\[SWS\\_StbM\\_00503\]](#page-156-2) [\[SWS\\_StbM\\_00504\]](#page-205-3) [\[SWS\\_StbM\\_00505\]](#page-206-1) [\[SWS\\_StbM\\_00506\]](#page-208-1) [\[SWS\\_StbM\\_00507\]](#page-209-1) [\[SWS\\_StbM\\_00508\]](#page-211-1) [\[SWS\\_StbM\\_00509\]](#page-212-1) [\[SWS\\_StbM\\_00510\]](#page-210-1) [\[SWS\\_StbM\\_00511\]](#page-207-1) [\[SWS\\_StbM\\_00522\]](#page-104-1)

5

5

26 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[\[SWS\\_StbM\\_00540\]](#page-59-4)

[\[SWS\\_StbM\\_91027\]](#page-129-1)

[\[SWS\\_StbM\\_00437\]](#page-35-1)

4

**Requirement Description Satisfied by**

detection mechanisms

as a Time Slave

as a Time Gateway

Synchronization shall trigger registered customers

Synchronization shall use a time format with a resolution of 1 ns

Synchronization shall provide measurement data to the application

Synchronization shall provide fault

Synchronization implementation shall allow the implementation to behave as a (vehicle wide) Time Master

Synchronization implementation shall allow the implementation to behave

Synchronization implementation shall allow the implementation to behave

<span id="page-25-2"></span>**[RS\_TS\_00025]** The Implementation of Time

<span id="page-25-0"></span>**[RS\_TS\_00029]** The configuration of the Time

<span id="page-25-5"></span>**[RS\_TS\_00030]** The configuration of the Time

<span id="page-25-6"></span>**[RS\_TS\_00031]** The configuration of the Time

<span id="page-25-4"></span>**[RS\_TS\_00032]** The Implementation of Time

<span id="page-25-1"></span>**[RS\_TS\_00033]** The Implementation of Time

<span id="page-25-3"></span>**[RS\_TS\_00034]** The Implementation of Time

4

[\[SWS\\_StbM\\_00523\]](#page-105-0) [\[SWS\\_StbM\\_00524\]](#page-109-4) [\[SWS\\_StbM\\_00525\]](#page-110-3) [\[SWS\\_StbM\\_00557\]](#page-102-1) [\[SWS\\_StbM\\_00558\]](#page-105-1) [\[SWS\\_StbM\\_00559\]](#page-105-2) [\[SWS\\_StbM\\_00560\]](#page-103-2) [\[SWS\\_StbM\\_00562\]](#page-96-3)

[\[SWS\\_StbM\\_00142\]](#page-193-2) [\[SWS\\_StbM\\_00240\]](#page-178-2) [\[SWS\\_StbM\\_00244\]](#page-172-3) [\[SWS\\_StbM\\_00247\]](#page-181-1) [\[SWS\\_StbM\\_00248\]](#page-172-4) [\[SWS\\_StbM\\_00275\]](#page-184-2) [\[SWS\\_StbM\\_00276\]](#page-174-3) [\[SWS\\_StbM\\_00286\]](#page-177-3) [\[SWS\\_StbM\\_00287\]](#page-195-1) [\[SWS\\_StbM\\_00288\]](#page-203-2)

[\[SWS\\_StbM\\_00020\]](#page-93-2) [\[SWS\\_StbM\\_00022\]](#page-93-3) [\[SWS\\_StbM\\_00093\]](#page-93-5) [\[SWS\\_StbM\\_00277\]](#page-89-1) [\[SWS\\_StbM\\_00278\]](#page-91-0) [\[SWS\\_StbM\\_00279\]](#page-89-2) [\[SWS\\_StbM\\_00282\]](#page-91-1) [\[SWS\\_StbM\\_00285\]](#page-166-2) [\[SWS\\_StbM\\_00303\]](#page-94-3) [\[SWS\\_StbM\\_00526\]](#page-89-3)

[\[SWS\\_StbM\\_00240\]](#page-178-2) [\[SWS\\_StbM\\_00530\]](#page-81-0) [\[SWS\\_StbM\\_00531\]](#page-81-1) [\[SWS\\_StbM\\_00532\]](#page-82-0) [\[SWS\\_StbM\\_00533\]](#page-82-1) [\[SWS\\_StbM\\_00534\]](#page-83-0) [\[SWS\\_StbM\\_00535\]](#page-84-0) [\[SWS\\_StbM\\_00536\]](#page-84-1) [\[SWS\\_StbM\\_00584\]](#page-84-2) [\[SWS\\_StbM\\_00585\]](#page-83-1) [\[SWS\\_StbM\\_00629\]](#page-85-2) [\[SWS\\_StbM\\_91011\]](#page-201-3) [\[SWS\\_StbM\\_91012\]](#page-142-1) [\[SWS\\_StbM\\_91030\]](#page-143-1)

[\[SWS\\_StbM\\_00541\]](#page-119-1) [\[SWS\\_StbM\\_00542\]](#page-120-0) [\[SWS\\_StbM\\_00543\]](#page-120-1) [\[SWS\\_StbM\\_00551\]](#page-168-2) [\[SWS\\_StbM\\_00552\]](#page-169-1) [\[SWS\\_StbM\\_00553\]](#page-170-1) [\[SWS\\_StbM\\_00554\]](#page-171-2) [\[SWS\\_StbM\\_00564\]](#page-120-2) [\[SWS\\_StbM\\_00565\]](#page-121-1) [\[SWS\\_StbM\\_00566\]](#page-121-2) [\[SWS\\_StbM\\_00567\]](#page-121-3) [\[SWS\\_StbM\\_91014\]](#page-159-1) [\[SWS\\_StbM\\_91015\]](#page-161-1) [\[SWS\\_StbM\\_91016\]](#page-162-1) [\[SWS\\_StbM\\_91017\]](#page-124-4) [\[SWS\\_StbM\\_91018\]](#page-158-1) [\[SWS\\_StbM\\_91019\]](#page-177-4) [\[SWS\\_StbM\\_91021\]](#page-215-1) [\[SWS\\_StbM\\_91022\]](#page-168-3) [\[SWS\\_StbM\\_91023\]](#page-169-2) [\[SWS\\_StbM\\_91024\]](#page-170-2) [\[SWS\\_StbM\\_91025\]](#page-171-3)

[\[SWS\\_StbM\\_00596\]](#page-112-0) [\[SWS\\_StbM\\_00597\]](#page-112-1) [\[SWS\\_StbM\\_00606\]](#page-45-0) [\[SWS\\_StbM\\_00616\]](#page-116-1)

[\[SWS\\_StbM\\_00591\]](#page-37-1) [\[SWS\\_StbM\\_00592\]](#page-37-2) [\[SWS\\_StbM\\_00593\]](#page-36-2) [\[SWS\\_StbM\\_00594\]](#page-37-3) [\[SWS\\_StbM\\_00595\]](#page-38-1) [\[SWS\\_StbM\\_00599\]](#page-111-1) [\[SWS\\_StbM\\_00600\]](#page-41-1) [\[SWS\\_StbM\\_00601\]](#page-41-2) [\[SWS\\_StbM\\_00602\]](#page-41-3) [\[SWS\\_StbM\\_00616\]](#page-116-1)

[\[SWS\\_StbM\\_00589\]](#page-36-1) [\[SWS\\_StbM\\_00590\]](#page-37-0) [\[SWS\\_StbM\\_00591\]](#page-37-1) [\[SWS\\_StbM\\_00592\]](#page-37-2) [\[SWS\\_StbM\\_00593\]](#page-36-2) [\[SWS\\_StbM\\_00594\]](#page-37-3) [\[SWS\\_StbM\\_00595\]](#page-38-1) [\[SWS\\_StbM\\_00601\]](#page-41-2) [\[SWS\\_StbM\\_00602\]](#page-41-3) [\[SWS\\_StbM\\_00607\]](#page-45-1)

[\[SWS\\_StbM\\_00624\]](#page-106-2)

[\[SWS\\_StbM\\_00290\]](#page-173-2)

[\[SWS\\_StbM\\_00241\]](#page-198-3)

[\[SWS\\_StbM\\_91026\]](#page-189-1)

[\[SWS\\_StbM\\_00622\]](#page-118-0)

[\[SWS\\_StbM\\_00622\]](#page-118-0)

4

**Requirement Description Satisfied by**

Synchronization shall provide a system service interface to

Synchronization shall provide a bus independent customer interface

Synchronization implementation shall allow the interaction with different

Synchronization shall copy Time Base information upon user request

Synchronization shall provide Freshness Value (FV) to TSP modules required to secure the time

<span id="page-26-6"></span>**[RS\_TS\_00035]** The Implementation of Time

<span id="page-26-7"></span>**[RS\_TS\_00036]** The Implementation of Time

<span id="page-26-4"></span>**[RS\_TS\_00037]** The configuration of the Time

<span id="page-26-3"></span>**[RS\_TS\_00038]** The Implementation of Time

<span id="page-26-5"></span>**[RS\_TS\_00039]** The implementation of Time

information

<span id="page-26-2"></span>**[RS\_TS\_00040]** Monitoring of the Synchronization

<span id="page-26-1"></span>**[RS\_TS\_00042]** Continuous Time Progression

Process Monitoring

Assurance in Error Cases

<span id="page-26-0"></span>**[RS\_TS\_00041]** Global Time Progress Monitoring [\[SWS\\_StbM\\_00589\]](#page-36-1) [\[SWS\\_StbM\\_00590\]](#page-37-0)

5

27 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

applications

types of customers

[\[SWS\\_StbM\\_00603\]](#page-113-1) [\[SWS\\_StbM\\_00604\]](#page-113-2) [\[SWS\\_StbM\\_00608\]](#page-48-2) [\[SWS\\_StbM\\_00609\]](#page-46-0) [\[SWS\\_StbM\\_00610\]](#page-47-3) [\[SWS\\_StbM\\_00611\]](#page-45-2) [\[SWS\\_StbM\\_00612\]](#page-114-1) [\[SWS\\_StbM\\_00613\]](#page-115-0) [\[SWS\\_StbM\\_00614\]](#page-115-1) [\[SWS\\_StbM\\_00615\]](#page-116-2) [\[SWS\\_StbM\\_00616\]](#page-116-1) [\[SWS\\_StbM\\_00617\]](#page-117-0) [\[SWS\\_StbM\\_00618\]](#page-117-1) [\[SWS\\_StbM\\_00619\]](#page-117-2) [\[SWS\\_StbM\\_00620\]](#page-118-1) [\[SWS\\_StbM\\_00621\]](#page-118-2) [\[SWS\\_StbM\\_00622\]](#page-118-0) [\[SWS\\_StbM\\_00623\]](#page-119-2)

[\[SWS\\_StbM\\_00240\]](#page-178-2) [\[SWS\\_StbM\\_00247\]](#page-181-1) [\[SWS\\_StbM\\_00516\]](#page-50-2) [\[SWS\\_StbM\\_00517\]](#page-54-4) [\[SWS\\_StbM\\_91007\]](#page-156-3) [\[SWS\\_StbM\\_91008\]](#page-157-1) [\[SWS\\_StbM\\_91009\]](#page-213-1) [\[SWS\\_StbM\\_91010\]](#page-214-1)

[\[SWS\\_StbM\\_00538\]](#page-22-4) [\[SWS\\_StbM\\_00539\]](#page-35-2)

[\[SWS\\_StbM\\_00057\]](#page-163-3) [\[SWS\\_StbM\\_00407\]](#page-163-4)

[\[SWS\\_StbM\\_00051\]](#page-124-5) [\[SWS\\_StbM\\_00058\]](#page-164-4)

[\[SWS\\_StbM\\_00041\]](#page-123-5) [\[SWS\\_StbM\\_00196\]](#page-128-2) [\[SWS\\_StbM\\_00197\]](#page-128-3) [\[SWS\\_StbM\\_00214\]](#page-132-2) [\[SWS\\_StbM\\_00215\]](#page-133-2) [\[SWS\\_StbM\\_00219\]](#page-135-2) [\[SWS\\_StbM\\_00220\]](#page-136-3) [\[SWS\\_StbM\\_00234\]](#page-137-0) [\[SWS\\_StbM\\_00235\]](#page-137-1) [\[SWS\\_StbM\\_00264\]](#page-141-2) [\[SWS\\_StbM\\_00268\]](#page-140-2) [\[SWS\\_StbM\\_00269\]](#page-140-3) [\[SWS\\_StbM\\_00296\]](#page-144-2) [\[SWS\\_StbM\\_00298\]](#page-145-3) [\[SWS\\_StbM\\_00340\]](#page-134-0) [\[SWS\\_StbM\\_00341\]](#page-134-1) [\[SWS\\_StbM\\_00348\]](#page-147-2) [\[SWS\\_StbM\\_00349\]](#page-147-3) [\[SWS\\_StbM\\_00379\]](#page-138-2) [\[SWS\\_StbM\\_00380\]](#page-138-3) [\[SWS\\_StbM\\_00386\]](#page-141-3) [\[SWS\\_StbM\\_00391\]](#page-139-2) [\[SWS\\_StbM\\_00392\]](#page-139-3) [\[SWS\\_StbM\\_00394\]](#page-146-2) [\[SWS\\_StbM\\_00405\]](#page-146-3) [\[SWS\\_StbM\\_00406\]](#page-144-3) [\[SWS\\_StbM\\_00415\]](#page-148-2) [\[SWS\\_StbM\\_00416\]](#page-149-2) [\[SWS\\_StbM\\_00444\]](#page-130-2) [\[SWS\\_StbM\\_00445\]](#page-130-3) [\[SWS\\_StbM\\_00448\]](#page-133-3) [\[SWS\\_StbM\\_00449\]](#page-133-4) [\[SWS\\_StbM\\_00451\]](#page-134-2) [\[SWS\\_StbM\\_00452\]](#page-134-3) [\[SWS\\_StbM\\_00455\]](#page-137-2) [\[SWS\\_StbM\\_00456\]](#page-137-3) [\[SWS\\_StbM\\_00457\]](#page-136-4) [\[SWS\\_StbM\\_00488\]](#page-151-1) [\[SWS\\_StbM\\_00489\]](#page-151-2) [\[SWS\\_StbM\\_00494\]](#page-154-2) [\[SWS\\_StbM\\_00495\]](#page-154-3) [\[SWS\\_StbM\\_00498\]](#page-155-3) [\[SWS\\_StbM\\_00499\]](#page-155-4) [\[SWS\\_StbM\\_00502\]](#page-156-4) [\[SWS\\_StbM\\_00503\]](#page-156-2) [\[SWS\\_StbM\\_00518\]](#page-157-2) [\[SWS\\_StbM\\_00519\]](#page-157-3) [\[SWS\\_StbM\\_00520\]](#page-158-2) [\[SWS\\_StbM\\_00521\]](#page-158-3) [\[SWS\\_StbM\\_00537\]](#page-142-2) [\[SWS\\_StbM\\_00544\]](#page-159-2) [\[SWS\\_StbM\\_00545\]](#page-159-3) [\[SWS\\_StbM\\_00546\]](#page-160-0) [\[SWS\\_StbM\\_00547\]](#page-160-1) [\[SWS\\_StbM\\_00548\]](#page-161-2) [\[SWS\\_StbM\\_00549\]](#page-162-2) [\[SWS\\_StbM\\_00550\]](#page-163-5) [\[SWS\\_StbM\\_00556\]](#page-145-4) [\[SWS\\_StbM\\_00598\]](#page-129-2) [\[SWS\\_StbM\\_00605\]](#page-130-4) [\[SWS\\_StbM\\_00625\]](#page-131-2) [\[SWS\\_StbM\\_00626\]](#page-131-3) [\[SWS\\_StbM\\_00627\]](#page-143-2) [\[SWS\\_StbM\\_00628\]](#page-143-3)

[\[SWS\\_StbM\\_00052\]](#page-127-1)

[\[SWS\\_StbM\\_00059\]](#page-165-1)

[\[SWS\\_StbM\\_00630\]](#page-135-3)

5

28 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

4

**Requirement Description Satisfied by**

SWCs/Adaptive Applications

shall provide read / write access to bus protocol specific parameters

support hardware and software

able to initialize variables and hardware in a separate initialization

Modules shall only import the necessary information

<span id="page-27-7"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_StbM\\_00142\]](#page-193-2)

Modules shall check passed API

parameters for validity

inside the Basic Software Modules shall be compatible with the strategy

<span id="page-27-1"></span>**[RS\_TS\_00043]** Providing Relevant Information to

<span id="page-27-2"></span>**[RS\_TS\_20069]** The TimeSync over Ethernet module

<span id="page-27-0"></span>**[RS\_TS\_20070]** The Timesync over CAN module shall

<span id="page-27-5"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-27-6"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-27-4"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-27-3"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

timestamping

used in the system

[\[SWS\\_StbM\\_00107\]](#page-164-3) [\[SWS\\_StbM\\_00273\]](#page-167-2)

[\[SWS\\_StbM\\_00058\]](#page-164-4) [\[SWS\\_StbM\\_00059\]](#page-165-1)

[\[SWS\\_StbM\\_00273\]](#page-167-2) [\[SWS\\_StbM\\_00285\]](#page-166-2)

[\[SWS\\_StbM\\_00065\]](#page-22-5) [\[SWS\\_StbM\\_00246\]](#page-22-6)

[\[SWS\\_StbM\\_00041\]](#page-123-5) [\[SWS\\_StbM\\_00094\]](#page-126-2) [\[SWS\\_StbM\\_00196\]](#page-128-2) [\[SWS\\_StbM\\_00197\]](#page-128-3) [\[SWS\\_StbM\\_00214\]](#page-132-2) [\[SWS\\_StbM\\_00215\]](#page-133-2) [\[SWS\\_StbM\\_00219\]](#page-135-2) [\[SWS\\_StbM\\_00220\]](#page-136-3) [\[SWS\\_StbM\\_00234\]](#page-137-0) [\[SWS\\_StbM\\_00235\]](#page-137-1) [\[SWS\\_StbM\\_00264\]](#page-141-2) [\[SWS\\_StbM\\_00268\]](#page-140-2) [\[SWS\\_StbM\\_00269\]](#page-140-3) [\[SWS\\_StbM\\_00296\]](#page-144-2) [\[SWS\\_StbM\\_00298\]](#page-145-3) [\[SWS\\_StbM\\_00340\]](#page-134-0) [\[SWS\\_StbM\\_00341\]](#page-134-1) [\[SWS\\_StbM\\_00348\]](#page-147-2) [\[SWS\\_StbM\\_00349\]](#page-147-3) [\[SWS\\_StbM\\_00379\]](#page-138-2) [\[SWS\\_StbM\\_00380\]](#page-138-3) [\[SWS\\_StbM\\_00386\]](#page-141-3) [\[SWS\\_StbM\\_00391\]](#page-139-2) [\[SWS\\_StbM\\_00392\]](#page-139-3) [\[SWS\\_StbM\\_00394\]](#page-146-2) [\[SWS\\_StbM\\_00405\]](#page-146-3) [\[SWS\\_StbM\\_00406\]](#page-144-3) [\[SWS\\_StbM\\_00415\]](#page-148-2) [\[SWS\\_StbM\\_00416\]](#page-149-2) [\[SWS\\_StbM\\_00444\]](#page-130-2) [\[SWS\\_StbM\\_00445\]](#page-130-3) [\[SWS\\_StbM\\_00448\]](#page-133-3) [\[SWS\\_StbM\\_00449\]](#page-133-4) [\[SWS\\_StbM\\_00451\]](#page-134-2) [\[SWS\\_StbM\\_00452\]](#page-134-3) [\[SWS\\_StbM\\_00455\]](#page-137-2) [\[SWS\\_StbM\\_00456\]](#page-137-3) [\[SWS\\_StbM\\_00457\]](#page-136-4) [\[SWS\\_StbM\\_00488\]](#page-151-1) [\[SWS\\_StbM\\_00489\]](#page-151-2) [\[SWS\\_StbM\\_00494\]](#page-154-2) [\[SWS\\_StbM\\_00495\]](#page-154-3) [\[SWS\\_StbM\\_00498\]](#page-155-3) [\[SWS\\_StbM\\_00499\]](#page-155-4) [\[SWS\\_StbM\\_00502\]](#page-156-4) [\[SWS\\_StbM\\_00503\]](#page-156-2) [\[SWS\\_StbM\\_00518\]](#page-157-2) [\[SWS\\_StbM\\_00519\]](#page-157-3) [\[SWS\\_StbM\\_00520\]](#page-158-2) [\[SWS\\_StbM\\_00521\]](#page-158-3) [\[SWS\\_StbM\\_00537\]](#page-142-2) [\[SWS\\_StbM\\_00544\]](#page-159-2) [\[SWS\\_StbM\\_00545\]](#page-159-3) [\[SWS\\_StbM\\_00546\]](#page-160-0) [\[SWS\\_StbM\\_00547\]](#page-160-1) [\[SWS\\_StbM\\_00548\]](#page-161-2) [\[SWS\\_StbM\\_00549\]](#page-162-2) [\[SWS\\_StbM\\_00550\]](#page-163-5) [\[SWS\\_StbM\\_00556\]](#page-145-4) [\[SWS\\_StbM\\_00598\]](#page-129-2) [\[SWS\\_StbM\\_00605\]](#page-130-4) [\[SWS\\_StbM\\_00625\]](#page-131-2) [\[SWS\\_StbM\\_00626\]](#page-131-3) [\[SWS\\_StbM\\_00627\]](#page-143-2) [\[SWS\\_StbM\\_00628\]](#page-143-3) [\[SWS\\_StbM\\_00630\]](#page-135-3)

[\[SWS\\_StbM\\_00285\]](#page-166-2)

[\[SWS\\_StbM\\_00052\]](#page-127-1)

[\[SWS\\_StbM\\_00057\]](#page-163-3)

[\[SWS\\_StbM\\_00538\]](#page-22-4)

4

<span id="page-28-1"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_StbM\\_00041\]](#page-123-5) [\[SWS\\_StbM\\_00094\]](#page-126-2)

<span id="page-28-4"></span>**Requirement Description Satisfied by [SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_StbM\\_00041\]](#page-123-5)

specified if it is called from interrupt

implemented by AUTOSAR Basic Software Modules shall be void

callback functions are allowed to

AUTOSAR Basic Software Module shall be named according the defined

specifications shall specify at least in the description which other modules

<span id="page-28-2"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_StbM\\_00041\]](#page-123-5)

configuration and conditions for

<span id="page-28-6"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_StbM\\_00100\]](#page-127-2) [\[SWS\\_StbM\\_00121\]](#page-127-3)

5

29 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-28-8"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

<span id="page-28-9"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-28-5"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-28-10"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-28-7"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

they require

detecting an error

<span id="page-28-0"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-28-3"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

have parameters

context or not

[\[SWS\\_StbM\\_00052\]](#page-127-1) [\[SWS\\_StbM\\_00249\]](#page-125-3)

[\[SWS\\_StbM\\_00273\]](#page-167-2) [\[SWS\\_StbM\\_00285\]](#page-166-2)

[\[SWS\\_StbM\\_00513\]](#page-122-4) [\[SWS\\_StbM\\_00514\]](#page-122-5)

[\[SWS\\_StbM\\_00066\]](#page-126-3)

4

**Table 6.1: Requirements Tracing**

30 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-29-0"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_StbM\\_00020\]](#page-93-2) [\[SWS\\_StbM\\_00092\]](#page-94-1)

**Requirement Description Satisfied by**

function to read out the version information of a dedicated module

configuration structure as single

software components shall be invoked by the Basis SW

execute a service offered by a BSW module in different partitions

<span id="page-29-3"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-29-2"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-29-4"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-29-1"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

implementation

A Global Time network contains of a Time Master and at least one Time Slave. The Time Master is distributing via Time Synchronization messages the Global Time Base to the connected Time Slaves for each Time Domain. For CAN and Ethernet, the Time Slave corrects the received Global Time Base by considering the Time Stamp at the transmitter side and the own generated receiver Time Stamp. For FlexRay, the Time

The local instance of the Time Base (derived from a HW reference clock) will be updated with the latest received valid value of the Global Time Base and runs au-

<span id="page-30-3"></span>**Figure 7.1: Global Time Base Distribution**

The type of a Time Base is defined by the Time Base specific configuration parameter

• Synchronized Time Base (refer to chapter [7.1.1.1](#page-31-0) ["Synchronized Time Bases"](#page-31-0))

31 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Synchronization mechanism is based on the local time of the FlexRay bus.

tonomously until the next value of the Global Time Base is received.

<span id="page-30-0"></span>**7 Functional specification**

<span id="page-30-1"></span>**7.1 Overview**

<span id="page-30-2"></span>**7.1.1 Types of Time Bases**

[StbMSynchronizedTimeBaseType](#page-237-0) as

• or Pure Local Time Base (refer to chapter [7.1.1.2](#page-31-1) ["Pure Local Time Bases"](#page-31-1))

Each Time Base has assigned a **Time Base identifier** in the range between 0 and 127. Time Base identifiers are configured in the StbM (refer to parameter [StbMSyn-](#page-236-0)

Additionally, for each Synchronized Time Base the Timsync modules define a **Time Domain identifier**. The Time Domain identifier is actually sent/received by the Timesync

The Time Domain identifier is configured in the Timesync modules and it **is independent of the Time Base identifiers** in the StbM. Time Domain identifiers are in the range between 0 and 15 for CAN and FlexRay and between 0 and 127 for Ethernet.

Since the Time Base identifier in StbM is independent of the Time Domain identifier in

• a Global Time Master contains a single Synchronized Time Base with Time Base identifier 0 that is transmitted as Time Domain 0 on Ethernet and Time Domain 1

• a Time Slave receives Time Domain 0 on Ethernet and stores it as Time Base 0 whereas it also receives Time Domain 1 on CAN and stores it as Time Base 2.

The actual linking of a **Time Domain** to a **Time Base** is done by a parameter <bus> TSynSynchronizedTimeBaseRef per Time Domain in the Timesync modules.

For details of Pure Local Time Bases refer to chapter [7.5](#page-54-0) ["Pure Local Time Bases"](#page-54-0).

Depending on its configuration the StbM may take one of the following three roles for

32 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

In each role specific functionality is supported or not supported.

the Timesync modules the following examples represent valid configurations:

<span id="page-31-0"></span>**7.1.1.1 Synchronized Time Bases**

[chronizedTimeBaseIdentifier](#page-236-0)).

on CAN

<span id="page-31-1"></span>**7.1.1.2 Pure Local Time Bases**

<span id="page-31-2"></span>**7.1.2 Roles of the StbM**

• Global Time Master

a Time Base:

• Time Slave

• Time Gateway

modules in the Timesync messages on the network.

<span id="page-32-0"></span>**Figure 7.2: Configuration of the StbM Role per Time Base**

**Example:** In [Figure](#page-32-0) [7.2](#page-32-0) the Time Base StbMSynchronizedTimeBase1 is referenced by two Time Domains CanTSynGlobalTimeDomain 1 and FrTSynGlobal TimeDomain 1 from within a CanTSyn and a FrTSyn Timesync module, respectively.

CanTSynGlobalTimeDomain 1 is configured as a Time Master and FrTSynGlobal TimeDomain 1 as a Time Slave. This makes the StbM a Time Gateway for Time Base

If Time Base StbMSynchronizedTimeBase1 would have been referenced by only one of the Time Domains - CanTSynGlobalTimeDomain 1 or FrTSynGlobalTime Domain 1 - the StbM would have become a Time Master or a Time Slave for Time

**Note:** For system level representation of roles refer to figure 9.1 ("Big Picture of AU-

33 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

StbMSynchronizedTimeBase1.

Base StbMSynchronizedTimeBase1, respectively.

TOSAR global time synchronization") in [\[7,](#page-19-9) TPS System Template]

A Global Time Master is the system wide origin for a given Time Base. Its Time Base

d[StbM\\_GetMasterConfig](#page-148-3) shall return the value of the configuration parameter [Stb-](#page-233-0)[MIsSystemWideGlobalTimeMaster](#page-233-0) for the Time Base [timeBaseId](#page-148-4). This is to check, if the StbM is configured as system wide Global Time Master for a specific Time

In the role of a Time Slave the StbM updates its internally maintained local Time Base based on Global Time Base values, which are provided by the corresponding Timesync

A Time Gateway in the StbM is a Time Base which is referenced by one Time Slave and one or more Time Masters. The Time Slave, which references a StbM Time Gateway receives Timesync messages on the corresponding bus and passes the received Time Base values to the StbM. Every Time Master referencing the Time Gateway retrieves the Gateway Time Base values from the StbM and transmits those on the bus. Depending on configuration the reception on slave side can or cannot automatically

So, Timesync messages are not routed directly through an AUTOSAR Time Gateway.

The [Virtual Local Time](#page-18-1) is derived from a hardware reference clock (see [Figure](#page-30-3)

• Ethernet free-running counter (used for ingress and egress timestamping)

34 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

values are distributed via the network to the Time Slaves.

trigger the transmission on the master side automatically.

This is because routing delays need to be compensated.

[7.1\)](#page-30-3). The following hardware reference clocks are supported:

<span id="page-33-0"></span>**7.1.2.1 Global Time Master**

*Upstream requirements:* [RS\\_TS\\_00029](#page-25-0)

<span id="page-33-4"></span>**[SWS\_StbM\_00408]**

<span id="page-33-1"></span>**7.1.2.2 Time Slave**

<span id="page-33-2"></span>**7.1.2.3 Time Gateway**

<span id="page-33-3"></span>**7.2 Virtual Local Time**

• OS counter

• GPT counter

Base.c

module.

Each Synchronized and Pure Local Time Base has to have one [Virtual Local](#page-18-1) [Time](#page-18-1) assigned to progress the [Local Instance of the Global Time](#page-16-1) for that Time Bases. That [Virtual Local Time](#page-18-1) is denoted as the **Primary** [Virtual Lo](#page-18-1)[cal Time](#page-18-1) of the corresponding Time Base (refer to chapter [7.2.1](#page-34-0) ["Primary Virtual](#page-34-0)

Optionally (e.g. when Time Validation is supported), each Synchronized Time Base may have a secondary [Virtual Local Time](#page-18-1) assigned, denoted as the **Fallback** [Virtual Local Time](#page-18-1) of the Time Base (refer to chapter [7.2.2](#page-36-0) ["Fallback Virtual Local](#page-36-0)

In this document, if not explicitly stated otherwise, the term [Virtual Local Time](#page-18-1)

The Primary [Virtual Local Time](#page-18-1) is configured by the configuration container [StbMLocalTimeClock](#page-247-1) referenced by the Time Base. Each Time Base might have a

dIf [StbMLocalTimeHardware](#page-248-0) references a Gpt Channel as local time source for a Synchronized Time Base, the StbM shall derive the Virtual Local Time from the value

dThe StbM shall use the factor ([StbMClockPrescaler](#page-248-1)/[StbMClockFrequency](#page-247-2)) to convert the time of its local hardware reference clock to the actual time of the Virtual Local Time (refer to [StbM\\_VirtualLocalTimeType](#page-197-2)), if the Virtual Local Time is

**Note:** Rationale is that a tick duration of the hardware reference clock does not neces-

dIf the range of the corresponding HW reference counter is less than that of the Virtual Local Time (refer to [StbM\\_VirtualLocalTimeType](#page-197-2)), the StbM shall extend the

35 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

The elapsed timer value shall be read via Gpt\_GetTimeElapsed.c

derived from a GPT or OsCounter (refer to [StbMLocalTimeHardware](#page-248-0)).c

sarily have to match the resolution of the Virtual Local Time.

refers to the **Primary** [Virtual Local Time](#page-18-1).

different Primary [Virtual Local Time](#page-18-1) configured.

*Upstream requirements:* [RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00002](#page-23-1)

<span id="page-34-0"></span>**7.2.1 Primary Virtual Local Time**

of the corresponding GPT timer.

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Upstream requirements:* [RS\\_TS\\_00008](#page-23-2)

<span id="page-34-1"></span>**[SWS\_StbM\_00512]**

<span id="page-34-3"></span>**[SWS\_StbM\_00352]**

<span id="page-34-2"></span>**[SWS\_StbM\_00515]**

range accordingly.c

[Local Time"](#page-34-0)).

[Time"](#page-36-0)).

**Note:** Depending on the HW reference clock one way of extending the range is to

dIf EthIfGlobalTimeSupport is set to TRUE for a Synchronized Time Base, then the StbM shall get the current value of the [Virtual Local Time](#page-18-1) from the freerunning HW counter of the corresponding Ethernet Controller via EthIf\_GetCurrent-

If EthIf\_GetCurrentTimeTuple returns either ETH\_UNCERTAIN or ETH\_INVALID for member timeQuality of parameter currentTimeTuplePtr, the StbM shall ignore the time value timestampClockValue returned by EthIf\_GetCurrentTime-

dIf CanIfGlobalTimeSupport is set to TRUE for a Synchronized Time Base, then the StbM shall derive the current value of the Virtual Local Time (see [StbM\\_Virtu](#page-197-2)[alLocalTimeType](#page-197-2)) from the freerunning HW counter from the corresponding CAN

If CanIf\_GetCurrentTime returns E\_NOT\_OK, the time value returned by CanIf\_-

**Note:** If CanIf\_GetCurrentTime or EthIf\_GetCurrentTimeTuple fail, this means the corresponding Virtual Local Time is not available. Hence, related Time Bases cannot be interpolated anymore (unless a Fallback [Virtual Local Time](#page-18-1) is configured and available). APIs for Time Bases, which depend on that Virtual Local

**Note:** EthIfGlobalTimeSupport and CanIfGlobalTimeSupport may be referenced via [StbMLocalTimeHardware](#page-248-0), if set to EthTSynGlobalTimeDomain or

d[StbM\\_GetCurrentVirtualLocalTime](#page-130-5) shall return the value of the Primary [Vir-](#page-18-1)

If the [Virtual Local Time](#page-18-1) could not be determined (e.g., the underlying hardware counter has not been activated yet), then [StbM\\_GetCurrentVirtualLocalTime](#page-130-5)

36 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

count overflows of the HW reference clock.

*Upstream requirements:* [RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00002](#page-23-1)

*Upstream requirements:* [RS\\_TS\\_20070,](#page-27-0) [RS\\_TS\\_00008](#page-23-2)

Controller via CanIf\_GetCurrentTime.

CanTSynGlobalTimeDomain, respectively.

[tual Local Time](#page-18-1) of the associated Time Base.

*Upstream requirements:* [RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00033](#page-25-1)

GetCurrentTime shall be ignored.c

Time, would return E\_NOT\_OK.

<span id="page-35-1"></span>**[SWS\_StbM\_00437]**

shall return E\_NOT\_OK.c

<span id="page-35-0"></span>**[SWS\_StbM\_00178]**

<span id="page-35-2"></span>**[SWS\_StbM\_00539]**

*Status:* DRAFT

TimeTuple.

Tuple.c

**Note:** [StbM\\_GetCurrentVirtualLocalTime](#page-130-5) is called by the Timesync modules

The StbM optionally supports a Fallback [Virtual Local Time](#page-18-1). Like a Primary [Virtual Local Time](#page-18-1) a Fallback [Virtual Local Time](#page-18-1) is derived from a hardware reference clock, i.e., from an Os counter, a GPT counter, an Ethernet free running counter or any other hardware reference clock, if available. The Fallback [Virtual](#page-18-1) [Local Time](#page-18-1) is configured by the configuration container [StbMFallbackTimeClock](#page-251-1)

• Monitoring the progression of the [Local Instance of the Global Time](#page-16-1) (refer to [7.16.3](#page-111-0) ["Monitoring the progression of the Local Instance of Global Time"](#page-111-0))

• and Time extrapolation when the Primary [Virtual Local Time](#page-18-1) is absent (refer to [7.3.3](#page-44-0) ["Handling the Local Instance of the Global Time in absence of Primary](#page-44-0)

For Time Validation (safe time use case) the integrator must ensure that the clock source for [Virtual Local Time](#page-18-1) and Fallback [Virtual Local Time](#page-18-1) are not only

dIf [StbMFallbackTimeClock](#page-251-1) is configured, then the StbM shall provide a Fallback

**Note:** For configuration of [StbMFallbackTimeClock](#page-251-1) also refer to

dIf [StbMFallbackTimeHardware](#page-253-0) references a Gpt Channel as Fallback [Virtual](#page-18-1) [Local Time](#page-18-1) source for a Synchronized Time Base, the StbM shall derive this Fallback [Virtual Local Time](#page-18-1) from the value of the corresponding GPT timer. The elapsed

37 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

with an established protection against interruptions.

The Fallback [Virtual Local Time](#page-18-1) supports 2 use cases,

<span id="page-36-0"></span>**7.2.2 Fallback Virtual Local Time**

which is referenced by the Time Bases.

[Virtual Local Time"](#page-44-0)).

*Status:* DRAFT

[\[SWS\\_StbM\\_CONSTR\\_00004\]](#page-271-2).

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00041,](#page-26-0) [RS\\_TS\\_00042](#page-26-1)

*Upstream requirements:* [RS\\_TS\\_00041,](#page-26-0) [RS\\_TS\\_00042](#page-26-1)

timer value shall be read via Gpt\_GetTimeElapsed.c

different but independent.

[Virtual Local Time](#page-18-1).c

<span id="page-36-2"></span>**[SWS\_StbM\_00593]**

<span id="page-36-1"></span>**[SWS\_StbM\_00589]**

<span id="page-37-0"></span>**[SWS\_StbM\_00590]**

<span id="page-37-1"></span>**[SWS\_StbM\_00591]**

<span id="page-37-2"></span>**[SWS\_StbM\_00592]**

*Status:* DRAFT

GetCurrentTimeTuple.

rentTimeTuple.c

<span id="page-37-3"></span>**[SWS\_StbM\_00594]**

GetCurrentTime.

*Status:* DRAFT

*Status:* DRAFT

shall extend the range accordingly.c

count overflows of the HW reference clock.

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00041,](#page-26-0) [RS\\_TS\\_00042](#page-26-1)

OsCounter (refer to [StbMFallbackTimeHardware](#page-253-0))c

*Upstream requirements:* [RS\\_TS\\_00041,](#page-26-0) [RS\\_TS\\_00042](#page-26-1)

*Upstream requirements:* [RS\\_TS\\_00041,](#page-26-0) [RS\\_TS\\_00042](#page-26-1)

*Upstream requirements:* [RS\\_TS\\_00041,](#page-26-0) [RS\\_TS\\_00042](#page-26-1)

to match the resolution of the Fallback [Virtual Local Time](#page-18-1).

dThe StbM shall use the factor ([StbMFallbackTimeClockPrescaler](#page-252-0) / [StbMFall](#page-252-1)[backTimeClockFrequency](#page-252-1)) to convert the time of its local hardware reference clock to the actual time of the Fallback [Virtual Local Time](#page-18-1) (refer to [StbM\\_Virtual-](#page-197-2)[LocalTimeType](#page-197-2), if the Fallback [Virtual Local Time](#page-18-1) is derived from a GPT or

**Rationale:** A tick duration of the hardware reference clock does not necessarily have

dIf the range of the corresponding HW reference counter is less than that of the Fallback [Virtual Local Time](#page-18-1) (refer to [StbM\\_VirtualLocalTimeType](#page-197-2)) the StbM

**Note:** Depending on the HW reference clock one way of extending the range is to

dIf EthIfGlobalTimeSupport is set to TRUE for a Synchronized Time Base, then the StbM shall derive the current value of the Fallback [Virtual Local Time](#page-18-1) from the freerunning HW counter from the corresponding Ethernet Controller via EthIf\_-

If EthIf\_GetCurrentTimeTuple returns either ETH\_UNCERTAIN or ETH\_INVALID for member timeQuality of parameter currentTimeTuplePtr, then the StbM shall ignore the time value timestampClockValue returned by EthIf\_GetCur-

dIf CanIfGlobalTimeSupport is set to TRUE for a Synchronized Time Base, then the StbM shall derive the current value of the Fallback [Virtual Local Time](#page-18-1) from the freerunning HW counter from the corresponding CAN Controller via CanIf\_-

38 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

If CanIf\_GetCurrentTime returns E\_NOT\_OK, the time value returned by CanIf\_-

**Note:** EthIfGlobalTimeSupport and CanIfGlobalTimeSupport may be referenced via [StbMFallbackTimeHardware](#page-253-0), if set to EthTSynGlobalTimeDomain or

**Note:** If CanIf\_GetCurrentTime or EthIf\_GetCurrentTime fail, this means the corresponding Fallback [Virtual Local Time](#page-18-1) is not available. Hence, related Time Bases cannot be interpolated anymore and APIs for Time Bases, which depend on

dFor Synchronized Time Bases [StbM\\_GetFallbackVirtualLocalTime](#page-131-4) shall return the value of the Fallback [Virtual Local Time](#page-18-1) of the associated Time Base.

If the Fallback [Virtual Local Time](#page-18-1) could not be determined (e.g., the underlying hardware counter has not been activated yet), [StbM\\_GetFallbackVirtualLocal-](#page-131-4)

The Synchronized Time-Base Manager has to progress the [Local Instance of](#page-16-1) [the Global Time](#page-16-1) (TL) of a Synchronized or Pure Local Time Base between the

• from the Timesync Modules (for a Time Slave of a Synchronized Time Base)

• or from the application (for a Global Time Master or a Pure Local Time Base)

• by SW calculation based on a free-running HW Clock (refer to chapter [7.3.1](#page-39-0) ["](#page-39-0) [Progressing the Local Instance of the Global Time by a free-running HW clock"](#page-39-0)).

• or by a [Disciplined HW Clock](#page-16-3), which is adjustable in rate and offset (refer to chapter [7.3.2](#page-42-0) ["Progressing the Local Instance of the Global Time by a disciplined](#page-42-0)

39 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

GetCurrentTime shall be ignored.c

<span id="page-38-1"></span>**[SWS\_StbM\_00595]**

updates

*Status:* DRAFT

[Time](#page-131-4) shall return E\_NOT\_OK.c

Progression of TL can be done

[HW clock"](#page-42-0))

CanTSynGlobalTimeDomain, respectively.

*Upstream requirements:* [RS\\_TS\\_00041,](#page-26-0) [RS\\_TS\\_00042](#page-26-1)

<span id="page-38-0"></span>**7.3 Local Instance of the Global Time**

The type of progression can be configured per Time Base.

that Fallback [Virtual Local Time](#page-18-1), would return E\_NOT\_OK.

<span id="page-39-0"></span>**7.3.1 Progressing the Local Instance of the Global Time by a free-running HW**

This chapter specifies how progression of the [Local Instance of the Global](#page-16-1)

The StbM derives TL from a on a free-running HW clock by doing a rate correction in

• the Primary [Virtual Local Time](#page-18-1) TVPrimary is available (i.e., [StbM\\_GetCur-](#page-130-5)

• and a [Disciplined HW Clock](#page-16-3) is not supported (i.e., [StbMDisciplined-](#page-250-1)

T L = T LMain + r ∗ (T VP rimary − T VMain) (7.1)

then StbM shall calculate [Local Instance of the Global Time](#page-16-1) (TL) of the Time Base, based on the [Main Time Tuple](#page-16-4) and the [Applied Rate](#page-16-8) according to:

It is obvious that the precision of the extrapolation by the StbM in [\[SWS\\_StbM\\_00355\]](#page-39-2) depends on rounding effects and the granularity of the HW counters from which the

In addition, the precision of a Time Base depends on the handling of the [Main Time](#page-16-4)

• for a Time Slave or Time Gateway: how is it received and processed by the Timesync Modules and how it was transmitted by the Timesync Modules of the

The [Main Time Tuple](#page-16-4) is managed by the StbM. Each time TLMain is updated, TVMain

40 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[Time](#page-16-1) (TL) is done based on a free-running HW clock.

[rentVirtualLocalTime](#page-130-5) returns E\_OK)

Primary [Virtual Local Time](#page-18-1) (TVPrimary) is derived.

• when and how is it interpolated by the StbM

SW according to [\[SWS\\_StbM\\_00355\]](#page-39-2).

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

[Clock](#page-250-1) is not configured),

<span id="page-39-1"></span>**7.3.1.1 Main Time Tuple**

[Tuple](#page-16-4) [TLMain, TVMain], i.e.,

Global Time Master

has to be updated as well and vice versa.

**clock**

<span id="page-39-2"></span>**[SWS\_StbM\_00355]**

dFor a Time Base if

c

• a [Disciplined HW Clock](#page-16-3) is not supported (i.e., [StbMDisciplinedClock](#page-250-1) is

• or a Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallbackTime-](#page-251-1)

**–** a new Global Time or a new Rate Correction value is set by the application

**–** or a Time Base gets cloned from another Time Base (see

**–** a new valid [Rx Time Tuple](#page-17-6) is obtained from a Timesync Module (refer [\[SWS\\_StbM\\_00440\]](#page-74-2), [\[SWS\\_StbM\\_00588\]](#page-73-2), [\[SWS\\_StbM\\_00400\]](#page-73-1) or

**–** or the [Offset Correction by Rate Adaption](#page-17-1) interval has elapsed

If there has been no update for more than 3s, the StbM may also update the [Main](#page-16-4) [Time Tuple](#page-16-4). The 3s interval is derived from the value range of 32 bit results (e.g., when calculating the Virtual Local Time difference, i.e., 4.29 sec) with some safety margin. This is to prevent too frequent updates of the [Main Time Tuple](#page-16-4), which

If requesting a Global Time by the application would always lead to an update of the Main Tuple, the high frequency of those requests would influence the precision due to the aforementioned rounding effects as well. It is therefore necessary to ensure that

• every time a Global Time value is requested by [StbM\\_GetCurrentTime](#page-128-4)

41 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

then the StbM shall update the [Main Time Tuple](#page-16-4) for the Time Base.c

updates of the [Main Time Tuple](#page-16-4) don't happen unnecessarily often.

<span id="page-40-0"></span>**[SWS\_StbM\_00433]**

dIf for a Time Base

when

not configured)

[Clock](#page-251-1) is configured),

• for a Global Time Master

• or for a Time Slave

*Upstream requirements:* [RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00002](#page-23-1)

(refer [\[SWS\\_StbM\\_00342\]](#page-49-1))

[\[SWS\\_StbM\\_00534\]](#page-83-0))

[\[SWS\\_StbM\\_00356\]](#page-74-1))

(see [\[SWS\\_StbM\\_00353\]](#page-75-0)),

would lead to accumulation of rounding errors.

So, the [Main Time Tuple](#page-16-4) should not be updated:

• on every invocation of [StbM\\_MainFunction](#page-163-6)

dIf a Fallback [Virtual Local Time](#page-18-1) is enabled (i.e., [StbMFallbackTimeClock](#page-251-1) is configured), then the StbM shall extend the Main Time Tuple to a [Main Time Triple](#page-16-9)

**Note:** The StbM maintains the [Main Time Triple](#page-16-9) and derives the [Main Time](#page-16-4) [Tuple](#page-16-4) from the [Main Time Triple](#page-16-9) when needed by reading only the relevant mem-

dWhen StbM updates the [Main Time Tuple](#page-16-4) (refer to [\[SWS\\_StbM\\_00433\]](#page-40-0)), then the StbM shall **immediately** update the Fallback [Virtual Local Time](#page-18-1) of the [Main](#page-16-9) [Time Triple](#page-16-9) (TVFallback\_Main) by the current value of the Fallback [Virtual Local](#page-18-1)

If Fallback [Virtual Local Time](#page-18-1) could not be determined (e.g., the underlying hardware counter has not been activated yet), when the [Main Time Triple](#page-16-9) is updated, then the StbM shall set the Fallback [Virtual Local Time](#page-18-1) of the [Main Time](#page-16-9)

**Note:** "immediately" means that the values of the [Main Time Tuple](#page-16-4) and the Fallback [Virtual Local Time](#page-18-1) are sampled at the very same point in time. Ideally, this is done in an atomic, i.e., a non-interruptable sequence. However, since the Fallback [Virtual Local Time](#page-18-1) is first of all used for plausibility checks and a [hold-over](#page-16-7) scenario, timing constraints for sampling the Fallback [Virtual Local Time](#page-18-1) are not

**Note:** A [Virtual Local Time](#page-18-1) of zero is a reasonable choice for "stuck" or unavailable counters, because no [Virtual Local Time](#page-18-1) should ever return zero in a

dIf Primary [Virtual Local Time](#page-18-1) could not be determined (e.g., the underlying hardware counter has not been activated yet), when the [Main Time Triple](#page-16-9) is updated then the StbM shall set the Primary [Virtual Local Time](#page-18-1) of the [Main Time](#page-16-4)

42 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-41-0"></span>**7.3.1.2 Main Time Triple**

*Status:* DRAFT

(TLMain, TVMain, TVFallback\_Main)c

bers of the [Main Time Triple](#page-16-9).

*Status:* DRAFT

[Triple](#page-16-9) (TVFallback\_Main) to 0.c

reasonable set-up.

<span id="page-41-2"></span>**[SWS\_StbM\_00601]**

[Tuple](#page-16-4) (TVMain) to 0.c

*Status:* DRAFT

as tight as for the [Main Time Tuple](#page-16-4) itself.

*Upstream requirements:* [RS\\_TS\\_00041,](#page-26-0) [RS\\_TS\\_00042](#page-26-1)

*Upstream requirements:* [RS\\_TS\\_00041,](#page-26-0) [RS\\_TS\\_00042](#page-26-1)

*Upstream requirements:* [RS\\_TS\\_00041](#page-26-0)

<span id="page-41-1"></span>**[SWS\_StbM\_00600]**

<span id="page-41-3"></span>**[SWS\_StbM\_00602]**

[Time](#page-18-1).

<span id="page-42-0"></span>**7.3.2 Progressing the Local Instance of the Global Time by a disciplined HW**

This chapter specifies progression of the [Local Instance of the Global Time](#page-16-1) (TL) if supported by a [Disciplined HW Clock](#page-16-3), i.e., a HW clock that is incremented

A [Disciplined HW Clock](#page-16-3) is currently only supported for Synchronized and Pure

The StbM will use the following 2 APIs to adjust the value of the [Disciplined HW](#page-16-3)

[UpdateGlobalTime](#page-133-5) are being called [\[SWS\\_StbM\\_00579\]](#page-49-2)

correcting smaller offsets according to [\[SWS\\_StbM\\_00586\]](#page-76-0)

**–** on Global Time Master side after a reset of the ECU when restoring the time

**–** or on Global Time Master side when [StbM\\_SetGlobalTime](#page-132-3) or [StbM\\_-](#page-133-5)

∗ after receiving a new [Rx Time Tuple](#page-17-6) ([TG](#page-15-4)Rx) via [StbM\\_BusSetGlob-](#page-136-1)

∗ or when the adaption interval for Offset Correction by Rate Adaption has

**–** or on Global Time Master side when [StbM\\_SetRateCorrection](#page-139-4) is being

The StbM will use following 2 APIs to read the value of the [Disciplined HW Clock](#page-16-3)

• EthIf\_GetPhcTime to derive the current [Local Instance of the](#page-16-1)

• EthIf\_GetCurrentTimeTuple to derive the current Time Tuple [TL, TV], i.e., the current Local Instance of the Global Time (TL) and the correlated / cross-

• a [Disciplined HW Clock](#page-16-3) is supported ([StbMDisciplinedClock](#page-250-1) is config-

43 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• EthIf\_SetPhcCorrection for smoothly adapting the rate of the HW clock and

by the underlying hardware and which can be adjusted in offset and rate.

• EthIf\_SetPhcTime for setting the absolute value, e.g.,

from NvM [\[SWS\\_StbM\\_00578\]](#page-62-1)

Local Time Bases which reference an underlying Ethernet HW clock (PHC).

**clock**

[Clock](#page-16-3) while it is progressing:

**–** on Time Slave side

[alTime](#page-136-1)

elapsed

called.

[Global Time](#page-16-1) (TL)

*Status:* DRAFT

timestamped [Virtual Local Time](#page-18-1) (TV)

*Upstream requirements:* [RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00002](#page-23-1)

while it is progressing:

<span id="page-42-1"></span>**[SWS\_StbM\_00574]**

ured),

dIf

**–** for deriving the [Virtual Local Time](#page-18-1) ([StbMLocalTimeHardware](#page-248-0)->

**–** and for deriving the [Local Instance of the Global Time](#page-16-1) ([Stb-](#page-251-2)[MDisciplinedClockHardwareRef](#page-251-2)->EthTSynGlobalTimeDomain->

then StbM shall derive the current Time Tuple [TL, TV] by calling EthIf\_GetCur-

• to read the [Local Instance of the Global Time](#page-16-1) (TL) from the member

• and to read the [Virtual Local Time](#page-18-1) (TV) from the member timestamp-

• a [Disciplined HW Clock](#page-16-3) is supported ([StbMDisciplinedClock](#page-250-1) is config-

**–** for deriving the [Virtual Local Time](#page-18-1) ([StbMLocalTimeHardware](#page-248-0)->

**–** and for deriving the [Local Instance of the Global Time](#page-16-1) ([Stb-](#page-251-2)[MDisciplinedClockHardwareRef](#page-251-2)->EthTSynGlobalTimeDomain->

• EthIf\_GetPhcTime to retrieve the Global Time of the Tuple (TL) from the pa-

• and [StbM\\_GetCurrentVirtualLocalTime](#page-130-5) to retrieve the [Virtual Local](#page-18-1)

The sequence of the 2 calls, [StbM\\_GetCurrentVirtualLocalTime](#page-130-5) and EthIf\_-

44 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• and StbM uses the same HW clock unit for

EthIfClkUnit),

disciplinedClockValue

of parameter currentTimeTuplePtrc

EthIfClkUnit),

rameter timeStampPtr

[Time](#page-18-1) of the Tuple (TV).

GetPhcTime, shall not be interrupted.c

*Upstream requirements:* [RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00002](#page-23-1)

• and StbM does not use the same HW clock unit for

EthTSynGlobalTimeDomain->EthIfClkUnit)

then StbM shall derive the current Time Tuple [TL, TV] by consecutive calls to

rentTimeTuple

ClockValue

<span id="page-43-0"></span>**[SWS\_StbM\_00575]**

ured),

dIf

*Status:* DRAFT

EthTSynGlobalTimeDomain ->EthIfClkUnit)

<span id="page-44-0"></span>**7.3.3 Handling the Local Instance of the Global Time in absence of Primary**

If the **Primary** [Virtual Local Time](#page-18-1) is available, the [Local Instance of the](#page-16-1) [Global Time](#page-16-1) of a Time Base will be derived based on the Primary [Virtual Local](#page-18-1)

If the Primary [Virtual Local Time](#page-18-1) of a Time Base fails, the StbM can still extrapolate the [Local Instance of the Global Time](#page-16-1) of the Time Base using a **Fallback** [Virtual Local Time](#page-18-1), if configured for the Time Base. The Fallback [Virtual Local Time](#page-18-1) provides a [hold-over](#page-16-7) capability for extrapolating the [Lo-](#page-16-1)

"Locally" means, that the value of the [Local Instance of the Global Time](#page-16-1) is only provided to the local application upon request, but is not distributed on the network. This is because the Timesync modules currently still call the [StbM\\_GetCurrentVir](#page-130-5)[tualLocalTime](#page-130-5). Since that call will return E\_NOT\_OK, when the Primary [Virtual](#page-18-1) [Local Time](#page-18-1) is not available, the Timesync module cannot properly process any trans-

[Figure](#page-44-1) [7.3](#page-44-1) illustrates how the [Local Instance of the Global Time](#page-16-1) of a Time Base is derived, if the Primary [Virtual Local Time](#page-18-1) fails and afterwards recovers

<span id="page-44-1"></span>**Figure 7.3: Temporary Outage Of Primary Virtual Local Time**

45 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[Time](#page-18-1) of that Time Base (refer to chapter [7.2.1](#page-34-0) ["Primary Virtual Local Time"](#page-34-0)).

**Virtual Local Time**

mit or receive request.

from an outage.

[cal Instance of the Global Time](#page-16-1) locally.

• the Primary [Virtual Local Time](#page-18-1) is not available (i.e., [StbM\\_GetCur-](#page-130-5)

• and the Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallback-](#page-251-1)

• and the Fallback [Virtual Local Time](#page-18-1) is available (refer to

T L = T LMain + (T VF allback − T VF allback\_Main) (7.2)

then the StbM shall calculate [Local Instance of the Global Time](#page-16-1) (TL) of the Time Base based on the [Main Time Triple](#page-16-9) without applying rate correction accord-

**Rationale:** Extrapolation with the Fallback [Virtual Local Time](#page-18-1) currently does not support [Rate Correction](#page-17-3) to keep things simpler, because no [Rate Correction](#page-17-3) needs to be measured and calculated (refer to chapter [7.11](#page-64-0) ["Time Correction"](#page-64-0)). For plausibility checks and [hold-over](#page-16-7) operation such a simplified method is considered

• the Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallbackTime-](#page-251-1)

when the StbM is required to retrieve the [Virtual Local Time](#page-18-1), then the StbM shall set the timeBaseStatus bit [FALLBACK\\_TIME\\_EXTRAPOLATION](#page-195-2) of the Time Basec

46 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-45-0"></span>**[SWS\_StbM\_00606]**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00040](#page-26-2)

[TimeClock](#page-251-1) is configured)

[\[SWS\\_StbM\\_00595\]](#page-38-1)),

ing to the following formula:

c

good enough.

<span id="page-45-1"></span>**[SWS\_StbM\_00607]**

<span id="page-45-2"></span>**[SWS\_StbM\_00611]**

*Status:* DRAFT

[Clock](#page-251-1) is configured)

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

dFor a Synchronized or Pure Local Time Base if

*Upstream requirements:* [RS\\_TS\\_00042](#page-26-1)

dFor a Synchronized or Pure Local Time Base if

• and the Primary [Virtual Local Time](#page-18-1) is not available

• and the Fallback [Virtual Local Time](#page-18-1) is available,

dFor a Synchronized or Pure Local Time Base if

[rentVirtualLocalTime](#page-130-5) returns E\_NOT\_OK)

• the Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallbackTime-](#page-251-1)

• and the Primary [Virtual Local Time](#page-18-1) has become available again (e.g. after

when the StbM has updated the [Main Time Triple](#page-16-9) (refer to [\[SWS\\_StbM\\_00433\]](#page-40-0)),

• shall resume the extrapolation of the Time Base based on the Primary [Virtual](#page-18-1)

• and reset the timeBaseStatus bit [FALLBACK\\_TIME\\_EXTRAPOLATION](#page-195-2) of the

• the Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallbackTime-](#page-251-1)

• and the Primary [Virtual Local Time](#page-18-1) has become available again (e.g. after

when [StbM\\_BusSetGlobalTime](#page-136-1) is called, then the StbM shall derive the [SyncLo-](#page-17-7)

**Rationale:** The [SyncLocal Time Tuple](#page-17-7) is required to be calculated for Time Leap detection. It is calculated before the [Main Time Tuple](#page-16-4) because if [Offset Cor](#page-17-1)[rection by Rate Adaption](#page-17-1) is enabled the new [Main Time Tuple](#page-16-4) depends on

**Note:** Time leaps are expected after a recovery of the Primary [Virtual Local](#page-18-1)

47 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[Time](#page-18-1) as the [SyncLocal Time Tuple](#page-17-7) is calculated in [\[SWS\\_StbM\\_00609\]](#page-46-0)

• based on a TLMain which has not been updated for longer time

• and the Fallback [Virtual Local Time](#page-18-1) is available,

[Clock](#page-251-1) is configured)

an outage)

[Local Time](#page-18-1)

Time Base

<span id="page-46-0"></span>**[SWS\_StbM\_00609]**

an outage)

*Status:* DRAFT

[Clock](#page-251-1) is configured)

[cal Time Tuple](#page-17-7) as follows:

• and set TVSync to TVPrimary

• and without rate correction.

before the [Main Time Triple](#page-16-9) is updated.c

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

dFor a Time Slave of a Synchronized Time Base if

• and the Fallback [Virtual Local Time](#page-18-1) is available,

• calculate TLSync according to [\[SWS\\_StbM\\_00606\]](#page-45-0)

the [SyncLocal Time Tuple](#page-17-7) (refer to chapter [7.11.2\)](#page-72-0).

then the StbM

c

• the Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallbackTime-](#page-251-1)

• and the Fallback [Virtual Local Time](#page-18-1) has become available again (e.g. after

when the [Virtual Local Time](#page-18-1) is to be derived, then the StbM shall resume the fallback extrapolation of the [Local Instance of the Global Time](#page-16-1) of the Time

dAfter initialization the StbM shall maintain the Local Time of each Time Base autonomously via a hardware reference clock (referenced by [StbMLocalTimeClock](#page-247-1)).c

**Note:** While no Global Time Base value has yet been set/received ([GLOBAL\\_TIME\\_-](#page-194-2) [BASE](#page-194-2) bit is not yet set), the StbM shall maintain the Local Time of each Time Base (i.e., progress the time) starting at the value restored from [NvM](#page-15-5) or at value 0 (depending on

**Note:** Progressing the time means that the Virtual Local Time as part of the Main Time Tuple needs to be retrieved once the Global Time part of the Main Time Tuple was

• or Fallback [Virtual Local Time](#page-18-1) is available (i.e., [StbMFallbackTime-](#page-251-1)

48 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-47-3"></span>**[SWS\_StbM\_00610]**

an outage),

<span id="page-47-1"></span>**[SWS\_StbM\_00180]**

<span id="page-47-2"></span>**[SWS\_StbM\_00173]**

• E\_OK.

dFor Synchronized Time Bases if

[Clock](#page-251-1) is configured) and valid

then [StbM\\_GetCurrentTime](#page-128-4) shall return

*Status:* DRAFT

[Clock](#page-251-1) is configured)

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

Base according to [\[SWS\\_StbM\\_00606\]](#page-45-0).c

<span id="page-47-0"></span>**7.4 Synchronized Time Bases**

*Upstream requirements:* [RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00002](#page-23-1)

setting of [StbMStoreTimebaseNonVolatile](#page-236-1)).

either set to 0 or to the value restored from [NvM](#page-15-5).

*Upstream requirements:* [RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00014](#page-24-2)

• the Primary [Virtual Local Time](#page-18-1) is available and valid,

dFor a Synchronized or Pure Local Time Base if

• and the Primary [Virtual Local Time](#page-18-1) is not available

• and the current Time Tuple [TL; TV],

• and the User Data.

dFor Synchronized Time Bases if

<span id="page-48-0"></span>**[SWS\_StbM\_00434]**

<span id="page-48-1"></span>**[SWS\_StbM\_00436]**

<span id="page-48-2"></span>**[SWS\_StbM\_00608]**

*Status:* DRAFT

dFor Synchronized Time Bases If

[Clock](#page-251-1) is configured)

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

c

c

c

• and the current status of the Time Base timeBaseStatus,

*Upstream requirements:* [RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00014](#page-24-2)

• the Primary [Virtual Local Time](#page-18-1) is not available,

*Upstream requirements:* [RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00014](#page-24-2)

[TimeClock](#page-251-1) is configured) or not valid

StbM shall set the current Time Tuple [TL, TV] with

• TV set to the Primary [Virtual Local Time](#page-18-1)

• the Primary [Virtual Local Time](#page-18-1) is not available

• and the Fallback [Virtual Local Time](#page-18-1) is available,

then the StbM shall set the current Time Tuple [TL, TV] with

[Time](#page-16-1) calculated according to [\[SWS\\_StbM\\_00606\]](#page-45-0)

• TV set to the Fallback [Virtual Local Time](#page-18-1),

then [StbM\\_GetCurrentTime](#page-128-4) shall return E\_NOT\_OK.c

• and Fallback [Virtual Local Time](#page-18-1) is not configured (i.e., [StbMFallback-](#page-251-1)

dFor Synchronized Time Bases if the Primary [Virtual Local Time](#page-18-1) is available then

• and TL set to the corresponding [Local Instance of the Global Time](#page-16-1)

• and Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallbackTime-](#page-251-1)

• and TL set to the corresponding Fallback [Local Instance of the Global](#page-16-1)

49 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-49-0"></span>**7.4.1 Global Time Master**

ing Synchronized Time Base.

[Time](#page-133-5), respectively

<span id="page-49-2"></span>**[SWS\_StbM\_00579]**

*Status:* DRAFT

[Time](#page-133-5) by calling EthIf\_SetPhcTime.

*Upstream requirements:* [RS\\_TS\\_00010,](#page-23-5) [RS\\_TS\\_00002](#page-23-1)

[StbM\\_UpdateGlobalTime](#page-133-5), respectively

or [StbM\\_UpdateGlobalTime](#page-133-5) with locked interrupts.

*Upstream requirements:* [RS\\_TS\\_00010,](#page-23-5) [RS\\_TS\\_00002](#page-23-1)

dFor a Global Time Master of a Synchronized Time Bases,

dFor a Global Time Master of a Synchronized Time Bases,

if a [Disciplined HW Clock](#page-16-3) is not supported (i.e., [StbMDisciplinedClock](#page-250-1) is not

then the StbM shall update the [Main Time Tuple](#page-16-4) [TLMain, TVMain] of the correspond-

• TLMain to the value of the parameter [timeStamp](#page-132-4) of [StbM\\_SetGlobalTime](#page-132-3) or

• and TVMain to the value of the Primary [Virtual Local Time](#page-18-1) as sampled **immediately** after entering [StbM\\_SetGlobalTime](#page-132-3) or [StbM\\_UpdateGlobal-](#page-133-5)

**Note:** Sampling the Virtual Local Time **immediately** after entering [StbM\\_SetGlob](#page-132-3)[alTime](#page-132-3) or [StbM\\_UpdateGlobalTime](#page-133-5) improves the precision. In order to further improve precision it may be beneficial for applications to call [StbM\\_SetGlobalTime](#page-132-3)

if a [Disciplined HW Clock](#page-16-3) is supported ([StbMDisciplinedClock](#page-250-1) is config-

then the StbM shall adjust the value of the [Disciplined HW Clock](#page-16-3) to the value as set by parameter [timeStamp](#page-132-4) of [StbM\\_SetGlobalTime](#page-132-3) or [StbM\\_UpdateGlobal-](#page-133-5)

StbM shall set parameter timeStampPtr of EthIf\_SetPhcTime to the value of [timeStamp](#page-132-4) of [StbM\\_SetGlobalTime](#page-132-3) or [StbM\\_UpdateGlobalTime](#page-133-5), respectively.c

50 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

when [StbM\\_SetGlobalTime](#page-132-3) or [StbM\\_UpdateGlobalTime](#page-133-5) is called,

when [StbM\\_SetGlobalTime](#page-132-3) or [StbM\\_UpdateGlobalTime](#page-133-5) is called,

<span id="page-49-1"></span>**[SWS\_StbM\_00342]**

configured),

StbM shall set

c

ured),

dFor a Time Master of a Synchronized Time Base on invocation of [StbM\\_SetBus-](#page-157-4)[ProtocolParam](#page-157-4), the StbM shall forward the values provided in argument [proto-](#page-157-5)

• member [protocolType](#page-214-2) of argument [protocolParam](#page-157-5) is not set to [STBM\\_-](#page-213-2)

• and to be stored non-volatile (i.e., [StbMStoreTimebaseNonVolatile](#page-236-1) ==

the StbM shall cyclically, with a cycle interval of [StbMCyclicBackupInterval](#page-232-0), store

**Rationale:** By adding the offset value [StbMCyclicBackupInterval](#page-232-0) to the current time, when storing the backup value to [NvM](#page-15-5), it is ensured that the Global Time increases (strictly) monotonously even in the case of a reset, when the backup time is restored

[Figure](#page-51-0) [7.4](#page-51-0) illustrates the steps to update a Synchronized Time Base, when a new

51 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• current time of the Time Base + [StbMCyclicBackupInterval](#page-232-0).

The initial value of the backup time in the [NvM](#page-15-5) shall be set to 0.c

<span id="page-50-2"></span>**[SWS\_StbM\_00516]**

<span id="page-50-1"></span>**[SWS\_StbM\_00172]**

[STORAGE](#page-236-2))

from [NvM](#page-15-5).

<span id="page-50-0"></span>**7.4.2 Time Slave**

a backup time to [NvM](#page-15-5).

• for a Time Master

If

*Upstream requirements:* [RS\\_TS\\_20069](#page-27-2)

[TIMESYNC\\_ETHERNET](#page-213-2)

*Upstream requirements:* [RS\\_TS\\_00024](#page-24-3)

dFor each Synchronized Time Base configured

[colParam](#page-157-5) by calling EthTSyn\_SetProtocolParam.

[StbM\\_SetBusProtocolParam](#page-157-4) shall return E\_NOT\_OK.c

The StbM shall calculate the value of the backup time as:

Timesync message is received from a Time Master.

• the corresponding Time Base is not mapped to Ethernet or

<span id="page-51-0"></span>**Figure 7.4: Rx Time Tuple Processing Overview**

Once a new Time Tuple (denoted as [Rx Time Tuple](#page-17-6) [TGRx, TVRx]) is derived by the Timesync Module, the Timesync Module forwards this Time Tuple via [StbM\\_-](#page-136-1)

The following steps are also illustrated in the sequence diagrams [Figure](#page-220-1) [9.5](#page-220-1) and [Figure](#page-221-0) [9.6.](#page-221-0) Upon invocation of [StbM\\_BusSetGlobalTime](#page-136-1), the StbM records the current value of the [Virtual Local Time](#page-18-1) as TVSync and calculates two new Time Tuples:

• the [SyncLocal Time Tuple](#page-17-7) [TLSync, TVSync] which is the Time Tuple at that point in time (TVSync). The [SyncLocal Time Tuple](#page-17-7) does not consider the current update of the [Rx Time Tuple](#page-17-6) [TGRx, TVRx] (refer to chapter [7.4.2.1](#page-52-0) ["](#page-52-0)

Hence, the [SyncLocal Time Tuple](#page-17-7) is a **prediction of the Global Time** by the StbM at TVSync **based on 'previous' update of the Global Time** TGRx received

from the Global Time Master and the calculated rate and offset correction.

52 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• the [Updated Rx Time Tuple](#page-18-3) [TGURx, TVURx] which is calculated at the very same point in time as the [SyncLocal Time Tuple](#page-17-7), i.e., TVURx = TVSync. It is derived from the [Rx Time Tuple](#page-17-6) by considering the delay from the ingress of the SYNC message at TVRx until [StbM\\_BusSetGlobalTime](#page-136-1) is actually being called at TVSync. This delay TVSync - TVRx is denoted [SYNC Ingress Process](#page-17-8)[ing Delay](#page-17-8) (TSPD) (refer to chapter [7.4.2.2](#page-53-0) ["Calculation of the Updated Rx Time](#page-53-0)

[BusSetGlobalTime](#page-136-1) to the StbM for further processing.

[Calculation of the SyncLocal Time Tuple"](#page-52-0)).

[Tuple"](#page-53-0)).

The [SYNC Ingress Processing Delay](#page-17-8) needs to be rate corrected to improve the precision when calculating the [Updated Rx Time Tuple](#page-18-3) ([TGURx],

Hence, the [Updated Rx Time Tuple](#page-18-3) is **derived directly from the 'current', i.e., latest update of the Global Time** TGRx received from the Global Time Mas-

if StbM does not use a [Disciplined HW Clock](#page-16-3) to maintain the [Local Instance](#page-16-1) [of the Global Time](#page-16-1) (i.e., container [StbMDisciplinedClock](#page-250-1) is configured),

• by retrieving TVSync by calling [StbM\\_GetCurrentVirtualLocalTime](#page-130-5)

if StbM uses a [Disciplined HW Clock](#page-16-3) to maintain the [Local Instance of the](#page-16-1)

then the StbM shall retrieve the current [SyncLocal Time Tuple](#page-17-7) [TLSync, TVSync] from the underlying [Disciplined HW Clock](#page-16-3) according to [\[SWS\\_StbM\\_00574\]](#page-42-1) or

53 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[Global Time](#page-16-1) (i.e., container [StbMDisciplinedClock](#page-250-1) is configured),

then the StbM derive the [SyncLocal Time Tuple](#page-17-7) [TLSync, TVSync]

• and calculating TLSync according to [\[SWS\\_StbM\\_00355\]](#page-39-2).

TVURx].

<span id="page-52-1"></span>**[SWS\_StbM\_00438]**

<span id="page-52-2"></span>**[SWS\_StbM\_00573]**

*Status:* DRAFT

dFor a Synchronized Time Base,

[\[SWS\\_StbM\\_00575\]](#page-43-0)), respectively.c

dFor a Synchronized Time Base

<span id="page-52-0"></span>**7.4.2.1 Calculation of the SyncLocal Time Tuple**

*Upstream requirements:* [RS\\_TS\\_00007,](#page-23-6) [RS\\_TS\\_00009](#page-23-7)

*Upstream requirements:* [RS\\_TS\\_00007,](#page-23-6) [RS\\_TS\\_00009](#page-23-7)

when [StbM\\_BusSetGlobalTime](#page-136-1) is called,

when [StbM\\_BusSetGlobalTime](#page-136-1) is called,

ter.

c

<span id="page-53-0"></span>**7.4.2.2 Calculation of the Updated Rx Time Tuple**

*Upstream requirements:* [RS\\_TS\\_00007,](#page-23-6) [RS\\_TS\\_00009](#page-23-7)

then the StbM shall calculate TGURx of the [Updated Rx Time Tuple](#page-18-3) of a Synchro-

**–** TVRx as received via [StbM\\_BusSetGlobalTime](#page-136-1)

to [\[SWS\\_StbM\\_00576\]](#page-66-2) or [\[SWS\\_StbM\\_00577\]](#page-66-3)

**–** or as calculated according to [\[SWS\\_StbM\\_00361\]](#page-70-0)

to the [SYNC Ingress Processing Delay](#page-17-8)

the [SyncLocal Time Tuple](#page-17-7), i.e., at TVURx = TVSync

*Upstream requirements:* [RS\\_TS\\_00007,](#page-23-6) [RS\\_TS\\_00009](#page-23-7)

• calculate the [SYNC Ingress Processing Delay](#page-17-8) as time interval TSPD =

**–** TVSync as derived for the for the [SyncLocal Time Tuple](#page-17-7) according to

**–** either as received by the current [StbM\\_BusSetGlobalTime](#page-136-1) call according

• calculate TGURx by adding the rate corrected [SYNC Ingress Processing](#page-17-8) [Delay](#page-17-8) to the Global Time of the [Rx Time Tuple](#page-17-6) TGRx, i.e., TGURx = TLRx +

The StbM shall calculate the [Updated Rx Time Tuple](#page-18-3) at the same point in time as

• TVSync as derived by [\[SWS\\_StbM\\_00438\]](#page-52-1) or [\[SWS\\_StbM\\_00573\]](#page-52-2), respectively

dFor a Synchronized Time Base each invocation of [StbM\\_BusSetGlobalTime](#page-136-1) shall update the User Data of the Time Base with the data provided by input parameter

54 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

when [StbM\\_BusSetGlobalTime](#page-136-1) is called,

[\[SWS\\_StbM\\_00573\]](#page-52-2)

• apply the current rate correction rrc

<span id="page-53-3"></span>**[SWS\_StbM\_00529]**

dFor a Synchronized Time Base

nized Time Base as follows:

TVSync - TVRx with

rrc \* TSPD

<span id="page-53-1"></span>**7.4.2.3 General**

[userDataPtr](#page-136-5).c

<span id="page-53-2"></span>**[SWS\_StbM\_00179]**

With

c

dFor Synchronized Time Bases on invocation of [StbM\\_GetBusProtocolParam](#page-156-5), the StbM shall read the structure values referenced by argument [protocolParam](#page-157-6) by calling EthTSyn\_GetProtocolParam, if member [protocolType](#page-214-2) of argument [proto-](#page-157-6)

• member [protocolType](#page-214-2) of argument [protocolParam](#page-157-6) is not set to [STBM\\_-](#page-213-2)

A Pure Local Time Base will only locally be set and read. A Pure Local Time Base behaves like a Synchronized Time Base since it progresses in time, however it is not synchronized via Timesync modules. So, only a subset of APIs is supported by Pure

dAfter initialization the StbM shall maintain the Time of each Pure Local Time Base autonomously via a hardware reference clock (referenced by [StbMLocalTimeClock](#page-247-1)).c

**Note:** While no Time Base value has yet been set ([GLOBAL\\_TIME\\_BASE](#page-194-2) bit is not yet set), the StbM shall maintain the time value of each Pure Local Time Base (i.e.,

dFor Pure Local Time Bases [StbM\\_GetCurrentTime](#page-128-4) shall return the User Data as set by [StbM\\_SetGlobalTime](#page-132-3), [StbM\\_UpdateGlobalTime](#page-133-5) or [StbM\\_SetUser-](#page-135-4)

55 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-54-4"></span>**[SWS\_StbM\_00517]**

If

*Upstream requirements:* [RS\\_TS\\_20069](#page-27-2)

[TIMESYNC\\_ETHERNET](#page-213-2)

<span id="page-54-0"></span>**7.5 Pure Local Time Bases**

Local Time Base.

<span id="page-54-1"></span>**[SWS\_StbM\_00413]**

<span id="page-54-3"></span>**[SWS\_StbM\_00398]**

<span id="page-54-2"></span>**[SWS\_StbM\_00399]**

[Data](#page-135-4).c

[colParam](#page-157-6) is set to [STBM\\_TIMESYNC\\_ETHERNET](#page-213-2).

• the corresponding Time Base is not mapped to Ethernet or

[StbM\\_GetBusProtocolParam](#page-156-5) shall return E\_NOT\_OK.c

*Upstream requirements:* [RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00002](#page-23-1)

progress the time) starting at the value 0.

*Upstream requirements:* [RS\\_TS\\_00015](#page-24-4)

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

dFor Pure Local Time Bases the StbM shall

**–** the [GLOBAL\\_TIME\\_BASE](#page-194-2) bit (according to [\[SWS\\_StbM\\_00571\]](#page-55-2) and

**–** and the [RATE\\_CORRECTED](#page-194-3) bit (according to [\[SWS\\_StbM\\_00570\]](#page-71-1),

• and keep all other bits of the Time Base status timeBaseStatus at their initial

dFor Pure Local Time Bases upon a valid invocation of [StbM\\_SetGlobalTime](#page-132-3) or [StbM\\_UpdateGlobalTime](#page-133-5) the StbM shall set the [GLOBAL\\_TIME\\_BASE](#page-194-2) bit of the

dFor Pure Local Time Bases if a clone request is processed, the StbM shall copy the [GLOBAL\\_TIME\\_BASE](#page-194-2) bit of the status of the Source Time Base to the [GLOBAL\\_-](#page-194-2)

**Note:** Refer to [\[SWS\\_StbM\\_00532\]](#page-82-0) and to [\[SWS\\_StbM\\_00530\]](#page-81-0) for when exactly a

**Note:** Assumption is, that APIs [StbM\\_SetGlobalTime](#page-132-3) or [StbM\\_UpdateGlobal-](#page-133-5)[Time](#page-133-5) are not used for Pure Local Time Bases, which are the destination of a clone request to avoid conflicting settings. With that, the [GLOBAL\\_TIME\\_BASE](#page-194-2) bit cannot be

dFor Synchronized and Pure Local Time Bases [StbM\\_GetTimeBaseStatus](#page-141-4) shall

**Note:** Pure Local Time Bases support only a limited set of status flags according to

56 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

return the status of the corresponding Time Base via [syncTimeBaseStatus](#page-141-5).c

status of the Time Base for the corresponding Time Base to 1.c

[TIME\\_BASE](#page-194-2) bit of the corresponding Destination Time Base.c

[DEFERRED](#page-201-4) and [IMMEDIATE](#page-202-2) clone request is processed.

*Upstream requirements:* [RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00021](#page-24-5)

• allow to change

state 0.

<span id="page-55-2"></span>**[SWS\_StbM\_00571]**

<span id="page-55-3"></span>**[SWS\_StbM\_00572]**

c

[\[SWS\\_StbM\\_00572\]](#page-55-3))

[\[SWS\\_StbM\\_00535\]](#page-84-0))

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

set to 1 independent of a clone request.

<span id="page-55-0"></span>**7.6 Synchronization State**

<span id="page-55-1"></span>**[SWS\_StbM\_00262]**

[\[SWS\\_StbM\\_00399\]](#page-54-2).

-

Time Leap Future present

 - 

 --

 - - 

 
-

[(TGURx - TLSync) > StbMTimeLeapFutureThreshold] /TimeLeapFutureClearCount = 1

[NOT ((TGURx - TLSync) > StbMTimeLeapFutureThreshold) AND (TimeLeapFutureClearCount < StbMClearTimeleapCount)] /TimeLeapFutureClearCount++

dOn a valid invocation of [StbM\\_SetGlobalTime](#page-132-3) and [StbM\\_UpdateGlobalTime](#page-133-5) the StbM shall set the [GLOBAL\\_TIME\\_BASE](#page-194-2) bit within timeBaseStatus of the corre-

Usually, a Time Slave starts its local Time Base from 0. So, after initialization the 1st check against [StbMTimeLeapFutureThreshold](#page-238-0) / [StbMTimeLeapPastThresh](#page-238-1)[old](#page-238-1) would most likely always fail and the [TIMELEAP\\_FUTURE](#page-194-4) / [TIMELEAP\\_PAST](#page-194-5) bit would be always set. To avoid this, threshold monitoring will start only after a first valid

The state machine below illustrates the detection for a time leap into the future. The behavior for a detection of a time leap into the past would look fully symmetrically.

Time Leap Future Detection enabled

**Figure 7.5: "Time Leap Future" Detection State Machine**

57 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[(TGURx - TLSync) > StbMTimeLeapFutureThreshold] /set TIMELEAP\_FUTURE bit; TimeLeapFutureClearCount = 1

[NOT ((TGURx - TLSync) > StbMTimeLeapFutureThreshold) AND (TimeLeapFutureClearCount == StbMClearTimeleapCount)] /reset TIMELEAP\_FUTURE bit

<span id="page-56-0"></span>**7.6.1 Global Time Master**

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

Time Base value has been received.

Time Leap Future Detection disabled

/reset TIMELEAP\_FUTURE bit

<span id="page-56-2"></span>**[SWS\_StbM\_00181]**

sponding Time Base.c

<span id="page-56-1"></span>**7.6.2 Time Slaves**

Time Leap Future not present

[StbMTimeLeapFutureThreshold > 0]

dFor Synchronized Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of [StbM\\_BusSetGlobalTime](#page-136-1) shall check, if the Global Time difference between the Updated Rx Time (i.e., the updated Time Base value) and the Synclocal Time (i.e., the current Time Base value) exceeds the configured threshold of [StbMTimeLeapFutureThreshold](#page-238-0), i.e., TGURx - TLSync > [StbMTimeLeap-](#page-238-0)[FutureThreshold](#page-238-0), if at least one Time Base value has been successfully received

In case the threshold is exceeded the StbM shall set the [TIMELEAP\\_FUTURE](#page-194-4) bit within

If the next [StbMClearTimeleapCount](#page-232-1) updates are within the threshold of [StbM-](#page-238-0)[TimeLeapFutureThreshold](#page-238-0) the StbM shall clear the [TIMELEAP\\_FUTURE](#page-194-4) bit within

dFor Synchronized Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of [StbM\\_BusSetGlobalTime](#page-136-1) shall check, if the Global Time difference between the Synclocal Time (i.e., the current Time Base value) and the Received Time (i.e., the updated Time Base value) exceeds the configured threshold of [StbMTimeLeapPastThreshold](#page-238-1), i.e., TLSync - TGURx > [StbMTimeLeapPast-](#page-238-1)[Threshold](#page-238-1), if at least one Time Base value has been successfully received before.

In case the threshold is exceeded the StbM shall set the [TIMELEAP\\_PAST](#page-194-5) bit within

If the next [StbMClearTimeleapCount](#page-232-1) updates are within the threshold of [StbM-](#page-238-1)[TimeLeapPastThreshold](#page-238-1) the StbM shall clear the [TIMELEAP\\_PAST](#page-194-5) bit within time

58 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• TLSync = Global Time part of the Synclocal Time Tuple

• TLSync = Global Time part of the Synclocal Time Tuple

• TGURx = Global Time part of the Updated Rx Time Tuple

• TGURx = Global Time part of the Updated Rx Time Tuple

<span id="page-57-0"></span>**[SWS\_StbM\_00182]**

before.

With:

With:

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

timeBaseStatus of the Time Base.

timeBaseStatus of the Time Base.

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

timeBaseStatus of the Time Base.

A threshold of 0 shall deactivate this check.c

BaseStatus of the Time Base.

<span id="page-57-1"></span>**[SWS\_StbM\_00305]**

A threshold of 0 shall deactivate this check.c

**Note:** After a longer timeout a time leap is likely to be detected (either [StbMTime-](#page-238-0)[LeapFutureThreshold](#page-238-0) or [StbMTimeLeapPastThreshold](#page-238-1) is exceeded), although the time drift was within the acceptable range. A time leap could also occur if a Time

Additional measures could be taken on application level to cope with those situations.

**Note:** If set, a [TIMELEAP\\_FUTURE](#page-194-4)/[TIMELEAP\\_PAST](#page-194-5) bit remains set while a timeout is active (i.e., while the [TIMEOUT](#page-194-6) bit is set) and also beyond, if [StbMClearTimeleap-](#page-232-1)[Count](#page-232-1) updates within the threshold of [StbMTimeLeapFutureThreshold](#page-238-0)/[StbM-](#page-238-1)

dFor Synchronized Time Bases for which the StbM is configured as Time Slave or Time Gateway [StbM\\_GetTimeLeap](#page-140-4)() shall return the Global Time difference between the Updated Rx Time and the Synclocal Time, i.e., TGURx - TLSync, which is calculated upon each, except the very first, valid invocation of [StbM\\_BusSetGlobalTime](#page-136-1) for the

If the calculated time difference exceeds the value range of the [timeJump](#page-140-5) parameter of [StbM\\_GetTimeLeap](#page-140-4) the returned time difference shall be limited to either the maximum negative or the maximum positive value of the type of [timeJump](#page-140-5) (refer to

[StbM\\_GetTimeLeap](#page-140-4) shall return E\_NOT\_OK until the second valid invocation of

dFor Synchronized Time Bases for which the StbM is configured as Time Slave or Time Gateway, the StbM shall observe the timeout [StbMSyncLossTimeout](#page-237-1). The timeout

If the timeout occurs, the StbM shall set the [TIMEOUT](#page-194-6) bit within timeBaseStatus of

59 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Slaves continues operating while a Time Master performs a restart.

[TimeLeapPastThreshold](#page-238-1) have not yet happened.

• TLSync = Global Time part of the Synclocal Time Tuple

• TGURx = Global Time part of the Updated Rx Time Tuple

[StbM\\_BusSetGlobalTime](#page-136-1) for the corresponding Time Base.c

shall be measured from last invocation of [StbM\\_BusSetGlobalTime](#page-136-1).

An invocation of [StbM\\_BusSetGlobalTime](#page-136-1) shall clear the [TIMEOUT](#page-194-6) bit.c

*Upstream requirements:* [RS\\_TS\\_00025,](#page-25-2) [RS\\_TS\\_00009](#page-23-7)

<span id="page-58-1"></span>**[SWS\_StbM\_00425]**

corresponding Time Base.

[StbM\\_TimeDiffType](#page-200-4)).

<span id="page-58-0"></span>**[SWS\_StbM\_00183]**

the Time Base.

With

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

<span id="page-59-4"></span>**[SWS\_StbM\_00540]**

<span id="page-59-3"></span>**[SWS\_StbM\_00187]**

<span id="page-59-1"></span>**[SWS\_StbM\_00184]**

[GlobalTime](#page-136-1).c

cleared.c

<span id="page-59-2"></span>**[SWS\_StbM\_00185]**

<span id="page-59-0"></span>**7.7 User Data**

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

c

*Upstream requirements:* [RS\\_TS\\_00025,](#page-25-2) [RS\\_TS\\_00009](#page-23-7)

• either based on the Virtual Local Time

• or by counting the main function calls

*Upstream requirements:* [RS\\_TS\\_00025,](#page-25-2) [RS\\_TS\\_00009](#page-23-7)

when a timeout occurs (refer to [\[SWS\\_StbM\\_00183\]](#page-58-0)).c

User Data are used for application specific purposes, e.g.

**–** regarding the quality of the underlying clock source

• for debugging purposes during integration

• and/or to characterize the Time Base, e.g.,

dThe StbM shall check for a timeout of a Time Base within [StbM\\_MainFunction](#page-163-6)

dFor Synchronized Time Bases for which the StbM is configured as Time Gateway, the StbM shall set the [SYNC\\_TO\\_GATEWAY](#page-194-7) bit within timeBaseStatus of the Time Base

dEvery invocation of [StbM\\_BusSetGlobalTime](#page-136-1) shall set the [SYNC\\_TO\\_GATEWAY](#page-194-7) bit within timeBaseStatus of the Time Base to the value of the [SYNC\\_TO\\_GATEWAY](#page-194-7) bit within [timeBaseStatus](#page-199-2) of the [timeTuplePtr](#page-136-6) argument passed to [StbM\\_BusSet-](#page-136-1)

dFor Synchronized Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of [StbM\\_BusSetGlobalTime](#page-136-1) shall set the [GLOBAL\\_-](#page-194-2) [TIME\\_BASE](#page-194-2) bit within timeBaseStatus of the Time Base. Once set, the bit is never

User Data is part of each Global Time Base. User Data are set by the system-wide Time Master of each Time Base and distributed as part of the Timesync messages.

60 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**–** or regarding the progress of time (e.g., if Global Time has been restored

Note, that the status information, if contained in the User Data, is from the Time Master's point of view, whereas the timeBaseStatus in the StbM ([StbM\\_TimeBaseSta](#page-194-8)[tusType](#page-194-8)) refers to the status of the Time Base from a Time Slave's point of view..

User Data consist of up to three bytes. Due to the frame format of various Timesync messages it is not possible to transmit all three bytes on every bus system. It is the responsibility of the system designer to only use those User Data bytes that can be

dAll functions that are setting User Data shall only set as many User Data bytes as defined within the [userDataLength](#page-202-3) element of the [StbM\\_UserDataType](#page-202-4) structure.

If [userDataLength](#page-202-3) is equal to 0, no User Data bytes shall be set. User Data bytes

This chapter describes the actions, which shall be performed during [StbM\\_Init](#page-127-4).

actual functionality of providing Global Time Bases to the customers.

Details of StbM initialization are considered implementation specific.

[StbM\\_Init](#page-127-4) shall establish the initial state of the module to prepare the module for the

Required basic software modules for the Synchronized Time-Base Manager must be available (running) before the Synchronized Time-Base Manager accesses them.

If StbM relies on the GPT driver, assumption is, that GPT is initialized by GPT driver before [StbM\\_Init](#page-127-4). [StbM\\_Init](#page-127-4) starts the GPT timer, which is selected by [StbMLo](#page-248-0)[calTimeHardware](#page-248-0) or [StbMFallbackTimeHardware](#page-253-0) and configured in GPT\_CH\_- MODE\_CONTINUOUS mode with GptChannelTickValueMax as target time. Timer overflows are counted by the notification function Gpt\_Notification\_<channel> for updating the Virtual Local Time. This timer is not stopped/reconfigured before ECU

61 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

from non-volatile memory after reset).

distributed inside the vehicle network.

*Upstream requirements:* [RS\\_TS\\_00015](#page-24-4)

that are not set shall remain at their previous value.c

<span id="page-60-2"></span>**[SWS\_StbM\_00381]**

<span id="page-60-0"></span>**7.8 Startup behavior**

<span id="page-60-1"></span>**7.8.1 Preconditions**

shutdown.

dOn invocation of [StbM\\_Init](#page-127-4) each configured Time Base (refer to [StbMSynchro](#page-230-1)[nizedTimeBase](#page-230-1)) shall be initialized with zero and its synchronization status time

dFor each Time Base the StbM shall initialize the corresponding event status Noti-

dFor each Time Base the StbM shall initialize the corresponding update counter time

• and to be stored non-volatile (i.e., [StbMStoreTimebaseNonVolatile](#page-236-1) ==

the StbM shall load the stored backup time from [NvM](#page-15-5) (refer to [\[SWS\\_StbM\\_00172\]](#page-50-1)

Immediately after loading the stored backup time from [NvM](#page-15-5), the StbM shall store a new backup time (= loaded (old) backup time + [StbMCyclicBackupInterval](#page-232-0))

**Note:** The further details on the [NvM](#page-15-5) handling are intentionally left open. The imple-

62 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

In case the restorage is not successful, the Time Base shall start with zero.c

<span id="page-61-0"></span>**7.8.2 Initialization**

<span id="page-61-1"></span>**[SWS\_StbM\_00170]**

<span id="page-61-4"></span>**[SWS\_StbM\_00345]**

<span id="page-61-3"></span>**[SWS\_StbM\_00344]**

<span id="page-61-2"></span>**[SWS\_StbM\_00171]**

[STORAGE](#page-236-2)),

to [NvM](#page-15-5).

and [\[SWS\\_StbM\\_00555\]](#page-62-3)).

ficationEvents with 0.c

*Upstream requirements:* [RS\\_TS\\_00003](#page-23-8)

*Upstream requirements:* [RS\\_TS\\_00016](#page-24-6)

*Upstream requirements:* [RS\\_TS\\_00011](#page-24-7)

*Upstream requirements:* [RS\\_TS\\_00004](#page-23-9)

• for a Global Time Master

menter could choose e.g. between

Also, block restore could be

• via callback

• the ReadAll/WriteAll functionality from [NvM](#page-15-5)

• or explicit [NvM](#page-15-5)-Block configuration and synchronization

dFor each Synchronized Time Base configured

BaseUpdateCounter with 0.c

BaseStatus shall be set to 0.c

• or via constant.

*Status:* DRAFT

the backup time read from [NvM](#page-15-5).

of the [Disciplined HW Clock](#page-16-3) to 0.c

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Upstream requirements:* [RS\\_TS\\_00015](#page-24-4)

<span id="page-62-0"></span>**7.9 Shutdown behavior**

*Upstream requirements:* [RS\\_TS\\_00024](#page-24-3)

Elements of the measurement recording tables with zero.c

*Upstream requirements:* [RS\\_TS\\_00004](#page-23-9)

• configured as a Global Time Master

• and to be stored non-volatile (i.e., [StbMStoreTimebaseNonVolatile](#page-236-1) ==

• and using a [Disciplined HW Clock](#page-16-3) (i.e., [StbMDisciplinedClock](#page-250-1) is con-

when the stored backup time has been successfully loaded from [NvM](#page-15-5), then the StbM shall call EthIf\_SetPhcTime to set the value of the [Disciplined HW Clock](#page-16-3) to

If loading from [NvM](#page-15-5) fails, then the StbM shall call EthIf\_SetPhcTime to set the value

dIf [StbMTimeRecordingSupport](#page-228-0) is set to TRUE, the StbM shall initialize all Block

**Note:** For details on the measurement recording tables (Synchronized Time Base Record Table) refer to chapter [7.15.2](#page-95-2) ["Global Time Precision Measurement Sup-](#page-95-2)

dFor each Time Base the StbM shall initialize all of the corresponding User Data bytes

63 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

dUpon a graceful shutdown, for each Synchronized Time Base configured

dFor each Synchronized Time Base

<span id="page-62-1"></span>**[SWS\_StbM\_00578]**

[STORAGE](#page-236-2))

figured),

<span id="page-62-4"></span>**[SWS\_StbM\_00306]**

<span id="page-62-2"></span>**[SWS\_StbM\_00427]**

<span id="page-62-3"></span>**[SWS\_StbM\_00555]**

[port"](#page-95-2)

with 0.c

• and to be stored non-volatile (i.e., [StbMStoreTimebaseNonVolatile](#page-236-1) ==

All Timesync Modules are working independently of the StbM regarding the handling of the bus-specific Time Synchronization protocol (i.e., autonomous transmission of

Nevertheless it is necessary, that the StbM provides an interface, based on a time-BaseUpdateCounter, to allow the Timesync Modules to detect, if a Time Base has been updated or not and thus may perform an immediate transmission of Timesync

[StbM\\_GetTimeBaseUpdateCounter](#page-147-4) allows the Timesync Modules to detect, whether a Time Base should be transmitted immediately in the subsequent <Bus>

d[StbM\\_GetTimeBaseUpdateCounter](#page-147-4) shall return the value of the timeBaseUp-

dFor Synchronized Time Bases, the timeBaseUpdateCounter of a Time Base shall

64 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

the StbM shall store the following value as backup time to [NvM](#page-15-5):

• for a Time Master

• current time of the Time Base

Timesync messages on the bus).

TSyn\_MainFunction cycle.

*Upstream requirements:* [RS\\_TS\\_00011](#page-24-7)

*Upstream requirements:* [RS\\_TS\\_00011](#page-24-7)

*Upstream requirements:* [RS\\_TS\\_00011](#page-24-7)

• [StbM\\_BusSetGlobalTime](#page-136-1),

• [StbM\\_SetGlobalTime](#page-132-3),

have the value range 0 to 255.c

<span id="page-63-3"></span>**[SWS\_StbM\_00414]**

<span id="page-63-2"></span>**[SWS\_StbM\_00351]**

<span id="page-63-1"></span>**[SWS\_StbM\_00350]**

<span id="page-63-0"></span>**7.10 Immediate Time Synchronization**

messages, e.g. to speed up re-synchronization.

dateCounter of the corresponding Time Base.c

dFor Synchronized Time Bases on a valid invocation of

• or [StbM\\_TriggerTimeTransmission](#page-146-4),

[STORAGE](#page-236-2)),

c

the StbM shall increment the timeBaseUpdateCounter of the corresponding Time

**Note:** [StbM\\_UpdateGlobalTime](#page-133-5) can be used instead of [StbM\\_SetGlobalTime](#page-132-3), if the StbM shall not increment the timeBaseUpdateCounter of the corresponding

The Synchronized Time-Base Manager provides the ability for Time Slaves to perform

• Rate Correction (refer to chapters [7.11.1](#page-64-1) ["Rate Correction Measurement \(for](#page-64-1) [Time Slaves\)"](#page-64-1) and [7.11.2](#page-72-0) ["Rate and Offset Correction \(for Time Slaves\)"](#page-72-0)) and

• Rate Correction (refer to chapter [7.11.3](#page-77-0) ["Time Extrapolation and Rate Correction](#page-77-0)

If a rate deviation between the Primary [Virtual Local Time](#page-18-1) (TVPrimary) and the current Global Time from the Time Master is detected, [Rate Correction](#page-17-3) is applied

If an offset between the rate corrected Primary [Virtual Local Time](#page-18-1) and the current current Global Time from the Time Masterer is detected, [Offset Correction](#page-17-9)

Rate Correction Measurement determines the rate ratio between the [Virtual Local](#page-18-1)

• by the StbM itself (refer to chapter [7.11.1.2](#page-66-0) ["Rate Measurement by StbM"](#page-66-0))or

65 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• by the underlying TimeSync module (refer to chapter [7.11.1.1](#page-65-0) ["Rate Measure-](#page-65-0)

Rate and Offset Correction can be configured individually for each Time Base.

<span id="page-64-1"></span>**7.11.1 Rate Correction Measurement (for Time Slaves)**

The rate correction measurement can be done

[ment by Timesync Module"](#page-65-0))

At 255 the timeBaseUpdateCounter shall wrap around to 0.c

Base by 1 (one).

Time Base.

<span id="page-64-0"></span>**7.11 Time Correction**

of their Time Base(s).

of their Time Base(s).

to reduce said rate deviation.

is applied to reduce said offset.

[Time](#page-18-1) and the [Global Time](#page-16-2).

[for Global Time Masters"](#page-77-0))

• Offset Correction (refer to chapter [7.11.2\)](#page-72-0)

For Global Time Masters the StbM provides the ability to perform

The measured rate correction factor rrc is used by the StbM to correct the Time Base's time whenever it is determined (e.g., in the scope of [StbM\\_GetCurrentTime](#page-128-4), refer to

**Note:** Applying rate correction is inaccurate for short intervals (and for small rate devi-

<span id="page-65-1"></span>**Figure 7.6: Rate Correction**

66 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Currently only the Timesync module EthTSyn supports a rate measurement.

<span id="page-65-0"></span>**7.11.1.1 Rate Measurement by Timesync Module**

[Figure](#page-65-1) [7.6\)](#page-65-1).

ation values).

• for a Synchronized Time Base [StbMRateSource](#page-245-0) is configured to [RATE\\_-](#page-245-1) [SOURCE\\_TIMESYNC\\_MODULE](#page-245-1), i.e., the rate is provided by the Timesync module

• and [measureDataPtr](#page-136-7)->[rateDeviation](#page-125-4)->rateDeviationStatus is

• for a Synchronized Time Base [StbMRateSource](#page-245-0) is configured to [RATE\\_-](#page-245-1) [SOURCE\\_TIMESYNC\\_MODULE](#page-245-1), i.e., the rate is provided by the Timesync module

• and [measureDataPtr](#page-136-7)->[rateDeviation](#page-125-4).rateDeviationStatus is

• ignore the value of parameter [measureDataPtr](#page-136-7)->[rateDeviation](#page-125-4).rateDe-

• [StbMRateSource](#page-245-0) is configured to [RATE\\_SOURCE\\_STBM](#page-245-2), i.e., the rate is pro-

• the measurement duration [StbMRateCorrectionMeasurementDuration](#page-243-0) is

67 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

ETH\_RATE\_NOT\_AVAILABLE or ETH\_RATE\_INVALID,

when [StbM\\_BusSetGlobalTime](#page-136-1) is called, then the StbM shall

when [StbM\\_BusSetGlobalTime](#page-136-1) is called, then the StbM shall set the rate correction rrc to the value of parameter ([measureDataPtr](#page-136-7) ->[rateDeviation](#page-125-4).rateDevi-

<span id="page-66-2"></span>**[SWS\_StbM\_00576]**

dIf

dIf

c

*Status:* DRAFT

ETH\_RATE\_OK,

ationValue / 2<sup>41</sup>) + 1.c

*Status:* DRAFT

viationValue

<span id="page-66-1"></span>**[SWS\_StbM\_00377]**

dIf for a Time Base

• and not change the rate correction rrc

<span id="page-66-0"></span>**7.11.1.2 Rate Measurement by StbM**

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

vided by the StbM and

greater than 0,

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

<span id="page-66-3"></span>**[SWS\_StbM\_00577]**

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

the StbM itself shall measure the Rate Correction value and use the measured value

dFor Rate Correction measurements, the StbM shall evaluate the [TIMELEAP\\_FUTURE](#page-194-4) and [TIMELEAP\\_PAST](#page-194-5) flags during measurements. The StbM shall discard the mea-

dFor Rate Correction measurements, the StbM shall evaluate state changes of the [SYNC\\_TO\\_GATEWAY](#page-194-7) flag during measurements. The StbM shall discard the measure-

rrc for Rate Correction.c

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

surement, if any of these flags is set.c

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

at the start of a measurement.

ment.c

dFor Rate Correction, the StbM shall evaluate,

• the [TIMELEAP\\_FUTURE](#page-194-4)/ [TIMELEAP\\_PAST](#page-194-5) flags

• the [FALLBACK\\_TIME\\_EXTRAPOLATION](#page-195-2) flag

• the [TIME\\_PROGRESSION\\_INCONSISTENCY](#page-195-3) flag and

dFor Rate Correction measurements, the StbM shall evaluate

• the [TIME\\_PROGRESSION\\_INCONSISTENCY](#page-195-3) flag and

If any of these flags is set, then the StbM shall discard the measurement.c

If any of these flags is set, then the StbM shall not start a Rate Correction measure-

68 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• the [FALLBACK\\_TIME\\_EXTRAPOLATION](#page-195-2) flag

ment if the flag state changes.c

• the [TIMEOUT](#page-194-6) flag and

<span id="page-67-3"></span>**[SWS\_StbM\_00376]**

<span id="page-67-2"></span>**[SWS\_StbM\_00375]**

<span id="page-67-1"></span>**[SWS\_StbM\_00374]**

during measurements.

<span id="page-67-0"></span>**[SWS\_StbM\_00373]**

dUnless Rate Correction is disabled [\[SWS\\_StbM\\_00377\]](#page-66-1), the StbM shall perform Rate Correction measurements to determine the rate deviation of each configured Time

dThe StbM shall perform Rate Correction measurements continuously. The end of a

The start and end of measurements are always triggered by and aligned to the recep-

**Figure 7.7: Visualization of two parallel measurements**

dDuring runtime the StbM shall determine the timespan of a Rate Correction measure-

**Note:** Simply counting [StbM\\_BusSetGlobalTime](#page-136-1) calls (caused by incoming Timesync messages) and deriving the timespan, which has passed from the cycle time, may lead to incorrect results, because the Timesync cycle time is allowed to vary.

The Global Time is only suitable as a time reference for determining the timespan of a Rate Correction measurement, if time leap detection is configured appropriately -

69 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

otherwise time leaps may shorten or lengthen the time interval unacceptably.

• by counting invocations of the main function [StbM\\_MainFunction](#page-163-6)

<span id="page-68-2"></span>**[SWS\_StbM\_00372]**

<span id="page-68-1"></span>**[SWS\_StbM\_00371]**

<span id="page-68-0"></span>**[SWS\_StbM\_00370]**

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

ment on the basis of the Virtual Local Time.c

Instead the timespan should be determined either

• based on the Virtual Local Time or

Base.c

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

measurement marks the start of the next measurement.

tion of time values for Synchronized Time Bases.c

In the latter case, when determining the number of invocations based on [StbMMain-](#page-228-1)[FunctionPeriod](#page-228-1) and [StbMRateCorrectionMeasurementDuration](#page-243-0), it has to be ensured, that the resulting timespan is not shorter than [StbMRateCorrectionMea-](#page-243-0)

**Note:** For implementation details of the timespan measurement refer to Note after

dThe StbM shall perform as many simultaneous Rate Correction measurements as configured by parameter [StbMRateCorrectionsPerMeasurementDuration](#page-244-0) for

dSimultaneous Rate Correction measurements shall be started with a defined offset

**Note:** If a Rate Correction measurement start is delayed e.g. due to a late reception of time values for Synchronized Time Bases (refer also to [\[SWS\\_StbM\\_00371\]](#page-68-1)) such, that it would coincide with the start of a later simultaneous Rate Correction measurement, then the delayed measurement should be discarded and only the most recent one should be started. That is, only one of the simultaneous measurements is started at

**Note:** The implementation can, e.g., be realized by storing the relevant time snapshots in chained lists. Alternatively, measurements can be seen as objects, which store their

dAt the start of a Rate Correction measurement, the StbM shall store the Updated Rx Time Tuple. The elements of the stored Time Tuple have the following denotation:

70 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• to<sup>n</sup> = n \* ([StbMRateCorrectionMeasurementDuration](#page-243-0) / [StbMRateCor-](#page-244-0)

(ton) to yield Rate Corrections evenly distributed over the measurement duration:

[surementDuration](#page-243-0).

[\[SWS\\_StbM\\_00370\]](#page-68-0).

<span id="page-69-2"></span>**[SWS\_StbM\_00368]**

<span id="page-69-1"></span>**[SWS\_StbM\_00367]**

<span id="page-69-0"></span>**[SWS\_StbM\_00366]**

with

c

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

[rectionsPerMeasurementDuration](#page-244-0))

• n: zero-based index of the current measurement

any reception of time values for Synchronized Time Bases.

• TGStart - Global Time part of the Updated Rx Time Tuple

• TVStart - Virtual Local Time part of the Updated Rx Time Tuple

relevant data and can be used independently.

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

each configured Time Base.c

**Note:** This is equivalent to an atomic Time Tuple assigment: [TGStart;TVStart] =

dAt the end of the Rate Correction measurement, the StbM shall store the Updated Rx Time Tuple. The elements of the stored Time Tuple have the following denotation:

**Note:** This is equivalent to an atomic Time Tuple assigment: [TGStop;TVStop] =

dAt the end of a Rate Correction measurement, the StbM shall calculate the resulting

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

dThe StbM shall use the same value for the rate correction rrc until a new valid (refer to

**Note:** A newly calculated Rate Correction rrc is only applied to following time calcula-

71 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

T GStop − T GStart T VStop − T VStart

• TGStop - Global Time part of the Updated Rx Time Tuple

correction rate (rrc) for Synchronized Time Bases as shown:

rrc =

• TVStop - Virtual Local Time part of the Updated Rx Time Tuple

c

c

c

rrc.

tions.

[TGRx;TVRx]

<span id="page-70-0"></span>**[SWS\_StbM\_00361]**

<span id="page-70-1"></span>**[SWS\_StbM\_00362]**

[TGRx;TVRx]

<span id="page-70-2"></span>**[SWS\_StbM\_00364]**

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

[\[SWS\\_StbM\\_00569\]](#page-71-0)) value has been calculated.c

AUTOSAR CP R24-11

(7.3)

dFor Synchronized Time Bases the StbM shall calculate the rate deviation rDev as rrc

dFor Synchronized Time Bases and if [StbMIsSystemWideGlobalTimeMaster](#page-233-0) is set to False, the StbM shall return on invocation of [StbM\\_GetRateDeviation](#page-138-4) the

If no rate deviation has been calculated, [StbM\\_GetRateDeviation](#page-138-4) shall return E\_-

dFor a Synchronized Time Base the StbM shall use rrc = 1, if a valid correction rate (rrc) has not yet been calculated or is not being calculated (refer [\[SWS\\_StbM\\_00377\]](#page-66-1)) but

then the StbM shall check if the absolute value of the calculated rate deviation exceeds

If the threshold is exceeded, then the StbM shall set the [RATE\\_EXCEEDED](#page-194-9) bit within timeBaseStatus of the Time Base and shall consider the calculated rate deviation

If the threshold is not exceeded, then the StbM shall clear the [RATE\\_EXCEEDED](#page-194-9) bit

dIf a valid (refer to [\[SWS\\_StbM\\_00569\]](#page-71-0)) rate correction value has been calculated for a Time Base, then the StbM shall set the bit [RATE\\_CORRECTED](#page-194-3) within timeBaseS-

72 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

rate deviation rDev, which has been calculated for that Time Base.

• [StbMIsSystemWideGlobalTimeMaster](#page-233-0) is set to False

• and [StbMRateCorrectionThreshold](#page-244-1) is greater than 0,

the configured value of [StbMRateCorrectionThreshold](#page-244-1).

<span id="page-71-4"></span>**[SWS\_StbM\_00527]**

<span id="page-71-2"></span>**[SWS\_StbM\_00397]**

<span id="page-71-3"></span>**[SWS\_StbM\_00412]**

shall be applied.c

as not valid.

<span id="page-71-1"></span>**[SWS\_StbM\_00570]**

<span id="page-71-0"></span>**[SWS\_StbM\_00569]**

-1.c

NOT\_OK.c

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

within timeBaseStatus of the Time Base.c

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

tatus of the Time Base to 1.c

dFor Synchronized Time Bases if

**Note:** Only [StbM\\_Init](#page-127-4) will reset the bit [RATE\\_CORRECTED](#page-194-3), i.e., once set, the flag

The Time Slave of a Synchronized Time Base adjusts its [Local Instance of the](#page-16-1) [Global Time](#page-16-1) to the Global Time as provided by a Time Master. For doing so, the

• eliminate the difference between the frequency of the local clock and the fre-

• eliminate the [Time Offset](#page-17-4) oSyncDiff between the [Updated Rx Time Tuple](#page-18-3) [\(](#page-15-6)

• eliminates rDev by applying the rate correction factor rrc as derived in chapter

i.e., it jumps by the [Time Offset](#page-17-4) oSyncDiff (refer to [Figure](#page-222-0) [9.7\)](#page-222-0).

[MOffsetCorrectionAdaptionInterval](#page-242-0), refer to [Figure](#page-222-0) [9.7\)](#page-222-0).

dWhen [StbM\\_BusSetGlobalTime](#page-136-1) is called and if it is not the the very first call of [StbM\\_BusSetGlobalTime](#page-136-1), then the StbM shall calculate [Time Offset](#page-17-4) oSyncDiff be-

For Synchronized Time Bases [Rate Correction](#page-17-3) and [Offset Correction by](#page-17-1) [Rate Adaption](#page-17-1) is only supported if [Rate Correction](#page-17-3) is enabled. If not enabled,

73 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

tween the Updated Received Time and the Synclocal Time as

StbM will only do [Offset Correction by Jump](#page-17-11).

**–** ["Offset Correction by Jump"](#page-73-0): the time of the [Local Instance of the](#page-16-1) [Global Time](#page-16-1) (TL) 'jumps' to the value of the Updated Rx Time ([TG](#page-15-6)URx),

**–** ["Offset Correction by Rate Adaption"](#page-74-0): the applied [Rate Correction](#page-17-3) rrc is adapted by an additional rate offset roc such that the existing [Time Offset](#page-17-4) oSyncDiff is steadily reduced to zero within a configured time span denoted as [Offset Correction Adaption Interval](#page-17-10) (as configured by [Stb-](#page-242-0)

quency of the clock of the Time Master, referred to as rate deviation rDev

[TG](#page-15-6)Rx) and the Global Time of the [SyncLocal Time Tuple](#page-17-7) ([TL](#page-15-7)Sync)

while interpolating the [Local Instance of the Global Time](#page-16-1).

• and eliminates the time offset oSyncDiff in two alternative ways:

remains set until a reset of the StbM.

This chapter specifies how the StbM

[Section](#page-64-0) [7.11](#page-64-0)

<span id="page-72-1"></span>**[SWS\_StbM\_00359]**

c

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

• oSyncDiff = TGURx - TLSync

StbM has to

<span id="page-72-0"></span>**7.11.2 Rate and Offset Correction (for Time Slaves)**

<span id="page-73-0"></span>**7.11.2.1 Offset Correction by Jump**

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

**–** set value ooc = oSyncDiff

by Rate Adaption can be switched on or off.

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

**–** set value ooc = oSyncDiff

**–** and with that set r = rrc.

**–** set roc = 0

dFor Synchronized Time Bases

when a [Time Offset](#page-17-4) oSyncDiff is calculated according to [\[SWS\\_StbM\\_00359\]](#page-72-1),

• apply an [Offset Correction by Jump](#page-17-11), i.e.,

• and apply no [Rate Correction](#page-17-3), i.e., set r = 1.

• [Rate Correction](#page-17-3) is disabled, i.e., [StbMRateSource](#page-245-0) is not configured

**–** and update the [Main Time Tuple](#page-16-4) to the [Updated Rx Time Tuple](#page-18-3)

For Synchronized Time Base, which have Rate Correction enabled, Offset Correction

when a [Time Offset](#page-17-4) oSyncDiff is calculated according to [\[SWS\\_StbM\\_00359\]](#page-72-1),

• [Rate Correction](#page-17-3) is enabled, i.e., [StbMRateSource](#page-245-0) is configured

**–** and update the [Main Time Tuple](#page-16-4) to the [Updated Rx Time Tuple](#page-18-3)

74 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• and [StbMOffsetCorrectionJumpThreshold](#page-243-1) is set to 0

• and apply no [Offset Correction by Rate Adaption](#page-17-1), i.e.,

• apply an [Offset Correction by Jump](#page-17-11), i.e.,

<span id="page-73-2"></span>**[SWS\_StbM\_00588]**

then the StbM shall

<span id="page-73-1"></span>**[SWS\_StbM\_00400]**

then the StbM shall

if

c

and if

*Status:* DRAFT

dFor Synchronized Time Bases

If the [Time Offset](#page-17-4) is too big to be smoothly reduced to zero within a configured time

when a [Time Offset](#page-17-4) oSyncDiff is calculated according to [\[SWS\\_StbM\\_00359\]](#page-72-1)

• [Rate Correction](#page-17-3) is enabled, i.e., [StbMRateSource](#page-245-0) is configured

• and apply no [Offset Correction by Rate Adaption](#page-17-1), i.e.,

when a [Time Offset](#page-17-4) oSyncDiff is calculated according to [\[SWS\\_StbM\\_00359\]](#page-72-1),

• [Rate Correction](#page-17-3) is enabled, i.e., [StbMRateSource](#page-245-0) is configured

• and absolute value abs(oSyncDiff) is less than [StbMOffsetCorrection-](#page-243-1)

75 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• and absolute value abs(oSyncDiff) is equal or greater than [StbMOffsetCorrec-](#page-243-1)

**–** and update the [Main Time Tuple](#page-16-4) to the [Updated Rx Time Tuple](#page-18-3)

span, the StbM will do a [Offset Correction by Jump](#page-17-11).

• apply an [Offset Correction by Jump](#page-17-11), i.e.,

c

and if

c

and if

<span id="page-74-2"></span>**[SWS\_StbM\_00440]**

then the StbM shall

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

dFor Synchronized Time Bases

[tionJumpThreshold](#page-243-1),

**–** set roc = 0

<span id="page-74-1"></span>**[SWS\_StbM\_00356]**

dFor Synchronized Time Bases

[JumpThreshold](#page-243-1),

**–** set value ooc = oSyncDiff

**–** and with that set r = rrc

<span id="page-74-0"></span>**7.11.2.2 Offset Correction by Rate Adaption**

*Upstream requirements:* [RS\\_TS\\_00018,](#page-24-1) [RS\\_TS\\_00019](#page-24-8)

then the StbM shall

<span id="page-75-0"></span>**[SWS\_StbM\_00353]**

[tion](#page-17-1).

c

[val](#page-242-0)

c

**–** set value ooc = 0

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

[\[SWS\\_StbM\\_00356\]](#page-74-1) for start condition),

dFor a Synchronized Time Base

then the StbM shall in that order:

• start the [Offset Correction Adaption Interval](#page-17-10)

• update the [Applied Rate](#page-16-8) r accordingly, i.e., r = rrc + roc

• and apply no [Offset Correction by Jump](#page-17-11), i.e.,

roc = oSyncDiff / [StbMOffsetCorrectionAdaptionInterval](#page-242-0),

• calculate a new value for the [Offset Correction by Rate Adaption](#page-17-1) as

**–** and update the [Main Time Tuple](#page-16-4) to the [SyncLocal Time Tuple](#page-17-7)

if StbM does not use a [Disciplined HW Clock](#page-16-3) to maintain the [Local Instance](#page-16-1)

and when the [Offset Correction Adaption Interval](#page-17-10) expires (refer to

2. update the [Main Time Tuple](#page-16-4) [TLMain, TVMain] in an atomic sequence as:

• TVMain = TVMain + [StbMOffsetCorrectionAdaptionInterval](#page-242-0)

• and TLMain = TLMain + r \* [StbMOffsetCorrectionAdaptionInterval](#page-242-0)

3. and set roc = 0, i.e., no longer apply an [Offset Correction by Rate Adap-](#page-17-1)

**Note:** This assumes no update of the [Main Time Tuple](#page-16-4) has occured due to e.g. another Sync/FollowUp message pair being processed by the TimeSync module.

**Note:** "atomic sequence" means, that the two members of the Time Tuple need to be updated by an atomic, i.e., non-interruptable, operation, such that it remains consistent.

**Note:** If [Local Instance of the Global Time](#page-16-1) TL is not derived from a disciplined HW clock the StbM needs to update the [Main Time Tuple](#page-16-4) according to [\[SWS\\_StbM\\_00353\]](#page-75-0) after expiration of [StbMOffsetCorrectionAdaptionInter-](#page-242-0)

76 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[of the Global Time](#page-16-1) (container [StbMDisciplinedClock](#page-250-1) not configured),

1. use r as derived by [\[SWS\\_StbM\\_00356\]](#page-74-1), i.e., r = rrc + roc

• either in the next [StbM\\_GetCurrentTime](#page-128-4) (i.e., [StbM\\_GetCurrentTime](#page-128-4) will calculate first a new [Main Time Tuple](#page-16-4) and then based on that the Time Tuple

If [Local Instance of the Global Time](#page-16-1) TL is derived from a [Disciplined](#page-16-3) [HW Clock](#page-16-3) the StbM needs to update that HW clock immediately once a new r has

dIf StbM uses a [Disciplined HW Clock](#page-16-3) to maintain the [Local Instance of](#page-16-1)

and when the [Offset Correction Adaption Interval](#page-17-10) expires (refer to

then the StbM shall and no longer apply an [Offset Correction by Rate Adap-](#page-17-1)

dIf StbM uses a [Disciplined HW Clock](#page-16-3) to maintain the [Local Instance of](#page-16-1)

• **–** a new [Rx Time Tuple](#page-17-6) ([TG](#page-15-4)Rx) via [StbM\\_BusSetGlobalTime](#page-136-1) has been

**–** or the [Offset Correction Adaption Interval](#page-17-10) has expired

then the StbM shall update the [Disciplined HW Clock](#page-16-3) by calling EthIf\_SetPhc-

77 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• parameter rateDeviation of EthIf\_SetPhcCorrection set to [r](#page-15-8) - 1

**–** a new [Applied Rate](#page-16-8) r (if [Rate Correction](#page-17-3) is enabled)

**–** and a new [Offset Correction](#page-17-9) ooc

been set after [Offset Correction Adaption Interval](#page-17-10) has expired.

[the Global Time](#page-16-1) (container [StbMDisciplinedClock](#page-250-1) configured),

[tion](#page-17-1), i.e., set roc = 0, and with that update the [Applied Rate](#page-16-8) r = rrcc

[the Global Time](#page-16-1) (container [StbMDisciplinedClock](#page-250-1) configured),

Imprecisions arising from using Rate Adaption have to be considered by the user.

[TL, TV])

<span id="page-76-1"></span>**[SWS\_StbM\_00587]**

<span id="page-76-0"></span>**[SWS\_StbM\_00586]**

when

• and

*Status:* DRAFT

received

are calculated

Correction with

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

[\[SWS\\_StbM\\_00356\]](#page-74-1) for start condition),

• or in the next Main Function

depending on which of the two events occurs first.

• and parameter offset of EthIf\_SetPhcCorrection set to [o](#page-15-9)oc

<span id="page-77-0"></span>**7.11.3 Time Extrapolation and Rate Correction for Global Time Masters**

dating the rate and offset at the same time.

Offset Correction is not supported by Global Time Masters

and Pure Local Time Bases.

time sources (e.g., GPS).

[Time](#page-16-1) (TL) for a Time Base

ported.

<span id="page-77-1"></span>**[SWS\_StbM\_00424]**

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

[Time](#page-128-4)).

= rrc.c

**Note:** It is assumed, that the [r](#page-15-8) and [o](#page-15-9)oc change simultaneaously and that the StbM will call EthIf\_SetPhcCorrection only once within [StbM\\_BusSetGlobalTime](#page-136-1) up-

Rate correction in Global Time Masters can be applied to Synchronized Time Bases

Use cases are setting the rate of a Pure Local Time Base to the rate of a received Synchronized Time Base or adjusting the rate of Synchronized Time Bases to external

Rate correction is applied by setting a correction factor which the StbM uses to correct the Time Base's time whenever it is read (e.g., in the scope of [StbM\\_GetCurrent-](#page-128-4)

As a Global Time Master the StbM derives the [Local Instance of the Global](#page-16-1)

[\[SWS\\_StbM\\_00355\]](#page-39-2), if no [Disciplined HW Clock](#page-16-3) is supported.

• by extrapolation based on the [Main Time Tuple](#page-16-4), the current value of the [Virtual Local Time](#page-18-1) and the [Applied Rate](#page-16-8) value according to

• by reading the [Disciplined HW Clock](#page-16-3), if [Disciplined HW Clock](#page-16-3) is sup-

dFor a Global Time Master of a Synchronized Time Base if a [Disciplined HW](#page-16-3)

then the StbM shall calculate the [Local Instance of the Global Time](#page-16-1) (TL) of a Time Base according to [\[SWS\\_StbM\\_00355\]](#page-39-2), where the [Applied Rate](#page-16-8) r is set to r

78 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[Clock](#page-16-3) is not supported ([StbMDisciplinedClock](#page-250-1) not configured),

c

dFor a Global Time Master of a Synchronized Time Base and for a Pure Local Time Base if [StbMAllowMasterRateCorrection](#page-241-0) equals FALSE, then the StbM shall set

dFor the Time Master of a Synchronized Time Base and a Pure Local Time Base if a

dIf the absolute value of the parameter [rateDeviation](#page-139-5) of [StbM\\_SetRateCorrec](#page-139-4)[tion](#page-139-4) is greater than [StbMMasterRateDeviationMax](#page-242-1), then when [StbM\\_SetRate-](#page-139-4)[Correction](#page-139-4) is called, the StbM shall limit the rate deviation value as handed over by

• either (+[StbMMasterRateDeviationMax](#page-242-1)), if [rateDeviation](#page-139-5) is positive

dIf [StbMAllowMasterRateCorrection](#page-241-0) equals FALSE,then [StbM\\_SetRateCor-](#page-139-4)

• and a [Disciplined HW Clock](#page-16-3) is not supported ([StbMDisciplinedClock](#page-250-1)

79 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• or (-[StbMMasterRateDeviationMax](#page-242-1)), if [rateDeviation](#page-139-5) is negative

valid correction rate (rrc) has not yet been set, then the StbM shall set rrc = 1.c

<span id="page-78-3"></span>**[SWS\_StbM\_00581]**

<span id="page-78-2"></span>**[SWS\_StbM\_00431]**

<span id="page-78-1"></span>**[SWS\_StbM\_00396]**

<span id="page-78-0"></span>**[SWS\_StbM\_00395]**

<span id="page-78-4"></span>**[SWS\_StbM\_00583]**

*Status:* DRAFT

not configured),

then the StbM shall in that order

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

when [StbM\\_SetRateCorrection](#page-139-4) is called,

c

if

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

[rection](#page-139-4) shall do nothing and return E\_NOT\_OK.c

dFor a Global Time Master of a Synchronized Time Base

• [StbMAllowMasterRateCorrection](#page-241-0) equals TRUE

parameter [rateDeviation](#page-139-5) to

the value of the [Rate Correction](#page-17-3) rrc = 1.c

1. get the current [Virtual Local Time](#page-18-1) (TVTemp)

dFor a Global Time Master of a Synchronized Time Base

• [StbMAllowMasterRateCorrection](#page-241-0) equals TRUE

[eDeviation](#page-139-5) (of [StbM\\_SetRateCorrection](#page-139-4))

cording to [\[SWS\\_StbM\\_00424\]](#page-77-1)

Tuple [TLTemp, TVTemp]

[\[SWS\\_StbM\\_00396\]](#page-78-1)

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

when [StbM\\_SetRateCorrection](#page-139-4) is called,

argument to [StbM\\_SetRateCorrection](#page-139-4).

<span id="page-79-0"></span>**[SWS\_StbM\_00580]**

configured),

[\[SWS\\_StbM\\_00396\]](#page-78-1)

then the StbM shall

tion with

c

if

c

2. calculate the [Local Instance of the Global Time](#page-16-1) (TLTemp) for TVTemp ac-

3. update the current [Main Time Tuple](#page-16-4) with the values of the temporary Time

4. update the [Applied Rate](#page-16-8) r by setting it to rrc = ([rateDeviation](#page-139-5) + 1) with [rateDeviation](#page-139-5) of [StbM\\_SetRateCorrection](#page-139-4) limited according to

• and a [Disciplined HW Clock](#page-16-3) is supported ([StbMDisciplinedClock](#page-250-1) is

• update the [Applied Rate](#page-16-8) r by setting it to rrc = ([rateDeviation](#page-139-5) + 1) with [rateDeviation](#page-139-5) of [StbM\\_SetRateCorrection](#page-139-4) limited according to

• then update the [Disciplined HW Clock](#page-16-3) by calling EthIf\_SetPhcCorrec-

**–** and parameter offset of EthIf\_SetPhcCorrection set to 0

**Note:** If aligning the rate of one Time Base to the rate of another one, it is possible to get the [Rate Deviation](#page-17-5) via [StbM\\_GetRateDeviation](#page-138-4) and pass that value as

80 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**–** parameter rateDeviation (of EthIf\_SetPhcCorrection) set to [rat-](#page-139-5)

dUpon a valid invocation of [StbM\\_SetRateCorrection](#page-139-4) the StbM shall set the [RATE\\_CORRECTED](#page-194-3) bit of the status (timeBaseStatus) of the corresponding Time

**Note:** The bit [RATE\\_CORRECTED](#page-194-3) can only be reset by [StbM\\_Init](#page-127-4) or by a clone oper-

• For Synchronized Time Bases, if [StbMIsSystemWideGlobalTimeMaster](#page-233-0)

on invocation of [StbM\\_GetRateDeviation](#page-138-4) the StbM shall return the current rate

• or rate deviation has been reset during clone operation (refer to

The StbM provides an API to clone a Time Base (denoted as Source Time Base) by copying its current value, User Data and rate correction to another Time Base (denoted

The clone API is called for the Destination Time Base to copy data from its Source Time Base. The StbM acts as a Global Time Master for the Destination Time Base.

The StbM will clone the Time Base only if the Source Time Base's current status

Other than copying Time Bases on application level the cloning API avoids loss of

81 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

The StbM supports cloning for Synchronized and Pure Local Time Bases.

matches certain criteria (e.g., if no timeleap or timeout is present).

<span id="page-80-1"></span>**[SWS\_StbM\_00568]**

<span id="page-80-2"></span>**[SWS\_StbM\_00422]**

equals TRUE

Base to 1.c

d

If

deviation.

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

ation (refer to [\[SWS\\_StbM\\_00535\]](#page-84-0)).

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

• and for Pure Local Time Bases

• no rate deviation has been set,

then [StbM\\_GetRateDeviation](#page-138-4) shall return E\_NOT\_OK.c

[\[SWS\\_StbM\\_00535\]](#page-84-0))

<span id="page-80-0"></span>**7.12 Time Base Cloning**

precision when copying the Time Bases.

as Destination Time Base).

Possible use cases for cloning are fallback and redundancy scenarios as well as re-

dFor Synchronized Time Bases and Pure Local Time Bases upon invocation of [StbM\\_-](#page-142-3)

[TimeBase](#page-239-0) of the given Destination Time Base)

• and then check the [DEFERRED\\_COPY](#page-201-4) flag in [cloneCfg](#page-142-5).

If the [DEFERRED\\_COPY](#page-201-4) flag is set, the StbM shall

tuple by the actual deferred clone request

If the [DEFERRED\\_COPY](#page-201-4) flag is not set, the StbM shall

• immediately process the clone request.

*Upstream requirements:* [RS\\_TS\\_00038](#page-26-3)

a pending deferred clone request exists.

• a pending deferred clone request exists

then the StbM shall remove the deferred clone request.c

[TimeBase](#page-142-3) as 'deferred' and

• then derive a [Source;Destination] time tuple from the Time Bases

**–** the Destination Time Base (given by input parameter [timeBaseId](#page-142-4)) and

• store the clone request together with the parameters passed by [StbM\\_Clone-](#page-142-3)

• replace any pending deferred clone request of the same [Source;Destination]

• remove any pending deferred clone request of the same [Source;Destination]

dFor Synchronized Time Bases, which are configured as a source of a clone operation, the StbM shall check on every change of the [TIMEOUT](#page-194-6) bit in the timeBaseStatus if

• and the flag [RETRIGGER\\_DEFERRED\\_COPY](#page-202-5) of the [cloneCfg](#page-142-5) parameter is not

82 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**–** the Source Time Base (given by configuration parameter [StbMSource-](#page-239-0)

verse synchronization.

<span id="page-81-0"></span>**[SWS\_StbM\_00530]**

• first determine

• return E\_OK.

tuple and

<span id="page-81-1"></span>**[SWS\_StbM\_00531]**

c

If

set

*Upstream requirements:* [RS\\_TS\\_00038](#page-26-3)

[CloneTimeBase](#page-142-3), the StbM shall

**Note:** As a consequence any pending deferred clone request is removed when

Furthermore, if the Source Time Base is already in [TIMEOUT](#page-194-6) state when

• and the [RETRIGGER\\_DEFERRED\\_COPY](#page-202-5) flag being not set,

equivalent to not storing the pending deferred clone request at all.

• and the flag [RETRIGGER\\_DEFERRED\\_COPY](#page-202-5) of the [cloneCfg](#page-142-5) parameter is not

• [StbM\\_CloneTimeBase](#page-142-3) is invoked with the [DEFERRED\\_COPY](#page-201-4) flag being set

then the effect of removing the request when leaving the [TIMEOUT](#page-194-6) state later on is

dFor Synchronized Time Bases, which are configured as a source of a clone operation, the StbM shall check on every invocation of [StbM\\_BusSetGlobalTime](#page-136-1) if a pending

If such a pending deferred clone request exists it shall be processed once [StbM\\_Bus-](#page-136-1)[SetGlobalTime](#page-136-1) has been processed completely, i.e., the Time Base Status has been updated, the Updated Rx Time Tuple has been subject to rate correction calculations

After processing the pending deferred clone request, if the flag [RETRIGGER\\_DE-](#page-202-5)[FERRED\\_COPY](#page-202-5) of the [cloneCfg](#page-142-5) parameter is not set, then the StbM shall remove

**Note:** While the flag [RETRIGGER\\_DEFERRED\\_COPY](#page-202-5) of the [cloneCfg](#page-142-5) parameter is set, deferred cloning is permanent, i.e., the application does not need to cyclically re-

**Note:** [Figure](#page-51-0) [7.4](#page-51-0) illustrates the sequence of Time Tuple updates upon invocation of

dTo process an immediate or deferred clone request the StbM shall first mask (logical AND) the current Time Base Status with the [statusMask](#page-142-6) parameter of the clone

If the masked value is equal to the [statusValue](#page-142-7) parameter of the clone request, the

83 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

and the Main Time Tuple has been overwritten by the Updated Rx Time Tuple.

• the related Source Time Base enters [TIMEOUT](#page-194-6) state

set.

<span id="page-82-0"></span>**[SWS\_StbM\_00532]**

*Upstream requirements:* [RS\\_TS\\_00038](#page-26-3)

deferred clone request exists.

the deferred clone request.c

invoke [StbM\\_CloneTimeBase](#page-142-3).

*Upstream requirements:* [RS\\_TS\\_00038](#page-26-3)

StbM shall perform the clone operation.

[StbM\\_BusSetGlobalTime](#page-136-1)

<span id="page-82-1"></span>**[SWS\_StbM\_00533]**

request.

When processing an immediate clone request in the course of [StbM\\_CloneTime-](#page-142-3)[Base](#page-142-3), the StbM shall return E\_OK if the clone request was successfully performed,

dIf a [Disciplined HW Clock](#page-16-3) is not supported ([StbMDisciplinedClock](#page-250-1) not configured), when performing the clone operation, then the StbM shall copy the Time Base

If both, Source and Destination Time Base, are using the same Virtual Local Time

• retrieve the current Virtual Local Time TVSource for the Source Time Base

• establish a protection against interruptions and run the next two steps directly

• retrieve the current Virtual Local Time TVDestination for the Destination Time Base

• create a Time Tuple [TLSource;TVDestination] which then replaces the Main Time Tu-

dIf a [Disciplined HW Clock](#page-16-3) is supported ([StbMDisciplinedClock](#page-250-1) is config-

The StbM shall copy TLSource to TLDestination by executing the following to steps in an

• retrieve the current [Local Instance of the Global Time](#page-16-1) TLSource for the

• set the [Local Instance of the Global Time](#page-16-1) TLDestination for the Destina-

84 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

when performing the clone operation the StbM shall copy the Time Base value.

Source, then the Main Time Tuple shall be copied, otherwise the StbM shall

• the protection against interruptions can be removed now

• determine a temporary Time Tuple [TLSource;TVSource]

Source Time Base by calling EthIf\_GetPhcTime

tion Time Base by calling EthIf\_SetPhcTime

ple of the Destination Time Base.

otherwise the StbM shall return E\_NOT\_OK.c

*Upstream requirements:* [RS\\_TS\\_00038](#page-26-3)

<span id="page-83-0"></span>**[SWS\_StbM\_00534]**

value as follows:

c

ured),

c

afterwards:

<span id="page-83-1"></span>**[SWS\_StbM\_00585]**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00038](#page-26-3)

atomic, i.e., uninterruptable sequence

dWhen performing the clone operation the StbM shall copy the User Bytes of the

dWhen performing the clone operation the StbM shall check the flag [APPLY\\_RATE](#page-202-6) of

• and a valid rate correction has been calculated for the Source Time Base (i.e., the bit [RATE\\_CORRECTED](#page-194-3) in the Time Base Status of the Source Time Base is

then the StbM shall copy the Rate Correction value and the value of the [RATE\\_COR-](#page-194-3)[RECTED](#page-194-3) flag of the Source Time Base to the Time Base Status (timeBaseStatus) of

• and no valid rate correction has been calculated for the Source Time Base (i.e., the bit [RATE\\_CORRECTED](#page-194-3) in the Time Base Status of the Source Time Base is

• copy the value of the [RATE\\_CORRECTED](#page-194-3) flag of the Source Time Base to the

Time Base Status (timeBaseStatus) of the Destination Time Base.

• and reset the rate correction of the Destination Time Base, i.e., set rrc = 1.

**Note:** The Destination Time Base will apply the Rate Correction value only if [StbMAl-](#page-241-0)

dWhen performing the clone operation the StbM shall check the flag [IMMEDIATE\\_TX](#page-202-2)

85 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Source Time Base to the ones of the Destination Time Basec

<span id="page-84-2"></span>**[SWS\_StbM\_00584]**

<span id="page-84-0"></span>**[SWS\_StbM\_00535]**

set),

not set),

then the StbM shall

<span id="page-84-1"></span>**[SWS\_StbM\_00536]**

the Destination Time Base.

If

If

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00038](#page-26-3)

*Upstream requirements:* [RS\\_TS\\_00038](#page-26-3)

• the [APPLY\\_RATE](#page-202-6) flag is set

• the [APPLY\\_RATE](#page-202-6) flag is set

[lowMasterRateCorrection](#page-241-0) is set to TRUE.

of the [cloneCfg](#page-142-5) parameter of the clone request.

*Upstream requirements:* [RS\\_TS\\_00038](#page-26-3)

the [cloneCfg](#page-142-5) parameter of the clone request.

If the flag is set, StbM shall increment the timeBaseUpdateCounter of the Destination Time Base after having copied the Time Base value and User Data to the Destination Time Base (refer to [\[SWS\\_StbM\\_00534\]](#page-83-0)) to force an immediate transmission of

**Note:** If [IMMEDIATE\\_TX](#page-202-2) flag is not set, the Destination Time Base will be transmitted on the bus with the next cyclic transmission of the corresponding Timesync module(s).

For a Pure Local Time Base the [IMMEDIATE\\_TX](#page-202-2) flag has no effect since Pure Local

dWhen performing the clone operation the StbM shall check the flag [APPLY\\_OFFSET](#page-202-7)

If the flag is set and an Offset value has been set, then the StbM shall add the Offset value as set by [StbM\\_SetCloningOffset](#page-143-4) for the Destination Time Base to the time

The StbM allows Notification Customers (i.e., SW-Cs or other BSW modules) either to register to be notified of status change events for a Time Base or to be notified if an

The StbM allows Notification Customers to register to be notified if a Customer specific

86 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Time Bases don't have a timeBaseUpdateCounter.

<span id="page-85-2"></span>**[SWS\_StbM\_00629] Adding Offset when Cloning**

of the [cloneCfg](#page-142-5) parameter of the clone request.

value being written to the Destination Time Base.c

<span id="page-85-0"></span>**7.13 Notification of Customers**

alarm expires.

alarm expires.

<span id="page-85-1"></span>**7.13.1 Time Notifications**

*Upstream requirements:* [RS\\_TS\\_00038](#page-26-3)

the Time Base on the bus.c

**Figure 7.8: Basic mechanism of Time Notification**

dIf any [StbMNotificationCustomer](#page-260-1) is configured, the StbM shall use one additional GPT source (referenced by [StbMGptTimerRef](#page-230-2)), which is not used for other

dOn invocation of [StbM\\_StartTimer](#page-144-4) for a Time Notification Customer of a Time Base the StbM shall calculate the time CustomerTimerExpireTime when that Customer Timer will expire based on the corresponding Time Base. If a Customer Timer for the same Customer is already running, [StbM\\_StartTimer](#page-144-4) shall return E\_NOT\_OK.c

87 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-86-1"></span>**[SWS\_StbM\_00421]**

<span id="page-86-0"></span>**[SWS\_StbM\_00270]**

purposes.c

*Upstream requirements:* [RS\\_TS\\_00017](#page-24-0)

*Upstream requirements:* [RS\\_TS\\_00017](#page-24-0)

dFor currently active Time Notification Customers the StbM shall cyclically calculate and monitor in its [StbM\\_MainFunction](#page-163-6) the difference between the current value of the corresponding Time Base and the expiration time CustomerTimerExpireTime.c

**Note:** Cyclic recalculation accounts for asynchronous updates of the Time Base e.g.

dA time interval [StbMTimerStartThreshold](#page-228-2) before a Customer Timer expires, the StbM shall calculate the time difference between CustomerTimerExpireTime and

The StbM shall then start a GPT timer via Gpt\_StartTimer to be notified, when the

**Note:** [StbMTimerStartThreshold](#page-228-2) should be set to a value greater than [StbM-](#page-228-1)

If the GPT timer expires for a Time Notification Customer, StbM\_TimerCallback is

dUpon invocation of StbM\_TimerCallback, the StbM shall calculate the time difference between CustomerTimerExpireTime and the current value of the correspond-

If the calculated time difference exceeds the value range of the [deviationTime](#page-167-3) parameter of [<Customer>\\_TimeNotificationCallback<TimeBase>](#page-167-4) the returned time difference shall be limited to either the maximum negative or the maximum posi-

• the StbM shall call the function [<Customer>\\_TimeNotificationCallback](#page-167-4)

• the StbM shall call the service operation [NotifyTime](#page-185-2) of the required port [Glob-](#page-174-5)

to inform the corresponding Time Notification Customer and return the value of the

88 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[MainFunctionPeriod](#page-228-1) to account for the jitter of the [StbM\\_MainFunction](#page-163-6).

<span id="page-87-1"></span>**[SWS\_StbM\_00335]**

<span id="page-87-2"></span>**[SWS\_StbM\_00336]**

called by the GPT.

ing Time Base.

else

<span id="page-87-0"></span>**[SWS\_StbM\_00271]**

[<TimeBase>](#page-167-4)

[alTime\\_TimeEvent](#page-174-5)

*Upstream requirements:* [RS\\_TS\\_00017](#page-24-0)

by [StbM\\_BusSetGlobalTime](#page-136-1).

time difference has elapsed.c

*Upstream requirements:* [RS\\_TS\\_00017](#page-24-0)

*Upstream requirements:* [RS\\_TS\\_00017](#page-24-0)

tive value of type [StbM\\_TimeDiffType](#page-200-4)).

If [StbMTimeNotificationCallback](#page-261-0) is not NULL,

calculated time difference in the parameter [deviationTime](#page-185-3).c

the current value of the corresponding Time Base.

**Note:** StbM\_TimerCallback is called in interrupt context. The operation [Noti](#page-185-2)[fyTime](#page-185-2) may however only be called from task context. Therefore, the StbM has to decouple the interrupt context from the task context (e.g. by triggering an External TriggerOccurredEvent). The details are considered to be implementation spe-

**Note:** The StbM\_TimerCallback notification function, which is implemented by the StbM and called by the Gpt, conforms to the Gpt\_Notification\_<channel> prototype. The configured notification function StbM\_TimerCallback is declared via Gpt

dWhen the StbM detects for an active customer, while monitoring the difference to

the StbM shall call [<Customer>\\_TimeNotificationCallback<TimeBase>](#page-167-4) im-

**Note:** The scenario that CustomerTimerExpireTime expires while GPT timer is not yet started may occur, when the Time Base jumps over the expiration time (i.e., Customer TimerExpireTime) due to an invocation of [StbM\\_BusSetGlobalTime](#page-136-1) but the GPT

**Note:** If GPT timer is already running, StbM will call [<Customer>\\_TimeNotifica-](#page-167-4)

**Note:** "immediately" means, that the StbM calls [<Customer>\\_TimeNotification-](#page-167-4)[Callback<TimeBase>](#page-167-4) within the same main function call in which it detects, that CustomerTimerExpireTime has already been passed. So, in this case [<Cus](#page-167-4)[tomer>\\_TimeNotificationCallback<TimeBase>](#page-167-4) is called from task context.

dIf multiple Customer Timers run and expire within the same interval [StbMTimer-](#page-228-2)[StartThreshold](#page-228-2), the StbM shall calculate all expiry points within the [StbMTimer-](#page-228-2)[StartThreshold](#page-228-2) interval and re-start the same GPT timer for next expiry point after

**Caveat:** If a [StbM\\_BusSetGlobalTime](#page-136-1) function call occurs and updates the Time Base, for which a GPT timer is running, the newly received Global Time value could be in the future relative to the Local Time of the Time Base. Depending on how far, that

89 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

CustomerTimerExpireTime (see [\[SWS\\_StbM\\_00335\]](#page-87-1)), that

[tionCallback<TimeBase>](#page-167-4) only when GPT timer expires.

• the CustomerTimerExpireTime has already been passed and

cific.

header.

mediately.c

timer was not yet started.

<span id="page-88-0"></span>**[SWS\_StbM\_00337]**

*Upstream requirements:* [RS\\_TS\\_00017](#page-24-0)

the previous expiry point has been reached.c

<span id="page-88-1"></span>**[SWS\_StbM\_00432]**

*Upstream requirements:* [RS\\_TS\\_00017](#page-24-0)

• the GPT timer has not yet been started,

value is in the future, it could mean, that the timer expires too late (based on the new

The StbM allows Notification Customers to register to be notified of status change events for a Time Base. The StbM tracks for each registered Notification Customer the occurence of various Time Base related events. Notification Customers can configure the StbM such, that they will be informed by a notification callback, if one or more

• If parameter [StbMNotificationInterface](#page-234-0) is set to either [SR\\_INTERFACE](#page-234-1) or [CALLBACK\\_AND\\_SR\\_INTERFACE](#page-234-2), the StbM shall notify the application via the

• If parameter [StbMNotificationInterface](#page-234-0) is set to either [CALLBACK](#page-234-3) or [CALLBACK\\_AND\\_SR\\_INTERFACE](#page-234-2), the StbM shall use the callback [Status-](#page-166-5)[NotificationCallback<TimeBase>](#page-166-5) to notify a CDD about status related

• If parameter [StbMNotificationInterface](#page-234-0) is set to [NO\\_NOTIFICATION](#page-234-4) the

The callback [StatusNotificationCallback<TimeBase>](#page-166-5) shall be set via config-

dThe StbM shall call the Status Notification callback from [StbM\\_MainFunction](#page-163-6).c

**Note:** Since a Status Notification is triggered inside [StbM\\_MainFunction](#page-163-6), the other functions like e.g [StbM\\_GetTimeBaseStatus](#page-141-4) might detect a timeout condition sooner than the corresponding Status Notification is actually triggered. Such a delayed

dFor each Time Base the StbM has a configurable mask [StbMStatusNotifica-](#page-235-0)

90 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[tionMask](#page-235-0), which allows to mask individually status event notifications.c

notification mechanism shall be disabled for the given Time Base.

Global Time).

events occur.

<span id="page-89-1"></span>**[SWS\_StbM\_00277]**

events.

<span id="page-89-3"></span>**[SWS\_StbM\_00526]**

<span id="page-89-2"></span>**[SWS\_StbM\_00279]**

*Upstream requirements:* [RS\\_TS\\_00037,](#page-26-4) [RS\\_TS\\_00016](#page-24-6)

[StatusNotification](#page-177-5) service interface.

uration parameter [StbMNotificationInterface](#page-234-0).c

*Upstream requirements:* [RS\\_TS\\_00037,](#page-26-4) [RS\\_TS\\_00016](#page-24-6)

Status Notification is considered acceptable.

*Upstream requirements:* [RS\\_TS\\_00037,](#page-26-4) [RS\\_TS\\_00016](#page-24-6)

dFor Synchronized and Pure Local Time Bases:

<span id="page-89-0"></span>**7.13.2 Status Notifications**

has changed from 0 to 1

has changed from 0 to 1

has changed from 1 to 0

has changed from 0 to 1

has changed from 1 to 0

has changed from 0 to 1

has changed from 1 to 0

has changed from 0 to 1

has changed from 1 to 0

a new time value has been applied

0: otherwise

0: otherwise

0: otherwise

0: otherwise

0: otherwise

0: otherwise

0: otherwise

0: otherwise

0: otherwise

0: otherwise

0: otherwise

0: otherwise

0: otherwise

0: otherwise

0: otherwise

has been calculated

has beed calculated

has changed from 0 to 1

has changed from 1 to 0

bit in timeBaseStatus has changed from 0 to 1

bit in timeBaseStatus has changed from 1 to 0

<span id="page-90-0"></span>**[SWS\_StbM\_00284] Status Events detected by the StbM**

**Status Event Name Status Event Set Condition**

[EV\\_TIMEOUT\\_OCCURRED](#page-195-5) 1: [TIMEOUT](#page-194-6) bit in timeBaseStatus

[EV\\_TIMEOUT\\_REMOVED](#page-195-6) 1: [TIMEOUT](#page-194-6) bit in timeBaseStatus

[EV\\_GLOBAL\\_TIME](#page-195-4) 1: [GLOBAL\\_TIME\\_BASE](#page-194-2) bit in timeBaseStatus

[EV\\_TIMELEAP\\_FUTURE](#page-196-0) 1: [TIMELEAP\\_FUTURE](#page-194-4) bit in timeBaseStatus

[EV\\_TIMELEAP\\_FUTURE\\_REMOVED](#page-196-1) 1: [TIMELEAP\\_FUTURE](#page-194-4) bit in timeBaseStatus

[EV\\_TIMELEAP\\_PAST](#page-196-2) 1: [TIMELEAP\\_PAST](#page-194-5) bit in timeBaseStatus

[EV\\_TIMELEAP\\_PAST\\_REMOVED](#page-196-3) 1: [TIMELEAP\\_PAST](#page-194-5) bit in timeBaseStatus

[EV\\_SYNC\\_TO\\_SUBDOMAIN](#page-196-4) 1: [SYNC\\_TO\\_GATEWAY](#page-194-7) bit in timeBaseStatus

[EV\\_SYNC\\_TO\\_GLOBAL\\_MASTER](#page-196-5) 1: [SYNC\\_TO\\_GATEWAY](#page-194-7) bit in timeBaseStatus

[EV\\_RESYNC](#page-196-6) 1: resynchronization has occurred and

[EV\\_RATECORRECTION](#page-196-7) 1: a valid rate correction (not beyond limits)

[EV\\_RATE\\_EXCEEDED](#page-196-8) 1: an invalid rate correction (beyond limits)

[EV\\_PDELAY\\_EXCEEDED](#page-196-9) 1: [PDELAY\\_EXCEEDED](#page-194-10) bit in timeBaseStatus

[EV\\_PDELAY\\_EXCEEDED\\_REMOVED](#page-196-10) 1: [PDELAY\\_EXCEEDED](#page-194-10) bit in timeBaseStatus

[EV\\_RATEJITTERWANDER\\_EXCEEDED](#page-196-11) 1: [RATEJITTERWANDER\\_EXCEEDED](#page-195-7)

[EV\\_RATEJITTERWANDER\\_EXCEEDED\\_REMOVED](#page-196-12) 1: [RATEJITTERWANDER\\_EXCEEDED](#page-195-7)

91 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Upstream requirements:* [RS\\_TS\\_00016](#page-24-6)

d

bit in timeBaseStatus has changed from 0 to 1

bit in timeBaseStatus has changed from 1 to 0

bit in timeBaseStatus has changed from 0 to 1

bit in timeBaseStatus has changed from 1 to 0

0: otherwise

0: otherwise

0: otherwise

0: otherwise

0: otherwise

[EV\\_TIME\\_PROGRESSION\\_INCONSISTENCY](#page-196-13) 1: [TIME\\_PROGRESSION\\_INCONSISTENCY](#page-195-3)

[EV\\_TIME\\_PROGRESSION\\_INCONSISTENCY\\_REMOVED](#page-196-14) 1: [TIME\\_PROGRESSION\\_INCONSISTENCY](#page-195-3)

[EV\\_FALLBACK\\_TIME\\_EXTRAPOLATION](#page-196-15) 1: [FALLBACK\\_TIME\\_EXTRAPOLATION](#page-195-2)

[EV\\_FALLBACK\\_TIME\\_EXTRAPOLATION\\_REMOVED](#page-197-3) 1: [FALLBACK\\_TIME\\_EXTRAPOLATION](#page-195-2) bit

dFor Synchronized Time Bases the StbM shall use a variable NotificationEvents of type [StbM\\_TimeBaseNotificationType](#page-195-8) to keep track, if any status event (refer

If any status event occurs and the corresponding bit in the [StbMStatusNoti](#page-235-0)[ficationMask](#page-235-0) mask is set, the corresponding bit in the NotificationEvents variable is set, i.e., NotificationEvents can only contain bits for the events, which are enabled within the [StbMStatusNotificationMask](#page-235-0) mask (refer to

dIf any status event (refer to [\[SWS\\_StbM\\_00284\]](#page-90-0)) occurs and the corresponding bit in the [StbMStatusNotificationMask](#page-235-0) mask is set, the StbM shall report the value of

• via the callback function [StatusNotificationCallback<TimeBase>](#page-166-5) (refer

• via [StatusNotification](#page-177-5) service interface (refer to data element [eventNo-](#page-177-6)

If multiple status events occur simultaneously for the same Time Base, the StbM shall trigger the callback function [StatusNotificationCallback<TimeBase>](#page-166-5) and the

92 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

depending on the setting of parameter [StbMNotificationInterface](#page-234-0).

[StatusNotification](#page-177-5) service interface only once in a main cycle.c

to [\[SWS\\_StbM\\_00284\]](#page-90-0)) for the referenced Time Base occurs.

c

<span id="page-91-0"></span>**[SWS\_StbM\_00278]**

[\[SWS\\_StbM\\_00284\]](#page-90-0)).c

<span id="page-91-1"></span>**[SWS\_StbM\_00282]**

[tification](#page-177-6))

*Upstream requirements:* [RS\\_TS\\_00037](#page-26-4)

*Upstream requirements:* [RS\\_TS\\_00037](#page-26-4)

the NotificationEvents variable

to parameter [eventNotification](#page-167-5)) and/or

**Note:** If e.g. a (re)synchronization takes place several of the following events may

occur simultaneously:

• [EV\\_RESYNC](#page-196-6),

• [EV\\_TIMEOUT\\_REMOVED](#page-195-6),

• [EV\\_TIMELEAP\\_FUTURE](#page-196-0),

• [EV\\_TIMELEAP\\_FUTURE\\_REMOVED](#page-196-1),

• [EV\\_TIMELEAP\\_PAST\\_REMOVED](#page-196-3),

• [EV\\_SYNC\\_TO\\_SUBDOMAIN](#page-196-4) and

• [EV\\_SYNC\\_TO\\_GLOBAL\\_MASTER](#page-196-5)

• [EV\\_PDELAY\\_EXCEEDED\\_REMOVED](#page-196-10)

• [EV\\_RATEJITTERWANDER\\_EXCEEDED](#page-196-11)

• [EV\\_RATEJITTERWANDER\\_EXCEEDED\\_REMOVED](#page-196-12).

• [EV\\_TIME\\_PROGRESSION\\_INCONSISTENCY\\_REMOVED](#page-196-14)

• [EV\\_FALLBACK\\_TIME\\_EXTRAPOLATION\\_REMOVED](#page-197-3)

• [EV\\_TIME\\_PROGRESSION\\_INCONSISTENCY](#page-196-13)

• [EV\\_FALLBACK\\_TIME\\_EXTRAPOLATION](#page-196-15)

If on the other hand a time is retrieved following events may be observed:

because of a validation error or switch-over to the Fallback [Virtual Local Time](#page-18-1).

dAfter reporting a status event via the [StatusNotificationCallback<Time-](#page-166-5)[Base>](#page-166-5) API and the [StatusNotification](#page-177-5) service interface the StbM shall reset

93 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• [EV\\_TIMELEAP\\_PAST](#page-196-2),

• [EV\\_RATECORRECTION](#page-196-7),

• [EV\\_RATE\\_EXCEEDED](#page-196-8),

• [EV\\_PDELAY\\_EXCEEDED](#page-196-9)

<span id="page-92-0"></span>**[SWS\_StbM\_00280]**

*Upstream requirements:* [RS\\_TS\\_00016](#page-24-6)

NotificationEvents to 0.c

• [EV\\_GLOBAL\\_TIME](#page-195-4),

The OS provides the API SyncScheduleTable to synchronize a schedule table to a

dThe Synchronized Time-Base Manager must be able to interact with the OS as Triggered Customer. The module calls the OS API for synchronizing OS ScheduleTables.c

dThe Synchronized Time-Base Manager shall provide means to configure the Time Base to which the OS ScheduleTable should be synchronized (see container

The schedule table to be synchronized is given by [StbMOSScheduleTableRef](#page-263-0) and the Time Base, which synchronizes the schedule table, is given by [StbMSynchro-](#page-263-1)

It is configurable at pre-compile time if an OS ScheduleTable shall be synchronized

dCustomers of type Triggered Customer shall be invoked periodically by the Synchro-

dIf a Triggered Customer is configured (refer to [StbMTriggeredCustomer](#page-262-1)), the Synchronized Time-Base Manager shall monitor the cyclic execution of the [StbM\\_Main-](#page-163-6)

dThe triggering period [StbMTriggeredCustomerPeriod](#page-263-2) shall be configurable for

94 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

This is to guarantee cyclic synchronization of OS schedule tables.c

*Upstream requirements:* [RS\\_TS\\_00037,](#page-26-4) [RS\\_TS\\_00032](#page-25-4)

*Upstream requirements:* [SRS\\_BSW\\_00429,](#page-29-0) [RS\\_TS\\_00037,](#page-26-4) [RS\\_TS\\_00032](#page-25-4)

*Upstream requirements:* [RS\\_TS\\_00037,](#page-26-4) [RS\\_TS\\_00032](#page-25-4)

<span id="page-93-0"></span>**7.14 Triggering Customers**

counter value.

<span id="page-93-2"></span>**[SWS\_StbM\_00020]**

<span id="page-93-3"></span>**[SWS\_StbM\_00022]**

[nizedTimeBaseRef](#page-263-1).

<span id="page-93-4"></span>**[SWS\_StbM\_00084]**

<span id="page-93-1"></span>**[SWS\_StbM\_00031]**

<span id="page-93-5"></span>**[SWS\_StbM\_00093]**

each Triggered Customer.c

[Function](#page-163-6).

[StbMTriggeredCustomer](#page-262-1)).c

with a Synchronized Time Base.

nized Time-Base Manager.c

*Upstream requirements:* [RS\\_TS\\_00032](#page-25-4)

*Upstream requirements:* [RS\\_TS\\_00025](#page-25-2)

Based on the configuration, the Synchronized Time-Base Manager synchronizes the

dThe StbM shall set the synchronization count of the OS ScheduleTable via Sync-

The Synchronized Time-Base Manager is not responsible for starting and stopping the

dThe StbM shall derive the synchronization count of the OS ScheduleTable in microseconds by calculating the modulus of the current Time Base value (converted to microseconds) and OsScheduleTableDuration (refer to OsScheduleTable con-

**Note:** This requires, that the ticks of an OS counter, which drives a schedule table,

dThe Synchronized Time-Base Manager shall synchronize OS ScheduleTables only

dThe Synchronized Time-Base Manager shall check the OS for the status of the OS ScheduleTable by calling GetScheduleTableStatus before performing the syn-

95 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

when the associated Synchronized Time Base is synchronized, i.e., if

OS counter value of the associated OS ScheduleTable.

*Upstream requirements:* [RS\\_TS\\_00037,](#page-26-4) [RS\\_TS\\_00032](#page-25-4)

tainer referenced via [StbMOSScheduleTableRef](#page-263-0)).c

<span id="page-94-2"></span>**[SWS\_StbM\_00302]**

ScheduleTable.c

<span id="page-94-3"></span>**[SWS\_StbM\_00303]**

have a duration of 1 us.

<span id="page-94-0"></span>**[SWS\_StbM\_00077]**

• [TIMEOUT](#page-194-6) = 0 and

*Upstream requirements:* [RS\\_TS\\_00032](#page-25-4)

• [GLOBAL\\_TIME\\_BASE](#page-194-2) = 1 and

• [SYNC\\_TO\\_GATEWAY](#page-194-7) = 0 and

• [TIMELEAP\\_FUTURE](#page-194-4) = 0 and

*Upstream requirements:* [SRS\\_BSW\\_00429,](#page-29-0) [RS\\_TS\\_00032](#page-25-4)

• [TIMELEAP\\_PAST](#page-194-5) = 0

<span id="page-94-1"></span>**[SWS\_StbM\_00092]**

chronization.

c

*Upstream requirements:* [RS\\_TS\\_00032](#page-25-4)

execution of OS ScheduleTables.

The Synchronized Time-Base Manager shall synchronize only OS ScheduleTables that

**Note:** The Synchronized Time-Base Manager should ignore possible errors caused by

(e.g., someone else might have called a service to stop the OS ScheduleTable in the

dThe StbM shall support the Global Time precision measurement for a Time Base, if

To verify the precision of each Local Time Base compared to the Global Time Base a recording mechanism shall be optionally supported for Time Slaves and Time Gate-

In principle, the StbM takes a snapshot of all required data at the point in time, where a synchronization event takes place. The StbM provides access to those values by an actively pushed API function on each successful assembled data block. An Off-Board Tester collects each block and calculates the precision afterwards and maintains a

How and by which protocol the data will be transferred to the Off-Board Tester will be

96 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

are in one of the states

the sequential execution of

<span id="page-95-0"></span>**7.15 Time Recording**

specified by the Application.

c

meantime).

<span id="page-95-1"></span>**7.15.1 General**

ways.

<span id="page-95-3"></span>**[SWS\_StbM\_00307]**

• SCHEDULETABLE\_WAITING,

• SCHEDULETABLE\_RUNNING or

1. getting OS ScheduleTable status and

2. performing the synchronization

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

[StbMTimeRecordingSupport](#page-228-0) is set to TRUE.c

<span id="page-95-2"></span>**7.15.2 Global Time Precision Measurement Support**

history of recorded blocks and their elements accordingly.

• SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS.

**Figure 7.9: Simplified view how the recorded Time Base related snapshot data are taken**

dThe StbM shall do Global Time precision measurement only for Synchronized Time

dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-96-2) and [\[SWS\\_StbM\\_00307\]](#page-95-3)) for the Synchronized Time Base, the StbM shall establish a Synchronized Time Base Record Table according to [\[SWS\\_StbM\\_00562\]](#page-96-3) to

Synchronized- 1 0 .. 127 1 uint8

97 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Record Table Multi- Range Bytes Type Unit**

Bases for which [StbMIsSystemWideGlobalTimeMaster](#page-233-0) is set to FALSE.c

<span id="page-96-2"></span>**[SWS\_StbM\_00428]**

<span id="page-96-1"></span>**[SWS\_StbM\_00308]**

d

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

<span id="page-96-0"></span>**7.15.2.1 Synchronized Time Base Record Table**

record values of the Synchronized Time Base.c

**Element plicity**

**Header** 1 9

<span id="page-96-3"></span>**[SWS\_StbM\_00562] Synchronized Time Base Record Table**

HWfrequency 1 0 .. 4 uint32 Hz

GlbSeconds 1 0 .. 4 StbM\_TimeStampType sec

GlbNanoSeconds 1 0 .. 4 StbM\_TimeStampType ns

RateDeviation 1 0 .. 2 StbM\_Rate- ppm

LocSeconds 1 0 .. 4 StbM\_TimeStampType sec

LocNanoSeconds 1 0 .. 4 StbM\_TimeStampType ns

PathDelay 1 0 .. 4 uint32 ns

FallbackVirtualTimeLow 1 0 .. 4 uint32 ns

TimeBaseStatus 1 0 .. 65535 2 StbM\_TimeBaseStatusType VirtualLocalTimeLow 1 0 .. 4 uint32 ns

4294967295 .seconds

9999999999 .nanoseconds

+/-32000 DeviationType

9999999999 .nanoseconds

4294967295 .seconds

4294967295

4294967295

4294967295

4294967295

4294967295

dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-96-2) and [\[SWS\\_StbM\\_00307\]](#page-95-3)) for the Time Base, [StbMClockFrequency](#page-247-2) shall be mapped to the Header Element HWfrequency of the table belonging to the Synchronized Time Base unless the Virtual Local Time for the Time Base is provided by a Timesync mod-

dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-96-2) and [\[SWS\\_StbM\\_00307\]](#page-95-3)) for the Time Base, [StbMClockPrescaler](#page-248-1) shall be mapped to the Header Element HWprescaler of the table belonging to the Synchronized Time Base unless the Virtual Local Time for the Time Base is provided by a Timesync mod-

98 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

ule. In this case, HWfrequency shall be set to 1000000000.c

HWprescaler 1 0 .. 4 uint32

**Block 0** 1 32

TimeDomain

**Block 1** ... 1 ... 1 **Block** ... 1

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

ule. In this case, HWprescaler shall be set to 1.c

(Block-Count-1)

<span id="page-97-0"></span>**[SWS\_StbM\_00309]**

<span id="page-97-1"></span>**[SWS\_StbM\_00310]**

c

dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-96-2) and [\[SWS\\_StbM\\_00307\]](#page-95-3)) for the Time Base, the Synchronized Time Base Record Table (refer to [\[SWS\\_StbM\\_00562\]](#page-96-3)) shall contain a history of as many blocks as con-

dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-96-2) for the Time Base, on an invocation of [StbM\\_BusSetGlobalTime](#page-136-1) the StbM shall update

• and no notification via [SyncTimeRecordBlockCallback<TimeBase>](#page-166-6) has yet

then the StbM shall again overwrite the block containing the oldest measurement data

**Note:** From the implementation point of view, this mechanism belongs to a ring buffer

dFor Synchronized Time Bases, if Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-96-2) and [\[SWS\\_StbM\\_00307\]](#page-95-3)) for the Time Base, on an invoca-

to the related Synchronized Time Base Record Table (refer to [\[SWS\\_StbM\\_00562\]](#page-96-3) before updating the Main Time Tuple (i.e., updating the Lo-

LocSeconds and LocNanoSeconds are the elements of the Global Time part of the

99 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

occurred to pass all blocks with their elements to the application,

concept in case data cannot be forwarded to the Application fast enough.

tion of [StbM\\_BusSetGlobalTime](#page-136-1) the StbM shall write the block elements

Synclocal Time Tuple (i.e., TLSync , see [\[SWS\\_StbM\\_00438\]](#page-52-1)).c

<span id="page-98-3"></span>**[SWS\_StbM\_00382]**

<span id="page-98-1"></span>**[SWS\_StbM\_00312]**

<span id="page-98-2"></span>**[SWS\_StbM\_00313]**

• LocSeconds and

• LocNanoSeconds

If

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

<span id="page-98-0"></span>**7.15.2.2 Snapshot Conditions**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

• all blocks have been written

with the incoming measurement data.c

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

cal Time Base by the Global Time Base).

all elements of the block of the recording table.

figured by [StbMSyncTimeRecordTableBlockCount](#page-255-0).c

dFor Synchronized Time Bases, if Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-96-2) and [\[SWS\\_StbM\\_00307\]](#page-95-3)) for the Time Base, on an invoca-

to the related Synchronized Time Base Record Table (refer to [\[SWS\\_StbM\\_00562\]](#page-96-3) after updating the Main Time Tuple (i.e., after updating the

GlbSeconds and GlbNanoSeconds are the elements of the Global Time part of the Updated Rx Time Tuple (i.e., TGRx); VirtualLocalTimeLow is the [nanosecondsLo](#page-197-4) element of the Virtual Local Time part of the Updated Rx Time Tuple (i.e., TVRx).c

**Note:** PathDelay will be retrieved from the <Bus>TSyn module as [pathDelay](#page-125-5) mem-

dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-96-2) and [\[SWS\\_StbM\\_00307\]](#page-95-3)) for the Time Base, the application collects the contents of the header of the Synchronized Time Base Record Table (refer to

dIf Global Time Precision Measurement is enabled for the Time Base (refer to [\[SWS\\_StbM\\_00428\]](#page-96-2) and [\[SWS\\_StbM\\_00307\]](#page-95-3)), the StbM shall notify the Application by calling [SyncTimeRecordBlockCallback<TimeBase>](#page-166-6) in the next [StbM\\_Main-](#page-163-6)[Function](#page-163-6) call cycle block by block (i.e., repeatedly) for all unread blocks (i.e., containing data that has yet not been passed to the Application), starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order), the block containing the newest data shall be passed last.

100 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

ber of parameter [measureDataPtr](#page-136-7) of [StbM\\_BusSetGlobalTime](#page-136-1).

[\[SWS\\_StbM\\_00562\]](#page-96-3) by calling [StbM\\_GetSyncTimeRecordHead](#page-145-5).c

tion of [StbM\\_BusSetGlobalTime](#page-136-1) the StbM shall write the block elements

<span id="page-99-0"></span>**[SWS\_StbM\_00314]**

• GlbSeconds,

• GlbNanoSeconds,

• RateDeviation,

• timeBaseStatus

• PathDelay

<span id="page-99-1"></span>**[SWS\_StbM\_00315]**

<span id="page-99-2"></span>**[SWS\_StbM\_00317]**

• VirtualLocalTimeLow,

• FallbackVirtualTimeLow

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

Local Time Base by the Global Time Base).

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

The StbM shall ensure data integrity: a block shall not be passed if it currently being overwritten and a block that is passed shall be prevented from being overwritten until

[Figure](#page-101-4) [7.10](#page-101-4) outlines the basic concept of the "Time Validation" feature. Time Slaves, Time Masters and Time Gateways collect information on the time synchronization process from the corresponding Timesync modules, to allow for, e.g. predicting the Global Time of Sync ingress events based on their local instance of the Global Time (by using the Synclocal Time Tuple) and make this information available to the application (i.e. to an SWC). In doing so one application can check peer-wise whether a Master and a

The predictions, etc. may be locally analyzed by the application to detect any impairments quickly with the desired safety integrity. Furthermore, information on the time synchronization process between all Time Masters and Slaves that participate in the "Time Validation" is also shared with a Validator SWC which may run anywhere in the network, e.g. on the Global Time Master. The Validator SWC has therefore global system view which allows the Validator to check whether a coherent time base is established among all peers or not. The Validator constitutes simultaneously a single authorization instance that can assess the safety integrity of the overall system with the desired ASIL. The Validator receives the necessary information from all entities via

The Time Validation feature only provides service interfaces to the application. The feedback channel and the actual validation performed by the respective SWCs is not

101 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

standardized in AUTOSAR. It is done in a user defined way on application level.

processed by the Application.c

<span id="page-100-0"></span>**7.16 Time Validation**

a user defined feedback channel.

neighboring Slave agree upon the current Global Time.

<span id="page-101-4"></span>**Figure 7.10: : Concept of Time Validation**

dThe StbM shall record timing data for Time Validation for Synchronized Time Bases (refer to [StbMSynchronizedTimeBase](#page-230-1)), which have Time Validation enabled (i.e.,

• which has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-101-2)) and

• which is mapped to a Slave Communication Port in a Timesync module

the StbM shall manage a Time Slave Validation Record Table (refer to

102 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-101-2"></span>**[SWS\_StbM\_00465]**

<span id="page-101-0"></span>**7.16.1 Record Tables**

<span id="page-101-3"></span>**[SWS\_StbM\_00466]**

dFor each Time Base,

<span id="page-101-1"></span>**7.16.1.1 Time Slave/Master**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

[\[SWS\\_StbM\\_00557\]](#page-102-1)), which holds

• N blocks (refer to [\[SWS\\_StbM\\_00470\]](#page-106-1) )

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

[StbMTimeValidation](#page-256-1) is configured).c

• of type StbM\_<bus>TimeSlaveMeasurementType (refer to

**Block Structure Type Description**

TimingData[0] MeasurementType to capture Time Slave

**Block 0** <bus>Slave- StbM\_<bus>TimeSlave- Bus specific structure

The type of the blocks in the Time Slave Validation Record Table (refer to [\[SWS\\_StbM\\_00557\]](#page-102-1)) depend on the Timesync Module, which provides the data for the Time Slave Validation Record Table of the corresponding Time Base. The mapping of block type to providing Timesync Module (and respective API) is given in

(which provides timing record data) (of block in the "Slave Validation Record Table") **CanTSyn** [StbM\\_CanTimeSlaveMeasurementType](#page-210-2)

**FrTSyn** [StbM\\_FrTimeSlaveMeasurementType](#page-209-2)

**EthTSyn** [StbM\\_EthTimeSlaveMeasurementType](#page-208-2)

103 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-102-0"></span>**[SWS\_StbM\_00467] Type Mapping for Time Slave Validation Record Table**

[\[SWS\\_StbM\\_00467\]](#page-102-0)).

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

**Element**

<span id="page-102-1"></span>**[SWS\_StbM\_00557] Time Slave Validation Record Table**

**Block 1** <bus>Slave- StbM\_<bus>TimeSlave-

TimingData[1] MeasurementType

c

d

c

d

c

... **Block N** (= StbMTime-Validation-RecordTable-BlockCount-1)

[\[SWS\\_StbM\\_00467\]](#page-102-0).

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

**Timesync Module Type**

(by [StbM\\_CanSetSlaveTimingData](#page-149-3))

(by [StbM\\_FrSetSlaveTimingData](#page-150-4))

(by [StbM\\_EthSetSlaveTimingData](#page-150-5))

AUTOSAR CP R24-11

Validation recording

data

<span id="page-103-0"></span>**[SWS\_StbM\_00468]**

dFor each Time Base,

c

d

c

d

... **Block N** (= StbMTime-Validation-RecordTable-BlockCount-1)

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

[\[SWS\\_StbM\\_00560\]](#page-103-2)), which holds

[\[SWS\\_StbM\\_00469\]](#page-103-1)).

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

is given in [\[SWS\\_StbM\\_00469\]](#page-103-1).

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

**Element**

• N blocks (refer to [\[SWS\\_StbM\\_00470\]](#page-106-1))

<span id="page-103-2"></span>**[SWS\_StbM\_00560] Time Master Validation Record Table**

**Block 1** <bus>Master- StbM\_<bus>TimeMaster-

TimingData[1] MeasurementType

• which has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-101-2)) and

• which is mapped to a Master Communication Port in a Timesync module

the StbM shall manage a Time Master Validation Record Table (refer to

• of type StbM\_<bus>TimeMasterMeasurementType (refer to

**Block Structure Type Description**

TimingData[0] MeasurementType to capture Validation

**Block 0** <bus>Master- StbM\_<bus>TimeMaster- Bus specific structure

The type of the blocks in the Time Master Validation Record Table (refer to [\[SWS\\_StbM\\_00560\]](#page-103-2)) shall depend on the Timesync Module, which provides the data for the Time Master Validation Record Table of the corresponding Time Base. The mapping of block type to providing Timesync Module (and respective API)

<span id="page-103-1"></span>**[SWS\_StbM\_00469] Type Mapping for Time Master Validation Record Table**

104 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

AUTOSAR CP R24-11

recording data of a Time Master

**Timesync Module Type**

(by [StbM\\_CanSetMasterTimingData](#page-152-4))

(by [StbM\\_FrSetMasterTimingData](#page-152-5))

(by [StbM\\_EthSetMasterTimingData](#page-153-3))

Record Table of the Time Base.

for that Time Base.

<span id="page-104-1"></span>**[SWS\_StbM\_00522]**

c

dFor each Time Base, which

Validation enabled, the StbM maintains

<span id="page-104-0"></span>**7.16.1.2 Pdelay Initiator/Responder**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

to [\[SWS\\_StbM\\_00558\]](#page-105-1)), which holds

• N blocks (refer to [\[SWS\\_StbM\\_00470\]](#page-106-1))

• one Time Master Validation Record Table

• and one Time Slave Validation Record Table

• has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-101-2)) and

• of type [StbM\\_PdelayInitiatorMeasurementType](#page-211-2).

• is mapped to a Slave Communication Port on an Ethernet Time Domain

the StbM shall manage a Pdelay Initiator Validation Record Table (refer

105 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

c

(which provides timing record data) (of block in the "Master Validation Record Table") **CanTSyn** [StbM\\_CanTimeMasterMeasurementType](#page-207-2)

**FrTSyn** [StbM\\_FrTimeMasterMeasurementType](#page-206-2)

**EthTSyn** [StbM\\_EthTimeMasterMeasurementType](#page-205-4)

**Note:** The <bus>TSynSynchronizedTimeBaseRef parameter in the configuration of the Timesync Modules defines, which Timesync module is linked to which Time Base in the StbM, and hence determines which Timesync Module provides the data for the Time Master Validation Record Table / Time Slave Validation

**Note:** If the StbM is configured to be a Time Gateway for a Time Base with Time

MeasurementType Time Validation

**Block Structure Type Description**

MeasurementType

**Block 0** pdelayInitiatorData[0] StbM\_PdelayInitiator- Structure to capture

<span id="page-105-1"></span>**[SWS\_StbM\_00558] Pdelay Initiator Validation Record Table**

**Block 1** pdelayInitiatorData[1] StbM\_PdelayInitiator-

• has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-101-2)) and

• of type [StbM\\_PdelayResponderMeasurementType](#page-212-2).

<span id="page-105-2"></span>**[SWS\_StbM\_00559] Pdelay Responder Validation Record Table**

**Block 1** pdelayResponderData[1] StbM\_PdelayResponder-

• is mapped to a Master Communication Port on an Ethernet Time Domain

the StbM shall manage a Pdelay Responder Validation Record Table (refer

**Block Structure Type Description**

MeasurementType

MeasurementType Time Validation

recording data of a PdelayResponder

**Block 0** pdelayResponderData[0] StbM\_PdelayResponder- Structure to capture

106 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

**Element**

d

... **Block N** (= StbMTime-Validation-RecordTable-BlockCount-1)

c

c

d

...

<span id="page-105-0"></span>**[SWS\_StbM\_00523]**

dFor each Time Base, which

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

to [\[SWS\\_StbM\\_00559\]](#page-105-2)), which holds

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

**Element**

• N blocks (refer to [\[SWS\\_StbM\\_00470\]](#page-106-1))

AUTOSAR CP R24-11

recording data of a PdelayInitiator

**Block N** (= StbMTime-Validation-RecordTable-BlockCount-1)

<span id="page-106-2"></span>**[SWS\_StbM\_00624]**

dFor each Time Base if

corresponding Time Base.

Time Base.c

dEach

<span id="page-106-0"></span>**7.16.1.3 Common**

<span id="page-106-1"></span>**[SWS\_StbM\_00470]**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

(refer to [\[SWS\\_StbM\\_00557\]](#page-102-1))

(refer to [\[SWS\\_StbM\\_00560\]](#page-103-2))

(refer to [\[SWS\\_StbM\\_00558\]](#page-105-1))

(refer to [\[SWS\\_StbM\\_00559\]](#page-105-2))

[RecordTableBlockCount](#page-259-0).c

• Slave Validation Record Table

• Master Validation Record Table

• Pdelay Initiator Validation Record Table

• Pdelay Responder Validation Record Table

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

• Time Validation is enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-101-2))

• and [pathDelay](#page-125-5) member of parameter [measureDataPtr](#page-136-7) of [StbM\\_BusSet-](#page-136-1)

then the StbM shall set the [PDELAY\\_EXCEEDED](#page-194-10) bit in the timeBaseStatus of the

If pathDelay is less than or equal to the [StbMPdelayValidationThreshold](#page-257-0), StbM shall reset the [PDELAY\\_EXCEEDED](#page-194-10) bit in the timeBaseStatus of the corresponding

shall contain as many blocks as configured by [StbMTimeValidation-](#page-259-0)

107 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[GlobalTime](#page-136-1) greater than [StbMPdelayValidationThreshold](#page-257-0)

c

<span id="page-107-0"></span>**7.16.2 Time Validation Snapshot Conditions**

The StbM shall then shall set the value of the block element

dIf Time Validation is enabled for a Time Base (refer to [\[SWS\\_StbM\\_00465\]](#page-101-2)), upon invocation of StbM\_<bus>SetSlaveTimingData() the StbM shall copy the content of the structure, which is passed by parameter measureDataPtr, to the next free <bus>SlaveTimingData block of the "Slave Validation Record Table" of that Time

• <bus>SlaveTimingData.referenceGlobalTimestamp as TLSYNC (refer to

• <bus>SlaveTimingData.referenceLocalTimestamp as TVSYNC (refer to

(i.e., to the value of the Synclocal Time Tuple as set by the preceding call of [StbM\\_-](#page-136-1)

dIf no free block is available in the Slave Validation Record Table of a Time Base (refer to [\[SWS\\_StbM\\_00466\]](#page-101-3) (i.e., all blocks have been written and no notification via operation SetSlaveTimingData of port TimeBaseProviderNotification\_{bus}\_{TimeBase} has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invocation

dIf Time Validation is enabled for a Time Base (refer to [\[SWS\\_StbM\\_00465\]](#page-101-2)), upon invocation of StbM\_<bus>SetMasterTimingData the StbM shall copy the content of the structure, which is passed by parameter measureDataPtr, to the next free block <bus>MasterTimingData of the Master Validation Record Table of

dIf no free block is available in a Master Validation Record Table of a Time Base (refer to [\[SWS\\_StbM\\_00468\]](#page-103-0) (i.e., all blocks have been written and no

108 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-107-1"></span>**7.16.2.1 Time Slave/Master**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

Base (refer to [\[SWS\\_StbM\\_00466\]](#page-101-3).

[\[SWS\\_StbM\\_00438\]](#page-52-1)) and

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

of StbM\_<bus>SetSlaveTimingData.c

that Time Base (refer to [\[SWS\\_StbM\\_00468\]](#page-103-0).c

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

[\[SWS\\_StbM\\_00438\]](#page-52-1)).

[BusSetGlobalTime](#page-136-1)).c

<span id="page-107-3"></span>**[SWS\_StbM\_00472]**

<span id="page-107-4"></span>**[SWS\_StbM\_00473]**

<span id="page-107-5"></span>**[SWS\_StbM\_00474]**

<span id="page-107-2"></span>**[SWS\_StbM\_00471]**

notification via SetMasterTimingData of port TimeBaseProviderNotification\_{bus}\_{TB\_Name} has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invocation

**Note:** From the implementation point of view, this mechanism belongs to a ring buffer

concept in case data cannot be forwarded to the application fast enough.

• which has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-101-2)) and

the StbM shall check within each [StbM\\_MainFunction](#page-163-6) call, if new blocks (i.e., containing data that has not yet been passed to the application) have been written in the

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation SetSlaveTimingData of port TimeBaseProviderNoti-

The StbM shall pass the blocks starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

• which has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-101-2)) and

• for which the StbM is configured as a Time Master or Time Gateway

Validation Record Table (refer to [\[SWS\\_StbM\\_00468\]](#page-103-0).

block containing the newest data shall be passed last.c

the StbM shall check within each [StbM\\_MainFunction](#page-163-6), if new blocks (i.e., containing data that has not yet been passed to the application) have been written to the Master

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation SetMasterTimingData of port TimeBaseProviderNoti-

The StbM shall pass the blocks starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

109 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• for which the StbM is configured as a Time Slave or Time Gateway

Slave Validation Record Table (refer to [\[SWS\\_StbM\\_00466\]](#page-101-3).

block containing the newest data shall be passed last.c

of StbM\_<bus>SetMasterTimingData.c

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

fication\_{bus}\_{TimeBase}.

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

fication\_{bus}\_{TimeBase}.

<span id="page-108-0"></span>**[SWS\_StbM\_00475]**

dFor each Time Base,

<span id="page-108-1"></span>**[SWS\_StbM\_00476]**

dFor each Time Base,

dIf Time Validation is enabled for a Time Base (refer to [\[SWS\\_StbM\\_00465\]](#page-101-2)), upon invocation of [StbM\\_EthSetPdelayInitiatorData](#page-154-4) the StbM shall write the content of the structure, which is passed by parameter [measureDataPtr](#page-154-5), to the next free block pdelayInitiatorData of the corresponding Pdelay Initiator Valida-

dIf no free block is available in the Pdelay Initiator Validation Record Table of a Time Base (refer to [\[SWS\\_StbM\\_00522\]](#page-104-1) (i.e., all blocks have been written and no notification via operation [SetPdelayInitiatorData](#page-186-2) of port [TimeBase-](#page-175-2)[ProviderNotification\\_Eth](#page-175-2) has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invo-

tion Record Table of that Time Base (refer to [\[SWS\\_StbM\\_00522\]](#page-104-1).c

• has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-101-2)) and

• is mapped to a Slave Communication Port on an Ethernet Time Domain,

the StbM shall check within each [StbM\\_MainFunction](#page-163-6), if new blocks (i.e., containing data that has not yet been passed to the application) have been written to the Pdelay Initiator Validation Record Table of a Time Base (refer to

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation [SetPdelayInitiatorData](#page-186-2) of port [TimeBaseProvider-](#page-175-2)

The StbM shall pass the blocks starting with the block containing the oldest data and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

dIf Time Validation is enabled for a Time Base (refer to [\[SWS\\_StbM\\_00465\]](#page-101-2)), upon invocation of [StbM\\_EthSetPdelayResponderData](#page-155-5) the StbM shall write the content

110 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-109-0"></span>**7.16.2.2 Pdelay Initiator/Responder**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

cation of [StbM\\_EthSetPdelayInitiatorData](#page-154-4).c

block containing the newest data shall be passed last.c

<span id="page-109-1"></span>**[SWS\_StbM\_00478]**

<span id="page-109-4"></span>**[SWS\_StbM\_00524]**

<span id="page-109-2"></span>**[SWS\_StbM\_00479]**

[\[SWS\\_StbM\\_00522\]](#page-104-1).

[Notification\\_Eth](#page-175-2).

<span id="page-109-3"></span>**[SWS\_StbM\_00480]**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

dFor each Time Base, which

of the structure, which is passed by parameter [measureDataPtr](#page-155-6), to the next free block PdelayResponderData of the corresponding Pdelay Responder Valida-

dIf no free block is available in the Pdelay Responder Validation Record Table of a Time Base (refer to [\[SWS\\_StbM\\_00523\]](#page-105-0) (i.e., all blocks have been written and no notification via operation [SetPdelayResponderData](#page-187-2) of port [TimeBase-](#page-175-2)[ProviderNotification\\_Eth](#page-175-2) has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invo-

tion Record Table of that Time Base (refer to [\[SWS\\_StbM\\_00523\]](#page-105-0).c

• has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-101-2)) and

Responder Validation Record Table (refer to [\[SWS\\_StbM\\_00523\]](#page-105-0).

• is mapped to a Master Communication Port on an Ethernet Time Domain,

the StbM shall check within each [StbM\\_MainFunction](#page-163-6), if new blocks (i.e., containing data that has not yet been passed to the application) have been written to the Pdelay

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation [SetPdelayResponderData](#page-187-2) of port [TimeBaseProvider-](#page-175-2)

The StbM shall pass the blocks starting with the block containing the oldest data and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

111 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-110-3"></span>**[SWS\_StbM\_00525]**

<span id="page-110-2"></span>**[SWS\_StbM\_00481]**

[Notification\\_Eth](#page-175-2).

<span id="page-110-0"></span>**7.16.2.3 Common**

<span id="page-110-1"></span>**[SWS\_StbM\_00477]**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

(refer to [\[SWS\\_StbM\\_00466\]](#page-101-3))

(refer to [\[SWS\\_StbM\\_00468\]](#page-103-0))

dFor each Time Base, which

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

cation of [StbM\\_EthSetPdelayResponderData](#page-155-5).c

block containing the newest data shall be passed last.c

dThe StbM shall ensure data integrity of the blocks in the

• Slave Validation Record Table

• Master Validation Record Table

• Pdelay Initiator Validation Record Table

• Pdelay Responder Validation Record Table

If the StbM detects any inconsistency it raises a status flag.

If a block is currently being overwritten, it shall not be passed to the application.

<span id="page-111-0"></span>**7.16.3 Monitoring the progression of the Local Instance of Global Time**

If a block is currently passed to the application, it shall not be overwritten until pro-

If the Primary and Fallback [Virtual Local Time](#page-18-1) both are present, the StbM can use the the Fallback [Virtual Local Time](#page-18-1) to monitor the Primary [Local In](#page-16-1)[stance of the Global Time](#page-16-1) and with that the underlying Primary [Virtual Lo-](#page-18-1)

• and the Fallback [Virtual Local Time](#page-18-1) is valid (i.e., [StbM\\_GetFallback-](#page-131-4)

• and the Primary [Virtual Local Time](#page-18-1) is valid (i.e., [StbM\\_GetCurrentVir-](#page-130-5)

when the StbM is about to update the [Main Time Tuple](#page-16-4) for the Time Base (refer to

1. save the current [Main Time Triple](#page-16-9) of the Time Base as the **previous** [Main](#page-16-9)

2. update the **current** [Main Time Tuple](#page-16-4) of the Time Base (refer to

**Note:** The previous [Main Time Triple](#page-16-9) is only updated when the Primary [Virtual](#page-18-1)

112 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

(refer to [\[SWS\\_StbM\\_00522\]](#page-104-1))

(refer to [\[SWS\\_StbM\\_00523\]](#page-105-0)).

cessed by the application.c

[cal Time](#page-18-1).

<span id="page-111-1"></span>**[SWS\_StbM\_00599]**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00041](#page-26-0)

• Time Validation is enabled

[\[SWS\\_StbM\\_00433\]](#page-40-0))

[Local Time](#page-18-1) is available.

c

dFor Synchronized and a Pure Local Time Base if

[VirtualLocalTime](#page-131-4) returns E\_OK),

[\[SWS\\_StbM\\_00433\]](#page-40-0)) then the StbM shall in that order

[Time Triple](#page-16-9) [TLMain(prev), TVMain(prev), TVFallback\_Main(prev)]

[tualLocalTime](#page-130-5) returns E\_OK),

<span id="page-112-0"></span>**[SWS\_StbM\_00596]**

Time Base

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00040](#page-26-2)

• Time Validation is enabled

fer to [\[SWS\\_StbM\\_00599\]](#page-111-1))

achieve freedom from interference.

*Status:* DRAFT

[of the Global Time](#page-16-1) (TL).

*Upstream requirements:* [RS\\_TS\\_00040](#page-26-2)

<span id="page-112-1"></span>**[SWS\_StbM\_00597]**

dFor a Time Base

dFor Synchronized and a Pure Local Time Base if

• and the Primary [Virtual Local Time](#page-18-1) is valid (refer to [\[SWS\\_StbM\\_00437\]](#page-35-1))

• and the Fallback [Virtual Local Time](#page-18-1) is valid (refer to [\[SWS\\_StbM\\_00595\]](#page-38-1)),

T LM onitor = T LMain(prev) + (T VF allback − T VF allback\_Main(prev)) (7.4)

when the StbM updates the [Local Instance of the Global Time](#page-16-1) (TL) of the

using the **previous** [Main Time Tuple](#page-16-4) [TLMain(prev), TVMain(prev), TVFallback\_Main(prev)] (re-

**Rationale:** TLMonitor is calculated based on the **previous** [Main Time Triple](#page-16-9) to achieve freedom from interference, i.e., **current** [Main Time Triple](#page-16-9) and **previous** [Main Time Triple](#page-16-9) are separated in memory and if one got corrupted, this could still be detected based on the other one. Note however that there are also other means to

**Note:** Extrapolation for monitoring purposes currently does not support rate correction.

when the monitoring value (TLMonitor) has been updated (refer to [\[SWS\\_StbM\\_00596\]](#page-112-0)),

then the StbM shall compare TLMonitor to the current value of the [Local Instance](#page-16-1)

If the absolute value of the difference between TL and TLMonitor is greater than the threshold referenced by parameter [StbMMaxProgressionMismatchThreshold](#page-233-1), then the StbM shall set the [TIME\\_PROGRESSION\\_INCONSISTENCY](#page-195-3) bit in timebaseStatus, else the StbM shall reset the [TIME\\_PROGRESSION\\_INCONSISTENCY](#page-195-3) bit.c

113 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

if Time Validation is enabled (i.e., [StbMTimeValidation](#page-256-1) is configured)

then the StbM shall calculate a value TLMonitor for the Time Base according to

<span id="page-113-1"></span>**[SWS\_StbM\_00603]**

dFor a Time Base if

<span id="page-113-2"></span>**[SWS\_StbM\_00604]**

dFor a Time Base if

<span id="page-113-0"></span>**7.16.4 Rate validation**

issues.

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

in scenarios involving multiple clocks.

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

• Time Validation is enabled (i.e., [StbMTimeValidation](#page-256-1) is configured)

• Time Validation is not enabled (i.e., [StbMTimeValidation](#page-256-1) is not configured)

Rate Validation is to establish a robust framework for clock synchronization, particularly

Clocks in a system can experience variations in their rates from effects like rate jitter, or rate wander. Jitter describes a short-term frequency variation while the term wander is typically used to describe rather long-term frequency variations or drift. These variations, if left unchecked, could lead to inaccurate timekeeping and synchronization

By comparing the elapsed time measurements (∆TGValidation) from the Global Time Master clock and (∆TVValidation) from the local clock of a Time Slave (which

114 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• **Master Clock (Global Time) vs. Local Clock (Virtual Local Time):**

• or the Primary or Fallback [Virtual Local Time](#page-18-1) are not available

then [StbM\\_GetCurrentSafeTime](#page-129-3) shall return E\_NOT\_OK.c

• and the Primary [Virtual Local Time](#page-18-1) is available

• and Fallback [Virtual Local Time](#page-18-1) is available

then [StbM\\_GetCurrentSafeTime](#page-129-3) shall return E\_OK and

• the current Primary [Virtual Local Time](#page-18-1),

• the current Fallback [Virtual Local Time](#page-18-1),

• the current timeBaseStatus.

• the current [Local Instance of the Global Time](#page-16-1),

is inherently done upon rate correction), the system can assess if the clock deviation between Master and Slave is exceeding a predefined threshold. This check helps to catch potential discontinuities in the local clock's timekeeping capabilities. A central entity could even figure out whether the Master or a Slave clock is running unstable by evaluating measurements from several Slave against the

• **Master Clock (Global Time) vs. Synchronized Clock (Local Instance of**

The process involves comparing the elapsed time measurements of the master clock (∆TGValidation) with the synchronized clock (∆TLValidation). This comparison verifies the accuracy of the synchronization process and identifies any discrep-

• **Local Clock (Virtual Local Time) vs. Synchronized Clock (Local Instance of**

Another comparison is made between the elapsed time measurements of the local clock (∆TVValidation) and the synchronized clock (∆TLValidation). This check ensures that the local clock aligns with the synchronized time, contributing to

The objective is to create a comprehensive validation mechanism that confirms the alignment of different clocks, promoting accurate timekeeping and synchronization across the system. Upon receiving slave timing data via ([StbM\\_BusSetGlobalTime](#page-136-1)) from the Timesync module, StbM will perform rate validation if time validation support

• **Rate Jitter** according to [7.16.4.1](#page-114-0) ["Calculation of Rate Jitter"](#page-114-0)

• and **Rate Wander** according to [7.16.4.2](#page-116-0) ["Calculation of Rate Wander"](#page-116-0).

Rate Jitter refers to the variation or fluctuation in the rate at which a clock's time drifts

dFor a Time Slave of a Synchronized Time Base, if Time Validation is enabled, then the StbM shall calculate elapsed Global Time ∆TGValidation\_1 by using following formula:

115 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

∆T GV alidation\_<sup>1</sup> = T GRx(i) − T GRx(i−1) (7.5)

ancies between the master clock's time and the synchronized time.

Global Time Master.

**Global Time):**

**Global Time):**

consistent and reliable synchronization.

or deviates from the ideal time reference over time.

is on. Rate validation includes check for

<span id="page-114-0"></span>**7.16.4.1 Calculation of Rate Jitter**

<span id="page-114-1"></span>**[SWS\_StbM\_00612]**

with:

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

∆T VV alidation\_<sup>1</sup> = T VRx(i) − T VRx(i−1) (7.6)

T LV alidation\_<sup>1</sup> = T LSync(i) − T LSync(i−1) (7.7)

• TGRx(i): Value of Global Time member of the latest [Rx Time Tuple](#page-17-6)

c

with:

c

with:

c

<span id="page-115-0"></span>**[SWS\_StbM\_00613]**

<span id="page-115-1"></span>**[SWS\_StbM\_00614]**

following formula:

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

• TGRx(i): Value of Global Time member of the previous [Rx Time Tuple](#page-17-6)

dFor a Time Slave of a Synchronized Time Base if Time Validation is enabled, then the StbM shall calculate elapsed Virtual Local Time TVValidation\_1 by using following formula:

• TVRx(i): Value of Local Time member of the latest [Rx Time Tuple](#page-17-6)

• TVRx(i-1): Value of Local Time member of the previous [Rx Time Tuple](#page-17-6)

dFor a Time Slave of a Synchronized Time Base, if Time Validation is enabled, then the StbM shall calculate elapsed Local Instance of the Global Time TLValidation\_1 by using

• TLSync(i): Global Time member of the current [SyncLocal Time Tuple](#page-17-7).

• TLSync(i-1): Local Time member of the previous [SyncLocal Time Tuple](#page-17-7)

116 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• the progression of its [Local Instance of the Global Time](#page-16-1)

• and the Global Time Master's time with its own local clock.

For rate jitter sample calculation StbM will check both,

<span id="page-116-2"></span>**[SWS\_StbM\_00615]**

• and

tatus.c

<span id="page-116-1"></span>**[SWS\_StbM\_00616]**

dIf any one of the values

• TLSync(i-1)

• or TGRx(i-1)

• or TVRx(i-1)

N re-synchronizations.

rate wander.

*Status:* DRAFT

<span id="page-116-0"></span>**7.16.4.2 Calculation of Rate Wander**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

• the Time Validation is enabled

dFor a Time Slave of a Synchronized Time Base, if

**–** the absolute value of rate deviation

**–** or the absolute value of the rate deviation

exceeds the [StbMRateJitterThreshold](#page-257-1),

*Upstream requirements:* [RS\\_TS\\_00040,](#page-26-2) [RS\\_TS\\_00041,](#page-26-0) [RS\\_TS\\_00043](#page-27-1)

is not available, then the StbM shall not check for rate jitter.c

T GV alidation\_<sup>1</sup> T LV alidation\_<sup>1</sup>

T VV alidation\_<sup>1</sup> T LV alidation\_<sup>1</sup>

then the StbM shall set the [RATEJITTERWANDER\\_EXCEEDED](#page-195-7) bit within timeBaseS-

The overall Rate Wander is given by aggregating several "Rate Jitter Samples/Measurements". However, for validation purposes it is sufficient to consider only the instantaneous variation by evaluating the current value of the Rate Jitter in between two consecutive synchronizations (see [7.16.4.1](#page-114-0) ["Calculation of Rate Jitter"](#page-114-0)) and the current value of the rate wander, i.e., the frequency variation measured via an interval of

For StbM shall check both the progression of its [Local Instance of the Global](#page-16-1) [Time](#page-16-1) and the Global Time Master's time with its [Virtual Local Time](#page-18-1) to calculate

117 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

AUTOSAR CP R24-11

− 1 (7.8)

− 1 (7.9)

∆T GV alidation\_<sup>N</sup> = T GRx(i) − T GRx(i−N) (7.10)

∆T VV alidation\_<sup>N</sup> = T VRx(i) − T VRx(i−N) (7.11)

dFor a Time Slave of a Synchronized Time Base, if Time Validation is enabled, then the StbM shall further calculate elapsed global time at Global Time Master ∆TGValidation\_N

• TGRx(i): Value of Global Time member of the latest [Rx Time Tuple](#page-17-6)

• N: Index shift represented by parameter [StbMRateWanderIntervalWindow](#page-258-0)

dFor a Time Slave of a Synchronized Time Base, if Time Validation is enabled, then

• NN: Index shift as given by parameter [StbMRateWanderIntervalWindow](#page-258-0) that

dFor a Time Slave of a Synchronized Time Base, if Time Validation is enabled, then the StbM shall calculate elapsed [Local Instance of the Global Time](#page-16-1) TLValidation\_N

118 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

the StbM shall calculate elapsed [Virtual Local Time](#page-18-1) TVValidation\_N as:

• TGRx(i): Value of Local Time member of the latest [Rx Time Tuple](#page-17-6)

• TGRx(i-N): Value of Local Time member of the N

defines which sample of [Rx Time Tuple](#page-17-6) to take.

• TGRx(i-N): Value of Global Time member of the N

that defines which sample of [Rx Time Tuple](#page-17-6) to take.

<span id="page-117-0"></span>**[SWS\_StbM\_00617]**

current one

<span id="page-117-1"></span>**[SWS\_StbM\_00618]**

current one

<span id="page-117-2"></span>**[SWS\_StbM\_00619]**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

as:

with

c

with:

c

as:

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

AUTOSAR CP R24-11

th [Rx Time Tuple](#page-17-6) before the

th [Rx Time Tuple](#page-17-6) before the

∆T LV alidation\_<sup>N</sup> = T LSync(i) − T LSync(i−N) (7.12)

• TLSync(i): Value of the Global Time member of the latest [SyncLocal Time Tu-](#page-17-7)

• N: Index shift represented by parameter [StbMRateWanderIntervalWindow](#page-258-0)

not two consecutive values received by [StbM\\_BusSetGlobalTime](#page-136-1), as rate wander

dIf value of N, i.e., [StbMRateWanderIntervalWindow](#page-258-0) is configured as 0 StbM shall

119 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

th and and (i-N)th samples of TGRx, TVRx or TLSync, respectively, are

that defines which sample of the [SyncLocal Time Tuple](#page-17-7) to take.

• TLSync(i-N): Value of Global Time member of the N

monitors rate fluctuations over longer duration of time.

is not available, then the StbM shall not check for rate wander.c

*Upstream requirements:* [RS\\_TS\\_00040,](#page-26-2) [RS\\_TS\\_00041,](#page-26-0) [RS\\_TS\\_00043](#page-27-1)

dFor a Time Slave of a Synchronized Time Base, if

with:

c

[ple](#page-17-7).

**Note:** The i

<span id="page-118-1"></span>**[SWS\_StbM\_00620]**

<span id="page-118-2"></span>**[SWS\_StbM\_00621]**

dIf any one of the values

• TLSync(i-N)

• or TGRx(i-N)

• or TVRx(i-N)

<span id="page-118-0"></span>**[SWS\_StbM\_00622]**

• and

*Status:* DRAFT

• the Time Validation is enabled

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

disable the rate wander calculation.c

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

before the current one

AUTOSAR CP R24-11

th [SyncLocal Time Tuple](#page-17-7)

∆T GV alidation\_<sup>N</sup> ∆T LV alidation\_<sup>N</sup>

∆T VV alidation\_<sup>N</sup> ∆T LV alidation\_<sup>N</sup>

then the StbM shall set the [RATEJITTERWANDER\\_EXCEEDED](#page-195-7) bit within

are absent, then the StbM shall reset the [RATEJITTERWANDER\\_EXCEEDED](#page-195-7) flag.c

The Freshness Value (FV) refers to a monotonic counter that is used to ensure freshness of the authenticated time synchronization messages. Such a monotonic counter could be realized by means of individual message counters, called Freshness Counter, or by a time stamp value called Freshness Timestamp. Freshness Values are to be derived from a Freshness Value Manager (FVM). The role of StbM here is to act as an

More information about handling the FV can be found in [\[8,](#page-19-10) AUTOSAR Specification of

The FVM can be a SWC with which StbM will communicate through an Rte interface, or it can be a CDD, in which case the Api's need to be explicitly added in the StbM

dThe StbM shall support the Freshness Values for a Time Domain, if [StbM-](#page-267-0)

120 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**–** the absolute value of the rate deviation

**–** or the absolute value of the rate deviation

exceeds the [StbMRateWanderThreshold](#page-258-1),

• Rate Jitter error (refer to [\[SWS\\_StbM\\_00615\]](#page-116-2))

interface between the <Bus>TSyn modules and the FVM.

[QueryFreshnessValue](#page-267-0) is set to a value different than NONE.

• and Rate Wander error (refer to [\[SWS\\_StbM\\_00622\]](#page-118-0))

StbM\_TimeBaseStatus.c

dIf and only if both errors

*Status:* DRAFT

<span id="page-119-0"></span>**7.17 Freshness Value**

Secure Onboard Communication]

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

configuration.

c

<span id="page-119-1"></span>**[SWS\_StbM\_00541]**

*Upstream requirements:* [RS\\_TS\\_00043](#page-27-1)

<span id="page-119-2"></span>**[SWS\_StbM\_00623]**

AUTOSAR CP R24-11

− 1 (7.13)

− 1 (7.14)

<span id="page-120-0"></span>**[SWS\_StbM\_00542]**

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

• [StbM\\_GetTxFreshness](#page-158-4)

• [StbM\\_GetRxFreshness](#page-162-3)

• [GetTxFreshnessFct](#page-170-3)

• [GetRxFreshnessFct](#page-171-4)

<span id="page-120-1"></span>**[SWS\_StbM\_00543]**

• [SPduTxConfirmationFct](#page-168-4)

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

• [StbM\\_GetTxFreshness](#page-158-4)

• [StbM\\_GetRxFreshness](#page-162-3)

• [GetTxFreshness](#page-191-0)

• [GetRxFreshness](#page-190-0)

<span id="page-120-2"></span>**[SWS\_StbM\_00564]**

dIf

• [SPduTxConfirmation](#page-192-1)

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

• [StbM\\_SPduTxConfirmation](#page-161-3)

and return the same return value as those.c

interfaces, but return it, exactly as received, to the caller.

• [StbMQueryFreshnessValue](#page-267-0) is set to [CFUNC](#page-267-1)

and return the same return value as those.c

• [StbM\\_SPduTxConfirmation](#page-161-3)

dIf [StbMQueryFreshnessValue](#page-267-0) is set to CFUNC, the functions:

shall call the corresponding configurable interfaces (refer to chapter 8.6.3):

dIf [StbMQueryFreshnessValue](#page-267-0) is set to SERVICE, the functions:

shall call the corresponding service interfaces (refer to chapter 8.7.4):

**Rationale:** StbM should not take any action on the return of the configurable/service

• and [StbMProvideTxTruncatedFreshnessValue](#page-271-3) is set to false,

121 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

then StbM shall call [GetTxFreshnessFct](#page-170-3) within [StbM\\_GetTxFreshnessTrunc-](#page-159-4)

• and [StbMProvideTxTruncatedFreshnessValue](#page-271-3) is set to false,

• and [StbMProvideTxTruncatedFreshnessValue](#page-271-3) is set to true,

• and [StbMProvideTxTruncatedFreshnessValue](#page-271-3) is set to true,

<span id="page-121-0"></span>**7.18 Interaction with User Defined Timesync Module (CDD)**

then StbM shall call [GetTxFreshnessTruncData](#page-191-1) within [StbM\\_GetTxFresh-](#page-159-4)

**Note:** Details on how the FV is aligned can be found in SWS\_SecOC\_00220 in the [\[8,](#page-19-10)

User defined Time Base Providers are implemented by a CDD module. Details of the interaction between the StbM and such a CDD module are described in section "Interfacing with StbM module" of [\[9,](#page-19-11) "Complex Driver Design and Integration Guideline"].

122 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

then StbM shall call [GetTxFreshnessTruncDataFct](#page-169-3) within [StbM\\_GetTxFresh-](#page-159-4)

then StbM shall call [GetTxFreshness](#page-191-0) within [StbM\\_GetTxFreshnessTruncData](#page-159-4),

[Data](#page-159-4), and then do the truncation by itself.c

• [StbMQueryFreshnessValue](#page-267-0) is set to [SERVICE](#page-267-2)

• [StbMQueryFreshnessValue](#page-267-0) is set to [CFUNC](#page-267-1)

[nessTruncData](#page-159-4) in order to obtain the truncated FV.c

• [StbMQueryFreshnessValue](#page-267-0) is set to [SERVICE](#page-267-2)

[nessTruncData](#page-159-4) in order to obtain the truncated FV.c

Specification of Secure Onboard Communication].

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

and then do the truncation by itself.c

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

<span id="page-121-1"></span>**[SWS\_StbM\_00565]**

<span id="page-121-2"></span>**[SWS\_StbM\_00566]**

<span id="page-121-3"></span>**[SWS\_StbM\_00567]**

dIf

dIf

dIf

The StbM needs to ensure the precision of Synchronized Time Bases (i.e. the Global Time). Therefore, it needs to ensure processing APIs reporting current timestamps without any delay, even so APIs need to support Master/Satellite-approach according to [\[10,](#page-19-12) "Guide to BSW Distribution"]. This is only possible in a synchronous processing directly in the caller context. Means all these APIs are executed in different context and StbM needs to protect the access to according data with multi-core capable means.

dThe StbM module shall apply appropriate mechanisms to allow calls of its APIs from

**Note:** Parameter [StbMEcucPartitionRef](#page-229-0) references the partition, which the

dThe StbM module shall ensure to keep the synchronous contract of its APIs, even so

dFor any StbM API service other than [StbM\\_Init](#page-127-4) and [StbM\\_GetVersionInfo](#page-126-4) all out parameters shall remain untouched, if an error occurs during execution of that API

**Note:** For further details refer to the chapter 7.2 "Error Handling" in [\[4,](#page-19-6) SWS BSW

Section "Error Handling" of the document [\[4,](#page-19-6) SWS BSW General] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme

123 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

other partitions than its main function, e.g. by providing a StbM satellite.c

they are called in other partitions than StbM module is assigned to.c

<span id="page-122-0"></span>**7.19 Multicore Distribution**

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-29-1)

[StbM\\_MainFunction](#page-163-6) function is allocated to.

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-29-1)

<span id="page-122-4"></span>**[SWS\_StbM\_00513]**

<span id="page-122-5"></span>**[SWS\_StbM\_00514]**

<span id="page-122-1"></span>**7.20 Error Handling**

*Upstream requirements:* [RS\\_TS\\_00025](#page-25-2)

<span id="page-122-2"></span>**7.21 Error Classification**

General] and [Chapter](#page-124-0) [8](#page-124-0) for API specific error handling.

consisting of five error types which may occur in BSW modules.

<span id="page-122-3"></span>**[SWS\_StbM\_00199]**

service.c

<span id="page-123-10"></span><span id="page-123-9"></span><span id="page-123-8"></span><span id="page-123-7"></span><span id="page-123-6"></span>STBM\_E\_INIT\_FAILED 0x11

Based on this foundation, the following section specifies particular errors arranged in

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-28-1) [SRS\\_BSW\\_00385,](#page-28-2) [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_-](#page-28-4)

*Type of error Related error code Error value* API called with invalid time base ID STBM\_E\_PARAM 0x0A API called while StbM is not initialized STBM\_E\_UNINIT 0x0B API called with invalid pointer in parameter list STBM\_E\_PARAM\_POINTER 0x10

API not supported with current configuration STBM\_E\_SERVICE\_NOT\_SUPPORTED 0x12 API called with invalid timestamp STBM\_E\_PARAM\_TIMESTAMP 0x25 API called with invalid user data STBM\_E\_PARAM\_USERDATA 0x26

For details refer to the chapter 5.1.8 "Version Check" in [\[4,](#page-19-6) SWS BSW General].

124 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-123-5"></span>**[SWS\_StbM\_00041] Definiton of development errors in module StbM**

[00327,](#page-28-4) [SRS\\_BSW\\_00323](#page-27-3)

the respective subsections below.

<span id="page-123-0"></span>**7.21.1 Development Errors**

StbM\_Init called with an invalid configuration

<span id="page-123-1"></span>**7.21.2 Runtime Errors**

There are no runtime errors.

<span id="page-123-2"></span>**7.21.3 Production Errors**

<span id="page-123-4"></span>**7.22 Version Check**

There are no production errors.

<span id="page-123-3"></span>**7.21.4 Extended Production Errors**

There are no extended production errors.

d

pointer

c

<span id="page-124-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-27-4)

*Module Header File Imported Type*

Gpt Gpt.h Gpt\_ChannelType

Std Std\_Types.h Std\_ReturnType

Can Can\_GeneralTypes.h Can\_TimeStampType (draft)

In this chapter all types included from the following files are listed.

<span id="page-124-5"></span>**[SWS\_StbM\_00051] Definition of imported datatypes of module StbM**

Eth.h Eth\_RateDeviationStatusType (draft) Eth.h Eth\_RateDeviationType (draft) Eth\_GeneralTypes.h Eth\_TimeStampQualType (obsolete)

Eth\_GeneralTypes.h Eth\_TimeStampType (obsolete)

Os.h ScheduleTableStatusRefType Os.h ScheduleTableStatusType Os.h ScheduleTableType

Gpt.h Gpt\_ValueType

Os.h StatusType Os.h TickRefType Os.h TickType

Rte\_Os\_Type.h CounterType

Std\_Types.h Std\_VersionInfoType

<span id="page-124-4"></span>**[SWS\_StbM\_91017] Definition of Std\_ReturnType-extension for module StbM**

<span id="page-124-6"></span>*Range* STBM\_E\_BUSY 0x02 The function call failed because

125 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

the service is still busy

<span id="page-124-1"></span>**8.1 Imported types**

d

Eth

Os

c

d

<span id="page-124-2"></span>**8.2 Type definitions**

*Description* – *Available via* StbM.h

<span id="page-124-3"></span>**8.2.1 Extension to Std\_ReturnType**

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

c

d

c

d

c

*Elements*

*Elements*

<span id="page-125-0"></span>**8.2.2 StbM\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-29-2)

*Name* StbM\_ConfigType

<span id="page-125-1"></span>**8.2.3 StbM\_MeasurementType**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Name* StbM\_MeasurementType

<span id="page-125-7"></span><span id="page-125-5"></span>pathDelay

<span id="page-125-4"></span>rateDeviation

*Type* uint32

*Description* Structure which contains additional measurement data

*Kind* Structure

*Available via* StbM.h

*Kind* Structure

*Available via* StbM.h

<span id="page-125-3"></span>**[SWS\_StbM\_00249] Definition of datatype StbM\_ConfigType**

<span id="page-125-6"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the StbM module.

<span id="page-125-2"></span>**[SWS\_StbM\_00384] Definition of datatype StbM\_MeasurementType**

*Comment* Propagation delay in nanoseconds

*Comment* Rate deviation value as calculated by Timesync module

126 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Type* Eth\_RateDeviationType

<span id="page-126-0"></span>**8.3 Function definitions**

<span id="page-126-1"></span>**8.3.1 StbM\_GetVersionInfo**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-29-3)

*Syntax* void StbM\_GetVersionInfo (

*Description* Returns the version information of this module.

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00337](#page-28-1)

return if versioninfo is a NULL pointer (NULL\_PTR).c

)

*Service Name* StbM\_GetVersionInfo

*Service ID [hex]* 0x05

*Return value* None

*Available via* StbM.h

<span id="page-126-2"></span>**[SWS\_StbM\_00094]**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

This is a list of functions provided for upper layer modules.

<span id="page-126-3"></span>**[SWS\_StbM\_00066] Definition of API function StbM\_GetVersionInfo**

<span id="page-126-4"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to the memory location holding the version information of the module.

dIf development error detection for the StbM module is enabled the function [StbM\\_-](#page-126-4) [GetVersionInfo](#page-126-4) shall raise the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6) and

127 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-127-0"></span>**8.3.2 StbM\_Init**

*Service Name* StbM\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* StbM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void StbM\_Init (

)

d

c

been called.

<span id="page-127-2"></span>**[SWS\_StbM\_00100]**

<span id="page-127-3"></span>**[SWS\_StbM\_00121]**

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-28-6)

0 before any APIs of the StbM are called.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-28-6)

<span id="page-127-1"></span>**[SWS\_StbM\_00052] Definition of API function StbM\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-27-5) [SRS\\_BSW\\_00358,](#page-28-5) [SRS\\_BSW\\_00414](#page-29-2)

<span id="page-127-4"></span>[const StbM\\_ConfigType\\*](#page-125-6) ConfigPtr

The ECU State Manager calls the function [StbM\\_Init](#page-127-4) during the startup phase of the ECU in order to initialize the module. The StbM is not functional until this function has

dA static status variable denoting if the StbM is initialized shall be initialized with value

128 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

d[StbM\\_Init](#page-127-4) shall set the static status variable to a value not equal to 0.c

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

*Description* Initializes the Synchronized Time-base Manager

<span id="page-128-0"></span>**8.3.3 StbM\_GetCurrentTime**

*Service Name* StbM\_GetCurrentTime

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* StbM.h

<span id="page-128-2"></span>**[SWS\_StbM\_00196]**

[BaseId](#page-128-5), which is

• not configured or

<span id="page-128-3"></span>**[SWS\_StbM\_00197]**

• within the reserved value range.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

d

c

c

<span id="page-128-1"></span>**[SWS\_StbM\_00195] Definition of API function StbM\_GetCurrentTime**

[StbM\\_TimeTupleType\\*](#page-199-3) timeTuple, [StbM\\_UserDataType\\*](#page-202-4) userData

*Parameters (out)* timeTuple Current time tuple that is valid at this time

<span id="page-128-7"></span><span id="page-128-6"></span><span id="page-128-5"></span>userData User data of the Time Base

*Description* Returns a time tuple (Local time, Global time and Timebase status) and user data details Note:

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetCurrentTime](#page-128-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter [time-](#page-128-5)

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetCurrentTime](#page-128-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with a NULL

129 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

(i.e., the risk that the time stamp is outdated on return of the function call).

This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption

[TS\\_00031,](#page-25-6) [RS\\_TS\\_00014](#page-24-2)

*Syntax* Std\_ReturnType StbM\_GetCurrentTime (

*Parameters (in)* timeBaseId time base reference

*Return value* Std\_ReturnType E\_OK: successful

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

pointer for parameter [timeTuple](#page-128-6) or [userData](#page-128-7).c

*Upstream requirements:* [RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00030,](#page-25-5) [RS\\_-](#page-25-6)

<span id="page-128-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

<span id="page-129-0"></span>**8.3.4 StbM\_GetCurrentSafeTime**

*Service Name* StbM\_GetCurrentSafeTime (draft)

)

*Status:* DRAFT

*Service ID [hex]* 0x30

*Parameters (inout)* None

*Available via* StbM.h

*Status:* DRAFT

<span id="page-129-2"></span>**[SWS\_StbM\_00598]**

[timeBaseId](#page-129-4), which is

• not configured or

• within the reserved value range.

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

c

<span id="page-129-1"></span>**[SWS\_StbM\_91027] Definition of API function StbM\_GetCurrentSafeTime**

[TS\\_00031,](#page-25-6) [RS\\_TS\\_00014](#page-24-2)

*Syntax* Std\_ReturnType StbM\_GetCurrentSafeTime (

*Parameters (in)* timeBaseId time base reference

*Return value* Std\_ReturnType E\_OK: successful

function call).

**Tags:** atp.Status=draft

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00030,](#page-25-5) [RS\\_-](#page-25-6)

<span id="page-129-3"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

<span id="page-129-6"></span>userData User data of the Time Base

*Description* Returns a time triple (Local Time, Fallback Local Time, Global time and timebase status) and

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetCurrentSafeTime](#page-129-3) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter

130 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-129-5"></span><span id="page-129-4"></span>timeTriple Current time triple values (Current time , Current fallback time,

user data details. Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

and global time)

E\_NOT\_OK: failed

[StbM\\_TimeTripleType\\*](#page-200-5) timeTriple, [StbM\\_UserDataType\\*](#page-202-4) userData

<span id="page-130-4"></span>**[SWS\_StbM\_00605]**

d

c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

NULL pointer for parameter [timeTriple](#page-129-5) or [userData](#page-129-6)c

<span id="page-130-0"></span>**8.3.5 StbM\_GetCurrentVirtualLocalTime**

*Upstream requirements:* [RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00008](#page-23-2)

*Syntax* Std\_ReturnType StbM\_GetCurrentVirtualLocalTime (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

called with a NULL pointer for parameter [localTimePtr](#page-130-6).c

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Parameters (out)* localTimePtr Current Virtual Local Time value

*Description* Returns the Virtual Local Time of the referenced Time Base.

*Service Name* StbM\_GetCurrentVirtualLocalTime

<span id="page-130-7"></span>)

*Service ID [hex]* 0x1e

*Parameters (inout)* None

*Available via* StbM.h

<span id="page-130-2"></span>**[SWS\_StbM\_00444]**

<span id="page-130-3"></span>**[SWS\_StbM\_00445]**

a parameter [timeBaseId](#page-130-7), which

• is not configured or

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetCurrentSafeTime](#page-129-3) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with a

<span id="page-130-1"></span>**[SWS\_StbM\_91006] Definition of API function StbM\_GetCurrentVirtualLocalTime**

<span id="page-130-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId, [StbM\\_VirtualLocalTimeType\\*](#page-197-2) localTimePtr

<span id="page-130-6"></span>E\_NOT\_OK: failed

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetCurrentVirtual-](#page-130-5)[LocalTime](#page-130-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetCurrentVirtual-](#page-130-5)[LocalTime](#page-130-5) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with

131 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• is within the reserved value range.

<span id="page-131-0"></span>**8.3.6 StbM\_GetFallbackVirtualLocalTime**

*Upstream requirements:* [RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00008](#page-23-2)

*Service Name* StbM\_GetFallbackVirtualLocalTime (draft)

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

called with a NULL pointer for parameter localTimePtrc

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

)

*Syntax* Std\_ReturnType StbM\_GetFallbackVirtualLocalTime (

*Parameters (out)* localTimePtr Current Fallback Virtual Local Time value

*Description* Returns the Fallback Virtual Local Time of the referenced Time Base.

*Status:* DRAFT

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Available via* StbM.h

*Status:* DRAFT

*Status:* DRAFT

a parameter timeBaseId, which

<span id="page-131-2"></span>**[SWS\_StbM\_00625]**

<span id="page-131-3"></span>**[SWS\_StbM\_00626]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-131-1"></span>**[SWS\_StbM\_91029] Definition of API function StbM\_GetFallbackVirtualLocal**

<span id="page-131-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId, [StbM\\_VirtualLocalTimeType\\*](#page-197-2) localTimePtr

E\_NOT\_OK: failed

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetFallbackVirtual-](#page-131-4)[LocalTime](#page-131-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetFallbackVirtual-](#page-131-4)[LocalTime](#page-131-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with

132 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

c

**Time**

d

c

• is not configured or

<span id="page-132-0"></span>**8.3.7 StbM\_SetGlobalTime**

*Service Name* StbM\_SetGlobalTime

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

<span id="page-132-2"></span>**[SWS\_StbM\_00214]**

[BaseId](#page-132-5), which is

• not configured or

• within the reserved value range.

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

c

d

c

c

• is within the reserved value range

*Upstream requirements:* [RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00010](#page-23-5)

*Syntax* Std\_ReturnType StbM\_SetGlobalTime (

*Return value* Std\_ReturnType E\_OK: successful

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

<span id="page-132-1"></span>**[SWS\_StbM\_00213] Definition of API function StbM\_SetGlobalTime**

<span id="page-132-3"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId, [const StbM\\_TimeStampType\\*](#page-198-4) timeStamp, [const StbM\\_UserDataType\\*](#page-202-4) userData

<span id="page-132-5"></span><span id="page-132-4"></span>timeBaseId time base reference timeStamp New time stamp

<span id="page-132-6"></span>userData New user data (if not NULL)

*Description* Allows the Customers to set the new global time that has to be valid for the system, which will

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SetGlobalTime](#page-132-3) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter [time-](#page-132-5)

133 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

be sent to the busses. This function will be used if a Time Master is present in this ECU.

<span id="page-133-2"></span>**[SWS\_StbM\_00215]**

<span id="page-133-3"></span>**[SWS\_StbM\_00448]**

999999999 ns).c

d

<span id="page-133-4"></span>**[SWS\_StbM\_00449]**

pointer for parameter [timeStamp](#page-132-4).c

<span id="page-133-0"></span>**8.3.8 StbM\_UpdateGlobalTime**

*Upstream requirements:* [RS\\_TS\\_00010](#page-23-5)

*Service Name* StbM\_UpdateGlobalTime

)

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Syntax* Std\_ReturnType StbM\_UpdateGlobalTime (

*Return value* Std\_ReturnType E\_OK: successful

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SetGlobalTime](#page-132-3) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with a NULL

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SetGlobalTime](#page-132-3) shall report to DET the development error [STBM\\_E\\_PARAM\\_TIMESTAMP](#page-123-8), if called with a parameter [timeStamp](#page-132-4) that contains invalid elements (e.g., nanoseconds part >

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SetGlobalTime](#page-132-3) shall report to DET the development error [STBM\\_E\\_PARAM\\_USERDATA](#page-123-9), if called with an

invalid value of parameter [userData](#page-132-6), i.e., [userData](#page-132-6)->[userDataLength](#page-202-3) > 3.c

<span id="page-133-1"></span>**[SWS\_StbM\_00385] Definition of API function StbM\_UpdateGlobalTime**

<span id="page-133-7"></span><span id="page-133-6"></span>timeBaseId time base reference timeStamp New time stamp

<span id="page-133-8"></span>userData New user data (if not NULL)

E\_NOT\_OK: failed

5

134 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-133-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId, [const StbM\\_TimeStampType\\*](#page-198-4) timeStamp, [const StbM\\_UserDataType\\*](#page-202-4) userData

4 *Description* Allows the Customers to set the Global Time that will be sent to the buses. This function will be

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_UpdateGlobalTime](#page-133-5) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parame-

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_UpdateGlobalTime](#page-133-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_UpdateGlobalTime](#page-133-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_TIMESTAMP](#page-123-8), if called with a parameter [timeStamp](#page-133-7) that contains invalid elements (e.g., nanoseconds part >

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_UpdateGlobalTime](#page-133-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_USERDATA](#page-123-9), if called with an invalid value of parameter [userData](#page-133-8), i.e., [userData](#page-133-8)->[userDataLength](#page-202-3) > 3.c

135 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

immediate transmission of the Global Time.

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Available via* StbM.h

<span id="page-134-0"></span>**[SWS\_StbM\_00340]**

ter [timeBaseId](#page-133-6), which is

• not configured or

<span id="page-134-1"></span>**[SWS\_StbM\_00341]**

<span id="page-134-2"></span>**[SWS\_StbM\_00451]**

999999999 ns).c

<span id="page-134-3"></span>**[SWS\_StbM\_00452]**

• within the reserved value range.

a NULL pointer for parameter [timeStamp](#page-133-7).c

c

c

used if a Time Master is present in this ECU. Using UpdateGlobalTime will not lead to an

<span id="page-135-0"></span>**8.3.9 StbM\_SetUserData**

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• is not configured or

[SERVICE\\_NOT\\_SUPPORTED](#page-123-10).c

• is within the reserved value range.

<span id="page-135-2"></span>**[SWS\_StbM\_00219]**

[BaseId](#page-135-5), which

**StbM\_SetUserData**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

c

*Upstream requirements:* [RS\\_TS\\_00015](#page-24-4)

*Service Name* StbM\_SetUserData

)

*Syntax* Std\_ReturnType StbM\_SetUserData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

sent to the busses.

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

<span id="page-135-1"></span>**[SWS\_StbM\_00218] Definition of API function StbM\_SetUserData**

<span id="page-135-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

E\_NOT\_OK: failed

*Description* Allows the Customers to set the new User Data that has to be valid for the system, which will be

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SetUserData](#page-135-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter [time-](#page-135-5)

<span id="page-135-3"></span>**[SWS\_StbM\_00630] "Service Not Supported" Development Error for**

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, when [StbM\\_SetUserData](#page-135-4) is called for a Time Base for which the StbM is not configured as a Global Time Master, then [StbM\\_SetUserData](#page-135-4) shall report to DET the development error [STBM\\_E\\_](#page-123-10)

136 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[const StbM\\_UserDataType\\*](#page-202-4) userData

<span id="page-135-6"></span><span id="page-135-5"></span>userData New User Data

<span id="page-136-3"></span>**[SWS\_StbM\_00220]**

<span id="page-136-4"></span>**[SWS\_StbM\_00457]**

d

c

pointer for parameter [userData](#page-135-6).c

<span id="page-136-0"></span>**8.3.10 StbM\_BusSetGlobalTime**

*Service Name* StbM\_BusSetGlobalTime

)

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Syntax* Std\_ReturnType StbM\_BusSetGlobalTime (

*Return value* Std\_ReturnType E\_OK: successful

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SetUserData](#page-135-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with a NULL

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SetUserData](#page-135-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_USERDATA](#page-123-9), if called with an invalid

value of parameter [userData](#page-135-6), i.e., [userData](#page-135-6)->[userDataLength](#page-202-3) > 3.c

<span id="page-136-2"></span>**[SWS\_StbM\_00233] Definition of API function StbM\_BusSetGlobalTime** *Upstream requirements:* [RS\\_TS\\_00007,](#page-23-6) [RS\\_TS\\_00030,](#page-25-5) [RS\\_TS\\_00031,](#page-25-6) [RS\\_TS\\_00034](#page-25-3)

> <span id="page-136-8"></span><span id="page-136-6"></span>timeBaseId Time Base reference timeTuplePtr Rx Time Tuple

<span id="page-136-5"></span>userDataPtr New User Data (if not NULL)

E\_NOT\_OK: failed

137 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-136-7"></span>measureDataPtr New measurement data

*Description* Allows the Time Base Provider Modules to forward the Rx Time Tuple to the StbM.

<span id="page-136-1"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId, [const StbM\\_TimeTupleType\\*](#page-199-3) timeTuplePtr, [const StbM\\_UserDataType\\*](#page-202-4) userDataPtr, [const StbM\\_MeasurementType\\*](#page-125-7) measureDataPtr

<span id="page-137-0"></span>**[SWS\_StbM\_00234]**

ter [timeBaseId](#page-136-8), which

<span id="page-137-1"></span>**[SWS\_StbM\_00235]**

a NULL pointer for parameter

• [timeTuplePtr](#page-136-6)

<span id="page-137-2"></span>**[SWS\_StbM\_00455]**

part > 999999999 ns).c

<span id="page-137-3"></span>**[SWS\_StbM\_00456]**

[userDataLength](#page-202-3) > 3.c

• [measureDataPtr](#page-136-7)

c

c

• is not configured or

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

• refers to a Pure Local Time Base or

• is within the reserved value range

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_BusSetGlobalTime](#page-136-1) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parame-

**Note:** A parameter [timeBaseId](#page-136-8) within the reserved value range indicates legacy use.

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_BusSetGlobalTime](#page-136-1) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_BusSetGlobalTime](#page-136-1) shall report to DET the development error [STBM\\_E\\_PARAM\\_TIMESTAMP](#page-123-8), if called with a parameter [timeTuplePtr](#page-136-6) that references invalid timestamps (e.g., nanoseconds

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_BusSetGlobalTime](#page-136-1) shall report to DET the development error [STBM\\_E\\_PARAM\\_USERDATA](#page-123-9), if called with a parameter [userDataPtr](#page-136-5) that references an invalid length, i.e., [userDataPtr](#page-136-5)-[>](#page-202-3)

138 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-138-0"></span>**8.3.11 StbM\_GetRateDeviation**

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Service Name* StbM\_GetRateDeviation

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Available via* StbM.h

<span id="page-138-2"></span>**[SWS\_StbM\_00379]**

ter [timeBaseId](#page-138-5), which

<span id="page-138-3"></span>**[SWS\_StbM\_00380]**

• is not configured or

• is within the reserved value range.

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-138-5"></span>)

*Syntax* Std\_ReturnType StbM\_GetRateDeviation (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

*Description* Returns value of the current rate deviation of a Time Base

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

a NULL pointer for parameter [rateDeviation](#page-138-6).c

d

c

c

<span id="page-138-1"></span>**[SWS\_StbM\_00378] Definition of API function StbM\_GetRateDeviation**

*Parameters (out)* rateDeviation Value of the current rate deviation of a Time Base

<span id="page-138-6"></span>E\_NOT\_OK: failed

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetRateDeviation](#page-138-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parame-

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetRateDeviation](#page-138-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with

139 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-138-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId, [StbM\\_RateDeviationType\\*](#page-201-5) rateDeviation

<span id="page-139-0"></span>**8.3.12 StbM\_SetRateCorrection**

*Upstream requirements:* [RS\\_TS\\_00018](#page-24-1)

*Service Name* StbM\_SetRateCorrection

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

<span id="page-139-2"></span>**[SWS\_StbM\_00391]**

[timeBaseId](#page-139-6), which

<span id="page-139-3"></span>**[SWS\_StbM\_00392]**

• is not configured or

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType StbM\_SetRateCorrection (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

Base, i.e., it is not allowed to call [StbM\\_SetRateCorrection](#page-139-4).c

not).

• is within the reserved value range.

d

c

c

<span id="page-139-1"></span>**[SWS\_StbM\_00390] Definition of API function StbM\_SetRateCorrection**

<span id="page-139-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId, [StbM\\_RateDeviationType](#page-201-5) rateDeviation

<span id="page-139-6"></span><span id="page-139-5"></span>rateDeviation Value of the applied rate deviation

*Description* Allows to set the rate of a Synchronized Time Base (being either a Pure Local Time Base or

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SetRateCorrection](#page-139-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SetRateCorrection](#page-139-4) shall report to DET the development error [STBM\\_E\\_SERVICE\\_NOT\\_SUPPORTED](#page-123-10), if [StbMAllowMasterRateCorrection](#page-241-0) is set to FALSE for the corresponding Time

140 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

<span id="page-140-0"></span>**8.3.13 StbM\_GetTimeLeap**

d

c

c

*Upstream requirements:* [RS\\_TS\\_00005](#page-23-4)

*Service Name* StbM\_GetTimeLeap

*Service ID [hex]* 0x13

*Parameters (inout)* None

*Available via* StbM.h

• is not configured or

<span id="page-140-2"></span>**[SWS\_StbM\_00268]**

<span id="page-140-3"></span>**[SWS\_StbM\_00269]**

[BaseId](#page-140-6), which

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-140-6"></span>)

*Description* Returns value of Time Leap.

• refers to a Pure Local Time Base or

• is within the reserved value range.

pointer for parameter [timeJump](#page-140-5).c

*Syntax* Std\_ReturnType StbM\_GetTimeLeap (

*Parameters (in)* timeBaseId Time Base reference

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Parameters (out)* timeJump Time leap value *Return value* Std\_ReturnType E\_OK: successful

<span id="page-140-1"></span>**[SWS\_StbM\_00267] Definition of API function StbM\_GetTimeLeap**

[StbM\\_TimeDiffType\\*](#page-200-4) timeJump

<span id="page-140-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

<span id="page-140-5"></span>E\_NOT\_OK: failed

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetTimeLeap](#page-140-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter [time-](#page-140-6)

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetTimeLeap](#page-140-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with a NULL

141 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-141-0"></span>**8.3.14 StbM\_GetTimeBaseStatus**

*Upstream requirements:* [RS\\_TS\\_00005](#page-23-4)

*Service Name* StbM\_GetTimeBaseStatus

<span id="page-141-6"></span>)

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Available via* StbM.h

<span id="page-141-2"></span>**[SWS\_StbM\_00264]**

[timeBaseId](#page-141-6), which

<span id="page-141-3"></span>**[SWS\_StbM\_00386]**

• is not configured or

• is within the reserved value range.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType StbM\_GetTimeBaseStatus (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

NULL pointer for parameter [syncTimeBaseStatus](#page-141-5).c

d

c

c

<span id="page-141-1"></span>**[SWS\_StbM\_00263] Definition of API function StbM\_GetTimeBaseStatus**

<span id="page-141-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId, [StbM\\_TimeBaseStatusType\\*](#page-194-8) syncTimeBaseStatus

*Parameters (out)* syncTimeBaseStatus Status of the Synchronized (or Pure Local) Time Base

*Description* Returns detailed status information for a Synchronized (or Pure Local) Time Base.

<span id="page-141-5"></span>E\_NOT\_OK: failed

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetTimeBaseStatus](#page-141-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetTimeBaseStatus](#page-141-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with a

142 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-142-0"></span>**8.3.15 StbM\_CloneTimeBase**

d

c

c

*Upstream requirements:* [RS\\_TS\\_00038](#page-26-3)

*Service Name* StbM\_CloneTimeBase

*Service ID [hex]* 0x2b

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• is not configured or

• is within the reserved value range.

<span id="page-142-2"></span>**[SWS\_StbM\_00537]**

[BaseId](#page-142-4), which

*Parameters (in)*

)

*Sync/Async* Depends on configuration

*Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType StbM\_CloneTimeBase (

*Return value* Std\_ReturnType E\_OK: successful

Base (ECUC\_StbM\_00074).

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

<span id="page-142-1"></span>**[SWS\_StbM\_91012] Definition of API function StbM\_CloneTimeBase**

[StbM\\_CloneConfigType](#page-201-6) cloneCfg, [StbM\\_TimeBaseStatusType](#page-194-8) statusMask, [StbM\\_TimeBaseStatusType](#page-194-8) statusValue

<span id="page-142-3"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

<span id="page-142-4"></span>timeBaseId Destination Time Base for cloning

*Description* Copies Time Base data (current time, user data, rate corrction) from Source Time Base to

asynchronuously (deferred copy of Time Base).

<span id="page-142-6"></span><span id="page-142-5"></span>cloneCfg Refines how source Time Base is cloned to destination statusMask Status flags mask for definition of relevant status flags

<span id="page-142-7"></span>statusValue Status flags value define whether cloning shall take place

Destination Time Base. The Source Time Base is identified by the parameter StbMSourceTime

E\_NOT\_OK: failed

transmission of cloned Time Base value on the bus occurs asynchronuously.

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_CloneTimeBase](#page-142-3) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter [time-](#page-142-4)

143 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Stb?M\_?CloneTimeBase behaves synchronuously (immediate copy of Time Base) if DEFERRED\_COPY flag of parameter cloneCfg is set to true, otherwise it behaves

Note: Even, if configured to behave synchronuously (immediate copy of Time Base), actual

<span id="page-143-0"></span>**8.3.16 StbM\_SetCloningOffset**

*Upstream requirements:* [RS\\_TS\\_00038](#page-26-3)

*Service Name* StbM\_SetCloningOffset

*Service ID [hex]* 0x32

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

**StbM\_SetCloningOffset**

ter [timeBaseId](#page-143-5), which

• is not configured or

**StbM\_SetCloningOffset**

[SourceTimeBase](#page-239-0)) configured.c

• is within the reserved value range.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-143-5"></span>)

*Syntax* Std\_ReturnType StbM\_SetCloningOffset (

*Return value* Std\_ReturnType E\_OK: successful.

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

d

c

c

<span id="page-143-1"></span>**[SWS\_StbM\_91030] Definition of API function StbM\_SetCloningOffset**

<span id="page-143-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId, [const StbM\\_TimeStampType\\*](#page-198-4) timeOffset

E\_NOT\_OK: failed

*Parameters (in)* timeBaseId Time Base reference of the Destination Time Base timeOffset Offset value for cloning

*Description* Sets an offset time that will be added to the synchronized time when cloning a Time Base.

<span id="page-143-2"></span>**[SWS\_StbM\_00627] "Invalid Time Base Parameter" Development Error for**

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SetCloningOffset](#page-143-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parame-

<span id="page-143-3"></span>**[SWS\_StbM\_00628] "Service Not Supported" Development Error for**

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SetCloningOffset](#page-143-4) shall report to DET the development error [STBM\\_E\\_SERVICE\\_NOT\\_SUPPORTED](#page-123-10), if called for a Time Base, which has no Source Time Base (refer to parameter [StbM-](#page-239-0)

144 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-144-0"></span>**8.3.17 StbM\_StartTimer**

d

c

c

*Upstream requirements:* [RS\\_TS\\_00017](#page-24-0)

*Syntax* Std\_ReturnType StbM\_StartTimer (

*Return value* Std\_ReturnType E\_OK: successful

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Description* Sets a time value, which the Time Base value is compared against

)

*Service Name* StbM\_StartTimer

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• is not configured or

• is within the reserved value range.

[tomerId](#page-144-6), which is not configured.c

<span id="page-144-2"></span>**[SWS\_StbM\_00296]**

<span id="page-144-3"></span>**[SWS\_StbM\_00406]**

[seId](#page-144-5), which

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-144-1"></span>**[SWS\_StbM\_00272] Definition of API function StbM\_StartTimer**

<span id="page-144-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

<span id="page-144-6"></span>customerId unique identifier of a notification customer

E\_NOT\_OK: failed

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_StartTimer](#page-144-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter [timeBa-](#page-144-5)

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_StartTimer](#page-144-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter [cus-](#page-144-6)

145 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-144-7"></span>expireTime Time value relative to current Time Base value of the Notification Customer, when the Timer shall expire

[StbM\\_CustomerIdType](#page-203-4) customerId, [const StbM\\_TimeStampType\\*](#page-198-4) expireTime

<span id="page-144-5"></span>timeBaseId Time Base reference

<span id="page-145-3"></span>**[SWS\_StbM\_00298]**

<span id="page-145-4"></span>**[SWS\_StbM\_00556]**

ns).c

d

c

pointer of parameter [expireTime](#page-144-7).c

<span id="page-145-0"></span>**8.3.18 StbM\_GetSyncTimeRecordHead**

*Service Name* StbM\_GetSyncTimeRecordHead

<span id="page-145-6"></span>)

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Available via* StbM.h

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

<span id="page-145-2"></span>**[SWS\_StbM\_00320]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType StbM\_GetSyncTimeRecordHead (

*Parameters (in)* timeBaseId Time Base reference

*Parameters (out)* syncRecordTableHead Header of the table *Return value* Std\_ReturnType E\_OK: Table access done

Time Base.

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_StartTimer](#page-144-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with an invalid

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_StartTimer](#page-144-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_TIMESTAMP](#page-123-8), if called with a parameter [expireTime](#page-144-7) that contains invalid elements (e.g., nanoseconds part > 999999999

<span id="page-145-1"></span>**[SWS\_StbM\_00319] Definition of API function StbM\_GetSyncTimeRecordHead**

<span id="page-145-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

*Description* Accesses to the recorded snapshot data Header of the table belonging to the Synchronized

dThe function [StbM\\_GetSyncTimeRecordHead](#page-145-5) shall be pre compile time config-

146 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

urable ON/OFF by the configuration parameter [StbMTimeRecordingSupport](#page-228-0).c

[StbM\\_SyncRecordTableHeadType\\*](#page-203-5) syncRecordTableHead

<span id="page-145-7"></span>E\_NOT\_OK: Table contains no data or access invalid

<span id="page-146-2"></span>**[SWS\_StbM\_00394]**

<span id="page-146-3"></span>**[SWS\_StbM\_00405]**

c

d

c

rameter [timeBaseId](#page-145-6), which

• is not configured or

• refers to a Pure Local Time Base or

• is within the reserved value range.

<span id="page-146-0"></span>**8.3.19 StbM\_TriggerTimeTransmission**

*Service Name* StbM\_TriggerTimeTransmission

<span id="page-146-5"></span>)

*Service ID [hex]* 0x1c

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [RS\\_TS\\_00011](#page-24-7)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

with an invalid pointer of parameter [syncRecordTableHead](#page-145-7).c

*Syntax* Std\_ReturnType StbM\_TriggerTimeTransmission (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: Operation successful

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetSyncTimeRecord-](#page-145-5)[Head](#page-145-5) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a pa-

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetSyncTimeRecord-](#page-145-5)[Head](#page-145-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called

<span id="page-146-1"></span>**[SWS\_StbM\_00346] Definition of API function StbM\_TriggerTimeTransmission**

<span id="page-146-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId

*Description* Called by the <Upper Layer> to force the Timesync Modules to transmit the current Time Base again due to an incremented timeBaseUpdateCounter[timeBaseId]

147 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: Operation not successful

<span id="page-147-3"></span>**[SWS\_StbM\_00349]**

c

**Counter**

d

c

parameter [timeBaseId](#page-146-5), which

• refers to a Pure Local Time Base or

• is within the reserved value range.

<span id="page-147-0"></span>**8.3.20 StbM\_GetTimeBaseUpdateCounter**

*Service Name* StbM\_GetTimeBaseUpdateCounter

<span id="page-147-5"></span>)

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

parameter [timeBaseId](#page-147-5), which

• is not configured or

<span id="page-147-2"></span>**[SWS\_StbM\_00348]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 StbM\_GetTimeBaseUpdateCounter (

*Parameters (in)* timeBaseId Time Base reference

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [RS\\_TS\\_00011](#page-24-7)

• is not configured or

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_TriggerTimeTrans](#page-146-4)[mission](#page-146-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a

<span id="page-147-1"></span>**[SWS\_StbM\_00347] Definition of API function StbM\_GetTimeBaseUpdate**

<span id="page-147-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId

*Return value* uint8 Counter value belonging to the Time Base, that indicates a Time

immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetTimeBaseUpdate-](#page-147-4)[Counter](#page-147-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a

148 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Description* Allows the Timesync Modules to detect, whether a Time Base should be transmitted

Base update to the Timesync Modules

• refers to a Pure Local Time Base or

• is within the reserved value range.

<span id="page-148-1"></span>**[SWS\_StbM\_91002] Definition of API function StbM\_GetMasterConfig**

<span id="page-148-3"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId, [StbM\\_MasterConfigType\\*](#page-205-5) masterConfig

*Parameters (out)* masterConfig Indicates, if system wide master functionality is supported

*Description* Indicates if the functionality for a system wide master (e.g. StbM\_SetGlobalTime) for a given

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetMasterConfig](#page-148-3) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter [time-](#page-148-4)

149 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-148-5"></span>E\_NOT\_OK: failed

<span id="page-148-0"></span>**8.3.21 StbM\_GetMasterConfig**

*Upstream requirements:* [RS\\_TS\\_00029](#page-25-0)

*Service Name* StbM\_GetMasterConfig

*Service ID [hex]* 0x1d

*Parameters (inout)* None

*Available via* StbM.h

• is not configured or

• is within the reserved value range.

<span id="page-148-2"></span>**[SWS\_StbM\_00415]**

[BaseId](#page-148-4), which

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-148-4"></span>)

*Syntax* Std\_ReturnType StbM\_GetMasterConfig (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

Time Base is available or not.

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

c

d

c

c

<span id="page-149-2"></span>**[SWS\_StbM\_00416]**

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

pointer for parameter [masterConfig](#page-148-5).c

<span id="page-149-0"></span>**8.3.22 StbM\_CanSetSlaveTimingData**

*Service Name* StbM\_CanSetSlaveTimingData (draft)

)

*Status:* DRAFT

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_CanTSyn.h

d

c

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetMasterConfig](#page-148-3) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with a NULL

<span id="page-149-1"></span>**[SWS\_StbM\_00484] Definition of API function StbM\_CanSetSlaveTimingData**

<span id="page-149-3"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

measureDataPtr New measurement data

*Description* Allows the CanTSyn Module to forward CAN specific details to the StbM.

[const StbM\\_CanTimeSlaveMeasurementType\\*](#page-210-2) measureDataPtr

E\_NOT\_OK: failed

150 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Upstream requirements:* [RS\\_TS\\_00030,](#page-25-5) [RS\\_TS\\_00031,](#page-25-6) [RS\\_TS\\_00034](#page-25-3)

*Syntax* Std\_ReturnType StbM\_CanSetSlaveTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

<span id="page-150-0"></span>**8.3.23 StbM\_ FrSetSlaveTimingData**

*Service Name* StbM\_FrSetSlaveTimingData (draft)

)

*Status:* DRAFT

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_FrTSyn.h

*Status:* DRAFT

*Service ID [hex]* 0x28

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-150-1"></span>**8.3.24 StbM\_EthSetSlaveTimingData**

*Service Name* StbM\_EthSetSlaveTimingData (draft)

)

d

c

d

<span id="page-150-2"></span>**[SWS\_StbM\_00485] Definition of API function StbM\_FrSetSlaveTimingData**

<span id="page-150-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

measureDataPtr New measurement data

<span id="page-150-3"></span>**[SWS\_StbM\_00486] Definition of API function StbM\_EthSetSlaveTimingData**

<span id="page-150-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

<span id="page-150-6"></span>measureDataPtr New measurement data

5

151 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[const StbM\\_EthTimeSlaveMeasurementType\\*](#page-208-2) measureDataPtr

*Upstream requirements:* [RS\\_TS\\_00030,](#page-25-5) [RS\\_TS\\_00031,](#page-25-6) [RS\\_TS\\_00034](#page-25-3)

*Syntax* Std\_ReturnType StbM\_EthSetSlaveTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Description* Allows the FrTSyn Module to forward Flexray specific details to the StbM.

[const StbM\\_FrTimeSlaveMeasurementType\\*](#page-209-2) measureDataPtr

E\_NOT\_OK: failed

*Upstream requirements:* [RS\\_TS\\_00030,](#page-25-5) [RS\\_TS\\_00031,](#page-25-6) [RS\\_TS\\_00034](#page-25-3)

*Syntax* Std\_ReturnType StbM\_FrSetSlaveTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

4

dThe function StbM\_<bus>SetSlaveTimingData shall be pre compile time configurable ON/OFF. If the corresponding <bus>TSyn module is configured with Time Validation Support enabled (refer to parameter <bus>TSynTimeValidationSupport in <bus>TSyn module) StbM\_<bus>SetSlaveTimingData shall be ON, otherwise

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, StbM\_<bus>SetSlaveTimingData shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a

**Note:** A parameter [timeBaseId](#page-150-6) within the reserved value range indicates legacy use.

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, StbM\_<bus>SetSlaveTimingData shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if

152 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

parameter timeBaseId, which does not refer to a Synchronized Time Base.c

*Description* Allows the EthTSyn Module to forward Ethernet specific details to the StbM.

E\_NOT\_OK: failed

*Parameters (inout)* None *Parameters (out)* None

<span id="page-151-0"></span>**[SWS\_StbM\_00487]**

<span id="page-151-1"></span>**[SWS\_StbM\_00488]**

<span id="page-151-2"></span>**[SWS\_StbM\_00489]**

c

OFF.c

*Available via* StbM\_EthTSyn.h

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

called with a NULL pointer for parameter measureDataPtr.c

<span id="page-152-0"></span>**8.3.25 StbM\_CanSetMasterTimingData**

*Service Name* StbM\_CanSetMasterTimingData (draft)

)

*Status:* DRAFT

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_CanTSyn.h

*Status:* DRAFT

*Service ID [hex]* 0x21

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-152-1"></span>**8.3.26 StbM\_FrSetMasterTimingData**

*Service Name* StbM\_FrSetMasterTimingData (draft)

)

d

c

d

<span id="page-152-2"></span>**[SWS\_StbM\_00490] Definition of API function StbM\_CanSetMasterTimingData**

<span id="page-152-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

measureDataPtr Measurement data

*Description* Provides CAN Timesyn module specific data for a Time Master to the StbM.

<span id="page-152-3"></span>**[SWS\_StbM\_00491] Definition of API function StbM\_FrSetMasterTimingData**

<span id="page-152-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

5

153 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

measureDataPtr Measurement data

[const StbM\\_FrTimeMasterMeasurementType\\*](#page-206-2) measureDataPtr

*Upstream requirements:* [RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00031,](#page-25-6) [RS\\_TS\\_00034](#page-25-3)

*Syntax* Std\_ReturnType StbM\_FrSetMasterTimingData (

*Parameters (in)* timeBaseId Time Base reference

[const StbM\\_CanTimeMasterMeasurementType\\*](#page-207-2) measureDataPtr

E\_NOT\_OK: failed

*Upstream requirements:* [RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00031,](#page-25-6) [RS\\_TS\\_00034](#page-25-3)

*Syntax* Std\_ReturnType StbM\_CanSetMasterTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

4

<span id="page-153-1"></span>**[SWS\_StbM\_00492] Definition of API function StbM\_EthSetMasterTimingData**

<span id="page-153-3"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

measureDataPtr Measurement data

*Description* Provides Ethernet Timesyn module specific data for a Time Master to the StbM.

[const StbM\\_EthTimeMasterMeasurementType\\*](#page-205-4) measureDataPtr

E\_NOT\_OK: failed

dThe function StbM\_<bus>SetMasterTimingData shall be pre compile time configurable ON/OFF. If the corresponding <bus>TSyn module is configured with Time Validation Support enabled (refer to parameter <bus>TSynTimeValidationSupport in <bus>TSyn module), StbM\_<bus>SetMasterTimingData shall be ON, otherwise

154 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Description* Provides Flexray Timesyn module specific data for a Time Master to the StbM.

E\_NOT\_OK: failed

*Parameters (inout)* None *Parameters (out)* None

c

d

c

.c

*Available via* StbM\_FrTSyn.h

*Status:* DRAFT

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None

<span id="page-153-2"></span>**[SWS\_StbM\_00493]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_EthTSyn.h

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

<span id="page-153-0"></span>**8.3.27 StbM\_EthSetMasterTimingData**

*Service Name* StbM\_EthSetMasterTimingData (draft)

)

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

*Upstream requirements:* [RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00031,](#page-25-6) [RS\\_TS\\_00034](#page-25-3)

*Syntax* Std\_ReturnType StbM\_EthSetMasterTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

<span id="page-154-2"></span>**[SWS\_StbM\_00494]**

<span id="page-154-3"></span>**[SWS\_StbM\_00495]**

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

<span id="page-154-0"></span>**8.3.28 StbM\_EthSetPdelayInitiatorData**

*Service Name* StbM\_EthSetPdelayInitiatorData (draft)

)

*Status:* DRAFT

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Description* –

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_EthTSyn.h

d

c

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

called with a NULL pointer for parameter measureDataPtr.c

*Syntax* Std\_ReturnType StbM\_EthSetPdelayInitiatorData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, StbM\_<bus>SetMasterTimingData shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, StbM\_<bus>SetMasterTimingData shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if

<span id="page-154-1"></span>**[SWS\_StbM\_00496] Definition of API function StbM\_EthSetPdelayInitiatorData**

<span id="page-154-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

<span id="page-154-6"></span><span id="page-154-5"></span>measureDataPtr Measurement data

[const StbM\\_PdelayInitiatorMeasurementType\\*](#page-211-2) measureDataPtr

E\_NOT\_OK: failed

155 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

parameter timeBaseId, which does not refer to a Synchronized Time Basec

dThe function [StbM\\_EthSetPdelayInitiatorData](#page-154-4) shall be pre compile time configurable ON/OFF. If the EthTSyn module is configured with Time Validation Support enabled (refer to parameter EthTSynTimeValidationSupport in EthTSyn module),

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_EthSetPdelayInitia](#page-154-4)[torData](#page-154-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_EthSetPdelayIni](#page-154-4)[tiatorData](#page-154-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6),

<span id="page-155-2"></span>**[SWS\_StbM\_00500] Definition of API function StbM\_EthSetPdelayResponder**

<span id="page-155-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId,

<span id="page-155-7"></span><span id="page-155-6"></span>measureDataPtr Measurement data

[const StbM\\_PdelayResponderMeasurementType\\*](#page-212-2) measureDataPtr

E\_NOT\_OK: failed

5

156 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

parameter [timeBaseId](#page-154-6), which does not refer to a Synchronized Time Basec

[StbM\\_EthSetPdelayInitiatorData](#page-154-4) shall be ON, otherwise OFF.c

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

<span id="page-155-0"></span>**8.3.29 StbM\_EthSetPdelayResponderData**

*Service Name* StbM\_EthSetPdelayResponderData (draft)

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

)

*Syntax* Std\_ReturnType StbM\_EthSetPdelayResponderData (

*Status:* DRAFT

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

if called with a NULL pointer for parameter [measureDataPtr](#page-154-5).c

<span id="page-155-1"></span>**[SWS\_StbM\_00497]**

<span id="page-155-3"></span>**[SWS\_StbM\_00498]**

<span id="page-155-4"></span>**[SWS\_StbM\_00499]**

**Data**

d

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

4

dThe function [StbM\\_EthSetPdelayResponderData](#page-155-5) shall be pre compile time configurable ON/OFF. If the EthTSyn module is configured with Time Validation Support enabled (refer to parameter EthTSynTimeValidationSupport in EthTSyn module),

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_EthSetPdelayRespon](#page-155-5)[derData](#page-155-5) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_EthSetPdelayRespon](#page-155-5)[derData](#page-155-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if

<span id="page-156-3"></span>**[SWS\_StbM\_91007] Definition of API function StbM\_GetBusProtocolParam**

<span id="page-156-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId, [StbM\\_ProtocolParamType\\*](#page-214-3) protocolParam

5

157 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

parameter [timeBaseId](#page-155-7), which does not refer to a Synchronized Time Basec

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323,](#page-27-3) [RS\\_TS\\_00034](#page-25-3)

called with a NULL pointer for parameter [measureDataPtr](#page-155-6)c

*Syntax* Std\_ReturnType StbM\_GetBusProtocolParam (

<span id="page-156-0"></span>**8.3.30 StbM\_GetBusProtocolParam**

*Upstream requirements:* [RS\\_TS\\_20069](#page-27-2)

*Service Name* StbM\_GetBusProtocolParam

)

*Service ID [hex]* 0x29

*Sync/Async* Synchronous *Reentrancy* Reentrant

[StbM\\_EthSetPdelayResponderData](#page-155-5) shall be ON, otherwise OFF.c

**Tags:** atp.Status=draft

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Description* –

<span id="page-156-1"></span>**[SWS\_StbM\_00501]**

<span id="page-156-4"></span>**[SWS\_StbM\_00502]**

<span id="page-156-2"></span>**[SWS\_StbM\_00503]**

c

d

*Available via* StbM\_EthTSyn.h

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

<span id="page-157-7"></span>4

*Parameters (out)* protocolParam structure to store received Follow\_Up information TLV parameters

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetBusProtocolParam](#page-156-5) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetBusProtocolParam](#page-156-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with a

<span id="page-157-1"></span>**[SWS\_StbM\_91008] Definition of API function StbM\_SetBusProtocolParam**

<span id="page-157-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-193-4) timeBaseId, [const StbM\\_ProtocolParamType\\*](#page-214-3) protocolParam

5

158 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-157-8"></span><span id="page-157-5"></span>protocolParam structure with Follow\_Up information TLV parameters

*Description* This API is used to get bus specific parameters from received Follow\_Up message

<span id="page-157-6"></span>E\_NOT\_OK: failed

*Parameters (in)* timeBaseId Id of referenced Time Base

*Return value* Std\_ReturnType E\_OK: successful

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

NULL pointer for parameter [protocolParam](#page-157-6).c

<span id="page-157-0"></span>**8.3.31 StbM\_SetBusProtocolParam**

*Upstream requirements:* [RS\\_TS\\_20069](#page-27-2)

*Service Name* StbM\_SetBusProtocolParam

)

*Service ID [hex]* 0x2a

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType StbM\_SetBusProtocolParam (

*Parameters (in)* timeBaseId Id of referenced Time Base

[timeBaseId](#page-157-7), which is not referring to a Synchronized Time Base.c

*Parameters (inout)* None

*Available via* StbM.h

<span id="page-157-2"></span>**[SWS\_StbM\_00518]**

<span id="page-157-3"></span>**[SWS\_StbM\_00519]**

c

d

4

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SetBusProtocolParam](#page-157-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SetBusProtocolParam](#page-157-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with a

E\_NOT\_OK: failed

*Return value* Std\_ReturnType E\_OK: successful

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

NULL pointer for parameter [protocolParam](#page-157-5).c

<span id="page-158-0"></span>**8.3.32 StbM\_GetTxFreshness**

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

*Service Name* StbM\_GetTxFreshness

*Service ID [hex]* 0x2c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* StbMFreshnessValue

)

<span id="page-158-6"></span>Length

*Syntax* Std\_ReturnType StbM\_GetTxFreshness (

*Available via* StbM.h

<span id="page-158-2"></span>**[SWS\_StbM\_00520]**

<span id="page-158-3"></span>**[SWS\_StbM\_00521]**

c

d

*Description* This API is used to set bus specific parameters of a Time Master

[timeBaseId](#page-157-8), which is not referring to a Synchronized Time Base.c

<span id="page-158-1"></span>**[SWS\_StbM\_91018] Definition of API function StbM\_GetTxFreshness**

<span id="page-158-4"></span>uint16 StbMFreshnessValueId, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

5

159 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Parameters (out)* StbMFreshnessValue Holds the current freshness value

<span id="page-158-7"></span><span id="page-158-5"></span>Holds the length of the provided freshness in bits

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this FreshnessValueId [STBM\\_E\\_BUSY](#page-124-6): The Freshness information can temporarily not

4

*Description* This API returns the freshness value from the Most Significant Bits in the first byte, of the

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetTxFreshness](#page-158-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter [StbM-](#page-158-5)

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetTxFreshness](#page-158-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with a NULL

<span id="page-159-1"></span>**[SWS\_StbM\_91014] Definition of API function StbM\_GetTxFreshnessTruncData**

<span id="page-159-4"></span>5

160 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

be provided.

*Return value* Std\_ReturnType E\_OK: request successful

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

[FreshnessValueId](#page-158-5), which is not configured.c

• [StbMFreshnessValueLength](#page-158-6)

<span id="page-159-0"></span>**8.3.33 StbM\_GetTxFreshnessTruncData**

*Service Name* StbM\_GetTxFreshnessTruncData

)

*Service ID [hex]* 0x2d

*Syntax* Std\_ReturnType StbM\_GetTxFreshnessTruncData (

uint16 StbMFreshnessValueId, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength, uint8\* StbMTruncatedFreshnessValue, uint32\* StbMTruncatedFreshnessValueLength

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

• [StbMFreshnessValue](#page-158-7)

*Available via* StbM.h

<span id="page-159-2"></span>**[SWS\_StbM\_00544]**

<span id="page-159-3"></span>**[SWS\_StbM\_00545]**

pointer for parameter

c

c

d

Freshness array, in big endian format.

Provides the truncated freshness length configured for this freshness. The caller may adapt the value if needed or can leave it unchanged if the configured length and provided length is the

Holds the truncated freshness to be included into the Secured

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this FreshnessValueId [STBM\\_E\\_BUSY](#page-124-6): The Freshness information can temporarily not

time sync message. The parameter is optional.

4

<span id="page-160-3"></span>same.

be provided. *Description* This interface is used by the StbM to obtain the current freshness value. The interface function

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetTxFresh](#page-159-4)[nessTruncData](#page-159-4) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetTxFresh](#page-159-4)[nessTruncData](#page-159-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-123-6)

161 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

provides also the truncated freshness transmitted in the secured time sync message.

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

*Parameters (inout)* Holds the length of the provided freshness in bits

StbMFreshnessValue

StbMTruncatedFreshness

*Return value* Std\_ReturnType E\_OK: request successful

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

[POINTER](#page-123-6), if called with a NULL pointer for parameter

• [StbMTruncatedFreshnessValueLength](#page-160-4)

• [StbMFreshnessValueLength](#page-160-2)

• [StbMTruncatedFreshnessValue](#page-160-5)

• [StbMFreshnessValue](#page-160-3)

with a parameter [StbMFreshnessValueId](#page-158-5), which is not configured.c

*Parameters (out)* StbMFreshnessValue Holds the current freshness value StbMTruncatedFreshness

<span id="page-160-2"></span>Length

<span id="page-160-5"></span>Value

<span id="page-160-4"></span>ValueLength

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* StbM.h

<span id="page-160-0"></span>**[SWS\_StbM\_00546]**

<span id="page-160-1"></span>**[SWS\_StbM\_00547]**

c

c

<span id="page-161-0"></span>**8.3.34 StbM\_SPduTxConfirmation**

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

*Service Name* StbM\_SPduTxConfirmation

*Service ID [hex]* 0x2e

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* StbM.h

<span id="page-161-2"></span>**[SWS\_StbM\_00548]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* void StbM\_SPduTxConfirmation (

d

c

<span id="page-161-1"></span>**[SWS\_StbM\_91015] Definition of API function StbM\_SPduTxConfirmation**

<span id="page-161-4"></span><span id="page-161-3"></span>uint16 StbMFreshnessValueId

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

has been initiated for transmission.

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

[StbMFreshnessValueId](#page-161-4), which is not configured.c

*Description* This interface is used by the StbM to indicate that the Secured Time Synchronization Message

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_SPduTxConfirmation](#page-161-3) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter

162 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Holds the truncated freshness value that was contained in the

sync message since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this FreshnessValueId [STBM\\_E\\_BUSY](#page-124-6): The Freshness information can temporarily not

Holds the length in bits of the truncated freshness value.

<span id="page-162-0"></span>**8.3.35 StbM\_GetRxFreshness**

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

*Service Name* StbM\_GetRxFreshness

)

Value

<span id="page-162-4"></span>Length

ValueLength

*Service ID [hex]* 0x2f

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* StbMFreshnessValue

*Available via* StbM.h

<span id="page-162-2"></span>**[SWS\_StbM\_00549]**

c

*Syntax* Std\_ReturnType StbM\_GetRxFreshness (

StbMTruncatedFreshness

StbMTruncatedFreshness

*Parameters (out)* StbMFreshnessValue Holds the current freshness value

*Description* This interface is used by the StbM to query the current freshness value.

*Return value* Std\_ReturnType E\_OK: request successful

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

[FreshnessValueId](#page-158-5), which is not configured.c

d

<span id="page-162-1"></span>**[SWS\_StbM\_91016] Definition of API function StbM\_GetRxFreshness**

<span id="page-162-3"></span>uint16 StbMFreshnessValueId,

uint16 StbMAuthVerifyAttempts, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength

const uint8\* StbMTruncatedFreshnessValue, uint32 StbMTruncatedFreshnessValueLength,

StbMFreshnessValueId Holds the identifier of the freshness value.

attempt.

be provided.

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetRxFreshness](#page-162-3) shall report to DET the development error [STBM\\_E\\_PARAM](#page-123-7), if called with a parameter [StbM-](#page-158-5)

163 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Secured time sync message.

StbMAuthVerifyAttempts Holds the number of authentication verify attempts of this time

<span id="page-162-5"></span>Holds the length in bits of the freshness value

<span id="page-163-5"></span>**[SWS\_StbM\_00550]**

pointer for parameter

c

d

c

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-28-3) [SRS\\_BSW\\_00323](#page-27-3)

• [StbMFreshnessValueLength](#page-162-4)

• [StbMFreshnessValue](#page-162-5)

<span id="page-163-0"></span>**8.4 Callback notifications**

No callback notifications defined.

<span id="page-163-1"></span>**8.5 Scheduled functions**

<span id="page-163-2"></span>**8.5.1 StbM\_MainFunction**

*Service Name* StbM\_MainFunction

*Service ID [hex]* 0x04

<span id="page-163-4"></span>**[SWS\_StbM\_00407]**

*Available via* SchM\_StbM.h

*Upstream requirements:* [SRS\\_BSW\\_00172](#page-27-6)

ration parameter [StbMMainFunctionPeriod](#page-228-1).c

*Syntax* void StbM\_MainFunction ( void )

dIf the switch [StbMDevErrorDetect](#page-227-1) is set to TRUE, [StbM\\_GetRxFreshness](#page-162-3) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER](#page-123-6), if called with a NULL

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-163-3"></span>**[SWS\_StbM\_00057] Definition of scheduled function StbM\_MainFunction**

*Description* This function will be called cyclically by a task body provided by the BSW Schedule. It will

dThe frequency of invocations of [StbM\\_MainFunction](#page-163-6) is determined by the configu-

164 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-163-6"></span>invoke the triggered customers and synchronize the referenced OS ScheduleTables.

*Upstream requirements:* [SRS\\_BSW\\_00172,](#page-27-6) [SRS\\_BSW\\_00373](#page-28-7)

parameters from received Follow\_Up message.

parameters of a Follow\_Up message prior transmission. The API is called within StbM\_SetBus ProtocolParam which provides the content of the

structure protocolParam.

<span id="page-164-3"></span>**[SWS\_StbM\_00107]**

<span id="page-164-0"></span>**8.6 Expected interfaces**

<span id="page-164-1"></span>**8.6.1 Mandatory interfaces**

<span id="page-164-2"></span>**8.6.2 Optional interfaces**

of the module.

ality of the module.

d

c

*Upstream requirements:* [RS\\_TS\\_00032,](#page-25-4) [SRS\\_BSW\\_00333](#page-28-8)

In this chapter all interfaces required from other modules are listed.

*Upstream requirements:* [SRS\\_BSW\\_00301,](#page-27-4) [SRS\\_BSW\\_00339](#page-28-9)

*API Function Header File Description*

synchronize the referenced OS ScheduleTable.c

dIf OS is configured as triggered customer, the function [StbM\\_MainFunction](#page-163-6) shall

**Note:** This section defines all interfaces, which are required to fulfill the core function-

<span id="page-164-4"></span>**[SWS\_StbM\_00058] Definition of mandatory interfaces required by module StbM**

EthTSyn\_GetProtocolParam EthTSyn.h This API is used to read FollowUp information TLV

EthTSyn\_SetProtocolParam EthTSyn.h This API is used to set FollowUp information TLV

This section defines all interfaces, which are required to fulfill an optional functionality

165 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Det\_ReportError Det.h Service to report development errors.

HW registers.

filled with 0.

**Tags:** atp.Status=draft

service to retrieve the current time value out of the

according to the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range, the remaining bits will be

Important Note: EthIf\_GetCurrentTime may be

counter (returning either the hardware timer ticks if counter is driven by hardware or the software ticks

current tick value and a previously read tick value.

synchronization count and start synchronization.

(also with respect to synchronization).

called within an exclusive area. **Tags:** atp.Status=obsolete

when user drives counter).

<span id="page-165-1"></span>**[SWS\_StbM\_00059] Definition of optional interfaces requested by module StbM**

CanIf\_GetCurrentTime (draft) CanIf.h This service calls the corresponding CAN Driver

EthIf\_GetCurrentTime (obsolete) EthIf.h Returns a time value out of the HW registers

GetCounterValue Os.h This service reads the current count value of a

GetElapsedValue Os.h This service gets the number of ticks between the

GetScheduleTableStatus Os.h This service queries the state of a schedule table

SyncScheduleTable Os.h This service provides the schedule table with a

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

**Note:** The return value of the callback C-APIs is defined as Std\_ReturnType to follow the signature of the corresponding service APIs. According to chapter 8.4 of [\[4,](#page-19-6) SWS BSW General] the caller, i.e. the StbM, can assume, that the callback will always

166 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Gpt\_GetTimeElapsed Gpt.h Returns the time already elapsed.

Gpt\_StartTimer Gpt.h Starts a timer channel.

*Upstream requirements:* [SRS\\_BSW\\_00301,](#page-27-4) [SRS\\_BSW\\_00339](#page-28-9)

*API Function Header File Description*

d

c

return E\_OK.

<span id="page-165-0"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

<span id="page-166-6"></span>E\_NOT\_OK: Table contains no data or access invalid

<span id="page-166-3"></span>**[SWS\_StbM\_00322] Definition of configurable interface SyncTimeRecordBlock**

[const StbM\\_SyncRecordTableBlockType\\*](#page-204-2) syncRecordTableBlock

<span id="page-166-0"></span>**8.6.3.1 SyncTimeRecordBlockCallback**

*Service Name* SyncTimeRecordBlockCallback<TimeBase>

*Parameters (in)* syncRecordTableBlock Block of the table

rameter [StbMSyncTimeRecordBlockCallback](#page-255-1).c

[SRS\\_BSW\\_00333](#page-28-8)

*Syntax* Std\_ReturnType StatusNotificationCallback<TimeBase> (

*Service Name* StatusNotificationCallback<TimeBase>

)

*Sync/Async* Synchronous

*Return value* Std\_ReturnType E\_OK: Table access done

Synchronized Time Base.

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

<span id="page-166-1"></span>**8.6.3.2 StatusNotificationCallback**

*Parameters (inout)* None *Parameters (out)* None

<span id="page-166-4"></span>**[SWS\_StbM\_00323]**

**back<TimeBase>**

*Syntax* Std\_ReturnType SyncTimeRecordBlockCallback<TimeBase> (

*Description* Provides a recorded snapshot data block of the measurement data table belonging to the

dThe function [SyncTimeRecordBlockCallback<TimeBase>](#page-166-6)shall be set by the pa-

<span id="page-166-2"></span>**[SWS\_StbM\_00285] Definition of configurable interface StatusNotificationCall-**

*Upstream requirements:* [RS\\_TS\\_00037,](#page-26-4) [RS\\_TS\\_00016,](#page-24-6) [SRS\\_BSW\\_00457,](#page-29-4) [SRS\\_BSW\\_00360,](#page-28-10)

[StbM\\_TimeBaseNotificationType](#page-195-8) eventNotification

<span id="page-166-5"></span>5

167 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

**Callback<TimeBase>**

d

c

d

<span id="page-167-5"></span>4

E\_NOT\_OK: failed

*Parameters (in)* eventNotification Holds the notification bits for the different Time Base related events

*Description* The callback notifies the customers, when a <TimeBase> related event occurs, which is

dThe status notification callback function shall be set by the parameter [StbMTimeNo-](#page-261-0)

**Note:** The event notification callback might be called in interrupt context only, if there

<span id="page-167-2"></span>**[SWS\_StbM\_00273] Definition of configurable interface <Customer>\_TimeNotifi-**

*Upstream requirements:* [RS\\_TS\\_00017,](#page-24-0) [SRS\\_BSW\\_00457,](#page-29-4) [SRS\\_BSW\\_00360,](#page-28-10) [SRS\\_BSW\\_-](#page-28-8)

*Syntax* Std\_ReturnType <Customer>\_TimeNotificationCallback<TimeBase> ( [StbM\\_TimeDiffType](#page-200-4) deviationTime

*Parameters (in)* deviationTime Difference time value when callback is called by StbM.

<span id="page-167-4"></span>E\_NOT\_OK: failed

*Description* This callback notifies the <Customer>, when a Time Base reaches the time value set by StbM\_

168 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

*Upstream requirements:* [RS\\_TS\\_00016](#page-24-6)

*Return value* Std\_ReturnType E\_OK: successful

enabled by the notification mask

is no callback configured in StbM which belongs to a SW-C.

<span id="page-167-0"></span>**8.6.3.3 <Customer>\_TimeNotificationCallback**

[00333](#page-28-8)

<span id="page-167-3"></span>)

*Service Name* <Customer>\_TimeNotificationCallback<TimeBase>

*Return value* Std\_ReturnType E\_OK: successful

StartTimer for the <TimeBase>

*Parameters (inout)* None *Parameters (out)* None

<span id="page-167-1"></span>**[SWS\_StbM\_00299]**

[tificationCallback](#page-261-0).c

**cationCallback<TimeBase>**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

*Parameters (inout)* None *Parameters (out)* None

c

d

c

dThe event notification callback function shall be set by the parameter [StbMTimeNo-](#page-261-0)

<span id="page-168-3"></span>**[SWS\_StbM\_91022] Definition of configurable interface SPduTxConfirmationFct**

*Description* This interface is used by the StbM to indicate that the Secured Time Synchronization Message

dThe [SPduTxConfirmationFct](#page-168-4) function shall be set by the parameter [StbMGet-](#page-265-0)

169 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-168-4"></span>uint16 StbMFreshnessValueId

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

has been initiated for transmission.

<span id="page-168-1"></span>**[SWS\_StbM\_00274]**

d

c

[tificationCallback](#page-261-0)c

*Upstream requirements:* [RS\\_TS\\_00017](#page-24-0)

<span id="page-168-0"></span>**8.6.3.4 SPduTxConfirmationFct**

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

*Service Name* SPduTxConfirmationFct

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* StbM\_Externals.h

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

[TxConfFreshnessValueFuncName](#page-265-0).c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-168-2"></span>**[SWS\_StbM\_00551]**

*Syntax* void SPduTxConfirmationFct (

)

Provides the truncated freshness length configured for this freshness. The caller may adapt the value if needed or can leave it unchanged if the configured length and provided length is the

Holds the truncated freshness to be included into the Secured

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this FreshnessValueId STBM\_E\_BUSY: The Freshness information can temporarily not

time sync message. The parameter is optional.

<span id="page-169-2"></span>**[SWS\_StbM\_91023] Definition of configurable interface GetTxFreshnessTrunc**

<span id="page-169-0"></span>**8.6.3.5 GetTxFreshnessTruncDataFct**

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

*Service Name* GetTxFreshnessTruncDataFct

)

Length

Value

*Available via* StbM\_Externals.h

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

[MGetTxTruncFreshnessValueFuncName](#page-266-0).c

<span id="page-169-1"></span>**[SWS\_StbM\_00552]**

ValueLength

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType GetTxFreshnessTruncDataFct (

StbMFreshnessValue

StbMTruncatedFreshness

*Return value* Std\_ReturnType E\_OK: request successful

*Parameters (out)* StbMFreshnessValue Holds the current freshness value StbMTruncatedFreshness

<span id="page-169-3"></span>uint16 StbMFreshnessValueId, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength, uint8\* StbMTruncatedFreshnessValue, uint32\* StbMTruncatedFreshnessValueLength

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

*Parameters (inout)* Holds the length of the provided freshness in bits

same.

be provided. *Description* This interface is used by the StbM to obtain the current freshness value. The interface function

dThe [GetTxFreshnessTruncDataFct](#page-169-3) function shall be set by the parameter [Stb-](#page-266-0)

170 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

provides also the truncated freshness transmitted in the secured time sync message.

**DataFct**

d

c

Holds the length of the provided freshness in bits

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this FreshnessValueId STBM\_E\_BUSY: The Freshness information can temporarily not

<span id="page-170-2"></span>**[SWS\_StbM\_91024] Definition of configurable interface GetTxFreshnessFct**

<span id="page-170-3"></span>uint16 StbMFreshnessValueId, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

be provided.

*Description* This API returns the freshness value from the Most Significant Bits in the first byte, of the

dThe [GetTxFreshnessFct](#page-170-3) function shall be set by the parameter [StbMGet-](#page-266-1)

171 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Parameters (out)* StbMFreshnessValue Holds the current freshness value

Freshness array, in big endian format

*Return value* Std\_ReturnType E\_OK: request successful

<span id="page-170-0"></span>**8.6.3.6 GetTxFreshnessFct**

d

c

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

*Service Name* GetTxFreshnessFct

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* StbMFreshnessValue

*Available via* StbM\_Externals.h

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

[TxFreshnessValueFuncName](#page-266-1).c

<span id="page-170-1"></span>**[SWS\_StbM\_00553]**

)

Length

*Syntax* Std\_ReturnType GetTxFreshnessFct (

Holds the truncated freshness value that was contained in the

sync message since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this FreshnessValueId STBM\_E\_BUSY: The Freshness information can temporarily not

Holds the length in bits of the truncated freshness value.

<span id="page-171-3"></span>**[SWS\_StbM\_91025] Definition of configurable interface GetRxFreshnessFct**

const uint8\* StbMTruncatedFreshnessValue, uint32 StbMTruncatedFreshnessValueLength,

StbMFreshnessValueId Holds the identifier of the freshness value.

attempt.

be provided

dThe [GetRxFreshnessFct](#page-171-4) function shall be set by the parameter [Stb-](#page-265-1)

This chapter defines the AUTOSAR Interfaces and Ports of the AUTOSAR Service

172 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Secured time sync message.

StbMAuthVerifyAttempts Holds the number of authentication verify attempts of this time

Holds the length in bits of the freshness value

<span id="page-171-4"></span>uint16 StbMFreshnessValueId,

uint16 StbMAuthVerifyAttempts, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength

<span id="page-171-0"></span>**8.6.3.7 GetRxFreshnessFct**

d

c

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

*Service Name* GetRxFreshnessFct

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* StbMFreshnessValue

*Available via* StbM\_Externals.h

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

[MGetRxFreshnessValueFuncName](#page-265-1).c

"Synchronized Time-base Manager" (StbM).

<span id="page-171-1"></span>**8.7 Service Interfaces**

<span id="page-171-2"></span>**[SWS\_StbM\_00554]**

*Parameters (in)*

)

Value

Length

ValueLength

*Syntax* Std\_ReturnType GetRxFreshnessFct (

StbMTruncatedFreshness

StbMTruncatedFreshness

*Parameters (out)* StbMFreshnessValue Holds the current freshness value

*Description* This interface is used by the StbM to query the current freshness value.

*Return value* Std\_ReturnType E\_OK: request successful

The interfaces and ports described here will be visible on the VFB and are used to generate the RTE between application software components and the Synchronized

<span id="page-172-3"></span>**[SWS\_StbM\_00244] Definition of Port GlobalTime\_Master\_{Name} provided by**

*Upstream requirements:* [RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00035,](#page-26-6) [RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00010,](#page-23-5) [RS\\_-](#page-24-4)

*Argument Value(s) Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase Identifier.value)}

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == TRUE )

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-172-4"></span>**[SWS\_StbM\_00248] Definition of Port GlobalTime\_Slave\_{Name} provided by**

*Upstream requirements:* [RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00030,](#page-25-5) [RS\\_TS\\_00031,](#page-25-6) [RS\\_TS\\_00035,](#page-26-6) [RS\\_-](#page-24-2)

*Argument Value(s) Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase Identifier.value)}

5

173 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

||({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == TRUE ))&& ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128)

Time-Base Manager.

<span id="page-172-0"></span>**8.7.1 Provided Ports**

**module StbM**

*Description* –

<span id="page-172-2"></span>**8.7.1.2 GlobalTime\_Slave**

*Name* GlobalTime\_Slave\_{Name}

**module StbM**

*Description* –

d

c

d

<span id="page-172-1"></span>**8.7.1.1 GlobalTime\_Master**

*Name* GlobalTime\_Master\_{Name}

[TS\\_00015](#page-24-4)

*Port Defined Type* [StbM\\_SynchronizedTimeBaseType](#page-193-4)

[TS\\_00014](#page-24-2)

*Port Defined Type* [StbM\\_SynchronizedTimeBaseType](#page-193-4)

*Kind* ProvidedPort *Interface* [GlobalTime\\_Slave\\_{Name}](#page-181-2)

*Kind* ProvidedPort *Interface* [GlobalTime\\_Master\\_{Name}](#page-178-3)

4

<span id="page-173-2"></span>**[SWS\_StbM\_00290] Definition of Port GlobalTime\_StatusEvent\_{TBName} pro-**

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationInterface)} == SR\_INTERFACE ||

TBName = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-173-3"></span>**[SWS\_StbM\_91004] Definition of Port StartTimer\_{TimeBase}\_{Customer} pro-**

*Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

*Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer/Stb

MNotificationCustomerId.value)} 5

174 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Type* [StbM\\_SynchronizedTimeBaseType](#page-193-4)

Identifier.value)}

*Type* [StbM\\_CustomerIdType](#page-203-4)

{ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationInterface)} == CALLBACK\_AND\_SR\_ INTERFACE)) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

*Variation* Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-173-0"></span>**8.7.1.3 GlobalTime\_StatusEvent**

*Upstream requirements:* [RS\\_TS\\_00035,](#page-26-6) [RS\\_TS\\_00016](#page-24-6)

*Kind* ProvidedPort *Interface* [StatusNotification](#page-177-5)

*Name* GlobalTime\_StatusEvent\_{TBName}

Identifier)} < 128)

**vided by module StbM**

*Description* –

<span id="page-173-1"></span>**8.7.1.4 StartTimer**

**vided by module StbM**

*Description* –

*Port Defined Argument Value(s)*

*Upstream requirements:* [RS\\_TS\\_00017](#page-24-0)

*Name* StartTimer\_{TimeBase}\_{Customer}

*Kind* ProvidedPort *Interface* [StartTimer](#page-184-4)

c

d

c

d

4

<span id="page-174-3"></span>**[SWS\_StbM\_00276] Definition of Port GlobalTime\_Time**

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer/StbMTimeNotification

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-174-4"></span>**[SWS\_StbM\_00387] Definition of Port MeasurementNotification\_{TBName} re-**

5

175 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Kind* RequiredPort *Interface* [MeasurementNotification\\_{TB\\_Name}](#page-185-4)

<span id="page-174-5"></span>Callback)}==NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

CName={ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer.SHORT-NAME)}

Customer = {ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer.SHORT-NAME)}

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128 TimeBase = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

c

d

c

d

<span id="page-174-0"></span>**8.7.2 Required Ports**

*Description* –

<span id="page-174-1"></span>**8.7.2.1 GlobalTime\_TimeEvent**

**Event\_{TBName}\_{CName} required by module StbM**

*Kind* RequiredPort *Interface* [TimeNotification](#page-184-5)

*Upstream requirements:* [RS\\_TS\\_00035,](#page-26-6) [RS\\_TS\\_00017](#page-24-0)

*Name* GlobalTime\_TimeEvent\_{TBName}\_{CName}

Identifier)} < 128)

<span id="page-174-2"></span>**8.7.2.2 GlobalTime\_Measurement**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Name* MeasurementNotification\_{TBName}

**quired by module StbM**

*Description* –

4 *Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE) &&

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-175-1"></span>**[SWS\_StbM\_00458] Definition of Port TimeBaseProviderNotification\_Eth\_{TB\_**

*Kind* RequiredPort *Interface* [TimeBaseProviderNotification\\_Eth\\_{TB\\_Name}](#page-186-3)

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

TSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)})) TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

176 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSynGlobalTimeDomain/Eth

Callback)}==NULL)

<span id="page-175-0"></span>**8.7.2.3 TimeBaseProviderNotification\_Eth**

*Name* TimeBaseProviderNotification\_Eth\_{TB\_Name} (draft)

<span id="page-175-2"></span>**Tags:** atp.Status=draft

**Name} required by module StbM** *Status:* DRAFT

*Description* –

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

c

d

c

({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == FALSE)) && ({ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) && ({ecuc(StbM/Stb MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeRecording/StbMSyncTimeRecordBlock

<span id="page-176-2"></span>**[SWS\_StbM\_00459] Definition of Port TimeBaseProviderNotification\_Fr\_{TB\_**

*Kind* RequiredPort *Interface* [TimeBaseProviderNotification\\_Fr\\_{TB\\_Name}](#page-187-3)

SynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}) TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

<span id="page-176-3"></span>**[SWS\_StbM\_00460] Definition of Port TimeBaseProviderNotification\_Can\_{TB\_**

*Kind* RequiredPort *Interface* [TimeBaseProviderNotification\\_Can\\_{TB\\_Name}](#page-189-2)

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

TSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}) TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

177 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(CanTSyn/CanTSynGlobalTimeDomain/Can

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSyn

<span id="page-176-0"></span>**8.7.2.4 TimeBaseProviderNotification\_Fr**

*Name* TimeBaseProviderNotification\_Fr\_{TB\_Name} (draft)

**Tags:** atp.Status=draft

<span id="page-176-1"></span>**8.7.2.5 TimeBaseProviderNotification\_Can**

*Name* TimeBaseProviderNotification\_Can\_{TB\_Name} (draft)

**Tags:** atp.Status=draft

**Name} required by module StbM** *Status:* DRAFT

*Description* –

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

**Name} required by module StbM** *Status:* DRAFT

*Description* –

d

c

d

c

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

<span id="page-177-4"></span>**[SWS\_StbM\_91019] Definition of Port FreshnessManagement required by mod-**

*Variation* ({ecuc(StbM/StbMFreshnessValueInformation/StbMQueryFreshnessValue)} == SERVICE })

<span id="page-177-3"></span>**[SWS\_StbM\_00286] Definition of SenderReceiverInterface StatusNotification**

*Type* [StbM\\_TimeBaseNotificationType](#page-195-8)

178 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-177-0"></span>**8.7.2.6 FreshnessManagement**

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

*Name* FreshnessManagement

<span id="page-177-1"></span>**8.7.3 Sender-Receiver Interfaces**

*Name* StatusNotification

*IsService* true *Variation* --

*Data Elements*

<span id="page-177-2"></span>**8.7.3.1 StatusNotification**

*Kind* RequiredPort *Interface* [FreshnessManagement](#page-190-1)

*Description* Port for the provision of freshness for StbM.

*Upstream requirements:* [RS\\_TS\\_00035,](#page-26-6) [RS\\_TS\\_00016](#page-24-6)

*Comment* Notification about a Time Base related status change

<span id="page-177-6"></span><span id="page-177-5"></span>eventNotification

*Variation* –

**ule StbM**

d

c

d

c

<span id="page-178-2"></span>**[SWS\_StbM\_00240] Definition of ClientServerInterface GlobalTime\_Mas-**

*Upstream requirements:* [RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00035,](#page-26-6) [RS\\_TS\\_00010,](#page-23-5) [RS\\_TS\\_00015,](#page-24-4) [RS\\_-](#page-24-7) [TS\\_00011,](#page-24-7) [RS\\_TS\\_20069,](#page-27-2) [RS\\_TS\\_00038](#page-26-3)

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == TRUE )

<span id="page-178-4"></span>Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-178-5"></span>1 E\_NOT\_OK Operation failed

*Comment* Copies Time Base data (current time, user data, rate correction) from Source Time Base to

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

*Comment* Refines how source Time Base is cloned to destination

*Comment* Status flags mask for definition of relevant status flags

*Comment* Status flags value define whether cloning shall take place

179 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-178-3"></span>|| ({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == TRUE )) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)}

Destination Time Base. The Source Time Base is identified by the parameter StbMSourceTime

SYNCHRONIZED) || ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

<span id="page-178-0"></span>**8.7.4 Client-Server-Interfaces**

*Name* GlobalTime\_Master\_{Name}

< 128)

cloneCfg

*Direction* IN

*Variation* – statusMask

*Direction* IN

*Variation* – statusValue

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-178-5)

*Possible Errors* 0 E\_OK Operation successful

Base (ECUC\_StbM\_00074)

Type)} == TBTYPE\_PURELOCAL)

*Type* [StbM\\_CloneConfigType](#page-201-6)

*Type* [StbM\\_TimeBaseStatusType](#page-194-8)

*Type* [StbM\\_TimeBaseStatusType](#page-194-8)

<span id="page-178-1"></span>**8.7.4.1 GlobalTime\_Master**

*Comment* – *IsService* true

*Operation* Clone

*Possible Errors* [E\\_OK](#page-178-4)

*Parameters*

*Mapped to API* [StbM\\_CloneTimeBase](#page-142-3)

**ter\_{Name}**

d

*Comment* Indicates in postbuild use case, if the StbM is actually configured as system wide master

*Type* [StbM\\_MasterConfigType](#page-205-5)

*Comment* Operation is used to set bus specific parameters for a Time Master

*Type* [StbM\\_ProtocolParamType](#page-214-3)

Time Base to a Destination Time Base.

*Type* [StbM\\_TimeStampType](#page-198-4)

*Comment* Offset value for cloning

*Type* [StbM\\_TimeStampType](#page-198-4)

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} != NULL

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

*Comment* Structure with Follow\_Up information TLV parameters

*Comment* Sets an offset time that will be added to the synchronized time when cloning from a Source

*Comment* Allows the Customers to set the Global Time that will be sent to the buses and modify HW

5

180 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

registers behind the providers, if supported. This function will be used if a Time Master is

Using SetGlobalTimecan lead to an immediate transmission of the Global Time.

SYNCHRONIZED) &&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSyn GlobalTimeDomain/EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}))

*Operation* GetMasterConfig

*Possible Errors* [E\\_OK](#page-178-4)

*Possible Errors* [E\\_OK](#page-178-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-178-4)

*Variation* –

*Parameters*

*Operation* SetGlobalTime

*Mapped to API* [StbM\\_SetGlobalTime](#page-132-3)

*Operation* SetCloningOffset

*Mapped to API* [StbM\\_SetCloningOffset](#page-143-4)

*Parameters*

*Parameters*

*Parameters*

*Mapped to API* [StbM\\_GetMasterConfig](#page-148-3)

*Operation* SetBusProtocolParam

*Mapped to API* [StbM\\_SetBusProtocolParam](#page-157-4)

masterConfig

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-178-5)

protocolParams

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-178-5)

timeOffset

*Direction* IN

*Variation* –

present in this ECU.

*Direction* IN

[E\\_NOT\\_OK](#page-178-5)

timeStamp

4

*Comment* Allows to set the rate of a Synchronized Time Base (being either a Pure Local Time Base or

*Comment* – *Variation* –

*Direction* IN *Comment* – *Variation* –

*Type* [StbM\\_UserDataType](#page-202-4)

*Type* [StbM\\_RateDeviationType](#page-201-5)

*Comment* Allows the Customers to set the User Data that will be sent to the buses.

*Type* [StbM\\_UserDataType](#page-202-4)

an incremented timeBaseUpdateCounter

*Comment* Allows the Customers to force the Timesync Modules to transmit the current Time Base due to

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

*Comment* Allows the Customers to set the Global Time that will be sent to the buses and modify HW

5

181 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

registers behind the providers, if supported. This function will be used if a Time Master is

Using UpdateGlobalTime will not lead to an immediate transmission of the Global Time.

*Comment* New user data

*Comment* Value of the applied rate deviation

userData

[E\\_NOT\\_OK](#page-178-5)

rateDeviation

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-178-5)

userData

*Direction* IN

*Variation* –

SYNCHRONIZED)

present in this ECU.

[E\\_NOT\\_OK](#page-178-5)

[E\\_NOT\\_OK](#page-178-5)

*Operation* TriggerTimeTransmission

*Mapped to API* [StbM\\_TriggerTimeTransmission](#page-146-4)

not).

*Mapped to API* [StbM\\_SetRateCorrection](#page-139-4)

*Possible Errors* [E\\_OK](#page-178-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-178-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-178-4)

*Possible Errors* [E\\_OK](#page-178-4)

*Operation* UpdateGlobalTime

*Operation* SetUserData

*Mapped to API* [StbM\\_SetUserData](#page-135-4)

*Parameters*

*Parameters*

*Operation* SetRateCorrection

4

<span id="page-181-1"></span>**[SWS\_StbM\_00247] Definition of ClientServerInterface GlobalTime\_**

*Upstream requirements:* [RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00035,](#page-26-6) [RS\\_TS\\_00014,](#page-24-2) [RS\\_TS\\_00017,](#page-24-0) [RS\\_-](#page-25-3)

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128 Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-181-4"></span><span id="page-181-3"></span>1 E\_NOT\_OK Operation failed

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

*Comment* Structure with Follow\_Up information TLV parameters 5

182 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

SYNCHRONIZED) &&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSyn GlobalTimeDomain/EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}))

*Comment* Operation is used to get bus specific parameters for a Time Master or Time Slave

*Type* [StbM\\_ProtocolParamType](#page-214-3)

<span id="page-181-2"></span>[TS\\_00034,](#page-25-3) [RS\\_TS\\_20069](#page-27-2)

*Possible Errors* 0 E\_OK Operation successful

*Mapped to API* [StbM\\_UpdateGlobalTime](#page-133-5)

timeStamp

userData

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-178-5)

*Type* [StbM\\_TimeStampType](#page-198-4)

*Type* [StbM\\_UserDataType](#page-202-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-178-4)

<span id="page-181-0"></span>**8.7.4.2 GlobalTime\_Slave**

*Name* GlobalTime\_Slave\_{Name}

*Operation* GetBusProtocolParam

*Mapped to API* [StbM\\_GetBusProtocolParam](#page-156-5)

protocolParams

*Direction* OUT

**Slave\_{Name}**

*Parameters*

*Comment* – *IsService* true

*Parameters*

c

d

4

*Comment* Returns a time triple (Local Time, Fallback Local Time, Global time and timebase status) and

*Comment* Returns the current Time Tuple [Local Time Base derived from Global Time Base; Virtual Local

Time] together with the user data of the Time Base

*Variation* –

user data details.

*Direction* OUT *Comment* – *Variation* –

*Direction* OUT *Comment* –

*Variation* –

*Type* [StbM\\_TimeTripleType](#page-200-5)

*Type* [StbM\\_UserDataType](#page-202-4)

*Type* [StbM\\_TimeTupleType](#page-199-3)

*Type* [StbM\\_UserDataType](#page-202-4)

timeTuple

userData

timeTuple

userData

*Direction* OUT *Comment* – *Variation* –

*Direction* OUT *Comment* –

*Comment* Returns value of the current rate deviation of a Time Base

*Type* [StbM\\_RateDeviationType](#page-201-5)

*Comment* Value of the current rate deviation of a Time Base

5

183 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Variation* –

[E\\_NOT\\_OK](#page-181-4)

rateDeviation

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-181-4)

*Possible Errors* [E\\_OK](#page-181-3)

*Variation* –

*Possible Errors* –

*Variation* –

*Possible Errors* [E\\_OK](#page-181-3)

*Variation* –

*Parameters*

*Operation* GetRateDeviation

*Mapped to API* [StbM\\_GetRateDeviation](#page-138-4)

*Parameters*

*Operation* GetCurrentTime

*Mapped to API* [StbM\\_GetCurrentTime](#page-128-4)

*Parameters*

*Operation* GetCurrentSafeTime

*Mapped to API* [StbM\\_GetCurrentSafeTime](#page-129-3)

4

*Comment* Reads the header of the table with recorded measurement data belonging to the Synchronized

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE)

MSyncTimeRecordBlockCallback)}==NULL)

*Comment* Header of the table

*Type* [StbM\\_SyncRecordTableHeadType](#page-203-5)

*Comment* Returns detailed status information for a Synchronized (or Pure Local) Time Base.

*Comment* Status of the Synchronized (or Pure Local) Time Base

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

184 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Type* [StbM\\_TimeBaseStatusType](#page-194-8)

&& ({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == FALSE)) && ({ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) && ({ecuc(Stb

M/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_ SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeRecording/Stb

*Possible Errors* [E\\_OK](#page-181-3)

*Possible Errors* [E\\_OK](#page-181-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-181-3)

*Possible Errors* [E\\_OK](#page-181-3)

*Operation* GetTimeLeap

*Comment* Returns value of time leap. *Mapped to API* [StbM\\_GetTimeLeap](#page-140-4)

*Operation* GetTimeBaseStatus

*Mapped to API* [StbM\\_GetTimeBaseStatus](#page-141-4)

*Parameters*

*Parameters*

*Parameters*

c

[E\\_NOT\\_OK](#page-181-4)

Time Base *Mapped to API* [StbM\\_GetSyncTimeRecordHead](#page-145-5)

syncRecordTableHead

*Direction* OUT

syncTimeBaseStatus

*Direction* OUT

*Variation* –

SYNCHRONIZED)

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-181-4)

*Type* [StbM\\_TimeDiffType](#page-200-4)

*Comment* Time leap value

timeJump

[E\\_NOT\\_OK](#page-181-4)

*Variation* –

[E\\_NOT\\_OK](#page-181-4)

*Operation* GetSyncTimeRecordHead

<span id="page-184-0"></span>**8.7.4.3 StartTimer**

d

*Upstream requirements:* [RS\\_TS\\_00017](#page-24-0)

*Comment* Interface, which starts a timer for a Time Base

notification callback.

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-184-7)

*Upstream requirements:* [RS\\_TS\\_00035,](#page-26-6) [RS\\_TS\\_00017](#page-24-0)

expireTime

*Name* StartTimer

*Operation* StartTimer

*Variation* –

*Possible Errors* [E\\_OK](#page-184-6)

<span id="page-184-1"></span>**8.7.4.4 TimeNotification**

*Name* TimeNotification

*IsService* true *Variation* --

*Parameters*

c

d

*Mapped to API* [StbM\\_StartTimer](#page-144-4)

*IsService* true *Variation* --

<span id="page-184-3"></span>**[SWS\_StbM\_00409] Definition of ClientServerInterface StartTimer**

*Possible Errors* 0 E\_OK Operation successful

*Type* [StbM\\_TimeStampType](#page-198-4)

<span id="page-184-2"></span>**[SWS\_StbM\_00275] Definition of ClientServerInterface TimeNotification**

*Comment* Notification, which indicates, that the timer has expired, which has been set by StartTimer

<span id="page-184-9"></span><span id="page-184-8"></span><span id="page-184-5"></span>1 E\_NOT\_OK Operation failed

185 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Possible Errors* 0 E\_OK Operation successful

<span id="page-184-7"></span><span id="page-184-6"></span><span id="page-184-4"></span>1 E\_NOT\_OK Operation failed

*Comment* Starts a StbM internal timer, which expires at the given expireTime and which triggers a time

*Comment* Notification, which indicates, that the timer has expired, which has been set by StbM\_StartTimer

<span id="page-185-1"></span>**[SWS\_StbM\_00339] Definition of ClientServerInterface MeasurementNotifica-**

*Comment* Notifies about the availability of a new recorded measurement data block belonging to the Time

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

<span id="page-185-5"></span>TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Variation* (ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) && ({ecuc(StbM/Stb

<span id="page-185-6"></span>1 E\_NOT\_OK Operation failed

*Comment* Provides the recorded snapshot data Block of the table belonging to the Synchronized Time

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

186 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Type* [StbM\\_SyncRecordTableBlockType](#page-204-2)

*Operation* NotifyTime

*Variation* –

*Possible Errors* [E\\_OK](#page-184-8)

**tion\_{TB\_Name}**

*IsService* true

*Possible Errors* [E\\_OK](#page-185-5)

<span id="page-185-0"></span>**8.7.4.5 MeasurementNotification**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Name* MeasurementNotification\_{TB\_Name}

<span id="page-185-4"></span>Base.

*Operation* SetSyncTimeRecordTable

Base. *Mapped to API* [SyncTimeRecordBlockCallback<TimeBase>](#page-166-6)

SYNCHRONIZED))

SYNCHRONIZED) syncRecordTableBlock

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-185-6)

*Comment* Block of the table

*Possible Errors* 0 E\_OK Operation successful

*Parameters*

c

d

*Parameters*

c

*Mapped to API* [<Customer>\\_TimeNotificationCallback<TimeBase>](#page-167-4)

*Type* [StbM\\_TimeDiffType](#page-200-4)

<span id="page-185-3"></span><span id="page-185-2"></span>deviationTime

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-184-9)

<span id="page-186-1"></span>**[SWS\_StbM\_00461] Definition of ClientServerInterface TimeBaseProviderNotifi-**

*Comment* Notifies about the availability of a new Ethernet specific data block recorded for the Time Base.

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

<span id="page-186-5"></span><span id="page-186-4"></span>1 E\_NOT\_OK Operation failed

*Variation* ({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* [StbM\\_EthTimeMasterMeasurementType](#page-205-4)

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSynGlobalTime Domain/EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}) TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-186-0"></span>**8.7.4.6 TimeBaseProviderNotification\_Eth**

*Name* TimeBaseProviderNotification\_Eth\_{TB\_Name} (draft)

<span id="page-186-3"></span>**Tags:** atp.Status=draft

Master)}!=NULL) measurementData

*Direction* IN

*Variation* –

<span id="page-186-2"></span>[E\\_NOT\\_OK](#page-186-5)

Slave)}!=NULL) measurementData

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-186-5)

*Comment* Block of the table

*Possible Errors* 0 E\_OK Operation successful

*Comment* Block of the table

*Comment* Provides the recorded data block for the pDelay Initiator of the Time Base.

*Variation* (({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* [StbM\\_PdelayInitiatorMeasurementType](#page-211-2)

187 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* Provides the recorded data block for the Time Master of the Time Base.

**cation\_Eth\_{TB\_Name}**

*IsService* true

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-186-4)

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-186-4)

*Parameters*

*Parameters*

d

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Operation* SetMasterTimingData

*Operation* SetPdelayInitiatorData

*Operation* SetPdelayResponderData

<span id="page-187-2"></span>Master)}!=NULL) measurementData

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-186-5)

Slave)}!=NULL) measurementData

*Direction* IN

*Variation* –

*Name* TimeBaseProviderNotification\_Fr\_{TB\_Name} (draft)

**Tags:** atp.Status=draft

[E\\_NOT\\_OK](#page-186-5)

<span id="page-187-0"></span>**8.7.4.7 TimeBaseProviderNotification\_Fr**

*Comment* Block of the table

*Comment* Block of the table

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

*Variation* ({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* [StbM\\_EthTimeSlaveMeasurementType](#page-208-2)

<span id="page-187-1"></span>**[SWS\_StbM\_00462] Definition of ClientServerInterface TimeBaseProviderNotifi-**

*Comment* Notifies about the availability of a new Flexray specific data block recorded for the Time Base.

<span id="page-187-3"></span>5

188 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-186-4)

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-186-4)

**cation\_Fr\_{TB\_Name}**

*IsService* true

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Operation* SetSlaveTimingData

*Parameters*

*Parameters*

c

d

*Comment* Provides the recorded data block for the pDelay Responder of the Time Base.

*Variation* (({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* [StbM\\_PdelayResponderMeasurementType](#page-212-2)

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(FrTSyn/FrTSynGlobalTimeDomain/Fr

4 *Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

> <span id="page-188-2"></span>TSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}) TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-188-3"></span>1 E\_NOT\_OK Operation failed

*Possible Errors* 0 E\_OK Operation successful

*Comment* Block of the table

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

*Comment* Block of the table

*Variation* ({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeSlave)}!=NULL)

*Type* [StbM\\_FrTimeSlaveMeasurementType](#page-209-2)

<span id="page-188-1"></span>**[SWS\_StbM\_00463] Definition of ClientServerInterface TimeBaseProviderNotifi-**

189 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

measurementData

*Direction* IN

*Variation* –

measurementData

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-188-3)

<span id="page-188-0"></span>**8.7.4.8 TimeBaseProviderNotification\_Can**

[E\\_NOT\\_OK](#page-188-3)

*Comment* Provides the recorded data block for the Time Master of the Time Base.

*Variation* ({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL)

*Type* [StbM\\_FrTimeMasterMeasurementType](#page-206-2)

*Operation* SetMasterTimingData

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-188-2)

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-188-2)

**cation\_Can\_{TB\_Name}**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Operation* SetSlaveTimingData

*Parameters*

*Parameters*

c

d

*Name* TimeBaseProviderNotification\_Can\_{TB\_Name} (draft)

<span id="page-189-2"></span>**Tags:** atp.Status=draft

measurementData

*Direction* IN

*Variation* –

measurementData

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-189-4)

[E\\_NOT\\_OK](#page-189-4)

*Possible Errors* 0 E\_OK Operation successful

*Comment* Block of the table

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

*Comment* Block of the table

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeSlave)}!=NULL)

*Type* [StbM\\_CanTimeSlaveMeasurementType](#page-210-2)

<span id="page-189-1"></span>**[SWS\_StbM\_91026] Definition of ClientServerInterface FreshnessManagement**

190 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* Provides the recorded data block for the Time Master of the Time Base.

*IsService* true

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-189-3)

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-189-3)

<span id="page-189-0"></span>**8.7.4.9 FreshnessManagement**

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

*Operation* SetSlaveTimingData

*Parameters*

*Parameters*

c

d

*Operation* SetMasterTimingData

*Comment* Notifies about the availability of a new CAN specific data block recorded for the Time Base.

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

<span id="page-189-4"></span><span id="page-189-3"></span>1 E\_NOT\_OK Operation failed

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeMaster)}!=NULL)

*Type* [StbM\\_CanTimeMasterMeasurementType](#page-207-2)

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(CanTSyn/CanTSynGlobalTime Domain/CanTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}) TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Name* FreshnessManagement

*Operation* GetRxFreshness

*Mapped to API* [GetRxFreshnessFct](#page-171-4)

*IsService* true

*Possible Errors*

*Parameters*

*Comment* Freshness Management for StbM

*Variation* ({ecuc(StbM/StbMFreshnessValueInformation/StbMQueryFreshnessValue)} == SERVICE) 0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeSlave)}!=NULL) || ({ecuc(Fr

*Comment* Length in bits of the truncated freshness value

*Comment* The freshness value for this time sync message

5

191 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

GlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTimeSlave)}!=NULL)

*Comment* This interface is used by the StbM to obtain the current freshness value.

*Comment* Identifier of the freshness

*Type* [StbM\\_FreshnessArrayType](#page-215-2)

message

*Type* [StbM\\_FreshnessArrayType](#page-215-2)

*Comment* The freshness value length in bits

freshnessValueId *Type* uint16 *Direction* IN

*Variation* – truncatedFreshnessValue

*Direction* IN

*Variation* –

*Variation* – authVerifyAttempts *Type* uint16 *Direction* IN

*Variation* – freshnessValue

*Direction* OUT

*Variation* – freshnessValueLength *Type* uint32 *Direction* INOUT

*Variation* –

*Type* uint32 *Direction* IN

truncatedFreshnessValueLength

<span id="page-190-2"></span><span id="page-190-0"></span>2 STBM\_E\_BUSY Operation temporary failed, a freshness cannot be

TSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeSlave)}!=NULL) || ({ecuc(EthTSyn/EthTSyn

*Comment* The truncated freshness value from the received Secured time sync message

*Comment* The number of authentication verify attempts for the current time sync

<span id="page-190-4"></span><span id="page-190-3"></span><span id="page-190-1"></span>provided at the moment.

4

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeMaster)}!=NULL) ||

*Comment* Identifier of the freshness

*Type* [StbM\\_FreshnessArrayType](#page-215-2)

*Comment* Length in bits of the freshness value

placed into the Secured time sync message.

*Comment* Identifier of the freshness

*Type* [StbM\\_FreshnessArrayType](#page-215-2)

*Comment* This operation is used by the StbM to obtain the freshness that corresponds to the freshness

5

192 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeMaster)}!=NULL) ||

<span id="page-191-1"></span>ValueId. The operation provides the freshness and also the truncated freshness that shall be

({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL) || ({ecuc(Eth TSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTimeMaster)}!=NULL)

({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL) || ({ecuc(Eth TSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTimeMaster)}!=NULL)

*Possible Errors* [E\\_OK](#page-190-2)

*Possible Errors* [E\\_OK](#page-190-2)

*Parameters*

*Parameters*

*Operation* GetTxFreshness

*Mapped to API* [GetTxFreshnessFct](#page-170-3)

<span id="page-191-0"></span>[E\\_NOT\\_OK](#page-190-3) [STBM\\_E\\_BUSY](#page-190-4)

*Comment* Returns the freshness value in big endian format.

freshnessValueId *Type* uint16 *Direction* IN

*Variation* – freshnessValue

*Direction* OUT

*Variation* – freshnessValueLength *Type* uint32 *Direction* INOUT

*Variation* –

freshnessValueId *Type* uint16 *Direction* IN

*Variation* – freshnessValue

*Direction* OUT

*Type* uint32

*Variation* – freshnessValueLength

*Comment* Freshness value

[E\\_NOT\\_OK](#page-190-3) [STBM\\_E\\_BUSY](#page-190-4)

*Operation* GetTxFreshnessTruncData

*Mapped to API* [GetTxFreshnessTruncDataFct](#page-169-3)

*Comment* Freshness value

4

*Comment* The truncated freshness value that has to be placed into the Secured time

({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL) || ({ecuc(Eth TSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTimeMaster)}!=NULL)

*Comment* Length in bits of the freshness value

*Type* [StbM\\_FreshnessArrayType](#page-215-2)

sync message

*Comment* The length in bits for the truncated freshness.

*Comment* This operation is used by the StbM to indicate that the Secured Time Synchronization Message

This chapter specifies the data types which will be used for the service port interfaces

The implementation header defines additionally those data types, which are listed in

193 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

chapter [8.2](#page-124-2) ["Type definitions"](#page-124-2), if not included by the application types header.

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeMaster)}!=NULL) ||

*Direction* INOUT

*Variation* – truncatedFreshnessValue

*Direction* OUT

*Variation* –

*Variation* –

freshnessValueId *Type* uint16 *Direction* IN

*Variation* –

for accessing the Synchronized Time-Base Manager service.

[E\\_NOT\\_OK](#page-190-3) [STBM\\_E\\_BUSY](#page-190-4)

*Possible Errors* [E\\_OK](#page-190-2)

*Possible Errors* [E\\_OK](#page-190-2)

*Parameters*

c

*Operation* SPduTxConfirmation

*Mapped to API* [SPduTxConfirmationFct](#page-168-4)

<span id="page-192-0"></span>**8.7.5 Implementation Data Types**

*Type* uint32 *Direction* INOUT

truncatedfreshnessValueLength

<span id="page-192-1"></span>has been initiated for transmission.

*Comment* Identifier of the freshness

<span id="page-193-3"></span>**[SWS\_StbM\_00483] Definition of ImplementationDataType StbM\_PortIdType**

<span id="page-193-0"></span>**8.7.5.1 StbM\_PortIdType**

d

c

d

c

**TimeBaseType**

*Kind* Type *Derived from* uint16

*Variation* –

*Available via* Rte\_StbM\_Type.h

*Elements*

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

<span id="page-193-5"></span>clockIdentity

portNumber

*Description* Structure which contains port identity data

<span id="page-193-1"></span>**8.7.5.2 StbM\_SynchronizedTimeBaseType**

<span id="page-193-4"></span>*Name* StbM\_SynchronizedTimeBaseType

*Type* uint64

*Type* uint16

*Comment* ClockIdentity of the clock

*Comment* Number of Ethernet port

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

<span id="page-193-2"></span>**[SWS\_StbM\_00142] Definition of ImplementationDataType StbM\_Synchronized**

194 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Upstream requirements:* [SRS\\_BSW\\_00305,](#page-27-7) [RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00032,](#page-25-4) [RS\\_TS\\_00035](#page-26-6)

*Range* 0..2ˆ16-1 – --

*Description* Variables of this type are used to represent the kind of synchronized time-base.

*Name* StbM\_PortIdType

*Available via* Rte\_StbM\_Type.h

*Kind* Structure

<span id="page-194-1"></span>**[SWS\_StbM\_00239] Definition of ImplementationDataType StbM\_TimeBaseSta-**

<span id="page-194-8"></span>*Kind Name Mask Description*

bit reserved 0x02 Bit 1: always 0x00

<span id="page-194-6"></span>bit TIMEOUT 0x01 Bit 0 (LSB): 0x00: No Timeout on

bit SYNC\_TO\_GATEWAY 0x04 Bit 2 0x00: Local Time Base is

bit GLOBAL\_TIME\_BASE 0x08 Bit 3 0x00: Local Time Base is

bit TIMELEAP\_FUTURE 0x10 Bit 4 0x00: No leap into the

<span id="page-194-5"></span>bit TIMELEAP\_PAST 0x20 Bit 5 0x00: No leap into the past

bit RATE\_CORRECTED 0x40 Bit 6: 0x00: Valid rate correction

bit RATE\_EXCEEDED 0x80 Bit 7 0x00: Calculated rate for

bit PDELAY\_EXCEEDED 0x100 Bit 8 0x00: Pdelay within the

<span id="page-194-10"></span><span id="page-194-9"></span>5

195 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-194-0"></span>**8.7.5.3 StbM\_TimeBaseStatusType**

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

*Name* StbM\_TimeBaseStatusType

*Kind* Bitfield *Derived from* uint16

**tusType**

*Elements*

d

AUTOSAR CP R24-11

receiving Synchronisation Messages 0x01: Timeout on receiving Synchronisation

<span id="page-194-7"></span>synchronous to Global Time Master 0x04: Local Time Base updates are based on a Time Gateway below the Global Time

based on Local Time Base reference clock only (never synchronized with Global Time Base) 0x08: Local Time Base was at least synchronized with Global Time Base one time

<span id="page-194-4"></span>future within the received time for Time Base 0x10: Leap into the future within the received time for Time Base exceeds a configured

within the received time for Time Base 0x20: Leap into the past within the received time for Time Base exceeds a configured

not calculated for the Time Base 0x40: Valid rate correction calculated for the Time Base

the Time Base does not exceed limits 0x80: Calculated rate for the Time Base exceeds limits

threshold for Time Base 0x100: Pdelay is exceeding threshold for

Messages

<span id="page-194-2"></span>Master

threshold

<span id="page-194-3"></span>threshold

time base

<span id="page-195-7"></span>4

Variables of this type are used to express if and how a Local Time Base is synchronized to the Global Time Master. The type is a bitfield of individual status bits, although not every combination is possible, i.e. any bit other than GLOBAL\_TIME\_BASE can only be set if the GLOBAL\_TIME\_BASE

PROGRESSION\_INCONSISTENCY bits can only be set if the Time Validation feature is enabled. FALLBACK\_TIME\_EXTRAPOLATION bit can only be set if a Fallback Virtual Local Time is

bit itself is set. PDELAY\_EXCEEDED, RATEJITTERWANDER\_EXCEEDED and TIME\_

<span id="page-195-1"></span>**[SWS\_StbM\_00287] Definition of ImplementationDataType StbM\_TimeBaseNoti-**

<span id="page-195-8"></span>*Kind Name Mask Description*

<span id="page-195-6"></span><span id="page-195-5"></span>5

196 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

bit EV\_GLOBAL\_TIME 0x01 Bit 0 (LSB): 0: synchronization to

bit EV\_TIMEOUT\_OCCURRED 0x02 Bit 1: 1: TIMEOUT bit in time

bit EV\_TIMEOUT\_REMOVED 0x04 Bit 2 1: TIMEOUT bit in time

bit RATEJITTERWANDER\_ EXCEEDED

bit TIME\_PROGRESSION\_ INCONSISTENCY

bit FALLBACK\_TIME\_

*Description* Bits 1 and 12 .. 15 are always 0 (reserved for future usage)

configured.

<span id="page-195-0"></span>**8.7.5.4 StbM\_TimeBaseNotificationType**

*Name* StbM\_TimeBaseNotificationType

*Upstream requirements:* [RS\\_TS\\_00035,](#page-26-6) [RS\\_TS\\_00016](#page-24-6)

*Variation* –

**ficationType**

*Elements*

*Kind* Bitfield *Derived from* uint32

c

d

*Available via* Rte\_StbM\_Type.h

<span id="page-195-2"></span>EXTRAPOLATION

AUTOSAR CP R24-11

wander for the Time Base does not exceed limits 0x200: Calculated rate jitter/wander for the Time Base exceeds limits

discrepancy within the threshold. 0x400: Time progression discrepancy exceeds the

0x200 Bit 9 0x00: Calculated rate jitter/

<span id="page-195-3"></span>0x400 Bit 10 0x00: Time progression

0x800 Bit 11 0x00: Both Virtual Local

Times are available for the extrapolation 0x800: only Fallback Virtual Local Time is available for extrapolation

<span id="page-195-4"></span>global time master not changed 1: GLOBAL\_TIME\_BASE in Stb M\_TimeBaseStatusType has changed from 0 to 1

BaseStatus has changed from 0

BaseStatus has changed from 1

to 1 0: otherwise

to 0 0: otherwise

threshold

<span id="page-196-1"></span><span id="page-196-0"></span>4

bit EV\_TIMELEAP\_FUTURE\_ REMOVED

<span id="page-196-3"></span>bit EV\_TIMELEAP\_PAST\_ REMOVED

<span id="page-196-5"></span>bit EV\_SYNC\_TO\_GLOBAL\_ MASTER

bit EV\_TIME\_PROGRESSION\_ INCONSISTENCY

bit EV\_TIME\_PROGRESSION\_

bit EV\_RATEJITTERWANDER\_ EXCEEDED

bit EV\_RATEJITTERWANDER\_

bit EV\_PDELAY\_EXCEEDED\_ REMOVED

bit EV\_FALLBACK\_TIME\_ EXTRAPOLATION

EXCEEDED\_REMOVED

<span id="page-196-15"></span><span id="page-196-10"></span>5

197 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-196-11"></span>INCONSISTENCY\_REMOVED

bit EV\_TIMELEAP\_FUTURE 0x08 Bit 3 1: TIMELEAP\_FUTURE bit

bit EV\_TIMELEAP\_PAST 0x20 Bit 5 1: TIMELEAP\_PAST bit in

bit EV\_SYNC\_TO\_SUBDOMAIN 0x80 Bit 7 1: SYNC\_TO\_GATEWAY

bit EV\_RESYNC 0x0200 Bit 9: 1: A synchronization of the

bit EV\_RATECORRECTION 0x0400 Bit 10 1: a valid rate correction

bit EV\_PDELAY\_EXCEEDED 0x10000 Bit 16: 1: PDELAY\_EXCEEDED

bit EV\_RATE\_EXCEEDED 0x0800 Bit 11: 1: An invalid rate

AUTOSAR CP R24-11

in timeBaseStatus has changed from 0 to 1 0: otherwise

in timeBaseStatus has changed from 1 to 0 0: otherwise

timeBaseStatus has changed from 0 to 1 0: otherwise

timeBaseStatus has changed from 1 to 0 0: otherwise

bit of Time Domain changes from

has been calculated (not beyond limits) 0: No rate correction

correction has been calculated (i.e., beyond limits) 0: No invalid rate correction calculated

INCONSISTENCY bit in time BaseStatus has changed from 0

INCONSISTENCY bit in time BaseStatus has changed from 1

RATEJITTERWANDER\_ EXCEEDED bit in timeBase Status has changed from 0 to 1

RATEJITTERWANDER\_ EXCEEDED bit in timeBase Status has changed from 1 to 0

bit in timeBaseStatus has changed from 0 to 1 0: otherwise

EXTRAPOLATION bit in time BaseStatus has changed from 0

local time to the valid Global Time value has occured 0: No resynchronization event occured

bit in timeBaseStatus has changed from 0 to 1 0: otherwise

<span id="page-196-2"></span>0x10 Bit 4 1: TIMELEAP\_FUTURE bit

<span id="page-196-4"></span>0x40 Bit 6 1: TIMELEAP\_PAST bit in

<span id="page-196-7"></span><span id="page-196-6"></span>0x100 Bit 8 1: SYNC\_TO\_GATEWAY

calculated

PROGRESSION\_

to 1 0: otherwise

PROGRESSION\_

to 0 0: otherwise

0: otherwise

0: otherwise

<span id="page-196-9"></span>0x20000 Bit 17: 1: PDELAY\_EXCEEDED bit in timeBaseStatus has changed from 1 to 0 0: otherwise

0x40000 Bit 18: 1: FALLBACK\_TIME\_

to 1 0: otherwise

<span id="page-196-13"></span><span id="page-196-8"></span>0x1000 Bit 12: 1: TIME\_

<span id="page-196-14"></span>0x2000 Bit 13: 1: TIME\_

0x4000 Bit 14: 1:

<span id="page-196-12"></span>0x8000 Bit 15: 1:

1 to 0 0: otherwise

4

*Description* The StbM\_TimeBaseNotificationType type defines a number of global time related events. The type

<span id="page-197-1"></span>**[SWS\_StbM\_91003] Definition of ImplementationDataType StbM\_VirtualLocal**

*Comment* Least significant 32 bits of the 64 bit Virtual Local Time

*Comment* Most significant 32 bits of the 64 bit Virtual Local Time

*Description* Variables of this type store time stamps of the Virtual Local Time. The unit is nanoseconds.

198 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

definition is used for storing the events in the status variable NotificationEvents and for setting the mask variable NotificationMask which defines a subset of events for which an interrupt request shall

EXTRAPOLATION\_REMOVED

bit EV\_FALLBACK\_TIME\_

be raised.

<span id="page-197-0"></span>**8.7.5.5 StbM\_VirtualLocalTimeType**

*Upstream requirements:* [RS\\_TS\\_00009](#page-23-7)

*Name* StbM\_VirtualLocalTimeType

<span id="page-197-4"></span><span id="page-197-2"></span>nanosecondsLo

nanosecondsHi

*Type* uint32

*Type* uint32

*Kind* Structure

*Variation* – *Available via* StbM.h

*Variation* –

c

d

c

**TimeType**

*Elements*

*Available via* Rte\_StbM\_Type.h

AUTOSAR CP R24-11

EXTRAPOLATION bit in time BaseStatus has changed from 1

<span id="page-197-3"></span>0x80000 Bit 19: 1: FALLBACK\_TIME\_

to 0 0: otherwise

<span id="page-198-2"></span>**[SWS\_StbM\_00482] Definition of ImplementationDataType StbM\_TimeStamp**

<span id="page-198-0"></span>**8.7.5.6 StbM\_TimeStampShortType**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Name* StbM\_TimeStampShortType

<span id="page-198-5"></span>nanoseconds

seconds

~ 136 years

*Type* uint32

*Type* uint32

FFFF] Bit 30 and 31 reserved, default: 0

*Comment* Nanoseconds part of the time

*Comment* 32 bit LSB of the 48 bits Seconds part of the time *Description* Variables of this type are used for expressing time stamps with a limited range including relative

<span id="page-198-3"></span>**[SWS\_StbM\_00241] Definition of ImplementationDataType StbM\_TimeStamp**

time and absolute calendar time. The absolute time starts from 1970-01-01. 0 to 4.294.967.295 s

0 to 999999999ns [0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF

*Kind* Structure

*Variation* –

*Available via* Rte\_StbM\_Type.h

<span id="page-198-1"></span>**8.7.5.7 StbM\_TimeStampType**

*Upstream requirements:* [RS\\_TS\\_00036](#page-26-7)

*Name* StbM\_TimeStampType

<span id="page-198-4"></span>nanoseconds

seconds

secondsHi

*Type* uint32

*Type* uint32

*Type* uint16

*Comment* Nanoseconds part of the time

*Comment* 32 bit LSB of the 48 bits Seconds part of the time

5

199 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Kind* Structure

**ShortType**

*Elements*

d

c

**Type**

*Elements*

d

4 *Comment* 16 bit MSB of the 48 bits Seconds part of the time

Note: Start of absolute time (1970-01-01) is according to [\[11,](#page-19-13) IEEE 802.1 AS], Annex

<span id="page-199-1"></span>**[SWS\_StbM\_91013] Definition of ImplementationDataType StbM\_TimeTupleType**

*Comment* Virtual Local Time value of the Time Tuple

*Comment* Global Time part of the Time Tuple

*Description* Variables of this type are used for expressing time tuples, which include the global time (as

200 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

received from the Global Time Master or interpolated locally) and the virtual local time

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Type* [StbM\\_TimeStampType](#page-198-4)

*Type* [StbM\\_TimeBaseStatusType](#page-194-8)

*Comment* Status of the Time Base

calendar time. The absolute time starts from 1970-01-01. 0 to 281474976710655s == 3257812230d [0xFFFF FFFF FFFF] 0 to 999999999ns [0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF FFFF] Bit 30 and 31 reserved, default: 0

*Description* Variables of this type are used for expressing time stamps including relative time and absolute

*Variation* –

c

d

c

*Elements*

*Available via* Rte\_StbM\_Type.h

<span id="page-199-0"></span>**8.7.5.8 StbM\_TimeTupleType**

*Upstream requirements:* [RS\\_TS\\_00005](#page-23-4)

*Name* StbM\_TimeTupleType

<span id="page-199-3"></span>virtualLocalTime

globalTime

<span id="page-199-2"></span>timeBaseStatus

*Kind* Structure

*Variation* –

*Available via* Rte\_StbM\_Type.h

C/C1 (refer to parameter "approximate epoch" for PTP)

<span id="page-200-2"></span>**[SWS\_StbM\_91028] Definition of ImplementationDataType StbM\_TimeTripleType**

*Comment* Virtual Local Time value of the Time Triple

*Comment* Fallback Virtual Local Time value of the Time Triple

**Tags:** atp.Status=draft

received from the Global Time Master or interpolated locally), the virtual local time and fallback

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Comment* Global Time part of the Time Triple

*Description* Variables of this type are used for expressing time triples, which include the global time (as

<span id="page-200-3"></span>**[SWS\_StbM\_00300] Definition of ImplementationDataType StbM\_TimeDiffType**

*Range* -2147483647..2147483647 – nanoseconds (-2147483647 ..

5

201 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Description* Variables of this type are used to express time differences / offsets as signed values in in

2147483647)

*Type* [StbM\\_TimeStampType](#page-198-4)

*Type* [StbM\\_TimeBaseStatusType](#page-194-8)

*Comment* Status of the Time Base

<span id="page-200-0"></span>**8.7.5.9 StbM\_TimeTripleType**

d

c

d

*Elements*

*Upstream requirements:* [RS\\_TS\\_00005](#page-23-4)

*Name* StbM\_TimeTripleType

<span id="page-200-5"></span>virtualLocalTime

globalTime

timeBaseStatus

virtual local time

fallbackVirtualLocalTime

*Kind* Structure

*Variation* –

*Available via* Rte\_StbM\_Type.h

<span id="page-200-1"></span>**8.7.5.10 StbM\_TimeDiffType**

*Upstream requirements:* [RS\\_TS\\_00010](#page-23-5)

<span id="page-200-4"></span>nanoseconds

*Name* StbM\_TimeDiffType

*Kind* Type *Derived from* sint32

*Variation* –

4

<span id="page-201-2"></span>**[SWS\_StbM\_00301] Definition of ImplementationDataType StbM\_RateDeviation**

*Range* -32000..32000 – parts per million (-32000..32000)

<span id="page-201-3"></span>**[SWS\_StbM\_91011] Definition of ImplementationDataType StbM\_CloneConfig**

<span id="page-201-4"></span>5

202 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-201-6"></span>bit DEFERRED\_COPY 0x01 True: copy of time information to

destination is deferred until Source Time base is updated next time by <bus>TSyn module False: time information copied immediately to Destination Time

Base

*Elements Kind Name Mask Description*

*Description* Variables of this type are used to express a rate deviation in ppm.

*Available via* Rte\_StbM\_Type.h

<span id="page-201-0"></span>**8.7.5.11 StbM\_RateDeviationType**

*Upstream requirements:* [RS\\_TS\\_00017](#page-24-0)

<span id="page-201-5"></span>*Name* StbM\_RateDeviationType

*Available via* Rte\_StbM\_Type.h

<span id="page-201-1"></span>**8.7.5.12 StbM\_CloneConfigType**

*Upstream requirements:* [RS\\_TS\\_00038](#page-26-3)

*Name* StbM\_CloneConfigType

*Kind* Bitfield *Derived from* uint8

*Kind* Type *Derived from* sint16

*Variation* –

c

**Type**

d

c

**Type**

d

<span id="page-202-6"></span><span id="page-202-2"></span>4

<span id="page-202-5"></span>bit RETRIGGER\_DEFERRED\_ COPY

Bit 5 .. 7 are always 0 (reserved for future usage).

<span id="page-202-1"></span>**[SWS\_StbM\_00243] Definition of ImplementationDataType StbM\_UserDataType**

*Comment* User Data Length in bytes, value range: 0..3

203 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Description* Bitfield to configure the cloning process.

*Upstream requirements:* [RS\\_TS\\_00014,](#page-24-2) [RS\\_TS\\_00015](#page-24-4)

<span id="page-202-4"></span><span id="page-202-3"></span>userDataLength

userByte0

userByte1

userByte2

*Description* Current user data of the Time Base

*Type* uint8

*Type* uint8 *Comment* User Byte 0

*Type* uint8 *Comment* User Byte 1

*Type* uint8

*Comment* User Byte 2

*Variation* –

c

d

c

*Elements*

*Available via* Rte\_StbM\_Type.h

<span id="page-202-0"></span>**8.7.5.13 StbM\_UserDataType**

*Name* StbM\_UserDataType

*Kind* Structure

*Variation* –

*Available via* Rte\_StbM\_Type.h

bit IMMEDIATE\_TX 0x02 True: time information is

bit APPLY\_RATE 0x04 True: Rate correction value of

bit APPLY\_OFFSET 0x08 True: Offset value (if set) shall be

AUTOSAR CP R24-11

transmitted on destination bus immediately after cloning False: time information is transmitted on destination bus only on next cyclic transmission after cloning

Source Time Base shall be applied to Destination Time Base

are made pending again after

added

<span id="page-202-7"></span>0x10 True: Deferred clone requests

being consumed

<span id="page-203-2"></span>**[SWS\_StbM\_00288] Definition of ImplementationDataType StbM\_CustomerId**

<span id="page-203-3"></span>**[SWS\_StbM\_00331] Definition of ImplementationDataType StbM\_SyncRecordTa-**

204 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Upstream requirements:* [RS\\_TS\\_00035,](#page-26-6) [RS\\_TS\\_00016,](#page-24-6) [RS\\_TS\\_00017](#page-24-0)

*Range* 0..65535 – (0x00..0xFFFF)

<span id="page-203-0"></span>**8.7.5.14 StbM\_CustomerIdType**

<span id="page-203-4"></span>*Name* StbM\_CustomerIdType

*Available via* Rte\_StbM\_Type.h

*Description* unique identifier of a notification customer

<span id="page-203-1"></span>**8.7.5.15 StbM\_SyncRecordTableHeadType**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Kind* Structure

*Variation* –

*Available via* Rte\_StbM\_Type.h

*Name* StbM\_SyncRecordTableHeadType

HWfrequency

HWprescaler

*Description* Synchronized Time Base Record Table Header

<span id="page-203-5"></span>SynchronizedTimeDomain *Type* uint8

*Type* uint32

*Type* uint32

*Comment* Time Domain 0..15

*Comment* HW Frequency in Hz

*Comment* Prescaler value

*Kind* Type *Derived from* uint16

*Variation* –

**bleHeadType**

*Elements*

**Type**

d

c

d

c

<span id="page-204-0"></span>**8.7.5.16 StbM\_SyncRecordTableBlockType**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Kind* Structure

*Name* StbM\_SyncRecordTableBlockType

GlbSeconds

GlbNanoSeconds

TimeBaseStatus

VirtualLocalTimeLow

RateDeviation

LocSeconds

LocNanoSeconds

PathDelay

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

FallbackVirtualTimeLow

*Description* Synchronized Time Base Record Table Block

*Variation* –

c

*Available via* Rte\_StbM\_Type.h

**bleBlockType**

d

*Elements*

<span id="page-204-1"></span>**[SWS\_StbM\_00332] Definition of ImplementationDataType StbM\_SyncRecordTa-**

<span id="page-204-2"></span>Global Time Base

*Type* [StbM\\_TimeBaseStatusType](#page-194-8)

*Type* [StbM\\_RateDeviationType](#page-201-5)

with the Global Time Base

with the Global Time Base

*Comment* Least significant 32 bit of the Virtual Local Time directly after synchronization with the Global Time Base

*Comment* Calculated Rate Deviation directly after rate deviation measurement

*Comment* Seconds of the Local Time Base directly before synchronization with

*Comment* Nanoseconds of the Local Time Base directly before synchronization

*Comment* Least significant 32 bit of the Fallback Virtual time in nanoseconds

the Global Time Base

with the Global Time Base

*Comment* Current propagation delay in nanoseconds

205 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* Seconds of the Local Time Base directly after synchronization with the

*Comment* Nanoseconds of the Local Time Base directly after synchronization

*Comment* Time Base Status of the Local Time Base directly after synchronization

<span id="page-205-5"></span>0x00 not configured as System Wide Master

Master

0x01 configured as System Wide

<span id="page-205-2"></span>**[SWS\_StbM\_91001] Definition of ImplementationDataType StbM\_MasterConfig**

*Description* This type indicates if an ECU is configured for a system wide master for a given Time Base is

<span id="page-205-3"></span>**[SWS\_StbM\_00504] Definition of ImplementationDataType StbM\_EthTimeMaster**

*Comment* sequenceId of sent Ethernet frame

*Comment* sourcePortId of sending Ethernet port

*Comment* the preciseOriginTime as copied to the Follow\_Up frame

5

206 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2) *Comment* Egress timestamp of Sync frame

*Type* [StbM\\_TimeStampShortType](#page-198-5)

<span id="page-205-0"></span>**8.7.5.17 StbM\_MasterConfigType**

*Upstream requirements:* [RS\\_TS\\_00029](#page-25-0)

*Name* StbM\_MasterConfigType

STBM\_SYSTEM\_WIDE\_ MASTER\_DISABLED

STBM\_SYSTEM\_WIDE\_ MASTER\_ENABLED

<span id="page-205-1"></span>**8.7.5.18 StbM\_EthTimeMasterMeasurementType**

available or not.

*Kind* Type *Derived from* uint8

*Variation* –

**MeasurementType**

*Kind* Structure

*Available via* Rte\_StbM\_Type.h

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Name* StbM\_EthTimeMasterMeasurementType

<span id="page-205-4"></span>sequenceId

sourcePortId

syncEgressTimestamp

preciseOriginTimestamp

*Type* uint16

*Type* [StbM\\_PortIdType](#page-193-5)

**Type**

*Range*

d

c

d

*Elements*

4

<span id="page-206-1"></span>**[SWS\_StbM\_00505] Definition of ImplementationDataType StbM\_FrTimeMaster**

*Comment* sequence counter of sent Sync frame

<span id="page-206-2"></span>value of the Time Base

*Comment* (future) time value of the Time Base in Global Time

message has been sent

*Comment* network segment id of the physical channel on which the Sync

*Comment* Value of current?Cycle upon transmission of the Sync message

*Comment* Value of Current?Macroticks upon transmission of the Sync message

*Comment* Retrieved reference Virtual Local Time used to calculate (future) time

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Type* [StbM\\_TimeStampShortType](#page-198-5)

*Comment* Duration of one Macrotick in ns

5

207 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* the correctionField as copied to the Follow\_Up frame

correctionField

<span id="page-206-0"></span>**8.7.5.19 StbM\_FrTimeMasterMeasurementType**

*Available via* Rte\_StbM\_Type.h

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Name* StbM\_FrTimeMasterMeasurementType

sequenceCounter

referenceTimestamp

preciseOriginTimestamp

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint16

segmentId

currentCycle

currentMacroticks

macrotickDuration

cycleLength

*Type* uint16

**MeasurementType**

*Kind* Structure

c

d

*Elements*

*Type* sint64

*Description* Structure with detailed data for Time Validation of the Time Master on Ethernet *Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

4

<span id="page-207-1"></span>**[SWS\_StbM\_00511] Definition of ImplementationDataType StbM\_CanTimeMaster**

*Comment* Sequence counter of sent CAN frame

*Comment* preciseOriginTimestamp as sent in the Follow up frame

message has been sent

208 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* network segment id of the physical channel on which the Sync

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2) *Comment* Egress timestamp of Sync frame

*Type* [StbM\\_TimeStampShortType](#page-198-5)

*Description* Structure with detailed data for Time Validation of the Time Master on CAN *Variation* ({ecuc(CanTSyn/CanTSynGeneral/CanTSynTimeValidationSupport)} == True)

*Comment* Flexray cycle length in nanoseconds

*Description* Structure with detailed data for Time Validation of the Time Master on Flexray *Variation* ({ecuc(FrTSyn/FrTSynGeneral/FrTSynTimeValidationSupport)} == True)

*Type* uint32

<span id="page-207-0"></span>**8.7.5.20 StbM\_CanTimeMasterMeasurementType**

*Available via* Rte\_StbM\_Type.h

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Name* StbM\_CanTimeMasterMeasurementType

<span id="page-207-2"></span>sequenceCounter

syncEgressTimestamp

preciseOriginTimestamp

*Type* uint8

segmentId

*Available via* Rte\_StbM\_Type.h

*Type* uint16

**MeasurementType**

*Kind* Structure

c

d

c

*Elements*

<span id="page-208-0"></span>**8.7.5.21 StbM\_EthTimeSlaveMeasurementType**

**MeasurementType**

*Kind* Structure

d

*Elements*

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Name* StbM\_EthTimeSlaveMeasurementType

<span id="page-208-2"></span>sequenceId

sourcePortId

syncIngressTimestamp

preciseOriginTimestamp

*Type* sint64

*Type* uint32

referenceLocalTimestamp

referenceGlobalTimestamp

correctionField

pDelay

*Available via* Rte\_StbM\_Type.h

c

*Type* uint16

*Type* [StbM\\_PortIdType](#page-193-5)

<span id="page-208-1"></span>**[SWS\_StbM\_00506] Definition of ImplementationDataType StbM\_EthTimeSlave**

*Comment* Sequence Id of received Sync frame

*Comment* sourcePortId from received Sync frame

*Comment* Ingress timestamp of Sync frame converted to Virtual Local Time

*Comment* preciseOriginTimestamp taken from the received Follow\_Up frame

*Comment* correctionField taken from the received Follow\_Up frame

*Comment* SyncLocal Time Tuple (Virtual Local Time part)

*Comment* SyncLocal Time Tuple (Global Time part)

209 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Type* [StbM\\_TimeStampShortType](#page-198-5)

*Comment* Currently valid pDelay value

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Type* [StbM\\_TimeStampShortType](#page-198-5)

*Description* Structure with detailed data for Time Validation of the Time Slave on Ethernet *Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

<span id="page-209-0"></span>**8.7.5.22 StbM\_FrTimeSlaveMeasurementType**

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Name* StbM\_FrTimeSlaveMeasurementType

sequenceCounter

syncIngressTimestamp

preciseOriginTimestampSec

*Type* uint8

*Type* uint16

*Type* uint8

*Type* uint16

*Type* uint32

referenceLocalTimestamp

referenceGlobalTimestampSec

*Type* uint8

currentCycle

currentMacroticks

macrotickDuration

cycleLength

segmentId

FCNT

*Type* uint16

**MeasurementType**

*Kind* Structure

d

*Elements*

<span id="page-209-1"></span>**[SWS\_StbM\_00507] Definition of ImplementationDataType StbM\_FrTimeSlave**

*Comment* Sequence counter of received Sync frame

<span id="page-209-2"></span>value of the Time Base

*Comment* Timestamp contained in received Sync frame

of the Time Base

*Comment* Retrieved reference Virtual Local Time used to calculate (future) time

*Comment* Value of currentCycle used to update the Time Slave's local instance

*Comment* Value of currentMacroticks used to update the Time Slave's local

instance of the Time Base

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Type* [StbM\\_TimeStampShortType](#page-198-5)

*Comment* FCNT of received Sync frame

*Comment* Duration of one Macrotick in ns

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Type* [StbM\\_TimeStampShortType](#page-198-5)

*Comment* Flexray cycle length in nanoseconds

*Comment* SyncLocal Time Tuple (Virtual Local Time part)

*Comment* SyncLocal Time Tuple (Global Time part)

5

210 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

4

<span id="page-210-1"></span>**[SWS\_StbM\_00510] Definition of ImplementationDataType StbM\_CanTimeSlave**

*Comment* sequence counter of received Sync frame

*Comment* SyncLocal Time Tuple (Virtual Local Time part)

*Comment* SyncLocal Time Tuple (Global Time part)

*Comment* Current propagation delay in nanoseconds

5

211 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* preciseOriginTimestamp taken from the received Follow\_Up frame

*Comment* network segment id of the physical channel on which the Sync message has been received

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2) *Comment* Ingress timestamp of Sync frame

*Type* [StbM\\_TimeStampShortType](#page-198-5)

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Type* [StbM\\_TimeStampShortType](#page-198-5)

*Description* Structure with detailed data for Time Validation of the Time Slave on Flexray *Variation* ({ecuc(FrTSyn/FrTSynGeneral/FrTSynTimeValidationSupport)} == True)

*Available via* Rte\_StbM\_Type.h

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Name* StbM\_CanTimeSlaveMeasurementType

<span id="page-210-2"></span>sequenceCounter

syncIngressTimestamp

preciseOriginTimestamp

referenceLocalTimestamp

referenceGlobalTimestamp

*Type* uint32

*Type* uint8

*Description* Structure with detailed timing data for the Time Slave on CAN

*Variation* ({ecuc(CanTSyn/CanTSynGeneral/CanTSynTimeValidationSupport)} == True)

pathDelay

segmentId

*Type* uint16

**MeasurementType**

*Kind* Structure

<span id="page-210-0"></span>**8.7.5.23 StbM\_CanTimeSlaveMeasurementType**

c

d

*Elements*

*Comment* network segment id of the physical channel on which the Sync message has been received

4

<span id="page-211-1"></span>**[SWS\_StbM\_00508] Definition of ImplementationDataType StbM\_PdelayInitiator**

*Comment* Sequence Id of sent Pdelay\_Req frame

*Comment* sourcePortId of sent Pdelay\_Req frame

*Comment* sourcePortId of received Pdelay\_Resp frame

*Comment* Egress timestamp of Pdelay\_Req in Virtual Local Time

*Comment* Ingress timestamp of Pdelay\_Resp in Virtual Local Time

received Pdelay\_Resp

*Comment* Ingress timestamp of Pdelay\_Req in Global Time taken from the

*Comment* Egress timestamp of Pdelay\_Resp in Global Time taken from the received Pdelay\_Resp\_Follow\_Up

*Comment* Value of the Virtual Local Time of the reference Global Time Tuple

*Available via* Rte\_StbM\_Type.h

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Name* StbM\_PdelayInitiatorMeasurementType

<span id="page-211-2"></span>sequenceId

requestPortId

responsePortId

requestOriginTimestamp

responseReceiptTimestamp

requestReceiptTimestamp

responseOriginTimestamp

referenceLocalTimestamp

referenceGlobalTimestamp

*Type* uint16

*Type* [StbM\\_PortIdType](#page-193-5)

*Type* [StbM\\_PortIdType](#page-193-5)

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Type* [StbM\\_TimeStampShortType](#page-198-5)

*Type* [StbM\\_TimeStampShortType](#page-198-5)

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Type* [StbM\\_TimeStampShortType](#page-198-5)

5

212 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**MeasurementType**

*Kind* Structure

<span id="page-211-0"></span>**8.7.5.24 StbM\_PdelayInitiatorMeasurementType**

c

d

*Elements*

4

<span id="page-212-1"></span>**[SWS\_StbM\_00509] Definition of ImplementationDataType StbM\_PdelayRespon-**

*Comment* sequenceId of received Pdelay\_Req frame

*Comment* sourcePortId of received Pdelay\_Req frame

*Comment* sourcePortId of sent Pdelay\_Resp frame

*Comment* Ingress timestamp of Pdelay\_Req converted to Virtual Local Time

*Comment* Egress timestamp of Pdelay\_Resp converted to Virtual Local Time

*Comment* Value of the Virtual Local Time of the reference Global Time Tuple

Timestamp into Global Time

5

213 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

used to convert requestReceiptTimestamp and responseOrigin

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

*Type* [StbM\\_VirtualLocalTimeType](#page-197-2)

Time Tuple

*Comment* Currently valid Pdelay value

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

pdelay

*Available via* Rte\_StbM\_Type.h

**derMeasurementType**

*Kind* Structure

*Upstream requirements:* [RS\\_TS\\_00034](#page-25-3)

*Name* StbM\_PdelayResponderMeasurementType

*Type* uint16

*Type* [StbM\\_PortIdType](#page-193-5)

*Type* [StbM\\_PortIdType](#page-193-5)

<span id="page-212-2"></span>sequenceId

requestPortId

responsePortId

requestReceiptTimestamp

responseOriginTimestamp

referenceLocalTimestamp

referenceGlobalTimestamp

c

d

*Elements*

*Type* uint32

*Description* Structure with detailed timing data for the pDelay Initiator

<span id="page-212-0"></span>**8.7.5.25 StbM\_PdelayResponderMeasurementType**

*Comment* Value of the local instance of the Global Time of the reference Global

Time Tuple used to convert requestReceiptTimestamp and response

<span id="page-213-3"></span>0x01 Indicates Time Synchronization

0x03 Indicates Time Synchronization

STBM\_TIMESYNC\_CAN 0x02 Indicates Time Synchronization

on Ethernet

on CAN

on Flexray

4

<span id="page-213-1"></span>**[SWS\_StbM\_91009] Definition of ImplementationDataType StbM\_TimeSyncType**

214 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* Value of the local instance of the Global Time of the reference Global

OriginTimestamp into Global Time

*Type* [StbM\\_TimeStampShortType](#page-198-5)

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

*Description* Structure with detailed timing data for the pDelay Responder

*Available via* Rte\_StbM\_Type.h

<span id="page-213-0"></span>**8.7.5.26 StbM\_TimeSyncType**

*Upstream requirements:* [RS\\_TS\\_20069](#page-27-2)

*Name* StbM\_TimeSyncType

<span id="page-213-2"></span>STBM\_TIMESYNC\_ ETHERNET

STBM\_TIMESYNC\_

*Description* Indicates the underlying Time Sync module

FLEXRAY

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_StbM\_Type.h

c

d

c

*Range*

<span id="page-214-1"></span>**[SWS\_StbM\_91010] Definition of ImplementationDataType StbM\_ProtocolParam**

*Comment* Indicates the underlying Time Sync module.

IEEE 802.1AS

802.1AS

IEEE 802.1AS *Description* This structure defines TimeSync protocol specific parameters relevant for the individual TimeSync modules (only EthTSyn specific parameters are known so far)

215 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* The cumulative rate offset of the Time Master acc. to IEEE 802.1AS

*Comment* The time base indicator of the current Global Time Master acc. to

*Comment* The phase change of the current Global Time Master acc. to IEEE

*Comment* The scaled last frequency change of the Global Time Master acc. to

*Type* [StbM\\_TimeSyncType](#page-213-3)

<span id="page-214-0"></span>**8.7.5.27 StbM\_ProtocolParamType**

*Upstream requirements:* [RS\\_TS\\_20069](#page-27-2)

*Name* StbM\_ProtocolParamType

<span id="page-214-3"></span><span id="page-214-2"></span>protocolType

cumulativeScaledRateOffset *Type* sint32

*Type* uint16

*Type* sint32

scaledLastGmFreqChange *Type* uint32

gmTimeBaseIndicator

lastGmPhaseChange

*Kind* Structure

*Variation* –

c

*Available via* Rte\_StbM\_Type.h

**Type**

*Elements*

d

<span id="page-215-1"></span>**[SWS\_StbM\_91021] Definition of ImplementationDataType StbM\_FreshnessAr-**

*Description* An Array that has as many elements as the max value of the Freshness Value has in bytes. *Variation* (ecuc(StbM/StbMFreshnessValueInformation/StbMQueryFreshnessValue) == SERVICE)

216 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-215-0"></span>**8.7.5.28 StbM\_FreshnessArrayType**

*Upstream requirements:* [RS\\_TS\\_00039](#page-26-5)

<span id="page-215-2"></span>*Name* StbM\_FreshnessArrayType

*Available via* Rte\_StbM\_Type.h

*Kind* Array *Element type* uint8 *Size* STBM\_MAX\_FRESHNESS\_VALUE\_SIZE Elements Elements

**rayType**

d

c

«module» StbM

The sequence diagrams in this chapter show the basic operations of the Synchronized

Please note that the sequence diagrams are an extension for illustrational purposes to

StbM\_Init()

**Figure 9.1: StbM Initialization**

217 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

StbM\_Init()

<span id="page-216-0"></span>**9 Sequence diagrams**

ease understanding of the specification.

«module» EcuM

<span id="page-216-1"></span>**9.1 StbM Initialization**

Time-Base Manager.

<span id="page-217-0"></span>**9.2 Immediate Time Synchronisation**

alt StbM Role for Time Base

alt Kind of trigger [Implicit trigger]

[Explicit trigger]

[Time Gateway or Slave]

timeBaseUpdateCounter[timeBaseId]++

[Time Master]

«module» :StbM <UpperLayer> <Bus>TSyn

StbM\_TriggerTimeTransmission(Std\_ReturnType, StbM\_SynchronizedTimeBaseType)

-

 - 

**Figure 9.2: Immediate time synchronization sequence - Part 1**

218 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

StbM\_SetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeStampType\*, const StbM\_UserDataType\*)

timeBaseUpdateCounter[timeBaseId]++

timeBaseUpdateCounter[timeBaseId]++

StbM\_BusSetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeTupleType\*,

AUTOSAR CP R24-11

<Bus>

const StbM\_UserDataType\*, const StbM\_MeasurementType\*)

<Bus>TSyn\_MainFunction()

«module» :StbM <UpperLayer> <Bus>TSyn

-

 - 

StbM\_GetTimeBaseUpdateCounter(uint8, StbM\_SynchronizedTimeBaseType)

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_TimeTupleType\*\*, StbM\_UserDataType\*\*)

-

debounceCounter[TimeDomain] = <bus>TSynGlobalTimeDebounceTime()

debounceCounter[TimeDomain] = <bus>TSynGlobalTimeDebounceTime()

cyclicMsgResumeCounter[TimeDomain] = <bus>TSynCyclicMsgResumeTime()

-

-

[cyclicMsgResumeCounter == 0]

opt Is Time Base synchronized?

[<bus>TSynImmediateTimeSync == FALSE]

 

[timeBaseStatus[timeBaseId] & GLOBAL\_TIME\_BASE]

opt Role of the <bus>TSyn module for a Time Domain

opt Is Cyclic Transmission Resume Counter running?

opt Is Debounce Time running? [debounceCounter > 0]

opt Is Immediate Timesync enabled? [<bus>TSynImmediateTimeSync == TRUE]

opt Is new time set by StbM?

opt Is Time Base synchronized?

[timeBaseUpdateCounter[timeBaseId] changed]

[timeBaseUpdateCounter[timeBaseId] not changed]

opt Is Cyclic Transmission Resume Counter elapsed?

[timeBaseStatus[timeBaseId] & GLOBAL\_TIME\_BASE]

[debounceCounter == 0]

[(<bus>TSynImmediateTimeSync == TRUE) && (cyclicMsgResumeCounter > 0)]

[Time Master]

 
 -

**Figure 9.3: Immediate time synchronization sequence - Part 2**

219 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Transmit "cyclic" Sync message()

Transmit confirmation()

Transmit "immediate" Sync message()

Transmit confirmation()

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_TimeTupleType\*\*, StbM\_UserDataType\*\*)

AUTOSAR CP R24-11

-

-

-

<Bus>

Decrement debounceCounter[TimeDomain]()

Decrement cyclicMsgResumeCounter[TimeDomain]()

<span id="page-219-0"></span>**9.3 Explicit synchronization of OS ScheduleTable**

[ScheduleStatus == SCHEDULETABLE\_WAITING or SCHEDULETABLE\_RUNNING or SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS]

**Figure 9.4: Explicit synchronization of OS Schedule Table**

220 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

GetScheduleTableStatus(StatusType, ScheduleTableType, ScheduleTableStatusRefType\*)

SyncScheduleTable() SyncScheduleTable(ScheduleTableType, GlobalTimeTickType)

«module» StbM

BSW Task (OS task or cyclic call)

alt

StbM\_MainFunction()

[else]

StbM\_MainFunction()

AUTOSAR CP R24-11

«module» Os

- 

- 

!"# \$% -

 -

 -

'+,-.' / % ' -

 & 

 --

 '( )\* 

--

- --

--

Eth\_GetPhcTime(CtrlIdx, ClkUnitIdx, &currentDisciplinedTime)

 

 

«module» EthIf

<span id="page-220-0"></span>**9.4 Rx Time Tuple Processing Sequence**

[StbMLocalTimeHardware == EthTSynTimeDomain->EthTSynClkUnitRef->EthClkUnitIdx]

[StbMLocalTimeHardware != EthTSynTimeDomain->EthTSynClkUnitRef->EthClkUnitIdx]

EthTSyn

r\_RateDeviation = measureDataPtr->rateDeviation.rateDeviationValue + 1

TG\_Rx = timeTuplePtr->globalTime, TV\_Rx = timeTuplePtr->virtualLocalTime

StbM\_BusSetGlobalTime(&timeTuple, &userData, &measureData)

EthIf\_GetCurrentTimeTuple(CtrlIdx, ClkUnitIdx, &currentDisciplinedTime, &currentTimeStampingTime)

Eth\_GetCurrentTimeTuple(CtrlIdx, ClkUnitIdx, &currentPhcTime, &currentTimeStampingTime)

EthIf\_GetPhcTime(CrtlIdx, ClkUnitIdx, &&currentDisciplinedTime)

TV\_Sync = currentTimestampingTime

TL\_Sync = currentDisciplinedTime

TV\_Sync = currentFreeRunningTime

StbM\_GetCurrentVirtualLocalTime(timeBaseIdx, &currentTimeStampingTime)

TL\_Sync = currentDisciplinedTime

TL\_Sync = TL\_Main+ (r\_rc + r\_oc) \* (TV\_Sync - TV\_Main)

StbM\_GetCurrentVirtualLocalTime(timeBaseIdx, &currentFreeRunningTime)

**Figure 9.5: Sequence step 1: Derive SyncLocal Time Tuple**

221 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-220-1"></span>T\_SPD = TV\_Sync - TV\_Rx

«module» StbM Application «module»

alt Disciplined HW Clock enabled? [Container StbMDisciplinedClock configured]

critical Cross-Timestamping

alt Source of StbM Virtual Local Time

[Container StbMDisciplinedClock not configured]

TV\_Sync = currentFreeRunningTime

AUTOSAR CP R24-11

«module» Eth

 

 -

 

 

do crosstimestamping()

 

 

 

 -

   --

> --

  -- -

> - --- --

 -' ( -

# '\$ %!"&

 ! - --- --

 --

«module» EthIf

«module» EthTSyn

-

-

**Figure 9.6: Sequence step 2: Calculate Updated Rx Time Tuple**

222 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-221-0"></span>TL\_URx = TG\_Rx + r\_rc\*T\_SPD

TV\_URx = TV\_Sync

r\_rc = r\_RateDeviation

update r\_rc

-

 --

 --

-

-

!" -

 - -

  -

 - --

Application «module»

[StbM Rate Measurement]

[IEEE Rate Ratio Calculation]

alt

StbM

AUTOSAR CP R24-11

 -

 - -

 -

 - -

# !" \$ %!"&\$

«module» EthIf

«module» EthTSyn

r\_oc = o\_Diff / StbMOffsetCorrectionAdaptionInterval

<span id="page-222-0"></span>**Figure 9.7: Sequence step 3: Calculate Offset Correction und update Main Time Tuple**

223 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Application «module»

StbM

[Correction by Jump: abs(o\_Diff) >= StbMOffsetCorrectionJumpThreshold]

r\_oc = 0

o\_oc = o\_Diff

o\_Diff = TL\_URx - TL\_Sync

[Correction by Rate Adaption: abs(o\_Diff) < StbMOffsetCorrectionJumpThreshold]

o\_oc = 0

TL\_Main = TL\_URx

TV\_Main = TV\_Sync

TL\_Main = TL\_Sync

alt Type of Offset Correction

AUTOSAR CP R24-11

«module» EthIf

Eth\_SetPhcCorrection(ClkIdx, ClkUnitIdx, rateDeviation, offset)

Application «module»

StbM

opt Disciplined HW Clock enabled? [Container StbMDisciplinedClock configured]

StbM\_BusSetGlobalTime()

«module» EthTSyn

EthIf\_SetPhcCorrection(ClkIdx, ClkUnitIdx, (r\_rc - 1) + r\_oc, offset)

**Figure 9.8: Sequence step 4 - Apply rate correction to Disciplined HW Clock**

224 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

AUTOSAR CP R24-11

«module» EthIf

«module» EthTSyn

Application «module»

StbM\_GetCurrentTime(timeBaseId, &timeTimeTuple, &userData)

alt Disciplined HW Clock enabled? [Container StbMDisciplinedClock configured]

critical Cross\_Timestamping

alt Source of StbM Virtual Local Time

[StbMLocalTimeHarware == EthTSynTimeDomain->EthTSynClkUnitRef->EthClkUnitIdx]

[StbMLocalTimeHardware != EthTSynTimeDomain->EthTSynClkUnitRef->EthClkUnitIdx]

EthIf\_GetPhcTime(CtrlIdx, ClkUnitIdx, &globalTime)

EthIf\_GetCurrentTimeTuple(ClkIdx, ClkUnitIdx, &globalTime, &virtualLocalTime)

StbM\_GetCurrentVirtualLocalTime(timeBaseIdx, &virtualLocalTime)

globalTime = TL = TL\_Main+ (r\_rc + r\_oc)\*(virtualLocalTime - TV\_Main)

StbM\_GetCurrentVirtualLocalTime(timeBaseIdx, &virtualLocalTime)

**Figure 9.9: Sequence step 5 - Get Current Time Tuple by Application**

225 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[Container StbMDisciplinedClock not configured]

StbM\_GetCurrentTime()

StbM

AUTOSAR CP R24-11

Eth\_GetPhcTime(CtrlIdx, ClkUnitIdx, &currentDisciplinedTime)

Eth\_GetCurrentTimeTuple(ClkIdx, ClkUnitIdx, &currentPhcTime, &currentTimeStampingTime)

<span id="page-225-0"></span>**10 Configuration specification**

specification to guarantee comprehension.

<span id="page-225-1"></span>**10.1 How to read this chapter**

StbM.

SWS BSW General].

[specification"](#page-124-0).

<span id="page-225-3"></span>**10.2.1 StbM**

<span id="page-225-4"></span>**Module Name** StbM

**Post-Build Variant Support** true

**Supported Config Variants** VARIANT-PRE-COMPILE

time.

tainers) and the parameters of the module StbM.

<span id="page-225-2"></span>**10.2 Containers and configuration parameters**

lectable configuration sets), but not post-build loadable configuration.

**[ECUC\_StbM\_00065] Definition of EcucModuleDef StbM** d

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-225-1) ["How to read this chapter"](#page-225-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave chapter [10.1](#page-225-1) ["How to read this chapter"](#page-225-1) in the

Chapter [10.2](#page-225-2) ["Containers and configuration parameters"](#page-225-2) specifies the structure (con-

Chapter [10.4](#page-271-1) ["Published Information"](#page-271-1) specifies published information of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[4,](#page-19-6)

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe chapter [7](#page-30-0) ["Functional specification"](#page-30-0) and chapter [8](#page-124-0) ["API](#page-124-0)

The module supports different post-build variants (previously known as post-build se-

The configuration tool must check the consistency of the configuration at configuration

**Description** Configuration of the Synchronized Time-base Manager (StbM) module.

226 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Time-base Manager by getting synchronized with the current

StbMDevErrorDetect: EcucBooleanParamDef

StbMVersionInfoApi: EcucBooleanParamDef

StbMMainFunctionPeriod: EcucFloatParamDef

StbMTimeRecordingSupport: EcucBooleanParamDef

StbMGptTimerRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

> StbMTimerStartThreshold: EcucFloatParamDef

StbMEcucPartitionRef: EcucReferenceDef

+destination

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

defaultValue = false

min = 0 max = INF

> GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Included Containers**

StbM: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

c

**Container Name Multiplicity Scope / Dependency**

+container

+container

[StbMFreshnessValueInformation](#page-264-1) 1 Container with the Freshness Value configurations

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTriggeredCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

StbMGeneral: EcucParamConfContainerDef

StbMFreshnessValueInformation: EcucParamConfContainerDef

**Figure 10.1**

227 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

+container

[StbMGeneral](#page-227-2) 1 This container holds the general parameters of the Synchronized

[StbMSynchronizedTimeBase](#page-230-1) 1..\* Synchronized time.base collects the information about a specific

[StbMTriggeredCustomer](#page-262-1) 0..\* The triggered customer is directly triggered by the Synchronized

Time-base Manager

time-base provider within the system.

+parameter

+parameter

+parameter

+parameter

+reference

+container +destination

+reference

+parameter

(global) definition of time and passage of time.

**[ECUC\_StbM\_00002] Definition of EcucParamConfContainerDef StbMGeneral** d

**Description** This container holds the general parameters of the Synchronized Time-base Manager

<span id="page-227-3"></span>**[ECUC\_StbM\_00012] Definition of EcucBooleanParamDef StbMDevErrorDetect** d

<span id="page-227-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

228 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Parameter Name Multiplicity ECUC ID**

[StbMDevErrorDetect](#page-227-1) 1 [\[ECUC\\_StbM\\_00012\]](#page-227-3) [StbMMainFunctionPeriod](#page-228-1) 1 [\[ECUC\\_StbM\\_00027\]](#page-228-3) [StbMTimeRecordingSupport](#page-228-0) 1 [\[ECUC\\_StbM\\_00038\]](#page-228-4) [StbMTimerStartThreshold](#page-228-2) 0..1 [\[ECUC\\_StbM\\_00063\]](#page-228-5) [StbMVersionInfoApi](#page-229-1) 1 [\[ECUC\\_StbM\\_00013\]](#page-229-2) [StbMEcucPartitionRef](#page-229-0) 0..1 [\[ECUC\\_StbM\\_00069\]](#page-229-3) [StbMGptTimerRef](#page-230-2) 0..1 [\[ECUC\\_StbM\\_00039\]](#page-230-3)

<span id="page-227-0"></span>**10.2.2 StbMGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-227-2"></span>**Container Name** StbMGeneral **Parent Container** [StbM](#page-225-4)

**Parameter Name** StbMDevErrorDetect **Parent Container** [StbMGeneral](#page-227-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-228-3"></span>**[ECUC\_StbM\_00027] Definition of EcucFloatParamDef StbMMainFunctionPeriod**

<span id="page-228-1"></span>**Pre-compile time** X All Variants

**Description** Schedule period of the main function StbM\_MainFunction. Unit: [s].

**Link time** –

**Post-build time** –

<span id="page-228-4"></span>**[ECUC\_StbM\_00038] Definition of EcucBooleanParamDef StbMTimeRecording**

**Description** Enables/Disables the usage of the recording functionality for Synchronized Time Bases for Global Time precision measurement purpose.

**Link time** –

**Post-build time** –

**Description** This interval defines, when a GPT Timer shall be started for Time Notification

<span id="page-228-5"></span>**[ECUC\_StbM\_00063] Definition of EcucFloatParamDef StbMTimerStartThreshold**

5

229 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-228-2"></span>Customers for which the corresponding Customer Timer is running [unit: seconds].

<span id="page-228-0"></span>**Pre-compile time** X All Variants

**Parameter Name** StbMMainFunctionPeriod

**Type** EcucFloatParamDef

**Parent Container** [StbMGeneral](#page-227-2)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [StbMGeneral](#page-227-2)

**Scope / Dependency** scope: local

**Parent Container** [StbMGeneral](#page-227-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Range** ]0 .. INF[ **Default value** –

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** StbMTimeRecordingSupport

**Type** EcucBooleanParamDef

**Parameter Name** StbMTimerStartThreshold

**Multiplicity** 1

**Value Configuration Class**

d

c

c

d

**Support** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-229-2"></span>**[ECUC\_StbM\_00013] Definition of EcucBooleanParamDef StbMVersionInfoApi** d

**Description** Activate/Deactivate the version information API (StbM\_GetVersionInfo). True: version

**Link time** –

<span id="page-229-0"></span>**Post-build time** –

<span id="page-229-3"></span>**[ECUC\_StbM\_00069] Definition of EcucReferenceDef StbMEcucPartitionRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

230 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Description** Reference to EcucPartition, where StbM module is assigned to.

<span id="page-229-1"></span>information API activated False: version information API deactivated.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** StbMVersionInfoApi **Parent Container** [StbMGeneral](#page-227-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** StbMEcucPartitionRef **Parent Container** [StbMGeneral](#page-227-2)

**Type** Reference to EcucPartition

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

c

The designated GPT timer has to be configured to have a tick duration of one micro

<span id="page-230-3"></span>**[ECUC\_StbM\_00039] Definition of EcucReferenceDef StbMGptTimerRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_StbM\_00003] Definition of EcucParamConfContainerDef StbMSynchro-**

**Description** Synchronized time.base collects the information about a specific time-base provider

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-230-1"></span>within the system.

**Parameter Name Multiplicity ECUC ID**

[StbMAllowSystemWideGlobalTimeMaster](#page-231-0) 0..1 [\[ECUC\\_StbM\\_00066\]](#page-231-1) [StbMClearTimeleapCount](#page-232-1) 0..1 [\[ECUC\\_StbM\\_00037\]](#page-232-2) [StbMCyclicBackupInterval](#page-232-0) 0..1 [\[ECUC\\_StbM\\_00086\]](#page-232-3) [StbMIsSystemWideGlobalTimeMaster](#page-233-0) 1 [\[ECUC\\_StbM\\_00036\]](#page-233-2) [StbMMaxProgressionMismatchThreshold](#page-233-1) 1 [\[ECUC\\_StbM\\_00088\]](#page-233-3) [StbMNotificationInterface](#page-234-0) 1 [\[ECUC\\_StbM\\_00068\]](#page-234-5)

5

231 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-230-2"></span>configured.

**Type** Symbolic name reference to GptChannelConfiguration

second.

**Description** This represents an optional sub-container in case any Time Notification Customer is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** StbMGptTimerRef **Parent Container** [StbMGeneral](#page-227-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-230-0"></span>**10.2.3 StbMSynchronizedTimeBase**

**Parent Container** [StbM](#page-225-4)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Container Name** StbMSynchronizedTimeBase

**Multiplicity Configuration Class**

**Value Configuration Class**

**nizedTimeBase** d

c

disciplined hardware clock of this Synchronized Time Base.

which is notified is informed about the occurance of a Time-base

4

[StbMDisciplinedClock](#page-250-1) 0..1 This container holds parameters relevant for the adjustable/

[StbMFallbackTimeClock](#page-251-1) 0..1 References the hardware reference clock of this Synchronized

[StbMLocalTimeClock](#page-247-1) 0..1 References the hardware reference clock of this Synchronized Time Base. [StbMNotificationCustomer](#page-260-1) 0..\* This container holds the configuration of a notification customer,

[StbMTimeCorrection](#page-240-1) 0..1 Collects the information relevant for the rate- and offset

[StbMTimeRecording](#page-254-1) 0..1 Collects the information relevant for configuration of the

[StbMTimeValidation](#page-256-1) 0..1 Container with Time Validation configuration for Time Base.

<span id="page-231-1"></span>**[ECUC\_StbM\_00066] Definition of EcucBooleanParamDef StbMAllowSystem**

**Description** For postbuild variant of the StbM this parameter has to be set to true for a Global Time

5

232 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

service ports/interfaces is provided.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

correction of a Time Base.

<span id="page-231-0"></span>precision measurement of a Time Base.

Master that may act as a system-wide source of time. Otherwise no corresponding

The Global Time Master functionality behind the service ports/interfaces has to be enabled/disabled separately via parameter StbMIsSystemWideGlobalTimeMaster.

related event.

Time Base for fallback time feature.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** StbMAllowSystemWideGlobalTimeMaster

**Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Type** EcucBooleanParamDef

[StbMStatusNotificationCallback](#page-234-6) 0..1 [\[ECUC\\_StbM\\_00046\]](#page-234-7) [StbMStatusNotificationMask](#page-235-0) 0..1 [\[ECUC\\_StbM\\_00045\]](#page-235-1) [StbMStoreTimebaseNonVolatile](#page-236-1) 0..1 [\[ECUC\\_StbM\\_00031\]](#page-236-3) [StbMSynchronizedTimeBaseIdentifier](#page-236-0) 1 [\[ECUC\\_StbM\\_00021\]](#page-236-4) [StbMSynchronizedTimeBaseType](#page-237-0) 1 [\[ECUC\\_StbM\\_00100\]](#page-237-2) [StbMSyncLossTimeout](#page-237-1) 0..1 [\[ECUC\\_StbM\\_00028\]](#page-237-3) [StbMTimeLeapFutureThreshold](#page-238-0) 0..1 [\[ECUC\\_StbM\\_00041\]](#page-238-2) [StbMTimeLeapPastThreshold](#page-238-1) 0..1 [\[ECUC\\_StbM\\_00042\]](#page-238-3) [StbMSourceTimeBase](#page-239-0) 0..1 [\[ECUC\\_StbM\\_00074\]](#page-239-1)

**Included Parameters**

**Included Containers**

c

**WideGlobalTimeMaster** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

4

<span id="page-232-2"></span>**[ECUC\_StbM\_00037] Definition of EcucIntegerParamDef StbMClearTimeleap**

**Description** This attribute describes the required number of updates to the Time Base where the

<span id="page-232-1"></span>time difference to the previous value has to remain below StbMTimeLeapPast Threshold/StbMTimeLeapFutureThreshold until the TIMELEAP\_PAST/TIMELEAP\_

FUTURE bit within timeBaseStatus of the Time Base is cleared.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-232-3"></span>**[ECUC\_StbM\_00086] Definition of EcucFloatParamDef StbMCyclicBackupInter-**

**Description** Time interval to calculate the "backup" time to be stored in NvM [unit: seconds].

<span id="page-232-0"></span>5

233 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 1 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**val** d

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false

**Parameter Name** StbMCyclicBackupInterval **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Type** EcucFloatParamDef

**Range** ]0 .. 65535]

**Parameter Name** StbMClearTimeleapCount **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

**Count** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-233-2"></span>**[ECUC\_StbM\_00036] Definition of EcucBooleanParamDef StbMIsSystemWide**

**Description** This parameter shall be set to true for a Global Time Master that acts as a system-wide source of time information with respect to Global Time.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-233-3"></span>**[ECUC\_StbM\_00088] Definition of EcucFloatParamDef StbMMaxProgressionMis-**

**Description** This represents the maximum allowed difference between local time and fallback time

<span id="page-233-1"></span>5

234 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

of the time base [unit: seconds].

**Tags:** atp.Status=draft

<span id="page-233-0"></span>It is possible that several Global Time Masters exist that have set this parameter set to true because the Global Time Masters exist once per Global Time Domain and one ECU may own several Global Time Domains on different buses it is connected to.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** StbMIsSystemWideGlobalTimeMaster

**Parameter Name** StbMMaxProgressionMismatchThreshold

**Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Type** EcucFloatParamDef

**Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**GlobalTimeMaster** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Range** [0 .. INF[

**Scope / Dependency** scope: local

**Value Configuration Class**

**matchThreshold** *Status:* DRAFT

c

c

d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-234-5"></span>**[ECUC\_StbM\_00068] Definition of EcucEnumerationParamDef StbMNotification**

**Description** The parameter defines what type of interface shall be used to notify a customer of a

<span id="page-234-4"></span>–

<span id="page-234-3"></span>CALLBACK –

NO\_NOTIFICATION –

<span id="page-234-1"></span>SR\_INTERFACE –

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-234-6"></span>**Post-build time** –

<span id="page-234-7"></span>**[ECUC\_StbM\_00046] Definition of EcucFunctionNameDef StbMStatusNotifica-**

**Description** Name of the customer specific status notification callback function, which shall be called, if a non-masked status event occurs. 5

235 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** StbMStatusNotificationCallback **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**tionCallback** d

**Parameter Name** StbMNotificationInterface **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Type** EcucEnumerationParamDef

<span id="page-234-0"></span>status event.

INTERFACE

<span id="page-234-2"></span>CALLBACK\_AND\_SR\_

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Interface** d

**Range**

c

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: StbMStatusNotificationCallback shall be available, if and only if Stb MNotificationInterface is set to either CALLBACK or CALLBACK\_AND\_SR\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-235-1"></span>**[ECUC\_StbM\_00045] Definition of EcucIntegerParamDef StbMStatusNotification**

**Description** The parameter defines the initial value for NotificationMask mask, which defines the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

236 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-235-0"></span>events for which the event notification callback function shall be called.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

INTERFACE.

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** StbMStatusNotificationMask **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

c

c

**Mask** d

**Type** EcucFunctionNameDef

<span id="page-236-3"></span>**[ECUC\_StbM\_00031] Definition of EcucEnumerationParamDef StbMStoreTime-**

**Description** This allows for specifying that the Time Base shall be stored in the NvRam.

<span id="page-236-2"></span><span id="page-236-1"></span>STORAGE –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Identification of a Synchronized Time Base via a unique identifier.

• 128 .. 65535: Reserved

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

237 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-236-4"></span>**[ECUC\_StbM\_00021] Definition of EcucIntegerParamDef StbMSynchronizedTime**

• 0 .. 127: Synchronized Time Bases and Pure Local Time Bases

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**baseNonVolatile** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**BaseIdentifier** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

c

c

**Parameter Name** StbMStoreTimebaseNonVolatile **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Type** EcucEnumerationParamDef

**Range** NO\_STORAGE –

**Parameter Name** StbMSynchronizedTimeBaseIdentifier

<span id="page-236-0"></span>Range:

**Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

<span id="page-237-4"></span><span id="page-237-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-237-2"></span>**[ECUC\_StbM\_00100] Definition of EcucEnumerationParamDef StbMSynchro-**

TBTYPE\_PURELOCAL Pure Local Time Base.

TBTYPE\_SYNCHRONIZED Synchronized Time Base.

**Pre-compile time** X All Variants

**Link time** –

<span id="page-237-1"></span>**Post-build time** –

<span id="page-237-3"></span>**[ECUC\_StbM\_00028] Definition of EcucFloatParamDef StbMSyncLossTimeout** d

**Description** This attribute describes the timeout for the situation that the time synchronization gets lost in the scope of the time domain. Unit: seconds

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

238 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**nizedTimeBaseType**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parameter Name** StbMSyncLossTimeout **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Parameter Name** StbMSynchronizedTimeBaseType **Parent Container** [StbMSynchronizedTimeBase](#page-230-1) **Description** Definition of the type of a Time Base.

**Type** EcucEnumerationParamDef

**Default value** [TBTYPE\\_SYNCHRONIZED](#page-237-4)

**Tags:** atp.Status=draft

*Status:* DRAFT

d

**Range**

c

c

<span id="page-238-2"></span>**[ECUC\_StbM\_00041] Definition of EcucFloatParamDef StbMTimeLeapFuture**

**Description** This represents the maximum allowed positive difference between a newly received

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-238-3"></span>**[ECUC\_StbM\_00042] Definition of EcucFloatParamDef StbMTimeLeapPast**

**Description** This represents the maximum allowed negative difference between the current Local

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

239 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-238-1"></span>Time Base value and a newly received Global Time Base value [unit: seconds].

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-238-0"></span>Global Time Base value and the current Local Time Base value [unit: seconds].

**Threshold** d

**Parameter Name** StbMTimeLeapFutureThreshold **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Threshold** d

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** StbMTimeLeapPastThreshold **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Type** EcucFloatParamDef

**Type** EcucFloatParamDef

<span id="page-239-0"></span>makes the referenced Time Base the source Time Base for cloning and the current

<span id="page-239-1"></span>**[ECUC\_StbM\_00074] Definition of EcucReferenceDef StbMSourceTimeBase** d

**Description** This is a reference to a Time Base, which the current Time Base is cloned from. This

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Time the destination Time Base for cloning.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

240 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Parameter Name** StbMSourceTimeBase **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Type** Reference to [StbMSynchronizedTimeBase](#page-230-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

+literal

+literal

+literal

+literal

+parameter

+parameter

+parameter

+parameter

+parameter

NO\_STORAGE: EcucEnumerationLiteralDef

STORAGE: EcucEnumerationLiteralDef

TBTYPE\_SYNCHRONIZED: EcucEnumerationLiteralDef TBTYPE\_PURELOCAL: EcucEnumerationLiteralDef

StbMSynchronizedTimeBaseIdentifier: EcucIntegerParamDef

StbMSynchronizedTimeBaseType: EcucEnumerationParamDef defaultValue = TBTYPE\_SYNCHRONIZED

StbMStoreTimebaseNonVolatile: EcucEnumerationParamDef

StbMSyncLossTimeout: EcucFloatParamDef

StbMStatusNotificationCallback: EcucFunctionNameDef

**Figure 10.2**

**[ECUC\_StbM\_00048] Definition of EcucParamConfContainerDef StbMTimeCor-**

**Description** Collects the information relevant for the rate- and offset correction of a Time Base.

<span id="page-240-1"></span>5

241 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Link time** –

**Multiplicity Configuration Class Pre-compile time** X All Variants

StbMSourceTimeBase: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

StbMTimeLeapFutureThreshold: EcucFloatParamDef

min = 0 max = 65535 symbolicNameValue = true

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

<span id="page-240-0"></span>**10.2.4 StbMTimeCorrection**

**Post-Build Variant Multiplicity** false

**Container Name** StbMTimeCorrection **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**rection** d

+destination

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R24-11

StbMIsSystemWideGlobalTimeMaster: EcucBooleanParamDef

> StbMCyclicBackupInterval: EcucFloatParamDef

StbMAllowSystemWideGlobalTimeMaster: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

> StbMStatusNotificationMask: EcucIntegerParamDef

min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = 65535.0 lowerMultiplicity = 0 upperMultiplicity = 1

StbMTimeLeapPastThreshold: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

4

<span id="page-241-1"></span>**[ECUC\_StbM\_00043] Definition of EcucBooleanParamDef StbMAllowMasterRate**

**Description** This attribute describes whether the rate correction value of a Time Base can be set by

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

242 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• false: the rate correction value can not be set by StbM\_SetRateCorrection() • true: the rate correction value can be set by StbM\_SetRateCorrection()

<span id="page-241-0"></span>StbM\_SetRateCorrection():

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** StbMAllowMasterRateCorrection

**Parent Container** [StbMTimeCorrection](#page-240-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

[StbMAllowMasterRateCorrection](#page-241-0) 0..1 [\[ECUC\\_StbM\\_00043\]](#page-241-1) [StbMMasterRateDeviationMax](#page-242-1) 0..1 [\[ECUC\\_StbM\\_00044\]](#page-242-2) [StbMOffsetCorrectionAdaptionInterval](#page-242-0) 0..1 [\[ECUC\\_StbM\\_00057\]](#page-242-3) [StbMOffsetCorrectionJumpThreshold](#page-243-1) 0..1 [\[ECUC\\_StbM\\_00056\]](#page-243-2) [StbMRateCorrectionMeasurementDuration](#page-243-0) 0..1 [\[ECUC\\_StbM\\_00054\]](#page-243-3) [StbMRateCorrectionsPerMeasurementDuration](#page-244-0) 0..1 [\[ECUC\\_StbM\\_00055\]](#page-244-2) [StbMRateCorrectionThreshold](#page-244-1) 0..1 [\[ECUC\\_StbM\\_00099\]](#page-244-3) [StbMRateSource](#page-245-0) 0..1 [\[ECUC\\_StbM\\_00101\]](#page-245-3)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Correction** d

c

c

<span id="page-242-2"></span>**[ECUC\_StbM\_00044] Definition of EcucIntegerParamDef StbMMasterRateDevia-**

**Description** This attribute describes the maximum allowed absolute value of the rate deviation value to be set by StbM\_SetRateCorrection() [unit: ppm].

<span id="page-242-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-242-3"></span>**[ECUC\_StbM\_00057] Definition of EcucFloatParamDef StbMOffsetCorrection**

**Description** Defines the interval during which the adaptive rate correction cancels out the rate- and

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

243 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-242-0"></span>time deviation [unit: seconds].

**tionMax** d

**Parameter Name** StbMMasterRateDeviationMax

**Parent Container** [StbMTimeCorrection](#page-240-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**AdaptionInterval** d

c

c

**Range** 0 .. 32000

**Scope / Dependency** scope: local

**Parameter Name** StbMOffsetCorrectionAdaptionInterval

**Parent Container** [StbMTimeCorrection](#page-240-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-243-1"></span>linear reduction over a defined timespan. Values equal- and greater than this value will be corrected by immediately setting the correct time- and rate in form of a jump [unit:

<span id="page-243-2"></span>**[ECUC\_StbM\_00056] Definition of EcucFloatParamDef StbMOffsetCorrection**

**Description** Threshold for the correction method. Deviations below this value will be corrected by a

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-243-0"></span>**Post-build time** –

**Description** Definition of the time span [s] which is used to calculate the rate deviation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

244 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-243-3"></span>**[ECUC\_StbM\_00054] Definition of EcucFloatParamDef StbMRateCorrectionMea-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**JumpThreshold** d

**Parameter Name** StbMOffsetCorrectionJumpThreshold

seconds].

**Parameter Name** StbMRateCorrectionMeasurementDuration

**Parent Container** [StbMTimeCorrection](#page-240-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**surementDuration** d

c

c

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [StbMTimeCorrection](#page-240-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** 1 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-244-2"></span>**[ECUC\_StbM\_00055] Definition of EcucIntegerParamDef StbMRateCorrections**

**Description** Number of simultaneous rate measurements to determine the current rate deviation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-244-3"></span>**[ECUC\_StbM\_00099] Definition of EcucIntegerParamDef StbMRateCorrection**

**Description** Threshold for rate correction calculation to determine whether the absolute value of the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

245 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-244-1"></span>calculated rate deviation exceeds the accepted range. A value of 0 deactivates the

<span id="page-244-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** StbMRateCorrectionsPerMeasurementDuration

**PerMeasurementDuration** d

**Multiplicity** 0..1

**Default value** 1 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Threshold** d

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** StbMRateCorrectionThreshold

check.

**Parent Container** [StbMTimeCorrection](#page-240-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 32000

**Scope / Dependency** scope: local

**Parent Container** [StbMTimeCorrection](#page-240-1)

**Type** EcucIntegerParamDef

<span id="page-245-2"></span>the Timesync module does the rate

StbM

measurement and provides the rate value to the

<span id="page-245-3"></span>**[ECUC\_StbM\_00101] Definition of EcucEnumerationParamDef StbMRateSource**

*Status:* DRAFT

**Parameter Name** StbMRateSource **Parent Container** [StbMTimeCorrection](#page-240-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Selects which module does the rate measurement.

<span id="page-245-1"></span>MODULE

<span id="page-245-0"></span>**Tags:** atp.Status=draft

**Range** RATE\_SOURCE\_STBM the StbM itself does a rate measurement

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

246 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

RATE\_SOURCE\_TIMESYNC\_

d

c

StbMRateCorrectionMeasurementDuration: EcucFloatParamDef

StbMRateCorrectionsPerMeasurementDuration: EcucIntegerParamDef

> StbMOffsetCorrectionJumpThreshold: EcucFloatParamDef

StbMOffsetCorrectionAdaptionInterval: EcucFloatParamDef

StbMAllowMasterRateCorrection: EcucBooleanParamDef

StbMMasterRateDeviationMax: EcucIntegerParamDef

StbMRateCorrectionThreshold: EcucIntegerParamDef

StbMRateSource: EcucEnumerationParamDef

**Figure 10.3**

247 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = INF defaultValue = 1.0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 65535 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0.0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

min = 0 max = 32000 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 32000 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTimeCorrection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

RATE\_SOURCE\_TIMESYNC\_MODULE: EcucEnumerationLiteralDef

RATE\_SOURCE\_STBM: EcucEnumerationLiteralDef

+literal

+literal

**[ECUC\_StbM\_00047] Definition of EcucParamConfContainerDef StbMLocalTime**

<span id="page-247-1"></span>**Pre-compile time** X All Variants

**Description** References the hardware reference clock of this Synchronized Time Base.

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

[StbMClockFrequency](#page-247-2) 0..1 [\[ECUC\\_StbM\\_00051\]](#page-247-3) [StbMClockPrescaler](#page-248-1) 0..1 [\[ECUC\\_StbM\\_00052\]](#page-248-2) [StbMLocalTimeHardware](#page-248-0) 1 [\[ECUC\\_StbM\\_00053\]](#page-248-3)

<span id="page-247-3"></span>**[ECUC\_StbM\_00051] Definition of EcucIntegerParamDef StbMClockFrequency** d

<span id="page-247-2"></span>**Pre-compile time** X All Variants

**Description** Represents the frequency [Hz] of the HW reference clock used by the StbM.

**Link time** –

**Post-build time** –

248 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-247-0"></span>**10.2.5 StbMLocalTimeClock**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name** StbMLocalTimeClock **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Parameter Name** StbMClockFrequency **Parent Container** [StbMLocalTimeClock](#page-247-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Clock** d

<span id="page-248-2"></span>**[ECUC\_StbM\_00052] Definition of EcucIntegerParamDef StbMClockPrescaler** d

**Description** Represents the prescaler to calculate the resulting frequency of the HW reference

**Link time** –

**Post-build time** –

<span id="page-248-3"></span>**[ECUC\_StbM\_00053] Definition of EcucChoiceReferenceDef StbMLocalTime**

**Type** Choice reference to [ CanTSynGlobalTimeDomain, EthTSynGlobalTimeDomain, Gpt

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-248-0"></span>ChannelConfiguration, OsCounter ]

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

249 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

<span id="page-248-1"></span>clock used by the StbM.

**Parameter Name** StbMClockPrescaler **Parent Container** [StbMLocalTimeClock](#page-247-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** StbMLocalTimeHardware **Parent Container** [StbMLocalTimeClock](#page-247-1)

**Description** Reference to the local time hardware.

**Value Configuration Class**

c

c

**Hardware** d

StbMClockFrequency: EcucIntegerParamDef

StbMClockPrescaler: EcucIntegerParamDef

StbMLocalTimeHardware: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.4**

250 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMLocalTimeClock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

+destination

+destination

+destination

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

+reference

StbMLocalTimeClock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +reference

**Figure 10.5**

**[ECUC\_StbM\_00103] Definition of EcucParamConfContainerDef StbMDisciplined**

**Description** This container holds parameters relevant for the adjustable/disciplined hardware clock

**Pre-compile time** X All Variants

<span id="page-250-1"></span>of this Synchronized Time Base.

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[StbMDisciplinedClockHardwareRef](#page-251-2) 1 [\[ECUC\\_StbM\\_00102\]](#page-251-3)

251 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

StbMTimeCorrection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

StbMDisciplinedClock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-250-0"></span>**10.2.6 StbMDisciplinedClock**

+subContainer

+subContainer

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Clock**

d

*Status:* DRAFT

**Container Name** StbMDisciplinedClock **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

AUTOSAR CP R24-11

StbMRateSource: EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

StbMDisciplinedClockHardwareRef: EcucReferenceDef

+destination

+destination

EthTSynGlobalTimeDomain: EcucParamConfContainerDef

(from EthTSyn)

lowerMultiplicity = 1 upperMultiplicity = \*

StbMLocalTimeHardware: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-251-3"></span>**[ECUC\_StbM\_00102] Definition of EcucReferenceDef StbMDisciplinedClock**

<span id="page-251-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_StbM\_00089] Definition of EcucParamConfContainerDef StbMFallback**

**Description** References the hardware reference clock of this Synchronized Time Base for fallback

**Link time** –

**Post-build time** –

252 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**No Included Containers**

**HardwareRef**

*Status:* DRAFT

**Parameter Name** StbMDisciplinedClockHardwareRef

**Type** Reference to EthTSynGlobalTimeDomain

**Description** Reference to the adjustable/disciplined hardware clock. **Tags:** atp.Status=draft

**Parent Container** [StbMDisciplinedClock](#page-250-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-251-0"></span>**10.2.7 StbMFallbackTimeClock**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** StbMFallbackTimeClock **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

<span id="page-251-1"></span>time feature.

**Tags:** atp.Status=draft

c

d

c

d

**TimeClock**

*Status:* DRAFT

**Included Parameters**

**No Included Containers**

**ClockFrequency** *Status:* DRAFT

c

d

c

d

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** StbMFallbackTimeClockFrequency

**Parent Container** [StbMFallbackTimeClock](#page-251-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** StbMFallbackTimeClockPrescaler

**Parent Container** [StbMFallbackTimeClock](#page-251-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**ClockPrescaler** *Status:* DRAFT

[StbMFallbackTimeClockFrequency](#page-252-1) 0..1 [\[ECUC\\_StbM\\_00091\]](#page-252-2) [StbMFallbackTimeClockPrescaler](#page-252-0) 0..1 [\[ECUC\\_StbM\\_00092\]](#page-252-3) [StbMFallbackTimeHardware](#page-253-0) 1 [\[ECUC\\_StbM\\_00093\]](#page-253-1)

<span id="page-252-2"></span>**[ECUC\_StbM\_00091] Definition of EcucIntegerParamDef StbMFallbackTime**

**Description** Represents the frequency [Hz] of the HW reference clock used by the StbM.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-252-3"></span>**[ECUC\_StbM\_00092] Definition of EcucIntegerParamDef StbMFallbackTime**

**Description** Represents the prescaler to calculate the resulting frequency of the HW reference

<span id="page-252-0"></span>5

253 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

clock used by the StbM. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-252-1"></span>**Tags:** atp.Status=draft

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-253-1"></span>**[ECUC\_StbM\_00093] Definition of EcucChoiceReferenceDef StbMFallbackTime**

**Type** Choice reference to [ CanTSynGlobalTimeDomain, EthTSynGlobalTimeDomain, Gpt

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ChannelConfiguration, OsCounter ]

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

254 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** StbMFallbackTimeHardware **Parent Container** [StbMFallbackTimeClock](#page-251-1)

**Description** Reference to the local time hardware.

<span id="page-253-0"></span>**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**Hardware**

*Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

StbMFallbackTimeClockFrequency: EcucIntegerParamDef

StbMFallbackTimeClockPrescaler: EcucIntegerParamDef

StbMFallbackTimeHardware: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.6**

<span id="page-254-2"></span>**[ECUC\_StbM\_00049] Definition of EcucParamConfContainerDef StbMTime**

**Description** Collects the information relevant for configuration of the precision measurement of a

<span id="page-254-1"></span>5

255 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

StbMFallbackTimeClock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-254-0"></span>**10.2.8 StbMTimeRecording**

**Container Name** StbMTimeRecording

**Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

Time Base.

**Recording** d

AUTOSAR CP R24-11

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from CanTSyn)

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from OS) GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from GPT) EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from EthTSyn)

+destination

+destination

+destination

+destination

4

<span id="page-255-2"></span>**[ECUC\_StbM\_00060] Definition of EcucFunctionNameDef StbMSyncTimeRecord**

<span id="page-255-1"></span>measurement data for a Synchronized Time Base are available.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Name of the customer specific callback function, which shall be called, if a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-255-3"></span>**[ECUC\_StbM\_00058] Definition of EcucIntegerParamDef StbMSyncTimeRecord**

**Description** Represents the number of Blocks used for queing time measurement events for the Synchronized Time Base Record Table.

<span id="page-255-0"></span>5

256 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** StbMSyncTimeRecordBlockCallback

**Parameter Name** StbMSyncTimeRecordTableBlockCount

**Parent Container** [StbMTimeRecording](#page-254-1)

**Parent Container** [StbMTimeRecording](#page-254-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**TableBlockCount** d

[StbMSyncTimeRecordBlockCallback](#page-255-1) 0..1 [\[ECUC\\_StbM\\_00060\]](#page-255-2) [StbMSyncTimeRecordTableBlockCount](#page-255-0) 1 [\[ECUC\\_StbM\\_00058\]](#page-255-3)

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**BlockCallback** d

c

c

StbMSyncTimeRecordTableBlockCount: EcucIntegerParamDef

StbMSyncTimeRecordBlockCallback: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535

+parameter

**Figure 10.7**

<span id="page-256-2"></span>**[ECUC\_StbM\_00072] Definition of EcucParamConfContainerDef StbMTimeVali-**

<span id="page-256-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

257 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

+parameter

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTimeRecording: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-256-0"></span>**10.2.9 StbMTimeValidation**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** StbMTimeValidation

**Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**Description** Container with Time Validation configuration for Time Base.

**dation** d

**Type** EcucIntegerParamDef

**Included Parameters**

**No Included Containers**

**Threshold** d

c

c

d

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** StbMPdelayValidationThreshold

<span id="page-257-0"></span>[unit: seconds].

**Parent Container** [StbMTimeValidation](#page-256-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Parameter Name** StbMRateJitterThreshold **Parent Container** [StbMTimeValidation](#page-256-1)

**Type** EcucFloatParamDef

[StbMPdelayValidationThreshold](#page-257-0) 0..1 [\[ECUC\\_StbM\\_00097\]](#page-257-2) [StbMRateJitterThreshold](#page-257-1) 0..1 [\[ECUC\\_StbM\\_00095\]](#page-257-3) [StbMRateWanderIntervalWindow](#page-258-0) 0..1 [\[ECUC\\_StbM\\_00098\]](#page-258-2) [StbMRateWanderThreshold](#page-258-1) 0..1 [\[ECUC\\_StbM\\_00096\]](#page-258-3) [StbMTimeValidationRecordTableBlockCount](#page-259-0) 1 [\[ECUC\\_StbM\\_00073\]](#page-259-1)

<span id="page-257-2"></span>**[ECUC\_StbM\_00097] Definition of EcucFloatParamDef StbMPdelayValidation**

**Description** This represents the maximum allowed threshold of the Pdelay value of the time base

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the maximum allowed threshold for rate jitter.

<span id="page-257-3"></span>**[ECUC\_StbM\_00095] Definition of EcucFloatParamDef StbMRateJitterThreshold**

<span id="page-257-1"></span>5

258 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

<span id="page-258-2"></span>**[ECUC\_StbM\_00098] Definition of EcucIntegerParamDef StbMRateWanderInter-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-258-0"></span>**Post-build time** –

**Description** This represents the window to take sample for calculation of rate wander.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-258-1"></span>**Post-build time** –

**Description** This represents the maximum allowed threshold for rate wander.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Link time** –

5

259 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-258-3"></span>**[ECUC\_StbM\_00096] Definition of EcucFloatParamDef StbMRateWanderThresh-**

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** StbMRateWanderIntervalWindow

**Parent Container** [StbMTimeValidation](#page-256-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Parameter Name** StbMRateWanderThreshold **Parent Container** [StbMTimeValidation](#page-256-1)

**Type** EcucFloatParamDef

**Value Configuration Class**

c

c

**old** d

**valWindow** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-259-0"></span>4

<span id="page-259-1"></span>**[ECUC\_StbM\_00073] Definition of EcucIntegerParamDef StbMTimeValidation**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

260 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

c

**Scope / Dependency** scope: local

**Parent Container** [StbMTimeValidation](#page-256-1)

**Type** EcucIntegerParamDef

**Parameter Name** StbMTimeValidationRecordTableBlockCount

**Description** Size of record table for Time Validation (number of blocks).

**RecordTableBlockCount** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

StbMTimeValidationRecordTableBlockCount: EcucIntegerParamDef

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

StbMRateWanderIntervalWindow: EcucIntegerParamDef

StbMPdelayValidationThreshold: EcucFloatParamDef

StbMRateWanderThreshold: EcucFloatParamDef

StbMRateJitterThreshold: EcucFloatParamDef

> min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**Figure 10.8**

**[ECUC\_StbM\_00050] Definition of EcucParamConfContainerDef StbMNotifica-**

**Description** This container holds the configuration of a notification customer, which is notified is

**Link time** –

**Post-build time** –

5

261 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-260-1"></span>informed about the occurance of a Time-base related event.

**Pre-compile time** X All Variants

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTimeValidation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-260-0"></span>**10.2.10 StbMNotificationCustomer**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Container Name** StbMNotificationCustomer **Parent Container** [StbMSynchronizedTimeBase](#page-230-1)

**tionCustomer** d

4

<span id="page-261-2"></span>**[ECUC\_StbM\_00062] Definition of EcucIntegerParamDef StbMNotificationCus-**

<span id="page-261-1"></span>**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** StbMNotificationCustomerId **Parent Container** [StbMNotificationCustomer](#page-260-1)

**Description** Identification of a event notification customer.

[StbMNotificationCustomerId](#page-261-1) 1 [\[ECUC\\_StbM\\_00062\]](#page-261-2) [StbMTimeNotificationCallback](#page-261-0) 0..1 [\[ECUC\\_StbM\\_00064\]](#page-261-3)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-261-0"></span>**Post-build time** –

<span id="page-261-3"></span>**[ECUC\_StbM\_00064] Definition of EcucFunctionNameDef StbMTimeNotification**

**Description** Name of the customer specific notification callback function, which shall be called, if the time previously set by the customer is reached.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

262 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** StbMTimeNotificationCallback **Parent Container** [StbMNotificationCustomer](#page-260-1)

**Type** EcucFunctionNameDef

c

c

c

**Callback** d

**tomerId** d

StbMNotificationCustomerId: EcucIntegerParamDef

symbolicNameValue = true

StbMTimeNotificationCallback: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-262-1"></span>by getting synchronized with the current (global) definition of time and passage of time.

min = 0 max = 65535

+parameter

**Figure 10.9**

**[ECUC\_StbM\_00004] Definition of EcucParamConfContainerDef StbMTriggered**

**Description** The triggered customer is directly triggered by the Synchronized Time-base Manager

263 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

[StbMTriggeredCustomerPeriod](#page-263-2) 1 [\[ECUC\\_StbM\\_00020\]](#page-263-3) [StbMOSScheduleTableRef](#page-263-0) 1 [\[ECUC\\_StbM\\_00007\]](#page-263-4) [StbMSynchronizedTimeBaseRef](#page-263-1) 1 [\[ECUC\\_StbM\\_00010\]](#page-263-5)

**Pre-compile time** X All Variants

+parameter

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMNotificationCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-262-0"></span>**10.2.11 StbMTriggeredCustomer**

**Parent Container** [StbM](#page-225-4)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** StbMTriggeredCustomer

**Customer** d

<span id="page-263-3"></span>**[ECUC\_StbM\_00020] Definition of EcucIntegerParamDef StbMTriggeredCus-**

**Description** The triggering period of the triggered customer, called by the StbM\_MainFunction. The period is documented in microseconds.

**Link time** –

**Post-build time** –

<span id="page-263-4"></span>**[ECUC\_StbM\_00007] Definition of EcucReferenceDef StbMOSScheduleTableRef**

**Pre-compile time** X All Variants

**Description** Mandatory reference to synchronized OS ScheduleTable, which will be explicitly

**Link time** –

**Post-build time** –

<span id="page-263-5"></span>**[ECUC\_StbM\_00010] Definition of EcucReferenceDef StbMSynchronizedTime**

<span id="page-263-0"></span>synchronized by the StbM.

**Description** Mandatory reference to the required synchronized time-base.

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-263-1"></span>5

264 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-263-2"></span>**Pre-compile time** X All Variants

**tomerPeriod** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parameter Name** StbMOSScheduleTableRef **Parent Container** [StbMTriggeredCustomer](#page-262-1)

**Type** Reference to OsScheduleTable

**Parameter Name** StbMSynchronizedTimeBaseRef

**Type** Reference to [StbMSynchronizedTimeBase](#page-230-1)

**Parent Container** [StbMTriggeredCustomer](#page-262-1)

**Value Configuration Class**

c

d

c

**BaseRef** d

**Parameter Name** StbMTriggeredCustomerPeriod **Parent Container** [StbMTriggeredCustomer](#page-262-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

+destination

+destination

4

**Post-build time** –

StbMOSScheduleTableRef: EcucReferenceDef

StbMSynchronizedTimeBaseRef: EcucReferenceDef

StbMTriggeredCustomerPeriod: EcucIntegerParamDef

<span id="page-264-1"></span>**Figure 10.10**

**[ECUC\_StbM\_00075] Definition of EcucParamConfContainerDef StbMFreshness**

min = 0 max = 4294967295

+reference

+parameter

<span id="page-264-0"></span>**10.2.12 StbMFreshnessValueInformation**

**Container Name** StbMFreshnessValueInformation

**Description** Container with the Freshness Value configurations

**Container Name Multiplicity Scope / Dependency**

**Parameter Name Multiplicity ECUC ID**

[StbMGetRxFreshnessValueFuncName](#page-265-1) 0..1 [\[ECUC\\_StbM\\_00081\]](#page-265-2) [StbMGetTxConfFreshnessValueFuncName](#page-265-0) 0..1 [\[ECUC\\_StbM\\_00080\]](#page-265-3) [StbMGetTxFreshnessValueFuncName](#page-266-1) 0..1 [\[ECUC\\_StbM\\_00078\]](#page-266-2) [StbMGetTxTruncFreshnessValueFuncName](#page-266-0) 0..1 [\[ECUC\\_StbM\\_00079\]](#page-266-3) [StbMQueryFreshnessValue](#page-267-0) 1 [\[ECUC\\_StbM\\_00076\]](#page-267-3)

[StbMFreshnessValue](#page-269-1) 0..\* Container with the Freshness Value configurations

265 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

+reference

**Scope / Dependency** scope: local

StbMTriggeredCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**ValueInformation** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Parent Container** [StbM](#page-225-4)

c

AUTOSAR CP R24-11

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-265-2"></span>**[ECUC\_StbM\_00081] Definition of EcucFunctionNameDef StbMGetRxFreshness**

<span id="page-265-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-265-0"></span>**Post-build time** –

**Description** Function pointer to call within StbM\_SPduTxConfirmation() context.

<span id="page-265-3"></span>**[ECUC\_StbM\_00080] Definition of EcucFunctionNameDef StbMGetTxConfFresh-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

266 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Parameter Name** StbMGetRxFreshnessValueFuncName **Parent Container** [StbMFreshnessValueInformation](#page-264-1)

**Parameter Name** StbMGetTxConfFreshnessValueFuncName

**Parent Container** [StbMFreshnessValueInformation](#page-264-1)

**Type** EcucFunctionNameDef

**Description** Function pointer to call within StbM\_GetRxFreshness() context.

**ValueFuncName** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**nessValueFuncName** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Type** EcucFunctionNameDef

<span id="page-266-2"></span>**[ECUC\_StbM\_00078] Definition of EcucFunctionNameDef StbMGetTxFreshness**

<span id="page-266-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-266-0"></span>**Post-build time** –

**Description** Function pointer to call within StbM\_GetTxFreshnessTruncData() context.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

267 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-266-3"></span>**[ECUC\_StbM\_00079] Definition of EcucFunctionNameDef StbMGetTxTrunc**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** StbMGetTxFreshnessValueFuncName **Parent Container** [StbMFreshnessValueInformation](#page-264-1)

**Parameter Name** StbMGetTxTruncFreshnessValueFuncName

**Parent Container** [StbMFreshnessValueInformation](#page-264-1)

**Type** EcucFunctionNameDef

**Description** Function pointer to call within StbM\_GetTxFreshness() context.

**ValueFuncName** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**FreshnessValueFuncName** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

c

c

**Type** EcucFunctionNameDef

<span id="page-267-1"></span>CFUNC The StbM queries the freshness for every time

<span id="page-267-4"></span>NONE The StbM does not use the freshness value.

<span id="page-267-2"></span>SERVICE The StbM queries the freshness for every time

<span id="page-267-0"></span>sync message using a C function API.

sync message using the Rte service port

FreshnessManagement.

<span id="page-267-3"></span>**[ECUC\_StbM\_00076] Definition of EcucEnumerationParamDef StbMQueryFresh-**

C-function (CD) or a software component (SW-C).

**Pre-compile time** X All Variants

**Description** This parameter specifies if the freshness value shall be determined through a

**Link time** –

**Post-build time** –

268 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**nessValue** d

**Range**

c

**Parameter Name** StbMQueryFreshnessValue **Parent Container** [StbMFreshnessValueInformation](#page-264-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Default value** [NONE](#page-267-4) **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

+literal

+literal

+literal

StbMFreshnessValueInformation:

StbMFreshnessValue: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

EcucParamConfContainerDef StbMQueryFreshnessValue:

EcucEnumerationParamDef defaultValue = NONE

> StbMGetTxTruncFreshnessValueFuncName: EcucFunctionNameDef

StbMGetTxConfFreshnessValueFuncName: EcucFunctionNameDef

StbMGetRxFreshnessValueFuncName: EcucFunctionNameDef

> StbMFreshnessValueTruncLength: EcucIntegerParamDef

StbMProvideTxTruncatedFreshnessValue: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

StbMFreshnessValueLength: EcucIntegerParamDef

StbMFreshnessValueId: EcucIntegerParamDef

min = 0 max = 64 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 64 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10.11**

269 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

+parameter

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

StbMGetTxFreshnessValueFuncName: EcucFunctionNameDef

> lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R24-11

NONE: EcucEnumerationLiteralDef

CFUNC: EcucEnumerationLiteralDef

SERVICE: EcucEnumerationLiteralDef

**[ECUC\_StbM\_00082] Definition of EcucParamConfContainerDef StbMFreshness**

<span id="page-269-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-269-0"></span>**10.2.13 StbMFreshnessValue**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**Container Name** StbMFreshnessValue

**Parameter Name** StbMFreshnessValueId **Parent Container** [StbMFreshnessValue](#page-269-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [StbMFreshnessValueInformation](#page-264-1)

**Description** Container with the Freshness Value configurations

**Parameter Name Multiplicity ECUC ID**

[StbMFreshnessValueId](#page-269-2) 1 [\[ECUC\\_StbM\\_00083\]](#page-269-3) [StbMFreshnessValueLength](#page-270-0) 1 [\[ECUC\\_StbM\\_00084\]](#page-270-1) [StbMFreshnessValueTruncLength](#page-270-2) 1 [\[ECUC\\_StbM\\_00085\]](#page-270-3) [StbMProvideTxTruncatedFreshnessValue](#page-271-3) 1 [\[ECUC\\_StbM\\_00087\]](#page-271-4)

<span id="page-269-3"></span>**[ECUC\_StbM\_00083] Definition of EcucIntegerParamDef StbMFreshnessValueId**

**Description** This parameter defines the Id of the Freshness Value. The Freshness Value might be a

**Pre-compile time** X All Variants

<span id="page-269-2"></span>normal counter or a time value.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

270 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Value** d

<span id="page-270-0"></span>the key doesn't change the counter shall not overflow. The length of the counter shall be determined based on the expected life time of the corresponding key and frequency

<span id="page-270-2"></span>payload of the Secured Time Synchronization Messages. This length is specific to the least significant bits of the complete Freshness Counter. If the parameter is 0 no Freshness Value is included in the Secured Time Synchronization Messages.

<span id="page-270-1"></span>**[ECUC\_StbM\_00084] Definition of EcucIntegerParamDef StbMFreshnessValue**

**Description** This parameter defines the complete length in bits of the Freshness Value. As long as

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-270-3"></span>**[ECUC\_StbM\_00085] Definition of EcucIntegerParamDef StbMFreshnessValue**

**Description** This parameter defines the length in bits of the Freshness Value to be included in the

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

271 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

of usage of the counter.

**Length** d

**Parameter Name** StbMFreshnessValueLength **Parent Container** [StbMFreshnessValue](#page-269-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**TruncLength** d

c

c

**Range** 0 .. 64 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** StbMFreshnessValueTruncLength

**Parent Container** [StbMFreshnessValue](#page-269-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 64 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-271-4"></span>**[ECUC\_StbM\_00087] Definition of EcucBooleanParamDef StbMProvideTxTrun-**

**Description** This parameter specifies if the FVM shall provide the truncated freshness value directly or if the FV shall be truncated by the StbM.

**Link time** –

**Post-build time** –

**[SWS\_StbM\_CONSTR\_00001]** dIf variant is VARIANT-POST-BUILD, [StbMAl-](#page-231-0)

**[SWS\_StbM\_CONSTR\_00002]** dIf variant is VARIANT-POST-BUILD, [StbMIsSys](#page-233-0)[temWideGlobalTimeMaster](#page-233-0) can only be set to TRUE, if [StbMAllowSystemWide-](#page-231-0)

dIf parameter [StbMSynchronizedTimeBaseType](#page-237-0) is not equal to [TBTYPE\\_SYN-](#page-237-4)[CHRONIZED](#page-237-4), multiplicity of parameter [StbMCyclicBackupInterval](#page-232-0) shall be set to

dIf container [StbMTimeValidation](#page-256-1) is configured for a Time Base, the container

For details refer to the chapter 10.3 "Published Information" in [\[4,](#page-19-6) SWS BSW General].

272 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[StbMFallbackTimeClock](#page-251-1) shall be mandatory for that Time Base.c

[lowSystemWideGlobalTimeMaster](#page-231-0) shall be mandatory.c

<span id="page-271-3"></span>**Pre-compile time** X All Variants

**catedFreshnessValue** d

**Multiplicity** 1

**Value Configuration Class**

<span id="page-271-0"></span>**10.3 Constraints**

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

[GlobalTimeMaster](#page-231-0) is set to TRUE.c

<span id="page-271-2"></span>**[SWS\_StbM\_CONSTR\_00004]**

<span id="page-271-5"></span>**[SWS\_StbM\_CONSTR\_00005]**

<span id="page-271-1"></span>**10.4 Published Information**

*Status:* DRAFT

*Status:* DRAFT

0.c

**Parameter Name** StbMProvideTxTruncatedFreshnessValue

**Parent Container** [StbMFreshnessValue](#page-269-1)

**Type** EcucBooleanParamDef

<span id="page-272-0"></span>**A Not applicable requirements**

00438

dThese requirements are not applicable to this specification.c

*Upstream requirements:* RS\_TS\_00027, RS\_TS\_20031, RS\_TS\_20032, RS\_TS\_20033, RS\_-

273 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

TS\_20034, RS\_TS\_20035, RS\_TS\_20037, RS\_TS\_20038, RS\_TS\_- 20039, RS\_TS\_20040, RS\_TS\_20041, RS\_TS\_20042, RS\_TS\_20043, RS\_TS\_20045, RS\_TS\_20046, RS\_TS\_20047, RS\_TS\_20048, RS\_- TS\_20051, RS\_TS\_20052, RS\_TS\_20053, RS\_TS\_20054, RS\_TS\_- 20058, RS\_TS\_20059, RS\_TS\_20060, RS\_TS\_20061, RS\_TS\_20062, RS\_TS\_20066, RS\_TS\_20068, RS\_TS\_20071, RS\_TS\_20072, RS\_- TS\_20073, RS\_TS\_20074, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00336, SRS\_BSW\_00344, SRS\_BSW\_00375, SRS\_BSW\_- 00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_- 00422, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_-

**[SWS\_StbM\_NA\_00140]**

<span id="page-273-0"></span>**B Change history of AUTOSAR traceable itemss**

specification items do not appear as hyperlinks in the document.

**TOSAR Release R24-11**

[\[SWS\\_StbM\\_91030\]](#page-143-1)

[\[SWS\\_StbM\\_91011\]](#page-201-3)

<span id="page-273-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-273-3"></span>**B.1.2 Changed Specification Items in R24-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-273-1"></span>**B.1 Traceable item history of this document according to AU-**

[\[SWS\\_StbM\\_00627\]](#page-143-2) [\[SWS\\_StbM\\_00628\]](#page-143-3) [\[SWS\\_StbM\\_00629\]](#page-85-2) [\[SWS\\_StbM\\_00630\]](#page-135-3)

[\[ECUC\\_StbM\\_00021\]](#page-236-4) [\[ECUC\\_StbM\\_00049\]](#page-254-2) [\[ECUC\\_StbM\\_00072\]](#page-256-2) [\[ECUC\\_StbM\\_-](#page-257-3) [00095\]](#page-257-3) [\[ECUC\\_StbM\\_00096\]](#page-258-3) [\[ECUC\\_StbM\\_00097\]](#page-257-2) [\[ECUC\\_StbM\\_00098\]](#page-258-2) [\[ECUC\\_-](#page-237-2) [StbM\\_00100\]](#page-237-2) [\[ECUC\\_StbM\\_00101\]](#page-245-3) [\[SWS\\_StbM\\_00041\]](#page-123-5) [\[SWS\\_StbM\\_00181\]](#page-56-2) [\[SWS\\_StbM\\_00182\]](#page-57-0) [\[SWS\\_StbM\\_00183\]](#page-58-0) [\[SWS\\_StbM\\_00185\]](#page-59-2) [\[SWS\\_StbM\\_00187\]](#page-59-3) [\[SWS\\_StbM\\_00240\]](#page-178-2) [\[SWS\\_StbM\\_00247\]](#page-181-1) [\[SWS\\_StbM\\_00262\]](#page-55-1) [\[SWS\\_StbM\\_00263\]](#page-141-1) [\[SWS\\_StbM\\_00272\]](#page-144-1) [\[SWS\\_StbM\\_00278\]](#page-91-0) [\[SWS\\_StbM\\_00305\]](#page-57-1) [\[SWS\\_StbM\\_00312\]](#page-98-1) [\[SWS\\_StbM\\_00314\]](#page-99-0) [\[SWS\\_StbM\\_00317\]](#page-99-2) [\[SWS\\_StbM\\_00339\]](#page-185-1) [\[SWS\\_StbM\\_00350\]](#page-63-1) [\[SWS\\_StbM\\_00351\]](#page-63-2) [\[SWS\\_StbM\\_00353\]](#page-75-0) [\[SWS\\_StbM\\_00356\]](#page-74-1) [\[SWS\\_StbM\\_00362\]](#page-70-1) [\[SWS\\_StbM\\_00371\]](#page-68-1) [\[SWS\\_StbM\\_00377\]](#page-66-1) [\[SWS\\_StbM\\_00386\]](#page-141-3) [\[SWS\\_StbM\\_00387\]](#page-174-4) [\[SWS\\_StbM\\_00392\]](#page-139-3) [\[SWS\\_StbM\\_00394\]](#page-146-2) [\[SWS\\_StbM\\_00397\]](#page-71-2) [\[SWS\\_StbM\\_00399\]](#page-54-2) [\[SWS\\_StbM\\_00400\]](#page-73-1) [\[SWS\\_StbM\\_00412\]](#page-71-3) [\[SWS\\_StbM\\_00422\]](#page-80-2) [\[SWS\\_StbM\\_00424\]](#page-77-1) [\[SWS\\_StbM\\_00425\]](#page-58-1) [\[SWS\\_StbM\\_00428\]](#page-96-2) [\[SWS\\_StbM\\_00431\]](#page-78-2) [\[SWS\\_StbM\\_00437\]](#page-35-1) [\[SWS\\_StbM\\_00510\]](#page-210-1) [\[SWS\\_StbM\\_00527\]](#page-71-4) [\[SWS\\_StbM\\_00531\]](#page-81-1) [\[SWS\\_StbM\\_00532\]](#page-82-0) [\[SWS\\_StbM\\_00535\]](#page-84-0) [\[SWS\\_StbM\\_00537\]](#page-142-2) [\[SWS\\_StbM\\_00576\]](#page-66-2) [\[SWS\\_StbM\\_00577\]](#page-66-3) [\[SWS\\_StbM\\_00580\]](#page-79-0) [\[SWS\\_StbM\\_00583\]](#page-78-4) [\[SWS\\_StbM\\_00588\]](#page-73-2) [\[SWS\\_StbM\\_00595\]](#page-38-1)

274 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-274-0"></span>**B.1.3 Deleted Specification Items in R24-11**

StbM\_00563] [SWS\_StbM\_00582] [SWS\_StbM\_91005]

<span id="page-274-1"></span>**B.1.4 Added Constraints in R24-11**

<span id="page-274-2"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-274-3"></span>**B.1.6 Deleted Constraints in R24-11**

**TOSAR Release R23-11**

<span id="page-274-5"></span>**B.2.1 Added Specification Items in R23-11**

[SWS\_StbM\_CONSTR\_00003]

none

none

[ECUC\_StbM\_00030] [ECUC\_StbM\_00032] [ECUC\_StbM\_00059] [ECUC\_StbM\_- 00061] [ECUC\_StbM\_00090] [SWS\_StbM\_00177] [SWS\_StbM\_00190] [SWS\_- StbM\_00191] [SWS\_StbM\_00192] [SWS\_StbM\_00200] [SWS\_StbM\_00223] [SWS\_- StbM\_00224] [SWS\_StbM\_00225] [SWS\_StbM\_00228] [SWS\_StbM\_00229] [SWS\_- StbM\_00230] [SWS\_StbM\_00242] [SWS\_StbM\_00261] [SWS\_StbM\_00304] [SWS\_- StbM\_00311] [SWS\_StbM\_00316] [SWS\_StbM\_00318] [SWS\_StbM\_00325] [SWS\_- StbM\_00326] [SWS\_StbM\_00327] [SWS\_StbM\_00328] [SWS\_StbM\_00329] [SWS\_- StbM\_00333] [SWS\_StbM\_00334] [SWS\_StbM\_00360] [SWS\_StbM\_00383] [SWS\_- StbM\_00388] [SWS\_StbM\_00393] [SWS\_StbM\_00404] [SWS\_StbM\_00411] [SWS\_- StbM\_00439] [SWS\_StbM\_00441] [SWS\_StbM\_00442] [SWS\_StbM\_00443] [SWS\_- StbM\_00453] [SWS\_StbM\_00454] [SWS\_StbM\_00528] [SWS\_StbM\_00561] [SWS\_-

<span id="page-274-4"></span>**B.2 Traceable item history of this document according to AU-**

[\[SWS\\_StbM\\_00556\]](#page-145-4) [\[SWS\\_StbM\\_00557\]](#page-102-1) [\[SWS\\_StbM\\_00558\]](#page-105-1) [\[SWS\\_StbM\\_00559\]](#page-105-2) [\[SWS\\_StbM\\_00560\]](#page-103-2) [SWS\_StbM\_00561] [\[SWS\\_StbM\\_00562\]](#page-96-3) [SWS\_StbM\_00563] [\[SWS\\_StbM\\_00564\]](#page-120-2) [\[SWS\\_StbM\\_00565\]](#page-121-1) [\[SWS\\_StbM\\_00566\]](#page-121-2) [\[SWS\\_StbM\\_00567\]](#page-121-3) [\[SWS\\_StbM\\_00568\]](#page-80-1) [\[SWS\\_StbM\\_00569\]](#page-71-0) [\[SWS\\_StbM\\_00570\]](#page-71-1) [\[SWS\\_StbM\\_00571\]](#page-55-2) [\[SWS\\_StbM\\_00572\]](#page-55-3) [\[SWS\\_StbM\\_00573\]](#page-52-2) [\[SWS\\_StbM\\_00574\]](#page-42-1) [\[SWS\\_StbM\\_00575\]](#page-43-0) [\[SWS\\_StbM\\_00576\]](#page-66-2) [\[SWS\\_StbM\\_00577\]](#page-66-3) [\[SWS\\_StbM\\_00578\]](#page-62-1) [\[SWS\\_StbM\\_00579\]](#page-49-2) [\[SWS\\_StbM\\_00580\]](#page-79-0) [\[SWS\\_StbM\\_00581\]](#page-78-3) [SWS\_StbM\_00582] [\[SWS\\_StbM\\_00583\]](#page-78-4) [\[SWS\\_StbM\\_00584\]](#page-84-2) [\[SWS\\_StbM\\_00585\]](#page-83-1) [\[SWS\\_StbM\\_00586\]](#page-76-0) [\[SWS\\_StbM\\_00587\]](#page-76-1) [\[SWS\\_StbM\\_00588\]](#page-73-2) [\[SWS\\_StbM\\_00589\]](#page-36-1) [\[SWS\\_StbM\\_00590\]](#page-37-0) [\[SWS\\_StbM\\_00591\]](#page-37-1)

275 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[\[SWS\\_StbM\\_00592\]](#page-37-2) [\[SWS\\_StbM\\_00593\]](#page-36-2) [\[SWS\\_StbM\\_00594\]](#page-37-3) [\[SWS\\_StbM\\_00595\]](#page-38-1) [\[SWS\\_StbM\\_00596\]](#page-112-0) [\[SWS\\_StbM\\_00597\]](#page-112-1) [\[SWS\\_StbM\\_00598\]](#page-129-2) [\[SWS\\_StbM\\_00599\]](#page-111-1) [\[SWS\\_StbM\\_00600\]](#page-41-1) [\[SWS\\_StbM\\_00601\]](#page-41-2) [\[SWS\\_StbM\\_00602\]](#page-41-3) [\[SWS\\_StbM\\_00603\]](#page-113-1) [\[SWS\\_StbM\\_00604\]](#page-113-2) [\[SWS\\_StbM\\_00605\]](#page-130-4) [\[SWS\\_StbM\\_00606\]](#page-45-0) [\[SWS\\_StbM\\_00607\]](#page-45-1) [\[SWS\\_StbM\\_00608\]](#page-48-2) [\[SWS\\_StbM\\_00609\]](#page-46-0) [\[SWS\\_StbM\\_00610\]](#page-47-3) [\[SWS\\_StbM\\_00611\]](#page-45-2) [\[SWS\\_StbM\\_00612\]](#page-114-1) [\[SWS\\_StbM\\_00613\]](#page-115-0) [\[SWS\\_StbM\\_00614\]](#page-115-1) [\[SWS\\_StbM\\_00615\]](#page-116-2) [\[SWS\\_StbM\\_00616\]](#page-116-1) [\[SWS\\_StbM\\_00617\]](#page-117-0) [\[SWS\\_StbM\\_00618\]](#page-117-1) [\[SWS\\_StbM\\_00619\]](#page-117-2) [\[SWS\\_StbM\\_00620\]](#page-118-1) [\[SWS\\_StbM\\_00621\]](#page-118-2) [\[SWS\\_StbM\\_00622\]](#page-118-0) [\[SWS\\_StbM\\_00623\]](#page-119-2) [\[SWS\\_StbM\\_00624\]](#page-106-2) [\[SWS\\_StbM\\_00625\]](#page-131-2) [\[SWS\\_StbM\\_00626\]](#page-131-3) [\[SWS\\_StbM\\_91027\]](#page-129-1)

[\[SWS\\_StbM\\_00051\]](#page-124-5) [\[SWS\\_StbM\\_00059\]](#page-165-1) [\[SWS\\_StbM\\_00171\]](#page-61-2) [\[SWS\\_StbM\\_00173\]](#page-47-2) [SWS\_StbM\_00177] [\[SWS\\_StbM\\_00178\]](#page-35-0) [\[SWS\\_StbM\\_00179\]](#page-53-2) [SWS\_StbM\_00191] [\[SWS\\_StbM\\_00239\]](#page-194-1) [\[SWS\\_StbM\\_00240\]](#page-178-2) [\[SWS\\_StbM\\_00246\]](#page-22-6) [\[SWS\\_StbM\\_00247\]](#page-181-1) [SWS\_StbM\_00261] [\[SWS\\_StbM\\_00284\]](#page-90-0) [SWS\_StbM\_00304] [\[SWS\\_StbM\\_00308\]](#page-96-1) [SWS\_StbM\_00311] [\[SWS\\_StbM\\_00332\]](#page-204-1) [\[SWS\\_StbM\\_00339\]](#page-185-1) [\[SWS\\_StbM\\_00342\]](#page-49-1) [\[SWS\\_StbM\\_00353\]](#page-75-0) [\[SWS\\_StbM\\_00355\]](#page-39-2) [\[SWS\\_StbM\\_00356\]](#page-74-1) [\[SWS\\_StbM\\_00359\]](#page-72-1) [\[SWS\\_StbM\\_00362\]](#page-70-1) [\[SWS\\_StbM\\_00373\]](#page-67-0) [\[SWS\\_StbM\\_00374\]](#page-67-1) [\[SWS\\_StbM\\_00377\]](#page-66-1) [\[SWS\\_StbM\\_00384\]](#page-125-2) [\[SWS\\_StbM\\_00387\]](#page-174-4) [SWS\_StbM\_00393] [\[SWS\\_StbM\\_00395\]](#page-78-0) [\[SWS\\_StbM\\_00396\]](#page-78-1) [\[SWS\\_StbM\\_00397\]](#page-71-2) [\[SWS\\_StbM\\_00399\]](#page-54-2) [\[SWS\\_StbM\\_00400\]](#page-73-1) [SWS\_StbM\_00411] [\[SWS\\_StbM\\_00422\]](#page-80-2) [\[SWS\\_StbM\\_00424\]](#page-77-1) [\[SWS\\_StbM\\_00426\]](#page-22-3) [\[SWS\\_StbM\\_00431\]](#page-78-2) [\[SWS\\_StbM\\_00433\]](#page-40-0) [\[SWS\\_StbM\\_00434\]](#page-48-0) [\[SWS\\_StbM\\_00436\]](#page-48-1) [\[SWS\\_StbM\\_00437\]](#page-35-1) [\[SWS\\_StbM\\_00438\]](#page-52-1) [SWS\_StbM\_00439] [\[SWS\\_StbM\\_00440\]](#page-74-2) [SWS\_StbM\_00441] [SWS\_StbM\_00442] [SWS\_StbM\_00443] [\[SWS\\_StbM\\_00458\]](#page-175-1) [\[SWS\\_StbM\\_00459\]](#page-176-2) [\[SWS\\_StbM\\_00460\]](#page-176-3) [\[SWS\\_StbM\\_00461\]](#page-186-1) [\[SWS\\_StbM\\_00462\]](#page-187-1) [\[SWS\\_StbM\\_00463\]](#page-188-1) [\[SWS\\_StbM\\_00466\]](#page-101-3) [\[SWS\\_StbM\\_00469\]](#page-103-1) [\[SWS\\_StbM\\_00470\]](#page-106-1) [\[SWS\\_StbM\\_00507\]](#page-209-1) [\[SWS\\_StbM\\_00508\]](#page-211-1) [\[SWS\\_StbM\\_00516\]](#page-50-2) [\[SWS\\_StbM\\_00517\]](#page-54-4) [SWS\_StbM\_00528] [\[SWS\\_StbM\\_00529\]](#page-53-3) [\[SWS\\_StbM\\_00531\]](#page-81-1) [\[SWS\\_StbM\\_00532\]](#page-82-0) [\[SWS\\_StbM\\_00534\]](#page-83-0) [\[SWS\\_StbM\\_00535\]](#page-84-0) [\[SWS\\_StbM\\_00538\]](#page-22-4) [\[SWS\\_StbM\\_00541\]](#page-119-1) [\[SWS\\_StbM\\_00542\]](#page-120-0) [\[SWS\\_StbM\\_00543\]](#page-120-1) [\[SWS\\_StbM\\_00544\]](#page-159-2) [\[SWS\\_StbM\\_00545\]](#page-159-3) [\[SWS\\_StbM\\_00546\]](#page-160-0) [\[SWS\\_StbM\\_00547\]](#page-160-1) [\[SWS\\_StbM\\_00548\]](#page-161-2) [\[SWS\\_StbM\\_00549\]](#page-162-2) [\[SWS\\_StbM\\_00550\]](#page-163-5) [\[SWS\\_StbM\\_91014\]](#page-159-1) [\[SWS\\_StbM\\_91016\]](#page-162-1) [\[SWS\\_StbM\\_91018\]](#page-158-1)

276 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[\[SWS\\_StbM\\_91028\]](#page-200-2) [\[SWS\\_StbM\\_91029\]](#page-131-1)

[\[SWS\\_StbM\\_91023\]](#page-169-2)

none

<span id="page-275-0"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-275-1"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-275-2"></span>**B.2.4 Added Constraints in R23-11**

[\[SWS\\_StbM\\_CONSTR\\_00005\]](#page-271-5)

<span id="page-276-0"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-276-1"></span>**B.2.6 Deleted Constraints in R23-11**

none

[SWS\_StbM\_CONSTR\_00003] [\[SWS\\_StbM\\_CONSTR\\_00004\]](#page-271-2)

277 of 277 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager