• Support for a Disciplined HW Clock

• Time Validation enhanced: Fallback Virtual Local Time, rate validation and time progression monitoring added

• Validation findings for "Secured Time Synchronization" incorporated

• Type of Time Base no longer depends on the ID but on the newly introduced

• API StbM\_GetCurrentTime modified to

**Document Title** Specification of Synchronized

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 421

Time-Base Manager

added

Type parameter

• Support for "Secured Time Synchronization" added

query the Time Tuple

added

delay added

corrections

5

1 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• Restorage of Global Time from persistent memory enhanced

• Support for CAN HW timestamping

• API for cloning of timebases added

• Rate correction of the sync reception

• Several minor clarifications and

• Update for Time Validation feature support for time gateways - ring buffer

• Attribute "Variation" of the R-Port

• Timesync definitions moved to

• Multicore Distribution support (draft)

• Clarification regarding behavior when Time Stamp or User Data is invalid

• Changed Document Status from Final to

• Modifications to enhance the precision of Global Time Synchronization

clarifications / editorial changes; For

• Corrections and clarification on how to

• Clarifications on Time Base Status and

clarifications / editorial changes; For

• New interface Set/GetBusProtocolParam added to access bus specific protocol

MeasurementNotification and DET Error from StbM\_BusGetCurrentTime and StbM\_BusSetGlobalTime APIs corrected

added to pDelay data

parameters

RS\_TimeSync

published

• Time Validation (draft)

• Clarification on StbM "Time Notifications" Feature

• Additional minor corrections /

details please refer to the ChangeDocumentation

apply rate correction

Time Leap behavior

• Additional minor corrections /

details please refer to the ChangeDocumentation

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

2 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

• Time precision measurement support

• Time/status notification mechanism

• Various enhancements and corrections

• StbM\_TimeStampRawType changed to

• StbM\_BusSetGlobalTime allow NULL as

• Debugging support marked as obsolete

• Concept "Global Time Synchronization" incorporated to replace (and by that improve) original functionality and to support new functionality, e.g. support of

• Support for gateways to enable time domains spanning several busses

• Due to deficiencies R4.0/1 content has been removed (e.g. customer API + polling of time-base providers). Exception: API to synchronize OS

• Clarification on Autonomous Time

• "const" added to input arguments

• Config parameter argument added to

• Rate Correction added

added

added

StbM\_Init

userDataPtr

passed by pointer

CAN and Ethernet

schedule tables

Maintenance

5

3 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

uint32

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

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

4

added

removed

• Editorial changes

documentation

General Rollout

provision

Administration • Initial Release

4 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

SWS\_BSWGeneral

SWS Documents.

AUTOSAR Release Management

Administration

Administration

Administration

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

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

[7.1 Overview](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.1.1 Types of Time Bases](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . 31 [7.1.1.1 Synchronized and Offset Time Bases](#page-31-0) . . . . . . . . 32 [7.1.1.2 Pure Local Time Bases](#page-31-1) . . . . . . . . . . . . . . . . 32 [7.1.2 Roles of the StbM](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.1.2.1 Global Time Master](#page-33-0) . . . . . . . . . . . . . . . . . . 34 [7.1.2.2 Time Slave](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . 34 [7.1.2.3 Time Gateway](#page-33-2) . . . . . . . . . . . . . . . . . . . . . 34

[7.2 Virtual Local Time](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.2.1 Primary Virtual Local Time](#page-34-1) . . . . . . . . . . . . . . . . . . . 35 [7.2.2 Fallback Virtual Local Time](#page-36-0) . . . . . . . . . . . . . . . . . . . 37 [7.3 Local Instance of the Global Time](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38 [7.3.1 Progressing the Local Instance of the Global Time by a free-](#page-38-0)

6 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[running HW clock](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39

[7.3.1.1 Main Time Tuple](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40

[5.1 Code file structure](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.2 Header file structure](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[1.1 Use Cases](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.2 Functional Overview](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Acronyms and Abbreviation](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2 Definitions](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-19-1) . . . . . . . . . . . . 20 [3.2 Related specification](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[4.1 Limitations](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.1 OS ScheduleTable](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.2 Synchronized Time Base Identifier](#page-20-3) . . . . . . . . . . . . . . . 21 [4.1.3 Mode switches](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.4 Configuration](#page-20-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.5 Fallback Virtual Local Time](#page-20-6) . . . . . . . . . . . . . . . . . . . 21 [4.1.6 Out of scope](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.2 Applicability to car domains](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.3 Conflicts](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

**Contents**

[7.3.1.2 Main Time Triple](#page-40-0) . . . . . . . . . . . . . . . . . . . . 41

[ciplined HW clock](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42

[Primary Virtual Local Time](#page-42-0) . . . . . . . . . . . . . . . . . . . 43

[7.3.2 Progressing the Local Instance of the Global Time by a dis-](#page-41-0)

[7.3.3 Handling the Local Instance of the Global Time in absence of](#page-42-0)

[7.4 Synchronized Time Bases](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.4.1 Global Time Master](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . 48 [7.4.2 Time Slave](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.4.2.1 Calculation of the SyncLocal Time Tuple](#page-49-0) . . . . . . . 50 [7.4.2.2 Calculation of the Updated Rx Time Tuple](#page-50-0) . . . . . . 51 [7.4.2.3 General](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . 51

[7.5 Offset Time Bases](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.5.1 Global Time Master](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . 52 [7.5.2 Time Slave](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.6 Pure Local Time Bases](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.7 Synchronization State](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.7.1 Global Time Master](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . 56 [7.7.2 Time Slaves](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.8 User Data](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.9 Startup behavior](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.9.1 Preconditions](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.9.2 Initialization](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.10 Shutdown behavior](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.11 Immediate Time Synchronization](#page-61-1) . . . . . . . . . . . . . . . . . . . . . 62 [7.12 Time Correction](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.12.1 Rate Correction Measurement \(for Time Slaves\)](#page-63-0) . . . . . . . 64 [7.12.1.1 Rate Measurement by Timesync Module](#page-64-0) . . . . . . . 65 [7.12.1.2 Rate Measurement by StbM](#page-65-0) . . . . . . . . . . . . . . 66 [7.12.2 Rate and Offset Correction \(for Time Slaves\)](#page-69-0) . . . . . . . . . 70 [7.12.2.1 Offset Correction by Jump](#page-70-0) . . . . . . . . . . . . . . . 71 [7.12.2.2 Offset Correction by Rate Adaption](#page-72-0) . . . . . . . . . . 73

[7.12.3 Time Extrapolation and Rate Correction for Global Time Mas-](#page-75-0)

[7.13 Time Base Cloning](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.14 Notification of Customers](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . 82 [7.14.1 Time Notifications](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . 82 [7.14.2 Status Notifications](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . 85 [7.15 Triggering Customers](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [7.16 Time Recording](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [7.16.1 General](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [7.16.2 Global Time Precision Measurement Support](#page-90-0) . . . . . . . . . 91 [7.16.2.1 Synchronized Time Base Record Table](#page-90-1) . . . . . . . . 91 [7.16.2.2 Offset Time Base Record Table](#page-92-0) . . . . . . . . . . . . 93 [7.16.2.3 Snapshot Conditions](#page-92-1) . . . . . . . . . . . . . . . . . . 93

[7.17 Time Validation](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [7.17.1 Record Tables](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 97

7 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[ters](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76

[7.17.1.1 Time Slave/Master](#page-96-1) . . . . . . . . . . . . . . . . . . . 97 [7.17.1.2 Pdelay Initiator/Responder](#page-99-0) . . . . . . . . . . . . . . . 100 [7.17.1.3 Common](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . 101 [7.17.2 Time Validation Snapshot Conditions](#page-101-0) . . . . . . . . . . . . . 102 [7.17.2.1 Time Slave/Master](#page-101-1) . . . . . . . . . . . . . . . . . . . 102 [7.17.2.2 Pdelay Initiator/Responder](#page-102-0) . . . . . . . . . . . . . . . 103 [7.17.2.3 Common](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . 105 [7.17.3 Monitoring the progression of the Local Instance of Global Time1](#page-104-1)05 [7.17.4 Rate validation](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [7.17.4.1 Calculation of Rate Jitter](#page-107-0) . . . . . . . . . . . . . . . . 108 [7.17.4.2 Calculation of Rate Wander](#page-109-0) . . . . . . . . . . . . . . 110

[7.18 Freshness Value](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [7.19 Interaction with User Defined Timesync Module \(CDD\)](#page-113-0) . . . . . . . . . 114 [7.20 Multicore Distribution](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [7.21 Error Handling](#page-113-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [7.22 Error Classification](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [7.22.1 Development Errors](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . 115 [7.22.2 Runtime Errors](#page-114-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [7.22.3 Transient Faults](#page-114-3) . . . . . . . . . . . . . . . . . . . . . . . . . 115 [7.22.4 Production Errors](#page-114-4) . . . . . . . . . . . . . . . . . . . . . . . . 115 [7.22.5 Extended Production Errors](#page-114-5) . . . . . . . . . . . . . . . . . . . 115 [7.23 Version Check](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116

[8 API specification](#page-116-0) 117

8 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[8.1 Imported types](#page-116-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [8.2 Type definitions](#page-116-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [8.2.1 Extension to Std\\_ReturnType](#page-116-3) . . . . . . . . . . . . . . . . . . 117 [8.2.2 StbM\\_ConfigType](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . 118 [8.2.3 StbM\\_MeasurementType](#page-117-1) . . . . . . . . . . . . . . . . . . . . 118 [8.3 Function definitions](#page-117-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [8.3.1 StbM\\_GetVersionInfo](#page-117-3) . . . . . . . . . . . . . . . . . . . . . . 118 [8.3.2 StbM\\_Init](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [8.3.3 StbM\\_GetCurrentTime](#page-119-0) . . . . . . . . . . . . . . . . . . . . . 120 [8.3.4 StbM\\_GetCurrentSafeTime](#page-120-0) . . . . . . . . . . . . . . . . . . . 121 [8.3.5 StbM\\_GetCurrentTimeExtended](#page-121-0) . . . . . . . . . . . . . . . . 122 [8.3.6 StbM\\_GetCurrentVirtualLocalTime](#page-121-1) . . . . . . . . . . . . . . . 122 [8.3.7 StbM\\_GetFallbackVirtualLocalTime](#page-122-0) . . . . . . . . . . . . . . 123 [8.3.8 StbM\\_SetGlobalTime](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . 124 [8.3.9 StbM\\_UpdateGlobalTime](#page-124-0) . . . . . . . . . . . . . . . . . . . . 125 [8.3.10 StbM\\_SetUserData](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . 126 [8.3.11 StbM\\_SetOffset](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . 127 [8.3.12 StbM\\_GetOffset](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . 128 [8.3.13 StbM\\_BusGetCurrentTime](#page-128-0) . . . . . . . . . . . . . . . . . . . 129 [8.3.14 StbM\\_BusSetGlobalTime](#page-128-1) . . . . . . . . . . . . . . . . . . . . 129 [8.3.15 StbM\\_GetRateDeviation](#page-130-0) . . . . . . . . . . . . . . . . . . . . 131 [8.3.16 StbM\\_SetRateCorrection](#page-130-1) . . . . . . . . . . . . . . . . . . . . 131

[8.3.17 StbM\\_GetTimeLeap](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . 132 [8.3.18 StbM\\_GetTimeBaseStatus](#page-132-0) . . . . . . . . . . . . . . . . . . . 133 [8.3.19 StbM\\_CloneTimeBase](#page-133-0) . . . . . . . . . . . . . . . . . . . . . 134 [8.3.20 StbM\\_StartTimer](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . 135 [8.3.21 StbM\\_GetSyncTimeRecordHead](#page-135-0) . . . . . . . . . . . . . . . . 136 [8.3.22 StbM\\_GetOffsetTimeRecordHead](#page-136-0) . . . . . . . . . . . . . . . 137 [8.3.23 StbM\\_TriggerTimeTransmission](#page-137-0) . . . . . . . . . . . . . . . . 138 [8.3.24 StbM\\_GetTimeBaseUpdateCounter](#page-137-1) . . . . . . . . . . . . . . 138 [8.3.25 StbM\\_GetMasterConfig](#page-138-0) . . . . . . . . . . . . . . . . . . . . . 139 [8.3.26 StbM\\_CanSetSlaveTimingData](#page-139-0) . . . . . . . . . . . . . . . . . 140 [8.3.27 StbM\\_ FrSetSlaveTimingData](#page-139-1) . . . . . . . . . . . . . . . . . 140 [8.3.28 StbM\\_EthSetSlaveTimingData](#page-140-0) . . . . . . . . . . . . . . . . . 141 [8.3.29 StbM\\_CanSetMasterTimingData](#page-141-0) . . . . . . . . . . . . . . . . 142 [8.3.30 StbM\\_FrSetMasterTimingData](#page-141-1) . . . . . . . . . . . . . . . . . 142 [8.3.31 StbM\\_EthSetMasterTimingData](#page-142-0) . . . . . . . . . . . . . . . . 143 [8.3.32 StbM\\_EthSetPdelayInitiatorData](#page-143-0) . . . . . . . . . . . . . . . . 144 [8.3.33 StbM\\_EthSetPdelayResponderData](#page-144-0) . . . . . . . . . . . . . . 145 [8.3.34 StbM\\_GetBusProtocolParam](#page-145-0) . . . . . . . . . . . . . . . . . . 146 [8.3.35 StbM\\_SetBusProtocolParam](#page-145-1) . . . . . . . . . . . . . . . . . . 146 [8.3.36 StbM\\_GetTxFreshness](#page-146-0) . . . . . . . . . . . . . . . . . . . . . 147 [8.3.37 StbM\\_GetTxFreshnessTruncData](#page-147-0) . . . . . . . . . . . . . . . 148 [8.3.38 StbM\\_SPduTxConfirmation](#page-148-0) . . . . . . . . . . . . . . . . . . . 149 [8.3.39 StbM\\_GetRxFreshness](#page-149-0) . . . . . . . . . . . . . . . . . . . . . 150 [8.4 Callback notifications](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [8.5 Scheduled functions](#page-150-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [8.5.1 StbM\\_MainFunction](#page-150-2) . . . . . . . . . . . . . . . . . . . . . . . 151 [8.6 Expected interfaces](#page-150-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [8.6.1 Mandatory interfaces](#page-150-4) . . . . . . . . . . . . . . . . . . . . . . 151 [8.6.2 Optional interfaces](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . 152 [8.6.3 Configurable interfaces](#page-152-0) . . . . . . . . . . . . . . . . . . . . . 153 [8.6.3.1 SyncTimeRecordBlockCallback](#page-152-1) . . . . . . . . . . . . 153 [8.6.3.2 OffsetTimeRecordBlockCallback](#page-152-2) . . . . . . . . . . . 153 [8.6.3.3 StatusNotificationCallback](#page-153-0) . . . . . . . . . . . . . . . 154 [8.6.3.4 <Customer>\\_TimeNotificationCallback](#page-154-0) . . . . . . . . 155 [8.6.3.5 SPduTxConfirmationFct](#page-154-1) . . . . . . . . . . . . . . . . 155 [8.6.3.6 GetTxFreshnessTruncDataFct](#page-155-0) . . . . . . . . . . . . . 156 [8.6.3.7 GetTxFreshnessFct](#page-156-0) . . . . . . . . . . . . . . . . . . 157 [8.6.3.8 GetRxFreshnessFct](#page-156-1) . . . . . . . . . . . . . . . . . . 157

[8.7 Service Interfaces](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [8.7.1 Provided Ports](#page-157-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [8.7.1.1 GlobalTime\\_Master](#page-157-2) . . . . . . . . . . . . . . . . . . 158 [8.7.1.2 GlobalTime\\_Slave](#page-158-0) . . . . . . . . . . . . . . . . . . . 159 [8.7.1.3 GlobalTime\\_StatusEvent](#page-158-1) . . . . . . . . . . . . . . . . 159 [8.7.1.4 StartTimer](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . . 160 [8.7.2 Required Ports](#page-159-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 160 [8.7.2.1 GlobalTime\\_TimeEvent](#page-159-2) . . . . . . . . . . . . . . . . 160

9 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[8.7.2.2 GlobalTime\\_Measurement](#page-159-3) . . . . . . . . . . . . . . . 160 [8.7.2.3 TimeBaseProviderNotification\\_Eth](#page-160-0) . . . . . . . . . . 161 [8.7.2.4 TimeBaseProviderNotification\\_Fr](#page-160-1) . . . . . . . . . . . 161 [8.7.2.5 TimeBaseProviderNotification\\_Can](#page-161-0) . . . . . . . . . . 162 [8.7.2.6 FreshnessManagement](#page-161-1) . . . . . . . . . . . . . . . . 162 [8.7.3 Sender-Receiver Interfaces](#page-161-2) . . . . . . . . . . . . . . . . . . . 162 [8.7.3.1 StatusNotification](#page-161-3) . . . . . . . . . . . . . . . . . . . . 162 [8.7.4 Client-Server-Interfaces](#page-162-0) . . . . . . . . . . . . . . . . . . . . . 163 [8.7.4.1 GlobalTime\\_Master](#page-162-1) . . . . . . . . . . . . . . . . . . 163 [8.7.4.2 GlobalTime\\_Slave](#page-165-0) . . . . . . . . . . . . . . . . . . . 166 [8.7.4.3 StartTimer](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . . . 169 [8.7.4.4 TimeNotification](#page-169-0) . . . . . . . . . . . . . . . . . . . . 170 [8.7.4.5 MeasurementNotification](#page-170-0) . . . . . . . . . . . . . . . 171 [8.7.4.6 TimeBaseProviderNotification\\_Eth](#page-170-1) . . . . . . . . . . 171 [8.7.4.7 TimeBaseProviderNotification\\_Fr](#page-172-0) . . . . . . . . . . . 173 [8.7.4.8 TimeBaseProviderNotification\\_Can](#page-173-0) . . . . . . . . . . 174 [8.7.4.9 FreshnessManagement](#page-174-0) . . . . . . . . . . . . . . . . 175 [8.7.5 Implementation Data Types](#page-177-0) . . . . . . . . . . . . . . . . . . . 178 [8.7.5.1 StbM\\_PortIdType](#page-177-1) . . . . . . . . . . . . . . . . . . . . 178 [8.7.5.2 StbM\\_SynchronizedTimeBaseType](#page-177-2) . . . . . . . . . . 178 [8.7.5.3 StbM\\_TimeBaseStatusType](#page-178-0) . . . . . . . . . . . . . . 179 [8.7.5.4 StbM\\_TimeBaseNotificationType](#page-179-0) . . . . . . . . . . . 180 [8.7.5.5 StbM\\_VirtualLocalTimeType](#page-181-0) . . . . . . . . . . . . . . 182 [8.7.5.6 StbM\\_TimeStampShortType](#page-181-1) . . . . . . . . . . . . . . 182 [8.7.5.7 StbM\\_TimeStampType](#page-182-0) . . . . . . . . . . . . . . . . . 183 [8.7.5.8 StbM\\_TimeStampExtendedType](#page-182-1) . . . . . . . . . . . 183 [8.7.5.9 StbM\\_TimeTupleType](#page-183-0) . . . . . . . . . . . . . . . . . 184 [8.7.5.10 StbM\\_TimeTripleType](#page-183-1) . . . . . . . . . . . . . . . . . 184 [8.7.5.11 StbM\\_TimeDiffType](#page-184-0) . . . . . . . . . . . . . . . . . . 185 [8.7.5.12 StbM\\_RateDeviationType](#page-184-1) . . . . . . . . . . . . . . . 185 [8.7.5.13 StbM\\_CloneConfigType](#page-185-0) . . . . . . . . . . . . . . . . 186 [8.7.5.14 StbM\\_UserDataType](#page-185-1) . . . . . . . . . . . . . . . . . . 186 [8.7.5.15 StbM\\_CustomerIdType](#page-186-0) . . . . . . . . . . . . . . . . . 187 [8.7.5.16 StbM\\_SyncRecordTableHeadType](#page-186-1) . . . . . . . . . . 187 [8.7.5.17 StbM\\_SyncRecordTableBlockType](#page-187-0) . . . . . . . . . . 188 [8.7.5.18 StbM\\_OffsetRecordTableHeadType](#page-188-0) . . . . . . . . . . 189 [8.7.5.19 StbM\\_OffsetRecordTableBlockType](#page-188-1) . . . . . . . . . . 189 [8.7.5.20 StbM\\_MasterConfigType](#page-189-0) . . . . . . . . . . . . . . . . 190 [8.7.5.21 StbM\\_EthTimeMasterMeasurementType](#page-189-1) . . . . . . . 190 [8.7.5.22 StbM\\_FrTimeMasterMeasurementType](#page-190-0) . . . . . . . 191 [8.7.5.23 StbM\\_CanTimeMasterMeasurementType](#page-191-0) . . . . . . 192 [8.7.5.24 StbM\\_EthTimeSlaveMeasurementType](#page-191-1) . . . . . . . 192 [8.7.5.25 StbM\\_FrTimeSlaveMeasurementType](#page-192-0) . . . . . . . . 193 [8.7.5.26 StbM\\_CanTimeSlaveMeasurementType](#page-193-0) . . . . . . . 194 [8.7.5.27 StbM\\_PdelayInitiatorMeasurementType](#page-194-0) . . . . . . . 195 [8.7.5.28 StbM\\_PdelayResponderMeasurementType](#page-195-0) . . . . . 196

10 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[8.7.5.29 StbM\\_TimeSyncType](#page-196-0) . . . . . . . . . . . . . . . . . . 197 [8.7.5.30 StbM\\_ProtocolParamType](#page-196-1) . . . . . . . . . . . . . . . 197 [8.7.5.31 StbM\\_FreshnessArrayType](#page-197-0) . . . . . . . . . . . . . . 198

[9 Sequence diagrams](#page-198-0) 199

[10 Configuration specification](#page-206-0) 207

[A Not applicable requirements](#page-247-0) 248

[B Change history of AUTOSAR traceable itemss](#page-248-0) 249

11 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[lease R23-11](#page-248-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 249 [B.1.1 Added Specification Items in R23-11](#page-248-2) . . . . . . . . . . . . . . 249 [B.1.2 Changed Specification Items in R23-11](#page-248-3) . . . . . . . . . . . . 249 [B.1.3 Deleted Specification Items in R23-11](#page-249-0) . . . . . . . . . . . . . 250 [B.1.4 Added Constraints in R23-11](#page-249-1) . . . . . . . . . . . . . . . . . . 250 [B.1.5 Changed Constraints in R23-11](#page-249-2) . . . . . . . . . . . . . . . . 250 [B.1.6 Deleted Constraints in R23-11](#page-249-3) . . . . . . . . . . . . . . . . . 250

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-248-1)

[10.1 How to read this chapter](#page-206-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 207 [10.2 Containers and configuration parameters](#page-206-2) . . . . . . . . . . . . . . . . . 207 [10.2.1 StbM](#page-206-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 207 [10.2.2 StbMGeneral](#page-208-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 209 [10.2.3 StbMSynchronizedTimeBase](#page-211-0) . . . . . . . . . . . . . . . . . . 212 [10.2.4 StbMTimeCorrection](#page-219-0) . . . . . . . . . . . . . . . . . . . . . . . 220 [10.2.5 StbMLocalTimeClock](#page-224-0) . . . . . . . . . . . . . . . . . . . . . . 225 [10.2.6 StbMDisciplinedClock](#page-227-0) . . . . . . . . . . . . . . . . . . . . . . 228 [10.2.7 StbMFallbackTimeClock](#page-228-0) . . . . . . . . . . . . . . . . . . . . . 229 [10.2.8 StbMTimeRecording](#page-230-0) . . . . . . . . . . . . . . . . . . . . . . . 231 [10.2.9 StbMTimeValidation](#page-233-0) . . . . . . . . . . . . . . . . . . . . . . . 234 [10.2.10 StbMTimeValidationThresholds](#page-234-0) . . . . . . . . . . . . . . . . . 235 [10.2.11 StbMNotificationCustomer](#page-237-0) . . . . . . . . . . . . . . . . . . . 238 [10.2.12 StbMTriggeredCustomer](#page-238-0) . . . . . . . . . . . . . . . . . . . . 239 [10.2.13 StbMFreshnessValueInformation](#page-240-0) . . . . . . . . . . . . . . . . 241 [10.2.14 StbMFreshnessValue](#page-244-0) . . . . . . . . . . . . . . . . . . . . . . 245 [10.3 Constraints](#page-245-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 246 [10.4 Published Information](#page-246-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 247

[9.1 StbM Initialization](#page-198-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 199 [9.2 Immediate Time Synchronisation](#page-199-0) . . . . . . . . . . . . . . . . . . . . . 200 [9.3 Explicit synchronization of OS ScheduleTable](#page-201-0) . . . . . . . . . . . . . . 202 [9.4 Rx Time Tuple Processing Sequence](#page-202-0) . . . . . . . . . . . . . . . . . . . 203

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

Figure 1 illustrates how the Synchronized Time-Base Manager interacts with other

12 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Figure 1.1: Synchronized Time-Base Manager as broker**

The Synchronized Time-Base Manager itself does not provide means like network time protocols or time agreement protocols to synchronize its (local) Time Bases to Time Bases on other nodes. It interacts with the <Bus>TSyn modules of the BSW to achieve such synchronization. Those modules take as shown in Figure 1 the role of a Time

With the information retrieved from the provider modules, the Synchronized Time-Base

BSW modules and SW-C, which take the role of a customer, consume the time information provided and managed by the Synchronized Time-Base Manager. Three types

Thus, the Synchronized Time-Base Manager acts as Time Base broker by offering the customers access to Synchronized Time Bases. Doing so, the Synchronized Time-

Providing access to any Synchronized Time Base between the updates by the Time Base Providers is usually realized by using a Hardware Reference Clock; often in combination with a Software Counter which keeps track of the Hardware Reference Clock's overflows. Together Software Counter and Hardware Reference clock form the [Vir](#page-18-1)[tual Local Time](#page-18-1) (despite the name the [Virtual Local Time](#page-18-1) is an actually re-

13 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Manager is able to synchronize its Time Bases to Time Bases on other nodes.

Base Provider and support above mentioned time protocols.

Base Manager abstracts from the "real" Time Base provider.

of customers may be distingushed:

3. [Notification Customer](#page-16-0)

1. [Triggered Customer](#page-18-0)

2. [Active Customer](#page-15-3)

alized implementation).

This time is subsequently used to drive the time of the Time Bases, denoted as the [Local Instance of the Global Time](#page-16-1), taking account their Rate Deviations and

**Figure 1.2: Abstract Working Principle of the Synchronized Time-Base Manager**

The Synchronized Time-Base Manager will be the interface between the Freshness Value Manager (FVM) and the <Bus>TSyn modules. Once requested, the Freshness Value is provided to the <Bus>TSyn modules, and then used to secure the Time Syn-

14 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

chronization Messages. The FVM can either be a SW-C or a CDD.

Offsets to the underlying Virtual Local Time.

**Figure 1.3: StbM as interface for the Freshness Value**

The API for accessing the Synchronized Time Bases is provided to application software

TOSAR interfaces are specified in chapter [8](#page-116-0) ["API specification"](#page-116-0).

• For the interaction with application software components, standardized AU-

• For the interaction with other BSW modules, respective interfaces are specified

15 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

components as well as to other BSW modules:

in chapter [8.7](#page-157-0) ["Service Interfaces"](#page-157-0).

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

**Term Definition**

<span id="page-15-2"></span>**2.2 Definitions**

<span id="page-15-3"></span>Active Time Base Customer

FVM Freshness Value Manager GTM Global Time Master NvM Non-volatile Memory

PTP Precision Time Protocol

StbM Synchronized Time-Base Manager

TSP Time Synchronization Provider TV [Virtual Local Time](#page-18-1)

TL [Local Instance of the Global Time](#page-16-1)

The glossary below includes acronyms and abbreviations relevant to the StbM module

<Bus>TSyn A bus specific Time Synchronization Provider module

CanTSyn Time Synchronization Provider module for CAN

EthTSyn Time Synchronization Provider module for Ethernet

FrTSyn Time Synchronization Provider module for FlexRay FUP message Follow-Up message for a Synchronized Time Base

<span id="page-15-4"></span>OFS message Time Synchronization message for an Offset Time Base

SYNC message Time Synchronization message for a Synchronized Time Base

nized Time-Base Manager either

16 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

chronized Time-Base Manager or

A [Time Base Customer](#page-17-0) that autonomously calls the Synchro-

• to read time information for a Time Base from the Syn-

• to update the Time Base maintained by the Synchronized Time-Base Manager according to application information

Rate that is applied for setting/calculating the [Local Instance](#page-16-1)

**–** rrc and roc for Synchronized Time Bases **–** or (rorc - 1) and roc for Offset Time Bases,

[Time Tuple](#page-18-2) which holds the current [Local Instance of](#page-16-1) [the Global Time](#page-16-1) and the corresponding current [Virtual](#page-18-1)

Secondary Virtual Local Time derived from a HW clock different than that one used for deriving the primary Virtual Local Time. The Fallback Virtual Local Time can be used to monitor the primary Virtual Local Time and as local replacement of the primary

reference time for the time synchronization across the network.

A scenario, where the main time source is (typically) temporarily not available and a another time source provides a (possibly

Local extrapolation of the current value of the time between two time value samples received from the Global Time Master by means of the [Virtual Local Time](#page-18-1) or a [Disciplined HW](#page-16-3)

Reference Time Triple [TLMain, TVMain, TVFallback] which extends the [Main Time Tuple](#page-16-4) [TLMain, TVMain] by a third member TVFallback, i.e., the Fallback [Virtual Local Time](#page-18-1) sampled at the point in time when the [Main Time Tuple](#page-16-4) is updated. The Main Time Triple allows to calculate, [Local Instance of](#page-16-1) [the Global Time](#page-16-1), if no Primary [Virtual Local Time](#page-18-1) is

Reference Time Tuple [TLMain, TVMain] to calculate the [Local](#page-16-1) [Instance of the Global Time](#page-16-1) based on the Primary [Vir](#page-18-1)[tual Local Time](#page-18-1), if no [Disciplined HW Clock](#page-16-3) is sup-

A [Time Base Customer](#page-17-0) that is notified by the Synchronized Time-Base Manager, if the following Time Base related events

• Time Base status has changed (e.g. a timeout has oc-

• Time Base value has reached a given value, which has

Time interval [StbMOffsetCorrectionAdaptionInterval](#page-220-0) during which an additional rate adaption roc is applied, if Offset

available (but the Fallback [Virtual Local Time](#page-18-1) is).

curred for a Time Base)

been previously set by the customer.

Correction by Rate Adaption is configured.

17 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• For a Time Slave by adding it is calculated

• For a Time Master it is the same as the [Rate Correc-](#page-17-1)

[of the Global Time](#page-16-1).

respectively

<span id="page-16-3"></span>Disciplined HW Clock A HW clock, that can be adjusted in rate and offset to follow a

<span id="page-16-2"></span>Global Time Time value that is provided by the Global Time Master, i.e., the

degraded) time information

Virtual Local Time, if that one is not available.

[Local Time](#page-18-1)

[Clock](#page-16-3)

ported

occur:

<span id="page-16-10"></span>Offset Correction Offset value needed to compensate a [Time Offset](#page-17-2)

reference clock.

[tion](#page-17-1) rrc

**Term Definition**

<span id="page-16-8"></span>Applied Rate

<span id="page-16-5"></span>Current Time Tuple

<span id="page-16-7"></span>hold-over

Time

<span id="page-16-9"></span>Main Time Triple

<span id="page-16-4"></span>Main Time Tuple

tomer

val

<span id="page-16-6"></span>Fallback Virtual Local Time

<span id="page-16-1"></span>Local Instance of the Global

<span id="page-16-0"></span>Notification Time Base Cus-

<span id="page-16-11"></span>Offset Correction Adaption Inter-

• or the [Rate Correction of the Offset Time](#page-17-3)

respectively. This is to smoothly reduce a [Time Offset](#page-17-2) between StbM predicted time TLSync and the time value TGURx

Time Tuple [TGRx, TVRx] derived upon ingress of a Follow-up message and handed over by the <Bus>TSyn modules to the

Time interval on Timesync Module side between ingress of SYNC message and the forwarding of the [Rx Time Tuple](#page-17-5) to

• or derived from the [Disciplined HW Clock](#page-16-3), if sup-

The Synchronized Time-Base Manager supports 3 types of Time

A rate offset is applied additionally to • the [Rate Correction](#page-17-1)

[Base](#page-17-3),

<span id="page-17-1"></span>Rate Correction Factor needed to compensate a [Rate Deviation](#page-17-4)

ported.

Base Customers:

• [Active Customer](#page-15-3)

<span id="page-17-2"></span>Time Offset Time offset that remains after applying a [Rate Correction](#page-17-1)

18 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• [Triggered Customer](#page-18-0)

• [Notification Customer](#page-16-0)

<span id="page-17-4"></span>Rate Deviation A rate deviation value tells how much the frequence of a clock

deviates from the rate of a reference clock

StbM by [StbM\\_BusSetGlobalTime](#page-128-2)

the StbM by [StbM\\_BusSetGlobalTime](#page-128-2)

Time Tuple [TLSync, TVSync] which is derived at TVSync

• either based on [\[SWS\\_StbM\\_00355\]](#page-38-1)

Time Base [Rate Correction](#page-17-1) of an Offset Time Base

**Term Definition**

<span id="page-17-8"></span>Offset Correction by Rate Adap-

<span id="page-17-3"></span>Rate Correction of the Offset

<span id="page-17-7"></span>SYNC Ingress Processing Delay

<span id="page-17-6"></span>SyncLocal Time Tuple

<span id="page-17-0"></span>Time Base Customer

tion

<span id="page-17-5"></span>Rx Time Tuple

The Timesync stack manages the time of a Time Base always via a Time Tuple structure, i.e., a Global Time sample and the corresponding sample of the Virtual Local Time, which are both sampled at the very same point in time. This is relevant for

1. Timesync Modules provide the received [Global Time](#page-16-2) in

2. Timesync Modules obtains the [Global Time](#page-16-2) to transmit

3. The application sets the [Global Time](#page-16-2), which is immediately extended by the StbM to a Time Tuple by adding the

4. The application reads the current time as a Time Tuple The StbM defines 5 special Time Tuples, which a sampled at

• [Updated Rx Time Tuple](#page-18-3) (relevant for use case 1) • [SyncLocal Time Tuple](#page-17-6) (relevant for use case 1)

It is essential to guarantee to the integrity of the Time Tuple.

A [Time Base Customer](#page-17-0) that is triggered by the Synchronized Time-Base Manager. Thus, the Synchronized Time-Base Manager itself is aware of the required functionality of the customer and uses the defined interface of the customer to access it. This functionality is currently limited to synchronization of OS Sched-

Time Tuple [TGURx, TVURx] derived from the [Rx Time Tuple](#page-17-5) by adding the rate corrected value of the [SYNC Ingress Pro](#page-17-7)[cessing Delay](#page-17-7) when [StbM\\_BusSetGlobalTime](#page-128-2) is called by

for progressing the [Local Instance of the Global Time](#page-16-1)

[back Virtual Local Time](#page-16-6) as a third member

• [Current Time Tuple](#page-16-5) (relevant for use case 2, 3 and 4)

current value of the [Virtual Local Time](#page-18-1)

• [Main Time Tuple](#page-16-4) (relevant for all use cases)

• [Rx Time Tuple](#page-17-5) (relevant for use case 1)

form of a Time Tuple to the StbM

the following use cases:

as a Time Tuple

well-defined points in time:

Time Triple Derived from a [Time Tuple](#page-18-2) by adding the corresponding [Fall-](#page-16-6)

<span id="page-18-1"></span>the <Bus>TSyn modules. Virtual Local Time Local time reference of the StbM derived from a HW clock used

19 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

uleTables.

**Term Definition**

<span id="page-18-2"></span>Time Tuple

<span id="page-18-0"></span>Triggered Time Base Customer

<span id="page-18-3"></span>Updated Rx Time Tuple

<span id="page-19-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-19-5"></span>[3] Requirements on Time Synchronization AUTOSAR\_FO\_RS\_TimeSync

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_TPS\_SystemTemplate

<span id="page-19-7"></span>[5] Specification of Operating System AUTOSAR\_CP\_SWS\_OS

<span id="page-19-6"></span>[4] General Specification of Basic Software Modules

<span id="page-19-8"></span>[6] General Requirements on Basic Software Modules

<span id="page-19-10"></span>[8] Specification of Secure Onboard Communication

<span id="page-19-11"></span>[9] Complex Driver design and integration guideline

AUTOSAR\_CP\_EXP\_BSWDistributionGuide

AUTOSAR\_CP\_SWS\_SecureOnboardCommunication

AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-19-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

20 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-19-4"></span>[2] Glossary

<span id="page-19-9"></span>[7] System Template

<span id="page-19-12"></span>[10] Guide to BSW Distribution

<span id="page-19-13"></span>[11] IEEE Standard 802.1AS-2011

<span id="page-19-2"></span>**3.2 Related specification**

quired specification for StbM.

General], which is also valid for StbM.

<span id="page-19-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-19-3"></span>[1] Specification of Timing Extensions for Classic Platform

AUTOSAR\_CP\_TPS\_TimingExtensions

<span id="page-20-0"></span>**4 Constraints and assumptions**

<span id="page-20-3"></span>**4.1.2 Synchronized Time Base Identifier**

Legacy applications will then no longer be supported.

Synchronized Time-Base Manager within an AUTOSAR system.

The current module proposal has a number of limitations for the application of the

The Synchronized Time-Base Manager shall perform the functionality of synchronizing OS ScheduleTables with a respective Synchronized Time Base. However, the Stb M considers only the case when the targeted OS ScheduleTable is explicitly synchronized. The implicit synchronization does not affect the StbM, because the synchronization mechanism bypasses the module (for more information about the difference between explicit and implicit synchronization, please refer to [\[5\]](#page-19-7). Thus, when talking in the following about synchronization of OS ScheduleTables, always the explicit one is

The [StbMSynchronizedTimeBaseIdentifier](#page-215-0) range (128 .. 65535) is currently reserved and might still be used by legacy applications (implementing Triggered Customers). The ID range will however be reassigned to new features in the next release.

The Synchronized Time-Base Manager does not deal with mode switches during run-

Postbuild configuration of the StbM is limited to enabling or disabling the functionality of a system wide Global Time Master for a Time Base (refer to [StbMIsSystemWide-](#page-212-0)

The Synchronized Time-Base Manager allows to configure a Fallback [Virtual Lo](#page-18-1)[cal Time](#page-18-1). If the Primary [Virtual Local Time](#page-18-1) fails, the Fallback [Virtual Lo-](#page-18-1)

21 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-20-1"></span>**4.1 Limitations**

<span id="page-20-2"></span>**4.1.1 OS ScheduleTable**

<span id="page-20-4"></span>**4.1.3 Mode switches**

<span id="page-20-5"></span>**4.1.4 Configuration**

[GlobalTimeMaster](#page-212-0) ).

<span id="page-20-6"></span>**4.1.5 Fallback Virtual Local Time**

meant.

time.

[cal Time](#page-18-1) provides only a [hold-over](#page-16-7) capability to the local application. That means, that time information derived from that Fallback [Virtual Local Time](#page-18-1) is not distributed on the network. In the next releases of the StbM the behavior of the Fallback

• Errors, which occurred during Global Time establishment and which are not caused by the module itself (e.g. loss of FlexRay global time is a FlexRay is-

Example: Calling the explicit OS ScheduleTable synchronization may cause an exception, because the delta between the submitted parameter counterValue and the OS internal counter is higher than the tolerance range of affected expiry points. Dealing with this exception is an OS issue, not an issue of the Synchronized Time-Base Man-

The concept is targeted at supporting time-critical and safety-related automotive applications such as airbag systems and braking systems. This doesn't mean that the concept has all that is required by such systems though, but crucial timing-related fea-

22 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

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

<span id="page-22-5"></span>**[SWS\_StbM\_00065]** dIf a triggered customer is configured (refer to [StbMTriggered-](#page-238-1)[Customer](#page-238-1)), StbM.c shall include Os.h to have access to the schedule table interface

<span id="page-22-6"></span>**[SWS\_StbM\_00246]** dIf time stamping via Ethernet shall be supported (refer to EthIfGlobalTimeSupport, which is referenced via [StbMLocalTimeHardware](#page-224-1) or [StbMFallbackTimeHardware](#page-229-0), if set to EthTSynGlobalTimeDomain), StbM.c shall include EthIf.h to have access to the interface of the EthIf module.c*[\(SRS\\_BSW\\_-](#page-28-0)*

<span id="page-22-4"></span>**[SWS\_StbM\_00538]**{DRAFT} dIf CAN hardware timestamping is supported (refer to configuration parameter CanIfGlobalTimeSupport in CanIf, which is referenced via [StbMLocalTimeHardware](#page-224-1) or [StbMFallbackTimeHardware](#page-229-0), if set to CanTSynGlobalTimeDomain), StbM.c shall include CanIf.h to have access to the

<span id="page-22-3"></span>**[SWS\_StbM\_00426]** dIf time stamping via GPT shall be supported (which is referenced via [StbMLocalTimeHardware](#page-224-1) or [StbMFallbackTimeHardware](#page-229-0), if set to GptChannelConfiguration), StbM.c shall include Gpt.h to have access to the in-

23 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

interface of the CanIf module.c*[\(SRS\\_BSW\\_00384,](#page-28-0) [RS\\_TS\\_20070\)](#page-27-0)*

terface of the GPT module.c*[\(RS\\_TS\\_00017,](#page-24-0) [RS\\_TS\\_00002\)](#page-23-1)*

<span id="page-22-1"></span>**5.1 Code file structure**

<span id="page-22-2"></span>**5.2 Header file structure**

of the OS.c*[\(SRS\\_BSW\\_00384\)](#page-28-0)*

eral].

*[00384\)](#page-28-0)*

[\[SWS\\_StbM\\_00178\]](#page-35-0) [\[SWS\\_StbM\\_00180\]](#page-45-1) [\[SWS\\_StbM\\_00342\]](#page-47-1) [\[SWS\\_StbM\\_00413\]](#page-53-1) [\[SWS\\_StbM\\_00426\]](#page-22-3) [\[SWS\\_StbM\\_00433\]](#page-39-1) [\[SWS\\_StbM\\_00512\]](#page-34-2) [\[SWS\\_StbM\\_00574\]](#page-41-1) [\[SWS\\_StbM\\_00575\]](#page-42-1) [\[SWS\\_StbM\\_00579\]](#page-47-2)

[\[SWS\\_StbM\\_00171\]](#page-60-0) [\[SWS\\_StbM\\_00578\]](#page-60-1)

[\[SWS\\_StbM\\_00142\]](#page-177-3) [\[SWS\\_StbM\\_00173\]](#page-46-0) [\[SWS\\_StbM\\_00195\]](#page-119-1) [\[SWS\\_StbM\\_00200\]](#page-121-2) [\[SWS\\_StbM\\_00240\]](#page-162-2) [\[SWS\\_StbM\\_00244\]](#page-157-3) [\[SWS\\_StbM\\_00247\]](#page-165-1) [\[SWS\\_StbM\\_00248\]](#page-158-2) [\[SWS\\_StbM\\_00261\]](#page-54-1) [\[SWS\\_StbM\\_00262\]](#page-55-1) [\[SWS\\_StbM\\_00263\]](#page-132-1) [\[SWS\\_StbM\\_00267\]](#page-131-1) [\[SWS\\_StbM\\_00434\]](#page-46-1) [\[SWS\\_StbM\\_00436\]](#page-46-2) [\[SWS\\_StbM\\_00561\]](#page-54-2) [\[SWS\\_StbM\\_91005\]](#page-128-3) [\[SWS\\_StbM\\_91013\]](#page-183-2) [\[SWS\\_StbM\\_91027\]](#page-120-1)

[\[SWS\\_StbM\\_00173\]](#page-46-0) [\[SWS\\_StbM\\_00195\]](#page-119-1) [\[SWS\\_StbM\\_00434\]](#page-46-1) [\[SWS\\_StbM\\_00436\]](#page-46-2) [\[SWS\\_StbM\\_00437\]](#page-35-1) [\[SWS\\_StbM\\_91005\]](#page-128-3) [\[SWS\\_StbM\\_91006\]](#page-121-3) [\[SWS\\_StbM\\_91027\]](#page-120-1)

[\[SWS\\_StbM\\_00179\]](#page-50-2) [\[SWS\\_StbM\\_00233\]](#page-128-4) [\[SWS\\_StbM\\_00393\]](#page-52-1) [\[SWS\\_StbM\\_00438\]](#page-49-1) [\[SWS\\_StbM\\_00439\]](#page-52-2) [\[SWS\\_StbM\\_00528\]](#page-52-3) [\[SWS\\_StbM\\_00529\]](#page-50-3) [\[SWS\\_StbM\\_00573\]](#page-49-2)

[\[SWS\\_StbM\\_00178\]](#page-35-0) [\[SWS\\_StbM\\_00180\]](#page-45-1) [\[SWS\\_StbM\\_00413\]](#page-53-1) [\[SWS\\_StbM\\_00433\]](#page-39-1) [\[SWS\\_StbM\\_00437\]](#page-35-1) [\[SWS\\_StbM\\_00512\]](#page-34-2) [\[SWS\\_StbM\\_00515\]](#page-34-3) [\[SWS\\_StbM\\_00539\]](#page-35-2) [\[SWS\\_StbM\\_00574\]](#page-41-1) [\[SWS\\_StbM\\_00575\]](#page-42-1) [\[SWS\\_StbM\\_91006\]](#page-121-3) [\[SWS\\_StbM\\_91029\]](#page-122-1)

[\[SWS\\_StbM\\_00179\]](#page-50-2) [\[SWS\\_StbM\\_00181\]](#page-55-2) [\[SWS\\_StbM\\_00182\]](#page-56-1) [\[SWS\\_StbM\\_00183\]](#page-58-1) [\[SWS\\_StbM\\_00184\]](#page-58-2) [\[SWS\\_StbM\\_00185\]](#page-58-3) [\[SWS\\_StbM\\_00187\]](#page-58-4) [\[SWS\\_StbM\\_00239\]](#page-178-1) [\[SWS\\_StbM\\_00305\]](#page-57-0) [\[SWS\\_StbM\\_00393\]](#page-52-1) [\[SWS\\_StbM\\_00399\]](#page-53-2) [\[SWS\\_StbM\\_00425\]](#page-57-1) [\[SWS\\_StbM\\_00438\]](#page-49-1) [\[SWS\\_StbM\\_00439\]](#page-52-2) [\[SWS\\_StbM\\_00528\]](#page-52-3) [\[SWS\\_StbM\\_00529\]](#page-50-3) [\[SWS\\_StbM\\_00540\]](#page-58-5) [\[SWS\\_StbM\\_00568\]](#page-78-1) [\[SWS\\_StbM\\_00569\]](#page-69-1) [\[SWS\\_StbM\\_00570\]](#page-69-2) [\[SWS\\_StbM\\_00571\]](#page-53-3) [\[SWS\\_StbM\\_00572\]](#page-53-4) [\[SWS\\_StbM\\_00573\]](#page-49-2) [\[SWS\\_StbM\\_91003\]](#page-181-2)

[\[SWS\\_StbM\\_00170\]](#page-59-3)

[\[SWS\\_StbM\\_91028\]](#page-183-3)

[\[SWS\\_StbM\\_91029\]](#page-122-1)

The following tables reference the requirements specified in [\[3,](#page-19-5) RS TimeSync] and [\[6,](#page-19-8) SRS BSWGeneral] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

<span id="page-23-0"></span>**6 Requirements Tracing**

<span id="page-23-1"></span>**[RS\_TS\_00002]** The Implementation of Time

acting role.

startup value.

<span id="page-23-7"></span>**[RS\_TS\_00003]** The TS shall initialize the Local Time

value

<span id="page-23-8"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-23-4"></span>**[RS\_TS\_00005]** The Implementation of Time

<span id="page-23-3"></span>**[RS\_TS\_00006]** The Implementation of Time

<span id="page-23-5"></span>**[RS\_TS\_00007]** The Implementation of Time

<span id="page-23-2"></span>**[RS\_TS\_00008]** The Implementation of Time

<span id="page-23-6"></span>**[RS\_TS\_00009]** The Implementation of Time

Base

**Requirement Description Satisfied by**

Synchronization shall maintain its own Time Base independently of the

Base with a configurable startup

Synchronization shall initialize the Global Time Base with a configurable

Synchronization shall provide time information to TSP modules

Synchronization shall synchronize the Time Base of a Time Slave, on reception of a Time Master value

Synchronization shall continuously maintain its Time Bases based on a Time Base reference clock

Synchronization shall maintain the synchronization status of a Time

5

24 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Synchronization shall allow customers to have access to the Synchronized Time Base

not fulfilled by this document.

[\[SWS\\_StbM\\_00213\]](#page-123-1) [\[SWS\\_StbM\\_00240\]](#page-162-2) [\[SWS\\_StbM\\_00244\]](#page-157-3) [\[SWS\\_StbM\\_00300\]](#page-184-2) [\[SWS\\_StbM\\_00342\]](#page-47-1) [\[SWS\\_StbM\\_00385\]](#page-124-1)

[\[SWS\\_StbM\\_00240\]](#page-162-2) [\[SWS\\_StbM\\_00344\]](#page-60-2) [\[SWS\\_StbM\\_00346\]](#page-137-2) [\[SWS\\_StbM\\_00347\]](#page-137-3) [\[SWS\\_StbM\\_00350\]](#page-62-1) [\[SWS\\_StbM\\_00351\]](#page-62-2)

[\[SWS\\_StbM\\_00191\]](#page-51-2) [\[SWS\\_StbM\\_00228\]](#page-127-1)

[\[SWS\\_StbM\\_00177\]](#page-51-3) [\[SWS\\_StbM\\_00190\]](#page-51-4) [\[SWS\\_StbM\\_00191\]](#page-51-2) [\[SWS\\_StbM\\_00192\]](#page-51-5) [\[SWS\\_StbM\\_00223\]](#page-126-1) [\[SWS\\_StbM\\_00240\]](#page-162-2) [\[SWS\\_StbM\\_00244\]](#page-157-3) [\[SWS\\_StbM\\_00304\]](#page-51-6)

[\[SWS\\_StbM\\_00173\]](#page-46-0) [\[SWS\\_StbM\\_00192\]](#page-51-5) [\[SWS\\_StbM\\_00195\]](#page-119-1) [\[SWS\\_StbM\\_00200\]](#page-121-2) [\[SWS\\_StbM\\_00243\]](#page-185-2) [\[SWS\\_StbM\\_00247\]](#page-165-1) [\[SWS\\_StbM\\_00248\]](#page-158-2) [\[SWS\\_StbM\\_00434\]](#page-46-1) [\[SWS\\_StbM\\_00436\]](#page-46-2) [\[SWS\\_StbM\\_91005\]](#page-128-3)

[\[SWS\\_StbM\\_00190\]](#page-51-4) [\[SWS\\_StbM\\_00218\]](#page-125-1) [\[SWS\\_StbM\\_00240\]](#page-162-2) [\[SWS\\_StbM\\_00243\]](#page-185-2) [\[SWS\\_StbM\\_00244\]](#page-157-3) [\[SWS\\_StbM\\_00381\]](#page-59-4) [\[SWS\\_StbM\\_00398\]](#page-53-5) [\[SWS\\_StbM\\_00427\]](#page-61-2)

[\[SWS\\_StbM\\_00277\]](#page-84-1) [\[SWS\\_StbM\\_00279\]](#page-85-0) [\[SWS\\_StbM\\_00280\]](#page-87-0) [\[SWS\\_StbM\\_00284\]](#page-85-1) [\[SWS\\_StbM\\_00285\]](#page-153-1) [\[SWS\\_StbM\\_00286\]](#page-161-4) [\[SWS\\_StbM\\_00287\]](#page-179-1) [\[SWS\\_StbM\\_00288\]](#page-186-2) [\[SWS\\_StbM\\_00290\]](#page-158-3) [\[SWS\\_StbM\\_00299\]](#page-153-2) [\[SWS\\_StbM\\_00345\]](#page-59-5) [\[SWS\\_StbM\\_00526\]](#page-85-2)

[\[SWS\\_StbM\\_00247\]](#page-165-1) [\[SWS\\_StbM\\_00270\]](#page-82-0) [\[SWS\\_StbM\\_00271\]](#page-83-0) [\[SWS\\_StbM\\_00272\]](#page-134-1) [\[SWS\\_StbM\\_00273\]](#page-154-2) [\[SWS\\_StbM\\_00274\]](#page-154-3) [\[SWS\\_StbM\\_00275\]](#page-169-1) [\[SWS\\_StbM\\_00276\]](#page-159-4) [\[SWS\\_StbM\\_00288\]](#page-186-2) [\[SWS\\_StbM\\_00301\]](#page-184-3) [\[SWS\\_StbM\\_00335\]](#page-82-1) [\[SWS\\_StbM\\_00336\]](#page-83-1) [\[SWS\\_StbM\\_00337\]](#page-84-2) [\[SWS\\_StbM\\_00409\]](#page-168-1) [\[SWS\\_StbM\\_00421\]](#page-82-2) [\[SWS\\_StbM\\_00426\]](#page-22-3) [\[SWS\\_StbM\\_00432\]](#page-83-2) [\[SWS\\_StbM\\_91004\]](#page-159-5)

[\[SWS\\_StbM\\_00352\]](#page-34-4) [\[SWS\\_StbM\\_00353\]](#page-73-0) [\[SWS\\_StbM\\_00355\]](#page-38-1) [\[SWS\\_StbM\\_00356\]](#page-72-1) [\[SWS\\_StbM\\_00359\]](#page-70-1) [\[SWS\\_StbM\\_00360\]](#page-68-0) [\[SWS\\_StbM\\_00361\]](#page-68-1) [\[SWS\\_StbM\\_00362\]](#page-68-2) [\[SWS\\_StbM\\_00364\]](#page-68-3) [\[SWS\\_StbM\\_00366\]](#page-67-0) [\[SWS\\_StbM\\_00367\]](#page-67-1) [\[SWS\\_StbM\\_00368\]](#page-67-2) [\[SWS\\_StbM\\_00370\]](#page-66-0) [\[SWS\\_StbM\\_00371\]](#page-66-1) [\[SWS\\_StbM\\_00372\]](#page-66-2) [\[SWS\\_StbM\\_00373\]](#page-66-3) [\[SWS\\_StbM\\_00374\]](#page-65-1) [\[SWS\\_StbM\\_00375\]](#page-65-2) [\[SWS\\_StbM\\_00376\]](#page-65-3) [\[SWS\\_StbM\\_00377\]](#page-65-4) [\[SWS\\_StbM\\_00378\]](#page-130-2) [\[SWS\\_StbM\\_00390\]](#page-130-3) [\[SWS\\_StbM\\_00395\]](#page-76-0) [\[SWS\\_StbM\\_00396\]](#page-76-1) [\[SWS\\_StbM\\_00397\]](#page-69-3) [\[SWS\\_StbM\\_00400\]](#page-71-0) [\[SWS\\_StbM\\_00411\]](#page-77-0) [\[SWS\\_StbM\\_00412\]](#page-69-4) [\[SWS\\_StbM\\_00422\]](#page-78-2) [\[SWS\\_StbM\\_00424\]](#page-75-1) [\[SWS\\_StbM\\_00431\]](#page-75-2) [\[SWS\\_StbM\\_00440\]](#page-71-1)

5

[\[SWS\\_StbM\\_CONSTR\\_00003\]](#page-245-1)

[\[SWS\\_StbM\\_CONSTR\\_00003\]](#page-245-1)

[\[SWS\\_StbM\\_91027\]](#page-120-1)

[\[SWS\\_StbM\\_00579\]](#page-47-2)

[\[SWS\\_StbM\\_00414\]](#page-62-3)

4

**Requirement Description Satisfied by**

Synchronization shall allow customers on master side to trigger time transmission by the TSP module

Synchronization shall allow customers and TSP modules to read the offset value of an Offset Time

Synchronization shall allow the customers and TSP modules to set the offset value of an Offset Master

Synchronization shall allow customers to read User Data propagated via the TSP modules.

Synchronization shall allow customers to set User Data propagated via the TSP modules.

Synchronization shall notify customers about status events

Synchronization shall notify customers about elapsed pre-defined

Synchronization shall support rate

5

25 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Synchronization shall allow customer on master side to set the Global Time

<span id="page-24-3"></span>**[RS\_TS\_00010]** The Implementation of Time

<span id="page-24-8"></span>**[RS\_TS\_00011]** The Implementation of Time

<span id="page-24-4"></span>**[RS\_TS\_00012]** The Implementation of Time

<span id="page-24-5"></span>**[RS\_TS\_00013]** The Implementation of Time

<span id="page-24-2"></span>**[RS\_TS\_00014]** The Implementation of Time

<span id="page-24-6"></span>**[RS\_TS\_00015]** The Implementation of Time

<span id="page-24-7"></span>**[RS\_TS\_00016]** The Implementation of Time

<span id="page-24-0"></span>**[RS\_TS\_00017]** The Implementation of Time

<span id="page-24-1"></span>**[RS\_TS\_00018]** The Implementation of Time

time span.

correction

Base

Time Base

4

[\[SWS\\_StbM\\_00441\]](#page-72-2) [\[SWS\\_StbM\\_00442\]](#page-77-1) [\[SWS\\_StbM\\_00443\]](#page-77-2) [\[SWS\\_StbM\\_00527\]](#page-69-5) [\[SWS\\_StbM\\_00576\]](#page-64-1) [\[SWS\\_StbM\\_00577\]](#page-65-5) [\[SWS\\_StbM\\_00580\]](#page-76-2) [\[SWS\\_StbM\\_00581\]](#page-75-3) [\[SWS\\_StbM\\_00582\]](#page-75-4) [\[SWS\\_StbM\\_00583\]](#page-76-3) [\[SWS\\_StbM\\_00586\]](#page-74-0) [\[SWS\\_StbM\\_00587\]](#page-74-1)

[\[SWS\\_StbM\\_00172\]](#page-61-3) [\[SWS\\_StbM\\_00555\]](#page-61-4)

[\[SWS\\_StbM\\_00031\]](#page-88-1) [\[SWS\\_StbM\\_00183\]](#page-58-1) [\[SWS\\_StbM\\_00187\]](#page-58-4) [\[SWS\\_StbM\\_00199\]](#page-113-3)

[\[SWS\\_StbM\\_00195\]](#page-119-1) [\[SWS\\_StbM\\_00213\]](#page-123-1) [\[SWS\\_StbM\\_00223\]](#page-126-1) [\[SWS\\_StbM\\_00228\]](#page-127-1) [\[SWS\\_StbM\\_00244\]](#page-157-3) [\[SWS\\_StbM\\_00408\]](#page-33-3) [\[SWS\\_StbM\\_00490\]](#page-141-2) [\[SWS\\_StbM\\_00491\]](#page-141-3) [\[SWS\\_StbM\\_00492\]](#page-142-1) [\[SWS\\_StbM\\_91001\]](#page-189-2) [\[SWS\\_StbM\\_91002\]](#page-138-1) [\[SWS\\_StbM\\_91005\]](#page-128-3)

[\[SWS\\_StbM\\_00195\]](#page-119-1) [\[SWS\\_StbM\\_00233\]](#page-128-4) [\[SWS\\_StbM\\_00248\]](#page-158-2) [\[SWS\\_StbM\\_00484\]](#page-139-2) [\[SWS\\_StbM\\_00485\]](#page-139-3) [\[SWS\\_StbM\\_00486\]](#page-140-1)

[\[SWS\\_StbM\\_00195\]](#page-119-1) [\[SWS\\_StbM\\_00228\]](#page-127-1) [\[SWS\\_StbM\\_00233\]](#page-128-4) [\[SWS\\_StbM\\_00248\]](#page-158-2) [\[SWS\\_StbM\\_00484\]](#page-139-2) [\[SWS\\_StbM\\_00485\]](#page-139-3) [\[SWS\\_StbM\\_00486\]](#page-140-1) [\[SWS\\_StbM\\_00490\]](#page-141-2) [\[SWS\\_StbM\\_00491\]](#page-141-3) [\[SWS\\_StbM\\_00492\]](#page-142-1) [\[SWS\\_StbM\\_91005\]](#page-128-3) [\[SWS\\_StbM\\_91027\]](#page-120-1)

[\[SWS\\_StbM\\_00020\]](#page-88-2) [\[SWS\\_StbM\\_00022\]](#page-88-3) [\[SWS\\_StbM\\_00077\]](#page-89-2) [\[SWS\\_StbM\\_00084\]](#page-88-4) [\[SWS\\_StbM\\_00092\]](#page-89-3) [\[SWS\\_StbM\\_00093\]](#page-88-5) [\[SWS\\_StbM\\_00107\]](#page-150-5) [\[SWS\\_StbM\\_00142\]](#page-177-3) [\[SWS\\_StbM\\_00302\]](#page-88-6) [\[SWS\\_StbM\\_00303\]](#page-88-7)

[\[SWS\\_StbM\\_CONSTR\\_00004\]](#page-246-1) [\[SWS\\_StbM\\_CONSTR\\_00005\]](#page-246-2)

[\[SWS\\_StbM\\_00588\]](#page-70-2)

[\[SWS\\_StbM\\_00356\]](#page-72-1)

[\[SWS\\_StbM\\_00262\]](#page-55-1)

[\[SWS\\_StbM\\_00540\]](#page-58-5)

[\[SWS\\_StbM\\_91027\]](#page-120-1)

[\[SWS\\_StbM\\_91027\]](#page-120-1)

[\[SWS\\_StbM\\_00437\]](#page-35-1)

4

**Requirement Description Satisfied by**

Synchronization shall support damping offset correction

Synchronization shall provide interfaces to query the synchronization status

configured as Time Master

detection mechanisms

Synchronization shall support storage of the Time Base value at shutdown if

Synchronization shall provide fault

Synchronization implementation shall allow the implementation to behave as a (vehicle wide) Time Master

Synchronization implementation shall allow the implementation to behave

Synchronization implementation shall allow the implementation to behave

<span id="page-25-5"></span>**[RS\_TS\_00019]** The Implementation of Time

<span id="page-25-2"></span>**[RS\_TS\_00021]** The Implementation of Time

<span id="page-25-4"></span>**[RS\_TS\_00024]** The Implementation of Time

<span id="page-25-3"></span>**[RS\_TS\_00025]** The Implementation of Time

<span id="page-25-0"></span>**[RS\_TS\_00029]** The configuration of the Time

<span id="page-25-7"></span>**[RS\_TS\_00030]** The configuration of the Time

<span id="page-25-8"></span>**[RS\_TS\_00031]** The configuration of the Time

<span id="page-25-6"></span>**[RS\_TS\_00032]** The Implementation of Time

<span id="page-25-1"></span>**[RS\_TS\_00033]** The Implementation of Time

as a Time Slave

as a Time Gateway

Synchronization shall trigger registered customers

Synchronization shall use a time format with a resolution of 1 ns

5

26 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[\[SWS\\_StbM\\_00233\]](#page-128-4) [\[SWS\\_StbM\\_00247\]](#page-165-1) [\[SWS\\_StbM\\_00306\]](#page-60-3) [\[SWS\\_StbM\\_00307\]](#page-89-4) [\[SWS\\_StbM\\_00308\]](#page-90-2) [\[SWS\\_StbM\\_00309\]](#page-91-0) [\[SWS\\_StbM\\_00310\]](#page-91-1) [\[SWS\\_StbM\\_00311\]](#page-92-2) [\[SWS\\_StbM\\_00312\]](#page-92-3) [\[SWS\\_StbM\\_00313\]](#page-93-0) [\[SWS\\_StbM\\_00314\]](#page-93-1) [\[SWS\\_StbM\\_00315\]](#page-94-0) [\[SWS\\_StbM\\_00316\]](#page-94-1) [\[SWS\\_StbM\\_00317\]](#page-94-2) [\[SWS\\_StbM\\_00318\]](#page-94-3) [\[SWS\\_StbM\\_00319\]](#page-135-1) [\[SWS\\_StbM\\_00320\]](#page-135-2) [\[SWS\\_StbM\\_00322\]](#page-152-3) [\[SWS\\_StbM\\_00323\]](#page-152-4) [\[SWS\\_StbM\\_00325\]](#page-136-1) [\[SWS\\_StbM\\_00326\]](#page-136-2) [\[SWS\\_StbM\\_00328\]](#page-152-5) [\[SWS\\_StbM\\_00329\]](#page-153-3) [\[SWS\\_StbM\\_00331\]](#page-186-3) [\[SWS\\_StbM\\_00332\]](#page-187-1) [\[SWS\\_StbM\\_00333\]](#page-188-2) [\[SWS\\_StbM\\_00334\]](#page-188-3) [\[SWS\\_StbM\\_00339\]](#page-170-2) [\[SWS\\_StbM\\_00382\]](#page-92-4) [\[SWS\\_StbM\\_00383\]](#page-92-5) [\[SWS\\_StbM\\_00384\]](#page-117-4) [\[SWS\\_StbM\\_00387\]](#page-159-6) [\[SWS\\_StbM\\_00388\]](#page-94-4) [\[SWS\\_StbM\\_00428\]](#page-90-3) [\[SWS\\_StbM\\_00458\]](#page-160-2) [\[SWS\\_StbM\\_00459\]](#page-160-3) [\[SWS\\_StbM\\_00460\]](#page-161-5) [\[SWS\\_StbM\\_00461\]](#page-170-3) [\[SWS\\_StbM\\_00462\]](#page-172-1) [\[SWS\\_StbM\\_00463\]](#page-173-1) [\[SWS\\_StbM\\_00465\]](#page-96-2) [\[SWS\\_StbM\\_00466\]](#page-96-3) [\[SWS\\_StbM\\_00467\]](#page-97-0) [\[SWS\\_StbM\\_00468\]](#page-97-1) [\[SWS\\_StbM\\_00469\]](#page-98-0) [\[SWS\\_StbM\\_00470\]](#page-100-1) [\[SWS\\_StbM\\_00471\]](#page-101-2) [\[SWS\\_StbM\\_00472\]](#page-101-3) [\[SWS\\_StbM\\_00473\]](#page-101-4) [\[SWS\\_StbM\\_00474\]](#page-101-5) [\[SWS\\_StbM\\_00475\]](#page-102-1) [\[SWS\\_StbM\\_00476\]](#page-102-2) [\[SWS\\_StbM\\_00477\]](#page-104-2) [\[SWS\\_StbM\\_00478\]](#page-102-3) [\[SWS\\_StbM\\_00479\]](#page-103-0) [\[SWS\\_StbM\\_00480\]](#page-103-1) [\[SWS\\_StbM\\_00481\]](#page-103-2) [\[SWS\\_StbM\\_00482\]](#page-181-3) [\[SWS\\_StbM\\_00483\]](#page-177-4) [\[SWS\\_StbM\\_00484\]](#page-139-2) [\[SWS\\_StbM\\_00485\]](#page-139-3) [\[SWS\\_StbM\\_00486\]](#page-140-1) [\[SWS\\_StbM\\_00487\]](#page-140-2) [\[SWS\\_StbM\\_00490\]](#page-141-2) [\[SWS\\_StbM\\_00491\]](#page-141-3) [\[SWS\\_StbM\\_00492\]](#page-142-1) [\[SWS\\_StbM\\_00493\]](#page-142-2) [\[SWS\\_StbM\\_00496\]](#page-143-1) [\[SWS\\_StbM\\_00497\]](#page-143-2) [\[SWS\\_StbM\\_00500\]](#page-144-1) [\[SWS\\_StbM\\_00501\]](#page-144-2) [\[SWS\\_StbM\\_00503\]](#page-144-3) [\[SWS\\_StbM\\_00504\]](#page-189-3) [\[SWS\\_StbM\\_00505\]](#page-190-1) [\[SWS\\_StbM\\_00506\]](#page-191-2) [\[SWS\\_StbM\\_00507\]](#page-192-1) [\[SWS\\_StbM\\_00508\]](#page-194-1) [\[SWS\\_StbM\\_00509\]](#page-195-1) [\[SWS\\_StbM\\_00510\]](#page-193-1) [\[SWS\\_StbM\\_00511\]](#page-191-3) [\[SWS\\_StbM\\_00522\]](#page-99-1) [\[SWS\\_StbM\\_00523\]](#page-99-2) [\[SWS\\_StbM\\_00524\]](#page-103-3) [\[SWS\\_StbM\\_00525\]](#page-103-4) [\[SWS\\_StbM\\_00557\]](#page-96-4) [\[SWS\\_StbM\\_00558\]](#page-99-3) [\[SWS\\_StbM\\_00559\]](#page-100-2) [\[SWS\\_StbM\\_00560\]](#page-98-1) [\[SWS\\_StbM\\_00562\]](#page-90-4) [\[SWS\\_StbM\\_00563\]](#page-92-6)

[\[SWS\\_StbM\\_00624\]](#page-100-3)

[\[SWS\\_StbM\\_00290\]](#page-158-3)

[\[SWS\\_StbM\\_00142\]](#page-177-3) [\[SWS\\_StbM\\_00240\]](#page-162-2) [\[SWS\\_StbM\\_00244\]](#page-157-3) [\[SWS\\_StbM\\_00247\]](#page-165-1) [\[SWS\\_StbM\\_00248\]](#page-158-2) [\[SWS\\_StbM\\_00275\]](#page-169-1) [\[SWS\\_StbM\\_00276\]](#page-159-4) [\[SWS\\_StbM\\_00286\]](#page-161-4) [\[SWS\\_StbM\\_00287\]](#page-179-1) [\[SWS\\_StbM\\_00288\]](#page-186-2)

[\[SWS\\_StbM\\_00241\]](#page-182-2) [\[SWS\\_StbM\\_00242\]](#page-182-3)

[\[SWS\\_StbM\\_00020\]](#page-88-2) [\[SWS\\_StbM\\_00022\]](#page-88-3) [\[SWS\\_StbM\\_00093\]](#page-88-5) [\[SWS\\_StbM\\_00277\]](#page-84-1) [\[SWS\\_StbM\\_00278\]](#page-86-0) [\[SWS\\_StbM\\_00279\]](#page-85-0) [\[SWS\\_StbM\\_00282\]](#page-86-1) [\[SWS\\_StbM\\_00285\]](#page-153-1) [\[SWS\\_StbM\\_00303\]](#page-88-7) [\[SWS\\_StbM\\_00526\]](#page-85-2)

4

**Requirement Description Satisfied by**

Synchronization shall provide measurement data to the application

<span id="page-26-0"></span>**[RS\_TS\_00034]** The Implementation of Time

<span id="page-26-2"></span>**[RS\_TS\_00035]** The Implementation of Time

<span id="page-26-3"></span>**[RS\_TS\_00036]** The Implementation of Time

<span id="page-26-1"></span>**[RS\_TS\_00037]** The configuration of the Time

applications

types of customers

Synchronization shall provide a system service interface to

Synchronization shall provide a bus independent customer interface

Synchronization implementation shall allow the interaction with different

5

27 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[\[SWS\\_StbM\\_00240\]](#page-162-2) [\[SWS\\_StbM\\_00530\]](#page-78-3) [\[SWS\\_StbM\\_00531\]](#page-79-0) [\[SWS\\_StbM\\_00532\]](#page-79-1) [\[SWS\\_StbM\\_00533\]](#page-79-2) [\[SWS\\_StbM\\_00534\]](#page-80-0) [\[SWS\\_StbM\\_00535\]](#page-80-1) [\[SWS\\_StbM\\_00536\]](#page-81-2) [\[SWS\\_StbM\\_00584\]](#page-80-2) [\[SWS\\_StbM\\_00585\]](#page-80-3) [\[SWS\\_StbM\\_91011\]](#page-185-3) [\[SWS\\_StbM\\_91012\]](#page-133-1)

[\[SWS\\_StbM\\_00541\]](#page-111-1) [\[SWS\\_StbM\\_00542\]](#page-111-2) [\[SWS\\_StbM\\_00543\]](#page-112-0) [\[SWS\\_StbM\\_00551\]](#page-154-4) [\[SWS\\_StbM\\_00552\]](#page-155-1) [\[SWS\\_StbM\\_00553\]](#page-156-2) [\[SWS\\_StbM\\_00554\]](#page-157-4) [\[SWS\\_StbM\\_00564\]](#page-112-1) [\[SWS\\_StbM\\_00565\]](#page-112-2) [\[SWS\\_StbM\\_00566\]](#page-112-3) [\[SWS\\_StbM\\_00567\]](#page-112-4) [\[SWS\\_StbM\\_91014\]](#page-147-1) [\[SWS\\_StbM\\_91016\]](#page-149-1) [\[SWS\\_StbM\\_91017\]](#page-116-4) [\[SWS\\_StbM\\_91018\]](#page-146-1) [\[SWS\\_StbM\\_91019\]](#page-161-6) [\[SWS\\_StbM\\_91021\]](#page-197-1) [\[SWS\\_StbM\\_91022\]](#page-154-5) [\[SWS\\_StbM\\_91023\]](#page-155-2) [\[SWS\\_StbM\\_91024\]](#page-156-3) [\[SWS\\_StbM\\_91025\]](#page-156-4) [\[SWS\\_StbM\\_91026\]](#page-174-1)

[\[SWS\\_StbM\\_00596\]](#page-105-0) [\[SWS\\_StbM\\_00597\]](#page-105-1) [\[SWS\\_StbM\\_00606\]](#page-43-0) [\[SWS\\_StbM\\_00616\]](#page-108-0)

[\[SWS\\_StbM\\_00591\]](#page-36-3) [\[SWS\\_StbM\\_00592\]](#page-37-1) [\[SWS\\_StbM\\_00593\]](#page-36-4) [\[SWS\\_StbM\\_00594\]](#page-37-2) [\[SWS\\_StbM\\_00595\]](#page-37-3) [\[SWS\\_StbM\\_00599\]](#page-104-3) [\[SWS\\_StbM\\_00600\]](#page-40-1) [\[SWS\\_StbM\\_00601\]](#page-40-2) [\[SWS\\_StbM\\_00602\]](#page-40-3) [\[SWS\\_StbM\\_00616\]](#page-108-0)

[\[SWS\\_StbM\\_00589\]](#page-36-1) [\[SWS\\_StbM\\_00590\]](#page-36-2) [\[SWS\\_StbM\\_00591\]](#page-36-3) [\[SWS\\_StbM\\_00592\]](#page-37-1) [\[SWS\\_StbM\\_00593\]](#page-36-4) [\[SWS\\_StbM\\_00594\]](#page-37-2) [\[SWS\\_StbM\\_00595\]](#page-37-3) [\[SWS\\_StbM\\_00601\]](#page-40-2) [\[SWS\\_StbM\\_00602\]](#page-40-3) [\[SWS\\_StbM\\_00607\]](#page-44-0)

[\[SWS\\_StbM\\_00603\]](#page-105-2) [\[SWS\\_StbM\\_00604\]](#page-106-1) [\[SWS\\_StbM\\_00608\]](#page-46-3) [\[SWS\\_StbM\\_00609\]](#page-44-1) [\[SWS\\_StbM\\_00610\]](#page-45-2) [\[SWS\\_StbM\\_00611\]](#page-44-2) [\[SWS\\_StbM\\_00612\]](#page-107-1) [\[SWS\\_StbM\\_00613\]](#page-107-2) [\[SWS\\_StbM\\_00614\]](#page-108-1) [\[SWS\\_StbM\\_00615\]](#page-108-2) [\[SWS\\_StbM\\_00616\]](#page-108-0) [\[SWS\\_StbM\\_00617\]](#page-109-1) [\[SWS\\_StbM\\_00618\]](#page-109-2) [\[SWS\\_StbM\\_00619\]](#page-110-1) [\[SWS\\_StbM\\_00620\]](#page-110-2) [\[SWS\\_StbM\\_00621\]](#page-110-3) [\[SWS\\_StbM\\_00622\]](#page-110-0) [\[SWS\\_StbM\\_00623\]](#page-111-3)

[\[SWS\\_StbM\\_00240\]](#page-162-2) [\[SWS\\_StbM\\_00247\]](#page-165-1) [\[SWS\\_StbM\\_00516\]](#page-47-3) [\[SWS\\_StbM\\_00517\]](#page-50-4) [\[SWS\\_StbM\\_91007\]](#page-145-2) [\[SWS\\_StbM\\_91008\]](#page-145-3) [\[SWS\\_StbM\\_91009\]](#page-196-2) [\[SWS\\_StbM\\_91010\]](#page-196-3)

[\[SWS\\_StbM\\_00538\]](#page-22-4) [\[SWS\\_StbM\\_00539\]](#page-35-2)

[\[SWS\\_StbM\\_00057\]](#page-150-6) [\[SWS\\_StbM\\_00407\]](#page-150-7)

[\[SWS\\_StbM\\_00051\]](#page-116-5) [\[SWS\\_StbM\\_00058\]](#page-151-1)

[\[SWS\\_StbM\\_00052\]](#page-118-1)

[\[SWS\\_StbM\\_00059\]](#page-151-2)

5

28 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[\[SWS\\_StbM\\_00622\]](#page-110-0)

[\[SWS\\_StbM\\_00622\]](#page-110-0)

4

**Requirement Description Satisfied by**

Synchronization shall copy Time Base information upon user request

Synchronization shall provide Freshness Value (FV) to TSP modules required to secure the time

<span id="page-27-6"></span>**[RS\_TS\_00038]** The Implementation of Time

<span id="page-27-7"></span>**[RS\_TS\_00039]** The implementation of Time

information

<span id="page-27-3"></span>**[RS\_TS\_00040]** Monitoring of the Synchronization

<span id="page-27-2"></span>**[RS\_TS\_00042]** Continuous Time Progression

<span id="page-27-4"></span>**[RS\_TS\_00043]** Providing Relevant Information to

<span id="page-27-5"></span>**[RS\_TS\_20069]** The TimeSync over Ethernet module

<span id="page-27-0"></span>**[RS\_TS\_20070]** The Timesync over CAN module shall

<span id="page-27-9"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-27-10"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-27-8"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

timestamping

used in the system

Process Monitoring

Assurance in Error Cases

SWCs/Adaptive Applications

shall provide read / write access to bus protocol specific parameters

support hardware and software

able to initialize variables and hardware in a separate initialization

Modules shall only import the necessary information

inside the Basic Software Modules shall be compatible with the strategy

<span id="page-27-1"></span>**[RS\_TS\_00041]** Global Time Progress Monitoring [\[SWS\\_StbM\\_00589\]](#page-36-1) [\[SWS\\_StbM\\_00590\]](#page-36-2)

[\[SWS\\_StbM\\_00041\]](#page-114-6) [\[SWS\\_StbM\\_00196\]](#page-119-2) [\[SWS\\_StbM\\_00197\]](#page-119-3) [\[SWS\\_StbM\\_00214\]](#page-123-2) [\[SWS\\_StbM\\_00215\]](#page-123-3) [\[SWS\\_StbM\\_00219\]](#page-125-2) [\[SWS\\_StbM\\_00220\]](#page-125-3) [\[SWS\\_StbM\\_00224\]](#page-126-2) [\[SWS\\_StbM\\_00225\]](#page-126-3) [\[SWS\\_StbM\\_00229\]](#page-127-2) [\[SWS\\_StbM\\_00230\]](#page-127-3) [\[SWS\\_StbM\\_00234\]](#page-129-0) [\[SWS\\_StbM\\_00235\]](#page-129-1) [\[SWS\\_StbM\\_00264\]](#page-132-2) [\[SWS\\_StbM\\_00268\]](#page-132-3) [\[SWS\\_StbM\\_00269\]](#page-132-4) [\[SWS\\_StbM\\_00296\]](#page-134-2) [\[SWS\\_StbM\\_00298\]](#page-134-3) [\[SWS\\_StbM\\_00327\]](#page-136-3) [\[SWS\\_StbM\\_00340\]](#page-124-2) [\[SWS\\_StbM\\_00341\]](#page-124-3) [\[SWS\\_StbM\\_00348\]](#page-138-2) [\[SWS\\_StbM\\_00349\]](#page-137-4) [\[SWS\\_StbM\\_00379\]](#page-130-4) [\[SWS\\_StbM\\_00380\]](#page-130-5) [\[SWS\\_StbM\\_00386\]](#page-133-2) [\[SWS\\_StbM\\_00391\]](#page-131-2) [\[SWS\\_StbM\\_00392\]](#page-131-3) [\[SWS\\_StbM\\_00394\]](#page-135-3) [\[SWS\\_StbM\\_00404\]](#page-136-4) [\[SWS\\_StbM\\_00405\]](#page-135-4) [\[SWS\\_StbM\\_00406\]](#page-134-4) [\[SWS\\_StbM\\_00415\]](#page-138-3) [\[SWS\\_StbM\\_00416\]](#page-139-4) [\[SWS\\_StbM\\_00444\]](#page-122-2) [\[SWS\\_StbM\\_00445\]](#page-122-3) [\[SWS\\_StbM\\_00448\]](#page-123-4) [\[SWS\\_StbM\\_00449\]](#page-124-4) [\[SWS\\_StbM\\_00451\]](#page-124-5) [\[SWS\\_StbM\\_00452\]](#page-125-4) [\[SWS\\_StbM\\_00453\]](#page-126-4) [\[SWS\\_StbM\\_00454\]](#page-126-5) [\[SWS\\_StbM\\_00455\]](#page-129-2) [\[SWS\\_StbM\\_00456\]](#page-129-3) [\[SWS\\_StbM\\_00457\]](#page-125-5) [\[SWS\\_StbM\\_00488\]](#page-140-3) [\[SWS\\_StbM\\_00489\]](#page-140-4) [\[SWS\\_StbM\\_00494\]](#page-142-3) [\[SWS\\_StbM\\_00495\]](#page-142-4) [\[SWS\\_StbM\\_00498\]](#page-143-3) [\[SWS\\_StbM\\_00499\]](#page-143-4) [\[SWS\\_StbM\\_00502\]](#page-144-4) [\[SWS\\_StbM\\_00503\]](#page-144-3) [\[SWS\\_StbM\\_00518\]](#page-145-4) [\[SWS\\_StbM\\_00519\]](#page-145-5) [\[SWS\\_StbM\\_00520\]](#page-146-2) [\[SWS\\_StbM\\_00521\]](#page-146-3) [\[SWS\\_StbM\\_00537\]](#page-133-3) [\[SWS\\_StbM\\_00544\]](#page-146-4) [\[SWS\\_StbM\\_00545\]](#page-147-2) [\[SWS\\_StbM\\_00546\]](#page-147-3) [\[SWS\\_StbM\\_00547\]](#page-148-1) [\[SWS\\_StbM\\_00548\]](#page-148-2) [\[SWS\\_StbM\\_00549\]](#page-149-2) [\[SWS\\_StbM\\_00550\]](#page-149-3) [\[SWS\\_StbM\\_00556\]](#page-134-5) [\[SWS\\_StbM\\_00598\]](#page-120-2) [\[SWS\\_StbM\\_00605\]](#page-120-3) [\[SWS\\_StbM\\_00625\]](#page-122-4) [\[SWS\\_StbM\\_00626\]](#page-122-5)

[\[SWS\\_StbM\\_00107\]](#page-150-5) [\[SWS\\_StbM\\_00273\]](#page-154-2)

[\[SWS\\_StbM\\_00058\]](#page-151-1) [\[SWS\\_StbM\\_00059\]](#page-151-2)

[\[SWS\\_StbM\\_00273\]](#page-154-2) [\[SWS\\_StbM\\_00285\]](#page-153-1)

[\[SWS\\_StbM\\_00065\]](#page-22-5) [\[SWS\\_StbM\\_00246\]](#page-22-6)

[\[SWS\\_StbM\\_00285\]](#page-153-1)

[\[SWS\\_StbM\\_00052\]](#page-118-1)

[\[SWS\\_StbM\\_00057\]](#page-150-6)

[\[SWS\\_StbM\\_00538\]](#page-22-4)

4

<span id="page-28-10"></span>**Requirement Description Satisfied by [SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_StbM\\_00142\]](#page-177-3)

parameters for validity

Modules shall check passed API

<span id="page-28-3"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_StbM\\_00041\]](#page-114-6)

specified if it is called from interrupt

implemented by AUTOSAR Basic Software Modules shall be void

callback functions are allowed to

AUTOSAR Basic Software Module shall be named according the defined

specifications shall specify at least in the description which other modules

<span id="page-28-2"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_StbM\\_00041\]](#page-114-6)

<span id="page-28-1"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_StbM\\_00041\]](#page-114-6) [\[SWS\\_StbM\\_00094\]](#page-118-2)

5

29 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-28-7"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

<span id="page-28-8"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-28-5"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-28-9"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-28-6"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

they require

<span id="page-28-0"></span>**[SRS\_BSW\_00384]** The Basic Software Module

have parameters

context or not

<span id="page-28-4"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

[\[SWS\\_StbM\\_00041\]](#page-114-6) [\[SWS\\_StbM\\_00094\]](#page-118-2) [\[SWS\\_StbM\\_00196\]](#page-119-2) [\[SWS\\_StbM\\_00197\]](#page-119-3) [\[SWS\\_StbM\\_00214\]](#page-123-2) [\[SWS\\_StbM\\_00215\]](#page-123-3) [\[SWS\\_StbM\\_00219\]](#page-125-2) [\[SWS\\_StbM\\_00220\]](#page-125-3) [\[SWS\\_StbM\\_00224\]](#page-126-2) [\[SWS\\_StbM\\_00225\]](#page-126-3) [\[SWS\\_StbM\\_00229\]](#page-127-2) [\[SWS\\_StbM\\_00230\]](#page-127-3) [\[SWS\\_StbM\\_00234\]](#page-129-0) [\[SWS\\_StbM\\_00235\]](#page-129-1) [\[SWS\\_StbM\\_00264\]](#page-132-2) [\[SWS\\_StbM\\_00268\]](#page-132-3) [\[SWS\\_StbM\\_00269\]](#page-132-4) [\[SWS\\_StbM\\_00296\]](#page-134-2) [\[SWS\\_StbM\\_00298\]](#page-134-3) [\[SWS\\_StbM\\_00327\]](#page-136-3) [\[SWS\\_StbM\\_00340\]](#page-124-2) [\[SWS\\_StbM\\_00341\]](#page-124-3) [\[SWS\\_StbM\\_00348\]](#page-138-2) [\[SWS\\_StbM\\_00349\]](#page-137-4) [\[SWS\\_StbM\\_00379\]](#page-130-4) [\[SWS\\_StbM\\_00380\]](#page-130-5) [\[SWS\\_StbM\\_00386\]](#page-133-2) [\[SWS\\_StbM\\_00391\]](#page-131-2) [\[SWS\\_StbM\\_00392\]](#page-131-3) [\[SWS\\_StbM\\_00394\]](#page-135-3) [\[SWS\\_StbM\\_00404\]](#page-136-4) [\[SWS\\_StbM\\_00405\]](#page-135-4) [\[SWS\\_StbM\\_00406\]](#page-134-4) [\[SWS\\_StbM\\_00415\]](#page-138-3) [\[SWS\\_StbM\\_00416\]](#page-139-4) [\[SWS\\_StbM\\_00444\]](#page-122-2) [\[SWS\\_StbM\\_00445\]](#page-122-3) [\[SWS\\_StbM\\_00448\]](#page-123-4) [\[SWS\\_StbM\\_00449\]](#page-124-4) [\[SWS\\_StbM\\_00451\]](#page-124-5) [\[SWS\\_StbM\\_00452\]](#page-125-4) [\[SWS\\_StbM\\_00453\]](#page-126-4) [\[SWS\\_StbM\\_00454\]](#page-126-5) [\[SWS\\_StbM\\_00455\]](#page-129-2) [\[SWS\\_StbM\\_00456\]](#page-129-3) [\[SWS\\_StbM\\_00457\]](#page-125-5) [\[SWS\\_StbM\\_00488\]](#page-140-3) [\[SWS\\_StbM\\_00489\]](#page-140-4) [\[SWS\\_StbM\\_00494\]](#page-142-3) [\[SWS\\_StbM\\_00495\]](#page-142-4) [\[SWS\\_StbM\\_00498\]](#page-143-3) [\[SWS\\_StbM\\_00499\]](#page-143-4) [\[SWS\\_StbM\\_00502\]](#page-144-4) [\[SWS\\_StbM\\_00503\]](#page-144-3) [\[SWS\\_StbM\\_00518\]](#page-145-4) [\[SWS\\_StbM\\_00519\]](#page-145-5) [\[SWS\\_StbM\\_00520\]](#page-146-2) [\[SWS\\_StbM\\_00521\]](#page-146-3) [\[SWS\\_StbM\\_00537\]](#page-133-3) [\[SWS\\_StbM\\_00544\]](#page-146-4) [\[SWS\\_StbM\\_00545\]](#page-147-2) [\[SWS\\_StbM\\_00546\]](#page-147-3) [\[SWS\\_StbM\\_00547\]](#page-148-1) [\[SWS\\_StbM\\_00548\]](#page-148-2) [\[SWS\\_StbM\\_00549\]](#page-149-2) [\[SWS\\_StbM\\_00550\]](#page-149-3) [\[SWS\\_StbM\\_00556\]](#page-134-5) [\[SWS\\_StbM\\_00598\]](#page-120-2) [\[SWS\\_StbM\\_00605\]](#page-120-3) [\[SWS\\_StbM\\_00625\]](#page-122-4)

[\[SWS\\_StbM\\_00626\]](#page-122-5)

[\[SWS\\_StbM\\_00066\]](#page-117-5)

[\[SWS\\_StbM\\_00100\]](#page-118-3) [\[SWS\\_StbM\\_00121\]](#page-118-4)

[\[SWS\\_StbM\\_00052\]](#page-118-1) [\[SWS\\_StbM\\_00249\]](#page-117-6)

[\[SWS\\_StbM\\_00273\]](#page-154-2) [\[SWS\\_StbM\\_00285\]](#page-153-1)

[\[SWS\\_StbM\\_00513\]](#page-113-4) [\[SWS\\_StbM\\_00514\]](#page-113-5)

4

**Requirement Description Satisfied by**

detecting an error

<span id="page-29-5"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-29-4"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-29-3"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-29-6"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-29-1"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

implementation

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

configuration structure as single

software components shall be invoked by the Basis SW

execute a service offered by a BSW module in different partitions

<span id="page-29-0"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_StbM\\_00020\]](#page-88-2) [\[SWS\\_StbM\\_00092\]](#page-89-3)

**Table 6.1: RequirementsTracing**

30 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

configuration and conditions for

<span id="page-29-2"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

A Global Time network contains of a Time Master and at least one Time Slave. The Time Master is distributing via Time Synchronization messages the Global Time Base to the connected Time Slaves for each Time Domain. For CAN and Ethernet, the Time Slave corrects the received Global Time Base by considering the Time Stamp at the transmitter side and the own generated receiver Time Stamp. For FlexRay, the Time

The local instance of the Time Base (derived from a HW reference clock) will be updated with the latest received valid value of the Global Time Base and runs au-

<span id="page-30-3"></span>**Figure 7.1: Global Time Base Distribution**

The type of a Time Base is defined by the Time Base specific configuration parameter

31 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Synchronization mechanism is based on the local time of the FlexRay bus.

tonomously until the next value of the Global Time Base is received.

<span id="page-30-0"></span>**7 Functional specification**

<span id="page-30-1"></span>**7.1 Overview**

<span id="page-30-2"></span>**7.1.1 Types of Time Bases**

[StbMSynchronizedTimeBaseType](#page-215-1) as

• Synchronized Time Base (refer to chapter [7.1.1.1](#page-31-0) ["Synchronized and Offset Time](#page-31-0)

• or Offset Time Base (refer to chapter [7.1.1.1](#page-31-0) ["Synchronized and Offset Time](#page-31-0)

• or Pure Local Time Base (refer to chapter [7.1.1.2](#page-31-1) ["Pure Local Time Bases"](#page-31-1))

Each Time Base has assigned a **Time Base identifier** in the range between 0 and 127. Time Base identifiers are configured in the StbM (refer to parameter [StbMSyn-](#page-215-0)

Additionally, for each Offset and Synchronized Time Base the Timsync modules define a **Time Domain identifier**. The Time Domain identifier is actually sent/received by the

The Time Domain identifier is configured in the Timesync modules and it **is independent of the Time Base identifiers** in the StbM. Time Domain identifiers are in the range between 0 and 15 for CAN and FlexRay and between 0 and 127 for Ethernet.

Since the Time Base identifier in StbM is independent of the Time Domain identifier in

• a Global Time Master contains a single Synchronized Time Base with Time Base identifier 0 that is transmitted as Time Domain 0 on Ethernet and Time Domain 1

• a Time Slave receives Time Domain 0 on Ethernet and stores it as Time Base 0 whereas it also receives Time Domain 1 on CAN and stores it as Time Base 2.

The actual linking of a **Time Domain** to a **Time Base** is done by a parameter <bus> TSynSynchronizedTimeBaseRef per Time Domain in the Timesync modules.

Additionally, Offset Time Bases are linked to Synchronized Time Bases by the param-

Example: For an Offset Time Base with Time Base identifier 17 the underlying Synchronized Time Base could have Time Base identifier 1. Another Offset Time Base with Time Base identifier 18 may also be based on the underlying Synchronized Time

For details of Pure Local Time Bases refer to chapter [7.6](#page-53-0) ["Pure Local Time Bases"](#page-53-0).

32 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

the Timesync modules the following examples represent valid configurations:

[Bases"](#page-31-0))

[Bases"](#page-31-0))

on CAN

Base 1.

eter [StbMOffsetTimeBase](#page-217-0).

<span id="page-31-1"></span>**7.1.1.2 Pure Local Time Bases**

<span id="page-31-0"></span>**7.1.1.1 Synchronized and Offset Time Bases**

Timesync modules in the Timesync messages on the network.

[chronizedTimeBaseIdentifier](#page-215-0)).

Depending on its configuration the StbM may take one of the following three roles for

<span id="page-32-1"></span>**Figure 7.2: Configuration of the StbM Role per Time Base**

**Example:** In [Figure](#page-32-1) [7.2](#page-32-1) the Time Base StbMSynchronizedTimeBase1 is referenced by two Time Domains CanTSynGlobalTimeDomain 1 and FrTSynGlobal TimeDomain 1 from within a CanTSyn and a FrTSyn Timesync module, respectively.

33 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

In each role specific functionality is supported or not supported.

<span id="page-32-0"></span>**7.1.2 Roles of the StbM**

• Global Time Master

a Time Base:

• Time Slave

• Time Gateway

CanTSynGlobalTimeDomain 1 is configured as a Time Master and FrTSynGlobal TimeDomain 1 as a Time Slave. This makes the StbM a Time Gateway for Time Base

If Time Base StbMSynchronizedTimeBase1 would have been referenced by only one of the Time Domains - CanTSynGlobalTimeDomain 1 or FrTSynGlobalTime Domain 1 - the StbM would have become a Time Master or a Time Slave for Time

**Note:** For system level representation of roles refer to figure 9.1 ("Big Picture of AU-

A Global Time Master is the system wide origin for a given Time Base. Its Time Base

<span id="page-33-3"></span>**[SWS\_StbM\_00408]** d[StbM\\_GetMasterConfig](#page-138-4) shall return the value of the configuration parameter [StbMIsSystemWideGlobalTimeMaster](#page-212-0) for the Time Base [time-](#page-138-5)[BaseId](#page-138-5). This is to check, if the StbM is configured as system wide Global Time Master

In the role of a Time Slave the StbM updates its internally maintained local Time Base based on Global Time Base values, which are provided by the corresponding Timesync

A Time Gateway in the StbM is a Time Base which is referenced by one Time Slave and one or more Time Masters. The Time Slave, which references a StbM Time Gateway receives Timesync messages on the corresponding bus and passes the received Time Base values to the StbM. Every Time Master referencing the Time Gateway retrieves the Gateway Time Base values from the StbM and transmits those on the bus. Depending on configuration the reception on slave side can or cannot automatically

So, Timesync messages are not routed directly through an AUTOSAR Time Gateway.

34 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

StbMSynchronizedTimeBase1.

<span id="page-33-0"></span>**7.1.2.1 Global Time Master**

<span id="page-33-1"></span>**7.1.2.2 Time Slave**

<span id="page-33-2"></span>**7.1.2.3 Time Gateway**

module.

Base StbMSynchronizedTimeBase1, respectively.

values are distributed via the network to the Time Slaves.

trigger the transmission on the master side automatically.

This is because routing delays need to be compensated.

for a specific Time Base.c*[\(RS\\_TS\\_00029\)](#page-25-0)*

TOSAR global time synchronization") in [\[7,](#page-19-9) TPS System Template]

The [Virtual Local Time](#page-18-1) is derived from a hardware reference clock (see [Figure](#page-30-3)

• Ethernet free-running counter (used for ingress and egress timestamping)

Each Synchronized and Pure Local Time Base has to have one [Virtual Local](#page-18-1) [Time](#page-18-1) assigned to progress the [Local Instance of the Global Time](#page-16-1) for that Time Bases. That [Virtual Local Time](#page-18-1) is denoted as the **Primary** [Virtual Lo](#page-18-1)[cal Time](#page-18-1) of the corresponding Time Base (refer to chapter [7.2.1](#page-34-1) ["Primary Virtual](#page-34-1)

Optionally (e.g. when Time Validation is supported), each Synchronized Time Base may have a secondary [Virtual Local Time](#page-18-1) assigned, denoted as the **Fallback** [Virtual Local Time](#page-18-1) of the Time Base (refer to chapter [7.2.2](#page-36-0) ["Fallback Virtual Local](#page-36-0)

In this document, if not explicitly stated otherwise, the term [Virtual Local Time](#page-18-1)

The Primary [Virtual Local Time](#page-18-1) is configured by the configuration container [StbMLocalTimeClock](#page-224-2) referenced by the Time Base. Each Time Base might have a

<span id="page-34-2"></span>**[SWS\_StbM\_00512]** dIf [StbMLocalTimeHardware](#page-224-1) references a Gpt Channel as local time source for a Synchronized Time Base, the StbM shall derive the Virtual Local

The elapsed timer value shall be read via Gpt\_GetTimeElapsed.c*[\(RS\\_TS\\_00008,](#page-23-2)*

<span id="page-34-4"></span>**[SWS\_StbM\_00352]** dThe StbM shall use the factor ([StbMClockPrescaler](#page-224-3)/[StbM-](#page-224-4)[ClockFrequency](#page-224-4)) to convert the time of its local hardware reference clock to the actual time of the Virtual Local Time (refer to [StbM\\_VirtualLocalTimeType](#page-181-4)), if the Virtual Local Time is derived from a GPT or OsCounter (refer to [StbMLocalTime-](#page-224-1)

**Note:** Rationale is that a tick duration of the hardware reference clock does not neces-

<span id="page-34-3"></span>**[SWS\_StbM\_00515]** dIf the range of the corresponding HW reference counter is less than that of the Virtual Local Time (refer to [StbM\\_VirtualLocalTimeType](#page-181-4)), the

35 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[7.1\)](#page-30-3). The following hardware reference clocks are supported:

refers to the **Primary** [Virtual Local Time](#page-18-1).

different Primary [Virtual Local Time](#page-18-1) configured.

Time from the value of the corresponding GPT timer.

sarily have to match the resolution of the Virtual Local Time.

StbM shall extend the range accordingly.c*[\(RS\\_TS\\_00008\)](#page-23-2)*

<span id="page-34-1"></span>**7.2.1 Primary Virtual Local Time**

<span id="page-34-0"></span>**7.2 Virtual Local Time**

• OS counter

• GPT counter

[Local Time"](#page-34-1)).

*[RS\\_TS\\_00002\)](#page-23-1)*

[Hardware](#page-224-1)).c*[\(RS\\_TS\\_00018\)](#page-24-1)*

[Time"](#page-36-0)).

**Note:** Depending on the HW reference clock one way of extending the range is to

<span id="page-35-0"></span>**[SWS\_StbM\_00178]** dIf EthIfGlobalTimeSupport is set to TRUE for a Synchronized Time Base, then the StbM shall get the current value of the [Virtual Local](#page-18-1) [Time](#page-18-1) from the freerunning HW counter of the corresponding Ethernet Controller via

If EthIf\_GetCurrentTimeTuple returns either ETH\_UNCERTAIN or ETH\_INVALID for member timeQuality of parameter currentTimeTuplePtr, the StbM shall ignore the time value timestampClockValue returned by EthIf\_GetCurrentTime-

<span id="page-35-2"></span>**[SWS\_StbM\_00539]** dIf CanIfGlobalTimeSupport is set to TRUE for a Synchronized Time Base, then the StbM shall derive the current value of the Virtual Local Time (see [StbM\\_VirtualLocalTimeType](#page-181-4)) from the freerunning HW counter from

If CanIf\_GetCurrentTime returns E\_NOT\_OK, the time value returned by CanIf\_-

**Note:** If CanIf\_GetCurrentTime or EthIf\_GetCurrentTimeTuple fail, this means the corresponding Virtual Local Time is not available. Hence, related Time Bases cannot be interpolated anymore (unless a Fallback [Virtual Local Time](#page-18-1) is configured and available). APIs for Time Bases, which depend on that Virtual Local

**Note:** EthIfGlobalTimeSupport and CanIfGlobalTimeSupport may be referenced via [StbMLocalTimeHardware](#page-224-1), if set to EthTSynGlobalTimeDomain or

<span id="page-35-1"></span>**[SWS\_StbM\_00437]** d[StbM\\_GetCurrentVirtualLocalTime](#page-121-4) shall return the value

For Offset Time Bases the Primary [Virtual Local Time](#page-18-1) of the referenced Syn-

If the [Virtual Local Time](#page-18-1) could not be determined (e.g., the underlying hardware counter has not been activated yet), then [StbM\\_GetCurrentVirtualLocalTime](#page-121-4)

**Note:** [StbM\\_GetCurrentVirtualLocalTime](#page-121-4) is called by the Timesync modules

**Note:** For Offset Time Bases all instances of TVSync, TVStart, TVStop, ... refer to the

36 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

the corresponding CAN Controller via CanIf\_GetCurrentTime.

GetCurrentTime shall be ignored.c*[\(RS\\_TS\\_20070,](#page-27-0) [RS\\_TS\\_00008\)](#page-23-2)*

of the Primary [Virtual Local Time](#page-18-1) of the associated Time Base.

shall return E\_NOT\_OK.c*[\(RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00033\)](#page-25-1)*

Local Virtual Time of the underlying Synchronized Time Base.

count overflows of the HW reference clock.

EthIf\_GetCurrentTimeTuple.

Time, would return E\_NOT\_OK.

CanTSynGlobalTimeDomain, respectively.

chronized Time Base shall be returned.

with an established protection against interruptions.

Tuple.c*[\(RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00002\)](#page-23-1)*

The StbM optionally supports a Fallback [Virtual Local Time](#page-18-1). Like a Primary [Virtual Local Time](#page-18-1) a Fallback [Virtual Local Time](#page-18-1) is derived from a hardware reference clock, i.e., from an Os counter, a GPT counter, an Ethernet free running counter or any other hardware reference clock, if available. The Fallback [Virtual](#page-18-1) [Local Time](#page-18-1) is configured by the configuration container [StbMFallbackTimeClock](#page-228-1)

• Monitoring the progression of the [Local Instance of the Global Time](#page-16-1) (refer to [7.17.3](#page-104-1) ["Monitoring the progression of the Local Instance of Global Time"](#page-104-1))

• and Time extrapolation when the Primary [Virtual Local Time](#page-18-1) is absent (refer to [7.3.3](#page-42-0) ["Handling the Local Instance of the Global Time in absence of Primary](#page-42-0)

For Time Validation (safe time use case) the integrator must ensure that the clock source for [Virtual Local Time](#page-18-1) and Fallback [Virtual Local Time](#page-18-1) are not only

<span id="page-36-4"></span>**[SWS\_StbM\_00593]**{DRAFT} dIf [StbMFallbackTimeClock](#page-228-1) is configured, then the StbM shall provide a Fallback [Virtual Local Time](#page-18-1).c*[\(RS\\_TS\\_00041,](#page-27-1) [RS\\_TS\\_-](#page-27-2)*

**Note:** For configuration of [StbMFallbackTimeClock](#page-228-1) also refer to

<span id="page-36-1"></span>**[SWS\_StbM\_00589]**{DRAFT} dIf [StbMFallbackTimeHardware](#page-229-0) references a Gpt Channel as Fallback [Virtual Local Time](#page-18-1) source for a Synchronized Time Base, the StbM shall derive this Fallback [Virtual Local Time](#page-18-1) from the value of the corresponding GPT timer. The elapsed timer value shall be read via Gpt\_GetTimeE-

<span id="page-36-2"></span>**[SWS\_StbM\_00590]**{DRAFT} dThe StbM shall use the factor ([StbMFallbackTime-](#page-228-2)[ClockPrescaler](#page-228-2) / [StbMFallbackTimeClockFrequency](#page-228-3)) to convert the time of its local hardware reference clock to the actual time of the Fallback [Virtual Lo](#page-18-1)[cal Time](#page-18-1) (refer to [StbM\\_VirtualLocalTimeType](#page-181-4), if the Fallback [Virtual Lo](#page-18-1)[cal Time](#page-18-1) is derived from a GPT or OsCounter (refer to [StbMFallbackTimeHard-](#page-229-0)

**Rationale:** A tick duration of the hardware reference clock does not necessarily have

<span id="page-36-3"></span>**[SWS\_StbM\_00591]**{DRAFT} dIf the range of the corresponding HW reference counter is less than that of the Fallback [Virtual Local Time](#page-18-1) (refer to [StbM\\_VirtualLo](#page-181-4)[calTimeType](#page-181-4)) the StbM shall extend the range accordingly.c*[\(RS\\_TS\\_00041,](#page-27-1) [RS\\_-](#page-27-2)*

37 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

to match the resolution of the Fallback [Virtual Local Time](#page-18-1).

<span id="page-36-0"></span>**7.2.2 Fallback Virtual Local Time**

which is referenced by the Time Bases.

[Virtual Local Time"](#page-42-0)).

[\[SWS\\_StbM\\_CONSTR\\_00004\]](#page-246-1).

lapsed.c*[\(RS\\_TS\\_00041,](#page-27-1) [RS\\_TS\\_00042\)](#page-27-2)*

[ware](#page-229-0))c*[\(RS\\_TS\\_00041,](#page-27-1) [RS\\_TS\\_00042\)](#page-27-2)*

different but independent.

*[00042\)](#page-27-2)*

*[TS\\_00042\)](#page-27-2)*

The Fallback [Virtual Local Time](#page-18-1) supports 2 use cases,

**Note:** Depending on the HW reference clock one way of extending the range is to

<span id="page-37-1"></span>**[SWS\_StbM\_00592]**{DRAFT} dIf EthIfGlobalTimeSupport is set to TRUE for a Synchronized Time Base, then the StbM shall derive the current value of the Fallback [Virtual Local Time](#page-18-1) from the freerunning HW counter from the corresponding Eth-

If EthIf\_GetCurrentTimeTuple returns either ETH\_UNCERTAIN or ETH\_INVALID for member timeQuality of parameter currentTimeTuplePtr, then the StbM shall ignore the time value timestampClockValue returned by EthIf\_GetCur-

<span id="page-37-2"></span>**[SWS\_StbM\_00594]**{DRAFT} dIf CanIfGlobalTimeSupport is set to TRUE for a Synchronized Time Base, then the StbM shall derive the current value of the Fallback [Virtual Local Time](#page-18-1) from the freerunning HW counter from the correspond-

If CanIf\_GetCurrentTime returns E\_NOT\_OK, the time value returned by CanIf\_-

**Note:** EthIfGlobalTimeSupport and CanIfGlobalTimeSupport may be referenced via [StbMFallbackTimeHardware](#page-229-0), if set to EthTSynGlobalTimeDomain or

**Note:** If CanIf\_GetCurrentTime or EthIf\_GetCurrentTime fail, this means the corresponding Fallback [Virtual Local Time](#page-18-1) is not available. Hence, related Time Bases cannot be interpolated anymore and APIs for Time Bases, which depend on

<span id="page-37-3"></span>**[SWS\_StbM\_00595]**{DRAFT} dFor Synchronized Time Bases [StbM\\_GetFallback-](#page-122-6)[VirtualLocalTime](#page-122-6) shall return the value of the Fallback [Virtual Local Time](#page-18-1) of

For Offset Time Bases [StbM\\_GetFallbackVirtualLocalTime](#page-122-6) shall return the value the Fallback [Virtual Local Time](#page-18-1) of the underlying Synchronized Time Base.

If the Fallback [Virtual Local Time](#page-18-1) could not be determined (e.g., the underlying hardware counter has not been activated yet), [StbM\\_GetFallbackVirtualLocal-](#page-122-6)

The Synchronized Time-Base Manager has to progress the [Local Instance of](#page-16-1) [the Global Time](#page-16-1) (TL) of a Synchronized or Pure Local Time Base between the

• from the Timesync Modules (for a Time Slave of a Synchronized Time Base)

• or from the application (for a Global Time Master or a Pure Local Time Base)

38 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

GetCurrentTime shall be ignored.c*[\(RS\\_TS\\_00041,](#page-27-1) [RS\\_TS\\_00042\)](#page-27-2)*

that Fallback [Virtual Local Time](#page-18-1), would return E\_NOT\_OK.

[Time](#page-122-6) shall return E\_NOT\_OK.c*[\(RS\\_TS\\_00041,](#page-27-1) [RS\\_TS\\_00042\)](#page-27-2)*

<span id="page-37-0"></span>**7.3 Local Instance of the Global Time**

count overflows of the HW reference clock.

ernet Controller via EthIf\_GetCurrentTimeTuple.

rentTimeTuple.c*[\(RS\\_TS\\_00041,](#page-27-1) [RS\\_TS\\_00042\)](#page-27-2)*

ing CAN Controller via CanIf\_GetCurrentTime.

CanTSynGlobalTimeDomain, respectively.

the associated Time Base.

updates

• by SW calculation based on a free-running HW Clock (refer to chapter [7.3.1](#page-38-0) ["](#page-38-0) [Progressing the Local Instance of the Global Time by a free-running HW clock"](#page-38-0)).

• or by a [Disciplined HW Clock](#page-16-3), which is adjustable in rate and offset (refer to chapter [7.3.2](#page-41-0) ["Progressing the Local Instance of the Global Time by a disciplined](#page-41-0)

<span id="page-38-0"></span>**7.3.1 Progressing the Local Instance of the Global Time by a free-running HW**

This chapter specifies how progression of the [Local Instance of the Global](#page-16-1)

The StbM derives TL from a on a free-running HW clock by doing a rate correction in

• the Primary [Virtual Local Time](#page-18-1) TVPrimary is available (i.e., [StbM\\_GetCur-](#page-121-4)

• and a [Disciplined HW Clock](#page-16-3) is not supported (i.e., [StbMDisciplined-](#page-227-1)

T L = T LMain + r ∗ (T VP rimary − T VMain) (7.1)

then StbM shall calculate [Local Instance of the Global Time](#page-16-1) (TL) of the Time Base, based on the [Main Time Tuple](#page-16-4) and the [Applied Rate](#page-16-8) according to:

[\[SWS\\_StbM\\_00355\]](#page-38-1) applies to Synchronized as well as to Offset Time Bases. However, for Offset Time Bases the offset value does not really progress but remains mostly constant, i.e., for an Offset Time Base TL and TLMain refer to the offset values of the Offset Time Base respectively, not to the corresponding absolute values of the Offset

As a consequence for an Offset Time Base rrc (referred to as rorc) is close 0 whereas for Synchronized and Pure Local Time Bases rrc is close to 1. Since a offset correction by rate adaptation is not specified for Offset Time Bases roc is 0 for Offset Time Bases.

39 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Time Base (i.e., Offset value + value of underlying Synchronized Time Base).

The type of progression can be configured per Time Base.

[Time](#page-16-1) (TL) is done based on a free-running HW clock.

[rentVirtualLocalTime](#page-121-4) returns E\_OK)

SW according to [\[SWS\\_StbM\\_00355\]](#page-38-1).

[Clock](#page-227-1) is not configured),

<span id="page-38-1"></span>**[SWS\_StbM\_00355]** dFor a Time Base if

Progression of TL can be done

[HW clock"](#page-41-0))

**clock**

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

It is obvious that the precision of the extrapolation by the StbM in [\[SWS\\_StbM\\_00355\]](#page-38-1) depends on rounding effects and the granularity of the HW counters from which the

In addition, the precision of a Time Base depends on the handling of the [Main Time](#page-16-4)

• for a Time Slave or Time Gateway: how is it received and processed by the Timesync Modules and how it was transmitted by the Timesync Modules of the

The [Main Time Tuple](#page-16-4) is managed by the StbM. Each time TLMain is updated, TVMain

• a [Disciplined HW Clock](#page-16-3) is not supported (i.e., [StbMDisciplinedClock](#page-227-1) is

• or a Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallbackTime-](#page-228-1)

**–** a new Global Time or a new Rate Correction value is set by the application

**–** or a Time Base gets cloned from another Time Base (see

**–** a new valid [Rx Time Tuple](#page-17-5) is obtained from a Timesync Module (refer [\[SWS\\_StbM\\_00440\]](#page-71-1), [\[SWS\\_StbM\\_00588\]](#page-70-2), [\[SWS\\_StbM\\_00400\]](#page-71-0) or

**–** or the [Offset Correction by Rate Adaption](#page-17-8) interval has elapsed

then the StbM shall update the [Main Time Tuple](#page-16-4) for the Time Base.c*[\(RS\\_TS\\_-](#page-23-2)*

If there has been no update for more than 3s, the StbM may also update the [Main](#page-16-4) [Time Tuple](#page-16-4). The 3s interval is derived from the value range of 32 bit results (e.g., when calculating the Virtual Local Time difference, i.e., 4.29 sec) with some safety margin. This is to prevent too frequent updates of the [Main Time Tuple](#page-16-4), which

40 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-39-0"></span>**7.3.1.1 Main Time Tuple**

[Tuple](#page-16-4) [TLMain, TVMain], i.e.,

Global Time Master

not configured)

when

[Clock](#page-228-1) is configured),

• for a Global Time Master

• or for a Time Slave

*[00008,](#page-23-2) [RS\\_TS\\_00002\)](#page-23-1)*

(refer [\[SWS\\_StbM\\_00342\]](#page-47-1))

[\[SWS\\_StbM\\_00534\]](#page-80-0))

[\[SWS\\_StbM\\_00356\]](#page-72-1))

(see [\[SWS\\_StbM\\_00353\]](#page-73-0)),

would lead to accumulation of rounding errors.

has to be updated as well and vice versa.

<span id="page-39-1"></span>**[SWS\_StbM\_00433]** dIf for a Time Base

Primary [Virtual Local Time](#page-18-1) (TVPrimary) is derived.

• when and how is it interpolated by the StbM

If requesting a Global Time by the application would always lead to an update of the Main Tuple, the high frequency of those requests would influence the precision due to the aforementioned rounding effects as well. It is therefore necessary to ensure that

• every time a Global Time value is requested by [StbM\\_GetCurrentTime](#page-119-4)

<span id="page-40-1"></span>**[SWS\_StbM\_00600]**{DRAFT} dIf a Fallback [Virtual Local Time](#page-18-1) is enabled (i.e., [StbMFallbackTimeClock](#page-228-1) is configured), then the StbM shall extend the Main Time

**Note:** The StbM maintains the [Main Time Triple](#page-16-9) and derives the [Main Time](#page-16-4) [Tuple](#page-16-4) from the [Main Time Triple](#page-16-9) when needed by reading only the relevant mem-

<span id="page-40-3"></span>**[SWS\_StbM\_00602]**{DRAFT} dWhen StbM updates the [Main Time Tuple](#page-16-4) (refer to [\[SWS\\_StbM\\_00433\]](#page-39-1)), then the StbM shall **immediately** update the Fallback [Virtual](#page-18-1) [Local Time](#page-18-1) of the [Main Time Triple](#page-16-9) (TVFallback\_Main) by the current value of the

If Fallback [Virtual Local Time](#page-18-1) could not be determined (e.g., the underlying hardware counter has not been activated yet), when the [Main Time Triple](#page-16-9) is updated, then the StbM shall set the Fallback [Virtual Local Time](#page-18-1) of the [Main Time](#page-16-9)

**Note:** "immediately" means that the values of the [Main Time Tuple](#page-16-4) and the Fallback [Virtual Local Time](#page-18-1) are sampled at the very same point in time. Ideally, this is done in an atomic, i.e., a non-interruptable sequence. However, since the Fallback [Virtual Local Time](#page-18-1) is first of all used for plausibility checks and a [hold-over](#page-16-7) scenario, timing constraints for sampling the Fallback [Virtual Local Time](#page-18-1) are not

**Note:** A [Virtual Local Time](#page-18-1) of zero is a reasonable choice for "stuck" or unavailable counters, because no [Virtual Local Time](#page-18-1) should ever return zero in a

<span id="page-40-2"></span>**[SWS\_StbM\_00601]**{DRAFT} dIf Primary [Virtual Local Time](#page-18-1) could not be determined (e.g., the underlying hardware counter has not been activated yet), when the [Main Time Triple](#page-16-9) is updated then the StbM shall set the Primary [Virtual Local](#page-18-1)

41 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[Time](#page-18-1) of the [Main Time Tuple](#page-16-4) (TVMain) to 0.c*[\(RS\\_TS\\_00041,](#page-27-1) [RS\\_TS\\_00042\)](#page-27-2)*

[Triple](#page-16-9) (TVFallback\_Main) to 0.c*[\(RS\\_TS\\_00041,](#page-27-1) [RS\\_TS\\_00042\)](#page-27-2)*

Tuple to a [Main Time Triple](#page-16-9) (TLMain, TVMain, TVFallback\_Main)c*[\(RS\\_TS\\_00041\)](#page-27-1)*

updates of the [Main Time Tuple](#page-16-4) don't happen unnecessarily often.

So, the [Main Time Tuple](#page-16-4) should not be updated:

<span id="page-40-0"></span>**7.3.1.2 Main Time Triple**

bers of the [Main Time Triple](#page-16-9).

Fallback [Virtual Local Time](#page-18-1).

as tight as for the [Main Time Tuple](#page-16-4) itself.

reasonable set-up.

• on every invocation of [StbM\\_MainFunction](#page-150-8)

<span id="page-41-0"></span>**7.3.2 Progressing the Local Instance of the Global Time by a disciplined HW**

This chapter specifies progression of the [Local Instance of the Global Time](#page-16-1) (TL) if supported by a [Disciplined HW Clock](#page-16-3), i.e., a HW clock that is incremented

A [Disciplined HW Clock](#page-16-3) is currently only supported for Synchronized and Pure

The StbM will use the following 2 APIs to adjust the value of the [Disciplined HW](#page-16-3)

[UpdateGlobalTime](#page-124-6) are being called [\[SWS\\_StbM\\_00579\]](#page-47-2)

correcting smaller offsets according to [\[SWS\\_StbM\\_00586\]](#page-74-0))

**–** on Global Time Master side after a reset of the ECU when restoring the time

**–** or on Global Time Master side when [StbM\\_SetGlobalTime](#page-123-5) or [StbM\\_-](#page-124-6)

∗ after receiving a new [Rx Time Tuple](#page-17-5) (TGRx) via [StbM\\_BusSetGlob-](#page-128-2)

∗ or when the adaption interval for Offset Correction by Rate Adaption has

**–** or on Global Time Master side when [StbM\\_SetRateCorrection](#page-130-6) is being

The StbM will use following 2 APIs to read the value of the [Disciplined HW Clock](#page-16-3)

• EthIf\_GetPhcTime to derive the current [Local Instance of the](#page-16-1)

• EthIf\_GetCurrentTimeTuple to derive the current Time Tuple [TL, TV], i.e., the current Local Instance of the Global Time (TL) and the correlated / cross-

• a [Disciplined HW Clock](#page-16-3) is supported ([StbMDisciplinedClock](#page-227-1) is config-

42 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

EthTSynGlobalTimeDomain ->EthIfClkUnit)

**–** for deriving the [Virtual Local Time](#page-18-1) ([StbMLocalTimeHardware](#page-224-1)->

• EthIf\_SetPhcCorrection for smoothly adapting the rate of the HW clock and

by the underlying hardware and which can be adjusted in offset and rate.

• EthIf\_SetPhcTime for setting the absolute value, e.g.,

from NvM [\[SWS\\_StbM\\_00578\]](#page-60-1)

Local Time Bases which reference an underlying Ethernet HW clock (PHC).

**clock**

[Clock](#page-16-3) while it is progressing:

**–** on Time Slave side

[alTime](#page-128-2)

elapsed

called.

[Global Time](#page-16-1) (TL)

<span id="page-41-1"></span>**[SWS\_StbM\_00574]**{DRAFT} dIf

timestamped [Virtual Local Time](#page-18-1) (TV)

• and StbM uses the same HW clock unit for

while it is progressing:

ured),

**–** and for deriving and the [Local Instance of the Global Time](#page-16-1) ([Stb-](#page-227-2)[MDisciplinedClockHardwareRef](#page-227-2) ->EthTSynGlobalTimeDomain->

then StbM shall derive the current Time Tuple [TL, TV] by calling EthIf\_GetCur-

• to read the [Local Instance of the Global Time](#page-16-1) (TL) from the member

• and to read the [Virtual Local Time](#page-18-1) (TV) from the member timestamp-

• a [Disciplined HW Clock](#page-16-3) is supported ([StbMDisciplinedClock](#page-227-1) is config-

**–** for deriving the [Virtual Local Time](#page-18-1) ([StbMLocalTimeHardware](#page-224-1)->

**–** and for deriving and the [Local Instance of the Global Time](#page-16-1) ([Stb-](#page-227-2)[MDisciplinedClockHardwareRef](#page-227-2) ->EthTSynGlobalTimeDomain->

• EthIf\_GetPhcTime to retrieve the Global Time of the Tuple (TL) from the pa-

• and [StbM\\_GetCurrentVirtualLocalTime](#page-121-4) to retrieve the [Virtual Local](#page-18-1)

The sequence of the 2 calls, [StbM\\_GetCurrentVirtualLocalTime](#page-121-4) and EthIf\_-

<span id="page-42-0"></span>**7.3.3 Handling the Local Instance of the Global Time in absence of Primary**

If the **Primary** [Virtual Local Time](#page-18-1) is available, the [Local Instance of the](#page-16-1) [Global Time](#page-16-1) of a Time Base will be derived based on the Primary [Virtual Local](#page-18-1)

If the Primary [Virtual Local Time](#page-18-1) of a Time Base fails, the StbM can still extrapolate the [Local Instance of the Global Time](#page-16-1) of the Time Base using a **[F](#page-18-1)allback** [Virtual Local Time](#page-18-1), if configured for the Time Base. The Fallback

43 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[Time](#page-18-1) of that Time Base (refer to chapter [7.2.1](#page-34-1) ["Primary Virtual Local Time"](#page-34-1)).

of parameter currentTimeTuplePtrc*[\(RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00002\)](#page-23-1)*

EthTSynGlobalTimeDomain ->EthIfClkUnit)

then StbM shall derive the current Time Tuple [TL, TV] by consecutive calls to

GetPhcTime, shall not be interrupted.c*[\(RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00002\)](#page-23-1)*

• and StbM does not use the same HW clock unit for

EthIfClkUnit),

disciplinedClockValue

rentTimeTuple

ured),

ClockValue

<span id="page-42-1"></span>**[SWS\_StbM\_00575]**{DRAFT} dIf

EthIfClkUnit),

rameter timeStampPtr

[Time](#page-18-1) of the Tuple (TV).

**Virtual Local Time**

[Virtual Local Time](#page-18-1) provides a [hold-over](#page-16-7) capability for extrapolating the [Lo-](#page-16-1)

"Locally" means, that the value of the [Local Instance of the Global Time](#page-16-1) is only provided to the local application upon request, but is not distributed on the network. This is because the Timesync modules currently still call the [StbM\\_GetCurrentVir](#page-121-4)[tualLocalTime](#page-121-4). Since that call will return E\_NOT\_OK, when the Primary [Virtual](#page-18-1) [Local Time](#page-18-1) is not available, the Timesync module cannot properly process any trans-

[Figure](#page-43-1) [7.3](#page-43-1) illustrates how the [Local Instance of the Global Time](#page-16-1) of a Time Base is derived, if the Primary [Virtual Local Time](#page-18-1) fails and afterwards recovers

<span id="page-43-1"></span>**Figure 7.3: Temporary Outage Of Primary Virtual Local Time**

• the Primary [Virtual Local Time](#page-18-1) is not available (i.e., [StbM\\_GetCur-](#page-121-4)

• and the Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallback-](#page-228-1)

• and the Fallback [Virtual Local Time](#page-18-1) is available (refer to

44 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-43-0"></span>**[SWS\_StbM\_00606]**{DRAFT} dFor a Synchronized or Pure Local Time Base if

[rentVirtualLocalTime](#page-121-4) returns E\_NOT\_OK)

[TimeClock](#page-228-1) is configured)

[\[SWS\\_StbM\\_00595\]](#page-37-3)),

[cal Instance of the Global Time](#page-16-1) locally.

mit or receive request.

from an outage.

<span id="page-44-3"></span>T L = T LMain + (T VF allback − T VF allback\_Main) (7.2)

then the StbM shall calculate [Local Instance of the Global Time](#page-16-1) (TL) of the Time Base based on the [Main Time Triple](#page-16-9) without applying rate correction accord-

**Rationale:** Extrapolation with the Fallback [Virtual Local Time](#page-18-1) currently does not support [Rate Correction](#page-17-1) to keep things simpler, because no [Rate Correction](#page-17-1) needs to be measured and calculated (refer to chapter [7.12](#page-62-0) ["Time Correction"](#page-62-0)). For plausibility checks and [hold-over](#page-16-7) operation such a simplified method is considered

• the Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallbackTime-](#page-228-1)

when the StbM is required to retrieve the [Virtual Local Time](#page-18-1), then the StbM shall set the timeBaseStatus bit [FALLBACK\\_TIME\\_EXTRAPOLATION](#page-179-2) of the Time Basec

• the Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallbackTime-](#page-228-1)

• and the Primary [Virtual Local Time](#page-18-1) has become available again (e.g. after

when the StbM has updated the [Main Time Triple](#page-16-9) (refer to [\[SWS\\_StbM\\_00433\]](#page-39-1)),

• shall resume the extrapolation of the Time Base based on the Primary [Virtual](#page-18-1)

• and reset the timeBaseStatus bit [FALLBACK\\_TIME\\_EXTRAPOLATION](#page-179-2) of the

• the Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallbackTime-](#page-228-1)

45 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-44-1"></span>**[SWS\_StbM\_00609]**{DRAFT} dFor a Time Slave of a Synchronized Time Base if

<span id="page-44-2"></span>**[SWS\_StbM\_00611]**{DRAFT} dFor a Synchronized or Pure Local Time Base if

<span id="page-44-0"></span>**[SWS\_StbM\_00607]**{DRAFT} dFor a Synchronized or Pure Local Time Base if

• and the Primary [Virtual Local Time](#page-18-1) is not available

• and the Fallback [Virtual Local Time](#page-18-1) is available,

• and the Fallback [Virtual Local Time](#page-18-1) is available,

ing to the following formula:

[Clock](#page-228-1) is configured)

[Clock](#page-228-1) is configured)

c*[\(RS\\_TS\\_00040\)](#page-27-3)*

good enough.

*[\(RS\\_TS\\_00042\)](#page-27-2)*

an outage)

[Local Time](#page-18-1)

Time Base

[Clock](#page-228-1) is configured)

c*[\(RS\\_TS\\_00043\)](#page-27-4)*

then the StbM

• and the Primary [Virtual Local Time](#page-18-1) has become available again (e.g. after

when [StbM\\_BusSetGlobalTime](#page-128-2) is called, then the StbM shall derive the [SyncLo-](#page-17-6)

**Rationale:** The [SyncLocal Time Tuple](#page-17-6) is required to be calculated for Time Leap detection. It is calculated before the [Main Time Tuple](#page-16-4) because if [Offset Cor](#page-17-8)[rection by Rate Adaption](#page-17-8) is enabled the new [Main Time Tuple](#page-16-4) depends on

**Note:** Time leaps are expected after a recovery of the Primary [Virtual Local](#page-18-1)

• the Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallbackTime-](#page-228-1)

• and the Fallback [Virtual Local Time](#page-18-1) has become available again (e.g. after

when the [Virtual Local Time](#page-18-1) is to be derived, then the StbM shall resume the fallback extrapolation of the [Local Instance of the Global Time](#page-16-1) of the Time

<span id="page-45-1"></span>**[SWS\_StbM\_00180]** dAfter initialization the StbM shall maintain the Local Time of each Time Base autonomously via a hardware reference clock (referenced by [StbMLocal-](#page-224-2)

**Note:** While no Global Time Base value has yet been set/received ([GLOBAL\\_TIME\\_-](#page-178-2) [BASE](#page-178-2) bit is not yet set), the StbM shall maintain the Local Time of each Time Base (i.e., progress the time) starting at the value restored from [NvM](#page-15-4) or at value 0 (depending on

46 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[Time](#page-18-1) as the [SyncLocal Time Tuple](#page-17-6) is calculated in [\[SWS\\_StbM\\_00609\]](#page-44-1)

<span id="page-45-2"></span>**[SWS\_StbM\_00610]**{DRAFT} dFor a Synchronized or Pure Local Time Base if

• based on a TLMain which has not been updated for longer time

• and the Primary [Virtual Local Time](#page-18-1) is not available

Base according to [\[SWS\\_StbM\\_00606\]](#page-43-0).c*[\(RS\\_TS\\_00043\)](#page-27-4)*

• and the Fallback [Virtual Local Time](#page-18-1) is available,

before the [Main Time Triple](#page-16-9) is updated.c*[\(RS\\_TS\\_00043\)](#page-27-4)*

the [SyncLocal Time Tuple](#page-17-6) (refer to chapter [7.12.2\)](#page-69-0).

• calculate TLSync according to [Equation](#page-44-3) [7.2](#page-44-3)

an outage)

[cal Time Tuple](#page-17-6) as follows:

• and set TVSync to TVPrimary

• and without rate correction.

[Clock](#page-228-1) is configured)

<span id="page-45-0"></span>**7.4 Synchronized Time Bases**

[TimeClock](#page-224-2)).c*[\(RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00002\)](#page-23-1)*

setting of [StbMStoreTimebaseNonVolatile](#page-214-0)).

an outage),

**Note:** Progressing the time means that the Virtual Local Time as part of the Main Time Tuple needs to be retrieved once the Global Time part of the Main Time Tuple was

• or Fallback [Virtual Local Time](#page-18-1) is available (i.e., [StbMFallbackTime-](#page-228-1)

• and Fallback [Virtual Local Time](#page-18-1) is not configured (i.e., [StbMFallback-](#page-228-1)

then [StbM\\_GetCurrentTime](#page-119-4) shall return E\_NOT\_OK.c*[\(RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_-](#page-23-3)*

<span id="page-46-2"></span>**[SWS\_StbM\_00436]** dFor Synchronized Time Bases if the Primary [Virtual Local](#page-18-1)

• and TL set to the corresponding [Local Instance of the Global Time](#page-16-1)

• and Fallback [Virtual Local Time](#page-18-1) is configured (i.e., [StbMFallbackTime-](#page-228-1)

• and TL set to the corresponding Fallback [Local Instance of the Global](#page-16-1)

47 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[Time](#page-18-1) is available then StbM shall set the current Time Tuple [TL, TV] with

either set to 0 or to the value restored from [NvM](#page-15-4).

[Clock](#page-228-1) is configured) and valid

then [StbM\\_GetCurrentTime](#page-119-4) shall return

• and the current Time Tuple [TL; TV],

c*[\(RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00014\)](#page-24-2)*

[TimeClock](#page-228-1) is configured) or not valid

<span id="page-46-1"></span>**[SWS\_StbM\_00434]** dFor Synchronized Time Bases if

• TV set to the Primary [Virtual Local Time](#page-18-1)

<span id="page-46-3"></span>**[SWS\_StbM\_00608]**{DRAFT} dFor Synchronized Time Bases If

• the Primary [Virtual Local Time](#page-18-1) is not available

• and the Fallback [Virtual Local Time](#page-18-1) is available,

then the StbM shall set the current Time Tuple [TL, TV] with

[Time](#page-16-1) calculated according to [\[SWS\\_StbM\\_00606\]](#page-43-0)

• TV set to the Fallback [Virtual Local Time](#page-18-1),

c*[\(RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00014\)](#page-24-2)*

• the Primary [Virtual Local Time](#page-18-1) is not available,

• E\_OK.

• and the User Data.

*[00006,](#page-23-3) [RS\\_TS\\_00014\)](#page-24-2)*

[Clock](#page-228-1) is configured)

<span id="page-46-0"></span>**[SWS\_StbM\_00173]** dFor Synchronized Time Bases if

• the Primary [Virtual Local Time](#page-18-1) is available and valid,

• and the current status of the Time Base timeBaseStatus,

<span id="page-47-1"></span>**[SWS\_StbM\_00342]** dFor a Global Time Master of a Synchronized Time Bases,

when [StbM\\_SetGlobalTime](#page-123-5) or [StbM\\_UpdateGlobalTime](#page-124-6) is called,

[StbM\\_UpdateGlobalTime](#page-124-6), respectively

or [StbM\\_UpdateGlobalTime](#page-124-6) with locked interrupts.

if a [Disciplined HW Clock](#page-16-3) is not supported (i.e., [StbMDisciplinedClock](#page-227-1) is not

then the StbM shall update the [Main Time Tuple](#page-16-4) [TLMain, TVMain] of the correspond-

• TLMain to the value of the parameter [timeStamp](#page-123-6) of [StbM\\_SetGlobalTime](#page-123-5) or

• and TVMain to the value of the Primary [Virtual Local Time](#page-18-1) as sampled **immediately** after entering [StbM\\_SetGlobalTime](#page-123-5) or [StbM\\_UpdateGlobal-](#page-124-6)

**Note:** Sampling the Virtual Local Time **immediately** after entering [StbM\\_SetGlob](#page-123-5)[alTime](#page-123-5) or [StbM\\_UpdateGlobalTime](#page-124-6) improves the precision. In order to further improve precision it may be beneficial for applications to call [StbM\\_SetGlobalTime](#page-123-5)

<span id="page-47-2"></span>**[SWS\_StbM\_00579]**{DRAFT} dFor a Global Time Master of a Synchronized Time

if a [Disciplined HW Clock](#page-16-3) is supported ([StbMDisciplinedClock](#page-227-1) is config-

then the StbM shall adjust the value of the [Disciplined HW Clock](#page-16-3) to the value as set by parameter [timeStamp](#page-123-6) of [StbM\\_SetGlobalTime](#page-123-5) or [StbM\\_UpdateGlobal-](#page-124-6)

StbM shall set parameter timeStampPtr of EthIf\_SetPhcTime to the value of [timeStamp](#page-123-6) of [StbM\\_SetGlobalTime](#page-123-5) or [StbM\\_UpdateGlobalTime](#page-124-6), respectively

<span id="page-47-3"></span>**[SWS\_StbM\_00516]** dFor a Time Master of a Synchronized Time Base on invocation of [StbM\\_SetBusProtocolParam](#page-145-6), the StbM shall forward the values provided in ar-

48 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

when [StbM\\_SetGlobalTime](#page-123-5) or [StbM\\_UpdateGlobalTime](#page-124-6) is called,

gument [protocolParam](#page-145-7) by calling EthTSyn\_SetProtocolParam.

c*[\(RS\\_TS\\_00043\)](#page-27-4)*

configured),

StbM shall set

Bases,

ured),

If

<span id="page-47-0"></span>**7.4.1 Global Time Master**

ing Synchronized Time Base.

[Time](#page-124-6), respectively

c*[\(RS\\_TS\\_00010,](#page-24-3) [RS\\_TS\\_00002\)](#page-23-1)*

[Time](#page-124-6) by calling EthIf\_SetPhcTime.

.c*[\(RS\\_TS\\_00010,](#page-24-3) [RS\\_TS\\_00002\)](#page-23-1)*

• the corresponding Time Base is not mapped to Ethernet or

[StbM\\_SetBusProtocolParam](#page-145-6) shall return E\_NOT\_OK.c*[\(RS\\_TS\\_20069\)](#page-27-5)*

[TIMESYNC\\_ETHERNET](#page-196-5)

Timesync message is received from a Time Master.

<span id="page-48-0"></span>**7.4.2 Time Slave**

• member [protocolType](#page-196-4) of argument [protocolParam](#page-145-7) is not set to [STBM\\_-](#page-196-5)

[Figure](#page-48-1) [7.4](#page-48-1) illustrates the steps to update a Synchronized Time Base, when a new

<span id="page-48-1"></span>**Figure 7.4: Rx Time Tuple Processing Overview**

Once a new Time Tuple (denoted as [Rx Time Tuple](#page-17-5) [TGRx, TVRx]) is derived by the Timesync Module, the Timesync Module forwards this Time Tuple via [StbM\\_-](#page-128-2)

The following steps are also illustrated in the sequence diagrams [Figure](#page-202-1) [9.5](#page-202-1) and [Figure](#page-203-0) [9.6.](#page-203-0) Upon invocation of [StbM\\_BusSetGlobalTime](#page-128-2), the StbM records the current value of the [Virtual Local Time](#page-18-1) as TVSync and calculates two new Time Tuples:

• the [SyncLocal Time Tuple](#page-17-6) [TLSync, TVSync] which is the Time Tuple at that point in time (TVSync). The [SyncLocal Time Tuple](#page-17-6) does not consider the current update of the [Rx Time Tuple](#page-17-5) [TGRx, TVRx] (refer to chapter [7.4.2.1](#page-49-0) ["](#page-49-0)

49 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[BusSetGlobalTime](#page-128-2) to the StbM for further processing.

[Calculation of the SyncLocal Time Tuple"](#page-49-0)).

Hence, the [SyncLocal Time Tuple](#page-17-6) is a **prediction of the Global Time** by the StbM at TVSync **based on 'previous' update of the Global Time** TGRx received

from the Global Time Master and the calculated rate and offset correction.

[Tuple"](#page-50-0)).

TVURx].

<span id="page-49-0"></span>**7.4.2.1 Calculation of the SyncLocal Time Tuple**

<span id="page-49-1"></span>**[SWS\_StbM\_00438]** dFor a Synchronized Time Base

then the StbM derive the [SyncLocal Time Tuple](#page-17-6) [TLSync, TVSync]

• and calculating TLSync according to [\[SWS\\_StbM\\_00355\]](#page-38-1).

<span id="page-49-2"></span>**[SWS\_StbM\_00573]**{DRAFT} dFor a Synchronized Time Base,

[Global Time](#page-16-1) (i.e., container [StbMDisciplinedClock](#page-227-1) is configured),

[\[SWS\\_StbM\\_00575\]](#page-42-1)), respectivelyc*[\(RS\\_TS\\_00007,](#page-23-5) [RS\\_TS\\_00009\)](#page-23-6)*

when [StbM\\_BusSetGlobalTime](#page-128-2) is called,

when [StbM\\_BusSetGlobalTime](#page-128-2) is called,

c*[\(RS\\_TS\\_00007,](#page-23-5) [RS\\_TS\\_00009\)](#page-23-6)*

ter.

• the [Updated Rx Time Tuple](#page-18-3) [TGURx, TVURx] which is calculated at the very same point in time as the [SyncLocal Time Tuple](#page-17-6), i.e., TVURx = TVSync. It is derived from the [Rx Time Tuple](#page-17-5) by considering the delay from the ingress of the SYNC message at TVRx until [StbM\\_BusSetGlobalTime](#page-128-2) is actually being called at TVSync. This delay TVSync - TVRx is denoted [SYNC Ingress Process](#page-17-7)[ing Delay](#page-17-7) (TSPD) (refer to chapter [7.4.2.2](#page-50-0) ["Calculation of the Updated Rx Time](#page-50-0)

The [SYNC Ingress Processing Delay](#page-17-7) needs to be rate corrected to improve the precision when calculating the [Updated Rx Time Tuple](#page-18-3) ([TGURx],

Hence, the [Updated Rx Time Tuple](#page-18-3) is **derived directly from the 'current', i.e., latest update of the Global Time** TGRx received from the Global Time Mas-

if StbM does not use a [Disciplined HW Clock](#page-16-3) to maintain the [Local Instance](#page-16-1) [of the Global Time](#page-16-1) (i.e., container [StbMDisciplinedClock](#page-227-1) is configured),

• by retrieving TVSync by calling [StbM\\_GetCurrentVirtualLocalTime](#page-121-4)

if StbM uses a [Disciplined HW Clock](#page-16-3) to maintain the [Local Instance of the](#page-16-1)

then the StbM shall retrieve the current [SyncLocal Time Tuple](#page-17-6) [TLSync, TVSync] from the underlying [Disciplined HW Clock](#page-16-3) according to [\[SWS\\_StbM\\_00574\]](#page-41-1) or

50 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-50-0"></span>**7.4.2.2 Calculation of the Updated Rx Time Tuple**

<span id="page-50-3"></span>**[SWS\_StbM\_00529]** dFor a Synchronized Time Base

then the StbM shall calculate TGURx of the [Updated Rx Time Tuple](#page-18-3) of a Synchro-

**–** TVRx as received via [StbM\\_BusSetGlobalTime](#page-128-2)

to [\[SWS\\_StbM\\_00576\]](#page-64-1) or [\[SWS\\_StbM\\_00577\]](#page-65-5)

**–** or as calculated according to [\[SWS\\_StbM\\_00361\]](#page-68-1)

to the [SYNC Ingress Processing Delay](#page-17-7)

the [SyncLocal Time Tuple](#page-17-6), i.e., at TVURx = TVSync

• calculate the [SYNC Ingress Processing Delay](#page-17-7) as time interval TSPD =

**–** TVSync as derived for the for the [SyncLocal Time Tuple](#page-17-6) according to

**–** either as received by the current [StbM\\_BusSetGlobalTime](#page-128-2) call according

• calculate TGURx by adding the rate corrected [SYNC Ingress Processing](#page-17-7) [Delay](#page-17-7) to the Global Time of the [Rx Time Tuple](#page-17-5) TGRx, i.e., TGURx = TLRx +

The StbM shall calculate the [Updated Rx Time Tuple](#page-18-3) at the same point in time as

• TVSync as derived by [\[SWS\\_StbM\\_00438\]](#page-49-1) or [\[SWS\\_StbM\\_00573\]](#page-49-2), respectively

<span id="page-50-2"></span>**[SWS\_StbM\_00179]** dFor a Synchronized Time Base each invocation of [StbM\\_Bus-](#page-128-2)[SetGlobalTime](#page-128-2) shall update the User Data of the Time Base with the data provided

<span id="page-50-4"></span>**[SWS\_StbM\_00517]** dFor Synchronized Time Bases on invocation of [StbM\\_Get-](#page-145-8)[BusProtocolParam](#page-145-8), the StbM shall read the structure values referenced by argument [protocolParam](#page-145-9) by calling EthTSyn\_GetProtocolParam, if member [pro](#page-196-4)[tocolType](#page-196-4) of argument [protocolParam](#page-145-9) is set to [STBM\\_TIMESYNC\\_ETHERNET](#page-196-5).

51 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

by input parameter [userDataPtr](#page-128-5).c*[\(RS\\_TS\\_00007,](#page-23-5) [RS\\_TS\\_00009\)](#page-23-6)*

• the corresponding Time Base is not mapped to Ethernet or

when [StbM\\_BusSetGlobalTime](#page-128-2) is called,

[\[SWS\\_StbM\\_00573\]](#page-49-2)

• apply the current rate correction rrc

nized Time Base as follows:

TVSync - TVRx with

rrc \* TSPD

<span id="page-50-1"></span>**7.4.2.3 General**

c*[\(RS\\_TS\\_00007,](#page-23-5) [RS\\_TS\\_00009\)](#page-23-6)*

With

If

• member [protocolType](#page-196-4) of argument [protocolParam](#page-145-9) is not set to [STBM\\_-](#page-196-5)

An Offset Time Base only exists in combination with its underlying Synchronized Time

The **Absolute Time** value of an Offset Time Base is given by adding the **Offset Time** value of an Offset Time Base to the time value of the underlying Synchronized Time

<span id="page-51-2"></span>**[SWS\_StbM\_00191]** dFor Time Bases other than Offset Time Bases [StbM\\_SetOff](#page-126-6)[set](#page-126-6) and [StbM\\_GetOffset](#page-127-4) shall return E\_NOT\_OK.c*[\(RS\\_TS\\_00012,](#page-24-4) [RS\\_TS\\_00013\)](#page-24-5)*

<span id="page-51-3"></span>**[SWS\_StbM\_00177]** dFor Offset Time Bases [StbM\\_GetCurrentTime](#page-119-4) shall return the current Time Tuple [TLabs, TV] of the Time Base, the related Status and the User Data, where TLabs is the absolute time value calculated by adding the Offset Value of the Offset Time Base to the current value TL of the underlying Synchronized Time

<span id="page-51-4"></span>**[SWS\_StbM\_00190]** dEach valid invocation of [StbM\\_SetOffset](#page-126-6) shall update the Main Time Tuple of the corresponding Offset Time Base. The Offset Time value and

<span id="page-51-5"></span>**[SWS\_StbM\_00192]** dEach invocation of [StbM\\_GetOffset](#page-127-4) shall return the Offset Time value and the User Data of the corresponding Offset Time Base.c*[\(RS\\_TS\\_00013,](#page-24-5)*

<span id="page-51-6"></span>**[SWS\_StbM\_00304]** dFor Offset Time Bases on invocation of [StbM\\_SetGlobal-](#page-123-5)[Time](#page-123-5) or [StbM\\_UpdateGlobalTime](#page-124-6) the StbM shall check the [GLOBAL\\_TIME\\_BASE](#page-178-2) bit within timeBaseStatus of the underlying Synchronized Time Base and shall re-

1. the StbM shall calculate the Offset Time by obtaining the actual Time Base value of the underlying Synchronized Time Base and subtract that from the Absolute Time value which is passed by [StbM\\_SetGlobalTime](#page-123-5) or [StbM\\_UpdateGlob-](#page-124-6)

2. (a) if the calculated Offset Time value is equal or greater than zero, the StbM

52 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

shall update the corresponding Offset Time Base with the calculated Offset

the User Data shall be set accordingly.c*[\(RS\\_TS\\_00013,](#page-24-5) [RS\\_TS\\_00015\)](#page-24-6)*

Base referenced via [StbMOffsetTimeBase](#page-217-0).c*[\(RS\\_TS\\_00013\)](#page-24-5)*

[StbM\\_GetBusProtocolParam](#page-145-8) shall return E\_NOT\_OK.c*[\(RS\\_TS\\_20069\)](#page-27-5)*

[TIMESYNC\\_ETHERNET](#page-196-5)

<span id="page-51-0"></span>**7.5 Offset Time Bases**

<span id="page-51-1"></span>**7.5.1 Global Time Master**

turn E\_NOT\_OK if is not set.

[alTime](#page-124-6)

If the [GLOBAL\\_TIME\\_BASE](#page-178-2) bit is set:

*[RS\\_TS\\_00014\)](#page-24-2)*

Base.

Base.

Time value and the User Data that was passed by [StbM\\_SetGlobalTime](#page-123-5)

(b) otherwise (calculated Offset Time value is less than zero) the StbM shall return E\_NOT\_OK via [StbM\\_SetGlobalTime](#page-123-5) or [StbM\\_UpdateGlobal-](#page-124-6)

<span id="page-52-3"></span>**[SWS\_StbM\_00528]** dFor Offset Time Bases each invocation of [StbM\\_BusSetGlob-](#page-128-2)

2. Calculate the time interval TSPD = TVSync - TVRx based on the Local Virtual Time value of the Rx Time Tuple (TVRx) as provided by the member [virtualLocal-](#page-183-4)

3. Apply the current rate value of the Offset Time Base r = (rorc - 1) to the time

4. Add the rate corrected interval r\*TSPD to the Global Time of the Rx Time Tuple (TGRx) as provided by the member [globalTime](#page-183-5) of the input parameter [time-](#page-128-6)

The resulting Time Tuple [TGRx + r\*TSPD; TVSync] is denoted as Updated Rx Time Tuple

**Note:** [Figure](#page-48-1) [7.4](#page-48-1) illustrates the sequence of actions how a Time Slave calculates the

**Note:** The calculation of the Updated Rx Time Tuple [TGURx; TVURx] ensures, that the delay between the ingress of the SYNC/OFS Message and the actual processing in

<span id="page-52-1"></span>**[SWS\_StbM\_00393]** dFor Offset Time Bases each invocation of [StbM\\_BusSetGlob](#page-128-2)[alTime](#page-128-2) shall update the corresponding Main Time Tuple and set the User Data and

**Note:** To update the Main Time Tuple does not mean to automatically overwrite the

<span id="page-52-2"></span>**[SWS\_StbM\_00439]** dFor Offset Time Bases on each invocation of [StbM\\_BusSet-](#page-128-2)[GlobalTime](#page-128-2) the StbM shall determine the Synclocal Time Tuple [TLSync;TVSync] by using the value of the Virtual Local Time of the Updated Rx Time Tuple as reference (i.e., TVRx is used for TV when calculating TL in [\[SWS\\_StbM\\_00355\]](#page-38-1)). The Synclocal Time Tuple shall be determined using the Main Time Tuple before the Main Time Tuple

53 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

the StbM is rate corrected. Otherwise, precision could be significantly impaired.

the Time Base Status accordingly.c*[\(RS\\_TS\\_00007,](#page-23-5) [RS\\_TS\\_00009\)](#page-23-6)*

Main Time Tuple with the Updated Rx Time Tuple.

is updated.c*[\(RS\\_TS\\_00007,](#page-23-5) [RS\\_TS\\_00009\)](#page-23-6)*

[TGURx; TVURx] of the Offset Time Base.c*[\(RS\\_TS\\_00007,](#page-23-5) [RS\\_TS\\_00009\)](#page-23-6)*

[alTime](#page-128-2) shall update the Rx Time Tuple [TGRx; TVRx] as follows:

1. Retrieve the current Virtual Local Time value as TVSync

[Time](#page-183-4) of the input parameter [timeTuplePtr](#page-128-6)

or [StbM\\_UpdateGlobalTime](#page-124-6),

[Time](#page-124-6), respectively.

c*[\(RS\\_TS\\_00013\)](#page-24-5)*

<span id="page-52-0"></span>**7.5.2 Time Slave**

interval TSPD

[TuplePtr](#page-128-6)

Updated Rx Time Tuple [TGURx; TVURx].

A Pure Local Time Base will only locally be set and read. A Pure Local Time Base behaves like a Synchronized Time Base since it progresses in time, however it is not synchronized via Timesync modules. So, only a subset of APIs is supported by Pure Local Time Base. Pure Local Time Bases behaving like an Offset Time Bases are not

<span id="page-53-1"></span>**[SWS\_StbM\_00413]** dAfter initialization the StbM shall maintain the Time of each Pure Local Time Base autonomously via a hardware reference clock (referenced by [StbM-](#page-224-2)

**Note:** While no Time Base value has yet been set ([GLOBAL\\_TIME\\_BASE](#page-178-2) bit is not yet set), the StbM shall maintain the time value of each Pure Local Time Base (i.e.,

<span id="page-53-5"></span>**[SWS\_StbM\_00398]** dFor Pure Local Time Bases [StbM\\_GetCurrentTime](#page-119-4) shall return the User Data as set by [StbM\\_SetGlobalTime](#page-123-5), [StbM\\_UpdateGlobalTime](#page-124-6) or

**–** the [GLOBAL\\_TIME\\_BASE](#page-178-2) bit (according to [\[SWS\\_StbM\\_00571\]](#page-53-3) and

**–** and the [RATE\\_CORRECTED](#page-178-3) bit (according to [\[SWS\\_StbM\\_00411\]](#page-77-0),

• and keep all other bits of the Time Base status timeBaseStatus at their initial

<span id="page-53-3"></span>**[SWS\_StbM\_00571]** dFor Pure Local Time Bases upon a valid invocation of [StbM\\_-](#page-123-5) [SetGlobalTime](#page-123-5) or [StbM\\_UpdateGlobalTime](#page-124-6) the StbM shall set the [GLOBAL\\_-](#page-178-2) [TIME\\_BASE](#page-178-2) bit of the status of the Time Base for the corresponding Time Base to 1.c

<span id="page-53-4"></span>**[SWS\_StbM\_00572]** dFor Pure Local Time Bases if a clone request is processed, the StbM shall copy the [GLOBAL\\_TIME\\_BASE](#page-178-2) bit of the status of the Source Time Base to the [GLOBAL\\_TIME\\_BASE](#page-178-2) bit of the corresponding Destination Time Base.c*[\(RS\\_TS\\_-](#page-23-6)*

**Note:** Refer to [\[SWS\\_StbM\\_00532\]](#page-79-1) and to [\[SWS\\_StbM\\_00530\]](#page-78-3) for when exactly a

**Note:** Assumption is, that APIs [StbM\\_SetGlobalTime](#page-123-5) or [StbM\\_UpdateGlobal-](#page-124-6)[Time](#page-124-6) are not used for Pure Local Time Bases, which are the destination of a clone request to avoid conflicting settings. With that, the [GLOBAL\\_TIME\\_BASE](#page-178-2) bit cannot be

54 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[DEFERRED](#page-185-4) and [IMMEDIATE](#page-185-5) clone request is processed.

set to 1 independent of a clone request.

<span id="page-53-0"></span>**7.6 Pure Local Time Bases**

[LocalTimeClock](#page-224-2)).c*[\(RS\\_TS\\_00008,](#page-23-2) [RS\\_TS\\_00002\)](#page-23-1)*

<span id="page-53-2"></span>**[SWS\_StbM\_00399]** dFor Pure Local Time Bases the StbM shall

progress the time) starting at the value 0.

[StbM\\_SetUserData](#page-125-6).c*[\(RS\\_TS\\_00015\)](#page-24-6)*

[\[SWS\\_StbM\\_00572\]](#page-53-4))

[\[SWS\\_StbM\\_00535\]](#page-80-1))

• allow to change

state 0.

c*[\(RS\\_TS\\_00009\)](#page-23-6)*

*[\(RS\\_TS\\_00009\)](#page-23-6)*

*[00009\)](#page-23-6)*

supported.

(LSB) for referenced Synchronized Time Base

Synchronized Time Base

the Global Time Master

Time Master

Time Base)

Time Base

Base at least once

1: Timeout occurred for Offset or for referenced

Time Base is synchronuous to Global Offset

1: Local Offset or referenced Synchronized Time Base updates are based on a Time Gateway below

Base are based on Local Time Base reference clock only (never synchronized with Global

1: Local Offset and referenced Synchronized Time Base have been synchronized with Global Time

time for the Offset and referenced Synchronized

1: Leap into the future within the received time for the Offset or referenced Synchronized Time

for the Offset and referenced Synchronized Time

1: Leap into the past within the received time for the Offset or referenced Synchronized Time Base

Offset or referenced Synchronized Time Base 1: Valid rate correction calculated for the Offset and referenced Synchronized Time Base

Synchronized Time Base does not exceed limits 1: Calculated rate for the Offset or the referenced

1: Pdelay exceeded the configured threshold for the

Synchronized Time Base exceeds limits

Base exceeds a configured threshold

exceeds a configure threshold

<span id="page-54-1"></span>**[SWS\_StbM\_00261]** dFor Offset Time Bases [StbM\\_GetCurrentTime](#page-119-4) shall derive

• and the Synchronized Time Base (referenced via parameter [StbMOffsetTime-](#page-217-0)

[TIMEOUT](#page-178-4) Bit 0 0: No Timeout occurred - neither for Offset nor

[SYNC\\_TO\\_GATEWAY](#page-178-5) Bit 2 0: Local Offset and referenced Synchronized

[GLOBAL\\_TIME\\_BASE](#page-178-2) Bit 3 0: Local Offset or referenced Synchronized Time

[TIMELEAP\\_FUTURE](#page-178-6) Bit 4 0: No leap into the future within the received

[TIMELEAP\\_PAST](#page-178-7) Bit 5 0: No leap into the past within the received time

[RATE\\_CORRECTED](#page-178-3) Bit 6 0: Valid rate correction not calculated for the

[RATE\\_EXCEEDED](#page-178-8) Bit 7 0: Calculated rate for the Offset and the referenced

[PDELAY\\_EXCEEDED](#page-178-9) Bit 8 0: Pdelay not present or within the threshold for

55 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Time Base

Base

Reserved Bit 1 Always 0 (reserved for future usage)

the status timeBaseStatus to be returned with the actual time value from

<span id="page-54-0"></span>**7.7 Synchronization State**

[Base](#page-217-0))

<span id="page-54-2"></span>**[SWS\_StbM\_00561]** d

• the status of the actual Offset Time Base

according to [\[SWS\\_StbM\\_00561\]](#page-54-2).c*[\(RS\\_TS\\_00005\)](#page-23-4)*

**Bit Name Bit Description**

the referenced Synchronized Time Base does not

1: Calculated rate jitter/wander for the Offset or the referenced Synchronized Time Base exceeds

and the referenced Synchronized Time Base 1: Invalid current time extrapolated for the Offset or the referenced Synchronized Time Base

1: Only the Fallback Virtual Local Time is available

are available for the extrapolation of the

synchronized Time Base

for extrapolation

Time Base

exceed limits

limits

[RATEJITTERWANDER\\_EXCEEDED](#page-178-10) Bit 9 0: Calculated rate jitter/wander for the Offset and

[TIME\\_PROGRESSION\\_INCONSISTENCY](#page-179-3) Bit 10 0: Valid current time extrapolated for the Offset

[FALLBACK\\_TIME\\_EXTRAPOLATION](#page-179-2) Bit 11 0: Both the Fallback and Primary Virtual Local Time

**Table 7.1: Synchronization Status flags of an Offset Time Base**

<span id="page-55-1"></span>**[SWS\_StbM\_00262]** dFor Synchronized Time Bases [StbM\\_GetTimeBaseStatus](#page-132-5)

• the status of the corresponding Synchronized Time Base via [syncTimeBaseS-](#page-132-6)

• the status of the corresponding Offset Time Base via [offsetTimeBaseStatus](#page-132-7)

• the status of the related Synchronized Time Base (referenced by [StbMOffset-](#page-217-0)

• the status of the corresponding Time Base (refer to [\[SWS\\_StbM\\_00399\]](#page-53-2)) via

<span id="page-55-2"></span>**[SWS\_StbM\_00181]** dOn a valid invocation of [StbM\\_SetGlobalTime](#page-123-5), [StbM\\_Up](#page-124-6)[dateGlobalTime](#page-124-6), or [StbM\\_SetOffset](#page-126-6) the StbM shall set the [GLOBAL\\_TIME\\_BASE](#page-178-2) bit within timeBaseStatus of the corresponding Time Base and shall clear all other

56 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

c*[\(RS\\_TS\\_00005\)](#page-23-4)*

[tatus](#page-132-6) and

• 0 via [offsetTimeBaseStatus](#page-132-7)

[syncTimeBaseStatus](#page-132-6) and

• 0 via [offsetTimeBaseStatus](#page-132-7)

c*[\(RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00021\)](#page-25-2)*

<span id="page-55-0"></span>**7.7.1 Global Time Master**

bits.c*[\(RS\\_TS\\_00009\)](#page-23-6)*

For Offset Time Bases [StbM\\_GetTimeBaseStatus](#page-132-5) shall return

For Pure Local Time Bases [StbM\\_GetTimeBaseStatus](#page-132-5) shall return

[TimeBase](#page-217-0) ) via [syncTimeBaseStatus](#page-132-6).

shall return

and

Usually, a Time Slave starts its local Time Base from 0. So, after initialization the 1st check against [StbMTimeLeapFutureThreshold](#page-216-0) / [StbMTimeLeapPastThresh](#page-216-1)[old](#page-216-1) would most likely always fail and the [TIMELEAP\\_FUTURE](#page-178-6) / [TIMELEAP\\_PAST](#page-178-7) bit would be always set. To avoid this, threshold monitoring will start only after a first valid

The state machine below illustrates the detection for a time leap into the future. The behavior for a detection of a time leap into the past would look fully symmetrically.

**Figure 7.5: "Time Leap Future" Detection State Machine**

<span id="page-56-1"></span>**[SWS\_StbM\_00182]** dFor Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of [StbM\\_BusSetGlobal-](#page-128-2)[Time](#page-128-2) shall check, if the Global Time difference between the Updated Rx Time (i.e., the updated Time Base value) and the Synclocal Time (i.e., the current Time Base value) exceeds the configured threshold of [StbMTimeLeapFutureThreshold](#page-216-0), i.e., TGURx - TLSync > [StbMTimeLeapFutureThreshold](#page-216-0), if at least one Time Base value has

57 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-56-0"></span>**7.7.2 Time Slaves**

Time Base value has been received.

been successfully received before.

• TLSync = Global Time part of the Synclocal Time Tuple

• TGURx = Global Time part of the Updated Rx Time Tuple

With:

In case the threshold is exceeded the StbM shall set the [TIMELEAP\\_FUTURE](#page-178-6) bit within

If the next [StbMClearTimeleapCount](#page-211-1) updates are within the threshold of [StbM-](#page-216-0)[TimeLeapFutureThreshold](#page-216-0) the StbM shall clear the [TIMELEAP\\_FUTURE](#page-178-6) bit within

<span id="page-57-0"></span>**[SWS\_StbM\_00305]** dFor Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of [StbM\\_BusSetGlobal-](#page-128-2)[Time](#page-128-2) shall check, if the Global Time difference between the Synclocal Time (i.e., the current Time Base value) and the Received Time (i.e., the updated Time Base value) exceeds the configured threshold of [StbMTimeLeapPastThreshold](#page-216-1), i.e., TLSync - TGURx > [StbMTimeLeapPastThreshold](#page-216-1), if at least one Time Base value has been

In case the threshold is exceeded the StbM shall set the [TIMELEAP\\_PAST](#page-178-7) bit within

If the next [StbMClearTimeleapCount](#page-211-1) updates are within the threshold of [StbM-](#page-216-1)[TimeLeapPastThreshold](#page-216-1) the StbM shall clear the [TIMELEAP\\_PAST](#page-178-7) bit within time

**Note:** After a longer timeout a time leap is likely to be detected (either [StbMTime-](#page-216-0)[LeapFutureThreshold](#page-216-0) or [StbMTimeLeapPastThreshold](#page-216-1) is exceeded), although the time drift was within the acceptable range. A time leap could also occur if a Time

Additional measures could be taken on application level to cope with those situations.

**Note:** If set, a [TIMELEAP\\_FUTURE](#page-178-6)/[TIMELEAP\\_PAST](#page-178-7) bit remains set while a timeout is active (i.e., while the [TIMEOUT](#page-178-4) bit is set) and also beyond, if [StbMClearTimeleap-](#page-211-1)[Count](#page-211-1) updates within the threshold of [StbMTimeLeapFutureThreshold](#page-216-0)/[StbM-](#page-216-1)

<span id="page-57-1"></span>**[SWS\_StbM\_00425]** dFor Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway [StbM\\_GetTimeLeap](#page-131-4)() shall return the Global Time difference between the Updated Rx Time and the Synclocal Time, i.e., TGURx - TLSync, which is calculated upon each, except the very first, valid invocation of

58 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

timeBaseStatus of the Time Base.

timeBaseStatus of the Time Base.

successfully received before.

timeBaseStatus of the Time Base.

BaseStatus of the Time Base.

With:

With

A threshold of 0 shall deactivate this check.c*[\(RS\\_TS\\_00009\)](#page-23-6)*

• TLSync = Global Time part of the Synclocal Time Tuple

A threshold of 0 shall deactivate this check.c*[\(RS\\_TS\\_00009\)](#page-23-6)*

[TimeLeapPastThreshold](#page-216-1) have not yet happened.

[StbM\\_BusSetGlobalTime](#page-128-2) for the corresponding Time Base.

• TLSync = Global Time part of the Synclocal Time Tuple

Slaves continues operating while a Time Master performs a restart.

• TGURx = Global Time part of the Updated Rx Time Tuple

• TGURx = Global Time part of the Updated Rx Time Tuple

[StbM\\_TimeDiffType](#page-184-4)).

[StbM\\_BusSetGlobalTime](#page-128-2).

the Time Base.

*[00025,](#page-25-3) [RS\\_TS\\_00009\)](#page-23-6)*

[StbM\\_MainFunction](#page-150-8)

<span id="page-58-0"></span>**7.8 User Data**

• either based on the Virtual Local Time

• or by counting the main function calls

[\[SWS\\_StbM\\_00183\]](#page-58-1)).c*[\(RS\\_TS\\_00025,](#page-25-3) [RS\\_TS\\_00009\)](#page-23-6)*

passed to [StbM\\_BusSetGlobalTime](#page-128-2).c*[\(RS\\_TS\\_00009\)](#page-23-6)*

Base. Once set, the bit is never cleared.c*[\(RS\\_TS\\_00009\)](#page-23-6)*

c*[\(RS\\_TS\\_00025,](#page-25-3) [RS\\_TS\\_00009\)](#page-23-6)*

If the calculated time difference exceeds the value range of the [timeJump](#page-131-5) parameter of [StbM\\_GetTimeLeap](#page-131-4) the returned time difference shall be limited to either the maximum negative or the maximum positive value of the type of [timeJump](#page-131-5) (refer to

[StbM\\_GetTimeLeap](#page-131-4) shall return E\_NOT\_OK until the second valid invocation of [StbM\\_BusSetGlobalTime](#page-128-2) for the corresponding Time Base.c*[\(RS\\_TS\\_00009\)](#page-23-6)*

<span id="page-58-1"></span>**[SWS\_StbM\_00183]** dFor Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, the StbM shall observe the timeout [StbMSyncLossTimeout](#page-215-2). The timeout shall be measured from last invocation of

If the timeout occurs, the StbM shall set the [TIMEOUT](#page-178-4) bit within timeBaseStatus of

An invocation of [StbM\\_BusSetGlobalTime](#page-128-2) shall clear the [TIMEOUT](#page-178-4) bit.c*[\(RS\\_TS\\_-](#page-25-3)*

<span id="page-58-5"></span>**[SWS\_StbM\_00540]** dThe StbM shall check for a timeout of a Time Base within

<span id="page-58-4"></span>**[SWS\_StbM\_00187]** dFor Synchronized and Offset Time Bases for which the StbM is configured as Time Gateway, the StbM shall set the [SYNC\\_TO\\_GATEWAY](#page-178-5) bit within timeBaseStatus of the Time Base when a timeout occurs (refer to

<span id="page-58-2"></span>**[SWS\_StbM\_00184]** dEvery invocation of [StbM\\_BusSetGlobalTime](#page-128-2) shall set the [SYNC\\_TO\\_GATEWAY](#page-178-5) bit within timeBaseStatus of the Time Base to the value of the [SYNC\\_TO\\_GATEWAY](#page-178-5) bit within [timeBaseStatus](#page-183-6) of the [timeTuplePtr](#page-128-6) argument

<span id="page-58-3"></span>**[SWS\_StbM\_00185]** dFor Synchronized and Offset Time Bases for which the StbM is configured as Time Slave or Time Gateway, an invocation of [StbM\\_BusSetGlob](#page-128-2)[alTime](#page-128-2) shall set the [GLOBAL\\_TIME\\_BASE](#page-178-2) bit within timeBaseStatus of the Time

User Data is part of each Global Time Base. User Data is set by the Global Time

59 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Master of each Time Base and distributed as part of the Timesync messages.

User Data can be used to characterize the Time Base, e.g., regarding the quality of the

User Data consists of up to three bytes. Due to the frame format of various Timesync messages it is not possible to transmit all three bytes on every bus system. It is the responsibility of the system designer to only use those User Data bytes that can be

<span id="page-59-4"></span>**[SWS\_StbM\_00381]** dAll functions that are setting User Data shall only set as many User Data bytes as defined within the [userDataLength](#page-185-6) element of the [StbM\\_User-](#page-185-7)

If [userDataLength](#page-185-6) is equal to 0, no User Data bytes shall be set. User Data bytes

This chapter describes the actions, which shall be performed during [StbM\\_Init](#page-118-5).

[StbM\\_Init](#page-118-5) shall establish the initial state of the module to prepare the module for the

Required basic software modules for the Synchronized Time-Base Manager must be available (running) before the Synchronized Time-Base Manager accesses them.

If StbM relies on the GPT driver, assumption is, that GPT is initialized by GPT driver before [StbM\\_Init](#page-118-5). [StbM\\_Init](#page-118-5) starts the GPT timer, which is selected by [StbMLo](#page-224-1)[calTimeHardware](#page-224-1) or [StbMFallbackTimeHardware](#page-229-0) and configured in GPT\_CH\_- MODE\_CONTINUOUS mode with GptChannelTickValueMax as target time. Timer overflows are counted by the notification function Gpt\_Notification\_<channel> for updating the Virtual Local Time. This timer is not stopped/reconfigured before ECU

<span id="page-59-3"></span>**[SWS\_StbM\_00170]** dOn invocation of [StbM\\_Init](#page-118-5) each configured Time Base (refer to [StbMSynchronizedTimeBase](#page-211-2)) shall be initialized with zero and its synchroniza-

<span id="page-59-5"></span>**[SWS\_StbM\_00345]** dFor each Time Base the StbM shall initialize the corresponding

60 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

that are not set shall remain at their previous value.c*[\(RS\\_TS\\_00015\)](#page-24-6)*

actual functionality of providing Global Time Bases to the customers.

Details of StbM initialization are considered implementation specific.

tion status timeBaseStatus shall be set to 0.c*[\(RS\\_TS\\_00003\)](#page-23-7)*

event status NotificationEvents with 0.c*[\(RS\\_TS\\_00016\)](#page-24-7)*

underlying clock source or regarding the progress of time.

distributed inside the vehicle network.

[DataType](#page-185-7) structure.

<span id="page-59-0"></span>**7.9 Startup behavior**

<span id="page-59-1"></span>**7.9.1 Preconditions**

shutdown.

<span id="page-59-2"></span>**7.9.2 Initialization**

<span id="page-60-2"></span>**[SWS\_StbM\_00344]** dFor each Time Base the StbM shall initialize the corresponding

• and to be stored non-volatile (i.e., [StbMStoreTimebaseNonVolatile](#page-214-0) ==

the StbM shall load the stored backup time from [NvM](#page-15-4) (refer to [\[SWS\\_StbM\\_00172\]](#page-61-3)

Immediately after loading the stored backup time from [NvM](#page-15-4), the StbM shall store a new backup time (= loaded (old) backup time + [StbMCyclicBackupInterval](#page-212-1))

In case the restorage is not successful, the Time Base shall start with zero.c*[\(RS\\_TS\\_-](#page-23-8)*

**Note:** The further details on the [NvM](#page-15-4) handling are intentionally left open. The imple-

• and to be stored non-volatile (i.e., [StbMStoreTimebaseNonVolatile](#page-214-0) ==

• and using a [Disciplined HW Clock](#page-16-3) (i.e., [StbMDisciplinedClock](#page-227-1) is con-

when the stored backup time has been successfully loaded from [NvM](#page-15-4), then the StbM shall call EthIf\_SetPhcTime to set the value of the [Disciplined HW Clock](#page-16-3) to

If loading from [NvM](#page-15-4) fails, then the StbM shall call EthIf\_SetPhcTime to set the value

<span id="page-60-3"></span>**[SWS\_StbM\_00306]** dIf [StbMTimeRecordingSupport](#page-209-0) is set to TRUE, the StbM shall initialize all Block Elements of the measurement recording tables with zero.c*[\(RS\\_TS\\_-](#page-26-0)*

61 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

update counter timeBaseUpdateCounter with 0.c*[\(RS\\_TS\\_00011\)](#page-24-8)*

<span id="page-60-0"></span>**[SWS\_StbM\_00171]** dFor each Synchronized Time Base configured

• for a Global Time Master

menter could choose e.g. between

Also, block restore could be

• via callback

[STORAGE](#page-214-1))

figured),

*[00034\)](#page-26-0)*

the backup time read from [NvM](#page-15-4).

• or via constant.

• the ReadAll/WriteAll functionality from [NvM](#page-15-4)

• configured as a Global Time Master

of the [Disciplined HW Clock](#page-16-3) to 0.c*[\(RS\\_TS\\_00004\)](#page-23-8)*

• or explicit [NvM](#page-15-4)-Block configuration and synchronization

<span id="page-60-1"></span>**[SWS\_StbM\_00578]**{DRAFT} dFor each Synchronized Time Base

[STORAGE](#page-214-1)),

to [NvM](#page-15-4).

*[00004\)](#page-23-8)*

and [\[SWS\\_StbM\\_00555\]](#page-61-4)).

**Note:** For details on the measurement recording tables Synchronized Time Base Record Table and Offset Time Base Record Table refer to chapter [7.16.2](#page-90-0) ["](#page-90-0)

<span id="page-61-2"></span>**[SWS\_StbM\_00427]** dFor each Time Base the StbM shall initialize all of the corre-

• and to be stored non-volatile (i.e., [StbMStoreTimebaseNonVolatile](#page-214-0) ==

the StbM shall cyclically, with a cycle interval of [StbMCyclicBackupInterval](#page-212-1), store

The initial value of the backup time in the [NvM](#page-15-4) shall be set to 0.c*[\(RS\\_TS\\_00024\)](#page-25-4)*

**Rationale:** By adding the offset value [StbMCyclicBackupInterval](#page-212-1) to the current time, when storing the backup value to [NvM](#page-15-4), it is ensured that the Global Time increases (strictly) monotonously even in the case of a reset, when the backup time is restored

<span id="page-61-4"></span>**[SWS\_StbM\_00555]** dUpon a graceful shutdown, for each Synchronized Time Base

• and to be stored non-volatile (i.e., [StbMStoreTimebaseNonVolatile](#page-214-0) ==

All Timesync Modules are working independently of the StbM regarding the handling of the bus-specific Time Synchronization protocol (i.e., autonomous transmission of

62 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• current time of the Time Base + [StbMCyclicBackupInterval](#page-212-1).

[Global Time Precision Measurement Support"](#page-90-0)

<span id="page-61-0"></span>**7.10 Shutdown behavior**

• for a Time Master

[STORAGE](#page-214-1))

from [NvM](#page-15-4).

configured

a backup time to [NvM](#page-15-4).

• for a Time Master

• current time of the Time Base

Timesync messages on the bus).

<span id="page-61-1"></span>**7.11 Immediate Time Synchronization**

[STORAGE](#page-214-1)),

c*[\(RS\\_TS\\_00024\)](#page-25-4)*

sponding User Data bytes with 0.c*[\(RS\\_TS\\_00015\)](#page-24-6)*

<span id="page-61-3"></span>**[SWS\_StbM\_00172]** dFor each Synchronized Time Base configured

The StbM shall calculate the value of the backup time as:

the StbM shall store the following value as backup time to [NvM](#page-15-4):

Nevertheless it is necessary, that the StbM provides an interface, based on a time-BaseUpdateCounter, to allow the Timesync Modules to detect, if a Time Base has been updated or not and thus may perform an immediate transmission of Timesync

[StbM\\_GetTimeBaseUpdateCounter](#page-137-5) allows the Timesync Modules to detect, whether a Time Base should be transmitted immediately in the subsequent <Bus>

<span id="page-62-3"></span>**[SWS\_StbM\_00414]** d[StbM\\_GetTimeBaseUpdateCounter](#page-137-5) shall return the value of the timeBaseUpdateCounter of the corresponding Time Base.c*[\(RS\\_TS\\_00011\)](#page-24-8)*

<span id="page-62-2"></span>**[SWS\_StbM\_00351]** dFor Synchronized and Offset Time Bases, the timeBaseUpdateCounter of a Time Base shall have the value range 0 to 255.c*[\(RS\\_TS\\_00011\)](#page-24-8)*

• For Synchronized and Offset Time Bases on a valid invocation of [StbM\\_Set-](#page-123-5)[GlobalTime](#page-123-5), [StbM\\_BusSetGlobalTime](#page-128-2), or [StbM\\_TriggerTimeTrans-](#page-137-6)

the StbM shall increment the timeBaseUpdateCounter of the corresponding Time

**Note:** For Offset Time Bases the term "corresponding Time Base" refers to the Offset

**Note:** [StbM\\_UpdateGlobalTime](#page-124-6) can be used instead of [StbM\\_SetGlobalTime](#page-123-5), if the StbM shall not increment the timeBaseUpdateCounter of the corresponding

The Synchronized Time-Base Manager provides the ability for Time Slaves to perform

• Rate Correction (refer to chapters [7.12.1](#page-63-0) ["Rate Correction Measurement \(for](#page-63-0) [Time Slaves\)"](#page-63-0) and [7.12.2](#page-69-0) ["Rate and Offset Correction \(for Time Slaves\)"](#page-69-0)) and

• Rate Correction (refer to chapter [7.12.3](#page-75-0) ["Time Extrapolation and Rate Correction](#page-75-0)

63 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

At 255 the timeBaseUpdateCounter shall wrap around to 0.c*[\(RS\\_TS\\_00011\)](#page-24-8)*

• for Offset Time Bases on a valid invocation of [StbM\\_SetOffset](#page-126-6),

Time Base only and not to the underlying Synchronized Time Base.

messages, e.g. to speed up re-synchronization.

TSyn\_MainFunction cycle.

<span id="page-62-1"></span>**[SWS\_StbM\_00350]** d

[mission](#page-137-6) and

<span id="page-62-0"></span>**7.12 Time Correction**

of their Time Base(s).

of their Time Base(s).

[for Global Time Masters"](#page-75-0))

• Offset Correction (refer to chapter [7.12.2\)](#page-69-0)

For Global Time Masters the StbM provides the ability to perform

Base by 1 (one).

Time Base.

If a rate deviation between the Primary [Virtual Local Time](#page-18-1) (TVPrimary) and the current Global Time from the Time Master is detected, [Rate Correction](#page-17-1) is applied

If an offset between the rate corrected Primary [Virtual Local Time](#page-18-1) and the current current Global Time from the Time Masterer is detected, [Offset Correction](#page-16-10)

Rate Correction Measurement determines the rate ratio between the [Virtual Local](#page-18-1)

• by the StbM itself (refer to chapter [7.12.1.2](#page-65-0) ["Rate Measurement by StbM"](#page-65-0))or

The measured rate correction factor rrc is used by the StbM to correct the Time Base's time whenever it is determined (e.g., in the scope of [StbM\\_GetCurrentTime](#page-119-4), refer to

**Note:** Applying rate correction is inaccurate for short intervals (and for small rate devi-

64 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• by the underlying TimeSync module (refer to chapter [7.12.1.1](#page-64-0) ["Rate Measure-](#page-64-0)

Rate and Offset Correction can be configured individually for each Time Base.

<span id="page-63-0"></span>**7.12.1 Rate Correction Measurement (for Time Slaves)**

The rate correction measurement can be done

[ment by Timesync Module"](#page-64-0))

to reduce said rate deviation.

is applied to reduce said offset.

[Time](#page-18-1) and the [Global Time](#page-16-2).

[Figure](#page-64-2) [7.6\)](#page-64-2).

ation values).

<span id="page-64-2"></span>**Figure 7.6: Rate Correction**

• for a Synchronized Time Base [StbMRateSource](#page-222-0) is configured to be a Timesync

• and [measureDataPtr](#page-128-7)->rateDeviation->rateDeviationStatus is

• set the correction rate rrc to value of parameter [measureDataPtr](#page-128-7)->rateDevi-

65 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Currently only the Timesync module EthTSyn supports a rate measurement.

ation->rateDeviationValue of [StbM\\_BusSetGlobalTime](#page-128-2)

<span id="page-64-0"></span>**7.12.1.1 Rate Measurement by Timesync Module**

then inside [StbM\\_BusSetGlobalTime](#page-128-2) the StbM shall

• and not do StbM internal rate measurement.

<span id="page-64-1"></span>**[SWS\_StbM\_00576]**{DRAFT} dIf

module

ETH\_RATE\_OK,

• for a Synchronized Time Base [StbMRateSource](#page-222-0) is configured to be a Timesync

• and [measureDataPtr](#page-128-7)->rateDeviation->rateDeviationStatus is

• ignore the value of parameter [measureDataPtr](#page-128-7)->rateDeviation->rateDe-

**Note:** "StbM internal" rate measurement refers to end-to-end measurement of the Rate

• the measurement duration [StbMRateCorrectionMeasurementDuration](#page-220-1) is

the StbM itself shall measure the Rate Correction value and use the measured value

<span id="page-65-3"></span>**[SWS\_StbM\_00376]** dFor Rate Correction measurements, the StbM shall evaluate the [TIMELEAP\\_FUTURE](#page-178-6) and [TIMELEAP\\_PAST](#page-178-7) flags during measurements. The StbM

<span id="page-65-2"></span>**[SWS\_StbM\_00375]** dFor Rate Correction measurements, the StbM shall evaluate state changes of the [SYNC\\_TO\\_GATEWAY](#page-178-5) flag during measurements. The StbM shall

<span id="page-65-1"></span>**[SWS\_StbM\_00374]** dFor Rate Correction measurements, the StbM shall evaluate

66 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Correction according to chapter [7.12.1.2](#page-65-0) ["Rate Measurement by StbM"](#page-65-0)

• [StbMRateSource](#page-222-0) is set to StbMSynchronizedTimeBase and

shall discard the measurement, if any of these flags is set.c*[\(RS\\_TS\\_00018\)](#page-24-1)*

discard the measurement if the flag state changes.c*[\(RS\\_TS\\_00018\)](#page-24-1)*

• the [TIME\\_PROGRESSION\\_INCONSISTENCY](#page-179-3) flag and

• the [FALLBACK\\_TIME\\_EXTRAPOLATION](#page-179-2) flag

ETH\_RATE\_NOT\_AVAILABLE or ETH\_RATE\_INVALID,

then inside [StbM\\_BusSetGlobalTime](#page-128-2) the StbM shall

• and not do StbM internal rate measurement.

• and not change the correction rate rrc

<span id="page-65-0"></span>**7.12.1.2 Rate Measurement by StbM**

<span id="page-65-4"></span>**[SWS\_StbM\_00377]** dIf for a Time Base

rrc for Rate Correction.c*[\(RS\\_TS\\_00018\)](#page-24-1)*

greater than 0,

• the [TIMEOUT](#page-178-4) flag and

during measurements.

viationValue of [StbM\\_BusSetGlobalTime](#page-128-2)

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

module

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

<span id="page-65-5"></span>**[SWS\_StbM\_00577]**{DRAFT} dIf

If any of these flags is set, then the StbM shall discard the measurement.c*[\(RS\\_TS\\_-](#page-24-1)*

If any of these flags is set, then the StbM shall not start a Rate Correction measure-

<span id="page-66-2"></span>**[SWS\_StbM\_00372]** dUnless Rate Correction is disabled [\[SWS\\_StbM\\_00377\]](#page-65-4), the StbM shall perform Rate Correction measurements to determine the rate deviation

<span id="page-66-1"></span>**[SWS\_StbM\_00371]** dThe StbM shall perform Rate Correction measurements contin-

The start and end of measurements are always triggered by and aligned to the recep-

**Figure 7.7: Visualization of two parallel measurements**

<span id="page-66-0"></span>**[SWS\_StbM\_00370]** dDuring runtime the StbM shall determine the timespan of a Rate Correction measurement on the basis of the Virtual Local Time.c*[\(RS\\_TS\\_00018\)](#page-24-1)*

**Note:** Simply counting [StbM\\_BusSetGlobalTime](#page-128-2) calls (caused by incoming Timesync messages) and deriving the timespan, which has passed from the cycle time, may lead to incorrect results, because the Timesync cycle time is allowed to vary.

The Global Time is only suitable as a time reference for determining the timespan of a Rate Correction measurement, if time leap detection is configured appropriately -

67 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

otherwise time leaps may shorten or lengthen the time interval unacceptably.

Instead the timespan should be determined either

• based on the Virtual Local Time or

uously. The end of a measurement marks the start of the next measurement.

tion of time values for Synchronized or Offset Time Bases.c*[\(RS\\_TS\\_00018\)](#page-24-1)*

<span id="page-66-3"></span>**[SWS\_StbM\_00373]** dFor Rate Correction, the StbM shall evaluate,

• the [TIMELEAP\\_FUTURE](#page-178-6)/ [TIMELEAP\\_PAST](#page-178-7) flags

• the [FALLBACK\\_TIME\\_EXTRAPOLATION](#page-179-2) flag

of each configured Time Base.c*[\(RS\\_TS\\_00018\)](#page-24-1)*

at the start of a measurement.

ment.c*[\(RS\\_TS\\_00018\)](#page-24-1)*

• the [TIME\\_PROGRESSION\\_INCONSISTENCY](#page-179-3) flag and

*[00018\)](#page-24-1)*

• by counting invocations of the main function [StbM\\_MainFunction](#page-150-8)

[mentDuration](#page-221-0) for each configured Time Base.c*[\(RS\\_TS\\_00018\)](#page-24-1)*

[rectionsPerMeasurementDuration](#page-221-0))

relevant data and can be used independently.

• n: zero-based index of the current measurement

[surementDuration](#page-220-1).

[\[SWS\\_StbM\\_00370\]](#page-66-0).

surement duration:

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

following denotation:

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

[TGRx;TVRx]

with

In the latter case, when determining the number of invocations based on [StbMMain-](#page-208-1)[FunctionPeriod](#page-208-1) and [StbMRateCorrectionMeasurementDuration](#page-220-1), it has to be ensured, that the resulting timespan is not shorter than [StbMRateCorrectionMea-](#page-220-1)

**Note:** For implementation details of the timespan measurement refer to Note after

<span id="page-67-2"></span>**[SWS\_StbM\_00368]** dThe StbM shall perform as many simultaneous Rate Correction measurements as configured by parameter [StbMRateCorrectionsPerMeasure-](#page-221-0)

<span id="page-67-1"></span>**[SWS\_StbM\_00367]** dSimultaneous Rate Correction measurements shall be started with a defined offset (ton) to yield Rate Corrections evenly distributed over the mea-

• to<sup>n</sup> = n \* ([StbMRateCorrectionMeasurementDuration](#page-220-1) / [StbMRateCor-](#page-221-0)

**Note:** If a Rate Correction measurement start is delayed e.g. due to a late reception of time values for Synchronized or Offset Time Bases (refer also to [\[SWS\\_StbM\\_00371\]](#page-66-1)) such, that it would coincide with the start of a later simultaneous Rate Correction measurement, then the delayed measurement should be discarded and only the most recent one should be started. That is, only one of the simultaneous measurements is

**Note:** The implementation can, e.g., be realized by storing the relevant time snapshots in chained lists. Alternatively, measurements can be seen as objects, which store their

<span id="page-67-0"></span>**[SWS\_StbM\_00366]** dAt the start of a Rate Correction measurement, the StbM shall store the Updated Rx Time Tuple. The elements of the stored Time Tuple have the

**Note:** This is equivalent to an atomic Time Tuple assigment: [TGStart;TVStart] =

68 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

started at any reception of time values for Synchronized or Offset Time Bases.

• TGStart - Global Time part of the Updated Rx Time Tuple

• TVStart - Virtual Local Time part of the Updated Rx Time Tuple

<span id="page-68-3"></span>**[SWS\_StbM\_00364]** dAt the end of the Rate Correction measurement, the StbM shall store the Updated Rx Time Tuple. The elements of the stored Time Tuple have the

**Note:** This is equivalent to an atomic Time Tuple assigment: [TGStop;TVStop] =

<span id="page-68-1"></span>**[SWS\_StbM\_00361]** dAt the end of a Rate Correction measurement, the StbM shall calculate the resulting correction rate (rrc) for Synchronized Time Bases as shown:

**Note:** To determine the resulting rate deviation the value 1 has to be subtracted from

<span id="page-68-2"></span>**[SWS\_StbM\_00362]** dThe StbM shall use the same value for rrc and rorc until a new

**Note:** A newly calculated Rate Correction rrc or rorc is only applied to following time

<span id="page-68-0"></span>**[SWS\_StbM\_00360]** dAt the end of a Rate Correction measurement, the StbM shall

T GStop − T GStart T VStop − T VStart

**Note:** TGStop and TGStart refer to the Offset value of the Offset Time Base at the end and start of the measurement respectively, not to the corresponding absolute values of the Offset Time Base (i.e., Offset value + value of underlying Synchronized Time Base). Since the Offset value is almost constant over time, TGStop - TGStart is close to

The rate for Offset Time Bases (rorc) would therefore be close to 0, while rrc for Synchronized Time Bases is close to 1 (refer to [\[SWS\\_StbM\\_00361\]](#page-68-1)), if +1 was not added. By adding +1 in the formula for rorc value ranges for rate correction rorc and rrc and the corresponding rate deviation values can be aligned which allows for more generic ex-

However, when doing the actual rate correction for Offset Time Bases the extra +1

69 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

needs to be ignored (refer to [\[SWS\\_StbM\\_00441\]](#page-72-2) and [\[SWS\\_StbM\\_00424\]](#page-75-1))

valid (refer to [\[SWS\\_StbM\\_00569\]](#page-69-1)) value has been calculated.c*[\(RS\\_TS\\_00018\)](#page-24-1)*

calculate the resulting correction rate (rorc) for Offset Time Bases as shown:

rorc =

T GStop − T GStart T VStop − T VStart

• TGStop - Global Time part of the Updated Rx Time Tuple

• TVStop - Virtual Local Time part of the Updated Rx Time Tuple

rrc =

following denotation:

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

calculations.

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

0 for Offset Time Bases.

pressions, e.g. in [\[SWS\\_StbM\\_00355\]](#page-38-1).

rrc.

[TGRx;TVRx]

AUTOSAR CP R23-11

(7.3)

+ 1 (7.4)

<span id="page-69-5"></span>**[SWS\_StbM\_00527]** dThe StbM shall calculate the rate deviation rDev as

<span id="page-69-3"></span>**[SWS\_StbM\_00397]** dFor Synchronized and Offset Time Bases and if [StbMIsSys](#page-212-0)[temWideGlobalTimeMaster](#page-212-0) is set to False, the StbM shall return on invocation of [StbM\\_GetRateDeviation](#page-130-7) the rate deviation rDev, which has been calculated for that

If no rate deviation has been calculated, [StbM\\_GetRateDeviation](#page-130-7) shall return E\_-

<span id="page-69-4"></span>**[SWS\_StbM\_00412]** dFor a Synchronized Time Base the StbM shall use rrc = 1, if a valid correction rate (rrc) has not yet been calculated or is not being calculated (refer

For an Offset Time Base the StbM shall use rorc = 1, if a valid correction rate (rorc) has not yet been calculated or is not being calculated (refer [\[SWS\\_StbM\\_00377\]](#page-65-4)) but shall

then the StbM shall check if the absolute value of the calculated rate deviation exceeds

If the threshold is exceeded, then the StbM shall set the [RATE\\_EXCEEDED](#page-178-8) bit within timeBaseStatus of the Time Base and shall consider the calculated rate deviation

If the threshold is not exceeded, then the StbM shall clear the [RATE\\_EXCEEDED](#page-178-8) bit

<span id="page-69-2"></span>**[SWS\_StbM\_00570]** dIf a valid (refer to [\[SWS\\_StbM\\_00569\]](#page-69-1)) rate correction value has been calculated for a Time Base, then the StbM shall set the bit [RATE\\_CORRECTED](#page-178-3)

**Note:** Only [StbM\\_Init](#page-118-5) will reset the bit [RATE\\_CORRECTED](#page-178-3), i.e., once set, the flag

The Time Slave of a Synchronized or Offset Time Base adjusts its [Local Instance](#page-16-1) [of the Global Time](#page-16-1) to the Global Time as provided by a Time Master. For doing

70 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• rrc -1 for Synchronized Time Bases and

• rorc - 1 for Offset Time Bases.

[\[SWS\\_StbM\\_00377\]](#page-65-4)) but shall be applied.

<span id="page-69-1"></span>**[SWS\_StbM\_00569]** dFor Synchronized Time Bases if

• [StbMIsSystemWideGlobalTimeMaster](#page-212-0) is set to False

• and [StbMRateCorrectionThreshold](#page-221-1) is greater than 0,

the configured value of [StbMRateCorrectionThreshold](#page-221-1).

within timeBaseStatus of the Time Base.c*[\(RS\\_TS\\_00009\)](#page-23-6)*

<span id="page-69-0"></span>**7.12.2 Rate and Offset Correction (for Time Slaves)**

within timeBaseStatus of the Time Base to 1.c*[\(RS\\_TS\\_00009\)](#page-23-6)*

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

NOT\_OK.c*[\(RS\\_TS\\_00018\)](#page-24-1)*

be applied.c*[\(RS\\_TS\\_00018\)](#page-24-1)*

remains set until a reset of the StbM.

Time Base.

as not valid.

so, the StbM has to

• eliminate the difference between the frequency of the local clock and the fre-

• eliminate the [Time Offset](#page-17-2) oSyncDiff between the [Updated Rx Time Tuple](#page-18-3) (

• eliminates rDev by applying the rate correction factor rrc as derived in chapter

i.e., it jumps by the [Time Offset](#page-17-2) oSyncDiff (refer to [Figure](#page-203-1) [9.7\)](#page-203-1).

[MOffsetCorrectionAdaptionInterval](#page-220-0), refer to [Figure](#page-203-1) [9.7\)](#page-203-1).

<span id="page-70-1"></span>**[SWS\_StbM\_00359]** dWhen [StbM\\_BusSetGlobalTime](#page-128-2) is called and if it is not the the very first call of [StbM\\_BusSetGlobalTime](#page-128-2), then the StbM shall calculate [Time](#page-17-2)

For Synchronized and Offset Time Bases [Rate Correction](#page-17-1) and [Offset Correc](#page-17-8)[tion by Rate Adaption](#page-17-8) is only supported if [Rate Correction](#page-17-1) is enabled. If not

[Offset](#page-17-2) oSyncDiff between the Updated Received Time and the Synclocal Time as

enabled, StbM will only do Offset Correction by Jump.

• apply an Offset Correction by Jump, i.e.,

<span id="page-70-2"></span>**[SWS\_StbM\_00588]**{DRAFT} dFor Synchronized or Offset Time Bases

when a [Time Offset](#page-17-2) oSyncDiff is calculated according to [\[SWS\\_StbM\\_00359\]](#page-70-1),

• [Rate Correction](#page-17-1) is disabled, i.e., [StbMRateSource](#page-222-0) is not configured

71 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**–** ["Offset Correction by Jump"](#page-70-0): the time of the [Local Instance of the](#page-16-1) [Global Time](#page-16-1) (TL) 'jumps' to the value of the Updated Rx Time (TGURx),

**–** ["Offset Correction by Rate Adaption"](#page-72-0): the applied [Rate Correction](#page-17-1) rrc is adapted by an additional rate offset roc such that the existing [Time Offset](#page-17-2) oSyncDiff is steadily reduced to zero within a configured time span denoted as [Offset Correction Adaption Interval](#page-16-11) (as configured by [Stb-](#page-220-0)

quency of the clock of the Time Master, referred to as rate deviation rDev

TGRx) and the Global Time of the [SyncLocal Time Tuple](#page-17-6) (TLSync)

while interpolating the [Local Instance of the Global Time](#page-16-1).

• and eliminates the time offset oSyncDiff in two alternative ways:

This chapter specifies how the StbM

• oSyncDiff = TGURx - TLSync

<span id="page-70-0"></span>**7.12.2.1 Offset Correction by Jump**

**–** set value ooc = oSyncDiff

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

then the StbM shall

if

[section](#page-62-0) [7.12](#page-62-0)

**–** and update the [Main Time Tuple](#page-16-4) to the [Updated Rx Time Tuple](#page-18-3)

For Synchronized and Offset Time Base, which have Rate Correction enabled, Offset

when a [Time Offset](#page-17-2) oSyncDiff is calculated according to [\[SWS\\_StbM\\_00359\]](#page-70-1),

• [Rate Correction](#page-17-1) is enabled, i.e., [StbMRateSource](#page-222-0) is configured)

**–** and update the [Main Time Tuple](#page-16-4) to the [Updated Rx Time Tuple](#page-18-3)

If the [Time Offset](#page-17-2) is too big to be smoothly reduced to zero within a configured time

when a [Time Offset](#page-17-2) oSyncDiff is calculated according to [\[SWS\\_StbM\\_00359\]](#page-70-1)

• [Rate Correction](#page-17-1) is enabled, i.e., [StbMRateSource](#page-222-0) is configured

• and absolute value abs(oSyncDiff) is equal or greater than [StbMOffsetCorrec-](#page-220-2)

72 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• and [StbMOffsetCorrectionJumpThreshold](#page-220-2) is set to 0

• and apply no [Offset Correction by Rate Adaption](#page-17-8), i.e.,

∗ for Synchronized Time Bases: set r = rrc

∗ for Offset Time Bases: set r = (rorc - 1)

span, the StbM will do a Offset Correction by Jump.

<span id="page-71-1"></span>**[SWS\_StbM\_00440]** dFor Synchronized Time Bases

• and apply no [Rate Correction](#page-17-1), i.e.,

**–** for Offset Time Bases: set r = 0

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

then the StbM shall

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

then the StbM shall

and if

and if

**–** for Synchronized Time Bases: set r = 1

Correction by Rate Adaption can be switched on or off.

• apply an Offset Correction by Jump, i.e.,

**–** set value ooc = oSyncDiff

**–** set roc = 0

**–** and with that

[tionJumpThreshold](#page-220-2),

<span id="page-71-0"></span>**[SWS\_StbM\_00400]** dFor Synchronized or Offset Time Bases

• apply an Offset Correction by Jump, i.e.,

**–** and update the [Main Time Tuple](#page-16-4) to the [Updated Rx Time Tuple](#page-18-3)

• and apply no [Offset Correction by Rate Adaption](#page-17-8), i.e.,

when a [Time Offset](#page-17-2) oSyncDiff is calculated according to [\[SWS\\_StbM\\_00359\]](#page-70-1),

• [Rate Correction](#page-17-1) is enabled, i.e., [StbMRateSource](#page-222-0) is configured

• and apply no [Offset Correction by Rate Adaption](#page-17-8), i.e.,

when a [Time Offset](#page-17-2) oSyncDiff is calculated according to [\[SWS\\_StbM\\_00359\]](#page-70-1),

• [Rate Correction](#page-17-1) is enabled, i.e., [StbMRateSource](#page-222-0) is configured

• and absolute value abs(oSyncDiff) is less than [StbMOffsetCorrection-](#page-220-2)

73 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• and absolute value abs(oSyncDiff) is equal or greater than [StbMOffsetCorrec-](#page-220-2)

**–** and update the [Main Time Tuple](#page-16-4) to the [Updated Rx Time Tuple](#page-18-3)

**–** set value ooc = oSyncDiff

**–** and with that set r = rrc

[tionJumpThreshold](#page-220-2),

**–** set value ooc = oSyncDiff

**–** and with that r = rorc - 1

<span id="page-72-0"></span>**7.12.2.2 Offset Correction by Rate Adaption**

<span id="page-72-1"></span>**[SWS\_StbM\_00356]** dFor Synchronized or Offset Time Bases

<span id="page-72-2"></span>**[SWS\_StbM\_00441]** dFor Offset Time Bases

• apply an Offset Correction by Jump, i.e.,

**–** set roc = 0

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

then the StbM shall

**–** roc = 0

[JumpThreshold](#page-220-2),

then the StbM shall

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

and if

and if

• start the [Offset Correction Adaption Interval](#page-16-11)

• update the [Applied Rate](#page-16-8) r accordingly, i.e.,

**–** for Synchronized Time Bases: r = rrc + roc

• and apply no Offset Correction by Jump, i.e.,

<span id="page-73-0"></span>**[SWS\_StbM\_00353]** dFor a Synchronized or Offset Time Base

**–** for Offset Time Bases: r = (rorc - 1) + roc

**–** set value ooc = 0

c*[\(RS\\_TS\\_00018,](#page-24-1) [RS\\_TS\\_00019\)](#page-25-5)*

[\[SWS\\_StbM\\_00356\]](#page-72-1) for start condition),

1. by using, according to [\[SWS\\_StbM\\_00356\]](#page-72-1),

• r = rrc + roc for Synchronized Time Bases

• or r = (rorc - 1) + roc for Offset Time Bases

then the StbM shall in that order:

[Adaption](#page-17-8).

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

[val](#page-220-0)

roc = oSyncDiff / [StbMOffsetCorrectionAdaptionInterval](#page-220-0),

• calculate a new value for the [Offset Correction by Rate Adaption](#page-17-8) as

**–** and update the [Main Time Tuple](#page-16-4) to the [SyncLocal Time Tuple](#page-17-6)

if StbM does not use a [Disciplined HW Clock](#page-16-3) to maintain the [Local Instance](#page-16-1)

and when the [Offset Correction Adaption Interval](#page-16-11) expires (refer to

update the [Main Time Tuple](#page-16-4) [TLMain, TVMain] in an atomic sequence as:

• TVMain = TVMain + [StbMOffsetCorrectionAdaptionInterval](#page-220-0)

• and TLMain = TLMain + r \* [StbMOffsetCorrectionAdaptionInterval](#page-220-0)

2. and then set roc = 0, i.e., no longer apply an [Offset Correction by Rate](#page-17-8)

**Note:** This assumes no update of the [Main Time Tuple](#page-16-4) has occured due to e.g. another Sync/FollowUp message pair being processed by the TimeSync module.

**Note:** "atomic sequence" means, that the two members of the Time Tuple need to be updated by an atomic, i.e., non-interruptable, operation, such that it remains consistent.

**Note:** If [Local Instance of the Global Time](#page-16-1) TL is not derived from a disciplined HW clock the StbM needs to update the [Main Time Tuple](#page-16-4) according to [\[SWS\\_StbM\\_00353\]](#page-73-0) after expiration of [StbMOffsetCorrectionAdaptionInter-](#page-220-0)

74 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[of the Global Time](#page-16-1) (container [StbMDisciplinedClock](#page-227-1) not configured),

• either in the next [StbM\\_GetCurrentTime](#page-119-4) (i.e., [StbM\\_GetCurrentTime](#page-119-4) will calculate first a new [Main Time Tuple](#page-16-4) and then based on that the Time Tuple

If [Local Instance of the Global Time](#page-16-1) TL is derived from a [Disciplined](#page-16-3) [HW Clock](#page-16-3) the StbM needs to update that HW clock immediately once a new r has

<span id="page-74-1"></span>**[SWS\_StbM\_00587]**{DRAFT} dIf StbM uses a [Disciplined HW Clock](#page-16-3) to maintain the [Local Instance of the Global Time](#page-16-1) (container [StbMDisciplined-](#page-227-1)

and when the [Offset Correction Adaption Interval](#page-16-11) expires (refer to

then the StbM shall and no longer apply an [Offset Correction by Rate Adap](#page-17-8)[tion](#page-17-8), i.e., set roc = 0, and with that update the [Applied Rate](#page-16-8) r = rrcc*[\(RS\\_TS\\_00018\)](#page-24-1)*

<span id="page-74-0"></span>**[SWS\_StbM\_00586]**{DRAFT} dIf StbM uses a [Disciplined HW Clock](#page-16-3) to maintain the [Local Instance of the Global Time](#page-16-1) (container [StbMDisciplined-](#page-227-1)

• **–** a new [Rx Time Tuple](#page-17-5) (TGRx) via [StbM\\_BusSetGlobalTime](#page-128-2) has been

**–** or the [Offset Correction Adaption Interval](#page-16-11) has expired

then the StbM shall update the [Disciplined HW Clock](#page-16-3) by calling EthIf\_SetPhc-

**Note:** It is assumed, that the r and ooc change simultaneaously and that the StbM will call EthIf\_SetPhcCorrection only once within [StbM\\_BusSetGlobalTime](#page-128-2) up-

75 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• parameter rateDeviation of EthIf\_SetPhcCorrection set to r - 1

• and parameter offset of EthIf\_SetPhcCorrection set to ooc

**–** a new [Applied Rate](#page-16-8) r (if [Rate Correction](#page-17-1) is enabled)

**–** and a new [Offset Correction](#page-16-10) ooc

dating the rate and offset at the same time.

been set after [Offset Correction Adaption Interval](#page-16-11) has expired.

Imprecisions arising from using Rate Adaption have to be considered by the user.

[TL, TV])

[Clock](#page-227-1) configured),

[Clock](#page-227-1) configured),

received

are calculated

Correction with

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

when

• and

• or in the next Main Function

[\[SWS\\_StbM\\_00356\]](#page-72-1) for start condition),

depending on which of the two events occurs first.

<span id="page-75-0"></span>**7.12.3 Time Extrapolation and Rate Correction for Global Time Masters**

Time Bases (including Pure Local Time Bases).

• r = rrc for for Synchronized Time Bases

• r = (rorc - 1) for for Offset Time Bases

time sources (e.g., GPS).

[Time](#page-16-1) (TL) for a Time Base

ported.

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

*[00018\)](#page-24-1)*

*[00018\)](#page-24-1)*

set rrc = 1.

[Time](#page-119-4)).

Offset Correction is not supported by Global Time Masters

Rate correction in Global Time Masters can be applied to Synchronized and Offset

Use cases are setting the rate of a Pure Local Time Base to the rate of a received Synchronized Time Base or adjusting the rate of Synchronized Time Bases to external

Rate correction is applied by setting a correction factor which the StbM uses to correct the Time Base's time whenever it is read (e.g., in the scope of [StbM\\_GetCurrent-](#page-119-4)

As a Global Time Master the StbM derives the [Local Instance of the Global](#page-16-1)

[\[SWS\\_StbM\\_00355\]](#page-38-1), if no [Disciplined HW Clock](#page-16-3) is supported.

[HW Clock](#page-16-3) is not supported ([StbMDisciplinedClock](#page-227-1) not configured),

• by extrapolation based on the [Main Time Tuple](#page-16-4), the current value of the [Virtual Local Time](#page-18-1) and the [Applied Rate](#page-16-8) value according to

• by reading the [Disciplined HW Clock](#page-16-3), if [Disciplined HW Clock](#page-16-3) is sup-

<span id="page-75-1"></span>**[SWS\_StbM\_00424]** dFor a Global Time Master of a Time Base if a [Disciplined](#page-16-3)

then the StbM shall calculate the [Local Instance of the Global Time](#page-16-1) (TL) of a Time Base according to [\[SWS\\_StbM\\_00355\]](#page-38-1), where the [Applied Rate](#page-16-8) r is set to

<span id="page-75-3"></span>**[SWS\_StbM\_00581]**{DRAFT} dFor a Global Time Master of a Synchronized Time Base and for a Pure Local Time Base if [StbMAllowMasterRateCorrection](#page-219-1) equals FALSE, then the StbM shall set the value of the [Rate Correction](#page-17-1) rrc = 1.c*[\(RS\\_TS\\_-](#page-24-1)*

<span id="page-75-4"></span>**[SWS\_StbM\_00582]**{DRAFT} dFor a Global Time Master of an Offset Time Base if [StbMAllowMasterRateCorrection](#page-219-1) equals FALSE, then the StbM shall set the value of the [Rate Correction of the Offset Time Base](#page-17-3) rorc = 1c*[\(RS\\_TS\\_-](#page-24-1)*

<span id="page-75-2"></span>**[SWS\_StbM\_00431]** dFor the Time Master of a Synchronized Time Base and a Pure Local Time Base if a valid correction rate (rrc) has not yet been set, then the StbM shall

76 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

For the Time Master of an Offset Time Base if a valid correction rate (rorc) has not yet been set, then the StbM shall use a rate correction of rorc = 1 for for time progression.c

<span id="page-76-1"></span>**[SWS\_StbM\_00396]** dIf the absolute value of the parameter [rateDeviation](#page-131-6) of [StbM\\_SetRateCorrection](#page-130-6) is greater than [StbMMasterRateDeviationMax](#page-219-2), then when [StbM\\_SetRateCorrection](#page-130-6) is called, the StbM shall limit the rate deviation

• either (+[StbMMasterRateDeviationMax](#page-219-2)), if [rateDeviation](#page-131-6) is positive

<span id="page-76-0"></span>**[SWS\_StbM\_00395]** dIf [StbMAllowMasterRateCorrection](#page-219-1) equals FALSE,then [StbM\\_SetRateCorrection](#page-130-6) shall do nothing and return E\_NOT\_OK.c*[\(RS\\_TS\\_-](#page-24-1)*

• and a [Disciplined HW Clock](#page-16-3) is not supported ([StbMDisciplinedClock](#page-227-1)

2. calculate the [Local Instance of the Global Time](#page-16-1) (TLTemp) for TVTemp ac-

3. update the current [Main Time Tuple](#page-16-4) with the values of the temporary Time

with [rateDeviation](#page-131-6) of [StbM\\_SetRateCorrection](#page-130-6) limited according to

77 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• or (-[StbMMasterRateDeviationMax](#page-219-2)), if [rateDeviation](#page-131-6) is negative

<span id="page-76-3"></span>**[SWS\_StbM\_00583]**{DRAFT} dFor a Global Time Master of a Time Base

• [StbMAllowMasterRateCorrection](#page-219-1) equals TRUE

1. get the current [Virtual Local Time](#page-18-1) (TVTemp)

4. update the [Applied Rate](#page-16-8) r by setting it to

• rrc = [rateDeviation](#page-131-6) for Synchronized Time Bases

• rorc = ([rateDeviation](#page-131-6) + 1) for Offset Time Bases

<span id="page-76-2"></span>**[SWS\_StbM\_00580]**{DRAFT} dFor a Global Time Master for a Time Base

• [StbMAllowMasterRateCorrection](#page-219-1) equals TRUE

value as handed over by parameter [rateDeviation](#page-131-6) to

*[\(RS\\_TS\\_00018\)](#page-24-1)*

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

not configured),

then the StbM shall in that order

Tuple [TLTemp, TVTemp]

[\[SWS\\_StbM\\_00396\]](#page-76-1)

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

if

when [StbM\\_SetRateCorrection](#page-130-6) is called,

cording to [\[SWS\\_StbM\\_00424\]](#page-75-1)

*[00018\)](#page-24-1)*

if

• and a [Disciplined HW Clock](#page-16-3) is supported ([StbMDisciplinedClock](#page-227-1) is

with [rateDeviation](#page-131-6) of [StbM\\_SetRateCorrection](#page-130-6) limited according to

• then update the [Disciplined HW Clock](#page-16-3) by calling EthIf\_SetPhcCorrec-

**–** and parameter offset of EthIf\_SetPhcCorrection set to 0

**Note:** If aligning the rate of one Time Base to the rate of another one, it is possible to get the [Rate Deviation](#page-17-4) via [StbM\\_GetRateDeviation](#page-130-7) and pass that value as

<span id="page-77-0"></span>**[SWS\_StbM\_00411]**{OBSOLETE} dIf [StbMAllowMasterRateCorrection](#page-219-1) equals True and a valid rate correction value has been set, then the StbM shall apply rate

<span id="page-77-1"></span>**[SWS\_StbM\_00442]**{OBSOLETE} dFor Synchronized Time Bases the Main Time Tu-

Upon invocation of [StbM\\_SetRateCorrection](#page-130-6) the StbM shall calculate a temporary Time Tuple according to [\[SWS\\_StbM\\_00424\]](#page-75-1) and replace the Main Time Tuple by this temporary Time Tuple. For calculation of the temporary Time Tuple StbM shall use the r value, which is valid before it is updated by current call of [StbM\\_SetRateCorrec-](#page-130-6)

<span id="page-77-2"></span>**[SWS\_StbM\_00443]**{OBSOLETE} dFor Offset Time Bases the Main Time Tuple shall be updated according to [\[SWS\\_StbM\\_00441\]](#page-72-2), [\[SWS\\_StbM\\_00190\]](#page-51-4) and

Upon invocation of [StbM\\_SetRateCorrection](#page-130-6) the StbM shall calculate a temporary Time Tuple according to [\[SWS\\_StbM\\_00424\]](#page-75-1) and replace the Main Time Tuple by this temporary Time Tuple. For calculation of the temporary Time Tuple StbM shall use the r value, which is valid before it is updated by current call of [StbM\\_SetRateCorrec-](#page-130-6)

78 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

ple shall be updated according to [\[SWS\\_StbM\\_00440\]](#page-71-1) and [\[SWS\\_StbM\\_00342\]](#page-47-1).

**–** parameter rateDeviation of EthIf\_SetPhcCorrection set to (r - 1)

configured),

[\[SWS\\_StbM\\_00396\]](#page-76-1)

argument to [StbM\\_SetRateCorrection](#page-130-6).

correction to a Time Base.c*[\(RS\\_TS\\_00018\)](#page-24-1)*

then the StbM shall

tion with

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

[tion](#page-130-6).c*[\(RS\\_TS\\_00018\)](#page-24-1)*

[\[SWS\\_StbM\\_00304\]](#page-51-6).

[tion](#page-130-6).c*[\(RS\\_TS\\_00018\)](#page-24-1)*

when [StbM\\_SetRateCorrection](#page-130-6) is called,

• update the [Applied Rate](#page-16-8) r by setting it to

**–** rrc = [rateDeviation](#page-131-6) for Synchronized Time Bases

**–** rorc = ([rateDeviation](#page-131-6) + 1) for Offset Time Bases

<span id="page-78-1"></span>**[SWS\_StbM\_00568]** dUpon a valid invocation of [StbM\\_SetRateCorrection](#page-130-6) the StbM shall set the [RATE\\_CORRECTED](#page-178-3) bit of the status (timeBaseStatus) of the cor-

**Note:** Only [StbM\\_Init](#page-118-5) will reset the bit [RATE\\_CORRECTED](#page-178-3), i.e., once set, the flag

on invocation of [StbM\\_GetRateDeviation](#page-130-7) the StbM shall return the current rate

If no rate deviation has been set, [StbM\\_GetRateDeviation](#page-130-7) shall return E\_NOT\_OK.c

The StbM provides an API to clone a Time Base (denoted as Source Time Base) by copying its current value, User Data and rate correction to another Time Base (denoted as Destination Time Base). The cloning API avoids loss of precision when copying the Time Bases. Possible use cases for cloning are fallback scenarios as well as

The StbM will clone the Time Base only if the Source Time Base's current status

The StbM supports cloning for Synchronized and Pure Local Time Bases. Offset Time

<span id="page-78-3"></span>**[SWS\_StbM\_00530]** dFor Synchronized Time Bases and Pure Local Time Bases upon

79 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**–** the Destination Time Base (given by input parameter [timeBaseId](#page-133-5)) and

**–** the Source Time Base (given by configuration parameter [StbMSource-](#page-217-1)

matches certain criteria (e.g., if no timeleap or timeout is present).

[TimeBase](#page-217-1) of the given Destination Time Base)

• and then check the [DEFERRED\\_COPY](#page-185-4) flag in [cloneCfg](#page-133-6).

• then derive a [Source;Destination] time tuple from the Time Bases

invocation of [StbM\\_CloneTimeBase](#page-133-4), the StbM shall

If the [DEFERRED\\_COPY](#page-185-4) flag is set, the StbM shall

**–** if [StbMIsSystemWideGlobalTimeMaster](#page-212-0) equals TRUE

responding Time Base to 1.c*[\(RS\\_TS\\_00009\)](#page-23-6)*

• For Synchronized and Offset Time Bases,

remains set until a reset of the StbM.

• and for Pure Local Time Bases

<span id="page-78-0"></span>**7.13 Time Base Cloning**

<span id="page-78-2"></span>**[SWS\_StbM\_00422]** d

deviation.

*[\(RS\\_TS\\_00018\)](#page-24-1)*

redundancy.

Bases are not supported.

• first determine

• store the clone request together with the parameters passed by [StbM\\_Clone-](#page-133-4)

• replace any pending deferred clone request of the same [Source;Destination]

• remove any pending deferred clone request of the same [Source;Destination]

<span id="page-79-0"></span>**[SWS\_StbM\_00531]** dFor Synchronized Time Bases, which are configured as a source of a clone operation, the StbM shall check on every change of the [TIMEOUT](#page-178-4) bit in the

If such a pending deferred clone request exists it shall be removed.c*[\(RS\\_TS\\_00038\)](#page-27-6)*

**Note:** As a result any pending deferred clone request is removed when the related

If the Source Time Base is already in [TIMEOUT](#page-178-4) state when [StbM\\_CloneTimeBase](#page-133-4) is invoked with the [DEFERRED\\_COPY](#page-185-4) flag being set, then the effect of removing the request when leaving the [TIMEOUT](#page-178-4) state later on is equivalent to not storing the pending

<span id="page-79-1"></span>**[SWS\_StbM\_00532]** dFor Synchronized Time Bases, which are configured as a source of a clone operation, the StbM shall check on every invocation of [StbM\\_BusSetGlob-](#page-128-2)

If such a pending deferred clone request exists it shall be processed once [StbM\\_Bus-](#page-128-2)[SetGlobalTime](#page-128-2) has been processed completely, i.e., the Time Base Status has been updated, the Updated Rx Time Tuple has been subject to rate correction calculations

After processing the pending deferred clone request it shall be removed.c*[\(RS\\_TS\\_-](#page-27-6)*

**Note:** [Figure](#page-48-1) [7.4](#page-48-1) illustrates the sequence of Time Tuple updates upon invocation of

<span id="page-79-2"></span>**[SWS\_StbM\_00533]** dTo process an immediate or deferred clone request the StbM shall first mask (logical AND) the current Time Base Status with the [statusMask](#page-133-7)

If the masked value is equal to the [statusValue](#page-133-8) parameter of the clone request, the

80 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

and the Main Time Tuple has been overwritten by the Updated Rx Time Tuple.

[TimeBase](#page-133-4) as 'deferred' and

• return E\_OK.

tuple and

c*[\(RS\\_TS\\_00038\)](#page-27-6)*

tuple by the actual deferred clone request

If the [DEFERRED\\_COPY](#page-185-4) flag is not set, the StbM shall

timeBaseStatus if a pending deferred clone request exists.

• immediately process the clone request.

Source Time Base enters [TIMEOUT](#page-178-4) state.

[alTime](#page-128-2) if a pending deferred clone request exists.

deferred clone request at all.

[StbM\\_BusSetGlobalTime](#page-128-2)

parameter of the clone request.

StbM shall perform the clone operation.

*[00038\)](#page-27-6)*

When processing an immediate clone request in the course of [StbM\\_CloneTime-](#page-133-4)[Base](#page-133-4), the StbM shall return E\_OK if the clone request was successfully performed,

<span id="page-80-0"></span>**[SWS\_StbM\_00534]** dIf a [Disciplined HW Clock](#page-16-3) is not supported ([StbMDisci](#page-227-1)[plinedClock](#page-227-1) not configured), when performing the clone operation, then the StbM

If both, Source and Destination Time Base, are using the same Virtual Local Time

• retrieve the current Virtual Local Time TVSource for the Source Time Base

• establish a protection against interruptions and run the next two steps directly

• retrieve the current Virtual Local Time TVDestination for the Destination Time Base

• create a Time Tuple [TLSource;TVDestination] which then replaces the Main Time Tu-

<span id="page-80-3"></span>**[SWS\_StbM\_00585]**{DRAFT} dIf a [Disciplined HW Clock](#page-16-3) is supported ([Stb-](#page-227-1)

The StbM shall copy TLSource to TLDestination by executing the following to steps in an

• retrieve the current [Local Instance of the Global Time](#page-16-1) TLSource for the

• set the [Local Instance of the Global Time](#page-16-1) TLDestination for the Destina-

<span id="page-80-2"></span>**[SWS\_StbM\_00584]**{DRAFT} dWhen performing the clone operation the StbM shall copy the User Bytes of the Source Time Base to the ones of the Destination Time

<span id="page-80-1"></span>**[SWS\_StbM\_00535]** dWhen performing the clone operation the StbM shall check the

81 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

when performing the clone operation the StbM shall copy the Time Base value.

Source, then the Main Time Tuple shall be copied, otherwise the StbM shall

• the protection against interruptions can be removed now

• determine a temporary Time Tuple [TLSource;TVSource]

Source Time Base by calling EthIf\_GetPhcTime

flag [APPLY\\_RATE](#page-185-8) of the [cloneCfg](#page-133-6) parameter of the clone request.

tion Time Base by calling EthIf\_SetPhcTime

otherwise the StbM shall return E\_NOT\_OK.c*[\(RS\\_TS\\_00038\)](#page-27-6)*

shall copy the Time Base value as follows:

ple of the Destination Time Base.

[MDisciplinedClock](#page-227-1) is configured),

atomic, i.e., uninterruptable sequence

• the [APPLY\\_RATE](#page-185-8) flag is set

afterwards:

c*[\(RS\\_TS\\_00038\)](#page-27-6)*

c*[\(RS\\_TS\\_00038\)](#page-27-6)*

If

Basec*[\(RS\\_TS\\_00038\)](#page-27-6)*

• and a valid rate correction has been calculated for the Source Time Base (i.e., the bit [RATE\\_CORRECTED](#page-178-3) in the Time Base Status of the Source Time Base is

then the StbM shall copy the Rate Correction value and the value of the [RATE\\_COR-](#page-178-3)[RECTED](#page-178-3) flag of the Source Time Base to the Time Base Status (timeBaseStatus) of

• and no valid rate correction has been calculated for the Source Time Base (i.e., the bit [RATE\\_CORRECTED](#page-178-3) in the Time Base Status of the Source Time Base is

then the StbM shall only copy the value of the [RATE\\_CORRECTED](#page-178-3) flag of the Source Time Base to the Time Base Status (timeBaseStatus) of the Destination Time Base.

**Note:** The Destination Time Base will apply the Rate Correction value only if [StbMAl-](#page-219-1)

<span id="page-81-2"></span>**[SWS\_StbM\_00536]** dWhen performing the clone operation the StbM shall check the

If the flag is set, StbM shall increment the timeBaseUpdateCounter of the Destination Time Base after having copied the Time Base value and User Data to the Destination Time Base (refer to [\[SWS\\_StbM\\_00534\]](#page-80-0)) to force an immediate transmission of

**Note:** If [IMMEDIATE\\_TX](#page-185-5) flag is not set, the Destination Time Base will be transmitted on the bus with the next cyclic transmission of the corresponding Timesync module(s).

For a Pure Local Time Base the [IMMEDIATE\\_TX](#page-185-5) flag has no effect since Pure Local

The StbM allows Notification Customers (i.e., SW-Cs or other BSW modules) either to register to be notified of status change events for a Time Base or to be notified if an

The StbM allows Notification Customers to register to be notified if a Customer specific

82 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

flag [IMMEDIATE\\_TX](#page-185-5) of the [cloneCfg](#page-133-6) parameter of the clone request.

set),

not set),

c*[\(RS\\_TS\\_00038\)](#page-27-6)*

alarm expires.

alarm expires.

<span id="page-81-1"></span>**7.14.1 Time Notifications**

If

the Destination Time Base.

• the [APPLY\\_RATE](#page-185-8) flag is set

[lowMasterRateCorrection](#page-219-1) is set to TRUE.

the Time Base on the bus.c*[\(RS\\_TS\\_00038\)](#page-27-6)*

<span id="page-81-0"></span>**7.14 Notification of Customers**

Time Bases don't have a timeBaseUpdateCounter.

**Figure 7.8: Basic mechanism of Time Notification**

<span id="page-82-2"></span>**[SWS\_StbM\_00421]** dIf any [StbMNotificationCustomer](#page-237-1) is configured, the StbM shall use one additional GPT source (referenced by [StbMGptTimerRef](#page-210-0)), which is not

<span id="page-82-0"></span>**[SWS\_StbM\_00270]** dOn invocation of [StbM\\_StartTimer](#page-134-6) for a Time Notification Customer of a Time Base the StbM shall calculate the time CustomerTimerExpire Time when that Customer Timer will expire based on the corresponding Time Base. If a Customer Timer for the same Customer is already running, [StbM\\_StartTimer](#page-134-6)

<span id="page-82-1"></span>**[SWS\_StbM\_00335]** dFor currently active Time Notification Customers the StbM shall cyclically calculate and monitor in its [StbM\\_MainFunction](#page-150-8) the difference between the current value of the corresponding Time Base and the expiration time Customer

**Note:** Cyclic recalculation accounts for asynchronous updates of the Time Base e.g.

83 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

used for other purposes.c*[\(RS\\_TS\\_00017\)](#page-24-0)*

shall return E\_NOT\_OK.c*[\(RS\\_TS\\_00017\)](#page-24-0)*

TimerExpireTime.c*[\(RS\\_TS\\_00017\)](#page-24-0)*

by [StbM\\_BusSetGlobalTime](#page-128-2).

<span id="page-83-1"></span>**[SWS\_StbM\_00336]** dA time interval [StbMTimerStartThreshold](#page-209-1) before a Customer Timer expires, the StbM shall calculate the time difference between Customer

The StbM shall then start a GPT timer via Gpt\_StartTimer to be notified, when the

**Note:** [StbMTimerStartThreshold](#page-209-1) should be set to a value greater than [StbM-](#page-208-1)

If the GPT timer expires for a Time Notification Customer, StbM\_TimerCallback is

<span id="page-83-0"></span>**[SWS\_StbM\_00271]** dUpon invocation of StbM\_TimerCallback, the StbM shall calculate the time difference between CustomerTimerExpireTime and the current

If the calculated time difference exceeds the value range of the [deviationTime](#page-154-6) parameter of [<Customer>\\_TimeNotificationCallback<TimeBase>](#page-154-7) the returned time difference shall be limited to either the maximum negative or the maximum posi-

• the StbM shall call the function [<Customer>\\_TimeNotificationCallback](#page-154-7)

• the StbM shall call the service operation [NotifyTime](#page-169-2) of the required port [Glob-](#page-159-7)

to inform the corresponding Time Notification Customer and return the value of the

**Note:** StbM\_TimerCallback is called in interrupt context. The operation [Noti](#page-169-2)[fyTime](#page-169-2) may however only be called from task context. Therefore, the StbM has to decouple the interrupt context from the task context (e.g. by triggering an External TriggerOccurredEvent). The details are considered to be implementation spe-

**Note:** The StbM\_TimerCallback notification function, which is implemented by the StbM and called by the Gpt, conforms to the Gpt\_Notification\_<channel> prototype. The configured notification function StbM\_TimerCallback is declared via Gpt

<span id="page-83-2"></span>**[SWS\_StbM\_00432]** dWhen the StbM detects for an active customer, while monitoring

84 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

the difference to CustomerTimerExpireTime (see [\[SWS\\_StbM\\_00335\]](#page-82-1)), that

• the CustomerTimerExpireTime has already been passed and

• the GPT timer has not yet been started,

calculated time difference in the parameter [deviationTime](#page-169-3).c*[\(RS\\_TS\\_00017\)](#page-24-0)*

TimerExpireTime and the current value of the corresponding Time Base.

[MainFunctionPeriod](#page-208-1) to account for the jitter of the [StbM\\_MainFunction](#page-150-8).

time difference has elapsed.c*[\(RS\\_TS\\_00017\)](#page-24-0)*

value of the corresponding Time Base.

tive value of type [StbM\\_TimeDiffType](#page-184-4)).

If [StbMTimeNotificationCallback](#page-237-2) is not NULL,

called by the GPT.

[<TimeBase>](#page-154-7)

[alTime\\_TimeEvent](#page-159-7)

else

cific.

header.

the StbM shall call [<Customer>\\_TimeNotificationCallback<TimeBase>](#page-154-7) im-

**Note:** The scenario that CustomerTimerExpireTime expires while GPT timer is not yet started may occur, when the Time Base jumps over the expiration time (i.e., Customer TimerExpireTime) due to an invocation of [StbM\\_BusSetGlobalTime](#page-128-2) but the GPT

**Note:** If GPT timer is already running, StbM will call [<Customer>\\_TimeNotifica-](#page-154-7)

**Note:** "immediately" means, that the StbM calls [<Customer>\\_TimeNotification-](#page-154-7)[Callback<TimeBase>](#page-154-7) within the same main function call in which it detects, that CustomerTimerExpireTime has already been passed. So, in this case [<Cus](#page-154-7)[tomer>\\_TimeNotificationCallback<TimeBase>](#page-154-7) is called from task context.

<span id="page-84-2"></span>**[SWS\_StbM\_00337]** dIf multiple Customer Timers run and expire within the same interval [StbMTimerStartThreshold](#page-209-1), the StbM shall calculate all expiry points within the [StbMTimerStartThreshold](#page-209-1) interval and re-start the same GPT timer for next

**Caveat:** If a [StbM\\_BusSetGlobalTime](#page-128-2) function call occurs and updates the Time Base, for which a GPT timer is running, the newly received Global Time value could be in the future relative to the Local Time of the Time Base. Depending on how far, that value is in the future, it could mean, that the timer expires too late (based on the new

The StbM allows Notification Customers to register to be notified of status change events for a Time Base. The StbM tracks for each registered Notification Customer the occurence of various Time Base related events. Notification Customers can configure the StbM such, that they will be informed by a notification callback, if one or more

• If parameter [StbMNotificationInterface](#page-213-0) is set to either [SR\\_INTERFACE](#page-213-1) or [CALLBACK\\_AND\\_SR\\_INTERFACE](#page-213-2), the StbM shall notify the application via the

• If parameter [StbMNotificationInterface](#page-213-0) is set to either [CALLBACK](#page-213-3) or [CALLBACK\\_AND\\_SR\\_INTERFACE](#page-213-2), the StbM shall use the callback [Status-](#page-153-4)[NotificationCallback<TimeBase>](#page-153-4) to notify a CDD about status related

• If parameter [StbMNotificationInterface](#page-213-0) is set to [NO\\_NOTIFICATION](#page-213-4) the

85 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-84-1"></span>**[SWS\_StbM\_00277]** dFor Synchronized, Offset and Pure Local Time Bases:

notification mechanism shall be disabled for the given Time Base.

StatusNotification service interface.

expiry point after the previous expiry point has been reached.c*[\(RS\\_TS\\_00017\)](#page-24-0)*

[tionCallback<TimeBase>](#page-154-7) only when GPT timer expires.

mediately.c*[\(RS\\_TS\\_00017\)](#page-24-0)*

timer was not yet started.

Global Time).

events occur.

events.

<span id="page-84-0"></span>**7.14.2 Status Notifications**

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

The callback [StatusNotificationCallback<TimeBase>](#page-153-4) shall be set via configuration parameter [StbMNotificationInterface](#page-213-0).c*[\(RS\\_TS\\_00037,](#page-26-1) [RS\\_TS\\_00016\)](#page-24-7)*

<span id="page-85-2"></span>**[SWS\_StbM\_00526]** dThe StbM shall call the Status Notification callback from [StbM\\_-](#page-150-8)

**Note:** Since a Status Notification is triggered inside [StbM\\_MainFunction](#page-150-8), the other functions like e.g [StbM\\_GetTimeBaseStatus](#page-132-5) might detect a timeout condition sooner than the corresponding Status Notification is actually triggered. Such a delayed

<span id="page-85-0"></span>**[SWS\_StbM\_00279]** dFor each Time Base the StbM has a configurable mask [StbM-](#page-214-2)[StatusNotificationMask](#page-214-2), which allows to mask individually status event notifica-

[EV\\_GLOBAL\\_TIME](#page-179-4) 1: [GLOBAL\\_TIME\\_BASE](#page-178-2) in timeBaseStatus

[EV\\_TIMELEAP\\_FUTURE](#page-179-7) 1: [TIMELEAP\\_FUTURE](#page-178-6) bit in timeBaseStatus

[EV\\_TIMELEAP\\_FUTURE\\_REMOVED](#page-179-8) 1: [TIMELEAP\\_FUTURE](#page-178-6) bit in timeBaseStatus

[EV\\_TIMELEAP\\_PAST](#page-179-9) 1: [TIMELEAP\\_PAST](#page-178-7) bit in timeBaseStatus

[EV\\_TIMELEAP\\_PAST\\_REMOVED](#page-180-0) 1: [TIMELEAP\\_PAST](#page-178-7) bit in timeBaseStatus

[EV\\_SYNC\\_TO\\_SUBDOMAIN](#page-180-1) 1: [SYNC\\_TO\\_GATEWAY](#page-178-5) bit in timeBaseStatus

[EV\\_SYNC\\_TO\\_GLOBAL\\_MASTER](#page-180-2) 1: [SYNC\\_TO\\_GATEWAY](#page-178-5) bit in timeBaseStatus

[EV\\_RESYNC](#page-180-3) 1: resynchronization has occurred and

[EV\\_RATECORRECTION](#page-180-4) 1: a valid rate correction (not beyond limits)

[EV\\_RATE\\_EXCEEDED](#page-180-5) 1: an invalid rate correction (beyond limits)

86 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[EV\\_PDELAY\\_EXCEEDED](#page-180-6) 1: [PDELAY\\_EXCEEDED](#page-178-9) bit in timeBaseStatus

[EV\\_TIMEOUT\\_OCCURRED](#page-179-5) 1: [TIMEOUT](#page-178-4) bit in timeBaseStatus

[EV\\_TIMEOUT\\_REMOVED](#page-179-6) 1: [TIMEOUT](#page-178-4) bit in timeBaseStatus

**Status Event Name Status Event Set Condition**

[MainFunction](#page-150-8).c*[\(RS\\_TS\\_00037,](#page-26-1) [RS\\_TS\\_00016\)](#page-24-7)*

Status Notification is considered acceptable.

tions.c*[\(RS\\_TS\\_00037,](#page-26-1) [RS\\_TS\\_00016\)](#page-24-7)*

<span id="page-85-1"></span>**[SWS\_StbM\_00284]** d

has changed from 0 to 1

has changed from 1 to 0

bit in timeBaseStatus has changed from 0 to 1

bit in timeBaseStatus has changed from 1 to 0

bit in timeBaseStatus has changed

bit in timeBaseStatus has changed

in timeBaseStatus has changed from 0 to 1

in timeBaseStatus has changed from 1 to 0

0: otherwise

0: otherwise

0: otherwise

0: otherwise

from 0 to 1 0: otherwise

from 1 to 0 0: otherwise

0: otherwise

0: otherwise

[EV\\_PDELAY\\_EXCEEDED\\_REMOVED](#page-180-7) 1: [PDELAY\\_EXCEEDED](#page-178-9) bit in timeBaseStatus

[EV\\_RATEJITTERWANDER\\_EXCEEDED](#page-180-8) 1: [RATEJITTERWANDER\\_EXCEEDED](#page-178-10)

[EV\\_RATEJITTERWANDER\\_EXCEEDED\\_REMOVED](#page-180-9) 1: [RATEJITTERWANDER\\_EXCEEDED](#page-178-10)

[EV\\_TIME\\_PROGRESSION\\_INCONSISTENCY](#page-180-10) 1: [TIME\\_PROGRESSION\\_INCONSISTENCY](#page-179-3)

[EV\\_TIME\\_PROGRESSION\\_INCONSISTENCY\\_REMOVED](#page-180-11) 1: [TIME\\_PROGRESSION\\_INCONSISTENCY](#page-179-3)

[EV\\_FALLBACK\\_TIME\\_EXTRAPOLATION](#page-180-12) 1: [FALLBACK\\_TIME\\_EXTRAPOLATION](#page-179-2) bit

[EV\\_FALLBACK\\_TIME\\_EXTRAPOLATION\\_REMOVED](#page-180-13) 1: [FALLBACK\\_TIME\\_EXTRAPOLATION](#page-179-2) bit

<span id="page-86-0"></span>**[SWS\_StbM\_00278]** dFor Synchronized and Offset Time Bases the StbM shall use a variable NotificationEvents of type [StbM\\_TimeBaseNotificationType](#page-179-10) to keep track, if any status event (refer to [\[SWS\\_StbM\\_00284\]](#page-85-1)) for the referenced Time

If any status event occurs and the corresponding bit in the [StbMStatusNoti](#page-214-2)[ficationMask](#page-214-2) mask is set, the corresponding bit in the NotificationEvents variable is set, i.e., NotificationEvents can only contain bits for the events, which are enabled within the [StbMStatusNotificationMask](#page-214-2) mask (refer to

<span id="page-86-1"></span>**[SWS\_StbM\_00282]** dIf any status event (refer to [\[SWS\\_StbM\\_00284\]](#page-85-1)) occurs and the corresponding bit in the [StbMStatusNotificationMask](#page-214-2) mask is set, the StbM shall

• via the callback function [StatusNotificationCallback<TimeBase>](#page-153-4) (refer

• via [StatusNotification](#page-161-7) service interface (refer to data element [eventNo-](#page-161-8)

87 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

c*[\(RS\\_TS\\_00016\)](#page-24-7)*

Base occurs.

[\[SWS\\_StbM\\_00284\]](#page-85-1)).c*[\(RS\\_TS\\_00037\)](#page-26-1)*

[tification](#page-161-8))

report the value of the NotificationEvents variable

to parameter [eventNotification](#page-153-5)) and/or

**Table 7.2: Status Events detected by the StbM**

depending on the setting of parameter [StbMNotificationInterface](#page-213-0).

occur simultaneously:

• [EV\\_RESYNC](#page-180-3),

• [EV\\_TIMEOUT\\_REMOVED](#page-179-6),

• [EV\\_TIMELEAP\\_FUTURE](#page-179-7),

• [EV\\_TIMELEAP\\_FUTURE\\_REMOVED](#page-179-8),

• [EV\\_TIMELEAP\\_PAST\\_REMOVED](#page-180-0),

• [EV\\_SYNC\\_TO\\_SUBDOMAIN](#page-180-1) and

• [EV\\_SYNC\\_TO\\_GLOBAL\\_MASTER](#page-180-2)

• [EV\\_PDELAY\\_EXCEEDED\\_REMOVED](#page-180-7)

• [EV\\_RATEJITTERWANDER\\_EXCEEDED](#page-180-8)

• [EV\\_RATEJITTERWANDER\\_EXCEEDED\\_REMOVED](#page-180-9).

• [EV\\_TIME\\_PROGRESSION\\_INCONSISTENCY\\_REMOVED](#page-180-11)

• [EV\\_FALLBACK\\_TIME\\_EXTRAPOLATION\\_REMOVED](#page-180-13)

StbM shall reset NotificationEvents to 0.c*[\(RS\\_TS\\_00016\)](#page-24-7)*

• [EV\\_TIME\\_PROGRESSION\\_INCONSISTENCY](#page-180-10)

• [EV\\_FALLBACK\\_TIME\\_EXTRAPOLATION](#page-180-12)

If on the other hand a time is retrieved following events may be observed:

because of a validation error or switch-over to the Fallback [Virtual Local Time](#page-18-1).

<span id="page-87-0"></span>**[SWS\_StbM\_00280]** dAfter reporting a status event via the [StatusNotification-](#page-153-4)[Callback<TimeBase>](#page-153-4) API and the [StatusNotification](#page-161-7) service interface the

88 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• [EV\\_TIMELEAP\\_PAST](#page-179-9),

• [EV\\_RATECORRECTION](#page-180-4),

• [EV\\_RATE\\_EXCEEDED](#page-180-5),

• [EV\\_PDELAY\\_EXCEEDED](#page-180-6)

• [EV\\_GLOBAL\\_TIME](#page-179-4),

If multiple status events occur simultaneously for the same Time Base, the StbM shall trigger the callback function [StatusNotificationCallback<TimeBase>](#page-153-4) and the [StatusNotification](#page-161-7) service interface only once in a main cycle.c*[\(RS\\_TS\\_00037\)](#page-26-1)*

**Note:** If e.g. a (re)synchronization takes place several of the following events may

The OS provides the API SyncScheduleTable to synchronize a schedule table to a

<span id="page-88-2"></span>**[SWS\_StbM\_00020]** dThe Synchronized Time-Base Manager must be able to interact with the OS as Triggered Customer. The module calls the OS API for synchronizing

<span id="page-88-3"></span>**[SWS\_StbM\_00022]** dThe Synchronized Time-Base Manager shall provide means to configure the Time Base to which the OS ScheduleTable should be synchronized (see

The schedule table to be synchronized is given by [StbMOSScheduleTableRef](#page-239-0) and the Time Base, which synchronizes the schedule table, is given by [StbMSynchro-](#page-239-1)

It is configurable at pre-compile time if an OS ScheduleTable shall be synchronized

<span id="page-88-4"></span>**[SWS\_StbM\_00084]** dCustomers of type Triggered Customer shall be invoked period-

<span id="page-88-1"></span>**[SWS\_StbM\_00031]** dIf a Triggered Customer is configured (refer to [StbMTrig](#page-238-1)[geredCustomer](#page-238-1)), the Synchronized Time-Base Manager shall monitor the cyclic ex-

This is to guarantee cyclic synchronization of OS schedule tables.c*[\(RS\\_TS\\_00025\)](#page-25-3)*

be configurable for each Triggered Customer.c*[\(RS\\_TS\\_00037,](#page-26-1) [RS\\_TS\\_00032\)](#page-25-6)*

<span id="page-88-5"></span>**[SWS\_StbM\_00093]** dThe triggering period [StbMTriggeredCustomerPeriod](#page-238-2) shall

Based on the configuration, the Synchronized Time-Base Manager synchronizes the

<span id="page-88-6"></span>**[SWS\_StbM\_00302]** dThe StbM shall set the synchronization count of the OS Sched-

The Synchronized Time-Base Manager is not responsible for starting and stopping the

<span id="page-88-7"></span>**[SWS\_StbM\_00303]** dThe StbM shall derive the synchronization count of the OS ScheduleTable in microseconds by calculating the modulus of the current Time Base value (converted to microseconds) and OsScheduleTableDuration (refer to Os-ScheduleTable container referenced via [StbMOSScheduleTableRef](#page-239-0)).c*[\(RS\\_TS\\_-](#page-26-1)*

**Note:** This requires, that the ticks of an OS counter, which drives a schedule table,

89 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

OS ScheduleTables.c*[\(SRS\\_BSW\\_00429,](#page-29-0) [RS\\_TS\\_00037,](#page-26-1) [RS\\_TS\\_00032\)](#page-25-6)*

container [StbMTriggeredCustomer](#page-238-1)).c*[\(RS\\_TS\\_00037,](#page-26-1) [RS\\_TS\\_00032\)](#page-25-6)*

ically by the Synchronized Time-Base Manager.c*[\(RS\\_TS\\_00032\)](#page-25-6)*

OS counter value of the associated OS ScheduleTable.

uleTable via SyncScheduleTable.c*[\(RS\\_TS\\_00032\)](#page-25-6)*

<span id="page-88-0"></span>**7.15 Triggering Customers**

counter value.

[nizedTimeBaseRef](#page-239-1).

with a Synchronized Time Base.

ecution of the [StbM\\_MainFunction](#page-150-8).

execution of OS ScheduleTables.

*[00037,](#page-26-1) [RS\\_TS\\_00032\)](#page-25-6)*

have a duration of 1 us.

<span id="page-89-2"></span>**[SWS\_StbM\_00077]** dThe Synchronized Time-Base Manager shall synchronize OS ScheduleTables only when the associated Synchronized Time Base is synchronized,

<span id="page-89-3"></span>**[SWS\_StbM\_00092]** dThe Synchronized Time-Base Manager shall check the OS for the status of the OS ScheduleTable by calling GetScheduleTableStatus before

The Synchronized Time-Base Manager shall synchronize only OS ScheduleTables that

**Note:** The Synchronized Time-Base Manager should ignore possible errors caused by

(e.g., someone else might have called a service to stop the OS ScheduleTable in the

<span id="page-89-4"></span>**[SWS\_StbM\_00307]** dThe StbM shall support the Global Time precision measurement for a Time Base, if [StbMTimeRecordingSupport](#page-209-0) is set to TRUE.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

90 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

i.e., if

• [GLOBAL\\_TIME\\_BASE](#page-178-2) = 1 and

• [SYNC\\_TO\\_GATEWAY](#page-178-5) = 0 and

• [TIMELEAP\\_FUTURE](#page-178-6) = 0 and

• [TIMELEAP\\_PAST](#page-178-7) = 0

performing the synchronization.

• SCHEDULETABLE\_WAITING,

c*[\(SRS\\_BSW\\_00429,](#page-29-0) [RS\\_TS\\_00032\)](#page-25-6)*

1. getting OS ScheduleTable status and

2. performing the synchronization

the sequential execution of

<span id="page-89-0"></span>**7.16 Time Recording**

meantime).

<span id="page-89-1"></span>**7.16.1 General**

• SCHEDULETABLE\_RUNNING or

• SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS.

are in one of the states

c*[\(RS\\_TS\\_00032\)](#page-25-6)*

• [TIMEOUT](#page-178-4) = 0 and

<span id="page-90-0"></span>**7.16.2 Global Time Precision Measurement Support**

history of recorded blocks and their elements accordingly.

[GlobalTimeMaster](#page-212-0) is set to FALSE.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

<span id="page-90-1"></span>**7.16.2.1 Synchronized Time Base Record Table**

ways.

*[00034\)](#page-26-0)*

<span id="page-90-4"></span>**[SWS\_StbM\_00562]** d

specified by the Application.

To verify the precision of each Local Time Base compared to the Global Time Base a recording mechanism shall be optionally supported for Time Slaves and Time Gate-

In principle, the StbM takes a snapshot of all required data at the point in time, where a synchronization event takes place. The StbM provides access to those values by an actively pushed API function on each successful assembled data block. An Off-Board Tester collects each block and calculates the precision afterwards and maintains a

How and by which protocol the data will be transferred to the Off-Board Tester will be

**Figure 7.9: Simplified view how the recorded Time Base related snapshot data are taken**

<span id="page-90-3"></span>**[SWS\_StbM\_00428]** dThe StbM shall do Global Time precision measurement only for Synchronized Time Bases and Offset Time Bases, for which [StbMIsSystemWide-](#page-212-0)

<span id="page-90-2"></span>**[SWS\_StbM\_00308]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3) and [\[SWS\\_StbM\\_00307\]](#page-89-4)) for the Synchronized Time Base, the StbM shall establish a Synchronized Time Base Record Table according to [\[SWS\\_StbM\\_00562\]](#page-90-4) to record values of the Synchronized Time Base.c*[\(RS\\_TS\\_-](#page-26-0)*

91 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Record Table Multi- Range Bytes Type Unit**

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

**Table 7.3: Synchronized Time Base Record Table**

<span id="page-91-0"></span>**[SWS\_StbM\_00309]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3) and [\[SWS\\_StbM\\_00307\]](#page-89-4)) for the Time Base, [StbMClockFre](#page-224-4)[quency](#page-224-4) shall be mapped to the Header Element HWfrequency of the table belonging to the Synchronized Time Base unless the Virtual Local Time for the Time Base is provided by a Timesync module. In this case, HWfrequency shall be set to 1000000000.c

<span id="page-91-1"></span>**[SWS\_StbM\_00310]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3) and [\[SWS\\_StbM\\_00307\]](#page-89-4)) for the Time Base, [StbMClock-](#page-224-3)[Prescaler](#page-224-3) shall be mapped to the Header Element HWprescaler of the table belonging to the Synchronized Time Base unless the Virtual Local Time for the Time Base is provided by a Timesync module. In this case, HWprescaler shall be set to

92 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Element plicity**

TimeDomain

**Block 1** ... 1 ... 1 **Block** ... 1

(Block-Count-1)

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*[\(RS\\_TS\\_00034\)](#page-26-0)*

1.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

**Header** 1 9

**Block 0** 1 32

Synchronized- 1 0 .. 127 1 uint8

HWprescaler 1 0 .. 4 uint32

<span id="page-92-4"></span>**[SWS\_StbM\_00382]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3) and [\[SWS\\_StbM\\_00307\]](#page-89-4)) for the Time Base, the Synchronized Time Base Record Table (refer to [\[SWS\\_StbM\\_00562\]](#page-90-4)) shall contain a history of as many blocks as configured by [StbMSyncTimeRecordTableBlockCount](#page-232-0).c*[\(RS\\_-](#page-26-0)*

<span id="page-92-2"></span>**[SWS\_StbM\_00311]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3) and [\[SWS\\_StbM\\_00307\]](#page-89-4)) for an Offset Time Base, the StbM shall establish a Offset Time Base Record Table according to [\[SWS\\_StbM\\_00563\]](#page-92-6)

**Record Table Multi- Range Bytes Type Unit**

GlbSeconds 1 0 .. 4 StbM\_TimeStampType sec 4294967295 .seconds GlbNanoSeconds 1 0 .. 4 StbM\_TimeStampType ns

TimeBaseStatus 1 0 .. 65535 2 StbM\_TimeBaseStatusType

**Table 7.4: Offset Time Base Record Table**

<span id="page-92-5"></span>**[SWS\_StbM\_00383]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3)) for the Time Base, the Offset Time Base Record Table (refer to [\[SWS\\_StbM\\_00563\]](#page-92-6)) shall contain a history of as many blocks as configured

<span id="page-92-3"></span>**[SWS\_StbM\_00312]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3) for the Time Base, on an invocation of [StbM\\_BusSetGlobal-](#page-128-2)

93 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[Time](#page-128-2) the StbM shall update all elements of the block of the recording table.

If all blocks have been written and no notification via

• [SyncTimeRecordBlockCallback<TimeBase>](#page-152-6) or

by [StbMOffsetTimeRecordTableBlockCount](#page-231-0).c*[\(RS\\_TS\\_00034\)](#page-26-0)*

9999999999 .nanoseconds

*[TS\\_00034\)](#page-26-0)*

<span id="page-92-6"></span>**[SWS\_StbM\_00563]** d

**Block 1** ... 1 ... 1 **Block** ... 1

<span id="page-92-1"></span>**7.16.2.3 Snapshot Conditions**

(Block-Count-1)

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

<span id="page-92-0"></span>**7.16.2.2 Offset Time Base Record Table**

**Element plicity**

**Header** 1 1

**Block 0** 1 10

to record values of the Offset Time Base.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

OffsetTimeDomain 1 0 .. 127 1 uint8

• [OffsetTimeRecordBlockCallback<TimeBase>](#page-152-7)

measurement data.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

block elements

block elements

• GlbSeconds,

• GlbNanoSeconds,

• RateDeviation,

• timeBaseStatus

• PathDelay

*[\(RS\\_TS\\_00034\)](#page-26-0)*

• VirtualLocalTimeLow,

• allbackVirtualTimeLow

Local Time Base by the Global Time Base).

• LocSeconds and

• LocNanoSeconds

cal Time Base by the Global Time Base).

has yet occurred to pass all blocks with their elements to the application, the StbM shall again overwrite the block containing the oldest measurement data with the incoming

**Note:** From the implementation point of view, this mechanism belongs to a ring buffer

<span id="page-93-0"></span>**[SWS\_StbM\_00313]** dFor Synchronized Time Bases, if Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3) and [\[SWS\\_StbM\\_00307\]](#page-89-4)) for the Time Base, on an invocation of [StbM\\_BusSetGlobalTime](#page-128-2) the StbM shall write the

to the related Synchronized Time Base Record Table (refer to [\[SWS\\_StbM\\_00562\]](#page-90-4) before updating the Main Time Tuple (i.e., updating the Lo-

LocSeconds and LocNanoSeconds are the elements of the Global Time part of the

<span id="page-93-1"></span>**[SWS\_StbM\_00314]** dFor Synchronized Time Bases, if Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3) and [\[SWS\\_StbM\\_00307\]](#page-89-4)) for the Time Base, on an invocation of [StbM\\_BusSetGlobalTime](#page-128-2) the StbM shall write the

to the related Synchronized Time Base Record Table (refer to [\[SWS\\_StbM\\_00562\]](#page-90-4) after updating the Main Time Tuple (i.e., after updating the

GlbSeconds and GlbNanoSeconds are the elements of the Global Time part of the Updated Rx Time Tuple (i.e., TGRx); VirtualLocalTimeLow is the [nanosecondsLo](#page-181-5) element of the Virtual Local Time part of the Updated Rx Time Tuple (i.e., TVRx).c

94 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Synclocal Time Tuple (i.e., TLSync , see [\[SWS\\_StbM\\_00438\]](#page-49-1)).c*[\(RS\\_TS\\_00034\)](#page-26-0)*

concept in case data cannot be forwarded to the Application fast enough.

**Note:** PathDelay will be retrieved from the <Bus>TSyn module as [pathDelay](#page-117-7) mem-

<span id="page-94-4"></span>**[SWS\_StbM\_00388]** dFor Offset Time Bases, if Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3) and [\[SWS\\_StbM\\_00307\]](#page-89-4)) for the Time Base, on an invocation of [StbM\\_BusSetGlobalTime](#page-128-2)() the StbM shall write the block elements

to the related Offset Time Base Record Table (refer to [\[SWS\\_StbM\\_00563\]](#page-92-6).c

<span id="page-94-0"></span>**[SWS\_StbM\_00315]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3) and [\[SWS\\_StbM\\_00307\]](#page-89-4)) for the Time Base, the application collects the contents of the header of the Synchronized Time Base Record Table (refer to [\[SWS\\_StbM\\_00562\]](#page-90-4) by calling [StbM\\_GetSyncTimeRecordHead](#page-135-5).c*[\(RS\\_-](#page-26-0)*

<span id="page-94-1"></span>**[SWS\_StbM\_00316]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3) and [\[SWS\\_StbM\\_00307\]](#page-89-4)) for the Time Base, the application collects the contents of the header of the Offset Time Base Record Table (refer to [\[SWS\\_StbM\\_00563\]](#page-92-6) by calling [StbM\\_GetOffsetTimeRecordHead](#page-136-5).c*[\(RS\\_TS\\_-](#page-26-0)*

<span id="page-94-2"></span>**[SWS\_StbM\_00317]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3) and [\[SWS\\_StbM\\_00307\]](#page-89-4)) for the Time Base, the StbM shall notify the Application by calling [SyncTimeRecordBlockCallback<TimeBase>](#page-152-6) in the next [StbM\\_MainFunction](#page-150-8) call cycle block by block (i.e., repeatedly) for all unread blocks (i.e., containing data that has yet not been passed to the Application), starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order), the block containing the newest data shall be

The StbM shall ensure data integrity: a block shall not be passed if it currently being overwritten and a block that is passed shall be prevented from being overwritten until

<span id="page-94-3"></span>**[SWS\_StbM\_00318]** dIf Global Time Precision Measurement is enabled (refer to [\[SWS\\_StbM\\_00428\]](#page-90-3) and [\[SWS\\_StbM\\_00307\]](#page-89-4)) for the Time Base, the StbM shall notify the Application by calling [OffsetTimeRecordBlockCallback<TimeBase>](#page-152-7) in the next [StbM\\_MainFunction](#page-150-8) call cycle block by block (i.e., repeatedly) for all unread blocks (i.e., containing data that has yet not been passed to the Application), starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order), the block containing the newest data

95 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

ber of parameter [measureDataPtr](#page-128-7) of [StbM\\_BusSetGlobalTime](#page-128-2).

• GlbSeconds,

*[\(RS\\_TS\\_00034\)](#page-26-0)*

*[TS\\_00034\)](#page-26-0)*

*[00034\)](#page-26-0)*

passed last.

shall be passed last.

processed by the Application.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

• GlbNanoSeconds

• and timeBaseStatus

The StbM shall ensure data integrity: a block shall not be passed if it currently being overwritten and a block that is passed shall be prevented from being overwritten until

[Figure](#page-96-5) [7.10](#page-96-5) outlines the basic concept of the "Time Validation" feature. Time Slaves, Time Masters and Time Gateways collect information on the time synchronization process from the corresponding Timesync modules, to allow for, e.g. predicting the Global Time of Sync ingress events based on their local instance of the Global Time (by using the Synclocal Time Tuple) and make this information available to the application (i.e. to an SWC). In doing so one application can check peer-wise whether a Master and a

The predictions, etc. may be locally analyzed by the application to detect any impairments quickly with the desired safety integrity. Furthermore, information on the time synchronization process between all Time Masters and Slaves that participate in the "Time Validation" is also shared with a Validator SWC which may run anywhere in the network, e.g. on the Global Time Master. The Validator SWC has therefore global system view which allows the Validator to check whether a coherent time base is established among all peers or not. The Validator constitutes simultaneously a single authorization instance that can assess the safety integrity of the overall system with the desired ASIL. The Validator receives the necessary information from all entities via

The Time Validation feature only provides service interfaces to the application. The feedback channel and the actual validation performed by the respective SWCs is not

96 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

standardized in AUTOSAR. It is done in a user defined way on application level.

processed by the Application.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

neighboring Slave agree upon the current Global Time.

<span id="page-95-0"></span>**7.17 Time Validation**

a user defined feedback channel.

<span id="page-96-5"></span>**Figure 7.10: : Concept of Time Validation**

<span id="page-96-2"></span>**[SWS\_StbM\_00465]** dThe StbM shall record timing data for Time Validation for Synchronized Time Bases (refer to [StbMSynchronizedTimeBase](#page-211-2)), which have Time Validation enabled (i.e., [StbMTimeValidation](#page-233-1) is configured).c*[\(RS\\_TS\\_00034\)](#page-26-0)*

• which has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-96-2)) and

• which is mapped to a Slave Communication Port in a Timesync module

the StbM shall manage a Time Slave Validation Record Table (refer to

• of type StbM\_<bus>TimeSlaveMeasurementType (refer to

**Block Structure Type Description**

97 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-96-0"></span>**7.17.1 Record Tables**

<span id="page-96-1"></span>**7.17.1.1 Time Slave/Master**

[\[SWS\\_StbM\\_00557\]](#page-96-4)), which holds

[\[SWS\\_StbM\\_00467\]](#page-97-0).

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

<span id="page-96-4"></span>**[SWS\_StbM\_00557]** d

<span id="page-96-3"></span>**[SWS\_StbM\_00466]** dFor each Time Base,

• N blocks (refer to [\[SWS\\_StbM\\_00470\]](#page-100-1)

**Element**

**Timesync Module Type**

(by [StbM\\_CanSetSlaveTimingData](#page-139-5))

(by [StbM\\_FrSetSlaveTimingData](#page-139-6))

(by [StbM\\_EthSetSlaveTimingData](#page-140-5))

<span id="page-97-1"></span>**[SWS\_StbM\_00468]** dFor each Time Base,

• N blocks (refer to [\[SWS\\_StbM\\_00470\]](#page-100-1)

[\[SWS\\_StbM\\_00560\]](#page-98-1)), which holds

[\[SWS\\_StbM\\_00469\]](#page-98-0)).

... **Block N** (= StbMTime-Validation-RecordTable-BlockCount-1)

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

[\[SWS\\_StbM\\_00467\]](#page-97-0).

<span id="page-97-0"></span>**[SWS\_StbM\_00467]** d

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

**Block 1** <bus>Slave- StbM\_<bus>TimeSlave-

TimingData[1] MeasurementType

**Block 0** <bus>Slave- StbM\_<bus>TimeSlave- Bus specific structure

**Table 7.5: Time Slave Validation Record Table**

The type of the blocks in the Time Slave Validation Record Table (refer to [\[SWS\\_StbM\\_00557\]](#page-96-4)) depend on the Timesync Module, which provides the data for the Time Slave Validation Record Table of the corresponding Time Base. The mapping of block type to providing Timesync Module (and respective API) is given in

(which provides timing record data) (of block in the "Slave Validation Record Table") **CanTSyn** [StbM\\_CanTimeSlaveMeasurementType](#page-193-2)

**FrTSyn** [StbM\\_FrTimeSlaveMeasurementType](#page-192-2)

**EthTSyn** [StbM\\_EthTimeSlaveMeasurementType](#page-191-4)

• which has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-96-2)) and

• which is mapped to a Master Communication Port in a Timesync module

the StbM shall manage a Time Master Validation Record Table (refer to

• of type StbM\_<bus>TimeMasterMeasurementType (refer to

98 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Table 7.6: Type Mapping for Time Slave Validation Record Table**

TimingData[0] MeasurementType to capture Time Slave

AUTOSAR CP R23-11

Validation recording

data

**Block Structure Type Description**

TimingData[0] MeasurementType to capture Validation

**Block 0** <bus>Master- StbM\_<bus>TimeMaster- Bus specific structure

**Table 7.7: Time Master Validation Record Table**

The type of the blocks in the Time Master Validation Record Table (refer to [\[SWS\\_StbM\\_00560\]](#page-98-1)) shall depend on the Timesync Module, which provides the data for the Time Master Validation Record Table of the corresponding Time Base. The mapping of block type to providing Timesync Module (and respective API)

(which provides timing record data) (of block in the "Master Validation Record Table") **CanTSyn** [StbM\\_CanTimeMasterMeasurementType](#page-191-5)

**FrTSyn** [StbM\\_FrTimeMasterMeasurementType](#page-190-2)

**EthTSyn** [StbM\\_EthTimeMasterMeasurementType](#page-189-4)

**Table 7.8: Type Mapping for Time Master Validation Record Table**

**Note:** The <bus>TSynSynchronizedTimeBaseRef parameter in the configuration of the Timesync Modules defines, which Timesync module is linked to which Time Base in the StbM, and hence determines which Timesync Module provides the data for the Time Master Validation Record Table / Time Slave Validation

**Note:** If the StbM is configured to be a Time Gateway for a Time Base with Time

99 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

... **Block N** (= StbMTime-Validation-RecordTable-BlockCount-1)

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

is given in [\[SWS\\_StbM\\_00469\]](#page-98-0).

**Timesync Module Type**

(by [StbM\\_CanSetMasterTimingData](#page-141-4))

(by [StbM\\_FrSetMasterTimingData](#page-141-5))

(by [StbM\\_EthSetMasterTimingData](#page-142-5))

Record Table of the Time Base.

Validation enabled, the StbM maintains

<span id="page-98-0"></span>**[SWS\_StbM\_00469]** d

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

<span id="page-98-1"></span>**[SWS\_StbM\_00560]** d

**Element**

**Block 1** <bus>Master- StbM\_<bus>TimeMaster-

TimingData[1] MeasurementType

AUTOSAR CP R23-11

recording data of a Time Master

• one Time Master Validation Record Table

for that Time Base.

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

... **Block N** (= StbMTime-Validation-RecordTable-BlockCount-1)

<span id="page-99-3"></span>**[SWS\_StbM\_00558]** d

<span id="page-99-0"></span>**7.17.1.2 Pdelay Initiator/Responder**

to [\[SWS\\_StbM\\_00558\]](#page-99-3)), which holds

**Element**

<span id="page-99-1"></span>**[SWS\_StbM\_00522]** dFor each Time Base, which

• N blocks (refer to [\[SWS\\_StbM\\_00470\]](#page-100-1)

<span id="page-99-2"></span>**[SWS\_StbM\_00523]** dFor each Time Base, which

to [\[SWS\\_StbM\\_00559\]](#page-100-2)), which holds

• and one Time Slave Validation Record Table

• has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-96-2)) and

• of type [StbM\\_PdelayInitiatorMeasurementType](#page-194-2).

**Block 1** pdelayInitiatorData[1] StbM\_PdelayInitiator-

• has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-96-2)) and

• is mapped to a Master Communication Port on an Ethernet Time Domain

the StbM shall manage a Pdelay Responder Validation Record Table (refer

100 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• is mapped to a Slave Communication Port on an Ethernet Time Domain

the StbM shall manage a Pdelay Initiator Validation Record Table (refer

**Block Structure Type Description**

MeasurementType

MeasurementType Time Validation

recording data of a PdelayInitiator

**Block 0** pdelayInitiatorData[0] StbM\_PdelayInitiator- Structure to capture

**Table 7.9: Pdelay Initiator Validation Record Table**

MeasurementType Time Validation

• N blocks (refer to [\[SWS\\_StbM\\_00470\]](#page-100-1)

**Element**

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

corresponding Time Base.

Time Base.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

<span id="page-100-1"></span>**[SWS\_StbM\_00470]** dEach

• Slave Validation Record Table

• Master Validation Record Table

(refer to [\[SWS\\_StbM\\_00557\]](#page-96-4))

(refer to [\[SWS\\_StbM\\_00560\]](#page-98-1))

<span id="page-100-0"></span>**7.17.1.3 Common**

... **Block N** (= StbMTime-Validation-RecordTable-BlockCount-1)

<span id="page-100-2"></span>**[SWS\_StbM\_00559]** d

• of type [StbM\\_PdelayResponderMeasurementType](#page-195-2).

**Block 1** pdelayResponderData[1] StbM\_PdelayResponder-

<span id="page-100-3"></span>**[SWS\_StbM\_00624]**{DRAFT} dFor each Time Base if

• Time Validation is enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-96-2))

**Block Structure Type Description**

MeasurementType

**Block 0** pdelayResponderData[0] StbM\_PdelayResponder- Structure to capture

**Table 7.10: Pdelay Responder Validation Record Table**

• and [pathDelay](#page-117-7) member of parameter [measureDataPtr](#page-128-7) of [StbM\\_BusSet-](#page-128-2)

then the StbM shall set the [PDELAY\\_EXCEEDED](#page-178-9) bit in the timeBaseStatus of the

If pathDelay is less than or equal to the [StbMPdelayValidationThreshold](#page-234-1), StbM shall reset the [PDELAY\\_EXCEEDED](#page-178-9) bit in the timeBaseStatus of the corresponding

101 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[GlobalTime](#page-128-2) greater than [StbMPdelayValidationThreshold](#page-234-1)

AUTOSAR CP R23-11

recording data of a PdelayResponder

• Pdelay Initiator Validation Record Table

• Pdelay Responder Validation Record Table

Record Table" of that Time Base (refer to [\[SWS\\_StbM\\_00466\]](#page-96-3).

The StbM shall then shall set the value of the block element

shall contain as many blocks as configured by [StbMTimeValidation-](#page-233-2)

<span id="page-101-2"></span>**[SWS\_StbM\_00471]** dIf Time Validation is enabled for a Time Base (refer to [\[SWS\\_StbM\\_00465\]](#page-96-2)), upon invocation of StbM\_<bus>SetSlaveTimingData() the StbM shall copy the content of the structure, which is passed by parameter measure DataPtr, to the next free <bus>SlaveTimingData block of the "Slave Validation

• <bus>SlaveTimingData.referenceGlobalTimestamp as TLSYNC (refer to

• <bus>SlaveTimingData.referenceLocalTimestamp as TVSYNC (refer to

(i.e., to the value of the Synclocal Time Tuple as set by the preceding call of [StbM\\_-](#page-128-2)

<span id="page-101-3"></span>**[SWS\_StbM\_00472]** dIf no free block is available in the Slave Validation Record Table of a Time Base (refer to [\[SWS\\_StbM\\_00466\]](#page-96-3) (i.e., all blocks have been written and no notification via operation SetSlaveTimingData of port TimeBaseProvider Notification\_{bus}\_{TimeBase} has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data

<span id="page-101-4"></span>**[SWS\_StbM\_00473]** dIf Time Validation is enabled for a Time Base (refer to [\[SWS\\_StbM\\_00465\]](#page-96-2)), upon invocation of StbM\_<bus>SetMasterTimingData the StbM shall copy the content of the structure, which is passed by parameter measure DataPtr, to the next free block <bus>MasterTimingData of the Master Validation Record Table of that Time Base (refer to [\[SWS\\_StbM\\_00468\]](#page-97-1).c*[\(RS\\_TS\\_-](#page-26-0)*

<span id="page-101-5"></span>**[SWS\_StbM\_00474]** dIf no free block is available in a Master Validation Record Table of a Time Base (refer to [\[SWS\\_StbM\\_00468\]](#page-97-1) (i.e., all blocks have been written and no notification via SetMasterTimingData of port TimeBaseProviderNotification\_{bus}\_{TB\_Name} has yet occurred to pass all blocks to the application),

102 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

upon invocation of StbM\_<bus>SetSlaveTimingData.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

(refer to [\[SWS\\_StbM\\_00558\]](#page-99-3))

(refer to [\[SWS\\_StbM\\_00559\]](#page-100-2))

<span id="page-101-1"></span>**7.17.2.1 Time Slave/Master**

[\[SWS\\_StbM\\_00438\]](#page-49-1)) and

[BusSetGlobalTime](#page-128-2)).c*[\(RS\\_TS\\_00034\)](#page-26-0)*

[\[SWS\\_StbM\\_00438\]](#page-49-1)).

*[00034\)](#page-26-0)*

[RecordTableBlockCount](#page-233-2).c*[\(RS\\_TS\\_00034\)](#page-26-0)*

<span id="page-101-0"></span>**7.17.2 Time Validation Snapshot Conditions**

the StbM shall overwrite the block containing the oldest measurement data upon invo-

**Note:** From the implementation point of view, this mechanism belongs to a ring buffer

the StbM shall check within each [StbM\\_MainFunction](#page-150-8) call, if new blocks (i.e., containing data that has not yet been passed to the application) have been written in the

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation SetSlaveTimingData of port TimeBaseProviderNoti-

The StbM shall pass the blocks starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

the StbM shall check within each [StbM\\_MainFunction](#page-150-8), if new blocks (i.e., containing data that has not yet been passed to the application) have been written to the Master

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation SetMasterTimingData of port TimeBaseProviderNoti-

The StbM shall pass the blocks starting with the block containing the oldest data, and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

<span id="page-102-3"></span>**[SWS\_StbM\_00478]** dIf Time Validation is enabled for a Time Base (refer to [\[SWS\\_StbM\\_00465\]](#page-96-2)), upon invocation of [StbM\\_EthSetPdelayInitiatorData](#page-143-5) the StbM shall write the content of the structure, which is passed by parameter [mea](#page-143-6)[sureDataPtr](#page-143-6), to the next free block pdelayInitiatorData of the corresponding Pdelay Initiator Validation Record Table of that Time Base (refer to

103 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

cation of StbM\_<bus>SetMasterTimingData.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

<span id="page-102-1"></span>**[SWS\_StbM\_00475]** dFor each Time Base,

fication\_{bus}\_{TimeBase}.

fication\_{bus}\_{TimeBase}.

<span id="page-102-0"></span>**7.17.2.2 Pdelay Initiator/Responder**

[\[SWS\\_StbM\\_00522\]](#page-99-1).c*[\(RS\\_TS\\_00034\)](#page-26-0)*

<span id="page-102-2"></span>**[SWS\_StbM\_00476]** dFor each Time Base,

concept in case data cannot be forwarded to the application fast enough.

• which has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-96-2)) and

• for which the StbM is configured as a Time Slave or Time Gateway

Slave Validation Record Table (refer to [\[SWS\\_StbM\\_00466\]](#page-96-3).

block containing the newest data shall be passed last.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

block containing the newest data shall be passed last.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

Validation Record Table (refer to [\[SWS\\_StbM\\_00468\]](#page-97-1).

• which has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-96-2)) and

• for which the StbM is configured as a Time Master or Time Gateway

<span id="page-103-3"></span>**[SWS\_StbM\_00524]** dIf no free block is available in the Pdelay Initiator Validation Record Table of a Time Base (refer to [\[SWS\\_StbM\\_00522\]](#page-99-1) (i.e., all blocks have been written and no notification via operation [SetPdelayInitiatorData](#page-171-0) of port [TimeBaseProviderNotification\\_Eth](#page-160-4) has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invocation of [StbM\\_EthSetPdelayInitiatorData](#page-143-5).c*[\(RS\\_TS\\_00034\)](#page-26-0)*

• has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-96-2)) and

block containing the newest data shall be passed last.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

• has Time Validation enabled (refer to [\[SWS\\_StbM\\_00465\]](#page-96-2)) and

Responder Validation Record Table (refer to [\[SWS\\_StbM\\_00523\]](#page-99-2).

• is mapped to a Master Communication Port on an Ethernet Time Domain,

the StbM shall check within each [StbM\\_MainFunction](#page-150-8), if new blocks (i.e., containing data that has not yet been passed to the application) have been written to the Pdelay

104 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• is mapped to a Slave Communication Port on an Ethernet Time Domain,

the StbM shall check within each [StbM\\_MainFunction](#page-150-8), if new blocks (i.e., containing data that has not yet been passed to the application) have been written to the Pdelay Initiator Validation Record Table of a Time Base (refer to

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation [SetPdelayInitiatorData](#page-171-0) of port [TimeBaseProvider-](#page-160-4)

The StbM shall pass the blocks starting with the block containing the oldest data and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

<span id="page-103-1"></span>**[SWS\_StbM\_00480]** dIf Time Validation is enabled for a Time Base (refer to [\[SWS\\_StbM\\_00465\]](#page-96-2)), upon invocation of [StbM\\_EthSetPdelayResponderData](#page-144-5) the StbM shall write the content of the structure, which is passed by parameter [mea](#page-144-6)[sureDataPtr](#page-144-6), to the next free block PdelayResponderData of the corresponding Pdelay Responder Validation Record Table of that Time Base (refer to

<span id="page-103-4"></span>**[SWS\_StbM\_00525]** dIf no free block is available in the Pdelay Responder Validation Record Table of a Time Base (refer to [\[SWS\\_StbM\\_00523\]](#page-99-2) (i.e., all blocks have been written and no notification via operation [SetPdelayResponderData](#page-171-1) of port [TimeBaseProviderNotification\\_Eth](#page-160-4) has yet occurred to pass all blocks to the application), the StbM shall overwrite the block containing the oldest measurement data upon invocation of [StbM\\_EthSetPdelayResponderData](#page-144-5).c*[\(RS\\_TS\\_00034\)](#page-26-0)*

<span id="page-103-0"></span>**[SWS\_StbM\_00479]** dFor each Time Base, which

[\[SWS\\_StbM\\_00522\]](#page-99-1).

[Notification\\_Eth](#page-160-4).

[\[SWS\\_StbM\\_00523\]](#page-99-2).c*[\(RS\\_TS\\_00034\)](#page-26-0)*

<span id="page-103-2"></span>**[SWS\_StbM\_00481]** dFor each Time Base, which

If so, the StbM shall pass all new blocks to the application by (repeatedly, block by block) calling operation [SetPdelayResponderData](#page-171-1) of port [TimeBaseProvider-](#page-160-4)

The StbM shall pass the blocks starting with the block containing the oldest data and followed by the blocks in ascending order regarding their age (i.e., FIFO order). The

block containing the newest data shall be passed last.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

• Slave Validation Record Table

• Master Validation Record Table

• Pdelay Initiator Validation Record Table

• Pdelay Responder Validation Record Table

If the StbM detects any inconsistency it raises a status flag.

(refer to [\[SWS\\_StbM\\_00466\]](#page-96-3))

(refer to [\[SWS\\_StbM\\_00468\]](#page-97-1))

(refer to [\[SWS\\_StbM\\_00522\]](#page-99-1))

(refer to [\[SWS\\_StbM\\_00523\]](#page-99-2)).

cessed by the application.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

• Time Validation is enabled

[VirtualLocalTime](#page-122-6) returns E\_OK),

[\[SWS\\_StbM\\_00433\]](#page-39-1)) then the StbM shall in that order

[tualLocalTime](#page-121-4) returns E\_OK),

<span id="page-104-2"></span>**[SWS\_StbM\_00477]** dThe StbM shall ensure data integrity of the blocks in the

If a block is currently being overwritten, it shall not be passed to the application.

<span id="page-104-1"></span>**7.17.3 Monitoring the progression of the Local Instance of Global Time**

<span id="page-104-3"></span>**[SWS\_StbM\_00599]**{DRAFT} dFor Synchronized and a Pure Local Time Base if

• and the Fallback [Virtual Local Time](#page-18-1) is valid (i.e., [StbM\\_GetFallback-](#page-122-6)

• and the Primary [Virtual Local Time](#page-18-1) is valid (i.e., [StbM\\_GetCurrentVir-](#page-121-4)

when the StbM is about to update the [Main Time Tuple](#page-16-4) for the Time Base (refer to

105 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

If a block is currently passed to the application, it shall not be overwritten until pro-

If the Primary and Fallback [Virtual Local Time](#page-18-1) both are present, the StbM can use the the Fallback [Virtual Local Time](#page-18-1) to monitor the Primary [Local In](#page-16-1)[stance of the Global Time](#page-16-1) and with that the underlying Primary [Virtual Lo-](#page-18-1)

[Notification\\_Eth](#page-160-4).

<span id="page-104-0"></span>**7.17.2.3 Common**

[cal Time](#page-18-1).

1. save the current [Main Time Triple](#page-16-9) of the Time Base as the **previous** [Main](#page-16-9)

2. update the **current** [Main Time Tuple](#page-16-4) of the Time Base (refer to

**Note:** The previous [Main Time Triple](#page-16-9) is only updated when the Primary [Virtual](#page-18-1)

• and the Primary [Virtual Local Time](#page-18-1) is valid (refer to [\[SWS\\_StbM\\_00437\]](#page-35-1))

• and the Fallback [Virtual Local Time](#page-18-1) is valid (refer to [\[SWS\\_StbM\\_00595\]](#page-37-3)),

T LM onitor = T LMain(prev) + (T VF allback − T VF allback\_Main(prev)) (7.5)

when the StbM updates the [Local Instance of the Global Time](#page-16-1) (TL) of the

using the **previous** [Main Time Tuple](#page-16-4) [TLMain(prev), TVMain(prev), TVFallback\_Main(prev)] (re-

**Rationale:** TLMonitor is calculated based on the **previous** [Main Time Triple](#page-16-9) to achieve freedom from interference, i.e., **current** [Main Time Triple](#page-16-9) and **previous** [Main Time Triple](#page-16-9) are separated in memory and if one got corrupted, this could still be detected based on the other one. Note however that there are also other means to

**Note:** Extrapolation for monitoring purposes currently does not support rate correction.

when the monitoring value (TLMonitor) has been updated (refer to [\[SWS\\_StbM\\_00596\]](#page-105-0)),

then the StbM shall compare TLMonitor to the current value of the [Local Instance](#page-16-1)

If the absolute value of the difference between TL and TLMonitor is greater than the threshold referenced by parameter [StbMMaxProgressionMismatchThreshold](#page-212-2), then the StbM shall set the [TIME\\_PROGRESSION\\_INCONSISTENCY](#page-179-3) bit in timebaseStatus, else the StbM shall reset the [TIME\\_PROGRESSION\\_INCONSISTENCY](#page-179-3) bit.c

106 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

if Time Validation is enabled (i.e., [StbMTimeValidation](#page-233-1) is configured)

then the StbM shall calculate a value TLMonitor for the Time Base according to

<span id="page-105-0"></span>**[SWS\_StbM\_00596]**{DRAFT} dFor Synchronized and a Pure Local Time Base if

[Time Triple](#page-16-9) [TLMain(prev), TVMain(prev), TVFallback\_Main(prev)]

[\[SWS\\_StbM\\_00433\]](#page-39-1))

• Time Validation is enabled

[Local Time](#page-18-1) is available.

fer to [\[SWS\\_StbM\\_00599\]](#page-104-3))

achieve freedom from interference.

[of the Global Time](#page-16-1) (TL).

*[\(RS\\_TS\\_00040\)](#page-27-3)*

<span id="page-105-1"></span>**[SWS\_StbM\_00597]**{DRAFT} dFor a Time Base

<span id="page-105-2"></span>**[SWS\_StbM\_00603]**{DRAFT} dFor a Time Base if

c*[\(RS\\_TS\\_00040\)](#page-27-3)*

c*[\(RS\\_TS\\_00041\)](#page-27-1)*

Time Base

• Time Validation is enabled (i.e., [StbMTimeValidation](#page-233-1) is configured)

• Time Validation is not enabled (i.e., [StbMTimeValidation](#page-233-1) is not configured)

Rate Validation is to establish a robust framework for clock synchronization, particularly

Clocks in a system can experience variations in their rates from effects like rate jitter, or rate wander. Jitter describes a short-term frequency variation while the term wander is typically used to describe rather long-term frequency variations or drift. These variations, if left unchecked, could lead to inaccurate timekeeping and synchronization

By comparing the elapsed time measurements (∆TGValidation) from the Global Time Master clock and (∆TVValidation) from the local clock of a Time Slave (which is inherently done upon rate correction), the system can assess if the clock deviation between Master and Slave is exceeding a predefined threshold. This check helps to catch potential discontinuities in the local clock's timekeeping capabilities. A central entity could even figure out whether the Master or a Slave clock is running unstable by evaluating measurements from several Slave against the

• **Master Clock (Global Time) vs. Synchronized Clock (Local Instance of**

The process involves comparing the elapsed time measurements of the master clock (∆TGValidation) with the synchronized clock (∆TLValidation). This comparison

107 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• **Master Clock (Global Time) vs. Local Clock (Virtual Local Time):**

• or the Primary or Fallback [Virtual Local Time](#page-18-1) are not available

then [StbM\\_GetCurrentSafeTime](#page-120-4) shall return E\_NOT\_OK.c*[\(RS\\_TS\\_00043\)](#page-27-4)*

• and the Primary [Virtual Local Time](#page-18-1) is available

• and Fallback [Virtual Local Time](#page-18-1) is available

then [StbM\\_GetCurrentSafeTime](#page-120-4) shall return E\_OK and

• the current Primary [Virtual Local Time](#page-18-1),

• the current Fallback [Virtual Local Time](#page-18-1),

<span id="page-106-1"></span>**[SWS\_StbM\_00604]**{DRAFT} dFor a Time Base if

• the current timeBaseStatus.

c*[\(RS\\_TS\\_00043\)](#page-27-4)*

<span id="page-106-0"></span>**7.17.4 Rate validation**

issues.

in scenarios involving multiple clocks.

Global Time Master.

**Global Time):**

• the current [Local Instance of the Global Time](#page-16-1),

verifies the accuracy of the synchronization process and identifies any discrep-

• **Local Clock (Virtual Local Time) vs. Synchronized Clock (Local Instance of**

Another comparison is made between the elapsed time measurements of the local clock (∆TVValidation) and the synchronized clock (∆TLValidation). This check ensures that the local clock aligns with the synchronized time, contributing to

The objective is to create a comprehensive validation mechanism that confirms the alignment of different clocks, promoting accurate timekeeping and synchronization across the system. Upon receiving slave timing data via ([StbM\\_BusSetGlobalTime](#page-128-2)) from the Timesync module, StbM will perform rate validation if time validation support

• **Rate Jitter** according to [7.17.4.1](#page-107-0) ["Calculation of Rate Jitter"](#page-107-0)

• and **Rate Wander** according to [7.17.4.2](#page-109-0) ["Calculation of Rate Wander"](#page-109-0).

Rate Jitter refers to the variation or fluctuation in the rate at which a clock's time drifts

<span id="page-107-1"></span>**[SWS\_StbM\_00612]**{DRAFT} dFor a Time Slave of a Synchronized Time Base, if Time Validation is enabled, then the StbM shall calculate elapsed Global Time ∆TGValidation\_1

• TGRx(i): Value of Global Time member of the latest [Rx Time Tuple](#page-17-5)

• TVRx(i): Value of Local Time member of the latest [Rx Time Tuple](#page-17-5)

• TGRx(i): Value of Global Time member of the previous [Rx Time Tuple](#page-17-5)

<span id="page-107-2"></span>**[SWS\_StbM\_00613]**{DRAFT} dFor a Time Slave of a Synchronized Time Base if Time Validation is enabled, then the StbM shall calculate elapsed Virtual Local Time

108 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

∆T GV alidation\_<sup>1</sup> = T GRx(i) − T GRx(i−1) (7.6)

∆T VV alidation\_<sup>1</sup> = T VRx(i) − T VRx(i−1) (7.7)

ancies between the master clock's time and the synchronized time.

**Global Time):**

consistent and reliable synchronization.

or deviates from the ideal time reference over time.

is on. Rate validation includes check for

<span id="page-107-0"></span>**7.17.4.1 Calculation of Rate Jitter**

TVValidation\_1 by using following formula:

by using following formula:

with:

with:

c*[\(RS\\_TS\\_00043\)](#page-27-4)*

T LV alidation\_<sup>1</sup> = T LSync(i) − T LSync(i−1) (7.8)

• TVRx(i-1): Value of Local Time member of the previous [Rx Time Tuple](#page-17-5)

• TLSync(i): Global Time member of the current [SyncLocal Time Tuple](#page-17-6).

• TLSync(i-1): Local Time member of the previous [SyncLocal Time Tuple](#page-17-6)

• the progression of its [Local Instance of the Global Time](#page-16-1)

<span id="page-108-2"></span>**[SWS\_StbM\_00615]**{DRAFT} dFor a Time Slave of a Synchronized Time Base, if

T GV alidation\_<sup>1</sup> T LV alidation\_<sup>1</sup>

T VV alidation\_<sup>1</sup> T LV alidation\_<sup>1</sup>

then the StbM shall set the [RATEJITTERWANDER\\_EXCEEDED](#page-178-10) bit within timeBaseS-

is not available, then the StbM shall not check for rate jitter.c*[\(RS\\_TS\\_00040,](#page-27-3) [RS\\_TS\\_-](#page-27-1)*

109 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• and the Global Time Master's time with its own local clock.

Global Time TLValidation\_1 by using following formula:

For rate jitter sample calculation StbM will check both,

**–** the absolute value of rate deviation

**–** or the absolute value of the rate deviation

exceeds the [StbMRateJitterThreshold](#page-235-0),

<span id="page-108-0"></span>**[SWS\_StbM\_00616]**{DRAFT} dIf any one of the values

• the Time Validation is enabled

<span id="page-108-1"></span>**[SWS\_StbM\_00614]**{DRAFT} dFor a Time Slave of a Synchronized Time Base, if Time Validation is enabled, then the StbM shall calculate elapsed Local Instance of the

c*[\(RS\\_TS\\_00043\)](#page-27-4)*

c*[\(RS\\_TS\\_00043\)](#page-27-4)*

• and

tatus.c*[\(RS\\_TS\\_00043\)](#page-27-4)*

• TLSync(i-1)

• or TGRx(i-1)

• or TVRx(i-1)

*[00041,](#page-27-1) [RS\\_TS\\_00043\)](#page-27-4)*

with:

AUTOSAR CP R23-11

− 1 (7.9)

− 1 (7.10)

The overall Rate Wander is given by aggregating several "Rate Jitter SamplesMeasurements". However, for validation purposes it is sufficient to consider only the instantaneous variation by evaluating the current value of the Rate Jitter in between two consecutive synchronizations (see [7.17.4.1](#page-107-0) ["Calculation of Rate Jitter"](#page-107-0)) and the current value of the rate wander, i.e., the frequency variation measured via an interval

For StbM shall check both the progression of its [Local Instance of the Global](#page-16-1) [Time](#page-16-1) and the Global Time Master's time with its [Virtual Local Time](#page-18-1) to calculate

<span id="page-109-1"></span>**[SWS\_StbM\_00617]**{DRAFT} dFor a Time Slave of a Synchronized Time Base, if Time Validation is enabled, then the StbM shall further calculate elapsed global time at

• TGRx(i): Value of Global Time member of the latest [Rx Time Tuple](#page-17-5)

• N: Index shift represented by parameter [StbMRateWanderIntervalWindow](#page-235-1)

<span id="page-109-2"></span>**[SWS\_StbM\_00618]**{DRAFT} dFor a Time Slave of a Synchronized Time Base, if Time Validation is enabled, then the StbM shall calculate elapsed [Virtual Local Time](#page-18-1)

• NN: Index shift as given by parameter [StbMRateWanderIntervalWindow](#page-235-1) that

110 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• TGRx(i): Value of Local Time member of the latest [Rx Time Tuple](#page-17-5)

• TGRx(i-N): Value of Global Time member of the N

• TGRx(i-N): Value of Local Time member of the N

defines which sample of [Rx Time Tuple](#page-17-5) to take.

that defines which sample of [Rx Time Tuple](#page-17-5) to take.

∆T GV alidation\_<sup>N</sup> = T GRx(i) − T GRx(i−N) (7.11)

∆T VV alidation\_<sup>N</sup> = T VRx(i) − T VRx(i−N) (7.12)

<span id="page-109-0"></span>**7.17.4.2 Calculation of Rate Wander**

Global Time Master ∆TGValidation\_N as:

of N re-synchronizations.

current one

c*[\(RS\\_TS\\_00043\)](#page-27-4)*

TVValidation\_N as:

current one

c*[\(RS\\_TS\\_00043\)](#page-27-4)*

with:

rate wander.

with

AUTOSAR CP R23-11

th [Rx Time Tuple](#page-17-5) before the

th [Rx Time Tuple](#page-17-5) before the

∆T LV alidation\_<sup>N</sup> = T LSync(i) − T LSync(i−N) (7.13)

<span id="page-110-1"></span>**[SWS\_StbM\_00619]**{DRAFT} dFor a Time Slave of a Synchronized Time Base, if Time Validation is enabled, then the StbM shall calculate elapsed [Local Instance of](#page-16-1)

• TLSync(i): Value of the Global Time member of the latest [SyncLocal Time Tu-](#page-17-6)

• N: Index shift represented by parameter [StbMRateWanderIntervalWindow](#page-235-1)

not two consecutive values received by [StbM\\_BusSetGlobalTime](#page-128-2), as rate wander

<span id="page-110-2"></span>**[SWS\_StbM\_00620]**{DRAFT} dIf value of N, i.e., [StbMRateWanderIntervalWin](#page-235-1)[dow](#page-235-1) is configured as 0 StbM shall disable the rate wander calculation.c*[\(RS\\_TS\\_00043\)](#page-27-4)*

is not available, then the StbM shall not check for rate wander.c*[\(RS\\_TS\\_00043\)](#page-27-4)*

<span id="page-110-0"></span>**[SWS\_StbM\_00622]**{DRAFT} dFor a Time Slave of a Synchronized Time Base, if

∆T GV alidation\_<sup>N</sup> ∆T LV alidation\_<sup>N</sup>

∆T VV alidation\_<sup>N</sup> ∆T LV alidation\_<sup>N</sup>

111 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

th and and (i-N)th samples of TGRx, TVRx or TLSync, respectively, are

that defines which sample of the [SyncLocal Time Tuple](#page-17-6) to take.

• TLSync(i-N): Value of Global Time member of the N

monitors rate fluctuations over longer duration of time.

<span id="page-110-3"></span>**[SWS\_StbM\_00621]**{DRAFT} dIf any one of the values

**–** the absolute value of the rate deviation

**–** or the absolute value of the rate deviation

exceeds the [StbMRateWanderThreshold](#page-235-2),

[the Global Time](#page-16-1) TLValidation\_N as:

before the current one

with:

[ple](#page-17-6).

c*[\(RS\\_TS\\_00043\)](#page-27-4)*

• TLSync(i-N)

• or TGRx(i-N)

• or TVRx(i-N)

• and

• the Time Validation is enabled

**Note:** The i

AUTOSAR CP R23-11

th [SyncLocal Time Tuple](#page-17-6)

− 1 (7.14)

− 1 (7.15)

then the StbM shall set the [RATEJITTERWANDER\\_EXCEEDED](#page-178-10) bit within

are absent, then the StbM shall reset the [RATEJITTERWANDER\\_EXCEEDED](#page-178-10) flag.c

The Freshness Value (FV) refers to a monotonic counter that is used to ensure freshness of the authenticated time synchronization messages. Such a monotonic counter could be realized by means of individual message counters, called Freshness Counter, or by a time stamp value called Freshness Timestamp. Freshness Values are to be derived from a Freshness Value Manager (FVM). The role of StbM here is to act as an

More information about handling the FV can be found in [\[8,](#page-19-10) AUTOSAR Specification of

The FVM can be a SWC with which StbM will communicate through an Rte interface, or it can be a CDD, in which case the Api's need to be explicitly added in the StbM

<span id="page-111-1"></span>**[SWS\_StbM\_00541]** dThe StbM shall support the Freshness Values for a Time Do-

<span id="page-111-2"></span>**[SWS\_StbM\_00542]** dIf [StbMQueryFreshnessValue](#page-241-0) is set to CFUNC, the functions:

112 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

main, if [StbMQueryFreshnessValue](#page-241-0) is set to a value different than NONE.

shall call the corresponding configurable interfaces (refer to chapter 8.6.3):

and return the same return value as those.c*[\(RS\\_TS\\_00039\)](#page-27-7)*

StbM\_TimeBaseStatus.c*[\(RS\\_TS\\_00040,](#page-27-3) [RS\\_TS\\_00041,](#page-27-1) [RS\\_TS\\_00043\)](#page-27-4)*

<span id="page-111-3"></span>**[SWS\_StbM\_00623]**{DRAFT} dIf and only if both errors

• Rate Jitter error (refer to [\[SWS\\_StbM\\_00615\]](#page-108-2))

interface between the <Bus>TSyn modules and the FVM.

*[\(RS\\_TS\\_00043\)](#page-27-4)*

configuration.

c*[\(RS\\_TS\\_00039\)](#page-27-7)*

<span id="page-111-0"></span>**7.18 Freshness Value**

Secure Onboard Communication]

• [StbM\\_GetTxFreshness](#page-146-5)

• [StbM\\_GetRxFreshness](#page-149-4)

• [GetTxFreshnessFct](#page-156-5)

• [GetRxFreshnessFct](#page-156-6)

• [SPduTxConfirmationFct](#page-154-8)

• [StbM\\_SPduTxConfirmation](#page-148-3)

• and Rate Wander error (refer to [\[SWS\\_StbM\\_00622\]](#page-110-0))

<span id="page-112-0"></span>**[SWS\_StbM\_00543]** dIf [StbMQueryFreshnessValue](#page-241-0) is set to SERVICE, the func-

**Rationale:** StbM should not take any action on the return of the configurable/service

then StbM shall call [GetTxFreshnessFct](#page-156-5) within [StbM\\_GetTxFreshnessTrunc-](#page-147-4)

then StbM shall call [GetTxFreshness](#page-175-0) within [StbM\\_GetTxFreshnessTruncData](#page-147-4),

then StbM shall call [GetTxFreshnessTruncDataFct](#page-155-3) within [StbM\\_GetTxFresh-](#page-147-4)

then StbM shall call [GetTxFreshnessTruncData](#page-175-1) within [StbM\\_GetTxFresh-](#page-147-4)

113 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

• and [StbMProvideTxTruncatedFreshnessValue](#page-245-2) is set to false,

• and [StbMProvideTxTruncatedFreshnessValue](#page-245-2) is set to false,

• and [StbMProvideTxTruncatedFreshnessValue](#page-245-2) is set to true,

• and [StbMProvideTxTruncatedFreshnessValue](#page-245-2) is set to true,

[nessTruncData](#page-147-4) in order to obtain the truncated FV.c*[\(RS\\_TS\\_00039\)](#page-27-7)*

[nessTruncData](#page-147-4) in order to obtain the truncated FV.c*[\(RS\\_TS\\_00039\)](#page-27-7)*

shall call the corresponding service interfaces (refer to chapter 8.7.4):

and return the same return value as those.c*[\(RS\\_TS\\_00039\)](#page-27-7)*

interfaces, but return it, exactly as received, to the caller.

• [StbMQueryFreshnessValue](#page-241-0) is set to [CFUNC](#page-242-0)

[Data](#page-147-4), and then do the truncation by itself.c*[\(RS\\_TS\\_00039\)](#page-27-7)*

• [StbMQueryFreshnessValue](#page-241-0) is set to [SERVICE](#page-242-1)

and then do the truncation by itself.c*[\(RS\\_TS\\_00039\)](#page-27-7)*

• [StbMQueryFreshnessValue](#page-241-0) is set to [CFUNC](#page-242-0)

• [StbMQueryFreshnessValue](#page-241-0) is set to [SERVICE](#page-242-1)

tions:

• [StbM\\_GetTxFreshness](#page-146-5)

• [StbM\\_GetRxFreshness](#page-149-4)

• [GetTxFreshness](#page-175-0)

• [GetRxFreshness](#page-174-2)

<span id="page-112-1"></span>**[SWS\_StbM\_00564]** dIf

<span id="page-112-2"></span>**[SWS\_StbM\_00565]** dIf

<span id="page-112-3"></span>**[SWS\_StbM\_00566]** dIf

<span id="page-112-4"></span>**[SWS\_StbM\_00567]** dIf

• [SPduTxConfirmation](#page-176-0)

• [StbM\\_SPduTxConfirmation](#page-148-3)

**Note:** Details on how the FV is aligned can be found in SWS\_SecOC\_00220 in the [\[8,](#page-19-10)

User defined Time Base Providers are implemented by a CDD module. Details of the interaction between the StbM and such a CDD module are described in section "Interfacing with StbM module" of [\[9,](#page-19-11) "Complex Driver Design and Integration Guideline"].

The StbM needs to ensure the precision of Synchronized Time Bases (i.e. the Global Time). Therefore, it needs to ensure processing APIs reporting current timestamps without any delay, even so APIs need to support Master/Satellite-approach according to [\[10,](#page-19-12) "Guide to BSW Distribution"]. This is only possible in a synchronous processing directly in the caller context. Means all these APIs are executed in different context and StbM needs to protect the access to according data with multi-core capable means.

<span id="page-113-4"></span>**[SWS\_StbM\_00513]** dThe StbM module shall apply appropriate mechanisms to allow calls of its APIs from other partitions than its main function, e.g. by providing a StbM

**Note:** Parameter [StbMEcucPartitionRef](#page-210-1) references the partition, which the

<span id="page-113-5"></span>**[SWS\_StbM\_00514]** dThe StbM module shall ensure to keep the synchronous contract of its APIs, even so they are called in other partitions than StbM module is assigned

<span id="page-113-3"></span>**[SWS\_StbM\_00199]** dFor any StbM API service other than [StbM\\_Init](#page-118-5) and [StbM\\_-](#page-117-8) [GetVersionInfo](#page-117-8) all out parameters shall remain untouched, if an error occurs during

**Note:** For further details refer to the chapter 7.2 "Error Handling" in [\[4,](#page-19-6) SWS BSW

114 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-113-0"></span>**7.19 Interaction with User Defined Timesync Module (CDD)**

Specification of Secure Onboard Communication].

<span id="page-113-1"></span>**7.20 Multicore Distribution**

satellite.c*[\(SRS\\_BSW\\_00459\)](#page-29-1)*

to.c*[\(SRS\\_BSW\\_00459\)](#page-29-1)*

<span id="page-113-2"></span>**7.21 Error Handling**

[StbM\\_MainFunction](#page-150-8) function is allocated to.

execution of that API service.c*[\(RS\\_TS\\_00025\)](#page-25-3)*

General] and [chapter](#page-116-0) [8](#page-116-0) for API specific error handling.

<span id="page-114-10"></span><span id="page-114-9"></span><span id="page-114-8"></span><span id="page-114-7"></span>STBM\_E\_INIT\_FAILED 0x11

Section "Error Handling" of the document [\[4,](#page-19-6) SWS BSW General] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-114-6"></span>**[SWS\_StbM\_00041] Definiton of development errors in module StbM** d

*Type of error Related error code Error value* API called with invalid time base ID STBM\_E\_PARAM 0x0A API called while StbM is not initialized STBM\_E\_UNINIT 0x0B API called with invalid pointer in parameter list STBM\_E\_PARAM\_POINTER 0x10

API disabled by configuration STBM\_E\_SERVICE\_DISABLED 0x12 API called with invalid timestamp STBM\_E\_PARAM\_TIMESTAMP 0x25 API called with invalid user data STBM\_E\_PARAM\_USERDATA 0x26

c*[\(SRS\\_BSW\\_00337,](#page-28-1) [SRS\\_BSW\\_00385,](#page-28-2) [SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00327,](#page-28-3)*

115 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

consisting of five error types which may occur in BSW modules.

<span id="page-114-0"></span>**7.22 Error Classification**

the respective subsections below.

<span id="page-114-1"></span>**7.22.1 Development Errors**

StbM\_Init called with an invalid configuration

pointer

*[SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-114-2"></span>**7.22.2 Runtime Errors**

There are no runtime errors.

<span id="page-114-3"></span>**7.22.3 Transient Faults**

There are no transient faults.

<span id="page-114-4"></span>**7.22.4 Production Errors**

There are no production errors.

<span id="page-114-5"></span>**7.22.5 Extended Production Errors**

There are no extended production errors.

For details refer to the chapter 5.1.8 "Version Check" in [\[4,](#page-19-6) SWS BSW General].

116 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-115-0"></span>**7.23 Version Check**

<span id="page-116-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

Can Can\_GeneralTypes.h Can\_TimeStampType (draft)

*Module Header File Imported Type*

Gpt Gpt.h Gpt\_ChannelType

Std Std\_Types.h Std\_ReturnType

<span id="page-116-6"></span>**Tags:** atp.Status=draft

<span id="page-116-5"></span>**[SWS\_StbM\_00051] Definition of imported datatypes of module StbM** d

Gpt.h Gpt\_ValueType

Os.h StatusType Os.h TickRefType Os.h TickType

Rte\_Os\_Type.h CounterType

Std\_Types.h Std\_VersionInfoType

<span id="page-116-4"></span>**[SWS\_StbM\_91017]**{DRAFT} **Definition of Std\_ReturnType-extension for module**

*Range* STBM\_E\_BUSY 0x02 The function call failed because

117 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Eth.h Eth\_RateDeviationStatusType (draft) Eth.h Eth\_RateDeviationType (draft) Eth\_GeneralTypes.h Eth\_TimeStampQualType (obsolete)

Eth\_GeneralTypes.h Eth\_TimeStampType (obsolete)

Os.h ScheduleTableStatusRefType Os.h ScheduleTableStatusType Os.h ScheduleTableType

<span id="page-116-1"></span>**8.1 Imported types**

Eth

Os

**StbM** d

c*[\(SRS\\_BSW\\_00301\)](#page-27-8)*

*Description* –

c*[\(RS\\_TS\\_00039\)](#page-27-7)*

*Available via* StbM.h

<span id="page-116-2"></span>**8.2 Type definitions**

<span id="page-116-3"></span>**8.2.1 Extension to Std\_ReturnType**

AUTOSAR CP R23-11

the service is still busy

<span id="page-117-0"></span>**8.2.2 StbM\_ConfigType**

*Kind* Structure

*Available via* StbM.h

c*[\(SRS\\_BSW\\_00414\)](#page-29-3)*

*Elements*

*Elements*

*Name* StbM\_ConfigType

<span id="page-117-1"></span>**8.2.3 StbM\_MeasurementType**

*Name* StbM\_MeasurementType

<span id="page-117-10"></span><span id="page-117-7"></span>pathDelay

rate Deviation

*Type* uint32

*Description* Structure which contains additional measurement data

This is a list of functions provided for upper layer modules.

*Kind* Structure

*Available via* StbM.h

<span id="page-117-2"></span>**8.3 Function definitions**

<span id="page-117-3"></span>**8.3.1 StbM\_GetVersionInfo**

*Service Name* StbM\_GetVersionInfo

*Syntax* void StbM\_GetVersionInfo (

)

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

<span id="page-117-6"></span>**[SWS\_StbM\_00249] Definition of datatype StbM\_ConfigType** d

<span id="page-117-4"></span>**[SWS\_StbM\_00384] Definition of datatype StbM\_MeasurementType** d

*Type* Eth\_RateDeviationType

<span id="page-117-5"></span>**[SWS\_StbM\_00066] Definition of API function StbM\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

<span id="page-117-8"></span>5

118 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* Propagation delay in nanoseconds

*Comment* Rate deviation value as calculated by Timesync module

<span id="page-117-9"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the StbM module.

4

*Parameters (out)* versioninfo Pointer to the memory location holding the version information of the module.

<span id="page-118-2"></span>**[SWS\_StbM\_00094]** dIf development error detection for the StbM module is enabled the function [StbM\\_GetVersionInfo](#page-117-8) shall raise the development error [STBM\\_E\\_](#page-114-7) [PARAM\\_POINTER](#page-114-7) and return if versioninfo is a NULL pointer (NULL\_PTR).c*[\(SRS\\_-](#page-29-2)*

*Service ID [hex]* 0x05

*Return value* None

*Available via* StbM.h

*[BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00337\)](#page-28-1)*

*Service Name* StbM\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* StbM.h

equal to 0.c*[\(SRS\\_BSW\\_00406\)](#page-29-5)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void StbM\_Init (

)

c*[\(SRS\\_BSW\\_00407\)](#page-29-4)*

<span id="page-118-0"></span>**8.3.2 StbM\_Init**

*Description* Returns the version information of this module.

<span id="page-118-1"></span>**[SWS\_StbM\_00052] Definition of API function StbM\_Init** d

<span id="page-118-5"></span>[const StbM\\_ConfigType\\*](#page-117-9) ConfigPtr

c*[\(SRS\\_BSW\\_00101,](#page-27-9) [SRS\\_BSW\\_00358,](#page-28-5) [SRS\\_BSW\\_00414\)](#page-29-3)* The ECU State Manager calls the function [StbM\\_Init](#page-118-5) during the startup phase of the ECU in order to initialize the module. The StbM is not functional until this function has been called.

<span id="page-118-3"></span>**[SWS\_StbM\_00100]** dA static status variable denoting if the StbM is initialized shall be initialized with value 0 before any APIs of the StbM are called.c*[\(SRS\\_BSW\\_00406\)](#page-29-5)*

<span id="page-118-4"></span>**[SWS\_StbM\_00121]** d[StbM\\_Init](#page-118-5) shall set the static status variable to a value not

119 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

*Description* Initializes the Synchronized Time-base Manager

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-119-0"></span>**8.3.3 StbM\_GetCurrentTime**

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* StbM.h

• not configured or

*[RS\\_TS\\_00014\)](#page-24-2)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* StbM\_GetCurrentTime

)

*Syntax* Std\_ReturnType StbM\_GetCurrentTime (

*Parameters (in)* timeBaseId time base reference

*Return value* Std\_ReturnType E\_OK: successful

called with a parameter [timeBaseId](#page-119-5), which is

• within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-119-1"></span>**[SWS\_StbM\_00195] Definition of API function StbM\_GetCurrentTime** d

[StbM\\_TimeTupleType\\*](#page-183-7) timeTuple, [StbM\\_UserDataType\\*](#page-185-7) userData

*Parameters (out)* timeTuple Current time tuple that is valid at this time

<span id="page-119-7"></span><span id="page-119-6"></span><span id="page-119-5"></span>userData User data of the Time Base

*Description* Returns a time tuple (Local time, Global time and Timebase status) and user data details Note:

c*[\(RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00030,](#page-25-7) [RS\\_TS\\_00031,](#page-25-8)*

<span id="page-119-2"></span>**[SWS\_StbM\_00196]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-119-4) [GetCurrentTime](#page-119-4) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if

<span id="page-119-3"></span>**[SWS\_StbM\_00197]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-119-4) [GetCurrentTime](#page-119-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-7) [POINTER,](#page-114-7) if called with a NULL pointer for parameter [timeTuple](#page-119-6) or [userData](#page-119-7).c

120 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

(i.e., the risk that the time stamp is outdated on return of the function call).

This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption

<span id="page-119-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

<span id="page-120-1"></span>**[SWS\_StbM\_91027]**{DRAFT} **Definition of API function StbM\_GetCurrentSafe**

<span id="page-120-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

<span id="page-120-7"></span>userData User data of the Time Base

*Description* Returns a time triple (Local Time, Fallback Local Time, Global time and timebase status) and

c*[\(RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00030,](#page-25-7) [RS\\_TS\\_00031,](#page-25-8)*

<span id="page-120-2"></span>**[SWS\_StbM\_00598]**{DRAFT} dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_GetCurrentSafeTime](#page-120-4) shall report to DET the development error [STBM\\_E\\_](#page-114-8)

<span id="page-120-3"></span>**[SWS\_StbM\_00605]**{DRAFT} dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_GetCurrentSafeTime](#page-120-4) shall report to DET the development error [STBM\\_E\\_](#page-114-7) [PARAM\\_POINTER,](#page-114-7) if called with a NULL pointer for parameter [timeTriple](#page-120-6) or [user-](#page-120-7)

121 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-120-6"></span><span id="page-120-5"></span>timeTriple Current time triple values (Current time , Current fallback time,

user data details. Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

and global time)

E\_NOT\_OK: failed

[StbM\\_TimeTripleType\\*](#page-183-8) timeTriple, [StbM\\_UserDataType\\*](#page-185-7) userData

<span id="page-120-0"></span>**8.3.4 StbM\_GetCurrentSafeTime**

*Service Name* StbM\_GetCurrentSafeTime (draft)

)

*Service ID [hex]* 0x30

*Parameters (inout)* None

*Available via* StbM.h

• not configured or

• within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

[Data](#page-120-7)c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*Parameters (out)*

*[RS\\_TS\\_00014\)](#page-24-2)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType StbM\_GetCurrentSafeTime (

*Parameters (in)* timeBaseId time base reference

*Return value* Std\_ReturnType E\_OK: successful

function call).

**Tags:** atp.Status=draft

[PARAM,](#page-114-8) if called with a parameter [timeBaseId](#page-120-5), which is

**Time** d

<span id="page-121-2"></span>**[SWS\_StbM\_00200]**{OBSOLETE} **Definition of API function StbM\_GetCurrent**

<span id="page-121-7"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [StbM\\_TimeStampExtendedType\\*](#page-182-4) timeStamp,

<span id="page-121-0"></span>**8.3.5 StbM\_GetCurrentTimeExtended**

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

[StbM\\_UserDataType\\*](#page-185-7) userData

*Parameters (out)* timeStamp Current time stamp that is valid at this time

userData User data of the Time Base

*Description* Returns a time value (Local Time Base derived from Global Time Base) in extended format.

<span id="page-121-3"></span>**[SWS\_StbM\_91006] Definition of API function StbM\_GetCurrentVirtualLocalTime**

<span id="page-121-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [StbM\\_VirtualLocalTimeType\\*](#page-181-4) localTimePtr

<span id="page-121-5"></span>E\_NOT\_OK: failed

122 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the function call).

**TimeExtended** d

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* StbM.h

*Service ID [hex]* 0x1e

*Parameters (inout)* None

*Available via* StbM.h

c*[\(RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00008\)](#page-23-2)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c*[\(RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00014\)](#page-24-2)*

<span id="page-121-1"></span>**8.3.6 StbM\_GetCurrentVirtualLocalTime**

*Service Name* StbM\_GetCurrentVirtualLocalTime

<span id="page-121-6"></span>)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-122-2"></span>**[SWS\_StbM\_00444]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-121-4) [GetCurrentVirtualLocalTime](#page-121-4) shall report to DET the development error [STBM\\_](#page-114-7) [E\\_PARAM\\_POINTER,](#page-114-7) if called with a NULL pointer for parameter [localTimePtr](#page-121-5).c

<span id="page-122-3"></span>**[SWS\_StbM\_00445]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-121-4) [GetCurrentVirtualLocalTime](#page-121-4) shall report to DET the development error [STBM\\_](#page-114-8)

<span id="page-122-1"></span>**[SWS\_StbM\_91029]**{DRAFT} **Definition of API function StbM\_GetFallbackVirtual**

<span id="page-122-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [StbM\\_VirtualLocalTimeType\\*](#page-181-4) localTimePtr

E\_NOT\_OK: failed

<span id="page-122-4"></span>**[SWS\_StbM\_00625]**{DRAFT} dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_GetFallbackVirtualLocalTime](#page-122-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER,](#page-114-7) if called with a NULL pointer for parameter localTimePtrc

<span id="page-122-5"></span>**[SWS\_StbM\_00626]**{DRAFT} dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_GetFallbackVirtualLocalTime](#page-122-6) shall report to DET the development error

123 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

• is within the reserved value range.

<span id="page-122-0"></span>**8.3.7 StbM\_GetFallbackVirtualLocalTime**

)

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Available via* StbM.h

• is not configured or

c*[\(RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00008\)](#page-23-2)*

*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

• is within the reserved value range

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* StbM\_GetFallbackVirtualLocalTime (draft)

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

*Syntax* Std\_ReturnType StbM\_GetFallbackVirtualLocalTime (

*Parameters (out)* localTimePtr Current Fallback Virtual Local Time value

*Description* Returns the Fallback Virtual Local Time of the referenced Time Base.

[STBM\\_E\\_PARAM,](#page-114-8) if called with a parameter timeBaseId, which

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

• is not configured or

**LocalTime** d

[E\\_PARAM,](#page-114-8) if called with a parameter [timeBaseId](#page-121-6), which

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-123-1"></span>**[SWS\_StbM\_00213] Definition of API function StbM\_SetGlobalTime** d

<span id="page-123-7"></span><span id="page-123-6"></span>timeBaseId time base reference timeStamp New time stamp

<span id="page-123-8"></span>userData New user data (if not NULL)

*Description* Allows the Customers to set the new global time that has to be valid for the system, which will

<span id="page-123-2"></span>**[SWS\_StbM\_00214]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-123-5) [SetGlobalTime](#page-123-5) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if

<span id="page-123-3"></span>**[SWS\_StbM\_00215]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-123-5) [SetGlobalTime](#page-123-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-7) [POINTER,](#page-114-7) if called with a NULL pointer for parameter [timeStamp](#page-123-6).c*[\(SRS\\_BSW\\_-](#page-29-2)*

<span id="page-123-4"></span>**[SWS\_StbM\_00448]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-123-5) [SetGlobalTime](#page-123-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-9) [TIMESTAMP,](#page-114-9) if called with a parameter [timeStamp](#page-123-6) that contains invalid elements (e.g., nanoseconds part > 999999999 ns).c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

124 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

be sent to the busses. This function will be used if a Time Master is present in this ECU.

<span id="page-123-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [const StbM\\_TimeStampType\\*](#page-182-5) timeStamp, [const StbM\\_UserDataType\\*](#page-185-7) userData

<span id="page-123-0"></span>**8.3.8 StbM\_SetGlobalTime**

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• not configured or

*[00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

c*[\(RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00010\)](#page-24-3)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* StbM\_SetGlobalTime

)

*Syntax* Std\_ReturnType StbM\_SetGlobalTime (

*Return value* Std\_ReturnType E\_OK: successful

called with a parameter [timeBaseId](#page-123-7), which is

• within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-124-4"></span>**[SWS\_StbM\_00449]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-123-5) [SetGlobalTime](#page-123-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_USER-](#page-114-10)[DATA,](#page-114-10) if called with an invalid value of parameter [userData](#page-123-8), i.e., [userData](#page-123-8)->[user-](#page-185-6)

<span id="page-124-1"></span>**[SWS\_StbM\_00385] Definition of API function StbM\_UpdateGlobalTime** d

<span id="page-124-8"></span><span id="page-124-7"></span>timeBaseId time base reference timeStamp New time stamp

immediate transmission of the Global Time.

<span id="page-124-9"></span>userData New user data (if not NULL)

E\_NOT\_OK: failed

used if a Time Master is present in this ECU. Using UpdateGlobalTime will not lead to an

*Description* Allows the Customers to set the Global Time that will be sent to the buses. This function will be

<span id="page-124-2"></span>**[SWS\_StbM\_00340]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-124-6) [UpdateGlobalTime](#page-124-6) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if

<span id="page-124-3"></span>**[SWS\_StbM\_00341]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-124-6) [UpdateGlobalTime](#page-124-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-7) [POINTER,](#page-114-7) if called with a NULL pointer for parameter [timeStamp](#page-124-8).c*[\(SRS\\_BSW\\_-](#page-29-2)*

<span id="page-124-5"></span>**[SWS\_StbM\_00451]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-124-6) [UpdateGlobalTime](#page-124-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-9) [TIMESTAMP,](#page-114-9) if called with a parameter [timeStamp](#page-124-8) that contains invalid elements (e.g., nanoseconds part > 999999999 ns).c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

125 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-124-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [const StbM\\_TimeStampType\\*](#page-182-5) timeStamp, [const StbM\\_UserDataType\\*](#page-185-7) userData

[DataLength](#page-185-6) > 3.c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*Syntax* Std\_ReturnType StbM\_UpdateGlobalTime (

*Return value* Std\_ReturnType E\_OK: successful

called with a parameter [timeBaseId](#page-124-7), which is

• within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-124-0"></span>**8.3.9 StbM\_UpdateGlobalTime**

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• not configured or

*[00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

c*[\(RS\\_TS\\_00010\)](#page-24-3)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* StbM\_UpdateGlobalTime

)

<span id="page-125-4"></span>**[SWS\_StbM\_00452]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-124-6) [UpdateGlobalTime](#page-124-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-10) [USERDATA,](#page-114-10) if called with an invalid value of parameter [userData](#page-124-9), i.e., [userData](#page-124-9)-[>](#page-185-6)

[userDataLength](#page-185-6) > 3.c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-125-1"></span>**[SWS\_StbM\_00218] Definition of API function StbM\_SetUserData** d

<span id="page-125-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

E\_NOT\_OK: failed

*Description* Allows the Customers to set the new User Data that has to be valid for the system, which will be

<span id="page-125-2"></span>**[SWS\_StbM\_00219]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-125-6) [SetUserData](#page-125-6) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if called

<span id="page-125-3"></span>**[SWS\_StbM\_00220]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_Se](#page-125-6)[tUserData](#page-125-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER,](#page-114-7) if called with a NULL pointer for parameter [userData](#page-125-8).c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_-](#page-28-4)*

<span id="page-125-5"></span>**[SWS\_StbM\_00457]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_Se](#page-125-6)[tUserData](#page-125-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_USERDATA,](#page-114-10) if called with an invalid value of parameter [userData](#page-125-8), i.e., [userData](#page-125-8)->[userDataL-](#page-185-6)

126 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[const StbM\\_UserDataType\\*](#page-185-7) userData

<span id="page-125-8"></span><span id="page-125-7"></span>userData New User Data

<span id="page-125-0"></span>**8.3.10 StbM\_SetUserData**

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• is not configured or

with a parameter [timeBaseId](#page-125-7), which

• is within the reserved value range.

[ength](#page-185-6) > 3.c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

c*[\(RS\\_TS\\_00015\)](#page-24-6)*

*[BSW\\_00323\)](#page-28-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* StbM\_SetUserData

)

*Syntax* Std\_ReturnType StbM\_SetUserData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

sent to the busses.

<span id="page-126-0"></span>**8.3.11 StbM\_SetOffset**

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

c*[\(RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00013\)](#page-24-5)*

a parameter [timeBaseId](#page-126-7), which

• is within the reserved value range.

[ength](#page-185-6) > 3.c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

• is not configured or

*[BSW\\_00323\)](#page-28-4)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* StbM\_SetOffset

*Syntax* Std\_ReturnType StbM\_SetOffset (

*Return value* Std\_ReturnType E\_OK: successful

• refers to a Synchronized or Pure Local Time Base or

)

<span id="page-126-1"></span>**[SWS\_StbM\_00223] Definition of API function StbM\_SetOffset** d

<span id="page-126-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [const StbM\\_TimeStampType\\*](#page-182-5) timeStamp, [const StbM\\_UserDataType\\*](#page-185-7) userData

<span id="page-126-9"></span>userData New User Data (Or NULL if no new user data is provided)

E\_NOT\_OK: failed

*Description* Allows the Customers and the Timesync Modules to set the Offset Time and the User Data.

<span id="page-126-2"></span>**[SWS\_StbM\_00224]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-126-6) [SetOffset](#page-126-6) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if called with

<span id="page-126-3"></span>**[SWS\_StbM\_00225]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-126-6) [SetOffset](#page-126-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER,](#page-114-7) if called with a NULL pointer for parameter [timeStamp](#page-126-8).c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_-](#page-28-4)*

<span id="page-126-4"></span>**[SWS\_StbM\_00453]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-126-6) [SetOffset](#page-126-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_TIMES-](#page-114-9)[TAMP,](#page-114-9) if called with a parameter [timeStamp](#page-126-8) that contains invalid elements (e.g.,

<span id="page-126-5"></span>**[SWS\_StbM\_00454]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-126-6) [SetOffset](#page-126-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_USERDATA,](#page-114-10) if called with an invalid value of parameter [userData](#page-126-9), i.e., [userData](#page-126-9)->[userDataL-](#page-185-6)

127 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

nanoseconds part > 999999999 ns).c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-126-8"></span><span id="page-126-7"></span>timeBaseId time base reference timeStamp New offset time stamp

<span id="page-127-0"></span>**8.3.12 StbM\_GetOffset**

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Available via* StbM.h

a parameter [timeBaseId](#page-127-5), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

• is not configured or

*[00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* StbM\_GetOffset

*Syntax* Std\_ReturnType StbM\_GetOffset (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

c*[\(RS\\_TS\\_00012,](#page-24-4) [RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00031\)](#page-25-8)*

*Parameters (out)* timeStamp Current Offset Time value

• refers to a Synchronized or Pure Local Time Base or

)

<span id="page-127-1"></span>**[SWS\_StbM\_00228] Definition of API function StbM\_GetOffset** d

[StbM\\_TimeStampType\\*](#page-182-5) timeStamp, [StbM\\_UserDataType\\*](#page-185-7) userData

<span id="page-127-7"></span><span id="page-127-6"></span><span id="page-127-5"></span>userData Current User Data

*Description* Allows the Timesync Modules to get the current Offset Time and User Data.

E\_NOT\_OK: failed

<span id="page-127-2"></span>**[SWS\_StbM\_00229]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-127-4) [GetOffset](#page-127-4) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if called with

<span id="page-127-3"></span>**[SWS\_StbM\_00230]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-127-4) [GetOffset](#page-127-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER,](#page-114-7) if called with a NULL pointer for parameter [timeStamp](#page-127-6) or [userData](#page-127-7).c*[\(SRS\\_BSW\\_-](#page-29-2)*

128 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-127-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

<span id="page-128-3"></span>**[SWS\_StbM\_91005]**{OBSOLETE} **Definition of API function StbM\_BusGetCurrent**

[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [StbM\\_TimeStampType\\*](#page-182-5) globalTimePtr, [StbM\\_VirtualLocalTimeType\\*](#page-181-4) localTimePtr,

<span id="page-128-8"></span>globalTimePtr Value of the local instance of the Global Time, which is sampled when the function is called localTimePtr Value of the Virtual Local Time, which is sampled when the

function is called

E\_NOT\_OK: failed

userData User data of the Time Base

c*[\(RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00006,](#page-23-3) [RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00031,](#page-25-8) [RS\\_TS\\_00014\)](#page-24-2)*

<span id="page-128-4"></span>**[SWS\_StbM\_00233] Definition of API function StbM\_BusSetGlobalTime** d

<span id="page-128-9"></span><span id="page-128-6"></span>timeBaseId Time Base reference timeTuplePtr Rx Time Tuple

<span id="page-128-5"></span>userDataPtr New User Data (if not NULL)

5

129 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-128-7"></span>measureDataPtr New measurement data

<span id="page-128-2"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [const StbM\\_TimeTupleType\\*](#page-183-7) timeTuplePtr, [const StbM\\_UserDataType\\*](#page-185-7) userDataPtr, [const StbM\\_MeasurementType\\*](#page-117-10) measureDataPtr

*Description* Returns the current Time Tuple, status and User Data of the Time Base.

[StbM\\_UserDataType\\*](#page-185-7) userData

<span id="page-128-0"></span>**8.3.13 StbM\_BusGetCurrentTime**

*Service Name* StbM\_BusGetCurrentTime (obsolete)

)

*Service ID [hex]* 0x1f

*Parameters (inout)* None

*Available via* StbM.h

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-128-1"></span>**8.3.14 StbM\_BusSetGlobalTime**

*Service Name* StbM\_BusSetGlobalTime

)

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType StbM\_BusGetCurrentTime (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=obsolete

*Syntax* Std\_ReturnType StbM\_BusSetGlobalTime (

**Time** d

4

<span id="page-129-0"></span>**[SWS\_StbM\_00234]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-128-2) [BusSetGlobalTime](#page-128-2) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if

**Note:** A parameter [timeBaseId](#page-128-9) within the reserved value range indicates legacy use.

<span id="page-129-1"></span>**[SWS\_StbM\_00235]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-128-2) [BusSetGlobalTime](#page-128-2) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-7)

<span id="page-129-2"></span>**[SWS\_StbM\_00455]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-128-2) [BusSetGlobalTime](#page-128-2) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-9) [TIMESTAMP,](#page-114-9) if called with a parameter [timeTuplePtr](#page-128-6) that references invalid timestamps (e.g., nanoseconds part > 999999999 ns).c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_-](#page-28-4)*

<span id="page-129-3"></span>**[SWS\_StbM\_00456]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-128-2) [BusSetGlobalTime](#page-128-2) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-10) [USERDATA,](#page-114-10) if called with a parameter [userDataPtr](#page-128-5) that references an invalid length, i.e., [userDataPtr](#page-128-5)->[userDataLength](#page-185-6) > 3.c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

130 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Description* Allows the Time Base Provider Modules to forward the Rx Time Tuple to the StbM.

c*[\(RS\\_TS\\_00007,](#page-23-5) [RS\\_TS\\_00030,](#page-25-7) [RS\\_TS\\_00031,](#page-25-8) [RS\\_TS\\_00034\)](#page-26-0)*

E\_NOT\_OK: failed

*Return value* Std\_ReturnType E\_OK: successful

called with a parameter [timeBaseId](#page-128-8), which

• refers to a Pure Local Time Base or

• is within the reserved value range

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

[POINTER,](#page-114-7) if called with a NULL pointer for parameter

*Available via* StbM.h

• is not configured or

• [timeTuplePtr](#page-128-6)

*[00323\)](#page-28-4)*

• [measureDataPtr](#page-128-7)

<span id="page-130-0"></span>**8.3.15 StbM\_GetRateDeviation**

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Available via* StbM.h

• is not configured or

*[00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*Service ID [hex]* 0x12

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-130-1"></span>**8.3.16 StbM\_SetRateCorrection**

*Service Name* StbM\_SetRateCorrection

)

*Syntax* Std\_ReturnType StbM\_SetRateCorrection (

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* StbM\_GetRateDeviation

<span id="page-130-8"></span>)

called with a parameter [timeBaseId](#page-130-8), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*Syntax* Std\_ReturnType StbM\_GetRateDeviation (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

*Description* Returns value of the current rate deviation of a Time Base

<span id="page-130-2"></span>**[SWS\_StbM\_00378] Definition of API function StbM\_GetRateDeviation** d

*Parameters (out)* rateDeviation Value of the current rate deviation of a Time Base

<span id="page-130-9"></span>E\_NOT\_OK: failed

<span id="page-130-4"></span>**[SWS\_StbM\_00379]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-130-7) [GetRateDeviation](#page-130-7) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if

<span id="page-130-5"></span>**[SWS\_StbM\_00380]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-130-7) [GetRateDeviation](#page-130-7) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-7) [POINTER,](#page-114-7) if called with a NULL pointer for parameter [rateDeviation](#page-130-9).c*[\(SRS\\_BSW\\_-](#page-29-2)*

<span id="page-130-3"></span>**[SWS\_StbM\_00390] Definition of API function StbM\_SetRateCorrection** d

<span id="page-130-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [StbM\\_RateDeviationType](#page-184-5) rateDeviation

5

131 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-130-7"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [StbM\\_RateDeviationType\\*](#page-184-5) rateDeviation

4

<span id="page-131-7"></span><span id="page-131-6"></span>rateDeviation Value of the applied rate deviation

*Description* Allows to set the rate of a Synchronized Time Base (being either a Pure Local Time Base or

<span id="page-131-2"></span>**[SWS\_StbM\_00391]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-130-6) [SetRateCorrection](#page-130-6) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8)

<span id="page-131-3"></span>**[SWS\_StbM\_00392]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-130-6) [SetRateCorrection](#page-130-6) shall report to DET the development error STBM\_E\_SER-VICE\_DISABLED, if [StbMAllowMasterRateCorrection](#page-219-1) is set to FALSE for the corresponding Time Base, i.e., it is not allowed to call [StbM\\_SetRateCorrection](#page-130-6).c

<span id="page-131-1"></span>**[SWS\_StbM\_00267] Definition of API function StbM\_GetTimeLeap** d

[StbM\\_TimeDiffType\\*](#page-184-4) timeJump

<span id="page-131-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

<span id="page-131-5"></span>E\_NOT\_OK: failed

132 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

E\_NOT\_OK: failed

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

not).

if called with a parameter [timeBaseId](#page-131-7), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-131-0"></span>**8.3.17 StbM\_GetTimeLeap**

*Service ID [hex]* 0x13

*Parameters (inout)* None

*Available via* StbM.h

c*[\(RS\\_TS\\_00005\)](#page-23-4)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* StbM\_GetTimeLeap

<span id="page-131-8"></span>)

*Description* Returns value of Time Leap.

*Syntax* Std\_ReturnType StbM\_GetTimeLeap (

*Parameters (in)* timeBaseId Time Base reference

*Parameters (out)* timeJump Time leap value *Return value* Std\_ReturnType E\_OK: successful

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• is not configured or

c*[\(RS\\_TS\\_00018\)](#page-24-1)*

<span id="page-132-3"></span>**[SWS\_StbM\_00268]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-131-4) [GetTimeLeap](#page-131-4) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if called

<span id="page-132-4"></span>**[SWS\_StbM\_00269]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-131-4) [GetTimeLeap](#page-131-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-7) [POINTER,](#page-114-7) if called with a NULL pointer for parameter [timeJump](#page-131-5).c*[\(SRS\\_BSW\\_00386,](#page-29-2)*

<span id="page-132-1"></span>**[SWS\_StbM\_00263] Definition of API function StbM\_GetTimeBaseStatus** d

*Parameters (out)* syncTimeBaseStatus Status of the Synchronized (or Pure Local) Time Base offsetTimeBaseStatus Status of the Offset Time Base

<span id="page-132-7"></span><span id="page-132-6"></span>E\_NOT\_OK: failed

for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

*Description* Returns detailed status information for a Synchronized (or Pure Local) Time Base and, if called

<span id="page-132-2"></span>**[SWS\_StbM\_00264]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-132-5) [GetTimeBaseStatus](#page-132-5) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8)

133 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-132-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [StbM\\_TimeBaseStatusType\\*](#page-178-11) syncTimeBaseStatus, [StbM\\_TimeBaseStatusType\\*](#page-178-11) offsetTimeBaseStatus

with a parameter [timeBaseId](#page-131-8), which

• refers to a Pure Local Time Base or

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-132-0"></span>**8.3.18 StbM\_GetTimeBaseStatus**

*Service Name* StbM\_GetTimeBaseStatus

<span id="page-132-8"></span>)

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Available via* StbM.h

• is not configured or

c*[\(RS\\_TS\\_00005\)](#page-23-4)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType StbM\_GetTimeBaseStatus (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

if called with a parameter [timeBaseId](#page-132-8), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

• is not configured or

*[SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-133-2"></span>**[SWS\_StbM\_00386]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-132-5) [GetTimeBaseStatus](#page-132-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-7) [POINTER,](#page-114-7) if called with a NULL pointer for parameter [syncTimeBaseStatus](#page-132-6) or [off-](#page-132-7)

[setTimeBaseStatus](#page-132-7).c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-133-1"></span>**[SWS\_StbM\_91012] Definition of API function StbM\_CloneTimeBase** d

[StbM\\_CloneConfigType](#page-185-9) cloneCfg, [StbM\\_TimeBaseStatusType](#page-178-11) statusMask, [StbM\\_TimeBaseStatusType](#page-178-11) statusValue

<span id="page-133-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

<span id="page-133-5"></span>timeBaseId Destination Time Base for cloning

*Description* Copies Time Base data (current time, user data, rate corrction) from Source Time Base to

asynchronuously (deferred copy of Time Base).

<span id="page-133-7"></span><span id="page-133-6"></span>cloneCfg Refines how source Time Base is cloned to destination statusMask Status flags mask for definition of relevant status flags

<span id="page-133-8"></span>statusValue Status flags value define whether cloning shall take place

Destination Time Base. The Source Time Base is identified by the parameter StbMSourceTime

E\_NOT\_OK: failed

transmission of cloned Time Base value on the bus occurs asynchronuously.

<span id="page-133-3"></span>**[SWS\_StbM\_00537]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-133-4) [CloneTimeBase](#page-133-4) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if

134 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Stb?M\_?CloneTimeBase behaves synchronuously (immediate copy of Time Base) if DEFERRED\_COPY flag of parameter cloneCfg is set to true, otherwise it behaves

Note: Even, if configured to behave synchronuously (immediate copy of Time Base), actual

<span id="page-133-0"></span>**8.3.19 StbM\_CloneTimeBase**

*Service ID [hex]* 0x2b

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• is not configured or

called with a parameter [timeBaseId](#page-133-5), which

• refers to an Offset Time Base or

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

• is within the reserved value range.

c*[\(RS\\_TS\\_00038\)](#page-27-6)*

*Parameters (in)*

*Service Name* StbM\_CloneTimeBase

)

*Sync/Async* Depends on configuration

*Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType StbM\_CloneTimeBase (

*Return value* Std\_ReturnType E\_OK: successful

Base (ECUC\_StbM\_00074).

<span id="page-134-0"></span>**8.3.20 StbM\_StartTimer**

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• is not configured or

with a parameter [timeBaseId](#page-134-7), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

c*[\(RS\\_TS\\_00017\)](#page-24-0)*

*[BSW\\_00323\)](#page-28-4)*

*[BSW\\_00323\)](#page-28-4)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* StbM\_StartTimer

*Syntax* Std\_ReturnType StbM\_StartTimer (

*Return value* Std\_ReturnType E\_OK: successful

*Description* Sets a time value, which the Time Base value is compared against

)

<span id="page-134-1"></span>**[SWS\_StbM\_00272] Definition of API function StbM\_StartTimer** d

[StbM\\_CustomerIdType](#page-186-4) customerId, [const StbM\\_TimeStampType\\*](#page-182-5) expireTime

<span id="page-134-7"></span>timeBaseId Time Base reference

<span id="page-134-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

<span id="page-134-8"></span>customerId Status of the Synchronized Time Base

<span id="page-134-2"></span>**[SWS\_StbM\_00296]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-134-6) [StartTimer](#page-134-6) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if called

<span id="page-134-4"></span>**[SWS\_StbM\_00406]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-134-6) [StartTimer](#page-134-6) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if called with a parameter [customerId](#page-134-8), which is not configured.c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_-](#page-28-4)*

<span id="page-134-3"></span>**[SWS\_StbM\_00298]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-134-6) [StartTimer](#page-134-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER,](#page-114-7) if called with an invalid pointer of parameter [expireTime](#page-134-9).c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_-](#page-28-4)*

<span id="page-134-5"></span>**[SWS\_StbM\_00556]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-134-6) [StartTimer](#page-134-6) shall report to DET the development error [STBM\\_E\\_PARAM\\_TIME](#page-114-9) [STAMP,](#page-114-9) if called with a parameter [expireTime](#page-134-9) that contains invalid elements (e.g.,

135 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

nanoseconds part > 999999999 ns).c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

E\_NOT\_OK: failed

<span id="page-134-9"></span>expireTime Time value relative to current Time Base value of the Notification Customer, when the Timer shall expire

<span id="page-135-7"></span>E\_NOT\_OK: Table contains no data or access invalid

<span id="page-135-1"></span>**[SWS\_StbM\_00319] Definition of API function StbM\_GetSyncTimeRecordHead** d

<span id="page-135-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

*Description* Accesses to the recorded snapshot data Header of the table belonging to the Synchronized

<span id="page-135-2"></span>**[SWS\_StbM\_00320]** dThe function [StbM\\_GetSyncTimeRecordHead](#page-135-5) shall be pre compile time configurable ON/OFF by the configuration parameter [StbMTimeRecord-](#page-209-0)

<span id="page-135-3"></span>**[SWS\_StbM\_00394]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-135-5) [GetSyncTimeRecordHead](#page-135-5) shall report to DET the development error [STBM\\_E\\_](#page-114-8)

<span id="page-135-4"></span>**[SWS\_StbM\_00405]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-135-5) [GetSyncTimeRecordHead](#page-135-5) shall report to DET the development error [STBM\\_E\\_](#page-114-7) [PARAM\\_POINTER,](#page-114-7) if called with an invalid pointer of parameter [syncRecordTable-](#page-135-7)

136 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[StbM\\_SyncRecordTableHeadType\\*](#page-186-5) syncRecordTableHead

<span id="page-135-0"></span>**8.3.21 StbM\_GetSyncTimeRecordHead**

*Service Name* StbM\_GetSyncTimeRecordHead

<span id="page-135-6"></span>)

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Available via* StbM.h

[ingSupport](#page-209-0).c*[\(RS\\_TS\\_00034\)](#page-26-0)*

• is not configured or

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType StbM\_GetSyncTimeRecordHead (

*Parameters (in)* timeBaseId Time Base reference

*Parameters (out)* syncRecordTableHead Header of the table *Return value* Std\_ReturnType E\_OK: Table access done

[PARAM,](#page-114-8) if called with a parameter [timeBaseId](#page-135-6), which

• refers to a Pure Local or an Offset Time Base or

• is within the reserved value range.

[Head](#page-135-7).c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

Time Base.

<span id="page-136-7"></span>E\_NOT\_OK: Table contains no data or access invalid

<span id="page-136-1"></span>**[SWS\_StbM\_00325] Definition of API function StbM\_GetOffsetTimeRecordHead**

<span id="page-136-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

*Description* Accesses to the recorded snapshot data Header of the table belonging to the Offset Time Base.

<span id="page-136-2"></span>**[SWS\_StbM\_00326]** dThe function [StbM\\_GetOffsetTimeRecordHead](#page-136-5) shall be pre compile time configurable ON/OFF by the configuration parameter [StbMTimeRecord-](#page-209-0)

<span id="page-136-3"></span>**[SWS\_StbM\_00327]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-136-5) [GetOffsetTimeRecordHead](#page-136-5) shall report to DET the development error [STBM\\_E\\_](#page-114-8)

<span id="page-136-4"></span>**[SWS\_StbM\_00404]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_GetOffsetTimeRecordHead](#page-136-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_POINTER,](#page-114-7) if called with an invalid pointer of parameter [offse-](#page-136-7)

137 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[StbM\\_OffsetRecordTableHeadType\\*](#page-188-4) offsetRecordTableHead

<span id="page-136-0"></span>**8.3.22 StbM\_GetOffsetTimeRecordHead**

*Service Name* StbM\_GetOffsetTimeRecordHead

<span id="page-136-6"></span>)

*Service ID [hex]* 0x17

*Parameters (inout)* None

*Available via* StbM.h

[ingSupport](#page-209-0).c*[\(RS\\_TS\\_00034\)](#page-26-0)*

• is not configured or

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType StbM\_GetOffsetTimeRecordHead (

*Parameters (in)* timeBaseId Time Base reference

*Parameters (out)* offsetRecordTableHead Header of the table *Return value* Std\_ReturnType E\_OK: Table access done

[PARAM,](#page-114-8) if called with a parameter [timeBaseId](#page-136-6), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

• refers to a Pure Local or a Synchronized Time Base or

[tRecordTableHead](#page-136-7).c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

d

E\_NOT\_OK: Operation not successful

<span id="page-137-2"></span>**[SWS\_StbM\_00346] Definition of API function StbM\_TriggerTimeTransmission** d

<span id="page-137-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId

*Description* Called by the <Upper Layer> to force the Timesync Modules to transmit the current Time Base again due to an incremented timeBaseUpdateCounter[timeBaseId]

<span id="page-137-4"></span>**[SWS\_StbM\_00349]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-137-6) [TriggerTimeTransmission](#page-137-6) shall report to DET the development error [STBM\\_E\\_](#page-114-8)

<span id="page-137-3"></span>**[SWS\_StbM\_00347] Definition of API function StbM\_GetTimeBaseUpdate**

<span id="page-137-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId

5

138 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-137-0"></span>**8.3.23 StbM\_TriggerTimeTransmission**

*Service Name* StbM\_TriggerTimeTransmission

<span id="page-137-7"></span>)

*Service ID [hex]* 0x1c

*Parameters (inout)* None *Parameters (out)* None

*Available via* StbM.h

• is not configured or

c*[\(RS\\_TS\\_00011\)](#page-24-8)*

**Counter** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType StbM\_TriggerTimeTransmission (

*Parameters (in)* timeBaseId Time Base reference

[PARAM,](#page-114-8) if called with a parameter [timeBaseId](#page-137-7), which

• refers to a Pure Local Time Base or

• is within the reserved value range.

<span id="page-137-1"></span>**8.3.24 StbM\_GetTimeBaseUpdateCounter**

*Service Name* StbM\_GetTimeBaseUpdateCounter

<span id="page-137-8"></span>)

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 StbM\_GetTimeBaseUpdateCounter (

*Parameters (in)* timeBaseId Time Base reference

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*Return value* Std\_ReturnType E\_OK: Operation successful

Base update to the Timesync Modules

4 *Return value* uint8 Counter value belonging to the Time Base, that indicates a Time

immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

<span id="page-138-2"></span>**[SWS\_StbM\_00348]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-137-5) [GetTimeBaseUpdateCounter](#page-137-5) shall report to DET the development error [STBM\\_E\\_](#page-114-8)

*Description* Allows the Timesync Modules to detect, whether a Time Base should be transmitted

<span id="page-138-1"></span>**[SWS\_StbM\_91002] Definition of API function StbM\_GetMasterConfig** d

<span id="page-138-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [StbM\\_MasterConfigType\\*](#page-189-5) masterConfig

*Parameters (out)* masterConfig Indicates, if system wide master functionality is supported

*Description* Indicates if the functionality for a system wide master (e.g. StbM\_SetGlobalTime) for a given

<span id="page-138-3"></span>**[SWS\_StbM\_00415]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-138-4) [GetMasterConfig](#page-138-4) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if

139 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-138-6"></span>E\_NOT\_OK: failed

[PARAM,](#page-114-8) if called with a parameter [timeBaseId](#page-137-8), which

*Syntax* Std\_ReturnType StbM\_GetMasterConfig (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

Time Base is available or not.

• refers to a Pure Local Time Base or

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-138-0"></span>**8.3.25 StbM\_GetMasterConfig**

*Service ID [hex]* 0x1d

*Parameters (inout)* None

*Available via* StbM.h

• is not configured or

c*[\(RS\\_TS\\_00029\)](#page-25-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* StbM\_GetMasterConfig

<span id="page-138-5"></span>)

called with a parameter [timeBaseId](#page-138-5), which

• is within the reserved value range.

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*Available via* StbM.h

• is not configured or

c*[\(RS\\_TS\\_00011\)](#page-24-8)*

<span id="page-139-4"></span>**[SWS\_StbM\_00416]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-138-4) [GetMasterConfig](#page-138-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-7) [POINTER,](#page-114-7) if called with a NULL pointer for parameter [masterConfig](#page-138-6).c*[\(SRS\\_BSW\\_-](#page-29-2)*

<span id="page-139-2"></span>**[SWS\_StbM\_00484]**{DRAFT} **Definition of API function StbM\_CanSetSlaveTiming**

<span id="page-139-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

measureDataPtr New measurement data

*Description* Allows the CanTSyn Module to forward CAN specific details to the StbM.

[const StbM\\_CanTimeSlaveMeasurementType\\*](#page-193-2) measureDataPtr

E\_NOT\_OK: failed

<span id="page-139-3"></span>**[SWS\_StbM\_00485]**{DRAFT} **Definition of API function StbM\_FrSetSlaveTiming**

<span id="page-139-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

measureDataPtr New measurement data

5

140 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[const StbM\\_FrTimeSlaveMeasurementType\\*](#page-192-2) measureDataPtr

*[00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_CanTSyn.h

<span id="page-139-1"></span>**8.3.27 StbM\_ FrSetSlaveTimingData**

*Service Name* StbM\_FrSetSlaveTimingData (draft)

)

*Service ID [hex]* 0x27

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType StbM\_FrSetSlaveTimingData (

*Parameters (in)* timeBaseId Time Base reference

**Data** d

**Data** d

<span id="page-139-0"></span>**8.3.26 StbM\_CanSetSlaveTimingData**

*Service Name* StbM\_CanSetSlaveTimingData (draft)

)

*Syntax* Std\_ReturnType StbM\_CanSetSlaveTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

c*[\(RS\\_TS\\_00030,](#page-25-7) [RS\\_TS\\_00031,](#page-25-8) [RS\\_TS\\_00034\)](#page-26-0)*

**Tags:** atp.Status=draft

4

<span id="page-140-1"></span>**[SWS\_StbM\_00486]**{DRAFT} **Definition of API function StbM\_EthSetSlaveTiming**

<span id="page-140-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

<span id="page-140-6"></span>measureDataPtr New measurement data

*Description* Allows the EthTSyn Module to forward Ethernet specific details to the StbM.

[const StbM\\_EthTimeSlaveMeasurementType\\*](#page-191-4) measureDataPtr

E\_NOT\_OK: failed

<span id="page-140-2"></span>**[SWS\_StbM\_00487]** dThe function StbM\_<bus>SetSlaveTimingData shall be pre compile time configurable ON/OFF. If the corresponding <bus>TSyn module is configured with Time Validation Support enabled (refer to parameter <bus>TSynTimeValidationSupport in <bus>TSyn module) StbM\_<bus>SetSlaveTimingData shall

<span id="page-140-3"></span>**[SWS\_StbM\_00488]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, StbM\_- <bus>SetSlaveTimingData shall report to DET the development error [STBM\\_E\\_](#page-114-8) [PARAM,](#page-114-8) if called with a parameter timeBaseId, which does not refer to a Synchro-

**Note:** A parameter [timeBaseId](#page-140-6) within the reserved value range indicates legacy use.

<span id="page-140-4"></span>**[SWS\_StbM\_00489]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, StbM\_- [<](#page-114-7)bus>SetSlaveTimingData shall report to DET the development error [STBM\\_E\\_](#page-114-7)

141 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Description* Allows the FrTSyn Module to forward Flexray specific details to the StbM.

E\_NOT\_OK: failed

*Parameters (out)* None

**Data** d

*Available via* StbM\_FrTSyn.h

*Return value* Std\_ReturnType E\_OK: successful

c*[\(RS\\_TS\\_00030,](#page-25-7) [RS\\_TS\\_00031,](#page-25-8) [RS\\_TS\\_00034\)](#page-26-0)*

*Service Name* StbM\_EthSetSlaveTimingData (draft)

)

*Service ID [hex]* 0x28

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_EthTSyn.h

be ON, otherwise OFF.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Syntax* Std\_ReturnType StbM\_EthSetSlaveTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

c*[\(RS\\_TS\\_00030,](#page-25-7) [RS\\_TS\\_00031,](#page-25-8) [RS\\_TS\\_00034\)](#page-26-0)*

**Tags:** atp.Status=draft

nized Time Base.c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-140-0"></span>**8.3.28 StbM\_EthSetSlaveTimingData**

**Tags:** atp.Status=draft

[PARAM\\_POINTER,](#page-114-7) if called with a NULL pointer for parameter measureDataPtr.c

<span id="page-141-2"></span>**[SWS\_StbM\_00490]**{DRAFT} **Definition of API function StbM\_CanSetMasterTim-**

<span id="page-141-4"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

measureDataPtr Measurement data

*Description* Provides CAN Timesyn module specific data for a Time Master to the StbM.

[const StbM\\_CanTimeMasterMeasurementType\\*](#page-191-5) measureDataPtr

E\_NOT\_OK: failed

<span id="page-141-3"></span>**[SWS\_StbM\_00491]**{DRAFT} **Definition of API function StbM\_FrSetMasterTiming**

<span id="page-141-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

5

142 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

measureDataPtr Measurement data

[const StbM\\_FrTimeMasterMeasurementType\\*](#page-190-2) measureDataPtr

*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-141-0"></span>**8.3.29 StbM\_CanSetMasterTimingData**

*Service Name* StbM\_CanSetMasterTimingData (draft)

)

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_CanTSyn.h

<span id="page-141-1"></span>**8.3.30 StbM\_FrSetMasterTimingData**

*Syntax* Std\_ReturnType StbM\_CanSetMasterTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

c*[\(RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00031,](#page-25-8) [RS\\_TS\\_00034\)](#page-26-0)*

*Service Name* StbM\_FrSetMasterTimingData (draft)

)

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType StbM\_FrSetMasterTimingData (

*Parameters (in)* timeBaseId Time Base reference

**Tags:** atp.Status=draft

**ingData** d

**Data** d

4

<span id="page-142-1"></span>**[SWS\_StbM\_00492]**{DRAFT} **Definition of API function StbM\_EthSetMasterTim-**

<span id="page-142-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

measureDataPtr Measurement data

*Description* Provides Ethernet Timesyn module specific data for a Time Master to the StbM.

[const StbM\\_EthTimeMasterMeasurementType\\*](#page-189-4) measureDataPtr

E\_NOT\_OK: failed

<span id="page-142-2"></span>**[SWS\_StbM\_00493]** dThe function StbM\_<bus>SetMasterTimingData shall be pre compile time configurable ON/OFF. If the corresponding <bus>TSyn module is configured with Time Validation Support enabled (refer to parameter <bus>TSyn TimeValidationSupport in <bus>TSyn module), StbM\_<bus>SetMasterTim-

<span id="page-142-3"></span>**[SWS\_StbM\_00494]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, StbM\_- <bus>SetMasterTimingData shall report to DET the development error [STBM\\_E\\_](#page-114-8) [PARAM,](#page-114-8) if called with a parameter timeBaseId, which does not refer to a Synchro-

<span id="page-142-4"></span>**[SWS\_StbM\_00495]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, StbM\_- <bus>SetMasterTimingData shall report to DET the development error [STBM\\_E\\_](#page-114-7) [PARAM\\_POINTER,](#page-114-7) if called with a NULL pointer for parameter measureDataPtr.c

143 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Description* Provides Flexray Timesyn module specific data for a Time Master to the StbM.

E\_NOT\_OK: failed

*Return value* Std\_ReturnType E\_OK: successful

c*[\(RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00031,](#page-25-8) [RS\\_TS\\_00034\)](#page-26-0)*

*Service Name* StbM\_EthSetMasterTimingData (draft)

)

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_EthTSyn.h

*Syntax* Std\_ReturnType StbM\_EthSetMasterTimingData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

c*[\(RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00031,](#page-25-8) [RS\\_TS\\_00034\)](#page-26-0)*

ingData shall be ON, otherwise .c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

nized Time Basec*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

**Tags:** atp.Status=draft

<span id="page-142-0"></span>**8.3.31 StbM\_EthSetMasterTimingData**

*Available via* StbM\_FrTSyn.h

**ingData** d

**Tags:** atp.Status=draft

<span id="page-143-1"></span>**[SWS\_StbM\_00496]**{DRAFT} **Definition of API function StbM\_EthSetPdelayInitia-**

<span id="page-143-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

<span id="page-143-7"></span><span id="page-143-6"></span>measureDataPtr Measurement data

[const StbM\\_PdelayInitiatorMeasurementType\\*](#page-194-2) measureDataPtr

E\_NOT\_OK: failed

<span id="page-143-2"></span>**[SWS\_StbM\_00497]** dThe function [StbM\\_EthSetPdelayInitiatorData](#page-143-5) shall be pre compile time configurable ON/OFF. If the EthTSyn module is configured with Time Validation Support enabled (refer to parameter EthTSynTimeValidationSupport in EthTSyn module), [StbM\\_EthSetPdelayInitiatorData](#page-143-5) shall be ON, otherwise

<span id="page-143-3"></span>**[SWS\_StbM\_00498]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-143-5) [EthSetPdelayInitiatorData](#page-143-5) shall report to DET the development error [STBM\\_](#page-114-8) [E\\_PARAM,](#page-114-8) if called with a parameter [timeBaseId](#page-143-7), which does not refer to a Syn-

<span id="page-143-4"></span>**[SWS\_StbM\_00499]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-143-5) [EthSetPdelayInitiatorData](#page-143-5) shall report to DET the development error [STBM\\_](#page-114-7) [E\\_PARAM\\_POINTER,](#page-114-7) if called with a NULL pointer for parameter [measureDataPtr](#page-143-6).c

144 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-143-0"></span>**8.3.32 StbM\_EthSetPdelayInitiatorData**

)

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Description* –

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

OFF.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_EthTSyn.h

*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*Service Name* StbM\_EthSetPdelayInitiatorData (draft)

*Syntax* Std\_ReturnType StbM\_EthSetPdelayInitiatorData (

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

chronized Time Basec*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

**torData** d

<span id="page-144-1"></span>**[SWS\_StbM\_00500]**{DRAFT} **Definition of API function StbM\_EthSetPdelayRe-**

<span id="page-144-5"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId,

<span id="page-144-7"></span><span id="page-144-6"></span>measureDataPtr Measurement data

[const StbM\\_PdelayResponderMeasurementType\\*](#page-195-2) measureDataPtr

E\_NOT\_OK: failed

<span id="page-144-2"></span>**[SWS\_StbM\_00501]** dThe function [StbM\\_EthSetPdelayResponderData](#page-144-5) shall be pre compile time configurable ON/OFF. If the EthTSyn module is configured with Time Validation Support enabled (refer to parameter EthTSynTimeValidationSupport in EthTSyn module), [StbM\\_EthSetPdelayResponderData](#page-144-5) shall be ON, otherwise

<span id="page-144-4"></span>**[SWS\_StbM\_00502]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-144-5) [EthSetPdelayResponderData](#page-144-5) shall report to DET the development error [STBM\\_](#page-114-8) [E\\_PARAM,](#page-114-8) if called with a parameter [timeBaseId](#page-144-7), which does not refer to a Syn-

<span id="page-144-3"></span>**[SWS\_StbM\_00503]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-144-5) [EthSetPdelayResponderData](#page-144-5) shall report to DET the development error [STBM\\_](#page-114-7) [E\\_PARAM\\_POINTER,](#page-114-7) if called with a NULL pointer for parameter [measureDataPtr](#page-144-6)c

145 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-144-0"></span>**8.3.33 StbM\_EthSetPdelayResponderData**

*Service Name* StbM\_EthSetPdelayResponderData (draft)

*Parameters (in)* timeBaseId Time Base reference

*Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

chronized Time Basec*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323,](#page-28-4) [RS\\_TS\\_00034\)](#page-26-0)*

)

*Syntax* Std\_ReturnType StbM\_EthSetPdelayResponderData (

**sponderData** d

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Description* –

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

OFF.c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_EthTSyn.h

<span id="page-145-0"></span>**8.3.34 StbM\_GetBusProtocolParam**

*Service Name* StbM\_GetBusProtocolParam

<span id="page-145-10"></span>)

*Service ID [hex]* 0x29

*Parameters (inout)* None

*Available via* StbM.h

c*[\(RS\\_TS\\_20069\)](#page-27-5)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType StbM\_GetBusProtocolParam (

*Parameters (in)* timeBaseId Id of referenced Time Base

*Return value* Std\_ReturnType E\_OK: successful

nized Time Base.c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*Syntax* Std\_ReturnType StbM\_SetBusProtocolParam (

*Parameters (in)* timeBaseId Id of referenced Time Base

*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-145-1"></span>**8.3.35 StbM\_SetBusProtocolParam**

*Service Name* StbM\_SetBusProtocolParam

)

*Service ID [hex]* 0x2a

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-145-2"></span>**[SWS\_StbM\_91007] Definition of API function StbM\_GetBusProtocolParam** d

<span id="page-145-8"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [StbM\\_ProtocolParamType\\*](#page-196-6) protocolParam

*Parameters (out)* protocolParam structure to store received Follow\_Up information TLV parameters

<span id="page-145-4"></span>**[SWS\_StbM\_00518]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-145-8) [GetBusProtocolParam](#page-145-8) shall report to DET the development error [STBM\\_E\\_](#page-114-8) [PARAM,](#page-114-8) if called with a parameter [timeBaseId](#page-145-10), which is not referring to a Synchro-

<span id="page-145-5"></span>**[SWS\_StbM\_00519]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-145-8) [GetBusProtocolParam](#page-145-8) shall report to DET the development error [STBM\\_E\\_](#page-114-7) [PARAM\\_POINTER,](#page-114-7) if called with a NULL pointer for parameter [protocolParam](#page-145-9).c

<span id="page-145-3"></span>**[SWS\_StbM\_91008] Definition of API function StbM\_SetBusProtocolParam** d

<span id="page-145-6"></span>[StbM\\_SynchronizedTimeBaseType](#page-177-5) timeBaseId, [const StbM\\_ProtocolParamType\\*](#page-196-6) protocolParam

5

146 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-145-11"></span><span id="page-145-7"></span>protocolParam structure with Follow\_Up information TLV parameters

*Description* This API is used to get bus specific parameters from received Follow\_Up message

<span id="page-145-9"></span>E\_NOT\_OK: failed

4

<span id="page-146-2"></span>**[SWS\_StbM\_00520]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-145-6) [SetBusProtocolParam](#page-145-6) shall report to DET the development error [STBM\\_E\\_](#page-114-8) [PARAM,](#page-114-8) if called with a parameter [timeBaseId](#page-145-11), which is not referring to a Synchro-

<span id="page-146-3"></span>**[SWS\_StbM\_00521]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-145-6) [SetBusProtocolParam](#page-145-6) shall report to DET the development error [STBM\\_E\\_](#page-114-7) [PARAM\\_POINTER,](#page-114-7) if called with a NULL pointer for parameter [protocolParam](#page-145-7).c

<span id="page-146-1"></span>**[SWS\_StbM\_91018]**{DRAFT} **Definition of API function StbM\_GetTxFreshness** d

be provided.

*Description* This API returns the freshness value from the Most Significant Bits in the first byte, of the

<span id="page-146-4"></span>**[SWS\_StbM\_00544]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-146-5) [GetTxFreshness](#page-146-5) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if called with a parameter [StbMFreshnessValueId](#page-146-6), which is not configured.c*[\(SRS\\_-](#page-29-2)*

147 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-146-8"></span><span id="page-146-6"></span>Holds the length of the provided freshness in bits

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this FreshnessValueId [STBM\\_E\\_BUSY](#page-116-6): The Freshness information can temporarily not

E\_NOT\_OK: failed

*Return value* Std\_ReturnType E\_OK: successful

nized Time Base.c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*Service Name* StbM\_GetTxFreshness (draft)

)

<span id="page-146-7"></span>Length

*Syntax* Std\_ReturnType StbM\_GetTxFreshness (

<span id="page-146-5"></span>uint16 StbMFreshnessValueId, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

*Parameters (out)* StbMFreshnessValue Holds the current freshness value

Freshness array, in big endian format.

*Return value* Std\_ReturnType E\_OK: request successful

**Tags:** atp.Status=draft

<span id="page-146-0"></span>**8.3.36 StbM\_GetTxFreshness**

*Service ID [hex]* 0x2c

*Available via* StbM.h

*[BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

c*[\(RS\\_TS\\_00039\)](#page-27-7)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* StbMFreshnessValue

*Available via* StbM.h

c*[\(RS\\_TS\\_20069\)](#page-27-5)*

*Description* This API is used to set bus specific parameters of a Time Master

Provides the truncated freshness length configured for this freshness. The caller may adapt the value if needed or can leave it unchanged if the configured length and provided length is the

Holds the truncated freshness to be included into the Secured

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this FreshnessValueId [STBM\\_E\\_BUSY](#page-116-6): The Freshness information can temporarily not

time sync message. The parameter is optional.

<span id="page-147-2"></span>**[SWS\_StbM\_00545]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-146-5) [GetTxFreshness](#page-146-5) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-7)

<span id="page-147-1"></span>**[SWS\_StbM\_91014]**{DRAFT} **Definition of API function StbM\_GetTxFreshness**

[POINTER,](#page-114-7) if called with a NULL pointer for parameter

• [StbMFreshnessValueLength](#page-146-7)

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-147-0"></span>**8.3.37 StbM\_GetTxFreshnessTruncData**

*Service Name* StbM\_GetTxFreshnessTruncData (draft)

)

<span id="page-147-5"></span>Length

<span id="page-147-8"></span>Value

ured.c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-147-7"></span>ValueLength

*Service ID [hex]* 0x2d

*Available via* StbM.h

c*[\(RS\\_TS\\_00039\)](#page-27-7)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType StbM\_GetTxFreshnessTruncData (

<span id="page-147-4"></span>uint16 StbMFreshnessValueId, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength, uint8\* StbMTruncatedFreshnessValue, uint32\* StbMTruncatedFreshnessValueLength

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

*Parameters (inout)* Holds the length of the provided freshness in bits

<span id="page-147-6"></span>same.

be provided. *Description* This interface is used by the StbM to obtain the current freshness value. The interface function

<span id="page-147-3"></span>**[SWS\_StbM\_00546]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-147-4) [GetTxFreshnessTruncData](#page-147-4) shall report to DET the development error [STBM\\_E\\_](#page-114-8) [PARAM,](#page-114-8) if called with a parameter [StbMFreshnessValueId](#page-146-6), which is not config-

148 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

provides also the truncated freshness transmitted in the secured time sync message.

StbMFreshnessValue

StbMTruncatedFreshness

*Return value* Std\_ReturnType E\_OK: request successful

**Tags:** atp.Status=draft

*Parameters (out)* StbMFreshnessValue Holds the current freshness value StbMTruncatedFreshness

• [StbMFreshnessValue](#page-146-8)

**TruncData** d

<span id="page-148-1"></span>**[SWS\_StbM\_00547]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-147-4) [GetTxFreshnessTruncData](#page-147-4) shall report to DET the development error [STBM\\_E\\_](#page-114-7)

**[SWS\_StbM\_91015]**{DRAFT} **Definition of API function StbM\_SPduTxConfirma-**

*Description* This interface is used by the StbM to indicate that the Secured Time Synchronization Message

<span id="page-148-2"></span>**[SWS\_StbM\_00548]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-148-3) [SPduTxConfirmation](#page-148-3) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if called with a parameter [StbMFreshnessValueId](#page-148-4), which is not configured.c*[\(SRS\\_-](#page-29-2)*

149 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-148-4"></span><span id="page-148-3"></span>uint16 StbMFreshnessValueId

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

has been initiated for transmission.

**Tags:** atp.Status=draft

[PARAM\\_POINTER,](#page-114-7) if called with a NULL pointer for parameter

• [StbMTruncatedFreshnessValueLength](#page-147-7)

• [StbMFreshnessValueLength](#page-147-5)

• [StbMTruncatedFreshnessValue](#page-147-8)

*Service Name* StbM\_SPduTxConfirmation (draft) *Syntax* void StbM\_SPduTxConfirmation (

)

*Service ID [hex]* 0x2e

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* StbM.h

*[BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-148-0"></span>**8.3.38 StbM\_SPduTxConfirmation**

**tion** d

c*()*

• [StbMFreshnessValue](#page-147-6)

Holds the truncated freshness value that was contained in the

sync message since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this FreshnessValueId [STBM\\_E\\_BUSY](#page-116-6): The Freshness information can temporarily not

Holds the length in bits of the truncated freshness value.

<span id="page-149-1"></span>**[SWS\_StbM\_91016]**{DRAFT} **Definition of API function StbM\_GetRxFreshness** d

const uint8\* StbMTruncatedFreshnessValue, uint32 StbMTruncatedFreshnessValueLength,

StbMFreshnessValueId Holds the identifier of the freshness value.

attempt.

be provided.

<span id="page-149-2"></span>**[SWS\_StbM\_00549]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-149-4) [GetRxFreshness](#page-149-4) shall report to DET the development error [STBM\\_E\\_PARAM,](#page-114-8) if called with a parameter [StbMFreshnessValueId](#page-146-6), which is not configured.c*[\(SRS\\_-](#page-29-2)*

<span id="page-149-3"></span>**[SWS\_StbM\_00550]** dIf the switch [StbMDevErrorDetect](#page-208-2) is set to TRUE, [StbM\\_-](#page-149-4) [GetRxFreshness](#page-149-4) shall report to DET the development error [STBM\\_E\\_PARAM\\_](#page-114-7)

150 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Secured time sync message.

StbMAuthVerifyAttempts Holds the number of authentication verify attempts of this time

<span id="page-149-6"></span>Holds the length in bits of the freshness value

<span id="page-149-0"></span>**8.3.39 StbM\_GetRxFreshness**

*Service Name* StbM\_GetRxFreshness (draft)

)

Value

<span id="page-149-5"></span>Length

ValueLength

*Service ID [hex]* 0x2f

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* StbMFreshnessValue

*Available via* StbM.h

*[BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

• [StbMFreshnessValue](#page-149-6)

c*[\(RS\\_TS\\_00039\)](#page-27-7)*

*Syntax* Std\_ReturnType StbM\_GetRxFreshness (

StbMTruncatedFreshness

StbMTruncatedFreshness

*Parameters (out)* StbMFreshnessValue Holds the current freshness value

*Description* This interface is used by the StbM to query the current freshness value.

*Return value* Std\_ReturnType E\_OK: request successful

**Tags:** atp.Status=draft

[POINTER,](#page-114-7) if called with a NULL pointer for parameter

• [StbMFreshnessValueLength](#page-149-5)

c*[\(SRS\\_BSW\\_00386,](#page-29-2) [SRS\\_BSW\\_00323\)](#page-28-4)*

<span id="page-149-4"></span>uint16 StbMFreshnessValueId,

uint16 StbMAuthVerifyAttempts, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-150-6"></span>**[SWS\_StbM\_00057] Definition of scheduled function StbM\_MainFunction** d

*Description* This function will be called cyclically by a task body provided by the BSW Schedule. It will

<span id="page-150-7"></span>**[SWS\_StbM\_00407]** dThe frequency of invocations of [StbM\\_MainFunction](#page-150-8) is determined by the configuration parameter [StbMMainFunctionPeriod](#page-208-1).c*[\(SRS\\_BSW\\_-](#page-27-10)*

<span id="page-150-5"></span>**[SWS\_StbM\_00107]** dIf OS is configured as triggered customer, the function [StbM\\_-](#page-150-8) [MainFunction](#page-150-8) shall synchronize the referenced OS ScheduleTable.c*[\(RS\\_TS\\_00032,](#page-25-6)*

**Note:** This section defines all interfaces, which are required to fulfill the core function-

151 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

In this chapter all interfaces required from other modules are listed.

<span id="page-150-8"></span>invoke the triggered customers and synchronize the referenced OS ScheduleTables.

<span id="page-150-0"></span>**8.4 Callback notifications**

No callback notifications defined.

<span id="page-150-1"></span>**8.5 Scheduled functions**

<span id="page-150-2"></span>**8.5.1 StbM\_MainFunction**

*Service ID [hex]* 0x04

*[00172\)](#page-27-10)*

*[SRS\\_BSW\\_00333\)](#page-28-7)*

ality of the module.

*Available via* SchM\_StbM.h

<span id="page-150-3"></span>**8.6 Expected interfaces**

<span id="page-150-4"></span>**8.6.1 Mandatory interfaces**

*Service Name* StbM\_MainFunction

*Syntax* void StbM\_MainFunction ( void )

c*[\(SRS\\_BSW\\_00172,](#page-27-10) [SRS\\_BSW\\_00373\)](#page-28-6)*

parameters from received Follow\_Up message.

service to retrieve the current time value out of the

according to the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range, the remaining bits will be

Important Note: EthIf\_GetCurrentTime may be

counter (returning either the hardware timer ticks if counter is driven by hardware or the software ticks

current tick value and a previously read tick value.

synchronization count and start synchronization.

(also with respect to synchronization).

called within an exclusive area. **Tags:** atp.Status=obsolete

when user drives counter).

parameters of a Follow\_Up message prior transmission. The API is called within StbM\_SetBus ProtocolParam which provides the content of the

structure protocolParam.

HW registers.

filled with 0.

**Tags:** atp.Status=draft

<span id="page-151-1"></span>**[SWS\_StbM\_00058] Definition of mandatory interfaces in module StbM** d

Det\_ReportError Det.h Service to report development errors.

EthTSyn\_GetProtocolParam EthTSyn.h This API is used to read FollowUp information TLV

EthTSyn\_SetProtocolParam EthTSyn.h This API is used to set FollowUp information TLV

This section defines all interfaces, which are required to fulfill an optional functionality

CanIf\_GetCurrentTime (draft) CanIf.h This service calls the corresponding CAN Driver

EthIf\_GetCurrentTime (obsolete) EthIf.h Returns a time value out of the HW registers

GetCounterValue Os.h This service reads the current count value of a

GetElapsedValue Os.h This service gets the number of ticks between the

GetScheduleTableStatus Os.h This service queries the state of a schedule table

SyncScheduleTable Os.h This service provides the schedule table with a

152 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Gpt\_GetTimeElapsed Gpt.h Returns the time already elapsed.

Gpt\_StartTimer Gpt.h Starts a timer channel.

c*[\(SRS\\_BSW\\_00301,](#page-27-8) [SRS\\_BSW\\_00339\)](#page-28-8)*

<span id="page-151-2"></span>**[SWS\_StbM\_00059] Definition of optional interfaces in module StbM** d

*API Function Header File Description*

*API Function Header File Description*

c*[\(SRS\\_BSW\\_00301,](#page-27-8) [SRS\\_BSW\\_00339\)](#page-28-8)*

<span id="page-151-0"></span>**8.6.2 Optional interfaces**

of the module.

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

**Note:** The return value of the callback C-APIs is defined as Std\_ReturnType to follow the signature of the corresponding service APIs. According to chapter 8.4 of [\[4,](#page-19-6) SWS BSW General] the caller, i.e. the StbM, can assume, that the callback will always

<span id="page-152-3"></span>**[SWS\_StbM\_00322] Definition of configurable interface SyncTimeRecordBlock**

*Description* Provides a recorded snapshot data block of the measurement data table belonging to the

<span id="page-152-4"></span>**[SWS\_StbM\_00323]** dThe function [SyncTimeRecordBlockCallback<TimeBase>](#page-152-6) [s](#page-152-6)hall be set by the parameter [StbMSyncTimeRecordBlockCallback](#page-231-1).c*[\(RS\\_TS\\_-](#page-26-0)*

<span id="page-152-5"></span>**[SWS\_StbM\_00328] Definition of configurable interface OffsetTimeRecordBlock**

<span id="page-152-7"></span>5

153 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[const StbM\\_OffsetRecordTableBlockType\\*](#page-188-5) offsetRecordTableBlock

*Syntax* Std\_ReturnType OffsetTimeRecordBlockCallback<TimeBase> (

[const StbM\\_SyncRecordTableBlockType\\*](#page-187-2) syncRecordTableBlock

<span id="page-152-6"></span>E\_NOT\_OK: Table contains no data or access invalid

*Syntax* Std\_ReturnType SyncTimeRecordBlockCallback<TimeBase> (

<span id="page-152-0"></span>**8.6.3 Configurable interfaces**

return E\_OK.

**Callback<TimeBase>** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

<span id="page-152-2"></span>**8.6.3.2 OffsetTimeRecordBlockCallback**

)

*Service Name* OffsetTimeRecordBlockCallback<TimeBase>

*Parameters (inout)* None *Parameters (out)* None

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

**Callback<TimeBase>** d

*[00034\)](#page-26-0)*

are not fixed because they are configurable.

<span id="page-152-1"></span>**8.6.3.1 SyncTimeRecordBlockCallback**

)

*Service Name* SyncTimeRecordBlockCallback<TimeBase>

*Parameters (in)* syncRecordTableBlock Block of the table

*Return value* Std\_ReturnType E\_OK: Table access done

Synchronized Time Base.

E\_NOT\_OK: Table contains no data or access invalid

4

*Description* Provides a recorded snapshot data block of the measurement data table belonging to the Offset

<span id="page-153-3"></span>**[SWS\_StbM\_00329]** dThe function [OffsetTimeRecordBlockCallback<Time-](#page-152-7)[Base>](#page-152-7) shall set by the parameter [StbMOffsetTimeRecordBlockCallback](#page-231-2).c*[\(RS\\_-](#page-26-0)*

<span id="page-153-1"></span>**[SWS\_StbM\_00285] Definition of configurable interface StatusNotificationCall-**

<span id="page-153-5"></span><span id="page-153-4"></span>[StbM\\_TimeBaseNotificationType](#page-179-10) eventNotification

E\_NOT\_OK: failed

*Parameters (in)* eventNotification Holds the notification bits for the different Time Base related events

*Description* The callback notifies the customers, when a <TimeBase> related event occurs, which is

c*[\(RS\\_TS\\_00037,](#page-26-1) [RS\\_TS\\_00016,](#page-24-7) [SRS\\_BSW\\_00457,](#page-29-6) [SRS\\_BSW\\_00360,](#page-28-9) [SRS\\_-](#page-28-7)*

<span id="page-153-2"></span>**[SWS\_StbM\_00299]** dThe status notification callback function shall be set by the pa-

**Note:** The event notification callback might be called in interrupt context only, if there

154 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Syntax* Std\_ReturnType StatusNotificationCallback<TimeBase> (

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

<span id="page-153-0"></span>**8.6.3.3 StatusNotificationCallback**

*Service Name* StatusNotificationCallback<TimeBase>

*Return value* Std\_ReturnType E\_OK: successful

enabled by the notification mask

rameter [StbMTimeNotificationCallback](#page-237-2).c*[\(RS\\_TS\\_00016\)](#page-24-7)*

is no callback configured in StbM which belongs to a SW-C.

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

*Parameters (inout)* None *Parameters (out)* None

*[BSW\\_00333\)](#page-28-7)*

*Parameters (inout)* None *Parameters (out)* None

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

**back<TimeBase>** d

*[TS\\_00034\)](#page-26-0)*

*Parameters (in)* offsetRecordTableBlock Block of the table

Time Base.

*Return value* Std\_ReturnType E\_OK: Table access done

<span id="page-154-0"></span>**8.6.3.4 <Customer>\_TimeNotificationCallback**

<span id="page-154-6"></span>)

*Service Name* <Customer>\_TimeNotificationCallback<TimeBase>

*Return value* Std\_ReturnType E\_OK: successful

StartTimer for the <TimeBase>

rameter [StbMTimeNotificationCallback](#page-237-2)c*[\(RS\\_TS\\_00017\)](#page-24-0)*

<span id="page-154-8"></span>uint16 StbMFreshnessValueId

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

has been initiated for transmission.

**Tags:** atp.Status=draft

**cationCallback<TimeBase>** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* StbM\_Externals.h

<span id="page-154-1"></span>**8.6.3.5 SPduTxConfirmationFct**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* StbM\_Externals.h

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(RS\\_TS\\_00039\)](#page-27-7)*

*Service Name* SPduTxConfirmationFct (draft) *Syntax* void SPduTxConfirmationFct (

)

**mationFct** d

*Parameters (inout)* None *Parameters (out)* None

<span id="page-154-2"></span>**[SWS\_StbM\_00273] Definition of configurable interface <Customer>\_TimeNotifi-**

*Syntax* Std\_ReturnType <Customer>\_TimeNotificationCallback<TimeBase> ( [StbM\\_TimeDiffType](#page-184-4) deviationTime

*Parameters (in)* deviationTime Difference time value when callback is called by StbM.

c*[\(RS\\_TS\\_00017,](#page-24-0) [SRS\\_BSW\\_00457,](#page-29-6) [SRS\\_BSW\\_00360,](#page-28-9) [SRS\\_BSW\\_00333\)](#page-28-7)*

<span id="page-154-7"></span>E\_NOT\_OK: failed

*Description* This callback notifies the <Customer>, when a Time Base reaches the time value set by StbM\_

<span id="page-154-3"></span>**[SWS\_StbM\_00274]** dThe event notification callback function shall be set by the pa-

<span id="page-154-5"></span>**[SWS\_StbM\_91022]**{DRAFT} **Definition of configurable interface SPduTxConfir-**

*Description* This interface is used by the StbM to indicate that the Secured Time Synchronization Message

<span id="page-154-4"></span>**[SWS\_StbM\_00551]**{DRAFT} dThe [SPduTxConfirmationFct](#page-154-8) function shall be set by the parameter [StbMGetTxConfFreshnessValueFuncName](#page-240-1).c*[\(RS\\_TS\\_00039\)](#page-27-7)*

155 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Provides the truncated freshness length configured for this freshness. The caller may adapt the value if needed or can leave it unchanged if the configured length and provided length is the

Holds the truncated freshness to be included into the Secured

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this FreshnessValueId STBM\_E\_BUSY: The Freshness information can temporarily not

time sync message. The parameter is optional.

<span id="page-155-2"></span>**[SWS\_StbM\_91023]**{DRAFT} **Definition of configurable interface GetTxFreshness**

<span id="page-155-0"></span>**8.6.3.6 GetTxFreshnessTruncDataFct**

*Service Name* GetTxFreshnessTruncDataFct (draft)

)

Length

Value

*Available via* StbM\_Externals.h

c*[\(RS\\_TS\\_00039\)](#page-27-7)*

*[00039\)](#page-27-7)*

ValueLength

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType GetTxFreshnessTruncDataFct (

StbMFreshnessValue

StbMTruncatedFreshness

*Return value* Std\_ReturnType E\_OK: request successful

**Tags:** atp.Status=draft

*Parameters (out)* StbMFreshnessValue Holds the current freshness value StbMTruncatedFreshness

<span id="page-155-3"></span>uint16 StbMFreshnessValueId, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength, uint8\* StbMTruncatedFreshnessValue, uint32\* StbMTruncatedFreshnessValueLength

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

*Parameters (inout)* Holds the length of the provided freshness in bits

same.

be provided. *Description* This interface is used by the StbM to obtain the current freshness value. The interface function

<span id="page-155-1"></span>**[SWS\_StbM\_00552]**{DRAFT} dThe [GetTxFreshnessTruncDataFct](#page-155-3) function shall be set by the parameter [StbMGetTxTruncFreshnessValueFuncName](#page-241-1).c*[\(RS\\_TS\\_-](#page-27-7)*

156 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

provides also the truncated freshness transmitted in the secured time sync message.

**TruncDataFct** d

Holds the length of the provided freshness in bits

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this FreshnessValueId STBM\_E\_BUSY: The Freshness information can temporarily not

Holds the truncated freshness value that was contained in the

Secured time sync message.

<span id="page-156-3"></span>**[SWS\_StbM\_91024]**{DRAFT} **Definition of configurable interface GetTxFreshness**

be provided.

*Description* This API returns the freshness value from the Most Significant Bits in the first byte, of the

<span id="page-156-2"></span>**[SWS\_StbM\_00553]**{DRAFT} dThe [GetTxFreshnessFct](#page-156-5) function shall be set by the

<span id="page-156-4"></span>**[SWS\_StbM\_91025]**{DRAFT}**Definition of configurable interface GetRxFreshness**

const uint8\* StbMTruncatedFreshnessValue, uint32 StbMTruncatedFreshnessValueLength,

5

157 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-156-0"></span>**8.6.3.7 GetTxFreshnessFct**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* StbMFreshnessValue

*Available via* StbM\_Externals.h

<span id="page-156-1"></span>**8.6.3.8 GetRxFreshnessFct**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* GetRxFreshnessFct (draft)

)

Value

*Syntax* Std\_ReturnType GetRxFreshnessFct (

c*[\(RS\\_TS\\_00039\)](#page-27-7)*

**Fct** d

*Service Name* GetTxFreshnessFct (draft)

)

Length

*Syntax* Std\_ReturnType GetTxFreshnessFct (

<span id="page-156-5"></span>uint16 StbMFreshnessValueId, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value

*Parameters (out)* StbMFreshnessValue Holds the current freshness value

Freshness array, in big endian format

parameter [StbMGetTxFreshnessValueFuncName](#page-241-2).c*[\(RS\\_TS\\_00039\)](#page-27-7)*

<span id="page-156-6"></span>uint16 StbMFreshnessValueId,

uint16 StbMAuthVerifyAttempts, uint8\* StbMFreshnessValue, uint32\* StbMFreshnessValueLength

*Parameters (in)* StbMFreshnessValueId Holds the identifier of the freshness value.

StbMTruncatedFreshness

*Return value* Std\_ReturnType E\_OK: request successful

**Tags:** atp.Status=draft

**Fct** d

Holds the length in bits of the truncated freshness value.

sync message since the last reception. The value is 0 for the first attempt and incremented on every unsuccessful verification

E\_NOT\_OK: request failed, a Freshness Value cannot be provided due to general issues for Freshness for this FreshnessValueId STBM\_E\_BUSY: The Freshness information can temporarily not

StbMAuthVerifyAttempts Holds the number of authentication verify attempts of this time

Holds the length in bits of the freshness value

4

attempt.

be provided

<span id="page-157-4"></span>**[SWS\_StbM\_00554]**{DRAFT} dThe [GetRxFreshnessFct](#page-156-6) function shall be set by the

This chapter defines the AUTOSAR Interfaces and Ports of the AUTOSAR Service

The interfaces and ports described here will be visible on the VFB and are used to generate the RTE between application software components and the Synchronized

<span id="page-157-3"></span>**[SWS\_StbM\_00244] Definition of Port GlobalTime\_Master\_{Name} provided by**

*Argument Value(s) Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase Identifier.value)}

5

158 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Kind* ProvidedPort *Interface* [GlobalTime\\_Master\\_{Name}](#page-162-3)

*Port Defined Type* [StbM\\_SynchronizedTimeBaseType](#page-177-5)

StbMTruncatedFreshness

*Parameters (out)* StbMFreshnessValue Holds the current freshness value

*Description* This interface is used by the StbM to query the current freshness value.

parameter [StbMGetRxFreshnessValueFuncName](#page-240-2).c*[\(RS\\_TS\\_00039\)](#page-27-7)*

*Return value* Std\_ReturnType E\_OK: request successful

**Tags:** atp.Status=draft

ValueLength

Length

*Parameters (inout)* StbMFreshnessValue

*Available via* StbM\_Externals.h

<span id="page-157-0"></span>**8.7 Service Interfaces**

Time-Base Manager.

<span id="page-157-1"></span>**8.7.1 Provided Ports**

**module StbM** d

*Description* –

<span id="page-157-2"></span>**8.7.1.1 GlobalTime\_Master**

*Name* GlobalTime\_Master\_{Name}

"Synchronized Time-base Manager" (StbM).

c*[\(RS\\_TS\\_00039\)](#page-27-7)*

4 *Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == TRUE )

c*[\(RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00035,](#page-26-2) [RS\\_TS\\_00029,](#page-25-0) [RS\\_TS\\_00010,](#page-24-3) [RS\\_TS\\_00013,](#page-24-5)*

<span id="page-158-2"></span>**[SWS\_StbM\_00248] Definition of Port GlobalTime\_Slave\_{Name} provided by**

*Argument Value(s) Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase Identifier.value)}

c*[\(RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00030,](#page-25-7) [RS\\_TS\\_00031,](#page-25-8) [RS\\_TS\\_00035,](#page-26-2) [RS\\_TS\\_00014\)](#page-24-2)*

<span id="page-158-3"></span>**[SWS\_StbM\_00290] Definition of Port GlobalTime\_StatusEvent\_{TBName} pro-**

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationInterface)} == SR\_INTERFACE ||

TBName = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

159 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

{ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationInterface)} == CALLBACK\_AND\_SR\_ INTERFACE)) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

*Kind* ProvidedPort *Interface* [GlobalTime\\_Slave\\_{Name}](#page-165-2)

*Variation* Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Port Defined Type* [StbM\\_SynchronizedTimeBaseType](#page-177-5)

Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*[RS\\_TS\\_00015\)](#page-24-6)*

**module StbM** d

*Description* –

<span id="page-158-0"></span>**8.7.1.2 GlobalTime\_Slave**

*Name* GlobalTime\_Slave\_{Name}

<span id="page-158-1"></span>**8.7.1.3 GlobalTime\_StatusEvent**

c*[\(RS\\_TS\\_00035,](#page-26-2) [RS\\_TS\\_00016\)](#page-24-7)*

*Name* GlobalTime\_StatusEvent\_{TBName}

Identifier)} < 128)

*Kind* ProvidedPort *Interface* [StatusNotification](#page-161-7)

**vided by module StbM** d

*Description* –

||({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == TRUE ))&& ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128)

<span id="page-159-5"></span>**[SWS\_StbM\_91004] Definition of Port StartTimer\_{TimeBase}\_{Customer} pro-**

MNotificationCustomerId.value)}

<span id="page-159-4"></span>**[SWS\_StbM\_00276] Definition of Port GlobalTime\_Time**

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer/StbMTimeNotification

TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-159-6"></span>**[SWS\_StbM\_00387] Definition of Port MeasurementNotification\_{TBName} re-**

5

160 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Kind* RequiredPort *Interface* [MeasurementNotification\\_{TB\\_Name}](#page-170-4)

*Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

*Value* {ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer/Stb

Customer = {ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer.SHORT-NAME)}

<span id="page-159-7"></span>Callback)}==NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

CName={ecuc(StbM/StbMSynchronizedTimeBase/StbMNotificationCustomer.SHORT-NAME)}

*Type* [StbM\\_SynchronizedTimeBaseType](#page-177-5)

Identifier.value)}

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128 TimeBase = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Type* [StbM\\_CustomerIdType](#page-186-4)

**Event\_{TBName}\_{CName} required by module StbM** d

*Kind* RequiredPort *Interface* [TimeNotification](#page-169-5)

*Name* GlobalTime\_TimeEvent\_{TBName}\_{CName}

Identifier)} < 128)

<span id="page-159-0"></span>**8.7.1.4 StartTimer**

*Description* –

c*[\(RS\\_TS\\_00017\)](#page-24-0)*

<span id="page-159-1"></span>**8.7.2 Required Ports**

*Description* –

<span id="page-159-2"></span>**8.7.2.1 GlobalTime\_TimeEvent**

c*[\(RS\\_TS\\_00035,](#page-26-2) [RS\\_TS\\_00017\)](#page-24-0)*

**quired by module StbM** d

*Description* –

<span id="page-159-3"></span>**8.7.2.2 GlobalTime\_Measurement**

*Name* MeasurementNotification\_{TBName}

*Port Defined Argument Value(s)*

**vided by module StbM** d

*Name* StartTimer\_{TimeBase}\_{Customer}

*Kind* ProvidedPort *Interface* [StartTimer](#page-169-4)

4 *Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE) &&

<span id="page-160-2"></span>**[SWS\_StbM\_00458]**{DRAFT} **Definition of Port TimeBaseProviderNotification\_**

*Kind* RequiredPort *Interface* [TimeBaseProviderNotification\\_Eth\\_{TB\\_Name}](#page-171-2)

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

TSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)})) TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-160-3"></span>**[SWS\_StbM\_00459]**{DRAFT} **Definition of Port TimeBaseProviderNotification\_**

*Kind* RequiredPort *Interface* [TimeBaseProviderNotification\\_Fr\\_{TB\\_Name}](#page-172-2)

SynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}) TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

161 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSynGlobalTimeDomain/Eth

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSyn

Recording/StbMOffsetTimeRecordBlockCallback)}==NULL)) TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Description* –

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Description* –

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

<span id="page-160-0"></span>**8.7.2.3 TimeBaseProviderNotification\_Eth**

**Eth\_{TB\_Name} required by module StbM** d

<span id="page-160-1"></span>**8.7.2.4 TimeBaseProviderNotification\_Fr**

**Fr\_{TB\_Name} required by module StbM** d

*Name* TimeBaseProviderNotification\_Fr\_{TB\_Name} (draft)

**Tags:** atp.Status=draft

*Name* TimeBaseProviderNotification\_Eth\_{TB\_Name} (draft)

<span id="page-160-4"></span>**Tags:** atp.Status=draft

({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == FALSE)) && ({ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) && ({ecuc(StbM/Stb MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) || ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_ OFFSET) ) && (({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeRecording/StbMSyncTime RecordBlockCallback)}==NULL) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTime

<span id="page-161-0"></span>**8.7.2.5 TimeBaseProviderNotification\_Can**

**Can\_{TB\_Name} required by module StbM** d

*Description* –

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

**by module StbM** d

c*[\(RS\\_TS\\_00039\)](#page-27-7)*

<span id="page-161-1"></span>**8.7.2.6 FreshnessManagement**

*Name* FreshnessManagement (draft)

<span id="page-161-2"></span>**8.7.3 Sender-Receiver Interfaces**

*Name* StatusNotification

c*[\(RS\\_TS\\_00035,](#page-26-2) [RS\\_TS\\_00016\)](#page-24-7)*

<span id="page-161-3"></span>**8.7.3.1 StatusNotification**

*IsService* true *Variation* –

*Data Elements*

*Description* Port for the provision of freshness for StbM. **Tags:** atp.Status=draft

*Kind* RequiredPort *Interface* [FreshnessManagement](#page-174-3)

*Comment* Notification about a Time Base related status change

<span id="page-161-8"></span><span id="page-161-7"></span>eventNotification

*Variation* –

*Name* TimeBaseProviderNotification\_Can\_{TB\_Name} (draft)

**Tags:** atp.Status=draft

<span id="page-161-5"></span>**[SWS\_StbM\_00460]**{DRAFT} **Definition of Port TimeBaseProviderNotification\_**

*Kind* RequiredPort *Interface* [TimeBaseProviderNotification\\_Can\\_{TB\\_Name}](#page-173-2)

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

TSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}) TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-161-6"></span>**[SWS\_StbM\_91019]**{DRAFT} **Definition of Port FreshnessManagement required**

*Variation* ({ecuc(StbM/StbMFreshnessValueInformation/StbMQueryFreshnessValue)} == SERVICE })

<span id="page-161-4"></span>**[SWS\_StbM\_00286] Definition of SenderReceiverInterface StatusNotification** d

162 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Type* [StbM\\_TimeBaseNotificationType](#page-179-10)

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(CanTSyn/CanTSynGlobalTimeDomain/Can

<span id="page-162-2"></span>**[SWS\_StbM\_00240] Definition of ClientServerInterface GlobalTime\_Mas-**

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == TRUE )

<span id="page-162-4"></span>Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-162-5"></span>1 E\_NOT\_OK Operation failed

*Comment* Copies Time Base data (current time, user data, rate correction) from Source Time Base to

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

*Comment* Refines how source Time Base is cloned to destination

*Comment* Status flags mask for definition of relevant status flags

*Comment* Status flags value define whether cloning shall take place

*Comment* Indicates in postbuild use case, if the StbM is actually configured as system wide master

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} != NULL

5

163 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-162-3"></span>|| ({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == TRUE )) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)}

Destination Time Base. The Source Time Base is identified by the parameter StbMSourceTime

SYNCHRONIZED) || ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

<span id="page-162-0"></span>**8.7.4 Client-Server-Interfaces**

*Name* GlobalTime\_Master\_{Name}

< 128)

cloneCfg

*Direction* IN

*Variation* – statusMask

*Direction* IN

*Variation* – statusValue

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-162-5)

*Possible Errors* 0 E\_OK Operation successful

Base (ECUC\_StbM\_00074)

Type)} == TBTYPE\_PURELOCAL)

*Type* [StbM\\_CloneConfigType](#page-185-9)

*Type* [StbM\\_TimeBaseStatusType](#page-178-11)

*Type* [StbM\\_TimeBaseStatusType](#page-178-11)

<span id="page-162-1"></span>**8.7.4.1 GlobalTime\_Master**

**ter\_{Name}** d

*Parameters*

*Comment* – *IsService* true

*Operation* Clone

*Possible Errors* [E\\_OK](#page-162-4)

*Operation* GetMasterConfig

*Parameters* masterConfig

*Mapped to API* [StbM\\_GetMasterConfig](#page-138-4)

*Mapped to API* [StbM\\_CloneTimeBase](#page-133-4)

4

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

*Comment* Structure with Follow\_Up information TLV parameters

*Comment* Allows the Customers to set the Global Time that will be sent to the buses and modify HW

SYNCHRONIZED) &&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSyn GlobalTimeDomain/EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}))

registers behind the providers, if supported. This function will be used if a Time Master is

Using SetGlobalTimecan lead to an immediate transmission of the Global Time.

*Type* [StbM\\_MasterConfigType](#page-189-5)

*Comment* Operation is used to set bus specific parameters for a Time Master

*Type* [StbM\\_ProtocolParamType](#page-196-6)

*Type* [StbM\\_TimeStampType](#page-182-5)

*Type* [StbM\\_UserDataType](#page-185-7)

*Comment* Allows the Customers and the Timesync Modules to set the Offset Time.

*Type* [StbM\\_TimeStampType](#page-182-5)

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

5

164 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Direction* OUT *Comment* – *Variation* –

[E\\_NOT\\_OK](#page-162-5)

protocolParams

*Direction* IN

*Variation* –

present in this ECU.

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-162-5)

OFFSET)

[E\\_NOT\\_OK](#page-162-5)

timeStamp

userData

*Possible Errors* [E\\_OK](#page-162-4)

*Possible Errors* [E\\_OK](#page-162-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-162-4)

*Operation* SetOffset

*Parameters* timeStamp

*Mapped to API* [StbM\\_SetOffset](#page-126-6)

*Parameters*

*Operation* SetGlobalTime

*Mapped to API* [StbM\\_SetGlobalTime](#page-123-5)

*Parameters*

*Operation* SetBusProtocolParam

*Mapped to API* [StbM\\_SetBusProtocolParam](#page-145-6)

4

*Comment* Allows to set the rate of a Synchronized Time Base (being either a Pure Local Time Base or

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* – *Variation* –

*Type* [StbM\\_UserDataType](#page-185-7)

*Type* [StbM\\_RateDeviationType](#page-184-5)

*Comment* Allows the Customers to set the User Data that will be sent to the buses.

*Type* [StbM\\_UserDataType](#page-185-7)

an incremented timeBaseUpdateCounter

*Comment* Allows the Customers to force the Timesync Modules to transmit the current Time Base due to

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

165 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

SYNCHRONIZED) || ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

*Comment* New user data

Type)} == TBTYPE\_OFFSET)

*Comment* Value of the applied rate deviation

userData

[E\\_NOT\\_OK](#page-162-5)

rateDeviation

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-162-5)

userData

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-162-5)

[E\\_NOT\\_OK](#page-162-5)

*Operation* TriggerTimeTransmission

*Mapped to API* [StbM\\_TriggerTimeTransmission](#page-137-6)

not).

*Mapped to API* [StbM\\_SetRateCorrection](#page-130-6)

*Possible Errors* [E\\_OK](#page-162-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-162-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-162-4)

*Possible Errors* [E\\_OK](#page-162-4)

*Operation* SetUserData

*Mapped to API* [StbM\\_SetUserData](#page-125-6)

*Parameters*

*Parameters*

*Operation* SetRateCorrection

*Comment* Allows the Customers to set the Global Time that will be sent to the buses and modify HW

c*[\(RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00035,](#page-26-2) [RS\\_TS\\_00010,](#page-24-3) [RS\\_TS\\_00013,](#page-24-5) [RS\\_TS\\_00015,](#page-24-6)*

<span id="page-165-1"></span>**[SWS\_StbM\_00247] Definition of ClientServerInterface GlobalTime\_**

*Variation* {ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseIdentifier)} < 128 Name = {ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-165-4"></span><span id="page-165-3"></span><span id="page-165-2"></span>1 E\_NOT\_OK Operation failed

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

*Comment* Structure with Follow\_Up information TLV parameters 5

166 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

SYNCHRONIZED) &&({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSyn GlobalTimeDomain/EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}))

*Comment* Operation is used to get bus specific parameters for a Time Master or Time Slave

*Type* [StbM\\_ProtocolParamType](#page-196-6)

*Possible Errors* 0 E\_OK Operation successful

registers behind the providers, if supported. This function will be used if a Time Master is

Using UpdateGlobalTime will not lead to an immediate transmission of the Global Time.

*Operation* UpdateGlobalTime

*Mapped to API* [StbM\\_UpdateGlobalTime](#page-124-6)

*Variation* –

*Possible Errors* [E\\_OK](#page-162-4)

<span id="page-165-0"></span>**8.7.4.2 GlobalTime\_Slave**

**Slave\_{Name}** d

*Parameters*

*Comment* – *IsService* true

*Parameters*

present in this ECU.

*Direction* IN *Comment* – *Variation* –

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-162-5)

*[RS\\_TS\\_00011,](#page-24-8) [RS\\_TS\\_20069,](#page-27-5) [RS\\_TS\\_00038\)](#page-27-6)*

*Name* GlobalTime\_Slave\_{Name}

*Operation* GetBusProtocolParam

*Mapped to API* [StbM\\_GetBusProtocolParam](#page-145-8)

protocolParams

*Direction* OUT

*Type* [StbM\\_TimeStampType](#page-182-5)

*Type* [StbM\\_UserDataType](#page-185-7)

timeStamp

userData

4

*Comment* Returns a time triple (Local Time, Fallback Local Time, Global time and timebase status) and

*Comment* Returns the current Time Tuple [Local Time Base derived from Global Time Base; Virtual Local

*Comment* Returns a time value (Local Time Base derived from Global Time Base) in extended format.

5

167 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

Time] together with the user data of the Time Base

*Variation* –

user data details.

*Direction* OUT *Comment* – *Variation* –

*Direction* OUT *Comment* –

*Variation* –

*Type* [StbM\\_TimeTripleType](#page-183-8)

*Type* [StbM\\_UserDataType](#page-185-7)

*Type* [StbM\\_TimeTupleType](#page-183-7)

*Type* [StbM\\_UserDataType](#page-185-7)

timeTuple

userData

timeTuple

userData

*Direction* OUT *Comment* – *Variation* –

*Direction* OUT *Comment* –

**Tags:** atp.Status=obsolete

*Direction* OUT

*Comment* –

*Variation* {ecuc(StbM/StbMGeneral/StbMGetCurrentTimeExtendedAvailable)}

*Type* [StbM\\_TimeStampExtendedType](#page-182-4)

*Variation* –

[E\\_NOT\\_OK](#page-165-4)

*Operation* GetCurrentTimeExtended

*Mapped to API* [StbM\\_GetCurrentTimeExtended](#page-121-7)

timeStamp

[E\\_NOT\\_OK](#page-165-4)

*Possible Errors* [E\\_OK](#page-165-3)

*Variation* –

*Possible Errors* –

*Variation* –

*Possible Errors* [E\\_OK](#page-165-3)

*Parameters*

*Parameters*

*Operation* GetCurrentTime

*Mapped to API* [StbM\\_GetCurrentTime](#page-119-4)

*Parameters*

*Operation* GetCurrentSafeTime

*Mapped to API* [StbM\\_GetCurrentSafeTime](#page-120-4)

4

*Comment* Reads the header of the table with recorded measurement data belonging to the Offset Time

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE)

*Type* [StbM\\_OffsetRecordTableHeadType](#page-188-4)

&& ({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == FALSE)) && ({ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) && ({ecuc(Stb M/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_OFFSET) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeRecording/StbMOffsetTimeRecordBlock

*Variation* –

*Direction* OUT *Comment* – *Variation* –

*Type* [StbM\\_UserDataType](#page-185-7)

userData

[E\\_NOT\\_OK](#page-165-4)

Callback)}==NULL) offsetRecordTableHead

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-165-4)

rateDeviation

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-165-4)

Time Base *Mapped to API* [StbM\\_GetSyncTimeRecordHead](#page-135-5)

*Comment* Header of the table

*Comment* Returns value of the current rate deviation of a Time Base

*Type* [StbM\\_RateDeviationType](#page-184-5)

MSyncTimeRecordBlockCallback)}==NULL)

*Type* [StbM\\_SyncRecordTableHeadType](#page-186-5)

*Comment* Value of the current rate deviation of a Time Base

*Comment* Reads the header of the table with recorded measurement data belonging to the Synchronized

*Variation* (({ecuc(StbM/StbMSynchronizedTimeBase/StbMIsSystemWideGlobalTimeMaster)} == FALSE)

5

168 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

&& ({ecuc(StbM/StbMSynchronizedTimeBase/StbMAllowSystemWideGlobalTimeMaster)} == FALSE)) && ({ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) && ({ecuc(Stb

M/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_ SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeRecording/Stb

*Operation* GetOffsetTimeRecordHead

Base *Mapped to API* [StbM\\_GetOffsetTimeRecordHead](#page-136-5)

*Possible Errors* [E\\_OK](#page-165-3)

*Possible Errors* [E\\_OK](#page-165-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-165-3)

*Operation* GetRateDeviation

*Mapped to API* [StbM\\_GetRateDeviation](#page-130-7)

*Operation* GetSyncTimeRecordHead

*Parameters* syncRecordTableHead

*Parameters*

*Parameters*

4

*Comment* Returns detailed status information for a Synchronized (or Pure Local) Time Base and, if called

*Comment* Status of the Synchronized (or Pure Local) Time Base

for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

*Direction* OUT

syncTimeBaseStatus

*Direction* OUT

*Direction* OUT

Type)} == TBTYPE\_OFFSET))

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-165-4)

*Type* [StbM\\_TimeDiffType](#page-184-4)

<span id="page-168-1"></span>**[SWS\_StbM\_00409] Definition of ClientServerInterface StartTimer** d

*Comment* Time leap value

*Variation* –

[E\\_NOT\\_OK](#page-165-4)

timeJump

*Variation* – offsetTimeBaseStatus

*Variation* –

[E\\_NOT\\_OK](#page-165-4)

*Possible Errors* [E\\_OK](#page-165-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-165-3)

*Possible Errors* [E\\_OK](#page-165-3)

*Operation* GetTimeLeap

*Comment* Returns value of time leap. *Mapped to API* [StbM\\_GetTimeLeap](#page-131-4)

*Parameters*

*Parameters*

*[RS\\_TS\\_20069\)](#page-27-5)*

<span id="page-168-0"></span>**8.7.4.3 StartTimer**

*Operation* GetTimeBaseStatus

*Mapped to API* [StbM\\_GetTimeBaseStatus](#page-132-5)

*Comment* Header of the table

*Type* [StbM\\_TimeBaseStatusType](#page-178-11)

*Type* [StbM\\_TimeBaseStatusType](#page-178-11)

*Comment* Status of the Offset Time Base.

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

c*[\(RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00035,](#page-26-2) [RS\\_TS\\_00014,](#page-24-2) [RS\\_TS\\_00017,](#page-24-0) [RS\\_TS\\_00034,](#page-26-0)*

169 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

SYNCHRONIZED) || ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBase

*Name* StartTimer

*Operation* StartTimer

*Variation* –

*Possible Errors* [E\\_OK](#page-169-6)

<span id="page-169-0"></span>**8.7.4.4 TimeNotification**

*IsService* true *Variation* –

*Operation* NotifyTime

*Variation* –

*Possible Errors* [E\\_OK](#page-169-8)

c*[\(RS\\_TS\\_00035,](#page-26-2) [RS\\_TS\\_00017\)](#page-24-0)*

*Parameters*

*Name* TimeNotification

c*[\(RS\\_TS\\_00017\)](#page-24-0)*

*Parameters*

*Mapped to API* [StbM\\_StartTimer](#page-134-6)

*IsService* true *Variation* –

*Comment* Interface, which starts a timer for a Time Base

notification callback.

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-169-7)

expireTime

*Possible Errors* 0 E\_OK Operation successful

*Type* [StbM\\_TimeStampType](#page-182-5)

<span id="page-169-1"></span>**[SWS\_StbM\_00275] Definition of ClientServerInterface TimeNotification** d

*Possible Errors* 0 E\_OK Operation successful

*Type* [StbM\\_TimeDiffType](#page-184-4)

*Mapped to API* [<Customer>\\_TimeNotificationCallback<TimeBase>](#page-154-7)

<span id="page-169-3"></span>deviationTime

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-169-9)

*Comment* Notification, which indicates, that the timer has expired, which has been set by StartTimer

<span id="page-169-9"></span><span id="page-169-8"></span><span id="page-169-5"></span><span id="page-169-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Notification, which indicates, that the timer has expired, which has been set by StbM\_StartTimer

170 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-169-7"></span><span id="page-169-6"></span><span id="page-169-4"></span>1 E\_NOT\_OK Operation failed

*Comment* Starts a StbM internal timer, which expires at the given expireTime and which triggers a time

<span id="page-170-2"></span>**[SWS\_StbM\_00339] Definition of ClientServerInterface MeasurementNotifica-**

*Comment* Notifies about the availability of a new recorded measurement data block belonging to the Time

<span id="page-170-5"></span>TBName={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) || ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

*Variation* (ecuc(StbM/StbMGeneral/StbMTimeRecordingSupport)} == True) && ({ecuc(StbM/Stb

<span id="page-170-6"></span>1 E\_NOT\_OK Operation failed

*Comment* Provides to the recorded snapshot data Block of the table belonging to the Offset Time Base.

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

*Comment* Provides the recorded snapshot data Block of the table belonging to the Synchronized Time

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_

<span id="page-170-3"></span>**[SWS\_StbM\_00461]**{DRAFT} **Definition of ClientServerInterface TimeBase**

171 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Type* [StbM\\_SyncRecordTableBlockType](#page-187-2)

*Type* [StbM\\_OffsetRecordTableBlockType](#page-188-5)

<span id="page-170-0"></span>**8.7.4.5 MeasurementNotification**

*Name* MeasurementNotification\_{TB\_Name}

<span id="page-170-4"></span>Base.

OFFSET))

*Mapped to API* [OffsetTimeRecordBlockCallback<TimeBase>](#page-152-7)

offsetRecordTableBlock

*Comment* Header of the table

*Direction* IN

*Variation* –

SYNCHRONIZED) syncRecordTableBlock

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-170-6)

<span id="page-170-1"></span>**8.7.4.6 TimeBaseProviderNotification\_Eth**

**ProviderNotification\_Eth\_{TB\_Name}** d

*Comment* Block of the table

[E\\_NOT\\_OK](#page-170-6)

Base. *Mapped to API* [SyncTimeRecordBlockCallback<TimeBase>](#page-152-6)

*Operation* SetSyncTimeRecordTable

OFFSET)

*Operation* SetOffsetTimeRecordTable

*Possible Errors* 0 E\_OK Operation successful

**tion\_{TB\_Name}** d

*Parameters*

*Parameters*

*IsService* true

*Possible Errors* [E\\_OK](#page-170-5)

*Possible Errors* [E\\_OK](#page-170-5)

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Name* TimeBaseProviderNotification\_Eth\_{TB\_Name} (draft)

<span id="page-171-2"></span>**Tags:** atp.Status=draft

Master)}!=NULL) measurementData

*Direction* IN

*Variation* –

<span id="page-171-0"></span>[E\\_NOT\\_OK](#page-171-4)

Slave)}!=NULL) measurementData

*Direction* IN

*Variation* –

Master)}!=NULL) measurementData

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-171-4)

*Comment* Block of the table

<span id="page-171-1"></span>[E\\_NOT\\_OK](#page-171-4)

*Operation* SetPdelayResponderData

*Comment* Block of the table

*Possible Errors* 0 E\_OK Operation successful

*Comment* Block of the table

*Comment* Provides the recorded data block for the pDelay Initiator of the Time Base.

*Variation* (({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* [StbM\\_PdelayInitiatorMeasurementType](#page-194-2)

*Comment* Provides the recorded data block for the pDelay Responder of the Time Base.

*Variation* (({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* [StbM\\_PdelayResponderMeasurementType](#page-195-2)

172 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* Provides the recorded data block for the Time Master of the Time Base.

*IsService* true

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-171-3)

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-171-3)

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-171-3)

*Parameters*

*Parameters*

*Parameters*

*Operation* SetMasterTimingData

*Operation* SetPdelayInitiatorData

*Comment* Notifies about the availability of a new Ethernet specific data block recorded for the Time Base.

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

<span id="page-171-4"></span><span id="page-171-3"></span>1 E\_NOT\_OK Operation failed

*Variation* ({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* [StbM\\_EthTimeMasterMeasurementType](#page-189-4)

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(EthTSyn/EthTSynGlobalTime Domain/EthTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}) TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Operation* SetSlaveTimingData

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-171-3)

*IsService* true

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-172-3)

*Mapped to API* –

*Operation* SetSlaveTimingData

*Parameters*

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Parameters*

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

Slave)}!=NULL) measurementData

*Direction* IN

*Variation* –

*Name* TimeBaseProviderNotification\_Fr\_{TB\_Name} (draft)

<span id="page-172-2"></span>**Tags:** atp.Status=draft

measurementData

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-172-4)

*Possible Errors* 0 E\_OK Operation successful

*Comment* Block of the table

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

*Comment* Provides the recorded data block for the Time Master of the Time Base.

*Variation* ({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL)

*Type* [StbM\\_FrTimeMasterMeasurementType](#page-190-2)

5

173 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[E\\_NOT\\_OK](#page-171-4)

<span id="page-172-0"></span>**8.7.4.7 TimeBaseProviderNotification\_Fr**

**ProviderNotification\_Fr\_{TB\_Name}** d

*Operation* SetMasterTimingData

*Comment* Block of the table

*Variation* ({ecuc(EthTSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTime

*Type* [StbM\\_EthTimeSlaveMeasurementType](#page-191-4)

<span id="page-172-1"></span>**[SWS\_StbM\_00462]**{DRAFT} **Definition of ClientServerInterface TimeBase**

*Comment* Notifies about the availability of a new Flexray specific data block recorded for the Time Base.

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

<span id="page-172-3"></span>TSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}) TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

<span id="page-172-4"></span>1 E\_NOT\_OK Operation failed

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(FrTSyn/FrTSynGlobalTimeDomain/Fr

4

<span id="page-173-1"></span>**[SWS\_StbM\_00463]**{DRAFT} **Definition of ClientServerInterface TimeBase**

*Comment* Notifies about the availability of a new CAN specific data block recorded for the Time Base.

*Variation* ({ecuc(StbM/StbMSynchronizedTimeBase/StbMTimeValidation)} != NULL) && ({ecuc(StbM/Stb

<span id="page-173-4"></span><span id="page-173-3"></span>1 E\_NOT\_OK Operation failed

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeMaster)}!=NULL)

*Type* [StbM\\_CanTimeMasterMeasurementType](#page-191-5)

MSynchronizedTimeBase/StbMSynchronizedTimeBaseType)} == TBTYPE\_SYNCHRONIZED) && ({ecuc(StbM/StbMSynchronizedTimeBase)} == {ecuc(CanTSyn/CanTSynGlobalTime Domain/CanTSynSynchronizedTimeBaseRef->StbMSynchronizedTimeBase)}) TB\_Name ={ecuc(StbM/StbMSynchronizedTimeBase.SHORT-NAME)}

*Variation* ({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeSlave)}!=NULL)

*Type* [StbM\\_FrTimeSlaveMeasurementType](#page-192-2)

measurementData

*Parameters*

*Possible Errors* [E\\_OK](#page-172-3)

*IsService* true

*Mapped to API* –

*Possible Errors* [E\\_OK](#page-173-3)

*Mapped to API* –

*Operation* SetSlaveTimingData

*Parameters* measurementData

*Parameters*

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-172-4)

<span id="page-173-0"></span>**8.7.4.8 TimeBaseProviderNotification\_Can**

*Name* TimeBaseProviderNotification\_Can\_{TB\_Name} (draft)

<span id="page-173-2"></span>**Tags:** atp.Status=draft

measurementData

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-173-4)

*Possible Errors* 0 E\_OK Operation successful

*Comment* Block of the table

*Comment* Provides the recorded data block for the Time Slave of the Time Base.

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeSlave)}!=NULL)

*Type* [StbM\\_CanTimeSlaveMeasurementType](#page-193-2)

5

174 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* Provides the recorded data block for the Time Master of the Time Base.

**ProviderNotification\_Can\_{TB\_Name}** d

*Operation* SetMasterTimingData

*Comment* Block of the table

4

<span id="page-174-1"></span>**[SWS\_StbM\_91026]**{DRAFT} **Definition of ClientServerInterface FreshnessMan-**

*Variation* ({ecuc(StbM/StbMFreshnessValueInformation/StbMQueryFreshnessValue)} == SERVICE) 0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeSlave)}!=NULL) || ({ecuc(Fr

*Comment* Length in bits of the truncated freshness value

5

175 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

GlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTimeSlave)}!=NULL)

*Comment* This interface is used by the StbM to obtain the current freshness value.

*Comment* Identifier of the freshness

*Type* [StbM\\_FreshnessArrayType](#page-197-2)

<span id="page-174-4"></span><span id="page-174-2"></span>2 STBM\_E\_BUSY Operation temporary failed, a freshness cannot be

TSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeSlave)}!=NULL) || ({ecuc(EthTSyn/EthTSyn

*Comment* The truncated freshness value from the received Secured time sync message

<span id="page-174-6"></span><span id="page-174-5"></span>provided at the moment.

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-173-4)

*Possible Errors* [E\\_OK](#page-173-3)

*IsService* true

*Operation* GetRxFreshness

*Mapped to API* [GetRxFreshnessFct](#page-156-6)

<span id="page-174-0"></span>**8.7.4.9 FreshnessManagement**

*Name* FreshnessManagement (draft) *Comment* Freshness Management for StbM

<span id="page-174-3"></span>**Tags:** atp.Status=draft

freshnessValueId *Type* uint16 *Direction* IN

*Variation* – truncatedFreshnessValue

*Direction* IN

*Variation* –

*Variation* –

authVerifyAttempts

*Type* uint32 *Direction* IN

truncatedFreshnessValueLength

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

**agement** d

*Possible Errors*

*Parameters*

*Comment* Block of the table

4

*Comment* The freshness value for this time sync message

*Comment* The number of authentication verify attempts for the current time sync

({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL) || ({ecuc(Eth TSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTimeMaster)}!=NULL)

*Type* uint16 *Direction* IN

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

[E\\_NOT\\_OK](#page-174-5) [STBM\\_E\\_BUSY](#page-174-6)

*Operation* GetTxFreshnessTruncData

*Comment* Freshness value

<span id="page-175-0"></span>[E\\_NOT\\_OK](#page-174-5) [STBM\\_E\\_BUSY](#page-174-6)

*Possible Errors* [E\\_OK](#page-174-4)

*Possible Errors* [E\\_OK](#page-174-4)

*Parameters*

*Operation* GetTxFreshness

*Mapped to API* [GetTxFreshnessFct](#page-156-5)

message

*Type* [StbM\\_FreshnessArrayType](#page-197-2)

*Comment* The freshness value length in bits

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeMaster)}!=NULL) ||

*Comment* Identifier of the freshness

*Type* [StbM\\_FreshnessArrayType](#page-197-2)

*Comment* Length in bits of the freshness value

placed into the Secured time sync message.

*Comment* This operation is used by the StbM to obtain the freshness that corresponds to the freshness

<span id="page-175-1"></span>5

176 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

ValueId. The operation provides the freshness and also the truncated freshness that shall be

4

({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL) || ({ecuc(Eth TSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTimeMaster)}!=NULL)

*Comment* The truncated freshness value that has to be placed into the Secured time

({ecuc(FrTSyn/FrTSynGlobalTimeDomain/FrTSynGlobalTimeMaster)}!=NULL) || ({ecuc(Eth TSyn/EthTSynGlobalTimeDomain/EthTSynPortRole/EthTSynGlobalTimeMaster)}!=NULL)

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeMaster)}!=NULL) ||

*Comment* Identifier of the freshness

*Type* [StbM\\_FreshnessArrayType](#page-197-2)

*Comment* Length in bits of the freshness value

*Type* [StbM\\_FreshnessArrayType](#page-197-2)

sync message

*Comment* The length in bits for the truncated freshness.

*Comment* This operation is used by the StbM to indicate that the Secured Time Synchronization Message

177 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Variation* ({ecuc(CanTSyn/CanTSynGlobalTimeDomain/CanTSynGlobalTimeMaster)}!=NULL) ||

*Mapped to API* [GetTxFreshnessTruncDataFct](#page-155-3)

*Parameters*

freshnessValueId *Type* uint16 *Direction* IN

*Variation* – freshnessValue

*Direction* OUT

*Variation* – freshnessValueLength *Type* uint32 *Direction* INOUT

*Variation* – truncatedFreshnessValue

*Direction* OUT

*Variation* –

*Variation* –

freshnessValueId *Type* uint16 *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-174-5) [STBM\\_E\\_BUSY](#page-174-6)

*Possible Errors* [E\\_OK](#page-174-4)

*Possible Errors* [E\\_OK](#page-174-4)

c*[\(RS\\_TS\\_00039\)](#page-27-7)*

*Parameters*

*Operation* SPduTxConfirmation

*Mapped to API* [SPduTxConfirmationFct](#page-154-8)

*Type* uint32 *Direction* INOUT

truncatedfreshnessValueLength

<span id="page-176-0"></span>has been initiated for transmission.

*Comment* Identifier of the freshness

*Comment* Freshness value

This chapter specifies the data types which will be used for the service port interfaces

The implementation header defines additionally those data types, which are listed in

<span id="page-177-4"></span>**[SWS\_StbM\_00483] Definition of ImplementationDataType StbM\_PortIdType** d

<span id="page-177-3"></span>**[SWS\_StbM\_00142] Definition of ImplementationDataType StbM\_Synchronized**

178 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

chapter [8.2](#page-116-2) ["Type definitions"](#page-116-2), if not included by the application types header.

for accessing the Synchronized Time-Base Manager service.

*Type* uint64

*Type* uint16

*Range* 0..2ˆ16-1 – –

*Description* Variables of this type are used to represent the kind of synchronized time-base.

c*[\(SRS\\_BSW\\_00305,](#page-28-10) [RS\\_TS\\_00005,](#page-23-4) [RS\\_TS\\_00032,](#page-25-6) [RS\\_TS\\_00035\)](#page-26-2)*

*Comment* ClockIdentity of the clock

<span id="page-177-5"></span>*Comment* Number of Ethernet port

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

<span id="page-177-0"></span>**8.7.5 Implementation Data Types**

<span id="page-177-1"></span>**8.7.5.1 StbM\_PortIdType**

*Kind* Structure

*Elements*

*Name* StbM\_PortIdType

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

**TimeBaseType** d

*Kind* Type *Derived from* uint16

*Variation* –

*Available via* Rte\_StbM\_Type.h

<span id="page-177-6"></span>clockIdentity

portNumber

*Description* Structure which contains port identity data

<span id="page-177-2"></span>**8.7.5.2 StbM\_SynchronizedTimeBaseType**

*Name* StbM\_SynchronizedTimeBaseType

<span id="page-178-1"></span>**[SWS\_StbM\_00239] Definition of ImplementationDataType StbM\_TimeBaseSta-**

<span id="page-178-11"></span>*Kind Name Mask Description*

bit reserved 0x02 Bit 1: always 0x00

<span id="page-178-4"></span>bit TIMEOUT 0x01 Bit 0 (LSB): 0x00: No Timeout on

bit SYNC\_TO\_GATEWAY 0x04 Bit 2 0x00: Local Time Base is

bit GLOBAL\_TIME\_BASE 0x08 Bit 3 0x00: Local Time Base is

bit TIMELEAP\_FUTURE 0x10 Bit 4 0x00: No leap into the

<span id="page-178-7"></span>bit TIMELEAP\_PAST 0x20 Bit 5 0x00: No leap into the past

bit RATE\_CORRECTED 0x40 Bit 6: 0x00: Valid rate correction

bit RATE\_EXCEEDED 0x80 Bit 7 0x00: Calculated rate for

bit PDELAY\_EXCEEDED 0x100 Bit 8 0x00: Pdelay within the

<span id="page-178-10"></span>5

179 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

bit RATEJITTERWANDER\_ EXCEEDED

<span id="page-178-0"></span>**8.7.5.3 StbM\_TimeBaseStatusType**

*Name* StbM\_TimeBaseStatusType

*Kind* Bitfield *Derived from* uint16

**tusType** d

*Elements*

AUTOSAR CP R23-11

receiving Synchronisation Messages 0x01: Timeout on receiving Synchronisation

<span id="page-178-5"></span>synchronous to Global Time Master 0x04: Local Time Base updates are based on a Time Gateway below the Global Time

based on Local Time Base reference clock only (never synchronized with Global Time Base) 0x08: Local Time Base was at least synchronized with Global Time Base one time

<span id="page-178-6"></span>future within the received time for Time Base 0x10: Leap into the future within the received time for Time Base exceeds a configured

within the received time for Time Base 0x20: Leap into the past within the received time for Time Base exceeds a configured

not calculated for the Time Base 0x40: Valid rate correction calculated for the Time Base

the Time Base does not exceed limits 0x80: Calculated rate for the Time Base exceeds limits

threshold for Time Base 0x100: Pdelay is exceeding threshold for

wander for the Time Base does not exceed limits 0x200: Calculated rate jitter/wander for the Time Base exceeds limits

Messages

<span id="page-178-2"></span>Master

threshold

<span id="page-178-3"></span>threshold

time base

<span id="page-178-9"></span><span id="page-178-8"></span>0x200 Bit 9 0x00: Calculated rate jitter/

<span id="page-179-3"></span>4

Variables of this type are used to express if and how a Local Time Base is synchronized to the Global Time Master. The type is a bitfield of individual status bits, although not every combination is possible, i.e. any bit other than GLOBAL\_TIME\_BASE can only be set if the GLOBAL\_TIME\_BASE

PROGRESSION\_INCONSISTENCY bits can only be set if the Time Validation feature is enabled. FALLBACK\_TIME\_EXTRAPOLATION bit can only be set if a Fallback Virtual Local Time is

bit itself is set. PDELAY\_EXCEEDED, RATEJITTERWANDER\_EXCEEDED and TIME\_

<span id="page-179-1"></span>**[SWS\_StbM\_00287] Definition of ImplementationDataType StbM\_TimeBaseNoti-**

<span id="page-179-10"></span>*Kind Name Mask Description*

bit EV\_TIMELEAP\_FUTURE\_ REMOVED

bit EV\_GLOBAL\_TIME 0x01 Bit 0 (LSB): 0: synchronization to

bit EV\_TIMEOUT\_OCCURRED 0x02 Bit 1: 1: TIMEOUT bit in time

bit EV\_TIMEOUT\_REMOVED 0x04 Bit 2 1: TIMEOUT bit in time

bit EV\_TIMELEAP\_FUTURE 0x08 Bit 3 1: TIMELEAP\_FUTURE bit

bit EV\_TIMELEAP\_PAST 0x20 Bit 5 1: TIMELEAP\_PAST bit in

<span id="page-179-9"></span><span id="page-179-8"></span>5

180 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

bit TIME\_PROGRESSION\_ INCONSISTENCY

bit FALLBACK\_TIME\_

*Description* Bits 1 and 12 .. 15 are always 0 (reserved for future usage)

configured.

<span id="page-179-0"></span>**8.7.5.4 StbM\_TimeBaseNotificationType**

*Name* StbM\_TimeBaseNotificationType

*Variation* –

c*[\(RS\\_TS\\_00009\)](#page-23-6)*

**ficationType** d

*Elements*

*Kind* Bitfield *Derived from* uint32

*Available via* Rte\_StbM\_Type.h

<span id="page-179-2"></span>EXTRAPOLATION

AUTOSAR CP R23-11

discrepancy within the threshold. 0x400: Time progression discrepancy exceeds the

0x400 Bit 10 0x00: Time progression

0x800 Bit 11 0x00: Both Virtual Local

Times are available for the extrapolation 0x800: only Fallback Virtual Local Time is available for extrapolation

<span id="page-179-4"></span>global time master not changed 1: GLOBAL\_TIME\_BASE in Stb M\_TimeBaseStatusType has changed from 0 to 1

<span id="page-179-5"></span>BaseStatus has changed from 0

BaseStatus has changed from 1

in timeBaseStatus has changed from 0 to 1 0: otherwise

in timeBaseStatus has changed from 1 to 0 0: otherwise

timeBaseStatus has changed from 0 to 1 0: otherwise

to 1 0: otherwise

to 0 0: otherwise

<span id="page-179-7"></span><span id="page-179-6"></span>0x10 Bit 4 1: TIMELEAP\_FUTURE bit

threshold

<span id="page-180-0"></span>4

bit EV\_SYNC\_TO\_SUBDOMAIN 0x80 Bit 7 1: SYNC\_TO\_GATEWAY

bit EV\_RESYNC 0x0200 Bit 9: 1: A synchronization of the

bit EV\_RATECORRECTION 0x0400 Bit 10 1: a valid rate correction

bit EV\_PDELAY\_EXCEEDED 0x10000 Bit 16: 1: PDELAY\_EXCEEDED

definition is used for storing the events in the status variable NotificationEvents and for setting the mask variable NotificationMask which defines a subset of events for which an interrupt request shall

bit EV\_RATE\_EXCEEDED 0x0800 Bit 11: 1: An invalid rate

bit EV\_TIMELEAP\_PAST\_ REMOVED

<span id="page-180-2"></span>bit EV\_SYNC\_TO\_GLOBAL\_ MASTER

bit EV\_TIME\_PROGRESSION\_ INCONSISTENCY

bit EV\_TIME\_PROGRESSION\_

bit EV\_RATEJITTERWANDER\_ EXCEEDED

bit EV\_RATEJITTERWANDER\_

bit EV\_PDELAY\_EXCEEDED\_ REMOVED

bit EV\_FALLBACK\_TIME\_ EXTRAPOLATION

bit EV\_FALLBACK\_TIME\_

be raised.

*Variation* –

*Available via* Rte\_StbM\_Type.h

<span id="page-180-7"></span>EXTRAPOLATION\_REMOVED

*Description* The StbM\_TimeBaseNotificationType type defines a number of global time related events. The type

181 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

EXCEEDED\_REMOVED

<span id="page-180-8"></span>INCONSISTENCY\_REMOVED

AUTOSAR CP R23-11

<span id="page-180-1"></span>0x40 Bit 6 1: TIMELEAP\_PAST bit in

<span id="page-180-4"></span><span id="page-180-3"></span>0x100 Bit 8 1: SYNC\_TO\_GATEWAY

calculated

PROGRESSION\_

to 1 0: otherwise

PROGRESSION\_

to 0 0: otherwise

0: otherwise

0: otherwise

<span id="page-180-6"></span>0x20000 Bit 17: 1: PDELAY\_EXCEEDED bit in timeBaseStatus has changed from 1 to 0 0: otherwise

<span id="page-180-12"></span>0x40000 Bit 18: 1: FALLBACK\_TIME\_

to 0 0: otherwise

to 0 0: otherwise

<span id="page-180-13"></span>0x80000 Bit 19: 1: FALLBACK\_TIME\_

<span id="page-180-10"></span><span id="page-180-5"></span>0x1000 Bit 12: 1: TIME\_

<span id="page-180-11"></span>0x2000 Bit 13: 1: TIME\_

0x4000 Bit 14: 1:

<span id="page-180-9"></span>0x8000 Bit 15: 1:

1 to 0 0: otherwise

timeBaseStatus has changed from 1 to 0 0: otherwise

bit of Time Domain changes from

has been calculated (not beyond limits) 0: No rate correction

correction has been calculated (i.e., beyond limits) 0: No invalid rate correction calculated

INCONSISTENCY bit in time BaseStatus has changed from 0

INCONSISTENCY bit in time BaseStatus has changed from 1

RATEJITTERWANDER\_ EXCEEDED bit in timeBase Status has changed from 1 to 0

RATEJITTERWANDER\_ EXCEEDED bit in timeBase Status has changed from 1 to 0

bit in timeBaseStatus has changed from 1 to 0 0: otherwise

EXTRAPOLATION bit in time BaseStatus has changed from 1

EXTRAPOLATION bit in time BaseStatus has changed from 1

local time to the valid Global Time value has occured 0: No resynchronization event occured

bit in timeBaseStatus has changed from 0 to 1 0: otherwise

<span id="page-181-2"></span>**[SWS\_StbM\_91003] Definition of ImplementationDataType StbM\_VirtualLocal**

*Comment* Least significant 32 bits of the 64 bit Virtual Local Time

*Comment* Most significant 32 bits of the 64 bit Virtual Local Time

*Description* Variables of this type store time stamps of the Virtual Local Time. The unit is nanoseconds.

<span id="page-181-3"></span>**[SWS\_StbM\_00482] Definition of ImplementationDataType StbM\_TimeStamp**

*Comment* 32 bit LSB of the 48 bits Seconds part of the time *Description* Variables of this type are used for expressing time stamps with a limited range including relative

182 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

time and absolute calendar time. The absolute time starts from 1970-01-01. 0 to 4.294.967.295 s

0 to 999999999ns [0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF

*Comment* Nanoseconds part of the time

c*[\(RS\\_TS\\_00035,](#page-26-2) [RS\\_TS\\_00016\)](#page-24-7)*

**TimeType** d

*Elements*

<span id="page-181-0"></span>**8.7.5.5 StbM\_VirtualLocalTimeType**

*Name* StbM\_VirtualLocalTimeType

<span id="page-181-1"></span>**8.7.5.6 StbM\_TimeStampShortType**

*Name* StbM\_TimeStampShortType

<span id="page-181-6"></span>nanoseconds

seconds

~ 136 years

*Type* uint32

*Type* uint32

FFFF] Bit 30 and 31 reserved, default: 0

*Kind* Structure

*Variation* –

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Available via* Rte\_StbM\_Type.h

<span id="page-181-5"></span><span id="page-181-4"></span>nanosecondsLo

nanosecondsHi

*Type* uint32

*Type* uint32

*Kind* Structure

*Variation* – *Available via* StbM.h

c*[\(RS\\_TS\\_00009\)](#page-23-6)*

**ShortType** d

*Elements*

<span id="page-182-2"></span>**[SWS\_StbM\_00241] Definition of ImplementationDataType StbM\_TimeStamp**

*Comment* 32 bit LSB of the 48 bits Seconds part of the time

*Comment* 16 bit MSB of the 48 bits Seconds part of the time

calendar time. The absolute time starts from 1970-01-01. 0 to 281474976710655s == 3257812230d [0xFFFF FFFF FFFF] 0 to 999999999ns [0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF FFFF] Bit 30 and 31 reserved, default: 0

*Description* Variables of this type are used for expressing time stamps including relative time and absolute

c*[\(RS\\_TS\\_00036\)](#page-26-3)* Note: Start of absolute time (1970-01-01) is according to [\[11,](#page-19-13) IEEE

<span id="page-182-3"></span>**[SWS\_StbM\_00242]**{OBSOLETE} **Definition of ImplementationDataType StbM\_**

802.1 AS], Annex C/C1 (refer to parameter "approximate epoch" for PTP)

*Type* [StbM\\_TimeBaseStatusType](#page-178-11) *Comment* Status of the Time Base

*Comment* Nanoseconds part of the time

*Comment* 48 bit Seconds part of the time

*Description* Variables of this type are used for expressing time stamps including relative time and absolute calendar time. The absolute time starts from 1970-01-01.

183 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* Nanoseconds part of the time

<span id="page-182-0"></span>**8.7.5.7 StbM\_TimeStampType**

*Name* StbM\_TimeStampType

<span id="page-182-5"></span>nanoseconds

seconds

secondsHi

<span id="page-182-1"></span>**8.7.5.8 StbM\_TimeStampExtendedType**

*Name* StbM\_TimeStampExtendedType (obsolete)

<span id="page-182-4"></span>timeBaseStatus

nanoseconds

seconds

*Type* uint32

*Type* uint64

**Tags:** atp.Status=obsolete

*Type* uint32

*Type* uint32

*Type* uint16

*Kind* Structure

*Variation* –

*Available via* Rte\_StbM\_Type.h

**TimeStampExtendedType** d

*Kind* Structure

*Variation* –

*Available via* Rte\_StbM\_Type.h

*Elements*

**Type** d

*Elements*

c*[\(RS\\_TS\\_00036\)](#page-26-3)* Note: Start of absolute time (1970-01-01) is according to [\[11,](#page-19-13) IEEE

<span id="page-183-2"></span>**[SWS\_StbM\_91013] Definition of ImplementationDataType StbM\_TimeTupleType**

*Comment* Virtual Local Time value of the Time Tuple

*Comment* Global Time part of the Time Tuple

*Description* Variables of this type are used for expressing time tuples, which include the global time (as

<span id="page-183-3"></span>**[SWS\_StbM\_91028] Definition of ImplementationDataType StbM\_TimeTripleType**

*Comment* Virtual Local Time value of the Time Triple

*Comment* Fallback Virtual Local Time value of the Time Triple

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Comment* Global Time part of the Time Triple

5

184 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Type* [StbM\\_TimeStampType](#page-182-5)

*Type* [StbM\\_TimeBaseStatusType](#page-178-11)

received from the Global Time Master or interpolated locally) and the virtual local time

802.1 AS], Annex C/C1 (refer to parameter "approximate epoch" for PTP)

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* [StbM\\_TimeStampType](#page-182-5)

*Type* [StbM\\_TimeBaseStatusType](#page-178-11)

*Comment* Status of the Time Base

<span id="page-183-0"></span>**8.7.5.9 StbM\_TimeTupleType**

*Name* StbM\_TimeTupleType

<span id="page-183-7"></span><span id="page-183-4"></span>virtualLocalTime

<span id="page-183-5"></span>globalTime

<span id="page-183-6"></span>timeBaseStatus

*Kind* Structure

*Variation* –

c*[\(RS\\_TS\\_00005\)](#page-23-4)*

d

*Elements*

*Available via* Rte\_StbM\_Type.h

<span id="page-183-1"></span>**8.7.5.10 StbM\_TimeTripleType**

*Name* StbM\_TimeTripleType

<span id="page-183-8"></span>virtualLocalTime

globalTime

timeBaseStatus

fallbackVirtualLocalTime

*Kind* Structure

d

*Elements*

2147483647)

4

<span id="page-184-2"></span>**[SWS\_StbM\_00300] Definition of ImplementationDataType StbM\_TimeDiffType** d

*Range* -2147483647..2147483647 – nanoseconds (-2147483647 ..

<span id="page-184-3"></span>**[SWS\_StbM\_00301] Definition of ImplementationDataType StbM\_RateDeviation**

*Range* -32000..32000 – parts per million (-32000..32000)

185 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Description* Variables of this type are used to express a rate deviation in ppm.

*Description* Variables of this type are used to express time differences / offsets as signed values in in

*Description* Variables of this type are used for expressing time triples, which include the global time (as

**Tags:** atp.Status=draft

received from the Global Time Master or interpolated locally), the virtual local time and fallback

*Comment* Status of the Time Base

virtual local time

*Variation* –

c*[\(RS\\_TS\\_00005\)](#page-23-4)*

*Available via* Rte\_StbM\_Type.h

<span id="page-184-0"></span>**8.7.5.11 StbM\_TimeDiffType**

*Name* StbM\_TimeDiffType

*Available via* Rte\_StbM\_Type.h

<span id="page-184-1"></span>**8.7.5.12 StbM\_RateDeviationType**

<span id="page-184-5"></span>*Name* StbM\_RateDeviationType

*Available via* Rte\_StbM\_Type.h

*Kind* Type *Derived from* sint16

*Variation* –

c*[\(RS\\_TS\\_00017\)](#page-24-0)*

<span id="page-184-4"></span>nanoseconds

*Kind* Type *Derived from* sint32

*Variation* –

c*[\(RS\\_TS\\_00010\)](#page-24-3)*

**Type** d

<span id="page-185-3"></span>**[SWS\_StbM\_91011] Definition of ImplementationDataType StbM\_CloneConfig**

<span id="page-185-9"></span>*Kind Name Mask Description*

bit DEFERRED\_COPY 0x01 True: copy of time information to

<span id="page-185-5"></span>bit IMMEDIATE\_TX 0x02 True: time information is

<span id="page-185-8"></span>bit APPLY\_RATE 0x04 True: Rate correction value of

<span id="page-185-0"></span>**8.7.5.13 StbM\_CloneConfigType**

*Name* StbM\_CloneConfigType

*Description* Bitfield to configure the cloning process.

Bit 3 .. 7 are always 0 (reserved for future usage).

<span id="page-185-2"></span>**[SWS\_StbM\_00243] Definition of ImplementationDataType StbM\_UserDataType** d

*Comment* User Data Length in bytes, value range: 0..3

5

186 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Kind* Bitfield *Derived from* uint8

*Variation* –

c*[\(RS\\_TS\\_00038\)](#page-27-6)*

*Elements*

*Available via* Rte\_StbM\_Type.h

<span id="page-185-1"></span>**8.7.5.14 StbM\_UserDataType**

*Name* StbM\_UserDataType

<span id="page-185-7"></span><span id="page-185-6"></span>userDataLength

userByte0

userByte1

userByte2

*Type* uint8

*Type* uint8 *Comment* User Byte 0

*Type* uint8 *Comment* User Byte 1

*Type* uint8

*Kind* Structure

**Type** d

*Elements*

AUTOSAR CP R23-11

<span id="page-185-4"></span>destination is deferred until Source Time base is updated next time by <bus>TSyn module False: time information copied immediately to Destination Time

transmitted on destination bus immediately after cloning False: time information is transmitted on destination bus only on next cyclic transmission after cloning

SOurce Time Base shall be applied to Destination Time Base

Base

4

<span id="page-186-2"></span>**[SWS\_StbM\_00288] Definition of ImplementationDataType StbM\_CustomerId**

<span id="page-186-3"></span>**[SWS\_StbM\_00331] Definition of ImplementationDataType StbM\_SyncRecordTa-**

187 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Range* 0..65535 – (0x00..0xFFFF)

*Comment* User Byte 2

*Description* Current user data of the Time Base

*Variation* –

**Type** d

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00014,](#page-24-2) [RS\\_TS\\_00015\)](#page-24-6)*

<span id="page-186-0"></span>**8.7.5.15 StbM\_CustomerIdType**

<span id="page-186-4"></span>*Name* StbM\_CustomerIdType

*Available via* Rte\_StbM\_Type.h

*Description* unique identifier of a notification customer

c*[\(RS\\_TS\\_00035,](#page-26-2) [RS\\_TS\\_00016,](#page-24-7) [RS\\_TS\\_00017\)](#page-24-0)*

<span id="page-186-1"></span>**8.7.5.16 StbM\_SyncRecordTableHeadType**

*Name* StbM\_SyncRecordTableHeadType

HWfrequency

HWprescaler

*Description* Synchronized Time Base Record Table Header

<span id="page-186-5"></span>SynchronizedTimeDomain *Type* uint8

*Type* uint32

*Type* uint32

*Comment* Time Domain 0..15

*Comment* HW Frequency in Hz

*Comment* Prescaler value

*Kind* Type *Derived from* uint16

*Variation* –

**bleHeadType** d

*Elements*

*Kind* Structure

*Variation* –

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Available via* Rte\_StbM\_Type.h

<span id="page-187-0"></span>**8.7.5.17 StbM\_SyncRecordTableBlockType**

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

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Available via* Rte\_StbM\_Type.h

**bleBlockType** d

*Elements*

*Kind* Structure

<span id="page-187-1"></span>**[SWS\_StbM\_00332] Definition of ImplementationDataType StbM\_SyncRecordTa-**

<span id="page-187-2"></span>Global Time Base

*Type* [StbM\\_TimeBaseStatusType](#page-178-11)

*Type* [StbM\\_RateDeviationType](#page-184-5)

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

188 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* Seconds of the Local Time Base directly after synchronization with the

*Comment* Nanoseconds of the Local Time Base directly after synchronization

*Comment* Time Base Status of the Local Time Base directly after synchronization

<span id="page-188-0"></span>**8.7.5.18 StbM\_OffsetRecordTableHeadType**

*Name* StbM\_OffsetRecordTableHeadType

<span id="page-188-4"></span>OffsetTimeDomain

*Description* Offset Time Base Record Table Header

<span id="page-188-1"></span>**8.7.5.19 StbM\_OffsetRecordTableBlockType**

*Name* StbM\_OffsetRecordTableBlockType

<span id="page-188-5"></span>GlbSeconds

GlbNanoSeconds

TimeBaseStatus

*Description* Offset Time Base Record Table Block

*Type* uint32

*Type* uint32

*Type* uint8

*Comment* Time Domain 16..31

**TableHeadType** d

*Elements*

*Kind* Structure

*Available via* Rte\_StbM\_Type.h

*Variation* –

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

**TableBlockType** d

*Elements*

*Kind* Structure

*Variation* –

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Available via* Rte\_StbM\_Type.h

<span id="page-188-2"></span>**[SWS\_StbM\_00333] Definition of ImplementationDataType StbM\_OffsetRecord**

<span id="page-188-3"></span>**[SWS\_StbM\_00334] Definition of ImplementationDataType StbM\_OffsetRecord**

*Comment* Seconds of the Offset Time Base

*Type* [StbM\\_TimeBaseStatusType](#page-178-11)

*Comment* Nanoseconds of the Offset Time Base

*Comment* Time Base Status of the Local Time Base directly after synchronization

with the Global Time Base

189 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-189-5"></span>0x00 not configured as System Wide Master

Master

0x01 configured as System Wide

<span id="page-189-2"></span>**[SWS\_StbM\_91001] Definition of ImplementationDataType StbM\_MasterConfig**

*Description* This type indicates if an ECU is configured for a system wide master for a given Time Base is

<span id="page-189-3"></span>**[SWS\_StbM\_00504] Definition of ImplementationDataType StbM\_EthTimeMaster**

*Comment* sequenceId of sent Ethernet frame

*Comment* sourcePortId of sending Ethernet port

*Comment* the preciseOriginTime as copied to the Follow\_Up frame

*Comment* the correctionField as copied to the Follow\_Up frame

190 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4) *Comment* Egress timestamp of Sync frame

*Type* [StbM\\_TimeStampShortType](#page-181-6)

*Description* Structure with detailed data for Time Validation of the Time Master on Ethernet *Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

<span id="page-189-0"></span>**8.7.5.20 StbM\_MasterConfigType**

*Name* StbM\_MasterConfigType

STBM\_SYSTEM\_WIDE\_ MASTER\_DISABLED

STBM\_SYSTEM\_WIDE\_ MASTER\_ENABLED

<span id="page-189-1"></span>**8.7.5.21 StbM\_EthTimeMasterMeasurementType**

*Name* StbM\_EthTimeMasterMeasurementType

<span id="page-189-4"></span>sequenceId

sourcePortId

syncEgressTimestamp

preciseOriginTimestamp

*Type* sint64

correctionField

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Type* uint16

*Type* [StbM\\_PortIdType](#page-177-6)

available or not.

*Kind* Type *Derived from* uint8

*Variation* –

**MeasurementType** d

*Elements*

*Kind* Structure

c*[\(RS\\_TS\\_00029\)](#page-25-0)*

*Available via* Rte\_StbM\_Type.h

**Type** d

*Range*

<span id="page-190-0"></span>**8.7.5.22 StbM\_FrTimeMasterMeasurementType**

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

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

*Type* uint16

**MeasurementType** d

*Elements*

*Kind* Structure

<span id="page-190-1"></span>**[SWS\_StbM\_00505] Definition of ImplementationDataType StbM\_FrTimeMaster**

*Comment* sequence counter of sent Sync frame

<span id="page-190-2"></span>value of the Time Base

*Comment* (future) time value of the Time Base in Global Time

message has been sent

*Comment* network segment id of the physical channel on which the Sync

*Comment* Value of current?Cycle upon transmission of the Sync message

*Comment* Value of Current?Macroticks upon transmission of the Sync message

*Comment* Retrieved reference Virtual Local Time used to calculate (future) time

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* [StbM\\_TimeStampShortType](#page-181-6)

*Comment* Duration of one Macrotick in ns

*Description* Structure with detailed data for Time Validation of the Time Master on Flexray *Variation* ({ecuc(FrTSyn/FrTSynGeneral/FrTSynTimeValidationSupport)} == True)

*Comment* Flexray cycle length in nanoseconds

191 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-191-0"></span>**8.7.5.23 StbM\_CanTimeMasterMeasurementType**

*Name* StbM\_CanTimeMasterMeasurementType

<span id="page-191-5"></span>sequenceCounter

syncEgressTimestamp

preciseOriginTimestamp

*Type* uint8

segmentId

<span id="page-191-1"></span>**8.7.5.24 StbM\_EthTimeSlaveMeasurementType**

*Name* StbM\_EthTimeSlaveMeasurementType

<span id="page-191-4"></span>sequenceId

sourcePortId

syncIngressTimestamp

preciseOriginTimestamp

*Type* uint16

*Type* [StbM\\_PortIdType](#page-177-6)

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

**MeasurementType** d

*Elements*

*Kind* Structure

*Type* uint16

**MeasurementType** d

*Elements*

*Kind* Structure

<span id="page-191-3"></span>**[SWS\_StbM\_00511] Definition of ImplementationDataType StbM\_CanTimeMaster**

*Comment* Sequence counter of sent CAN frame

*Comment* preciseOriginTimestamp as sent in the Follow up frame

message has been sent

<span id="page-191-2"></span>**[SWS\_StbM\_00506] Definition of ImplementationDataType StbM\_EthTimeSlave**

*Comment* Sequence Id of received Sync frame

*Comment* sourcePortId from received Sync frame

5

192 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* Ingress timestamp of Sync frame converted to Virtual Local Time

*Comment* preciseOriginTimestamp taken from the received Follow\_Up frame

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* [StbM\\_TimeStampShortType](#page-181-6)

*Comment* network segment id of the physical channel on which the Sync

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4) *Comment* Egress timestamp of Sync frame

*Type* [StbM\\_TimeStampShortType](#page-181-6)

*Description* Structure with detailed data for Time Validation of the Time Master on CAN *Variation* ({ecuc(CanTSyn/CanTSynGeneral/CanTSynTimeValidationSupport)} == True)

4

*Comment* SyncLocal Time Tuple (Virtual Local Time part)

*Comment* SyncLocal Time Tuple (Global Time part)

<span id="page-192-1"></span>**[SWS\_StbM\_00507] Definition of ImplementationDataType StbM\_FrTimeSlave**

*Comment* Sequence counter of received Sync frame

<span id="page-192-2"></span>value of the Time Base

*Comment* Timestamp contained in received Sync frame

of the Time Base

5

193 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* Retrieved reference Virtual Local Time used to calculate (future) time

*Comment* Value of currentCycle used to update the Time Slave's local instance

*Comment* Value of currentMacroticks used to update the Time Slave's local

instance of the Time Base

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* [StbM\\_TimeStampShortType](#page-181-6)

*Comment* correctionField taken from the received Follow\_Up frame

correctionField

pDelay

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

**MeasurementType** d

*Elements*

*Kind* Structure

*Type* sint64

*Type* uint32

referenceLocalTimestamp

referenceGlobalTimestamp

<span id="page-192-0"></span>**8.7.5.25 StbM\_FrTimeSlaveMeasurementType**

*Name* StbM\_FrTimeSlaveMeasurementType

sequenceCounter

syncIngressTimestamp

preciseOriginTimestampSec

*Type* uint8

*Type* uint16

currentCycle

currentMacroticks

FCNT

*Type* uint16

*Comment* Currently valid pDelay value

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* [StbM\\_TimeStampShortType](#page-181-6)

*Description* Structure with detailed data for Time Validation of the Time Slave on Ethernet *Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

4

*Comment* FCNT of received Sync frame

*Comment* Duration of one Macrotick in ns

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* [StbM\\_TimeStampShortType](#page-181-6)

*Description* Structure with detailed data for Time Validation of the Time Slave on Flexray *Variation* ({ecuc(FrTSyn/FrTSynGeneral/FrTSynTimeValidationSupport)} == True)

*Comment* Flexray cycle length in nanoseconds

*Comment* SyncLocal Time Tuple (Virtual Local Time part)

*Comment* network segment id of the physical channel on which the Sync message has been received

*Comment* SyncLocal Time Tuple (Global Time part)

<span id="page-193-1"></span>**[SWS\_StbM\_00510] Definition of ImplementationDataType StbM\_CanTimeSlave**

*Comment* sequence counter of received Sync frame

*Comment* SyncLocal Time Tuple (Virtual Local Time part) 5

194 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* preciseOriginTimestamp taken from the received Follow\_Up frame

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4) *Comment* Ingress timestamp of Sync frame

*Type* [StbM\\_TimeStampShortType](#page-181-6)

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* uint8

*Type* uint16

*Type* uint32

referenceLocalTimestamp

referenceGlobalTimestampSec

*Type* uint8

<span id="page-193-0"></span>**8.7.5.26 StbM\_CanTimeSlaveMeasurementType**

*Name* StbM\_CanTimeSlaveMeasurementType

<span id="page-193-2"></span>sequenceCounter

syncIngressTimestamp

preciseOriginTimestamp

referenceLocalTimestamp

*Type* uint16

macrotickDuration

cycleLength

segmentId

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

**MeasurementType** d

*Elements*

*Kind* Structure

4

*Comment* SyncLocal Time Tuple (Global Time part)

<span id="page-194-1"></span>**[SWS\_StbM\_00508] Definition of ImplementationDataType StbM\_PdelayInitiator**

*Comment* Sequence Id of sent Pdelay\_Req frame

*Comment* sourcePortId of sent Pdelay\_Req frame

*Comment* sourcePortId of received Pdelay\_Resp frame

*Comment* Egress timestamp of Pdelay\_Req in Virtual Local Time

*Comment* Ingress timestamp of Pdelay\_Resp in Virtual Local Time

received Pdelay\_Resp

5

195 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* Ingress timestamp of Pdelay\_Req in Global Time taken from the

*Comment* Egress timestamp of Pdelay\_Resp in Global Time taken from the received Pdelay\_Resp\_Follow\_Up

*Comment* network segment id of the physical channel on which the Sync message has been received

*Type* [StbM\\_TimeStampShortType](#page-181-6)

*Variation* ({ecuc(CanTSyn/CanTSynGeneral/CanTSynTimeValidationSupport)} == True)

referenceGlobalTimestamp

*Type* uint8

*Description* Structure with detailed timing data for the Time Slave on CAN

<span id="page-194-0"></span>**8.7.5.27 StbM\_PdelayInitiatorMeasurementType**

*Name* StbM\_PdelayInitiatorMeasurementType

<span id="page-194-2"></span>sequenceId

requestPortId

responsePortId

requestOriginTimestamp

responseReceiptTimestamp

requestReceiptTimestamp

responseOriginTimestamp

referenceLocalTimestamp

*Type* uint16

*Type* [StbM\\_PortIdType](#page-177-6)

*Type* [StbM\\_PortIdType](#page-177-6)

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* [StbM\\_TimeStampShortType](#page-181-6)

*Type* [StbM\\_TimeStampShortType](#page-181-6)

segmentId

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

**MeasurementType** d

*Elements*

*Kind* Structure

4

*Comment* Value of the Virtual Local Time of the reference Global Time Tuple

*Comment* Value of the local instance of the Global Time of the reference Global

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* [StbM\\_TimeStampShortType](#page-181-6)

*Comment* Currently valid Pdelay value

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

Time Tuple

<span id="page-195-1"></span>**[SWS\_StbM\_00509] Definition of ImplementationDataType StbM\_PdelayRespon-**

*Comment* sequenceId of received Pdelay\_Req frame

*Comment* sourcePortId of received Pdelay\_Req frame

*Comment* sourcePortId of sent Pdelay\_Resp frame

*Comment* Ingress timestamp of Pdelay\_Req converted to Virtual Local Time

*Comment* Egress timestamp of Pdelay\_Resp converted to Virtual Local Time

*Comment* Value of the Virtual Local Time of the reference Global Time Tuple

Timestamp into Global Time

5

196 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

used to convert requestReceiptTimestamp and responseOrigin

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* [StbM\\_VirtualLocalTimeType](#page-181-4)

*Type* [StbM\\_TimeStampShortType](#page-181-6)

referenceGlobalTimestamp

*Type* uint32

*Description* Structure with detailed timing data for the pDelay Initiator

<span id="page-195-0"></span>**8.7.5.28 StbM\_PdelayResponderMeasurementType**

*Type* uint16

*Type* [StbM\\_PortIdType](#page-177-6)

*Type* [StbM\\_PortIdType](#page-177-6)

*Name* StbM\_PdelayResponderMeasurementType

<span id="page-195-2"></span>sequenceId

requestPortId

responsePortId

requestReceiptTimestamp

responseOriginTimestamp

referenceLocalTimestamp

referenceGlobalTimestamp

pdelay

*Available via* Rte\_StbM\_Type.h

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

**derMeasurementType** d

*Kind* Structure

*Elements*

Time Tuple used to convert requestReceiptTimestamp and response

<span id="page-196-7"></span>0x01 Indicates Time Synchronization

0x03 Indicates Time Synchronization

on Ethernet

on CAN

on Flexray

4

<span id="page-196-2"></span>**[SWS\_StbM\_91009] Definition of ImplementationDataType StbM\_TimeSyncType**

<span id="page-196-3"></span>**[SWS\_StbM\_91010] Definition of ImplementationDataType StbM\_ProtocolParam**

*Comment* Indicates the underlying Time Sync module.

5

197 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

*Comment* The cumulative rate offset of the Time Master acc. to IEEE 802.1AS

*Type* [StbM\\_TimeSyncType](#page-196-7)

*Description* Structure with detailed timing data for the pDelay Responder

*Available via* Rte\_StbM\_Type.h

<span id="page-196-0"></span>**8.7.5.29 StbM\_TimeSyncType**

*Name* StbM\_TimeSyncType

<span id="page-196-5"></span>STBM\_TIMESYNC\_ ETHERNET

STBM\_TIMESYNC\_

*Description* Indicates the underlying Time Sync module

FLEXRAY

*Kind* Type *Derived from* uint8

*Variation* –

c*[\(RS\\_TS\\_20069\)](#page-27-5)*

*Available via* Rte\_StbM\_Type.h

<span id="page-196-1"></span>**8.7.5.30 StbM\_ProtocolParamType**

*Name* StbM\_ProtocolParamType

<span id="page-196-6"></span><span id="page-196-4"></span>protocolType

cumulativeScaledRateOffset *Type* sint32

*Type* uint16

gmTimeBaseIndicator

*Kind* Structure

c*[\(RS\\_TS\\_00034\)](#page-26-0)*

d

*Range*

**Type** d

*Elements*

*Variation* ({ecuc(EthTSyn/EthTSynGeneral/EthTSynTimeValidationSupport)} == True)

*Comment* Value of the local instance of the Global Time of the reference Global

STBM\_TIMESYNC\_CAN 0x02 Indicates Time Synchronization

OriginTimestamp into Global Time

4

IEEE 802.1AS

802.1AS

IEEE 802.1AS *Description* This structure defines TimeSync protocol specific parameters relevant for the individual TimeSync modules (only EthTSyn specific parameters are known so far)

<span id="page-197-1"></span>**[SWS\_StbM\_91021]**{DRAFT} **Definition of ImplementationDataType StbM\_Fresh-**

*Description* An Array that has as many elements as the max value of the Freshness Value has in bytes.

*Variation* (ecuc(StbM/StbMFreshnessValueInformation/StbMQueryFreshnessValue) == SERVICE)

198 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

lastGmPhaseChange

*Type* sint32

scaledLastGmFreqChange *Type* uint32

*Variation* –

c*[\(RS\\_TS\\_20069\)](#page-27-5)*

**nessArrayType** d

c*[\(RS\\_TS\\_00039\)](#page-27-7)*

*Available via* Rte\_StbM\_Type.h

<span id="page-197-0"></span>**8.7.5.31 StbM\_FreshnessArrayType**

*Name* StbM\_FreshnessArrayType (draft)

*Available via* Rte\_StbM\_Type.h

*Kind* Array *Element type* uint8 *Size* STBM\_MAX\_FRESHNESS\_VALUE\_SIZE Elements Elements

<span id="page-197-2"></span>**Tags:** atp.Status=draft

*Comment* The time base indicator of the current Global Time Master acc. to

*Comment* The phase change of the current Global Time Master acc. to IEEE

*Comment* The scaled last frequency change of the Global Time Master acc. to

«module» StbM

The sequence diagrams in this chapter show the basic operations of the Synchronized

Please note that the sequence diagrams are an extension for illustrational purposes to

StbM\_Init()

**Figure 9.1: StbM Initialization**

199 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

StbM\_Init()

<span id="page-198-0"></span>**9 Sequence diagrams**

ease understanding of the specification.

«module» EcuM

<span id="page-198-1"></span>**9.1 StbM Initialization**

Time-Base Manager.

<span id="page-199-0"></span>**9.2 Immediate Time Synchronisation**

**Figure 9.2: Immediate time synchronization sequence - Part 1**

200 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Figure 9.3: Immediate time synchronization sequence - Part 2**

201 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

«module» Os

<span id="page-201-0"></span>**9.3 Explicit synchronization of OS ScheduleTable**

[ScheduleStatus == SCHEDULETABLE\_WAITING or SCHEDULETABLE\_RUNNING or SCHEDULETABLE\_RUNNING\_AND\_SYNCHRONOUS]

**Figure 9.4: Explicit synchronization of OS Schedule Table**

202 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

GetScheduleTableStatus(StatusType, ScheduleTableType, ScheduleTableStatusRefType\*)

SyncScheduleTable() SyncScheduleTable(ScheduleTableType, GlobalTimeTickType)

«module» StbM

BSW Task (OS task or cyclic call)

alt

[else]

StbM\_MainFunction()

StbM\_MainFunction()

<span id="page-202-0"></span>**9.4 Rx Time Tuple Processing Sequence**

<span id="page-202-1"></span>**Figure 9.5: Sequence step 1: Derive SyncLocal Time Tuple**

203 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-203-0"></span>**Figure 9.6: Sequence step 2: Calculate Updated Rx Time Tuple**

<span id="page-203-1"></span>**Figure 9.7: Sequence step 3: Calculate Offset Correction und update Main Time Tuple**

204 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Figure 9.8: Sequence step 4 - Apply rate correction to Disciplined HW Clock**

205 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Figure 9.9: Sequence step 5 - Get Current Time Tuple by Application**

206 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-206-0"></span>**10 Configuration specification**

specification to guarantee comprehension.

<span id="page-206-1"></span>**10.1 How to read this chapter**

**SWS Item [ECUC\_StbM\_00065]**

**Supported Config Variants** VARIANT-PRE-COMPILE

<span id="page-206-4"></span>**Module Name** StbM

**Post-Build Variant Support** true

StbM.

SWS BSW General].

[specification"](#page-116-0).

<span id="page-206-3"></span>**10.2.1 StbM**

time.

tainers) and the parameters of the module StbM.

<span id="page-206-2"></span>**10.2 Containers and configuration parameters**

lectable configuration sets), but not post-build loadable configuration.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-206-1) ["How to read this chapter"](#page-206-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave chapter [10.1](#page-206-1) ["How to read this chapter"](#page-206-1) in the

Chapter [10.2](#page-206-2) ["Containers and configuration parameters"](#page-206-2) specifies the structure (con-

Chapter [10.4](#page-246-0) ["Published Information"](#page-246-0) specifies published information of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[4,](#page-19-6)

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe chapter [7](#page-30-0) ["Functional specification"](#page-30-0) and chapter [8](#page-116-0) ["API](#page-116-0)

The module supports different post-build variants (previously known as post-build se-

The configuration tool must check the consistency of the configuration at configuration

**Description** Configuration of the Synchronized Time-base Manager (StbM) module.

207 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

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

[StbMFreshnessValueInformation](#page-240-3) 1 Container with the Freshness Value configurations

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTriggeredCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

StbMGeneral: EcucParamConfContainerDef

StbMFreshnessValueInformation: EcucParamConfContainerDef

**Figure 10.1**

208 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[StbMGeneral](#page-208-3) 1 This container holds the general parameters of the Synchronized

[StbMSynchronizedTimeBase](#page-211-2) 1..\* Synchronized time.base collects the information about a specific

[StbMTriggeredCustomer](#page-238-1) 0..\* The triggered customer is directly triggered by the Synchronized

**Tags:** atp.Status=draft

Time-base Manager

time-base provider within the system.

(global) definition of time and passage of time.

<span id="page-208-0"></span>**10.2.2 StbMGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [StbMGeneral](#page-208-3)

**Scope / Dependency** scope: local

**Parent Container** [StbMGeneral](#page-208-3)

**Multiplicity** 1

**SWS Item [ECUC\_StbM\_00027] Parameter Name** StbMMainFunctionPeriod

**Type** EcucFloatParamDef

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00002]**

**SWS Item [ECUC\_StbM\_00012] Parameter Name** StbMDevErrorDetect **Parent Container** [StbMGeneral](#page-208-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_StbM\_00032]** (Obsolete) **Parameter Name** StbMGetCurrentTimeExtendedAvailable

**Description** This container holds the general parameters of the Synchronized Time-base Manager

<span id="page-208-3"></span><span id="page-208-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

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

<span id="page-208-1"></span>5

209 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Description** Schedule period of the main function StbM\_MainFunction. Unit: [s].

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Container Name** StbMGeneral **Parent Container** [StbM](#page-206-4)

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

210 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

information API activated False: version information API deactivated.

<span id="page-209-0"></span>timebases for Global Time precision measurement purpose.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-209-1"></span>Customers for which the corresponding Customer Timer is running [unit: seconds].

**Pre-compile time** X All Variants

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [StbMGeneral](#page-208-3)

**Scope / Dependency** scope: local

**Parent Container** [StbMGeneral](#page-208-3)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_StbM\_00013] Parameter Name** StbMVersionInfoApi **Parent Container** [StbMGeneral](#page-208-3)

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

<span id="page-210-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents an optional sub-container in case any Time Notification Customer is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

211 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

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

**SWS Item [ECUC\_StbM\_00039] Parameter Name** StbMGptTimerRef **Parent Container** [StbMGeneral](#page-208-3)

<span id="page-210-0"></span>configured.

**Type** Symbolic name reference to GptChannelConfiguration

second.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00069] Parameter Name** StbMEcucPartitionRef **Parent Container** [StbMGeneral](#page-208-3)

**Type** Reference to EcucPartition

**Value Configuration Class**

<span id="page-211-0"></span>**10.2.3 StbMSynchronizedTimeBase**

**Parent Container** [StbM](#page-206-4)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 1 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Range** 1 .. 65535

**SWS Item [ECUC\_StbM\_00037] Parameter Name** StbMClearTimeleapCount **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00003] Container Name** StbMSynchronizedTimeBase

**SWS Item [ECUC\_StbM\_00066]**

**Type** EcucBooleanParamDef

**Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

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

212 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Description** For postbuild variant of the StbM this parameter has to be set to true for a Global Time

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-211-1"></span>time difference to the previous value has to remain below StbMTimeLeapPast Threshold/StbMTimeLeapFutureThreshold until the TIMELEAP\_PAST/TIMELEAP\_

FUTURE bit within timeBaseStatus of the Time Base is cleared.

<span id="page-211-3"></span>Master that may act as a system-wide source of time. Otherwise no corresponding

The Global Time Master functionality behind the service ports/interfaces has to be enabled/disabled separately via parameter StbMIsSystemWideGlobalTimeMaster.

**Pre-compile time** X All Variants

<span id="page-211-2"></span>within the system.

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

<span id="page-212-1"></span>**Post-build time** –

**Description** Time interval to calculate the "backup" time to be stored in NvM [unit: seconds].

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-212-0"></span>**Post-build time** –

**Description** This parameter shall be set to true for a Global Time Master that acts as a system-wide source of time information with respect to Global Time.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This represents the maximum allowed difference between local time and fallback time

<span id="page-212-2"></span>5

213 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

of the time base [unit: seconds].

**Tags:** atp.Status=draft

It is possible that several Global Time Masters exist that have set this parameter set to true because the Global Time Masters exist once per Global Time Domain and one ECU may own several Global Time Domains on different buses it is connected to.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00086] Parameter Name** StbMCyclicBackupInterval **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Type** EcucFloatParamDef

**Range** ]0 .. 65535]

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00036]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_StbM\_00088]**

**Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Parameter Name** StbMMaxProgressionMismatchThreshold

**Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Parameter Name** StbMIsSystemWideGlobalTimeMaster

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-213-4"></span>–

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The parameter defines what type of interface shall be used to notify a customer of a

<span id="page-213-3"></span>CALLBACK –

NO\_NOTIFICATION –

<span id="page-213-1"></span>SR\_INTERFACE –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Name of the customer specific status notification callback function, which shall be called, if a non-masked status event occurs.

5

214 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_StbM\_00046]**

**Type** EcucFunctionNameDef

**Parameter Name** StbMStatusNotificationCallback **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_StbM\_00068] Parameter Name** StbMNotificationInterface **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Type** EcucEnumerationParamDef

<span id="page-213-0"></span>status event.

<span id="page-213-2"></span>INTERFACE

CALLBACK\_AND\_SR\_

**Type** EcucFloatParamDef

4

**Pre-compile time** X All Variants

dependency: StbMStatusNotificationCallback shall be available, if and only if Stb MNotificationInterface is set to either CALLBACK or CALLBACK\_AND\_SR\_

events for which the event notification callback function shall be called.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Description** The parameter defines the initial value for NotificationMask mask, which defines the

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-214-0"></span>**Post-build time** –

**Description** This allows for specifying that the Time Base shall be stored in the NvRam.

<span id="page-214-1"></span>STORAGE –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

215 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-214-2"></span>INTERFACE.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00031]**

**Parameter Name** StbMStoreTimebaseNonVolatile **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Type** EcucEnumerationParamDef

**Range** NO\_STORAGE –

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00045] Parameter Name** StbMStatusNotificationMask **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

• 0 .. 127: Synchronized Time Bases, Offset Time Bases and Pure Local Time Bases

<span id="page-215-1"></span>**Tags:** atp.Status=draft

<span id="page-215-3"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**SWS Item [ECUC\_StbM\_00021]**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Range** ]0 .. INF[ **Default value** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00028] Parameter Name** StbMSyncLossTimeout **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Range**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00100]**

**Parameter Name** StbMSynchronizedTimeBaseType **Parent Container** [StbMSynchronizedTimeBase](#page-211-2) **Description** Definition of the type of a Time Base.

**Type** EcucEnumerationParamDef

**Default value** [TBTYPE\\_SYNCHRONIZED](#page-215-3)

**Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Parameter Name** StbMSynchronizedTimeBaseIdentifier

<span id="page-215-0"></span>Range:

**Description** Identification of a Synchronized Time Base via a unique identifier.

• 128 .. 65535: Reserved

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-215-4"></span>TBTYPE\_OFFSET Offset Time Base.

TBTYPE\_PURELOCAL Pure Local Time Base.

TBTYPE\_SYNCHRONIZED Synchronized Time Base.

**Pre-compile time** X All Variants

**Link time** –

<span id="page-215-2"></span>**Post-build time** –

**Description** This attribute describes the timeout for the situation that the time synchronization gets lost in the scope of the time domain. Unit: seconds

5

216 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

4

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

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

217 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-216-0"></span>Global Time Base value and the current Local Time Base value [unit: seconds].

<span id="page-216-1"></span>Time Base value and a newly received Global Time Base value [unit: seconds].

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00042] Parameter Name** StbMTimeLeapPastThreshold **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Type** EcucFloatParamDef

**SWS Item [ECUC\_StbM\_00041]**

**Type** EcucFloatParamDef

**Parameter Name** StbMTimeLeapFutureThreshold **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-217-0"></span>on. This reference makes the containing StbMSynchronizedTimeBase an Offset

<span id="page-217-1"></span>makes the referenced Time Base the source Time Base for cloning and the current

disciplined hardware clock of this Synchronized Time Base.

which is notified is informed about the occurance of a Time-base

**SWS Item [ECUC\_StbM\_00030] Parameter Name** StbMOffsetTimeBase **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_StbM\_00074] Parameter Name** StbMSourceTimeBase **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

Time-Base.

**Type** Reference to [StbMSynchronizedTimeBase](#page-211-2)

**Type** Reference to [StbMSynchronizedTimeBase](#page-211-2)

**Container Name Multiplicity Scope / Dependency**

**Description** This is the reference to the Synchronized Time-Base this Offset Time-Base is based

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This is a reference to a Time Base, which the current Time Base is cloned from. This

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

related event. 5

Time Base for fallback time feature.

Time the destination Time Base for cloning.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[StbMDisciplinedClock](#page-227-1) 0..1 This container holds parameters relevant for the adjustable/

[StbMFallbackTimeClock](#page-228-1) 0..1 References the hardware reference clock of this Synchronized

[StbMLocalTimeClock](#page-224-2) 0..1 References the hardware reference clock of this Synchronized Time Base. [StbMNotificationCustomer](#page-237-1) 0..\* This container holds the configuration of a notification customer,

218 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

NO\_STORAGE: EcucEnumerationLiteralDef

STORAGE: EcucEnumerationLiteralDef

TBTYPE\_SYNCHRONIZED: EcucEnumerationLiteralDef

TBTYPE\_OFFSET: EcucEnumerationLiteralDef

TBTYPE\_PURELOCAL: EcucEnumerationLiteralDef

4

correction of a Time Base.

**Tags:** atp.Status=draft

precision measurement of a Time Base.

+literal

+literal

+literal

+literal

+literal

[StbMTimeCorrection](#page-219-3) 0..1 Collects the information relevant for the rate- and offset

[StbMTimeRecording](#page-230-1) 0..1 Collects the information relevant for configuration of the

StbMSynchronizedTimeBaseIdentifier: EcucIntegerParamDef

StbMSynchronizedTimeBaseType: EcucEnumerationParamDef defaultValue = TBTYPE\_SYNCHRONIZED

StbMStoreTimebaseNonVolatile: EcucEnumerationParamDef

StbMSyncLossTimeout: EcucFloatParamDef

StbMTimeLeapFutureThreshold: EcucFloatParamDef

StbMOffsetTimeBase: EcucReferenceDef

StbMSourceTimeBase: EcucReferenceDef

StbMStatusNotificationCallback: EcucFunctionNameDef

**Figure 10.2**

219 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

min = 0 max = 65535 symbolicNameValue = true

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+parameter

+destination

+destination +reference

+parameter

[StbMTimeValidation](#page-233-1) 0..1 Container with Time Validation configuration for Time Base. [StbMTimeValidationThresholds](#page-234-2) 0..1 Container with Time Validation threshold configuration for Time Base.

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R23-11

StbMIsSystemWideGlobalTimeMaster: EcucBooleanParamDef

> StbMCyclicBackupInterval: EcucFloatParamDef

StbMAllowSystemWideGlobalTimeMaster: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

> StbMStatusNotificationMask: EcucIntegerParamDef

min = 0 max = 4294967295 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0.0 max = 65535.0 lowerMultiplicity = 0 upperMultiplicity = 1

StbMTimeLeapPastThreshold: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-219-0"></span>**10.2.4 StbMTimeCorrection**

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Range** 0 .. 32000

**SWS Item [ECUC\_StbM\_00044]**

**Parent Container** [StbMTimeCorrection](#page-219-3)

**Type** EcucIntegerParamDef

**Parameter Name** StbMMasterRateDeviationMax

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00048] Container Name** StbMTimeCorrection **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**SWS Item [ECUC\_StbM\_00043]**

**Parent Container** [StbMTimeCorrection](#page-219-3)

**Type** EcucBooleanParamDef

**Parameter Name** StbMAllowMasterRateCorrection

**Description** Collects the information relevant for the rate- and offset correction of a Time Base.

**Link time** –

**Post-build time** –

<span id="page-219-1"></span>StbM\_SetRateCorrection():

**Description** This attribute describes whether the rate correction value of a Time Base can be set by

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-219-2"></span>**Post-build time** –

**Description** This attribute describes the maximum allowed absolute value of the rate deviation value to be set by StbM\_SetRateCorrection() [unit: ppm].

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

5

220 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Value Configuration Class Pre-compile time** X All Variants

• false: the rate correction value can not be set by StbM\_SetRateCorrection() • true: the rate correction value can be set by StbM\_SetRateCorrection()

<span id="page-219-3"></span>**Pre-compile time** X All Variants

<span id="page-220-0"></span>4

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

<span id="page-220-1"></span>5

221 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-220-2"></span>linear reduction over a defined timespan. Values equal- and greater than this value will be corrected by immediately setting the correct time- and rate in form of a jump [unit:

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

**Parent Container** [StbMTimeCorrection](#page-219-3)

**Parameter Name** StbMRateCorrectionMeasurementDuration

**SWS Item [ECUC\_StbM\_00056]**

**Parent Container** [StbMTimeCorrection](#page-219-3)

**Type** EcucFloatParamDef

**Parameter Name** StbMOffsetCorrectionJumpThreshold

seconds].

**SWS Item [ECUC\_StbM\_00057]**

**Parent Container** [StbMTimeCorrection](#page-219-3)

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

<span id="page-221-0"></span>**Post-build time** –

**Description** Number of simultaneous rate measurements to determine the current rate deviation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Threshold for rate correction calculation to determine whether the absolute value of the

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

5

222 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-221-1"></span>calculated rate deviation exceeds the accepted range. A value of 0 deactivates the

**Type** EcucFloatParamDef

**Range** [0 .. INF[ **Default value** 1 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 1 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Range** 0 .. 32000

**SWS Item [ECUC\_StbM\_00099]**

**Parent Container** [StbMTimeCorrection](#page-219-3)

**Type** EcucIntegerParamDef

**Parameter Name** StbMRateCorrectionThreshold

check.

**SWS Item [ECUC\_StbM\_00055]**

**Parent Container** [StbMTimeCorrection](#page-219-3)

**Type** EcucIntegerParamDef

**Parameter Name** StbMRateCorrectionsPerMeasurementDuration

**Multiplicity Configuration Class**

**Value Configuration Class**

• EthTSynGlobalTimeDomain: EthTSyn provides a rate, which is calculated based on

• StbMSynchronizedTimeBase: StbM itself does a rate measurement

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-222-0"></span>4

**Post-build time** –

the IEEE neighborRateRatio

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

223 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_StbM\_00101] Parameter Name** StbMRateSource **Parent Container** [StbMTimeCorrection](#page-219-3)

**Description** Selects which module provides the rate:

**Type** Reference to EthTSynGlobalTimeDomain

StbMRateCorrectionMeasurementDuration: EcucFloatParamDef

StbMRateCorrectionsPerMeasurementDuration: EcucIntegerParamDef

> StbMOffsetCorrectionJumpThreshold: EcucFloatParamDef

StbMOffsetCorrectionAdaptionInterval: EcucFloatParamDef

StbMAllowMasterRateCorrection: EcucBooleanParamDef

StbMMasterRateDeviationMax: EcucIntegerParamDef

StbMRateSource: EcucReferenceDef

**Figure 10.3**

224 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

StbMRateCorrectionThreshold: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = INF defaultValue = 1.0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 65535 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

min = 0 max = 32000 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 32000 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTimeCorrection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R23-11

EthTSynGlobalTimeDomain: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

+destination

<span id="page-224-0"></span>**10.2.5 StbMLocalTimeClock**

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00053] Parameter Name** StbMLocalTimeHardware **Parent Container** [StbMLocalTimeClock](#page-224-2)

**Description** Reference to the local time hardware.

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00052] Parameter Name** StbMClockPrescaler **Parent Container** [StbMLocalTimeClock](#page-224-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00047] Container Name** StbMLocalTimeClock **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**SWS Item [ECUC\_StbM\_00051] Parameter Name** StbMClockFrequency **Parent Container** [StbMLocalTimeClock](#page-224-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** References the hardware reference clock of this Synchronized Time Base.

**Link time** –

<span id="page-224-4"></span>**Post-build time** –

**Description** Represents the frequency [Hz] of the HW reference clock used by the StbM.

**Link time** –

**Post-build time** –

**Description** Represents the prescaler to calculate the resulting frequency of the HW reference

**Link time** –

**Post-build time** –

<span id="page-224-1"></span>5

225 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-224-3"></span>clock used by the StbM.

<span id="page-224-2"></span>**Pre-compile time** X All Variants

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

226 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

StbMClockFrequency: EcucIntegerParamDef

StbMClockPrescaler: EcucIntegerParamDef

StbMLocalTimeHardware: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.4**

227 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMLocalTimeClock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R23-11

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+destination

+destination

+reference

+destination

+reference

+reference

StbMLocalTimeClock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-227-1"></span>**Figure 10.5**

**Description** This container holds parameters relevant for the adjustable/disciplined hardware clock

**Pre-compile time** X All Variants

of this Synchronized Time Base.

**Link time** –

**Post-build time** –

<span id="page-227-2"></span>5

228 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Tags:** atp.Status=draft

**Description** Reference to the adjustable/disciplined hardware clock. **Tags:** atp.Status=draft

+subContainer

**SWS Item [ECUC\_StbM\_00103] Container Name** StbMDisciplinedClock **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**SWS Item [ECUC\_StbM\_00102]**

**Parent Container** [StbMDisciplinedClock](#page-227-1)

**Parameter Name** StbMDisciplinedClockHardwareRef

**Type** Reference to EthTSynGlobalTimeDomain

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Configuration Parameters**

+subContainer

+subContainer

StbMTimeCorrection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

StbMDisciplinedClock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-227-0"></span>**10.2.6 StbMDisciplinedClock**

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R23-11

StbMRateSource: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

StbMDisciplinedClockHardwareRef: EcucReferenceDef

+destination

EthTSynGlobalTimeDomain: EcucParamConfContainerDef

+destination

(from EthTSyn)

lowerMultiplicity = 1 upperMultiplicity = \*

StbMLocalTimeHardware: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

4

**Description** References the hardware reference clock of this Synchronized Time Base for fallback

**Link time** –

**Post-build time** –

**Description** Represents the frequency [Hz] of the HW reference clock used by the StbM.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-228-2"></span>5

229 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-228-0"></span>**10.2.7 StbMFallbackTimeClock**

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00092]**

**Parent Container** [StbMFallbackTimeClock](#page-228-1)

**Parameter Name** StbMFallbackTimeClockPrescaler

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00089] Container Name** StbMFallbackTimeClock **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**SWS Item [ECUC\_StbM\_00091]**

**Parent Container** [StbMFallbackTimeClock](#page-228-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parameter Name** StbMFallbackTimeClockFrequency

<span id="page-228-1"></span>time feature.

**Tags:** atp.Status=draft

<span id="page-228-3"></span>**Tags:** atp.Status=draft

**Value Configuration Class**

**No Included Containers**

4 **Description** Represents the prescaler to calculate the resulting frequency of the HW reference

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Type** Choice reference to [ CanTSynGlobalTimeDomain, EthTSynGlobalTimeDomain, Gpt

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ChannelConfiguration, OsCounter ]

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

230 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

clock used by the StbM. **Tags:** atp.Status=draft

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_StbM\_00093] Parameter Name** StbMFallbackTimeHardware **Parent Container** [StbMFallbackTimeClock](#page-228-1)

**Description** Reference to the local time hardware.

<span id="page-229-0"></span>**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

StbMFallbackTimeClockFrequency: EcucIntegerParamDef

StbMFallbackTimeClockPrescaler: EcucIntegerParamDef

StbMFallbackTimeHardware: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.6**

**Description** Collects the information relevant for configuration of the precision measurement of a

5

231 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Link time** –

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

StbMFallbackTimeClock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-230-0"></span>**10.2.8 StbMTimeRecording**

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_StbM\_00049] Container Name** StbMTimeRecording

**Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

<span id="page-230-1"></span>Time Base.

**Multiplicity Configuration Class Pre-compile time** X All Variants

AUTOSAR CP R23-11

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from CanTSyn)

OsCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from OS) GptChannelConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from GPT) EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from EthTSyn)

+destination

+destination

+destination

+destination

<span id="page-231-2"></span>4

measurement data for a Offset Time Base are available.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

measurement data for a Synchronized Time Base are available.

**Post-build time** –

**Description** Name of the customer specific callback function, which shall be called, if a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Represents the number of Blocks used for queing time measurement events for the

<span id="page-231-0"></span>Offset Time Base Record Table.

**Link time** –

**Post-build time** –

**Description** Name of the customer specific callback function, which shall be called, if a

<span id="page-231-1"></span>5

232 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00061]**

**Parent Container** [StbMTimeRecording](#page-230-1)

**Type** EcucFunctionNameDef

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

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_StbM\_00060]**

**Parent Container** [StbMTimeRecording](#page-230-1)

**Type** EcucFunctionNameDef

**Parameter Name** StbMSyncTimeRecordBlockCallback

**SWS Item [ECUC\_StbM\_00059]**

**Parent Container** [StbMTimeRecording](#page-230-1)

**Type** EcucIntegerParamDef

**Parameter Name** StbMOffsetTimeRecordTableBlockCount

**Value Configuration Class**

**Parameter Name** StbMOffsetTimeRecordBlockCallback

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-232-0"></span>**Post-build time** –

**Description** Represents the number of Blocks used for queing time measurement events for the Synchronized Time Base Record Table.

**Link time** –

**Post-build time** –

233 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00058]**

**Parent Container** [StbMTimeRecording](#page-230-1)

**Type** EcucIntegerParamDef

**Parameter Name** StbMSyncTimeRecordTableBlockCount

**Multiplicity Configuration Class**

**Value Configuration Class**

StbMSyncTimeRecordTableBlockCount: EcucIntegerParamDef

StbMOffsetTimeRecordTableBlockCount: EcucIntegerParamDef

StbMSyncTimeRecordBlockCallback: EcucFunctionNameDef

StbMOffsetTimeRecordBlockCallback: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

**Figure 10.7**

<span id="page-233-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-233-2"></span>5

234 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

min = 0 max = 65535

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTimeRecording: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-233-0"></span>**10.2.9 StbMTimeValidation**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Range** 0 .. 65535

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00072] Container Name** StbMTimeValidation

**SWS Item [ECUC\_StbM\_00073]**

**Parent Container** [StbMTimeValidation](#page-233-1)

**Type** EcucIntegerParamDef

**Parameter Name** StbMTimeValidationRecordTableBlockCount

**Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Description** Container with Time Validation configuration for Time Base.

**Description** Size of record table for Time Validation (number of blocks).

StbMTimeValidationRecordTableBlockCount: EcucIntegerParamDef

4

**Link time** –

**Post-build time** –

+parameter

**Description** Container with Time Validation threshold configuration for Time Base.

**Link time** –

**Post-build time** –

**Description** This represents the maximum allowed threshold of the Pdelay value of the time base

5

235 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Tags:** atp.Status=draft

<span id="page-234-1"></span>[unit: seconds].

<span id="page-234-2"></span>**Figure 10.8**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

min = 0 max = 65535

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

+subContainer

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMTimeValidation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-234-0"></span>**10.2.10 StbMTimeValidationThresholds**

**SWS Item [ECUC\_StbM\_00090]**

**SWS Item [ECUC\_StbM\_00097]**

**Type** EcucFloatParamDef

**Parameter Name** StbMPdelayValidationThreshold **Parent Container** [StbMTimeValidationThresholds](#page-234-2)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** StbMTimeValidationThresholds **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**Value Configuration Class**

**No Included Containers**

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-235-0"></span>**Post-build time** –

**Description** This represents the maximum allowed threshold for rate jitter.

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00096] Parameter Name** StbMRateWanderThreshold **Parent Container** [StbMTimeValidationThresholds](#page-234-2)

**SWS Item [ECUC\_StbM\_00098]**

**Type** EcucIntegerParamDef

**Parameter Name** StbMRateWanderIntervalWindow **Parent Container** [StbMTimeValidationThresholds](#page-234-2)

**SWS Item [ECUC\_StbM\_00095] Parameter Name** StbMRateJitterThreshold **Parent Container** [StbMTimeValidationThresholds](#page-234-2)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-235-1"></span>**Post-build time** –

**Description** This represents the window to take sample for calculation of rate wander.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-235-2"></span>5

236 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

StbMRateWanderIntervalWindow: EcucIntegerParamDef

StbMPdelayValidationThreshold: EcucFloatParamDef

StbMRateWanderThreshold: EcucFloatParamDef

StbMRateJitterThreshold: EcucFloatParamDef

> min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

**Figure 10.9**

237 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

+parameter

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the maximum allowed threshold for rate wander.

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

StbMTimeValidationThresholds: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Type** EcucFloatParamDef

<span id="page-237-0"></span>**10.2.11 StbMNotificationCustomer**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_StbM\_00064] Parameter Name** StbMTimeNotificationCallback **Parent Container** [StbMNotificationCustomer](#page-237-1)

**Type** EcucFunctionNameDef

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00050] Container Name** StbMNotificationCustomer **Parent Container** [StbMSynchronizedTimeBase](#page-211-2)

**SWS Item [ECUC\_StbM\_00062] Parameter Name** StbMNotificationCustomerId **Parent Container** [StbMNotificationCustomer](#page-237-1)

**Description** Identification of a event notification customer.

**Description** This container holds the configuration of a notification customer, which is notified is

**Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-237-2"></span>**Post-build time** –

**Link time** –

**Post-build time** –

238 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Description** Name of the customer specific notification callback function, which shall be called, if the time previously set by the customer is reached.

**Pre-compile time** X All Variants

<span id="page-237-1"></span>informed about the occurance of a Time-base related event.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

StbMNotificationCustomerId: EcucIntegerParamDef

symbolicNameValue = true

StbMTimeNotificationCallback: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-238-1"></span>by getting synchronized with the current (global) definition of time and passage of time.

min = 0 max = 65535

+parameter

**Figure 10.10**

**Description** The triggered customer is directly triggered by the Synchronized Time-base Manager

**Link time** –

<span id="page-238-2"></span>**Post-build time** –

**Description** The triggering period of the triggered customer, called by the StbM\_MainFunction. The period is documented in microseconds.

**Link time** –

**Post-build time** –

239 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

+parameter

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

StbMNotificationCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-238-0"></span>**10.2.12 StbMTriggeredCustomer**

**Parent Container** [StbM](#page-206-4)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00004] Container Name** StbMTriggeredCustomer

**SWS Item [ECUC\_StbM\_00020]**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parameter Name** StbMTriggeredCustomerPeriod **Parent Container** [StbMTriggeredCustomer](#page-238-1)

**SWS Item [ECUC\_StbM\_00007] Parameter Name** StbMOSScheduleTableRef **Parent Container** [StbMTriggeredCustomer](#page-238-1)

**Type** Reference to OsScheduleTable

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

StbMTriggeredCustomer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_StbM\_00010]**

**Parent Container** [StbMTriggeredCustomer](#page-238-1)

**Parameter Name** StbMSynchronizedTimeBaseRef

**Type** Reference to [StbMSynchronizedTimeBase](#page-211-2)

**Description** Mandatory reference to synchronized OS ScheduleTable, which will be explicitly

**Link time** –

<span id="page-239-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

StbMOSScheduleTableRef: EcucReferenceDef

StbMSynchronizedTimeBaseRef: EcucReferenceDef

+reference +destination

StbMTriggeredCustomerPeriod: EcucIntegerParamDef

**Figure 10.11**

240 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

min = 0 max = 4294967295

+parameter

+reference

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-239-0"></span>synchronized by the StbM.

**Description** Mandatory reference to the required synchronized time-base.

AUTOSAR CP R23-11

OsScheduleTable: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-240-0"></span>**10.2.13 StbMFreshnessValueInformation**

**Container Name** StbMFreshnessValueInformation

**Parameter Name** StbMGetRxFreshnessValueFuncName **Parent Container** [StbMFreshnessValueInformation](#page-240-3)

**Description** Container with the Freshness Value configurations

<span id="page-240-3"></span><span id="page-240-2"></span>**Tags:** atp.Status=draft

**Description** Function pointer to call within StbM\_GetRxFreshness() context. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

241 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-240-1"></span>**Post-build time** –

**Description** Function pointer to call within StbM\_SPduTxConfirmation() context. **Tags:** atp.Status=draft

**SWS Item [ECUC\_StbM\_00075]**

**SWS Item [ECUC\_StbM\_00081]**

**Type** EcucFunctionNameDef

**Parent Container** [StbM](#page-206-4)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00080]**

**Type** EcucFunctionNameDef

**Parameter Name** StbMGetTxConfFreshnessValueFuncName

**Parent Container** [StbMFreshnessValueInformation](#page-240-3)

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00078]**

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_StbM\_00076] Parameter Name** StbMQueryFreshnessValue **Parent Container** [StbMFreshnessValueInformation](#page-240-3)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**SWS Item [ECUC\_StbM\_00079]**

**Type** EcucFunctionNameDef

**Parameter Name** StbMGetTxTruncFreshnessValueFuncName

**Parent Container** [StbMFreshnessValueInformation](#page-240-3)

**Value Configuration Class**

**Parameter Name** StbMGetTxFreshnessValueFuncName **Parent Container** [StbMFreshnessValueInformation](#page-240-3)

**Description** Function pointer to call within StbM\_GetTxFreshness() context. **Tags:** atp.Status=draft

<span id="page-241-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Function pointer to call within StbM\_GetTxFreshnessTruncData() context.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter specifies if the freshness value shall be determined through a

**Tags:** atp.Status=draft

C-function (CD) or a software component (SW-C).

<span id="page-241-0"></span>5

242 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-241-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

FreshnessManagement. **Tags:** atp.Status=draft

sync message using a C function API.

sync message using the Rte service port

<span id="page-242-0"></span>CFUNC The StbM queries the freshness for every time

<span id="page-242-2"></span>NONE The StbM does not use the freshness value.

<span id="page-242-1"></span>SERVICE The StbM queries the freshness for every time

4

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

[StbMFreshnessValue](#page-244-1) 0..\* Container with the Freshness Value configurations

243 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Range**

**Default value** [NONE](#page-242-2) **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Included Containers**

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

StbMProvideTxTruncatedFreshnessValue: EcucBooleanParamDef

> defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

StbMFreshnessValueLength: EcucIntegerParamDef

StbMFreshnessValueId: EcucIntegerParamDef

min = 0 max = 64 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 64 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.12**

244 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

+parameter

+parameter

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

StbMGetTxFreshnessValueFuncName: EcucFunctionNameDef

> lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R23-11

NONE: EcucEnumerationLiteralDef

CFUNC: EcucEnumerationLiteralDef

SERVICE: EcucEnumerationLiteralDef

<span id="page-244-0"></span>**10.2.14 StbMFreshnessValue**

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

**SWS Item [ECUC\_StbM\_00084] Parameter Name** StbMFreshnessValueLength **Parent Container** [StbMFreshnessValue](#page-244-1)

**Type** EcucIntegerParamDef

**Configuration Parameters**

**SWS Item [ECUC\_StbM\_00082] Container Name** StbMFreshnessValue

**SWS Item [ECUC\_StbM\_00083] Parameter Name** StbMFreshnessValueId **Parent Container** [StbMFreshnessValue](#page-244-1)

**Parent Container** [StbMFreshnessValueInformation](#page-240-3)

**Description** Container with the Freshness Value configurations

<span id="page-244-1"></span>**Tags:** atp.Status=draft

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

245 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

the key doesn't change the counter shall not overflow. The length of the counter shall be determined based on the expected life time of the corresponding key and frequency

**Tags:** atp.Status=draft

of usage of the counter. **Tags:** atp.Status=draft

**Description** This parameter defines the Id of the Freshness Value. The Freshness Value might be a

**Pre-compile time** X All Variants

payload of the Secured Time Synchronization Messages. This length is specific to the least significant bits of the complete Freshness Counter. If the parameter is 0 no Freshness Value is included in the Secured Time Synchronization Messages.

**SWS Item [ECUC\_StbM\_00085]**

**Parent Container** [StbMFreshnessValue](#page-244-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 64 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-245-0"></span>**10.3 Constraints**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

[GlobalTimeMaster](#page-211-3) is set to TRUE.c*()*

*[\(RS\\_TS\\_00012,](#page-24-4) [RS\\_TS\\_00013\)](#page-24-5)*

**SWS Item [ECUC\_StbM\_00087]**

**Parent Container** [StbMFreshnessValue](#page-244-1)

**Type** EcucBooleanParamDef

**Parameter Name** StbMProvideTxTruncatedFreshnessValue

**Parameter Name** StbMFreshnessValueTruncLength

**Description** This parameter defines the length in bits of the Freshness Value to be included in the

**Pre-compile time** X All Variants

**Link time** –

<span id="page-245-2"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_StbM\_CONSTR\_00001]** dIf variant is VARIANT-POST-BUILD, [StbMAl-](#page-211-3)

**[SWS\_StbM\_CONSTR\_00002]** dIf variant is VARIANT-POST-BUILD, [StbMIsSys](#page-212-0)[temWideGlobalTimeMaster](#page-212-0) can only be set to TRUE, if [StbMAllowSystemWide-](#page-211-3)

<span id="page-245-1"></span>**[SWS\_StbM\_CONSTR\_00003]** dThe parameter [StbMOffsetTimeBase](#page-217-0) shall only be valid if parameter [StbMSynchronizedTimeBaseType](#page-215-1) is set to [TBTYPE\\_OFFSET](#page-215-4).c

246 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

**Description** This parameter specifies if the FVM shall provide the truncated freshness value directly or if the FV shall be truncated by the StbM.

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[lowSystemWideGlobalTimeMaster](#page-211-3) shall be mandatory.c*()*

<span id="page-246-1"></span>**[SWS\_StbM\_CONSTR\_00004]**{DRAFT} dIf parameter [StbMSynchronizedTime-](#page-215-1)[BaseType](#page-215-1) is not equal to [TBTYPE\\_SYNCHRONIZED](#page-215-3), multiplicity of parameter [StbM-](#page-212-1)

<span id="page-246-2"></span>**[SWS\_StbM\_CONSTR\_00005]**{DRAFT} dIf container [StbMTimeValidation](#page-233-1) is configured for a Time Base, the container [StbMFallbackTimeClock](#page-228-1) shall be mandatory

For details refer to the chapter 10.3 "Published Information" in [\[4,](#page-19-6) SWS BSW General].

247 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[CyclicBackupInterval](#page-212-1) shall be set to 0.c*[\(RS\\_TS\\_00024\)](#page-25-4)*

for that Time Base.c*[\(RS\\_TS\\_00024\)](#page-25-4)*

<span id="page-246-0"></span>**10.4 Published Information**

<span id="page-247-0"></span>**A Not applicable requirements**

**[SWS\_StbM\_NA\_00140]** dThese requirements are not applicable to this specification.c*(RS\_TS\_00027, RS\_TS\_20031, RS\_TS\_20032, RS\_TS\_20033, RS\_TS\_20034, RS\_TS\_20035, RS\_TS\_20036, RS\_TS\_20037, RS\_TS\_20038, RS\_TS\_20039, RS\_- TS\_20040, RS\_TS\_20041, RS\_TS\_20042, RS\_TS\_20043, RS\_TS\_20044, RS\_- TS\_20045, RS\_TS\_20046, RS\_TS\_20047, RS\_TS\_20048, RS\_TS\_20051, RS\_- TS\_20052, RS\_TS\_20053, RS\_TS\_20054, RS\_TS\_20058, RS\_TS\_20059, RS\_- TS\_20060, RS\_TS\_20061, RS\_TS\_20062, RS\_TS\_20063, RS\_TS\_20066, RS\_TS\_- 20068, RS\_TS\_20071, RS\_TS\_20072, RS\_TS\_20073, RS\_TS\_20074, SRS\_BSW\_- 00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_- 00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_- 00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00304, SRS\_BSW\_- 00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_- 00314, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00334, SRS\_BSW\_- 00336, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00344, SRS\_BSW\_- 00347, SRS\_BSW\_00353, SRS\_BSW\_00375, SRS\_BSW\_00378, SRS\_BSW\_- 00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_- 00405, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_- 00417, SRS\_BSW\_00422, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_- 00428, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_-*

*00438, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00453)*

248 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

<span id="page-248-0"></span>**B Change history of AUTOSAR traceable itemss**

specification items do not appear as hyperlinks in the document.

**TOSAR Release R23-11**

[\[SWS\\_StbM\\_91028\]](#page-183-3) [\[SWS\\_StbM\\_91029\]](#page-122-1)

<span id="page-248-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-248-2"></span>**B.1.1 Added Specification Items in R23-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-248-1"></span>**B.1 Traceable item history of this document according to AU-**

[\[SWS\\_StbM\\_00556\]](#page-134-5) [\[SWS\\_StbM\\_00557\]](#page-96-4) [\[SWS\\_StbM\\_00558\]](#page-99-3) [\[SWS\\_StbM\\_00559\]](#page-100-2) [\[SWS\\_StbM\\_00560\]](#page-98-1) [\[SWS\\_StbM\\_00561\]](#page-54-2) [\[SWS\\_StbM\\_00562\]](#page-90-4) [\[SWS\\_StbM\\_00563\]](#page-92-6) [\[SWS\\_StbM\\_00564\]](#page-112-1) [\[SWS\\_StbM\\_00565\]](#page-112-2) [\[SWS\\_StbM\\_00566\]](#page-112-3) [\[SWS\\_StbM\\_00567\]](#page-112-4) [\[SWS\\_StbM\\_00568\]](#page-78-1) [\[SWS\\_StbM\\_00569\]](#page-69-1) [\[SWS\\_StbM\\_00570\]](#page-69-2) [\[SWS\\_StbM\\_00571\]](#page-53-3) [\[SWS\\_StbM\\_00572\]](#page-53-4) [\[SWS\\_StbM\\_00573\]](#page-49-2) [\[SWS\\_StbM\\_00574\]](#page-41-1) [\[SWS\\_StbM\\_00575\]](#page-42-1) [\[SWS\\_StbM\\_00576\]](#page-64-1) [\[SWS\\_StbM\\_00577\]](#page-65-5) [\[SWS\\_StbM\\_00578\]](#page-60-1) [\[SWS\\_StbM\\_00579\]](#page-47-2) [\[SWS\\_StbM\\_00580\]](#page-76-2) [\[SWS\\_StbM\\_00581\]](#page-75-3) [\[SWS\\_StbM\\_00582\]](#page-75-4) [\[SWS\\_StbM\\_00583\]](#page-76-3) [\[SWS\\_StbM\\_00584\]](#page-80-2) [\[SWS\\_StbM\\_00585\]](#page-80-3) [\[SWS\\_StbM\\_00586\]](#page-74-0) [\[SWS\\_StbM\\_00587\]](#page-74-1) [\[SWS\\_StbM\\_00588\]](#page-70-2) [\[SWS\\_StbM\\_00589\]](#page-36-1) [\[SWS\\_StbM\\_00590\]](#page-36-2) [\[SWS\\_StbM\\_00591\]](#page-36-3) [\[SWS\\_StbM\\_00592\]](#page-37-1) [\[SWS\\_StbM\\_00593\]](#page-36-4) [\[SWS\\_StbM\\_00594\]](#page-37-2) [\[SWS\\_StbM\\_00595\]](#page-37-3) [\[SWS\\_StbM\\_00596\]](#page-105-0) [\[SWS\\_StbM\\_00597\]](#page-105-1) [\[SWS\\_StbM\\_00598\]](#page-120-2) [\[SWS\\_StbM\\_00599\]](#page-104-3) [\[SWS\\_StbM\\_00600\]](#page-40-1) [\[SWS\\_StbM\\_00601\]](#page-40-2) [\[SWS\\_StbM\\_00602\]](#page-40-3) [\[SWS\\_StbM\\_00603\]](#page-105-2) [\[SWS\\_StbM\\_00604\]](#page-106-1) [\[SWS\\_StbM\\_00605\]](#page-120-3) [\[SWS\\_StbM\\_00606\]](#page-43-0) [\[SWS\\_StbM\\_00607\]](#page-44-0) [\[SWS\\_StbM\\_00608\]](#page-46-3) [\[SWS\\_StbM\\_00609\]](#page-44-1) [\[SWS\\_StbM\\_00610\]](#page-45-2) [\[SWS\\_StbM\\_00611\]](#page-44-2) [\[SWS\\_StbM\\_00612\]](#page-107-1) [\[SWS\\_StbM\\_00613\]](#page-107-2) [\[SWS\\_StbM\\_00614\]](#page-108-1) [\[SWS\\_StbM\\_00615\]](#page-108-2) [\[SWS\\_StbM\\_00616\]](#page-108-0) [\[SWS\\_StbM\\_00617\]](#page-109-1) [\[SWS\\_StbM\\_00618\]](#page-109-2) [\[SWS\\_StbM\\_00619\]](#page-110-1) [\[SWS\\_StbM\\_00620\]](#page-110-2) [\[SWS\\_StbM\\_00621\]](#page-110-3) [\[SWS\\_StbM\\_00622\]](#page-110-0) [\[SWS\\_StbM\\_00623\]](#page-111-3) [\[SWS\\_StbM\\_00624\]](#page-100-3) [\[SWS\\_StbM\\_00625\]](#page-122-4) [\[SWS\\_StbM\\_00626\]](#page-122-5) [\[SWS\\_StbM\\_91027\]](#page-120-1)

[\[SWS\\_StbM\\_00051\]](#page-116-5) [\[SWS\\_StbM\\_00059\]](#page-151-2) [\[SWS\\_StbM\\_00171\]](#page-60-0) [\[SWS\\_StbM\\_00173\]](#page-46-0) [\[SWS\\_StbM\\_00177\]](#page-51-3) [\[SWS\\_StbM\\_00178\]](#page-35-0) [\[SWS\\_StbM\\_00179\]](#page-50-2) [\[SWS\\_StbM\\_00191\]](#page-51-2) [\[SWS\\_StbM\\_00239\]](#page-178-1) [\[SWS\\_StbM\\_00240\]](#page-162-2) [\[SWS\\_StbM\\_00246\]](#page-22-6) [\[SWS\\_StbM\\_00247\]](#page-165-1) [\[SWS\\_StbM\\_00261\]](#page-54-1) [\[SWS\\_StbM\\_00284\]](#page-85-1) [\[SWS\\_StbM\\_00304\]](#page-51-6) [\[SWS\\_StbM\\_00308\]](#page-90-2) [\[SWS\\_StbM\\_00311\]](#page-92-2) [\[SWS\\_StbM\\_00332\]](#page-187-1) [\[SWS\\_StbM\\_00339\]](#page-170-2) [\[SWS\\_StbM\\_00342\]](#page-47-1) [\[SWS\\_StbM\\_00353\]](#page-73-0) [\[SWS\\_StbM\\_00355\]](#page-38-1) [\[SWS\\_StbM\\_00356\]](#page-72-1) [\[SWS\\_StbM\\_00359\]](#page-70-1) [\[SWS\\_StbM\\_00362\]](#page-68-2) [\[SWS\\_StbM\\_00373\]](#page-66-3) [\[SWS\\_StbM\\_00374\]](#page-65-1) [\[SWS\\_StbM\\_00377\]](#page-65-4) [\[SWS\\_StbM\\_00384\]](#page-117-4) [\[SWS\\_StbM\\_00387\]](#page-159-6) [\[SWS\\_StbM\\_00393\]](#page-52-1) [\[SWS\\_StbM\\_00395\]](#page-76-0) [\[SWS\\_StbM\\_00396\]](#page-76-1) [\[SWS\\_StbM\\_00397\]](#page-69-3) [\[SWS\\_StbM\\_00399\]](#page-53-2) [\[SWS\\_StbM\\_00400\]](#page-71-0) [\[SWS\\_StbM\\_00411\]](#page-77-0) [\[SWS\\_StbM\\_00422\]](#page-78-2) [\[SWS\\_StbM\\_00424\]](#page-75-1) [\[SWS\\_StbM\\_00426\]](#page-22-3)

249 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[\[SWS\\_StbM\\_00431\]](#page-75-2) [\[SWS\\_StbM\\_00433\]](#page-39-1) [\[SWS\\_StbM\\_00434\]](#page-46-1) [\[SWS\\_StbM\\_00436\]](#page-46-2) [\[SWS\\_StbM\\_00437\]](#page-35-1) [\[SWS\\_StbM\\_00438\]](#page-49-1) [\[SWS\\_StbM\\_00439\]](#page-52-2) [\[SWS\\_StbM\\_00440\]](#page-71-1) [\[SWS\\_StbM\\_00441\]](#page-72-2) [\[SWS\\_StbM\\_00442\]](#page-77-1) [\[SWS\\_StbM\\_00443\]](#page-77-2) [\[SWS\\_StbM\\_00458\]](#page-160-2) [\[SWS\\_StbM\\_00459\]](#page-160-3) [\[SWS\\_StbM\\_00460\]](#page-161-5) [\[SWS\\_StbM\\_00461\]](#page-170-3) [\[SWS\\_StbM\\_00462\]](#page-172-1) [\[SWS\\_StbM\\_00463\]](#page-173-1) [\[SWS\\_StbM\\_00466\]](#page-96-3) [\[SWS\\_StbM\\_00469\]](#page-98-0) [\[SWS\\_StbM\\_00470\]](#page-100-1) [\[SWS\\_StbM\\_00507\]](#page-192-1) [\[SWS\\_StbM\\_00508\]](#page-194-1) [\[SWS\\_StbM\\_00516\]](#page-47-3) [\[SWS\\_StbM\\_00517\]](#page-50-4) [\[SWS\\_StbM\\_00528\]](#page-52-3) [\[SWS\\_StbM\\_00529\]](#page-50-3) [\[SWS\\_StbM\\_00531\]](#page-79-0) [\[SWS\\_StbM\\_00532\]](#page-79-1) [\[SWS\\_StbM\\_00534\]](#page-80-0) [\[SWS\\_StbM\\_00535\]](#page-80-1) [\[SWS\\_StbM\\_00538\]](#page-22-4) [\[SWS\\_StbM\\_00541\]](#page-111-1) [\[SWS\\_StbM\\_00542\]](#page-111-2) [\[SWS\\_StbM\\_00543\]](#page-112-0) [\[SWS\\_StbM\\_00544\]](#page-146-4) [\[SWS\\_StbM\\_00545\]](#page-147-2) [\[SWS\\_StbM\\_00546\]](#page-147-3) [\[SWS\\_StbM\\_00547\]](#page-148-1) [\[SWS\\_StbM\\_00548\]](#page-148-2) [\[SWS\\_StbM\\_00549\]](#page-149-2) [\[SWS\\_StbM\\_00550\]](#page-149-3) [\[SWS\\_StbM\\_91014\]](#page-147-1) [\[SWS\\_StbM\\_91016\]](#page-149-1) [\[SWS\\_StbM\\_91018\]](#page-146-1)

[\[SWS\\_StbM\\_91023\]](#page-155-2)

none

none

<span id="page-249-0"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-249-1"></span>**B.1.4 Added Constraints in R23-11**

<span id="page-249-2"></span>**B.1.5 Changed Constraints in R23-11**

<span id="page-249-3"></span>**B.1.6 Deleted Constraints in R23-11**

[\[SWS\\_StbM\\_CONSTR\\_00003\]](#page-245-1) [\[SWS\\_StbM\\_CONSTR\\_00004\]](#page-246-1)

250 of 250 Document ID 421: AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

[\[SWS\\_StbM\\_CONSTR\\_00005\]](#page-246-2)