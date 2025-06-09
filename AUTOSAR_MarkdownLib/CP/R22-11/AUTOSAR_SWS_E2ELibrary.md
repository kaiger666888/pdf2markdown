• Corrections of MinDataLength in

• Chapters 8 and Annex B: Make Service IDs of functions unique

• Correction of syntax errors in profiles

P04m and P07m

• New profiles 8m, 44m

• E2E for methods

typos

1 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

RS\_E2E

Final to published

• New profiles 4m, 7m, 08,44

• Extension of E2E State Machine

• Incorporated E2E\_PxxForward methods to replicate detected E2E-Errors on outgoing messages • E2E P0xSTATUS\_ERROR values are now the same for all profiles • Fixed minor inconsistencies and

• Updated Tracing from SRS\_E2E to

• Changed Document Status from

P11 and P22

Specification of SW-C

Protection Library

**Document Change History**

End-to-End Communication

**Document Title**

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 428

• Added clarification regarding

• Clarification of parameters

E2E\_P01ConfigType

profiles 1 and 2.

• Corrected name of step

E2E\_SM\_checkinit

profile 2 and 7.

assumptions on failure modes and detection capabilities in annex A. • Fixed inconsistent definition of length in E2E header for P04, P05, and P06

CounterOffset and CRCOffset in

• Updated traceability to SRS E2E. • Fixed enumeration literals for E2E\_PxxCheckStatusType for

E2E\_SMClearProfileStatus to E2E\_SMClearStatus in Routine

• Various clarifications in configuration and routine parameters, mainly of

• Added new Profiles 7, 11 and 22. • Fixed initialization of profile 1 and 2 in the init function. Now properly sets

• Removed chapter 8.3.7 elementary protocol functions that were marked obsolete since several releases.

WaitForFirstData to TRUE. • Corrected/unified initialization of Counter state variable and bit/byte conversion in configuration data in

profiles 4, 5, and 6.

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

• Introduced new E2E state machine profile status E2E\_P\_NONEWDATA. Adapted figures, API tables and mapping functions. This solves an issue with deterministic startup of the

• Updated Figure 7 7, added behavior in case ReceivedCounter is out of

• Assigned new specification ID SWS\_E2E\_00478 to duplicate specification SWS\_E2E\_00324

(specification of profile 4).

• Fixed "Calculate CRC over Data ID and Data", which was already fixed in

R4.1.2 but falsely included as of

• Introduction of E2E profiles 4, 5, 6 • Introduction of E2E state machine • Introduction of init functions and

• Overview of wrapper, by means of

several new diagrams.

• Correction in E2E variant 1C • Various minor corrections

• Editorial changes

• Editorial changes

status mapping functions for profiles

state machine.

range.

R4.1.1.

1, 2

3 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Full support for E2E protection at

• Changed recommendations about

• Addition of initialization functions to

• Extension of E2E Profile 1 to support

• Clarification in the configuration of

12-bit Data IDs (variant 1C) • Alignment with ISO 26262 (terms,

communication faults) • Quality ameliorations (due to

document review)

E2E parameters

4 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

the maximum data lengths

signal group level

Rte\_IsUpdated

• Removed dependency to

the redundant wrapper • Corrections in code examples • Reworked according to the new

SWS\_BSWGeneral • New indexing scheme for

requirements

2013-03-15 4.1.1

AUTOSAR Release Management

compatible)

compatible)

Wrapper

independent

descriptions

traceability

• Initial release

5 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

• E2E Profile 3 removed (not backward

• Several bugfixes in of E2E Protection

• Several bugfixes and modifications in code examples of E2E Protection

• Extensions in configuration, making

• Bugfix in the profile 1 alternating

• Clarifications with in E2E Profile 1

• Several optimizations in the text

• New template with requirements

• Corrected the wrapper configuration. • Corrected the code example for the

sender and receiver more

mode CRC calculation

with respect to the CRC • Several minor bug fixes

usage of the wrapper.

Wrapper API (not backward

• Modified return values of E2E Protection Wrapper API (not

• Addition of init API for the E2E

backward compatible)

Protection Wrapper

2011-12-22 4.0.3

2010-09-30 3.1.5

2010-02-02 3.1.4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-12-0) 13

[2 Acronyms and Abbreviations](#page-14-0) 15

[3 Related documentation](#page-15-0) 16

[4 Constraints and assumptions](#page-16-0) 17

[5 Dependencies to other modules](#page-17-0) 18

[6 Requirements Tracing](#page-18-0) 19

[7 Functional specification](#page-31-0) 32

[8 API specification](#page-33-0) 34

7 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[8.1 Imported types](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2 Type definitions](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.1 E2E Profile 1 types](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.1.1 E2E\\_P01ConfigType](#page-34-1) . . . . . . . . . . . . . . . . . . 35 [8.2.1.2 E2E\\_P01DataIDMode](#page-35-0) . . . . . . . . . . . . . . . . . 36 [8.2.1.3 E2E\\_P01ProtectStateType](#page-36-0) . . . . . . . . . . . . . . 37 [8.2.1.4 E2E\\_P01CheckStateType](#page-36-1) . . . . . . . . . . . . . . . 37 [8.2.1.5 E2E\\_P01CheckStatusType](#page-38-0) . . . . . . . . . . . . . . 39 [8.2.2 E2E Profile 2 types](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [8.2.2.1 E2E\\_P02ConfigType](#page-39-1) . . . . . . . . . . . . . . . . . . 40 [8.2.2.2 E2E\\_P02ProtectStateType](#page-40-0) . . . . . . . . . . . . . . 41 [8.2.2.3 E2E\\_P02CheckStateType](#page-41-0) . . . . . . . . . . . . . . . 42 [8.2.2.4 E2E\\_P02CheckStatusType](#page-42-0) . . . . . . . . . . . . . . 43 [8.2.3 E2E Profile 4 types](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.3.1 E2E\\_P04ConfigType](#page-43-1) . . . . . . . . . . . . . . . . . . 44 [8.2.3.2 E2E\\_P04ProtectStateType](#page-44-0) . . . . . . . . . . . . . . 45 [8.2.3.3 E2E\\_P04CheckStateType](#page-44-1) . . . . . . . . . . . . . . . 45 [8.2.3.4 E2E\\_P04CheckStatusType](#page-45-0) . . . . . . . . . . . . . . 46

[7.1 Error classification](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.1.1 Development Errors](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . 32 [7.1.2 Runtime Errors](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.1.3 Transient Faults](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.1.4 Production Errors](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.1.5 Extended Production Errors](#page-32-3) . . . . . . . . . . . . . . . . . . . 33

[3.1 Input documents & related standards and norms](#page-15-1) . . . . . . . . . . . . 16 [3.2 Related specification](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Limitations](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2 Implementation of the E2E Library](#page-16-2) . . . . . . . . . . . . . . . . . . . . 17

[5.1 Required file structure](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.2 Dependency on CRC library](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18

**Contents**

[8.2.4 E2E Profile 4m types](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.4.1 E2E\\_P04mConfigType](#page-46-1) . . . . . . . . . . . . . . . . . 47 [8.2.4.2 E2E\\_P04mProtectStateType](#page-47-0) . . . . . . . . . . . . . 48 [8.2.4.3 E2E\\_P04mCheckStateType](#page-48-0) . . . . . . . . . . . . . . 49 [8.2.4.4 E2E\\_P04mCheckStatusType](#page-48-1) . . . . . . . . . . . . . 49 [8.2.5 E2E Profile 5 types](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50 [8.2.5.1 E2E\\_P05ConfigType](#page-49-1) . . . . . . . . . . . . . . . . . . 50 [8.2.5.2 E2E\\_P05ProtectStateType](#page-50-0) . . . . . . . . . . . . . . 51 [8.2.5.3 E2E\\_P05CheckStateType](#page-50-1) . . . . . . . . . . . . . . . 51 [8.2.5.4 E2E\\_P05CheckStatusType](#page-51-0) . . . . . . . . . . . . . . 52 [8.2.6 E2E Profile 6 types](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . 53 [8.2.6.1 E2E\\_P06ConfigType](#page-52-1) . . . . . . . . . . . . . . . . . . 53 [8.2.6.2 E2E\\_P06ProtectStateType](#page-53-0) . . . . . . . . . . . . . . 54 [8.2.6.3 E2E\\_P06CheckStateType](#page-53-1) . . . . . . . . . . . . . . . 54 [8.2.6.4 E2E\\_P06CheckStatusType](#page-54-0) . . . . . . . . . . . . . . 55 [8.2.7 E2E Profile 7 types](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . 56 [8.2.7.1 E2E\\_P07ConfigType](#page-55-1) . . . . . . . . . . . . . . . . . . 56 [8.2.7.2 E2E\\_P07ProtectStateType](#page-56-0) . . . . . . . . . . . . . . 57 [8.2.7.3 E2E\\_P07CheckStateType](#page-56-1) . . . . . . . . . . . . . . . 57 [8.2.7.4 E2E\\_P07CheckStatusType](#page-57-0) . . . . . . . . . . . . . . 58 [8.2.8 E2E Profile 7m types](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . 59 [8.2.8.1 E2E\\_P07mConfigType](#page-58-1) . . . . . . . . . . . . . . . . . 59 [8.2.8.2 E2E\\_P07mProtectStateType](#page-59-0) . . . . . . . . . . . . . 60 [8.2.8.3 E2E\\_P07mCheckStateType](#page-59-1) . . . . . . . . . . . . . . 60 [8.2.8.4 E2E\\_P07mCheckStatusType](#page-60-0) . . . . . . . . . . . . . 61 [8.2.9 E2E Profile 8 types](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . 61 [8.2.9.1 E2E\\_P08ConfigType](#page-60-2) . . . . . . . . . . . . . . . . . . 61 [8.2.9.2 E2E\\_P08ProtectStateType](#page-61-0) . . . . . . . . . . . . . . 62 [8.2.9.3 E2E\\_P08CheckStateType](#page-62-0) . . . . . . . . . . . . . . . 63 [8.2.9.4 E2E\\_P08CheckStatusType](#page-63-0) . . . . . . . . . . . . . . 64 [8.2.10 E2E Profile 8m types](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . 64 [8.2.10.1 E2E\\_P08mConfigType](#page-63-2) . . . . . . . . . . . . . . . . . 64 [8.2.10.2 E2E\\_P08mProtectStateType](#page-64-0) . . . . . . . . . . . . . 65 [8.2.10.3 E2E\\_P08mCheckStateType](#page-65-0) . . . . . . . . . . . . . . 66 [8.2.10.4 E2E\\_P08mCheckStatusType](#page-66-0) . . . . . . . . . . . . . 67 [8.2.11 E2E Profile 11 types](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . 67 [8.2.11.1 E2E\\_P11ConfigType](#page-66-2) . . . . . . . . . . . . . . . . . . 67 [8.2.11.2 E2E\\_P11ProtectStateType](#page-67-0) . . . . . . . . . . . . . . 68 [8.2.11.3 E2E\\_P11CheckStateType](#page-68-0) . . . . . . . . . . . . . . . 69 [8.2.11.4 E2E\\_P11CheckStatusType](#page-69-0) . . . . . . . . . . . . . . 70 [8.2.12 E2E Profile 22 types](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . 70 [8.2.12.1 E2E\\_P22ConfigType](#page-69-2) . . . . . . . . . . . . . . . . . . 70 [8.2.12.2 E2E\\_P22ProtectStateType](#page-70-0) . . . . . . . . . . . . . . 71 [8.2.12.3 E2E\\_P22CheckStateType](#page-71-0) . . . . . . . . . . . . . . . 72 [8.2.12.4 E2E\\_P22CheckStatusType](#page-72-0) . . . . . . . . . . . . . . 73 [8.2.13 E2E Profile 44 types](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . 74

8 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[8.2.13.1 E2E\\_P44ConfigType](#page-73-1) . . . . . . . . . . . . . . . . . . 74 [8.2.13.2 E2E\\_P44ProtectStateType](#page-74-0) . . . . . . . . . . . . . . 75 [8.2.13.3 E2E\\_P44CheckStateType](#page-74-1) . . . . . . . . . . . . . . . 75 [8.2.13.4 E2E\\_P44CheckStatusType](#page-75-0) . . . . . . . . . . . . . . 76 [8.2.14 E2E Profile 44m types](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . 76 [8.2.14.1 E2E\\_P44mConfigType](#page-75-2) . . . . . . . . . . . . . . . . . 76 [8.2.14.2 E2E\\_ P44mProtectStateType](#page-76-0) . . . . . . . . . . . . . 77 [8.2.14.3 E2E\\_P44mCheckStateType](#page-77-0) . . . . . . . . . . . . . . 78 [8.2.14.4 E2E\\_P44mCheckStatusType](#page-78-0) . . . . . . . . . . . . . 79 [8.2.15 E2E state machine types](#page-78-1) . . . . . . . . . . . . . . . . . . . . 79 [8.2.15.1 E2E\\_PCheckStatusType](#page-78-2) . . . . . . . . . . . . . . . . 79 [8.2.15.2 E2E\\_SMConfigType](#page-79-0) . . . . . . . . . . . . . . . . . . 80 [8.2.15.3 E2E\\_SMCheckStateType](#page-80-0) . . . . . . . . . . . . . . . 81 [8.2.15.4 E2E\\_SMStateType](#page-81-0) . . . . . . . . . . . . . . . . . . . 82

[8.3 Routine definitions](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.3.1 E2E Profile 1 routines](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . 83 [8.3.1.1 E2E\\_P01Protect](#page-82-2) . . . . . . . . . . . . . . . . . . . . 83 [8.3.1.2 E2E\\_P01ProtectInit](#page-83-0) . . . . . . . . . . . . . . . . . . 84 [8.3.1.3 E2E\\_P01Forward](#page-83-1) . . . . . . . . . . . . . . . . . . . . 84 [8.3.1.4 E2E\\_P01Check](#page-84-0) . . . . . . . . . . . . . . . . . . . . . 85 [8.3.1.5 E2E\\_P01CheckInit](#page-84-1) . . . . . . . . . . . . . . . . . . . 85 [8.3.1.6 E2E\\_P01MapStatusToSM](#page-85-0) . . . . . . . . . . . . . . . 86 [8.3.2 E2E Profile 2 routines](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . 88 [8.3.2.1 E2E\\_P02Protect](#page-87-1) . . . . . . . . . . . . . . . . . . . . 88 [8.3.2.2 E2E\\_P02ProtectInit](#page-87-2) . . . . . . . . . . . . . . . . . . 88 [8.3.2.3 E2E\\_P02Forward](#page-88-0) . . . . . . . . . . . . . . . . . . . . 89 [8.3.2.4 E2E\\_P02Check](#page-89-0) . . . . . . . . . . . . . . . . . . . . . 90 [8.3.2.5 E2E\\_P02CheckInit](#page-89-1) . . . . . . . . . . . . . . . . . . . 90 [8.3.2.6 E2E\\_P02MapStatusToSM](#page-90-0) . . . . . . . . . . . . . . . 91 [8.3.3 E2E Profile 4 routines](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . 93 [8.3.3.1 E2E\\_P04Protect](#page-92-1) . . . . . . . . . . . . . . . . . . . . 93 [8.3.3.2 E2E\\_P04ProtectInit](#page-92-2) . . . . . . . . . . . . . . . . . . 93 [8.3.3.3 E2E\\_P04Forward](#page-93-0) . . . . . . . . . . . . . . . . . . . . 94 [8.3.3.4 E2E\\_P04Check](#page-93-1) . . . . . . . . . . . . . . . . . . . . . 94 [8.3.3.5 E2E\\_P04CheckInit](#page-94-0) . . . . . . . . . . . . . . . . . . . 95 [8.3.3.6 E2E\\_P04MapStatusToSM](#page-95-0) . . . . . . . . . . . . . . . 96 [8.3.4 E2E Profile 4m routines](#page-96-0) . . . . . . . . . . . . . . . . . . . . . 97 [8.3.4.1 E2E\\_P04mProtect](#page-96-1) . . . . . . . . . . . . . . . . . . . 97 [8.3.4.2 E2E\\_P04mProtectInit](#page-96-2) . . . . . . . . . . . . . . . . . 97 [8.3.4.3 E2E\\_P04mForward](#page-97-0) . . . . . . . . . . . . . . . . . . . 98 [8.3.4.4 E2E\\_P04mSourceCheck](#page-98-0) . . . . . . . . . . . . . . . 99 [8.3.4.5 E2E\\_P04mSinkCheck](#page-99-0) . . . . . . . . . . . . . . . . . 100 [8.3.4.6 E2E\\_P04mCheckInit](#page-99-1) . . . . . . . . . . . . . . . . . . 100 [8.3.4.7 E2E\\_P04mMapStatusToSM](#page-100-0) . . . . . . . . . . . . . . 101 [8.3.5 E2E Profile 5 routines](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . 102 [8.3.5.1 E2E\\_P05Protect](#page-101-1) . . . . . . . . . . . . . . . . . . . . 102

9 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[8.3.5.2 E2E\\_P05ProtectInit](#page-102-0) . . . . . . . . . . . . . . . . . . 103 [8.3.5.3 E2E\\_P05Forward](#page-102-1) . . . . . . . . . . . . . . . . . . . . 103 [8.3.5.4 E2E\\_P05Check](#page-103-0) . . . . . . . . . . . . . . . . . . . . . 104 [8.3.5.5 E2E\\_P05CheckInit](#page-104-0) . . . . . . . . . . . . . . . . . . . 105 [8.3.5.6 E2E\\_P05MapStatusToSM](#page-104-1) . . . . . . . . . . . . . . . 105 [8.3.6 E2E Profile 6 routines](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . 106 [8.3.6.1 E2E\\_P06Protect](#page-105-1) . . . . . . . . . . . . . . . . . . . . 106 [8.3.6.2 E2E\\_P06ProtectInit](#page-106-0) . . . . . . . . . . . . . . . . . . 107 [8.3.6.3 E2E\\_P06Forward](#page-107-0) . . . . . . . . . . . . . . . . . . . . 108 [8.3.6.4 E2E\\_P06Check](#page-107-1) . . . . . . . . . . . . . . . . . . . . . 108 [8.3.6.5 E2E\\_P06CheckInit](#page-108-0) . . . . . . . . . . . . . . . . . . . 109 [8.3.6.6 E2E\\_P06MapStatusToSM](#page-109-0) . . . . . . . . . . . . . . . 110 [8.3.7 E2E Profile 7 routines](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . 111 [8.3.7.1 E2E\\_P07Protect](#page-110-1) . . . . . . . . . . . . . . . . . . . . 111 [8.3.7.2 E2E\\_P07ProtectInit](#page-110-2) . . . . . . . . . . . . . . . . . . 111 [8.3.7.3 E2E\\_P07Forward](#page-111-0) . . . . . . . . . . . . . . . . . . . . 112 [8.3.7.4 E2E\\_P07Check](#page-112-0) . . . . . . . . . . . . . . . . . . . . . 113 [8.3.7.5 E2E\\_P07CheckInit](#page-112-1) . . . . . . . . . . . . . . . . . . . 113 [8.3.7.6 E2E\\_P07MapStatusToSM](#page-113-0) . . . . . . . . . . . . . . . 114 [8.3.8 E2E Profile 7m routines](#page-114-0) . . . . . . . . . . . . . . . . . . . . . 115 [8.3.8.1 E2E\\_P07mProtect](#page-114-1) . . . . . . . . . . . . . . . . . . . 115 [8.3.8.2 E2E\\_P07mProtectInit](#page-115-0) . . . . . . . . . . . . . . . . . 116 [8.3.8.3 E2E\\_P07mForward](#page-115-1) . . . . . . . . . . . . . . . . . . . 116 [8.3.8.4 E2E\\_P07mSourceCheck](#page-116-0) . . . . . . . . . . . . . . . 117 [8.3.8.5 E2E\\_P07mSinkCheck](#page-117-0) . . . . . . . . . . . . . . . . . 118 [8.3.8.6 E2E\\_P07mCheckInit](#page-118-0) . . . . . . . . . . . . . . . . . . 119 [8.3.8.7 E2E\\_P07mMapStatusToSM](#page-118-1) . . . . . . . . . . . . . . 119 [8.3.9 E2E Profile 8 routines](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . 120 [8.3.9.1 E2E\\_P08Protect](#page-119-1) . . . . . . . . . . . . . . . . . . . . 120 [8.3.9.2 E2E\\_P08ProtectInit](#page-120-0) . . . . . . . . . . . . . . . . . . 121 [8.3.9.3 E2E\\_P08Forward](#page-121-0) . . . . . . . . . . . . . . . . . . . . 122 [8.3.9.4 E2E\\_P08Check](#page-121-1) . . . . . . . . . . . . . . . . . . . . . 122 [8.3.9.5 E2E\\_P08CheckInit](#page-122-0) . . . . . . . . . . . . . . . . . . . 123 [8.3.9.6 E2E\\_P08MapStatusToSM](#page-123-0) . . . . . . . . . . . . . . . 124 [8.3.10 E2E Profile 8m routines](#page-124-0) . . . . . . . . . . . . . . . . . . . . . 125 [8.3.10.1 E2E\\_P08mProtect](#page-124-1) . . . . . . . . . . . . . . . . . . . 125 [8.3.10.2 E2E\\_P08mProtectInit](#page-124-2) . . . . . . . . . . . . . . . . . 125 [8.3.10.3 E2E\\_P08mForward](#page-125-0) . . . . . . . . . . . . . . . . . . . 126 [8.3.10.4 E2E\\_P08mSourceCheck](#page-126-0) . . . . . . . . . . . . . . . 127 [8.3.10.5 E2E\\_P08mSinkCheck](#page-127-0) . . . . . . . . . . . . . . . . . 128 [8.3.10.6 E2E\\_P08mCheckInit](#page-127-1) . . . . . . . . . . . . . . . . . . 128 [8.3.10.7 E2E\\_P08mMapStatusToSM](#page-128-0) . . . . . . . . . . . . . . 129 [8.3.11 E2E Profile 11 routines](#page-129-0) . . . . . . . . . . . . . . . . . . . . . 130 [8.3.11.1 E2E\\_P11Protect](#page-129-1) . . . . . . . . . . . . . . . . . . . . 130 [8.3.11.2 E2E\\_P11ProtectInit](#page-130-0) . . . . . . . . . . . . . . . . . . 131 [8.3.11.3 E2E\\_P11Forward](#page-130-1) . . . . . . . . . . . . . . . . . . . . 131

10 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[8.3.11.4 E2E\\_P11Check](#page-131-0) . . . . . . . . . . . . . . . . . . . . . 132 [8.3.11.5 E2E\\_P11CheckInit](#page-132-0) . . . . . . . . . . . . . . . . . . . 133 [8.3.11.6 E2E\\_P11MapStatusToSM](#page-132-1) . . . . . . . . . . . . . . . 133 [8.3.12 E2E Profile 22 routines](#page-133-0) . . . . . . . . . . . . . . . . . . . . . 134 [8.3.12.1 E2E\\_P22Protect](#page-133-1) . . . . . . . . . . . . . . . . . . . . 134 [8.3.12.2 E2E\\_P22ProtectInit](#page-134-0) . . . . . . . . . . . . . . . . . . 135 [8.3.12.3 E2E\\_P22Forward](#page-134-1) . . . . . . . . . . . . . . . . . . . . 135 [8.3.12.4 E2E\\_P22Check](#page-135-0) . . . . . . . . . . . . . . . . . . . . . 136 [8.3.12.5 E2E\\_P22CheckInit](#page-136-0) . . . . . . . . . . . . . . . . . . . 137 [8.3.12.6 E2E\\_P22MapStatusToSM](#page-136-1) . . . . . . . . . . . . . . . 137 [8.3.13 E2E Profile 44 routines](#page-137-0) . . . . . . . . . . . . . . . . . . . . . 138 [8.3.13.1 E2E\\_P44Protect](#page-137-1) . . . . . . . . . . . . . . . . . . . . 138 [8.3.13.2 E2E\\_P44ProtectInit](#page-138-0) . . . . . . . . . . . . . . . . . . 139 [8.3.13.3 E2E\\_P44Forward](#page-139-0) . . . . . . . . . . . . . . . . . . . . 140 [8.3.13.4 E2E\\_P44Check](#page-139-1) . . . . . . . . . . . . . . . . . . . . . 140 [8.3.13.5 E2E\\_P44CheckInit](#page-140-0) . . . . . . . . . . . . . . . . . . . 141 [8.3.13.6 E2E\\_P44MapStatusToSM](#page-141-0) . . . . . . . . . . . . . . . 142 [8.3.14 E2E Profile 44m routines](#page-142-0) . . . . . . . . . . . . . . . . . . . . 143 [8.3.14.1 E2E\\_P44mProtect](#page-142-1) . . . . . . . . . . . . . . . . . . . 143 [8.3.14.2 E2E\\_P44mProtectInit](#page-142-2) . . . . . . . . . . . . . . . . . 143 [8.3.14.3 E2E\\_P44mForward](#page-143-0) . . . . . . . . . . . . . . . . . . . 144 [8.3.14.4 E2E\\_P44mSourceCheck](#page-144-0) . . . . . . . . . . . . . . . 145 [8.3.14.5 E2E\\_P44mSinkCheck](#page-145-0) . . . . . . . . . . . . . . . . . 146 [8.3.14.6 E2E\\_P44mCheckInit](#page-145-1) . . . . . . . . . . . . . . . . . . 146 [8.3.14.7 E2E\\_P44mMapStatusToSM](#page-146-0) . . . . . . . . . . . . . . 147 [8.3.15 E2E State machine routines](#page-147-0) . . . . . . . . . . . . . . . . . . 148 [8.3.15.1 E2E\\_SMCheck](#page-147-1) . . . . . . . . . . . . . . . . . . . . . 148 [8.3.15.2 E2E\\_SMCheckInit](#page-148-0) . . . . . . . . . . . . . . . . . . . 149 [8.3.16 Auxiliary Functions](#page-148-1) . . . . . . . . . . . . . . . . . . . . . . . . 149 [8.3.16.1 E2E\\_GetVersionInfo](#page-148-2) . . . . . . . . . . . . . . . . . . 149

[8.4 Callback notifications](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [8.5 Scheduled functions](#page-149-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [8.6 Expected interfaces](#page-149-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [8.6.1 Mandatory Interfaces](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . 151

[9 Sequence diagrams](#page-151-0) 152

[10 Configuration specification](#page-161-0) 162

[A Annex A: Safety Manual for usage of E2E Library](#page-162-0) 163

11 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[10.1 Published Information](#page-161-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 162

[9.1 Sender](#page-151-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [9.1.1 Sender of data elements](#page-151-2) . . . . . . . . . . . . . . . . . . . . 152 [9.1.2 Sender at signal group level](#page-153-0) . . . . . . . . . . . . . . . . . . 154 [9.2 Receiver](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.2.1 Receiver at data element level](#page-157-0) . . . . . . . . . . . . . . . . . 158 [9.2.2 Receiver at signal group level](#page-159-0) . . . . . . . . . . . . . . . . . . 160

[A.1 E2E profiles and their standard variants](#page-162-1) . . . . . . . . . . . . . . . . . 163 [A.2 E2E error handling](#page-162-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [A.3 Methodology of usage of E2E Library](#page-162-3) . . . . . . . . . . . . . . . . . . . 163 [A.4 RTE configuration constraints for SW-C level protection](#page-163-0) . . . . . . . . . 164 [A.4.1 Communication model for SW-C level protection](#page-163-1) . . . . . . . 164 [A.4.2 Multiplicities for SW-C level protection](#page-163-2) . . . . . . . . . . . . . 164 [A.4.3 Explicit access](#page-163-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [A.5 Restrictions on the use of COM features](#page-164-0) . . . . . . . . . . . . . . . . . 165

[B Annex B: Application hints on usage of E2E Library](#page-167-0) 168

[B.1 E2E Protection Wrapper](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 169 [B.1.1 Functional overview](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . . 170 [B.1.2 Application scenario with Transmission Manager](#page-170-0) . . . . . . . 171

[B.1.3 Application scenario with E2E Manager and Conversion](#page-172-0)

[B.2 COM E2E Callouts](#page-226-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 227 [B.2.1 Functional overview](#page-227-0) . . . . . . . . . . . . . . . . . . . . . . . 228 [B.2.1.1 Sending/Calling](#page-229-0) . . . . . . . . . . . . . . . . . . . . . 230 [B.2.1.2 Reception](#page-230-0) . . . . . . . . . . . . . . . . . . . . . . . . 231 [B.2.2 Methodology](#page-231-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 232 [B.2.3 Code Example](#page-233-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 234

[B.3 Provision of the Protection Wrapper Interface on a ECU with COM Call-](#page-234-0)

[out solution](#page-234-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 235

[B.4 Protection at RTE level through E2E Transformer](#page-234-1) . . . . . . . . . . . . 235

[C Not applicable requirements](#page-235-0) 236

12 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[B.1.4 File structure](#page-175-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 176 [B.1.5 Methodology](#page-175-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 176 [B.1.6 Error classification](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . . . 181 [B.1.7 E2E Protection Wrapper routines](#page-182-0) . . . . . . . . . . . . . . . . 183 [B.1.7.1 Single channel wrapper routines and init routines](#page-183-0) . . 184 [B.1.7.2 Redundant wrapper routines](#page-188-0) . . . . . . . . . . . . . 189 [B.1.8 E2EPW Routines Diagrams](#page-199-0) . . . . . . . . . . . . . . . . . . . 200 [B.1.8.1 Sequence Diagrams - Read and Write](#page-199-1) . . . . . . . . 200 [B.1.8.2 Activity Diagrams - E2EPW Read, Read1 and Read2](#page-201-0) 202 [B.1.8.3 Activity Diagrams - E2EPW Write, Write1 and Write2](#page-204-0) 205 [B.1.9 Code Example](#page-207-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 208 [B.1.9.1 Write/Read symmetry](#page-208-0) . . . . . . . . . . . . . . . . . 209 [B.1.9.2 Code Example - Sender SW-C](#page-208-1) . . . . . . . . . . . . 209 [B.1.9.3 Code Example - Receiver SW-C](#page-217-0) . . . . . . . . . . . 218

[Manager](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 173

<span id="page-12-0"></span>**1 Introduction and functional overview**

E2E Protocol. This includes interfaces and datatypes used.

document 849 "E2E Protocol Specification".

collected in the following sub section(s).

stacks).

ASIL D.

This document cointains the platform specific implementation requirements of the PRS

The main part of the functional specification is given in the AUTOSAR Foundation

Platform dependent functional specifications extending the protocol specifications are

The concept of E2E protection assumes that safety-related data exchange shall be protected at runtime against the effects of faults within the communication link (see [Figure](#page-12-1) [1.1\)](#page-12-1). Examples for such faults are random HW faults (e.g. corrupt registers of a CAN transceiver), interference (e.g. due to EMC), and systematic faults within the software implementing the VFB communication (e.g. RTE, IOC, COM and network

<span id="page-12-1"></span>**Figure 1.1: Example of faults mitigated by E2E protection**

By using E2E communication protection mechanisms, the faults in the communication link can be detected and handled at runtime.The E2E Library provides mechanisms for E2E protection, adequate for safety-related communication having requirements up to

The algorithms of protection mechanisms are implemented in the E2E Library. The callers of the E2E Library are responsible for the correct usage of the library, in partic-

13 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

ular for providing correct parameters the E2E Library routines.

The E2E protectionallows the following:

• It protects the safety-related data elements to be sent over the RTE by attaching

• It verifies the safety-related data elements received from the RTE using this con-

• It indicates that received safety-related data elements faulty,which then has to be

To provide the appropriate solution addressing flexibility and standardization, AU-TOSAR specifies a set of flexible E2E profiles that implementan appropriate combination of E2E protection mechanisms. Each specified E2E profile has a fixed behavior, but it has some configuration options by function parameters (e.g. the location of CRC

1. E2E Transformer (a new, standardized way to invoke E2E, introduced in R4.2.1)

Regardless where E2E is executed, the E2E Protection is for data elements. The E2E Protection is performed on the serialized representation of data elements, on the same

• In case E2E Transformer is used, the serialization is performed by a transformer above E2E Transformer (COM-based transformer or Some/IP transformer).

• In case E2E Protection Wrapper is used, the wrapper needs to serialize the data element into the serialized form of the corresponding signal group (in other words, the wrapper creates a part of I-PDU that represents the signal group and at the

• In case the COM callout is used, the serialization is done by the communication stack (RTE, COM), so the callout operates directly on the serialized signal groups

A data element (and the corresponding signal group) is either completely E2E-

An I-PDU may carry several data elements (and corresponding signal groups). It is

An appropriate usage of the E2E Library alone is not sufficient to achieve a safe E2E communication according to ASIL D requirements. Solely the user is responsible to demonstrate that the selected profile provides sufficient error detection capabilitiesfor the considered network (e.g. by evaluation hardware failure rates, bit error rates, number of nodes in the network, repetition rate of messages and the usage of a gateway).

14 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

protected, or it is not protected. It is not possible to protect a part of it.

possible to independently E2E-protect a subset of these data elements.

control data,

trol data, and

handled by the receiver SW-C.

The E2E library is invoked from:

2. E2E Protection Wrapper

same time the data element).

3. COM E2E Callout.

in the I-PDU.

in relation to the data, which are to be protected).

bit layout as the one transmitted on the bus. This means:

<span id="page-14-0"></span>**2 Acronyms and Abbreviations**

in the AUTOSAR glossary appear in the glossary below.

**Abbreviation / Acronym: Description:**

Masquerade Masquerade.

E2E\_P02Check() a.s.o.

Repetition Repetition of information. Loss Loss of information. Delay Delay of information. Insertion Insertion of information.

Corruption Corruption of information.

Incorrect addressing Incorrect addressing of information. Incorrect sequence Incorrect sequence of information.

Blocking Blocking access to a communication channel.

All technical terms used in this document, except the ones listed in the table below, can

Acronyms and abbreviations that have a local scope and therefore are not contained

be found in the official AUTOSAR glossary [\[1,](#page-15-3) AUTOSAR\_TR\_Glossary].

E2E Library Short name for the End-to-End Communication Protection Library. Data ID An identifier that uniquely identifies the message / data element / data. Source ID An identifier that uniquely identified the source (origin) of the message / data

element / data.

Asymmetric information Asymmetric information sent from a sender to multiple receivers. Subset Information from a sender received by only a subset of the receivers.

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

In the whole document, there are many requirements that apply to all E2E Profiles at the same time.Such requirements are defined as one requirement that applies to all profiles at the same time. In case some names are profile dependent, then XX notation is used: if in a requirement appears the string containing XX, then it is developed to strings with 01, 02, 04, 4m, 05, 06, 07, 7m, 11, 12, 22, and 44 respectively instead of XX. For example, E2E\_PXXCheck() develops to the following two E2E\_P01Check(),

15 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-15-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-15-5"></span>[3] E2E Protocol Specification

<span id="page-15-7"></span>[5] Requirements on Libraries AUTOSAR\_SRS\_Libraries

<span id="page-15-6"></span>[4] Requirements on E2E AUTOSAR\_RS\_E2E

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_PRS\_E2EProtocol

AUTOSAR\_SRS\_BSWGeneral

<span id="page-15-10"></span>[8] Requirements on System Template AUTOSAR\_RS\_SystemTemplate

<span id="page-15-9"></span>[7] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

<span id="page-15-11"></span>[9] Software Component Template

<span id="page-15-12"></span>[10] Specification of ECU Configuration

<span id="page-15-2"></span>**3.2 Related specification**

quired specification for E2ELibrary.

AUTOSAR\_TPS\_ECUConfiguration

General], which is also valid for E2ELibrary.

<span id="page-15-3"></span>[1] Glossary

<span id="page-15-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-15-4"></span>[2] General Specification of Basic Software Modules

<span id="page-15-8"></span>[6] General Requirements on Basic Software Modules

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-15-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

16 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-16-0"></span>**4 Constraints and assumptions**

General limitations regarding E2E protection and the detectable failure modes are described in [\[3,](#page-15-5) AUTOSAR PRS E2EProtocol]. E2E Profile 2 has in R4.2.1 a new setting offset. This offset can be configured in the system template. However, the E2E Profile 2 specification does not support the case when offset is different than 0. The specification of E2E Profile 2 will be fixed in a future AUTOSAR release, to support a

E2E Profile 1 in the "Double Data ID configuration"uses an implicit 2-byte Data ID, over which CRC8 is calculated. As a CRC over two different 2-byte numbers may result with the same CRC, some precautions must be taken by the user. See PRS\_E2E\_

E2E Profile 2 uses an implicit 1-byte Data ID, selected from a List of Data IDs depending on each value of the counter, for calculation of the CRC. See [\[3,](#page-15-5) AUTOSAR PRS E2EProtocol] for details on the usage and generation of DataIDList for E2E profile 2.

<span id="page-16-3"></span>**[SWS\_E2E\_00050]** dThe implementation of the E2E Library shall comply with the requirements for the development of safety-related software for the automotive domain.c

The ASIL assigned to the requirements implemented by the E2E library depends on the safety concept of a particular system. Depending on that application, the E2E Library at least may need to comply with an ASIL A, B, C or D development process. Therefore, it may be most efficient to develop the library according to the highest ASIL,

<span id="page-16-4"></span>**[SWS\_E2E\_00311]** dThe configuration of the E2E Library and of the code invoking it (e.g. E2E wrapper , E2E callouts , E2E transformer) shall be implemented and configured (including configuration options used from other subsystems, e.g. COM signal to I-PDU mapping) according to the requirements for the development of safety-

17 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-16-1"></span>**4.1 Limitations**

configurable offset.

*[\(RS\\_E2E\\_08527\)](#page-18-1)*

UC\_00072 and PRS\_E2E\_UC\_00073.

<span id="page-16-2"></span>**4.2 Implementation of the E2E Library**

which enables to use the same library for lower ASILs as well.

related software for the automotive domain.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-17-0"></span>**5 Dependencies to other modules**

<span id="page-17-3"></span>**[SWS\_E2E\_00048]** dE2E library shall be built of the following files: E2E.h (common header), E2E.c (implementation of common parts),E2E\_PXX.c (where XX: e.g. 01, 02, ... representing the profile) and E2E\_SM.c (for E2E state machine).c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-17-5"></span>**[SWS\_E2E\_00215]** dFiles E2E\_PXX.c and E2E.h shall contain implementation parts

The below requirement is redundant with above ones, but important to be stated ex-

<span id="page-17-4"></span>**[SWS\_E2E\_00115]** dE2E library files (i.e. E2E\_\*.\*) shall not include any RTE files.c

It is important to note that the function Crc\_CalculateCRC8 of CRC library / CRC routines have changed is functionality since R4.0, i.e. it is different in R3.2 and >=R4.0:

• The function has different start value and different XOR values (changed from

To have the same results of the functions E2E\_P01Protect() and E2E\_P01Check() in >=R4.0 and R3.2, while using differently functioning CRC library, E2E "compensates" different behavior of the CRC library. This results with different invocation of the CRC

18 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-17-1"></span>**5.1 Required file structure**

specific of each profile.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-17-2"></span>**5.2 Dependency on CRC library**

library by E2E library in >=R4.0 and R3.2.

• There is an additional parameter Crc\_IsFirstCall

This results with a different value of computed CRC of a given buffer.

plicitly:

*[\(RS\\_E2E\\_08528\)](#page-19-0)*

0x00 to OxFF).

[\[SWS\\_E2E\\_00050\]](#page-16-3) [\[SWS\\_E2E\\_00158\]](#page-84-2) [\[SWS\\_E2E\\_00160\]](#page-87-3) [\[SWS\\_E2E\\_00161\]](#page-89-2) [\[SWS\\_E2E\\_00166\]](#page-82-3) [\[SWS\\_E2E\\_00338\]](#page-92-3) [\[SWS\\_E2E\\_00339\]](#page-93-2) [\[SWS\\_E2E\\_00349\]](#page-95-1) [\[SWS\\_E2E\\_00350\]](#page-94-1) [\[SWS\\_E2E\\_00373\]](#page-92-4) [\[SWS\\_E2E\\_00379\]](#page-90-1) [\[SWS\\_E2E\\_00382\]](#page-85-1) [\[SWS\\_E2E\\_00385\]](#page-83-2) [\[SWS\\_E2E\\_00387\]](#page-87-4) [\[SWS\\_E2E\\_00390\]](#page-84-3) [\[SWS\\_E2E\\_00391\]](#page-89-3) [\[SWS\\_E2E\\_00393\]](#page-105-2) [\[SWS\\_E2E\\_00446\]](#page-101-2) [\[SWS\\_E2E\\_00447\]](#page-102-2) [\[SWS\\_E2E\\_00449\]](#page-103-1) [\[SWS\\_E2E\\_00450\]](#page-104-2) [\[SWS\\_E2E\\_00452\]](#page-104-3) [\[SWS\\_E2E\\_00455\]](#page-106-1) [\[SWS\\_E2E\\_00457\]](#page-107-2) [\[SWS\\_E2E\\_00458\]](#page-108-1) [\[SWS\\_E2E\\_00460\]](#page-109-1) [\[SWS\\_E2E\\_00546\]](#page-110-3) [\[SWS\\_E2E\\_00547\]](#page-110-4) [\[SWS\\_E2E\\_00548\]](#page-112-2) [\[SWS\\_E2E\\_00549\]](#page-112-3) [\[SWS\\_E2E\\_00550\]](#page-113-1) [\[SWS\\_E2E\\_00572\]](#page-131-1) [\[SWS\\_E2E\\_00573\]](#page-132-2) [\[SWS\\_E2E\\_00574\]](#page-132-3) [\[SWS\\_E2E\\_00575\]](#page-129-2) [\[SWS\\_E2E\\_00576\]](#page-130-2) [\[SWS\\_E2E\\_00577\]](#page-135-1) [\[SWS\\_E2E\\_00578\]](#page-136-2) [\[SWS\\_E2E\\_00579\]](#page-136-3) [\[SWS\\_E2E\\_00580\]](#page-133-2) [\[SWS\\_E2E\\_00581\]](#page-134-2) [\[SWS\\_E2E\\_00583\]](#page-88-1) [\[SWS\\_E2E\\_00584\]](#page-93-3) [\[SWS\\_E2E\\_00585\]](#page-102-3) [\[SWS\\_E2E\\_00586\]](#page-107-3) [\[SWS\\_E2E\\_00587\]](#page-130-3) [\[SWS\\_E2E\\_00588\]](#page-83-3) [\[SWS\\_E2E\\_00589\]](#page-134-3) [\[SWS\\_E2E\\_00590\]](#page-111-1) [\[SWS\\_E2E\\_91001\]](#page-99-2) [\[SWS\\_E2E\\_91002\]](#page-98-1) [\[SWS\\_E2E\\_91003\]](#page-99-3) [\[SWS\\_E2E\\_91004\]](#page-100-1) [\[SWS\\_E2E\\_91005\]](#page-96-3) [\[SWS\\_E2E\\_91006\]](#page-96-4) [\[SWS\\_E2E\\_91007\]](#page-97-1) [\[SWS\\_E2E\\_91012\]](#page-118-2) [\[SWS\\_E2E\\_91013\]](#page-118-3) [\[SWS\\_E2E\\_91014\]](#page-114-2) [\[SWS\\_E2E\\_91015\]](#page-115-2) [\[SWS\\_E2E\\_91016\]](#page-115-3) [\[SWS\\_E2E\\_91017\]](#page-117-1) [\[SWS\\_E2E\\_91018\]](#page-116-1) [\[SWS\\_E2E\\_91027\]](#page-137-2) [\[SWS\\_E2E\\_91028\]](#page-138-1) [\[SWS\\_E2E\\_91029\]](#page-139-2) [\[SWS\\_E2E\\_91030\]](#page-139-3) [\[SWS\\_E2E\\_91031\]](#page-140-1) [\[SWS\\_E2E\\_91032\]](#page-141-1) [\[SWS\\_E2E\\_91033\]](#page-61-1) [\[SWS\\_E2E\\_91034\]](#page-62-1) [\[SWS\\_E2E\\_91035\]](#page-63-3) [\[SWS\\_E2E\\_91036\]](#page-119-2) [\[SWS\\_E2E\\_91037\]](#page-120-1) [\[SWS\\_E2E\\_91038\]](#page-121-2) [\[SWS\\_E2E\\_91039\]](#page-121-3) [\[SWS\\_E2E\\_91040\]](#page-122-1) [\[SWS\\_E2E\\_91041\]](#page-123-1) [\[SWS\\_E2E\\_91059\]](#page-128-1) [\[SWS\\_E2E\\_91070\]](#page-146-1) [\[SWS\\_E2E\\_91071\]](#page-147-2) [\[SWS\\_E2E\\_91073\]](#page-64-1) [\[SWS\\_E2E\\_91074\]](#page-64-2) [\[SWS\\_E2E\\_91075\]](#page-65-1) [\[SWS\\_E2E\\_91076\]](#page-66-3) [\[SWS\\_E2E\\_91077\]](#page-76-1) [\[SWS\\_E2E\\_91078\]](#page-77-1) [\[SWS\\_E2E\\_91079\]](#page-77-2) [\[SWS\\_E2E\\_91080\]](#page-78-3) [\[SWS\\_E2E\\_91081\]](#page-124-3) [\[SWS\\_E2E\\_91082\]](#page-124-4) [\[SWS\\_E2E\\_91083\]](#page-125-1) [\[SWS\\_E2E\\_91084\]](#page-126-1) [\[SWS\\_E2E\\_91085\]](#page-127-2) [\[SWS\\_E2E\\_91086\]](#page-127-3) [\[SWS\\_E2E\\_91087\]](#page-128-2) [\[SWS\\_E2E\\_91088\]](#page-142-3) [\[SWS\\_E2E\\_91089\]](#page-142-4) [\[SWS\\_E2E\\_91090\]](#page-143-1) [\[SWS\\_E2E\\_91091\]](#page-144-1) [\[SWS\\_E2E\\_91092\]](#page-145-2) [\[SWS\\_E2E\\_91093\]](#page-145-3) [\[SWS\\_E2E\\_91094\]](#page-146-2) [\[UC\\_E2E\\_00304\]](#page-182-1)

[\[UC\\_E2E\\_00328\]](#page-183-1)

5

19 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

The following tables reference the requirements specified in [\[4,](#page-15-6) Requirements on E2E], [\[5,](#page-15-7) Requirements on Libraries], [\[6,](#page-15-8) General Requirements on Basic Software Modules] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

<span id="page-18-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

<span id="page-18-1"></span>**[RS\_E2E\_08527]** Implementation of E2E protocol shall fulfill ISO 26262

[\[SWS\\_E2E\\_00011\]](#page-31-3) [\[SWS\\_E2E\\_00017\]](#page-33-3) [\[SWS\\_E2E\\_00018\]](#page-34-2) [\[SWS\\_E2E\\_00020\]](#page-36-2) [\[SWS\\_E2E\\_00021\]](#page-37-0) [\[SWS\\_E2E\\_00033\]](#page-149-3) [\[SWS\\_E2E\\_00048\]](#page-17-3) [\[SWS\\_E2E\\_00110\]](#page-149-4) [\[SWS\\_E2E\\_00115\]](#page-17-4) [\[SWS\\_E2E\\_00152\]](#page-39-2) [\[SWS\\_E2E\\_00153\]](#page-40-1) [\[SWS\\_E2E\\_00154\]](#page-41-1) [\[SWS\\_E2E\\_00158\]](#page-84-2) [\[SWS\\_E2E\\_00160\]](#page-87-3) [\[SWS\\_E2E\\_00161\]](#page-89-2) [\[SWS\\_E2E\\_00166\]](#page-82-3) [\[SWS\\_E2E\\_00200\]](#page-35-1) [\[SWS\\_E2E\\_00215\]](#page-17-5) [\[SWS\\_E2E\\_00311\]](#page-16-4) [\[SWS\\_E2E\\_00314\]](#page-182-2) [\[SWS\\_E2E\\_00318\]](#page-192-0) [\[SWS\\_E2E\\_00319\]](#page-192-1) [\[SWS\\_E2E\\_00320\]](#page-197-0) [\[SWS\\_E2E\\_00321\]](#page-198-0) [\[SWS\\_E2E\\_00322\]](#page-192-2) [\[SWS\\_E2E\\_00323\]](#page-193-0) [\[SWS\\_E2E\\_00324\]](#page-197-1) [\[SWS\\_E2E\\_00325\]](#page-198-1) [\[SWS\\_E2E\\_00334\]](#page-43-2) [\[SWS\\_E2E\\_00335\]](#page-44-2) [\[SWS\\_E2E\\_00336\]](#page-45-1) [\[SWS\\_E2E\\_00337\]](#page-45-2) [\[SWS\\_E2E\\_00338\]](#page-92-3) [\[SWS\\_E2E\\_00339\]](#page-93-2) [\[SWS\\_E2E\\_00349\]](#page-95-1) [\[SWS\\_E2E\\_00350\]](#page-94-1) [\[SWS\\_E2E\\_00353\]](#page-148-3) [\[SWS\\_E2E\\_00370\]](#page-148-4) [\[SWS\\_E2E\\_00371\]](#page-147-3) [\[SWS\\_E2E\\_00373\]](#page-92-4) [\[SWS\\_E2E\\_00378\]](#page-94-2) [\[SWS\\_E2E\\_00379\]](#page-90-1) [\[SWS\\_E2E\\_00380\]](#page-90-2) [\[SWS\\_E2E\\_00381\]](#page-91-0) [\[SWS\\_E2E\\_00382\]](#page-85-1) [\[SWS\\_E2E\\_00383\]](#page-86-0) [\[SWS\\_E2E\\_00384\]](#page-87-5) [\[SWS\\_E2E\\_00386\]](#page-83-4) [\[SWS\\_E2E\\_00387\]](#page-87-4) [\[SWS\\_E2E\\_00388\]](#page-88-2) [\[SWS\\_E2E\\_00389\]](#page-85-2) [\[SWS\\_E2E\\_00390\]](#page-84-3) [\[SWS\\_E2E\\_00391\]](#page-89-3) [\[SWS\\_E2E\\_00392\]](#page-89-4) [\[SWS\\_E2E\\_00393\]](#page-105-2) [\[SWS\\_E2E\\_00437\]](#page-49-2) [\[SWS\\_E2E\\_00438\]](#page-50-2) [\[SWS\\_E2E\\_00439\]](#page-51-1) [\[SWS\\_E2E\\_00440\]](#page-51-2) [\[SWS\\_E2E\\_00441\]](#page-52-2) [\[SWS\\_E2E\\_00443\]](#page-53-2) [\[SWS\\_E2E\\_00444\]](#page-53-3) [\[SWS\\_E2E\\_00445\]](#page-54-1) [\[SWS\\_E2E\\_00446\]](#page-101-2) [\[SWS\\_E2E\\_00447\]](#page-102-2) [\[SWS\\_E2E\\_00449\]](#page-103-1) [\[SWS\\_E2E\\_00450\]](#page-104-2) [\[SWS\\_E2E\\_00451\]](#page-104-4) [\[SWS\\_E2E\\_00452\]](#page-104-3) [\[SWS\\_E2E\\_00455\]](#page-106-1) [\[SWS\\_E2E\\_00456\]](#page-106-2) [\[SWS\\_E2E\\_00457\]](#page-107-2) [\[SWS\\_E2E\\_00458\]](#page-108-1) [\[SWS\\_E2E\\_00459\]](#page-108-2) [\[SWS\\_E2E\\_00460\]](#page-109-1) [\[SWS\\_E2E\\_00476\]](#page-86-1) [\[SWS\\_E2E\\_00477\]](#page-91-1) [\[SWS\\_E2E\\_00542\]](#page-56-2) [\[SWS\\_E2E\\_00544\]](#page-55-2) [\[SWS\\_E2E\\_00545\]](#page-56-3) [\[SWS\\_E2E\\_00546\]](#page-110-3) [\[SWS\\_E2E\\_00547\]](#page-110-4) [\[SWS\\_E2E\\_00548\]](#page-112-2) [\[SWS\\_E2E\\_00549\]](#page-112-3) [\[SWS\\_E2E\\_00550\]](#page-113-1) [\[SWS\\_E2E\\_00551\]](#page-111-2) [\[SWS\\_E2E\\_00552\]](#page-113-2) [\[SWS\\_E2E\\_00555\]](#page-130-4) [\[SWS\\_E2E\\_00556\]](#page-132-4) [\[SWS\\_E2E\\_00557\]](#page-133-3) [\[SWS\\_E2E\\_00558\]](#page-133-4) [\[SWS\\_E2E\\_00559\]](#page-134-4) [\[SWS\\_E2E\\_00560\]](#page-136-4) [\[SWS\\_E2E\\_00561\]](#page-137-3) [\[SWS\\_E2E\\_00562\]](#page-137-4) [\[SWS\\_E2E\\_00563\]](#page-68-1) [\[SWS\\_E2E\\_00564\]](#page-69-3) [\[SWS\\_E2E\\_00565\]](#page-67-1) [\[SWS\\_E2E\\_00567\]](#page-68-2) [\[SWS\\_E2E\\_00568\]](#page-71-1) [\[SWS\\_E2E\\_00569\]](#page-72-1) [\[SWS\\_E2E\\_00570\]](#page-70-1) [\[SWS\\_E2E\\_00571\]](#page-70-2) [\[SWS\\_E2E\\_00572\]](#page-131-1) [\[SWS\\_E2E\\_00573\]](#page-132-2) [\[SWS\\_E2E\\_00574\]](#page-132-3) [\[SWS\\_E2E\\_00575\]](#page-129-2) [\[SWS\\_E2E\\_00576\]](#page-130-2) [\[SWS\\_E2E\\_00577\]](#page-135-1) [\[SWS\\_E2E\\_00578\]](#page-136-2) [\[SWS\\_E2E\\_00579\]](#page-136-3) [\[SWS\\_E2E\\_00580\]](#page-133-2) [\[SWS\\_E2E\\_00581\]](#page-134-2) [\[SWS\\_E2E\\_00583\]](#page-88-1) [\[SWS\\_E2E\\_00584\]](#page-93-3) [\[SWS\\_E2E\\_00585\]](#page-102-3) [\[SWS\\_E2E\\_00586\]](#page-107-3) [\[SWS\\_E2E\\_00587\]](#page-130-3) [\[SWS\\_E2E\\_00588\]](#page-83-3) [\[SWS\\_E2E\\_00589\]](#page-134-3) [\[SWS\\_E2E\\_00590\]](#page-111-1) [\[SWS\\_E2E\\_00591\]](#page-57-1) [\[SWS\\_E2E\\_10002\]](#page-140-2) [\[SWS\\_E2E\\_10004\]](#page-120-2) [\[SWS\\_E2E\\_10005\]](#page-122-2) [\[SWS\\_E2E\\_91021\]](#page-46-2)

5

5

20 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

4

**Requirement Description Satisfied by**

<span id="page-19-0"></span>**[RS\_E2E\_08528]** E2E protocol shall provide different E2E profiles

[\[SWS\\_E2E\\_91023\]](#page-73-2) [\[SWS\\_E2E\\_91024\]](#page-74-2) [\[SWS\\_E2E\\_91025\]](#page-74-3) [\[SWS\\_E2E\\_91026\]](#page-75-3) [\[SWS\\_E2E\\_91027\]](#page-137-2) [\[SWS\\_E2E\\_91028\]](#page-138-1) [\[SWS\\_E2E\\_91042\]](#page-61-2) [\[SWS\\_E2E\\_91053\]](#page-125-2) [\[SWS\\_E2E\\_91059\]](#page-128-1) [\[SWS\\_E2E\\_91060\]](#page-129-3) [\[SWS\\_E2E\\_91063\]](#page-143-2) [\[SWS\\_E2E\\_91068\]](#page-146-3) [\[SWS\\_E2E\\_91070\]](#page-146-1) [\[SWS\\_E2E\\_91071\]](#page-147-2) [\[SWS\\_E2E\\_91072\]](#page-128-3) [\[SWS\\_E2E\\_91073\]](#page-64-1) [\[SWS\\_E2E\\_91074\]](#page-64-2) [\[SWS\\_E2E\\_91075\]](#page-65-1) [\[SWS\\_E2E\\_91076\]](#page-66-3) [\[SWS\\_E2E\\_91077\]](#page-76-1) [\[SWS\\_E2E\\_91078\]](#page-77-1) [\[SWS\\_E2E\\_91079\]](#page-77-2) [\[SWS\\_E2E\\_91080\]](#page-78-3) [\[SWS\\_E2E\\_91081\]](#page-124-3) [\[SWS\\_E2E\\_91082\]](#page-124-4) [\[SWS\\_E2E\\_91083\]](#page-125-1) [\[SWS\\_E2E\\_91084\]](#page-126-1) [\[SWS\\_E2E\\_91085\]](#page-127-2) [\[SWS\\_E2E\\_91086\]](#page-127-3) [\[SWS\\_E2E\\_91087\]](#page-128-2) [\[SWS\\_E2E\\_91088\]](#page-142-3) [\[SWS\\_E2E\\_91089\]](#page-142-4) [\[SWS\\_E2E\\_91090\]](#page-143-1) [\[SWS\\_E2E\\_91091\]](#page-144-1) [\[SWS\\_E2E\\_91092\]](#page-145-2) [\[SWS\\_E2E\\_91093\]](#page-145-3) [\[SWS\\_E2E\\_91094\]](#page-146-2) [\[UC\\_E2E\\_00053\]](#page-162-4) [\[UC\\_E2E\\_00089\]](#page-164-1) [\[UC\\_E2E\\_00165\]](#page-185-0) [\[UC\\_E2E\\_00192\]](#page-187-0) [\[UC\\_E2E\\_00202\]](#page-151-3) [\[UC\\_E2E\\_00203\]](#page-151-4) [\[UC\\_E2E\\_00204\]](#page-151-5) [\[UC\\_E2E\\_00205\]](#page-151-6) [\[UC\\_E2E\\_00206\]](#page-155-1) [\[UC\\_E2E\\_00207\]](#page-155-2) [\[UC\\_E2E\\_00209\]](#page-156-0) [\[UC\\_E2E\\_00213\]](#page-172-1) [\[UC\\_E2E\\_00230\]](#page-152-0) [\[UC\\_E2E\\_00232\]](#page-153-1) [\[UC\\_E2E\\_00233\]](#page-156-1) [\[UC\\_E2E\\_00235\]](#page-162-5) [\[UC\\_E2E\\_00239\]](#page-175-2) [\[UC\\_E2E\\_00242\]](#page-175-3) [\[UC\\_E2E\\_00248\]](#page-176-0) [\[UC\\_E2E\\_00249\]](#page-169-1) [\[UC\\_E2E\\_00250\]](#page-230-1) [\[UC\\_E2E\\_00251\]](#page-231-1) [\[UC\\_E2E\\_00256\]](#page-175-4) [\[UC\\_E2E\\_00257\]](#page-175-5) [\[UC\\_E2E\\_00258\]](#page-163-4) [\[UC\\_E2E\\_00261\]](#page-188-1) [\[UC\\_E2E\\_00262\]](#page-189-0) [\[UC\\_E2E\\_00263\]](#page-190-0) [\[UC\\_E2E\\_00264\]](#page-191-0) [\[UC\\_E2E\\_00265\]](#page-193-1) [\[UC\\_E2E\\_00266\]](#page-194-0) [\[UC\\_E2E\\_00267\]](#page-195-0) [\[UC\\_E2E\\_00268\]](#page-196-0) [\[UC\\_E2E\\_00270\]](#page-231-2) [\[UC\\_E2E\\_00271\]](#page-168-1) [\[UC\\_E2E\\_00272\]](#page-175-6) [\[UC\\_E2E\\_00273\]](#page-175-7) [\[UC\\_E2E\\_00274\]](#page-174-0) [\[UC\\_E2E\\_00275\]](#page-175-8) [\[UC\\_E2E\\_00277\]](#page-159-1) [\[UC\\_E2E\\_00278\]](#page-159-2) [\[UC\\_E2E\\_00279\]](#page-183-2) [\[UC\\_E2E\\_00280\]](#page-184-0) [\[UC\\_E2E\\_00288\]](#page-169-2) [\[UC\\_E2E\\_00289\]](#page-176-1) [\[UC\\_E2E\\_00290\]](#page-232-0) [\[UC\\_E2E\\_00292\]](#page-169-3) [\[UC\\_E2E\\_00293\]](#page-182-3) [\[UC\\_E2E\\_00296\]](#page-187-1) [\[UC\\_E2E\\_00297\]](#page-188-2) [\[UC\\_E2E\\_00300\]](#page-185-1) [\[UC\\_E2E\\_00301\]](#page-185-2) [\[UC\\_E2E\\_00302\]](#page-180-1) [\[UC\\_E2E\\_00303\]](#page-181-0) [\[UC\\_E2E\\_00313\]](#page-31-4)

[\[SWS\\_E2E\\_00021\]](#page-37-0) [\[SWS\\_E2E\\_00022\]](#page-38-1) [\[SWS\\_E2E\\_00047\]](#page-31-5) [\[SWS\\_E2E\\_00154\]](#page-41-1) [\[SWS\\_E2E\\_00214\]](#page-42-1) [\[SWS\\_E2E\\_00336\]](#page-45-1) [\[SWS\\_E2E\\_00337\]](#page-45-2) [\[SWS\\_E2E\\_00439\]](#page-51-1) [\[SWS\\_E2E\\_00440\]](#page-51-2) [\[SWS\\_E2E\\_00444\]](#page-53-3) [\[SWS\\_E2E\\_00445\]](#page-54-1) [\[SWS\\_E2E\\_00542\]](#page-56-2) [\[SWS\\_E2E\\_00563\]](#page-68-1) [\[SWS\\_E2E\\_00564\]](#page-69-3) [\[SWS\\_E2E\\_00568\]](#page-71-1) [\[SWS\\_E2E\\_00569\]](#page-72-1) [\[SWS\\_E2E\\_00591\]](#page-57-1) [\[SWS\\_E2E\\_91008\]](#page-59-2) [\[SWS\\_E2E\\_91009\]](#page-60-3) [\[SWS\\_E2E\\_91019\]](#page-48-2) [\[SWS\\_E2E\\_91022\]](#page-48-3) [\[SWS\\_E2E\\_91025\]](#page-74-3) [\[SWS\\_E2E\\_91026\]](#page-75-3) [\[SWS\\_E2E\\_91035\]](#page-63-3) [\[SWS\\_E2E\\_91075\]](#page-65-1) [\[SWS\\_E2E\\_91076\]](#page-66-3) [\[SWS\\_E2E\\_91079\]](#page-77-2) [\[SWS\\_E2E\\_91080\]](#page-78-3)

4

4

**Requirement Description Satisfied by**

<span id="page-20-0"></span>**[RS\_E2E\_08534]** E2E protocol shall provide E2E

Check status to the application

5

21 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[\[SWS\\_E2E\\_00334\]](#page-43-2) [\[SWS\\_E2E\\_00335\]](#page-44-2) [\[SWS\\_E2E\\_00336\]](#page-45-1) [\[SWS\\_E2E\\_00338\]](#page-92-3) [\[SWS\\_E2E\\_00339\]](#page-93-2) [\[SWS\\_E2E\\_00349\]](#page-95-1) [\[SWS\\_E2E\\_00350\]](#page-94-1) [\[SWS\\_E2E\\_00373\]](#page-92-4) [\[SWS\\_E2E\\_00377\]](#page-93-4) [\[SWS\\_E2E\\_00378\]](#page-94-2) [\[SWS\\_E2E\\_00385\]](#page-83-2) [\[SWS\\_E2E\\_00393\]](#page-105-2) [\[SWS\\_E2E\\_00437\]](#page-49-2) [\[SWS\\_E2E\\_00438\]](#page-50-2) [\[SWS\\_E2E\\_00439\]](#page-51-1) [\[SWS\\_E2E\\_00440\]](#page-51-2) [\[SWS\\_E2E\\_00441\]](#page-52-2) [\[SWS\\_E2E\\_00443\]](#page-53-2) [\[SWS\\_E2E\\_00444\]](#page-53-3) [\[SWS\\_E2E\\_00445\]](#page-54-1) [\[SWS\\_E2E\\_00446\]](#page-101-2) [\[SWS\\_E2E\\_00447\]](#page-102-2) [\[SWS\\_E2E\\_00448\]](#page-102-4) [\[SWS\\_E2E\\_00449\]](#page-103-1) [\[SWS\\_E2E\\_00450\]](#page-104-2) [\[SWS\\_E2E\\_00451\]](#page-104-4) [\[SWS\\_E2E\\_00452\]](#page-104-3) [\[SWS\\_E2E\\_00453\]](#page-105-3) [\[SWS\\_E2E\\_00455\]](#page-106-1) [\[SWS\\_E2E\\_00456\]](#page-106-2) [\[SWS\\_E2E\\_00457\]](#page-107-2) [\[SWS\\_E2E\\_00458\]](#page-108-1) [\[SWS\\_E2E\\_00459\]](#page-108-2) [\[SWS\\_E2E\\_00460\]](#page-109-1) [\[SWS\\_E2E\\_00461\]](#page-109-2) [\[SWS\\_E2E\\_00542\]](#page-56-2) [\[SWS\\_E2E\\_00544\]](#page-55-2) [\[SWS\\_E2E\\_00545\]](#page-56-3) [\[SWS\\_E2E\\_00546\]](#page-110-3) [\[SWS\\_E2E\\_00547\]](#page-110-4) [\[SWS\\_E2E\\_00548\]](#page-112-2) [\[SWS\\_E2E\\_00549\]](#page-112-3) [\[SWS\\_E2E\\_00550\]](#page-113-1) [\[SWS\\_E2E\\_00551\]](#page-111-2) [\[SWS\\_E2E\\_00552\]](#page-113-2) [\[SWS\\_E2E\\_00584\]](#page-93-3) [\[SWS\\_E2E\\_00585\]](#page-102-3) [\[SWS\\_E2E\\_00586\]](#page-107-3) [\[SWS\\_E2E\\_00590\]](#page-111-1) [\[SWS\\_E2E\\_00592\]](#page-97-2) [\[SWS\\_E2E\\_00593\]](#page-100-2) [\[SWS\\_E2E\\_00594\]](#page-100-3) [\[SWS\\_E2E\\_00595\]](#page-101-3) [\[SWS\\_E2E\\_00596\]](#page-115-4) [\[SWS\\_E2E\\_00597\]](#page-118-4) [\[SWS\\_E2E\\_00598\]](#page-119-3) [\[SWS\\_E2E\\_00599\]](#page-119-4) [\[SWS\\_E2E\\_10001\]](#page-138-2) [\[SWS\\_E2E\\_10002\]](#page-140-2) [\[SWS\\_E2E\\_10004\]](#page-120-2) [\[SWS\\_E2E\\_10005\]](#page-122-2) [\[SWS\\_E2E\\_91001\]](#page-99-2) [\[SWS\\_E2E\\_91002\]](#page-98-1) [\[SWS\\_E2E\\_91003\]](#page-99-3) [\[SWS\\_E2E\\_91004\]](#page-100-1) [\[SWS\\_E2E\\_91005\]](#page-96-3) [\[SWS\\_E2E\\_91006\]](#page-96-4) [\[SWS\\_E2E\\_91007\]](#page-97-1) [\[SWS\\_E2E\\_91008\]](#page-59-2) [\[SWS\\_E2E\\_91010\]](#page-58-2) [\[SWS\\_E2E\\_91011\]](#page-59-3) [\[SWS\\_E2E\\_91012\]](#page-118-2) [\[SWS\\_E2E\\_91013\]](#page-118-3) [\[SWS\\_E2E\\_91014\]](#page-114-2) [\[SWS\\_E2E\\_91015\]](#page-115-2) [\[SWS\\_E2E\\_91016\]](#page-115-3) [\[SWS\\_E2E\\_91017\]](#page-117-1) [\[SWS\\_E2E\\_91018\]](#page-116-1) [\[SWS\\_E2E\\_91019\]](#page-48-2) [\[SWS\\_E2E\\_91020\]](#page-47-1) [\[SWS\\_E2E\\_91036\]](#page-119-2) [\[SWS\\_E2E\\_91037\]](#page-120-1) [\[SWS\\_E2E\\_91038\]](#page-121-2) [\[SWS\\_E2E\\_91039\]](#page-121-3) [\[SWS\\_E2E\\_91040\]](#page-122-1) [\[SWS\\_E2E\\_91041\]](#page-123-1) [\[SWS\\_E2E\\_91042\]](#page-61-2) [\[SWS\\_E2E\\_91059\]](#page-128-1)

[\[SWS\\_E2E\\_91070\]](#page-146-1)

[\[SWS\\_E2E\\_91060\]](#page-129-3)

[\[SWS\\_E2E\\_00032\]](#page-148-5)

[\[SWS\\_E2E\\_00340\]](#page-147-4) [\[SWS\\_E2E\\_00342\]](#page-79-1) [\[SWS\\_E2E\\_00343\]](#page-80-1) [\[SWS\\_E2E\\_00344\]](#page-81-1) [\[SWS\\_E2E\\_00347\]](#page-78-4) [\[SWS\\_E2E\\_00351\]](#page-95-2) [\[SWS\\_E2E\\_00352\]](#page-95-3) [\[SWS\\_E2E\\_00380\]](#page-90-2) [\[SWS\\_E2E\\_00381\]](#page-91-0) [\[SWS\\_E2E\\_00383\]](#page-86-0) [\[SWS\\_E2E\\_00384\]](#page-87-5) [\[SWS\\_E2E\\_00453\]](#page-105-3) [\[SWS\\_E2E\\_00454\]](#page-105-4) [\[SWS\\_E2E\\_00461\]](#page-109-2) [\[SWS\\_E2E\\_00462\]](#page-109-3) [\[SWS\\_E2E\\_00476\]](#page-86-1) [\[SWS\\_E2E\\_00477\]](#page-91-1) [\[SWS\\_E2E\\_00553\]](#page-113-3) [\[SWS\\_E2E\\_00554\]](#page-114-3) [\[SWS\\_E2E\\_00557\]](#page-133-3) [\[SWS\\_E2E\\_00558\]](#page-133-4) [\[SWS\\_E2E\\_00561\]](#page-137-3) [\[SWS\\_E2E\\_00562\]](#page-137-4) [\[SWS\\_E2E\\_10003\]](#page-141-2) [\[SWS\\_E2E\\_10006\]](#page-123-2) [\[SWS\\_E2E\\_10007\]](#page-123-3)

4

**Requirement Description Satisfied by**

inter-ECU communication of short to large data shall be provided

<span id="page-21-0"></span>**[RS\_E2E\_08539]** An E2E protection mechanism for

<span id="page-21-1"></span>**[RS\_E2E\_08548]** E2E protocol shall provide E2E

<span id="page-21-2"></span>**[SRS\_BSW\_00003]** All software modules shall provide

overall state to the application

version and identification information

5

22 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[\[SWS\\_E2E\\_00038\]](#page-161-2)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_00037\]](#page-161-3)

[\[SWS\\_E2E\\_00037\]](#page-161-3)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_00037\]](#page-161-3)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_00037\]](#page-161-3)

[\[SWS\\_E2E\\_00037\]](#page-161-3)

4

**Requirement Description Satisfied by**

horizontal interfaces

compiler dependent.

C 2012 Standard.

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

shall provide information about their dependency from faults, signal qualities, driver demands

component that is not required in the ECU shall be configurable at

5

23 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-22-5"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-22-6"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-22-7"></span>**[SRS\_BSW\_00006]** The source code of software modules

<span id="page-22-8"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

<span id="page-22-9"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

standard.

<span id="page-22-10"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic

<span id="page-22-4"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-22-0"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-22-11"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

<span id="page-22-12"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-22-13"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

modules

<span id="page-22-15"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a

<span id="page-22-3"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-22-2"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

pre-compile-time

the Basis-SW

plausibility checks

<span id="page-22-14"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-22-1"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

configuration

for human beings

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_00047\]](#page-31-5)

4

**Requirement Description Satisfied by**

used in the system

unambiguous name

inside the Basic Software Modules shall be compatible with the strategy

Modules shall be identified by an

Modules shall only import the necessary information

needed by other modules

Modules shall only export information

Modules shall use only AUTOSAR data types instead of native C data

<span id="page-23-6"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

<span id="page-23-8"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

<span id="page-23-12"></span><span id="page-23-11"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1) **[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

separate the interrupt frame definition

Module file shall provide version numbers in the header file

Basic Software Modules shall be enumerated according specific rules

Modules shall check passed API

routines and functions that are running in interrupt context shall be

<span id="page-23-17"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

Modules shall avoid the duplication of

5

24 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

instead of functions where source code is used and runtime is critical

parameters for validity

from the service routine

shall be compiler and platform

<span id="page-23-1"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-23-2"></span>**[SRS\_BSW\_00300]** All AUTOSAR Basic Software

<span id="page-23-3"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-23-4"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

<span id="page-23-5"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

types

<span id="page-23-7"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

<span id="page-23-9"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-23-10"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

<span id="page-23-13"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

<span id="page-23-14"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-23-15"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR

<span id="page-23-0"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-23-16"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-23-18"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

code

<span id="page-23-19"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

kept short

independent

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_00037\]](#page-161-3)

[\[SWS\\_E2E\\_00037\]](#page-161-3)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_00216\]](#page-31-6) [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

4

**Requirement Description Satisfied by**

strictly separate error and status

specified if it is called from interrupt

provide an XML file that contains the

<span id="page-24-7"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

<span id="page-24-1"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_E2E\\_00047\]](#page-31-5)

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

configuration of Basic SW modules shall be preferably in physical time

Modules shall provide at least a basic

instances of BSW drivers shall be in

constants shall be placed and organized in a standard type header

Modules shall allow the enabling/ disabling of detection and reporting of

and compiler specific scope shall be placed and organized in a single type

standard return type shall be defined

5

25 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

implemented by AUTOSAR Basic Software Modules shall be void

pre-compile configuration

set of module files

development errors.

methods to map objects

all needed informations

<span id="page-24-4"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-24-6"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

<span id="page-24-8"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-24-0"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-24-9"></span>**[SRS\_BSW\_00341]** Module documentation shall contains

even mixed

<span id="page-24-11"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

<span id="page-24-2"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

unit

<span id="page-24-3"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-24-12"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-24-13"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-24-14"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-24-16"></span>**[SRS\_BSW\_00351]** Encapsulation of compiler specific

<span id="page-24-17"></span>**[SRS\_BSW\_00353]** All integer type definitions of target

header

<span id="page-24-18"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-24-19"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-24-15"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-24-10"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

information

context or not

meta data

<span id="page-24-5"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_00049\]](#page-31-7) [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

4

**Requirement Description Satisfied by**

Modules callback functions shall avoid return types other than void if

callback functions are allowed to

Modules shall not return specific development error codes via the API

AUTOSAR Basic Software Module shall be named according the defined

provide a readable module vendor

module identifier in the header file and in the module XML description

stored in memory shall be placed into

specifications shall specify which other configuration files from other modules they use at least in the

specifications shall specify at least in the description which other modules

<span id="page-25-12"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

configuration and conditions for

configuration parameters that are defined for the same object

<span id="page-25-15"></span>**[SRS\_BSW\_00389]** Containers shall have names [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

<span id="page-25-18"></span><span id="page-25-17"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1) **[SRS\_BSW\_00393]** Parameters shall have a range [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

> specifications shall specify the scope of the configuration parameters

> > 5

26 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-25-1"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

<span id="page-25-0"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

possible

<span id="page-25-2"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-25-3"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

identification

a module specific types

<span id="page-25-5"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-25-6"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-25-7"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-25-8"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-25-9"></span>**[SRS\_BSW\_00380]** Configuration parameters being

<span id="page-25-10"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-25-11"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-25-13"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-25-14"></span>**[SRS\_BSW\_00388]** Containers shall be used to group

<span id="page-25-16"></span>**[SRS\_BSW\_00390]** Parameter content shall be unique

<span id="page-25-19"></span>**[SRS\_BSW\_00394]** The Basic Software Module

separate c-files

description

they require

detecting an error

within the module

<span id="page-25-4"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

have parameters

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

4

**Requirement Description Satisfied by**

specifications shall list all configuration parameter dependencies

specifications shall specify the supported configuration classes for changing values and multiplicities for

pre-compile time are fixed before

achieved on object code basis in the stage after compiling and before

multiple sets of parameters after code has been loaded and started

of configuration parameters shall be

specifications shall specify for each parameter/container whether it supports different values or multiplicity in different configuration

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

Modules configuration parameters shall be named according to a

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

5

27 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

post-build configuration

separate segment and shall be loaded after the code

each parameter/container

compilation starts

<span id="page-26-0"></span>**[SRS\_BSW\_00395]** The Basic Software Module

<span id="page-26-1"></span>**[SRS\_BSW\_00396]** The Basic Software Module

<span id="page-26-2"></span>**[SRS\_BSW\_00397]** The configuration parameters in

<span id="page-26-3"></span>**[SRS\_BSW\_00398]** The link-time configuration is

linking

<span id="page-26-4"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located in a

<span id="page-26-5"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-26-6"></span>**[SRS\_BSW\_00401]** Documentation of multiple instances

available

<span id="page-26-7"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

sets

<span id="page-26-10"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-26-11"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-26-12"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-26-13"></span>**[SRS\_BSW\_00408]** All AUTOSAR Basic Software

<span id="page-26-14"></span>**[SRS\_BSW\_00409]** All production code error ID symbols

<span id="page-26-15"></span>**[SRS\_BSW\_00410]** Compiler switches shall have defined values

implementation

specific naming rule

<span id="page-26-9"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-26-8"></span>**[SRS\_BSW\_00403]** The Basic Software Module

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

4

**Requirement Description Satisfied by**

Modules shall apply a naming rule for enabling/disabling the existence of

instances of BSW modules shall be

configuration structure as single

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

<span id="page-27-14"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

processing functions for read/receive and write/transmit data path

allowed to be called from task bodies provided by the BSW Scheduler

possibility to define RAM segments which are not to be initialized during

5

28 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

of schedulable objects

between BSW modules

description template

initialized shall be configurable

<span id="page-27-0"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-27-1"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-27-3"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-27-4"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-27-5"></span>**[SRS\_BSW\_00417]** Software which is not part of the

<span id="page-27-6"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration

c-file

<span id="page-27-7"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

<span id="page-27-8"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

<span id="page-27-9"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-27-10"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-27-11"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

<span id="page-27-12"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and

<span id="page-27-13"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

sequence

<span id="page-27-15"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-27-16"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-27-17"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

<span id="page-27-18"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

a wait state

<span id="page-27-2"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

4

**Requirement Description Satisfied by**

the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

BSW Modules Implementing Autosar

requirements from other modules

Application Software shall return a

module shall return immediately

<span id="page-28-9"></span><span id="page-28-8"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1) **[SRS\_BSW\_00453]** BSW Modules shall be harmonized [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

if concurrent access to these

parameter of category DATA\_ REFERENCE shall be available.

to harmonize BSW Modules

software components shall be invoked by the Basis SW

<span id="page-28-13"></span>**[SRS\_BSW\_00458]** Classification of production errors [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

execute a service offered by a BSW module in different partitions

<span id="page-28-15"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

shall satisfy all interfaces requested

shall have unique requirement Id /

sensitive regardless of the filesystem

two files so that they only differ by the

5

29 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

by the generic module

in which they are used

cases of their letters

called by BswM or EcuM

<span id="page-28-0"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts

<span id="page-28-1"></span>**[SRS\_BSW\_00440]** The callback function invocation by

<span id="page-28-2"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-28-3"></span>**[SRS\_BSW\_00447]** Standardizing Include file structure of

Service

<span id="page-28-5"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by Autosar

<span id="page-28-6"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

<span id="page-28-10"></span>**[SRS\_BSW\_00454]** An alternative interface without a

<span id="page-28-12"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-28-14"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-28-16"></span>**[SRS\_BSW\_00461]** Modules called by generic modules

<span id="page-28-17"></span>**[SRS\_BSW\_00462]** All Standardized Autosar Interfaces

number

prototypes

<span id="page-28-19"></span>**[SRS\_BSW\_00464]** File names shall be considered case

<span id="page-28-20"></span>**[SRS\_BSW\_00465]** It shall not be allowed to name any

<span id="page-28-21"></span>**[SRS\_BSW\_00466]** Classification of extended production errors

<span id="page-28-22"></span>**[SRS\_BSW\_00467]** The init / deinit services shall only be

<span id="page-28-18"></span>**[SRS\_BSW\_00463]** Naming convention of callout

<span id="page-28-11"></span>**[SRS\_BSW\_00456]** A Header file shall be defined in order

<span id="page-28-7"></span>**[SRS\_BSW\_00451]** Hardware registers shall be protected

Std\_ReturnType

registers occur

<span id="page-28-4"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

4

**Requirement Description Satisfied by**

production errors

production errors

specified in C99

production errors and extended

of production errors - the ability to heal from previously detected

errors with the same root cause.

<span id="page-29-4"></span>**[SRS\_BSW\_00473]** Classification of transient faults [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

AUTOSAR BSW modules shall be

<span id="page-29-6"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

errors shall follow a naming rule

<span id="page-29-0"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-29-1"></span>**[SRS\_BSW\_00470]** Execution frequency of production error detection

<span id="page-29-3"></span>**[SRS\_BSW\_00472]** Avoid detection of two production

<span id="page-29-7"></span>**[SRS\_BSW\_00479]** Interfaces for handling request from external devices

<span id="page-29-8"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-29-9"></span>**[SRS\_BSW\_00481]** Invalid configuration set selection

<span id="page-29-11"></span>**[SRS\_BSW\_00483]** BSW Modules shall handle buffer

<span id="page-29-12"></span>**[SRS\_LIBS\_00001]** The functional behavior of each

<span id="page-29-10"></span>**[SRS\_BSW\_00482]** Get version information function shall

configurable

<span id="page-29-13"></span>**[SRS\_LIBS\_00002]** A library shall be operational before

SW-Cs

<span id="page-29-14"></span>**[SRS\_LIBS\_00003]** A library shall be operational until the shutdown

<span id="page-29-15"></span>**[SRS\_LIBS\_00004]** Using libraries shall not pass through a port interface

<span id="page-29-16"></span>**[SRS\_LIBS\_00005]** Each library shall provide one header

<span id="page-29-18"></span>**[SRS\_LIBS\_00008]** For a given function prototype name,

<span id="page-29-20"></span>**[SRS\_LIBS\_00010]** A library shall define its own specific

AUTOSAR

shall be allowed

<span id="page-29-21"></span>**[SRS\_LIBS\_00011]** All function names and type names

<span id="page-29-22"></span>**[SRS\_LIBS\_00012]** Passing parameters with structure

follow a naming rule

alignments internally

library functions shall not be

file with its public interface

AUTOSAR final release

<span id="page-29-17"></span>**[SRS\_LIBS\_00007]** Using a library should be documented [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

<span id="page-29-19"></span>**[SRS\_LIBS\_00009]** All library functions shall be re-entrant [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

types in the library header file if and only if they are not yet defined by

shall start with "Library short name\_"

5

30 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

the behavior and the parameters shall not evolve once it is a part of an

all BSW modules and application

<span id="page-29-5"></span>**[SRS\_BSW\_00477]** The functional interfaces of

<span id="page-29-2"></span>**[SRS\_BSW\_00471]** Do not cause dead-locks on detection

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

[\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

4

**Requirement Description Satisfied by**

check at runtime of the value of input parameters, shall be listed in SWS

microcontroller so that the library code is shared between all callers

library available on the market

different calculation methods, optimizing either performance or

step-by-step-wise calculation of a

standard generator polynomials

current standards of CRC calculation

**Table 6.1: RequirementsTracing**

31 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-30-3"></span>**[SRS\_LIBS\_00017]** Usage of macros should be avoided [\[SWS\\_E2E\\_NA\\_00294\]](#page-235-1)

<span id="page-30-0"></span>**[SRS\_LIBS\_00013]** The error cases, resulting in the

<span id="page-30-1"></span>**[SRS\_LIBS\_00015]** It shall be possible to configure the

<span id="page-30-2"></span>**[SRS\_LIBS\_00016]** A SW-C may use a non-AUTOSAR

<span id="page-30-4"></span>**[SRS\_LIBS\_00018]** A library function may only call library functions

memory usage

large data block

<span id="page-30-5"></span>**[SRS\_LIBS\_08518]** The CRC Library shall provide

<span id="page-30-6"></span>**[SRS\_LIBS\_08521]** All CRC routines shall allow

<span id="page-30-7"></span>**[SRS\_LIBS\_08525]** The CRC library shall support the

<span id="page-30-8"></span>**[SRS\_LIBS\_08526]** The CRC Library shall support

Libraries have no configuration and therefore a tracing of development errors cannot be disabled or enabled. Thus, there is no possibility to classify errors detected by libraryinternal mechanisms as development or production errors. Moreover, Libraries cannot call BSW modules (e.g. DEM or DET). Therefore, the errors detected by library-internal mechanisms are reported to callers synchronously. Note that both CRC Library and

<span id="page-31-7"></span>**[SWS\_E2E\_00049]** dThe E2E library shall not contain library-internal mechanisms for

<span id="page-31-3"></span>**[SWS\_E2E\_00011]** dThe E2E Library shall report errors detected by library-internal

<span id="page-31-6"></span>**[SWS\_E2E\_00216]** dThe E2E Library shall not call BSW modules for error reporting (in particular DEM and DET), nor for any other purpose. The E2E Library shall not call

mechanisms to callers of E2E functions through return value.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

The following error flags for errors shall be used by all E2E Library functions:

*Type of error Related error code Error value* At least one pointer parameter is a NULL pointer E2E\_E\_INPUTERR\_NULL 0x13

Function executed in wrong state E2E\_E\_WRONGSTATE 0x1A

column "How do caller of E2E shall handle it".c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

c*[\(SRS\\_BSW\\_00337,](#page-24-1) [SRS\\_BSW\\_00323,](#page-23-0) [RS\\_E2E\\_08534\)](#page-20-0)* The range 0x80..0xFE is foreseen only for extending the AUTOSAR profiles with vendor specific return values.

<span id="page-31-4"></span>**[UC\_E2E\_00313]** dThe caller of the E2E functions E2E\_PXXProtect() / E2E\_ PXXCheck() shall handle the errors/stati defined in SWS\_E2E\_00047 according to the

In other words, the E2E libary does not define any integration errors for itself. However, the caller of E2E library uses the return values of E2E functions and does the

32 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_E\_INPUTERR\_WRONG 0x17

E2E\_E\_INTERR 0x19

E2E Library are not BSW Modules; Libraries are allowed to call each other.

error detection to be traced as development errors.c*[\(SRS\\_BSW\\_00369\)](#page-25-0)*

<span id="page-31-0"></span>**7 Functional specification**

<span id="page-31-1"></span>**7.1 Error classification**

RTE.c*[\(SRS\\_BSW\\_00339\)](#page-24-0)*

<span id="page-31-2"></span>**7.1.1 Development Errors**

At least one input parameter is erroneous, e.g. out

An internal library error has occurred (e.g. error detected by program flow monitoring, violated

corresponding error handling.

<span id="page-31-5"></span>**[SWS\_E2E\_00047]** d

invariant or postcondition)

of range

<span id="page-32-0"></span>**7.1.2 Runtime Errors**

<span id="page-32-1"></span>**7.1.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-32-2"></span>**7.1.4 Production Errors**

There are no production errors.

<span id="page-32-3"></span>**7.1.5 Extended Production Errors**

33 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-33-0"></span>**8 API specification**

<span id="page-33-1"></span>**8.1 Imported types**

<span id="page-33-3"></span>**[SWS\_E2E\_00017]** d

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

following rules:

<span id="page-33-2"></span>**8.2 Type definitions**

• The offset is in bits,

CRC with bit offset 0

Std

This chapter specifies the API of E2E Library.

provided by table specification items (e.g. [\[SWS\\_E2E\\_00386\]](#page-83-4)).

*Module Header File Imported Type*

Members of the configuration structures (e.g. in [Figure](#page-34-3) [8.1\)](#page-34-3) are in alphabetical order. However, for implementation, the sequence of members of this data structure is

In this chapter, all types and #defines included from the following files are listed:

Std\_Types.h Std\_MessageResultType Std\_Types.h Std\_MessageTypeType Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

This chapter defines the data types defined by E2E Library that are visible to the callers.

Some attributes shown below define data offset. The offset is defined according to the

• Within a byte, bits are numbered from 0 upwards, with bit 0 being the least signif-

MSB LSB

icant bit (regardless of the microcontroller or bus endianness).

Data[0] 7 6 5 4 3 2 1 0

Data[1] 15 14 13 12 11 10 9 8

Data[2] 23 22 21 20 19 18 17 16 User data with bit offset 20 User data with bit offset 16

34 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

User data with bit offset 12 Counter with offset 8

Example 1 - Counter with bit offset = 8 on MSB microcontroller:

Note: Since AUTOSAR 4.1.1, type names were renamed. If an existing application using E2E Library requires compatibility of interfaces to previous release versions, then

<span id="page-34-3"></span>**Figure 8.1: E2E Profile 1 configuration**

*Comment* Bit offset of Counter in MSB first order. CounterOffset shall be a

*Comment* Bit offset of CRC (i.e. since \*Data) in MSB first order. The offset shall

*Comment* A unique identifier, for protection against masquerading. There are

"Configuration constraints on Data IDs".

5

35 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-34-4"></span>multiple of 4. In variants 1A, 1B, and 1C, CounterOffset is 8.

be a multiple of 8. In variants 1A, 1B, and 1C, CRCOffset is 0.

some constraints on the selection of ID values, described in section

the header file E2E.h shall contain following type definitions:

«structure» E2E\_P01Types::E2E\_P01ConfigType

typedef E2E\_P01ProtectStateType E2E\_P01SenderStateType;

typedef E2E\_P01CheckStateType E2E\_P01ReceiverStateType;

typedef E2E\_P01CheckStatusType E2E\_P01ReceiverStatusType;

<span id="page-34-0"></span>**8.2.1 E2E Profile 1 types**

- CounterOffset: uint16 - CRCOffset: uint16 - DataID: uint16

- SyncCounterInit: uint8

<span id="page-34-2"></span>**[SWS\_E2E\_00018]** d

*Elements*

*Kind* Structure

- DataIDMode: E2E\_P01DataIDMode - DataIDNibbleOffset: uint16 - DataLength: uint16 - MaxDeltaCounterInit: uint8 - MaxNoNewOrRepeatedData: uint8

<span id="page-34-1"></span>**8.2.1.1 E2E\_P01ConfigType**

*Name* E2E\_P01ConfigType

CounterOffset

CRCOffset

DataID

DataIDNibbleOffset

*Type* uint16

*Type* uint16

*Type* uint16

*Type* uint16

Protection Library AUTOSAR CP R22-11

«enumeration» E2E\_P01Types:: E2E\_P01DataIDMode E2E\_P01\_DATAID\_BOTH = 0 E2E\_P01\_DATAID\_ALT = 1 E2E\_P01\_DATAID\_LOW = 2 E2E\_P01\_DATAID\_NIBBLE = 3

is used by E2E Library only if DataIDMode = E2E\_P01\_DATAID\_

For DataIDMode different than E2E\_P01\_DATAID\_NIBBLE, Data IDNibbleOffset shall be initialized to 0 (even if it is ignored by E2E

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounterInit is 1, then at the next reception the receiver can accept Counters with values 2 and 3, but

Note that if the receiver does not receive new Data at a consecutive

does not expect to exceed under normal communication conditions.

that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected behavior of

configuration) This is used in E2E variant 1A.

read, then the receiver increments the tolerance by 1.

*Comment* The maximum amount of missing or repeated Data which the receiver

*Comment* Number of Data required for validating the consistency of the counter

a received counter.

Note: The values for the enumeration constants are specified on the associated UML

*Range* E2E\_P01\_DATAID\_BOTH 0 Two bytes are included in the CRC (double ID

<span id="page-35-2"></span>5

36 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 1. For each transmitted Data, there is an instance of this typedef.

4

Library).

not 4.

*Type* [E2E\\_P01DataIDMode](#page-35-2)

*Type* uint16

*Type* uint8

MaxNoNewOrRepeatedData *Type* uint8

*Type* uint8

SyncCounterInit

*Available via* E2E.h

<span id="page-35-0"></span>**8.2.1.2 E2E\_P01DataIDMode**

*Name* E2E\_P01DataIDMode

*Kind* Enumeration

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-35-1"></span>**[SWS\_E2E\_00200]** d

diagram.

DataIDMode

DataLength

MaxDeltaCounterInit

*Comment* Bit offset of the low nibble of the high byte of Data ID. This parameter

*Comment* Inclusion mode of ID in CRC computation (both bytes, alternating, or

low byte only of ID included).

*Comment* Length of data, in bits. The value shall be a multiple of 8.

*Comment* Initial maximum allowed gap between two counter values of two

NIBBLE (otherwise it is ignored by E2E Library).

4

*Description* The Data ID is two bytes long in E2E Profile 1. There are four inclusion modes how the implicit

two-byte Data ID is included in the one-byte CRC.

*Available via* E2E.h

<span id="page-36-0"></span>**8.2.1.3 E2E\_P01ProtectStateType**

*Name* E2E\_P01ProtectStateType

<span id="page-36-1"></span>**8.2.1.4 E2E\_P01CheckStateType**

Counter

*Type* uint8

*Description* State of the sender for a Data protected with E2E Profile 1.

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-36-2"></span>**[SWS\_E2E\_00020]** d

*Elements*

to 0x10.

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

E2E\_P01\_DATAID\_ALT 1 One of the two bytes byte is included,

1B.

E2E\_P01\_DATAID\_LOW 2 Only the low byte is included, the high byte is

E2E\_P01\_DATAID\_NIBBLE 3 The low byte is included in the implicit CRC

*Comment* Counter to be used for protecting the next Data. The initial value is 0,

Note: The values for the enumeration constants are specified on the associated UML diagram. Note that in previous SWS E2E versions, E2E\_P01STATUS\_OK was equal

37 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-36-3"></span>which means that the first Data will have the counter 0. After the protection by the Counter, the Counter is incremented modulo 0xF. The value 0xF is skipped (after 0xE the next is 0x0), as 0xF value represents the error value. The four high bits are always 0.

Protection Library AUTOSAR CP R22-11

alternating high and low byte, depending on parity of the counter (alternating ID configuration). For an even counter, the low byte is included. For an odd counter, the high byte is included. This is used in E2E variant

never used. This is applicable if the IDs in a

calculation, the low nibble of the high byte is transmitted along with the data (i.e. it is explicitly included), the high nibble of the high byte is not used. This is applicable for the IDs up to 12 bits. This is used in E2E variant 1C.

particular system are 8 bits.

«enumeration» E2E\_P01Types::E2E\_P01CheckStatusType

 E2E\_P01STATUS\_OK = 0x00 E2E\_P01STATUS\_NONEWDATA = 0x01 E2E\_P01STATUS\_WRONGCRC = 0x02 E2E\_P01STATUS\_SYNC = 0x03 E2E\_P01STATUS\_INITIAL = 0x04 E2E\_P01STATUS\_REPEATED = 0x08 E2E\_P01STATUS\_OKSOMELOST = 0x20 E2E\_P01STATUS\_WRONGSEQUENCE = 0x40

**Figure 8.2: E2E Profile 1 check state type**

*Comment* Counter value most recently received. If no data has been yet

*Comment* MaxDeltaCounter specifies the maximum allowed difference between

*Comment* If true means that no correct data (with correct Data ID and CRC) has

*Comment* Indicates to E2E Library that a new data is available for Library to be

*Comment* Number of data (messages) lost since reception of last valid one. This

*Comment* Result of the verification of the Data, determined by the Check

*Comment* Number of Data required for validating the consistency of the counter

E2E Library.

*Type* [E2E\\_P01CheckStatusType](#page-38-2)

function.

a received counter.

5

38 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

updated with the value received.

<span id="page-37-1"></span>received, then the value is 0x0. After each reception, the counter is

two counter values of consecutively received valid messages.

been yet received after the receiver initialization or reinitialization.

checked. This attribute is set by the E2E Library caller, and not by the

attribute is set only if Status equals E2E\_P01STATUS\_OK or E2E\_ P01STATUS\_OKSOMELOST. For other values of Status, the value of LostData is undefined. E2E\_P01CheckStatusType Status Result of the

that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected behavior of

verification of the Data, determined by the Check function.

«structure» E2E\_P01Types::E2E\_P01CheckStateType

+ LastValidCounter: uint8 + LostData: uint8 + MaxDeltaCounter: uint8 + NewDataAvailable: boolean + NoNewOrRepeatedDataCounter: uint8 + Status: E2E\_P01CheckStatusType

+ SyncCounter: uint8 + WaitForFirstData: boolean

<span id="page-37-0"></span>**[SWS\_E2E\_00021]** d

*Elements*

*Kind* Structure

*Name* E2E\_P01CheckStateType

LastValidCounter

MaxDeltaCounter

WaitForFirstData

NewDataAvailable

LostData

Status

SyncCounter

*Type* uint8

*Type* uint8

*Type* boolean

*Type* boolean

*Type* uint8

*Type* uint8

NoNewOrRepeatedDataCounter

*Type* uint8

according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_ OKSOMELOST. This means that no Data has

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

to communication medium, but 1. the CRC is incorrect (applicable for all E2E Profile 1 configurations) or 2. the low nibble of the high byte of Data ID is incorrect (applicable only for E2E Profile 1 with E2E\_P01DataIDMode

been lost since the last correct data

reception.

masquerade.

E2E\_P01STATUS\_SYNC 0x03 NOT VALID: The new data has been received

E2E\_P01STATUS\_INITIAL 0x04 Initial: The new data has been received

5

39 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

0x01 Error: the Check function has been invoked

0x02 Error: The data has been received according

= E2E\_P01\_DATAID\_NIBBLE).

counter is not finalized yet.

0x08 Error: The new data has been received

The two above errors can be a result of corruption, incorrect addressing or

after detection of an unexpected behavior of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the

according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be verified yet.

according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_ INITIAL, \_OK, or \_OKSOMELOST.

4

*Description* State of the receiver for a Data protected with E2E Profile 1.

*Available via* E2E.h

<span id="page-38-1"></span>**[SWS\_E2E\_00022]** d

*Range*

*Kind* Enumeration

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)*

<span id="page-38-0"></span>**8.2.1.5 E2E\_P01CheckStatusType**

*Name* E2E\_P01CheckStatusType

E2E\_P01STATUS\_ NONEWDATA

E2E\_P01STATUS\_ WRONGCRC

E2E\_P01STATUS\_ REPEATED

*Comment* Amount of consecutive reception cycles in which either (1) there was no new data, or (2) when the data was repeated.

<span id="page-38-2"></span>E2E\_P01STATUS\_OK 0x00 OK: The new data has been received

0x20 OK: The new data has been received

0x40 Error: The new data has been received

last correct/initial reception.

according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter = Max DeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the configured tolerance range.

according to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many Data in the sequence have been probably lost since the

4

*Description* Result of the verification of the Data in E2E Profile 1, determined by the Check function.

Since AUTOSAR 4.1.1, type names were renamed. If an existing application using E2E Library requires compatibility of interfaces to previous release versions, then the

*Comment* Length of Data, in bits. The value shall be a multiple of 8.

5

40 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_P01STATUS\_ OKSOMELOST

E2E\_P01STATUS\_ WRONGSEQUENCE

header file E2E.h shall contain following type definitions:

typedef E2E\_P02ProtectStateType E2E\_P02SenderStateType;

typedef E2E\_P02CheckStateType E2E\_P02ReceiverStateType;

*Type* uint16

*Size* 16

*Type* Array of uint8

typedef E2E\_P02CheckStatusType E2E\_P02ReceiverStatusType;

*Available via* E2E.h

<span id="page-39-0"></span>**8.2.2 E2E Profile 2 types**

<span id="page-39-1"></span>**8.2.2.1 E2E\_P02ConfigType**

*Name* E2E\_P02ConfigType

<span id="page-39-3"></span>DataLength

DataIDList

<span id="page-39-2"></span>**[SWS\_E2E\_00152]** d

*Elements*

*Kind* Structure

c*[\(RS\\_E2E\\_08534\)](#page-20-0)*

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounterInit is 1, then at the next reception the receiver can accept Counters with values 2 and 3, but

Note that if the receiver does not receive new Data at a consecutive

does not expect to exceed under normal communication conditions.

that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected behavior of

read, then the receiver increments the tolerance by 1.

*Comment* The maximum amount of missing or repeated Data which the receiver

*Comment* Number of Data required for validating the consistency of the counter

It shall be: 0 <= Offset <= DataLength-(2\*8).

*Comment* Counter to be used for protecting the Data. The initial value is 0. As

counter value 1

41 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-40-2"></span>the counter is incremented before sending, the first Data will have the

a received counter.

*Comment* Offset of the E2E header in the Data[] array in bits.

*Description* Non-modifiable configuration of the data element sent over an RTE port, for E2E profile 2. The position of the counter and CRC is not configurable in profile 2.

4

masquerading.

not 4.

MaxDeltaCounterInit

*Type* uint8

MaxNoNewOrRepeatedData *Type* uint8

*Type* uint8

*Type* uint16

SyncCounterInit

Offset

<span id="page-40-0"></span>**8.2.2.2 E2E\_P02ProtectStateType**

*Name* E2E\_P02ProtectStateType

Counter

*Type* uint8

*Description* State of the sender for a Data protected with E2E Profile 2.

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-40-1"></span>**[SWS\_E2E\_00153]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Comment* An array of appropriately chosen Data IDs for protection against

*Comment* Initial maximum allowed gap between two counter values of two

«enumeration» E2E\_P02Types::E2E\_P02CheckStatusType

 E2E\_P02STATUS\_OK = 0x00 E2E\_P02STATUS\_NONEWDATA = 0x01 E2E\_P02STATUS\_WRONGCRC = 0x02 E2E\_P02STATUS\_SYNC = 0x03 E2E\_P02STATUS\_INITIAL = 0x04 E2E\_P02STATUS\_REPEATED = 0x08 E2E\_P02STATUS\_OKSOMELOST = 0x20 E2E\_P02STATUS\_WRONGSEQUENCE = 0x40

Note that in previous SWS E2E versions, E2E\_P02STATUS\_OK was equal to 0x10.

<span id="page-41-2"></span>**Figure 8.3: E2E Profile 2 check state**

*Comment* Counter of last valid received message.

E2E Library.

*Type* [E2E\\_P02CheckStatusType](#page-42-2)

function.

a received counter.

5

42 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* MaxDeltaCounter specifies the maximum allowed difference between

*Comment* If true means that no correct data (with correct Data ID and CRC) has

*Comment* Indicates to E2E Library that a new data is available for Library to be

*Comment* Number of data (messages) lost since reception of last valid one.

*Comment* Result of the verification of the Data, determined by the Check

*Comment* Number of Data required for validating the consistency of the counter

two counter values of consecutively received valid messages.

been yet received after the receiver initialization or reinitialization.

checked. This attribute is set by the E2E Library caller, and not by the

that must be received with a valid counter (i.e. counter within the allowed lock-in range) after the detection of an unexpected behavior of

<span id="page-41-0"></span>**8.2.2.3 E2E\_P02CheckStateType**

«structure» E2E\_P02Types::E2E\_P02CheckStateType

*Name* E2E\_P02CheckStateType

LastValidCounter

MaxDeltaCounter

WaitForFirstData

NewDataAvailable

LostData

Status

SyncCounter

*Type* uint8

*Type* uint8

*Type* boolean

*Type* boolean

*Type* uint8

*Type* uint8

NoNewOrRepeatedDataCounter

*Type* uint8

+ LastValidCounter: uint8 + LostData: uint8 + MaxDeltaCounter: uint8 + NewDataAvailable: boolean + NoNewOrRepeatedDataCounter: uint8 + Status: E2E\_P02CheckStatusType

+ SyncCounter: uint8 + WaitForFirstData: boolean

<span id="page-41-1"></span>**[SWS\_E2E\_00154]** d

*Elements*

*Kind* Structure

according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_ OKSOMELOST. This means that no Data has

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

to communication medium, but the CRC is

after detection of an unexpected behavior of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the

according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be verified yet.

according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_ INITIAL, \_OK, or \_OKSOMELOST.

been lost since the last correct data

reception.

incorrect.

E2E\_P02STATUS\_SYNC 0x03 NOT VALID: The new data has been received

E2E\_P02STATUS\_INITIAL 0x04 Initial: The new data has been received

5

43 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

0x01 Error: the Check function has been invoked

0x02 Error: The data has been received according

counter is not finalized yet.

0x08 Error: The new data has been received

4

Note: The values for the enumeration constants are specified on the associated UML

<span id="page-42-2"></span>E2E\_P02STATUS\_OK 0x00 OK: The new data has been received

*Description* State of the sender for a Data protected with E2E Profile 2.

*Available via* E2E.h

<span id="page-42-1"></span>**[SWS\_E2E\_00214]** d

*Kind* Enumeration

diagram.

*Range*

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)*

<span id="page-42-0"></span>**8.2.2.4 E2E\_P02CheckStatusType**

*Name* E2E\_P02CheckStatusType

E2E\_P02STATUS\_ NONEWDATA

E2E\_P02STATUS\_ WRONGCRC

E2E\_P02STATUS\_ REPEATED

*Comment* Amount of consecutive reception cycles in which either (1) there was no new data, or (2) when the data was repeated.

0x20 OK: The new data has been received

0x40 Error: The new data has been received

last correct/initial reception.

according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter =Max DeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the configured tolerance range.

according to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many Data in the sequence have been probably lost since the

4

*Description* Result of the verification of the Data in E2E Profile 2, determined by the Check function.

«structure» E2E\_P04Types:: E2E\_P04ConfigType

**Figure 8.4: E2E Profile 4 configuration**

*Comment* A system-unique identifier of the Data.

5

44 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

+ DataID: uint32 + MaxDataLength: uint16 + MaxDeltaCounter: uint16 + MinDataLength: uint16 + Offset: uint16

E2E\_P02STATUS\_ OKSOMELOST

E2E\_P02STATUS\_ WRONGSEQUENCE

*Available via* E2E.h

<span id="page-43-0"></span>**8.2.3 E2E Profile 4 types**

<span id="page-43-1"></span>**8.2.3.1 E2E\_P04ConfigType**

*Name* E2E\_P04ConfigType

<span id="page-43-3"></span>DataID

Offset

*Type* uint32

*Type* uint16

<span id="page-43-2"></span>**[SWS\_E2E\_00334]** d

*Elements*

*Kind* Structure

c*[\(RS\\_E2E\\_08534\)](#page-20-0)*

Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(12\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written

4

Length.

DataLength.

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 4. For each transmitted Data, there is an instance of this typedef.

MinDataLength

MaxDataLength

MaxDeltaCounter

*Available via* E2E.h

<span id="page-44-2"></span>**[SWS\_E2E\_00335]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-44-0"></span>**8.2.3.2 E2E\_P04ProtectStateType**

*Name* E2E\_P04ProtectStateType

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-44-1"></span>**8.2.3.3 E2E\_P04CheckStateType**

UML diagram (not in the table).

Counter

*Type* uint16

*Description* State of the sender for a Data protected with E2E Profile 4.

*Type* uint16

*Type* uint16

*Type* uint16

*Comment* Bit offset of the first bit of the E2E header from the beginning of the

to Byte 1, the low Byte is written to Byte 2.

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Max

*Comment* Counter to be used for protecting the next Data. The initial value is 0,

not reported to the caller.

Note: The values for the enumeration constants are specified only on the associated

45 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-44-3"></span>which means that in the first cycle, Counter is 0. Each time E2E\_ P04Protect() is called, it increments the counter up to 0xFF'FF. After the maximum value is reached, the next value is 0x0. The overflow is

*Comment* Maximum allowed gap between two counter values of two

The value shall be <= 4096\*8 (4kB) and shall be >= 12\*8.

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

«enumeration» E2E\_P04Types::E2E\_P04CheckStatusType

+ E2E\_P04STATUS\_OKSOMELOST = 0x20 + E2E\_P04STATUS\_REPEATED = 0x08 + E2E\_P04STATUS\_NONEWDATA = 0x01 + E2E\_P04STATUS\_WRONGSEQUENCE = 0x40

+ E2E\_P04STATUS\_OK = 0x00

+ E2E\_P04STATUS\_ERROR = 0x07

Attributes

*Comment* Result of the verification of the Data in this cycle, determined by the

E2E\_P04STATUS\_OK 0x00 OK: the checks of the Data in this cycle were

E2E\_P04STATUS\_ERROR 0x07 Error: error not related to counters occurred

5

46 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

successful (including counter check, which

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_

(e.g. wrong crc, wrong length, wrong options,

were successful, with the exception of the

was incremented by 1).

<span id="page-45-3"></span>0x01 Error: the Check function has been invoked

P04STATUS\_REPEATED.

wrong Data ID).

repetition.

0x08 Error: the checks of the Data in this cycle

**Figure 8.5: E2E Profile 4 check state**

<span id="page-45-4"></span>Check function.

*Comment* Counter of the data in previous cycle.

*Type* [E2E\\_P04CheckStatusType](#page-45-3)

*Type* uint16

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08534\)](#page-20-0)*

E2E\_P04STATUS\_ NONEWDATA

E2E\_P04STATUS\_ REPEATED

*Description* State of the reception on one single Data protected with E2E Profile 4.

«structure» E2E\_P04Types:: E2E\_P04CheckStateType

+ Status: E2E\_P04CheckStatusType

*Name* E2E\_P04CheckStateType

<span id="page-45-0"></span>**8.2.3.4 E2E\_P04CheckStatusType**

*Name* E2E\_P04CheckStatusType

Status

Counter

+ Counter: uint16

<span id="page-45-1"></span>**[SWS\_E2E\_00336]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

<span id="page-45-2"></span>**[SWS\_E2E\_00337]** d

*Range*

*Kind* Enumeration

0x20 OK: the checks of the Data in this cycle were

configured delta).

allowed delta

0x40 Error: the checks of the Data in this cycle

successful (including counter check, which was incremented within the allowed

were successful, with the exception of counter jump, which changed more than the

4

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)* Note that the status E2E\_P04STATUS\_ERROR

«structure» E2E::E2E\_P04mTypes:: E2E\_P04mConfigType

<span id="page-46-3"></span>**Figure 8.6: E2E Profile 4m configuration**

*Comment* A system-unique identifier of the Data.

Length.

5

47 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Bit offset of the first bit of the E2E header from the beginning of the

to Byte 1, the low Byte is written to Byte 2.

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData

The value shall be <= 4096\*8 (4kB) and shall be >= 16\*8

Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(12\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written

+ DataID: uint32 + MaxDataLength: uint16 + MaxDeltaCounter: uint16 + MinDataLength: uint16 + Offset: uint16

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 4.

E2E\_P04STATUS\_ OKSOMELOST

E2E\_P04STATUS\_ WRONGSEQUENCE

is new (with respect to E2E Profiles 1 and 2).

*Available via* E2E.h

<span id="page-46-0"></span>**8.2.4 E2E Profile 4m types**

<span id="page-46-2"></span>**[SWS\_E2E\_91021]** d

*Elements*

*Kind* Structure

<span id="page-46-1"></span>**8.2.4.1 E2E\_P04mConfigType**

*Name* E2E\_P04mConfigType

DataID

Offset

MinDataLength

MaxDataLength

*Type* uint32

*Type* uint16

*Type* uint16

*Type* uint16

DataLength. The value shall be <= 4096\*8 (4kB) and it shall be >= Min

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

4

DataLength

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 4m. For each transmitted Data, there is an instance of this typedef.

> «structure» E2E::E2E\_P04mTypes:: E2E\_P04mProtectStateType + Counter: uint16

**Figure 8.7: E2E Profile 4m Protect state type**

reported to the caller.

48 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Counter to be used for protecting the next Data. The initial value is 0,

<span id="page-47-2"></span>which means that in the first cycle, Counter is 0. Each time E2E\_P04m Protect() is called, it increments the counter up to 0xFF'FF. After the maximum value is reached, the next value is 0x0. The overflow is not

MaxDeltaCounter

*Available via* E2E.h

<span id="page-47-0"></span>**8.2.4.2 E2E\_P04mProtectStateType**

*Name* E2E\_P04mProtectStateType

Counter

*Type* uint16

*Description* State of the sender for a Data protected with E2E Profile 4m.

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-47-1"></span>**[SWS\_E2E\_91020]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08539\)](#page-21-0)*

*Type* uint16

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Min

*Comment* Maximum allowed gap between two counter values of two

«enumeration» E2E::E2E\_P04mTypes::E2E\_P04mCheckStatusType

 E2E\_P04MSTATUS\_OKSOMELOST = 0x20 E2E\_P04MSTATUS\_REPEATED = 0x08 E2E\_P04MSTATUS\_NONEWDATA = 0x01 E2E\_P04MSTATUS\_WRONGSEQUENCE = 0x40

<span id="page-48-4"></span>0x01 Error: the Check function has been invoked

P04STATUS\_REPEATED.

0x07 Error: error not related to counters occurred

0x08 Error: the checks of the Data in this cycle

wrong Data ID).

repetition.

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_

(e.g. wrong crc, wrong length, wrong options,

were successful, with the exception of the

E2E\_P04MSTATUS\_OK = 0x00

E2E\_P04MSTATUS\_ERROR = 0x07

*Comment* Result of the verification of the Data in this cycle, determined by the

**Figure 8.8: E2E Profile 4m check state**

<span id="page-48-5"></span>Check function.

*Comment* Counter of the data in previous cycle.

*Type* [E2E\\_P04mCheckStatusType](#page-48-4)

<span id="page-48-0"></span>**8.2.4.3 E2E\_P04mCheckStateType**

+ Counter: uint16

<span id="page-48-2"></span>**[SWS\_E2E\_91019]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

<span id="page-48-3"></span>**[SWS\_E2E\_91022]** d

*Range*

*Kind* Enumeration

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08534\)](#page-20-0)*

<span id="page-48-1"></span>**8.2.4.4 E2E\_P04mCheckStatusType**

*Name* E2E\_P04mCheckStatusType

E2E\_P04MSTATUS\_ NONEWDATA

E2E\_P04MSTATUS\_

E2E\_P04MSTATUS\_ REPEATED

ERROR

«structure» E2E::E2E\_P04mTypes:: E2E\_P04mCheckStateType

+ Status: E2E\_P04mCheckStatusType

*Name* E2E\_P04mCheckStateType

Status

Counter

*Type* uint16

*Description* State of the reception on one single Data protected with E2E Profile 4m.

E2E\_P04MSTATUS\_OK 0x00 –

5

49 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

0x20 OK: the checks of the Data in this cycle were

configured delta).

allowed delta

0x40 Error: the checks of the Data in this cycle

successful (including counter check, which was incremented within the allowed

were successful, with the exception of counter jump, which changed more than the

4

c*[\(RS\\_E2E\\_08534\)](#page-20-0)* Note that the status E2E\_P04MSTATUS\_ERROR is new (with re-

«structure» E2E\_P05Types:: E2E\_P05ConfigType

**Figure 8.9: E2E Profile 5 configuration**

*Comment* Bit offset of the first bit of the E2E header from the beginning of the

the high Byte is written to Byte 2.

<span id="page-49-3"></span>Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= DataLength-(3\*8). Example: If Offset equals 8, then the low byte of the E2E Crc (16 bit) is written to Byte 1,

The Length shall be <= 4096\*8 (4KB) and shall be >= 3\*8

+ DataID: uint16 + DataLength: uint16 + MaxDeltaCounter: uint8 + Offset: uint16

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 4m.

E2E\_P04MSTATUS\_ OKSOMELOST

E2E\_P04MSTATUS\_ WRONGSEQUENCE

*Available via* E2E.h

spect to E2E Profiles 1 and 2).

<span id="page-49-0"></span>**8.2.5 E2E Profile 5 types**

<span id="page-49-2"></span>**[SWS\_E2E\_00437]** d

*Elements*

*Kind* Structure

*Name* E2E\_P05ConfigType

Offset

DataLength

DataID

MaxDeltaCounter

*Type* uint16

*Type* uint16

*Type* uint16

*Type* uint8

*Comment* Length of data, in bits

*Comment* A system-unique identifier of the Data

5

50 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-49-1"></span>**8.2.5.1 E2E\_P05ConfigType**

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

4

«structure» E2E\_P05Types:: E2E\_P05ProtectStateType + Counter: uint8

**Figure 8.10: E2E Profile 5 Protect state type**

Note: The values for the enumeration constants are specified only on the associated

**Figure 8.11: E2E Profile 5 Check state type**

51 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Counter to be used for protecting the next Data. The initial value is 0,

Attributes

<span id="page-50-3"></span>which means that in the first cycle, Counter is 0. Each time E2E\_ P05Protect() is called, it increments the counter up to 0xFF.

> «enumeration» E2E\_P05Types::E2E\_P05CheckStatusType

+ E2E\_P05STATUS\_WRONGSEQUENCE = 0x40 + E2E\_P05STATUS\_REPEATED = 0x08 + E2E\_P05STATUS\_OKSOMELOST = 0x20

+ E2E\_P05STATUS\_NONEWDATA = 0x01 + E2E\_P05STATUS\_ERROR = 0x07

+ E2E\_P05STATUS\_OK = 0x00

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 5. For each transmitted Data, there is an instance of this typedef.

*Available via* E2E.h

<span id="page-50-2"></span>**[SWS\_E2E\_00438]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-50-0"></span>**8.2.5.2 E2E\_P05ProtectStateType**

*Name* E2E\_P05ProtectStateType

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-50-1"></span>**8.2.5.3 E2E\_P05CheckStateType**

UML diagram (not in the table).

«structure» E2E\_P05Types:: E2E\_P05CheckStateType

+ Status: E2E\_P05CheckStatusType

+ Counter: uint8

Counter

*Type* uint8

*Description* State of the sender for a Data protected with E2E Profile 5.

*Comment* Maximum allowed gap between two counter values of two

<span id="page-51-1"></span>**[SWS\_E2E\_00439]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

<span id="page-51-2"></span>**[SWS\_E2E\_00440]** d

*Range*

*Kind* Enumeration

*Available via* E2E.h

*Name* E2E\_P05CheckStateType

<span id="page-51-0"></span>**8.2.5.4 E2E\_P05CheckStatusType**

*Name* E2E\_P05CheckStatusType

Status

Counter

*Type* uint8

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08534\)](#page-20-0)*

E2E\_P05STATUS\_ NONEWDATA

E2E\_P05STATUS\_ REPEATED

E2E\_P05STATUS\_ OKSOMELOST

E2E\_P05STATUS\_ WRONGSEQUENCE

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08534\)](#page-20-0)*

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 5.

52 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Type* [E2E\\_P05CheckStatusType](#page-51-3)

<span id="page-51-4"></span>Check function.

*Comment* Counter of the data in previous cycle.

*Description* Description: State of the reception on one single Data protected with E2E Profile 5.

*Comment* Result of the verification of the Data in this cycle, determined by the

E2E\_P05STATUS\_OK 0x00 OK: the checks of the Data in this cycle were

E2E\_P05STATUS\_ERROR 0x07 Error: error not related to counters occurred

successful (including counter check, which

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_

was incremented by 1).

<span id="page-51-3"></span>0x01 Error: the Check function has been invoked

P05STATUS\_REPEATED.

0x08 Error: the checks of the Data in this cycle

0x20 OK: the checks of the Data in this cycle were

configured delta).

allowed delta

0x40 Error: the checks of the Data in this cycle

repetition.

(e.g. wrong crc, wrong length).

were successful, with the exception of the

successful (including counter check, which was incremented within the allowed

were successful, with the exception of counter jump, which changed more than the

«structure» E2E\_P06Types:: E2E\_P06ConfigType

**Figure 8.12: E2E Profile 6 configuration**

*Comment* Bit offset of the first bit of the E2E header from the beginning of the

Byte 1, the low Byte is written to Byte 2.

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Max

*Comment* Maximum allowed gap between two counter values of two

<span id="page-52-3"></span>Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(5\*8). Example: If Offset equals 8, then the high byte of the E2E Crc (16 bit) is written to

The MinDataLength shall be <= 4096\*8 (4KB) and shall be >= 5\*8

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

+ DataID: uint16 + MaxDataLength: uint16 + MaxDeltaCounter: uint8 + MinDataLength: uint16 + Offset: uint16

Length.

DataLength.

*Comment* A system-unique identifier of the Data

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 6. For each transmitted Data, there is an instance of this typedef.

53 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-52-0"></span>**8.2.6 E2E Profile 6 types**

<span id="page-52-2"></span>**[SWS\_E2E\_00441]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

*Name* E2E\_P06ConfigType

Offset

MinDataLength

MaxDataLength

MaxDeltaCounter

DataID

*Type* uint16

*Type* uint16

*Type* uint16

*Type* uint16

*Type* uint8

<span id="page-52-1"></span>**8.2.6.1 E2E\_P06ConfigType**

«structure» E2E\_P06Types:: E2E\_P06ProtectStateType + Counter: uint8

**Figure 8.13: E2E Profile 6 Protect state type**

reported to the caller.

Note: The values for the enumeration constants are specified only on the associated

**Figure 8.14: E2E Profile 6 Check state type**

<span id="page-53-5"></span>Check function.

5

54 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Type* [E2E\\_P06CheckStatusType](#page-54-2)

*Comment* Counter to be used for protecting the next Data. The initial value is 0,

Attributes

*Comment* Result of the verification of the Data in this cycle, determined by the

<span id="page-53-4"></span>which means that in the first cycle, Counter is 0. Each time E2E\_ P06Protect() is called, it increments the counter up to 0xFF. After the maximum value is reached, the next value is 0x0. The overflow is not

> «enumeration» E2E\_P06Types::E2E\_P06CheckStatusType

+ E2E\_P06STATUS\_WRONGSEQUENCE = 0x40 + E2E\_P06STATUS\_REPEATED = 0x08 + E2E\_P06STATUS\_OKSOMELOST = 0x20

+ E2E\_P06STATUS\_NONEWDATA = 0x01 + E2E\_P06STATUS\_ERROR = 0x07

+ E2E\_P06STATUS\_OK = 0x00

<span id="page-53-0"></span>**8.2.6.2 E2E\_P06ProtectStateType**

*Name* E2E\_P06ProtectStateType

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-53-1"></span>**8.2.6.3 E2E\_P06CheckStateType**

«structure» E2E\_P06Types:: E2E\_P06CheckStateType

+ Status: E2E\_P06CheckStatusType

*Name* E2E\_P06CheckStateType

Status

Counter

UML diagram (not in the table).

+ Counter: uint8

<span id="page-53-3"></span>**[SWS\_E2E\_00444]** d

*Elements*

*Kind* Structure

Counter

*Type* uint8

*Description* State of the sender for a Data protected with E2E Profile 6.

<span id="page-53-2"></span>**[SWS\_E2E\_00443]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

4

E2E\_P06STATUS\_OK 0x00 OK: the checks of the Data in this cycle were

E2E\_P06STATUS\_ERROR 0x07 Error: error not related to counters occurred

successful (including counter check, which

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_

was incremented by 1).

<span id="page-54-2"></span>0x01 Error: the Check function has been invoked

P06STATUS\_REPEATED.

0x08 Error: the checks of the Data in this cycle

0x20 OK: the checks of the Data in this cycle were

configured delta).

allowed delta

0x40 Error: the checks of the Data in this cycle

repetition.

(e.g. wrong crc, wrong length).

were successful, with the exception of the

successful (including counter check, which was incremented within the allowed

were successful, with the exception of counter jump, which changed more than the

*Comment* Counter of the data in previous cycle.

*Type* uint8

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08534\)](#page-20-0)*

E2E\_P06STATUS\_ NONEWDATA

E2E\_P06STATUS\_ REPEATED

E2E\_P06STATUS\_ OKSOMELOST

E2E\_P06STATUS\_ WRONGSEQUENCE

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08534\)](#page-20-0)*

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 6.

55 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Available via* E2E.h

<span id="page-54-1"></span>**[SWS\_E2E\_00445]** d

*Range*

*Kind* Enumeration

*Available via* E2E.h

<span id="page-54-0"></span>**8.2.6.4 E2E\_P06CheckStatusType**

*Name* E2E\_P06CheckStatusType

*Description* State of the reception on one single Data protected with E2E Profile 6.

«structure» E2E\_P07Types:: E2E\_P07ConfigType

<span id="page-55-3"></span>**Figure 8.15: E2E Profile 7 configuration**

*Comment* A system-unique identifier of the Data.

Length.

20\*8

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 7. For each transmitted Data, there is an instance of this typedef.

56 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Bit offset of the first bit of the E2E header from the beginning of the

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Min DataLength. The value shall be >= MinDataLength

*Comment* Maximum allowed gap between two counter values of two

to byte 1, the next byte is written to byte 2 and so on.

Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(20\*8). Example: If Offset equals 8, then the first byte of the E2E Length (32 bit) is written

The MinDataLength shall be <= 4.194.304\*8 (4MB) and shall be >=

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

+ DataID: uint32 + MaxDataLength: uint32 + MaxDeltaCounter: uint32 + MinDataLength: uint32 + Offset: uint32

<span id="page-55-0"></span>**8.2.7 E2E Profile 7 types**

<span id="page-55-2"></span>**[SWS\_E2E\_00544]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

*Name* E2E\_P07ConfigType

DataID

Offset

MinDataLength

MaxDataLength

MaxDeltaCounter

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

<span id="page-55-1"></span>**8.2.7.1 E2E\_P07ConfigType**

«structure» E2E\_P07Types:: E2E\_P07ProtectStateType + Counter: uint32

**Figure 8.16: E2E Profile 7 Protect state type**

Note: The values for the enumeration constants are specified only on the associated

**Figure 8.17: E2E Profile 7 Check state type**

<span id="page-56-5"></span>Check function.

5

57 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Type* [E2E\\_P07CheckStatusType](#page-57-2)

*Type* uint32

*Comment* Counter to be used for protecting the next Data. The initial value is 0,

Attributes

*Comment* Result of the verification of the Data in this cycle, determined by the

<span id="page-56-4"></span>which means that in the first cycle, Counter is 0. Each time E2E\_ P07Protect() is called, it increments the counter up to 0xFF'FF'FF'FF.

> «enumeration» E2E\_P07Types::E2E\_P07CheckStatusType

+ E2E\_P07STATUS\_OKSOMELOST = 0x20 + E2E\_P07STATUS\_REPEATED = 0x08 + E2E\_P07STATUS\_NONEWDATA = 0x01 + E2E\_P07STATUS\_WRONGSEQUENCE = 0x40

+ E2E\_P07STATUS\_OK = 0x00

+ E2E\_P07STATUS\_ERROR = 0x07

<span id="page-56-0"></span>**8.2.7.2 E2E\_P07ProtectStateType**

*Name* E2E\_P07ProtectStateType

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-56-1"></span>**8.2.7.3 E2E\_P07CheckStateType**

«structure» E2E\_P07Types:: E2E\_P07CheckStateType

+ Status: E2E\_P07CheckStatusType

*Name* E2E\_P07CheckStateType

Status

Counter

UML diagram (not in the table).

+ Counter: uint32

<span id="page-56-2"></span>**[SWS\_E2E\_00542]** d

*Elements*

*Kind* Structure

Counter

*Type* uint32

*Description* State of the sender for a Data protected with E2E Profile 7.

<span id="page-56-3"></span>**[SWS\_E2E\_00545]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

4 *Comment* Counter of the data in previous cycle.

E2E\_P07STATUS\_OK 0x00 OK: the checks of the Data in this cycle were

E2E\_P07STATUS\_ERROR 0x07 Error: error not related to counters occurred

successful (including counter check, which

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_

(e.g. wrong crc, wrong length, wrong options,

were successful, with the exception of the

successful (including counter check, which was incremented within the allowed

were successful, with the exception of counter jump, which changed more than the

was incremented by 1).

<span id="page-57-2"></span>0x01 Error: the Check function has been invoked

P07STATUS\_REPEATED.

wrong Data ID).

repetition.

0x08 Error: the checks of the Data in this cycle

0x20 OK: the checks of the Data in this cycle were

configured delta).

allowed delta

0x40 Error: the checks of the Data in this cycle

*Description* State of the reception on one single Data protected with E2E Profile 7.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08534\)](#page-20-0)*

E2E\_P07STATUS\_ NONEWDATA

E2E\_P07STATUS\_ REPEATED

E2E\_P07STATUS\_ OKSOMELOST

E2E\_P07STATUS\_ WRONGSEQUENCE

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 7.

58 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Available via* E2E.h

<span id="page-57-1"></span>**[SWS\_E2E\_00591]** d

*Range*

*Kind* Enumeration

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)*

<span id="page-57-0"></span>**8.2.7.4 E2E\_P07CheckStatusType**

*Name* E2E\_P07CheckStatusType

«structure» E2E::E2E\_P07mTypes:: E2E\_P07mConfigType

<span id="page-58-3"></span>**Figure 8.18: E2E Profile 7m configuration**

*Comment* A system-unique identifier of the Data.

Length.

DataLength.

Length

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 7m. For each transmitted Data, there is an instance of this typedef.

59 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Bit offset of the first bit of the E2E header from the beginning of the

to Byte 1, the low Byte is written to Byte 2.

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Min

*Comment* Maximum allowed gap between two counter values of two

The value shall be >= 24\*8 and <= MaxDataLength.

Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(24\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written

The value shall be <= 4194304\*8 (4MB) and it shall be >= MinData

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

+ DataID: uint32 + MaxDataLength: uint32 + MaxDeltaCounter: uint32 + MinDataLength: uint32 + Offset: uint32

<span id="page-58-0"></span>**8.2.8 E2E Profile 7m types**

<span id="page-58-2"></span>**[SWS\_E2E\_91010]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-58-1"></span>**8.2.8.1 E2E\_P07mConfigType**

*Name* E2E\_P07mConfigType

DataID

Offset

MinDataLength

MaxDataLength

MaxDeltaCounter

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

«structure» E2E::E2E\_P07mTypes:: E2E\_P07mProtectStateType + Counter: uint32

**Figure 8.19: E2E Profile 7m Protect state type**

*Comment* Counter to be used for protecting the next Data. The initial value is 0,

not reported to the caller.

**Figure 8.20: E2E Profile 7m Check state type**

<span id="page-59-5"></span>Check function.

60 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Counter of the data in previous cycle.

*Type* [E2E\\_P07mCheckStatusType](#page-60-4)

<span id="page-59-4"></span>which means that in the first cycle, Counter is 0. Each time E2E\_P07m Protect() is called, it increments the counter up to 0xFF'FF'FF'FF. After the maximum value is reached, the next value is 0x0. The overflow is

> «enumeration» E2E::E2E\_P07mTypes::E2E\_P07mCheckStatusType

> E2E\_P07MSTATUS\_OKSOMELOST = 0x20 E2E\_P07MSTATUS\_REPEATED = 0x08 E2E\_P07MSTATUS\_NONEWDATA = 0x01 E2E\_P07MSTATUS\_WRONGSEQUENCE = 0x40

E2E\_P07MSTATUS\_OK = 0x00

E2E\_P07MSTATUS\_ERROR = 0x07

*Comment* Result of the verification of the Data in this cycle, determined by the

<span id="page-59-0"></span>**8.2.8.2 E2E\_P07mProtectStateType**

*Name* E2E\_P07mProtectStateType

<span id="page-59-1"></span>**8.2.8.3 E2E\_P07mCheckStateType**

+ Counter: uint32

*Name* E2E\_P07mCheckStateType

Status

Counter

*Type* uint32

*Description* State of the reception on one single Data protected with E2E Profile 7m.

«structure» E2E::E2E\_P07mTypes:: E2E\_P07mCheckStateType

+ Status: E2E\_P07mCheckStatusType

Counter

*Type* uint32

*Description* State of the sender for a Data protected with E2E Profile 7m.

<span id="page-59-3"></span>**[SWS\_E2E\_91011]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-59-2"></span>**[SWS\_E2E\_91008]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08534\)](#page-20-0)*

successful (including counter check, which

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_

(e.g. wrong crc, wrong length, wrong options,

were successful, with the exception of the

successful (including counter check, which was incremented within the allowed

were successful, with the exception of counter jump, which changed more than the

was incremented by 1).

<span id="page-60-4"></span>0x01 Error: the Check function has been invoked

P07STATUS\_REPEATED.

0x07 Error: error not related to counters occurred

0x08 Error: the checks of the Data in this cycle

0x20 OK: the checks of the Data in this cycle were

configured delta).

allowed delta

0x40 Error: the checks of the Data in this cycle

wrong Data ID).

repetition.

E2E\_P07MSTATUS\_OK 0x00 OK: the checks of the Data in this cycle were

<span id="page-60-0"></span>**8.2.8.4 E2E\_P07mCheckStatusType**

*Name* E2E\_P07mCheckStatusType

E2E\_P07MSTATUS\_ NONEWDATA

E2E\_P07MSTATUS\_

E2E\_P07MSTATUS\_ REPEATED

E2E\_P07MSTATUS\_ OKSOMELOST

E2E\_P07MSTATUS\_ WRONGSEQUENCE

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 7m.

«structure» E2E::E2E\_P08Types:: E2E\_P08ConfigType

**Figure 8.21: E2E Profile 08 configuration**

61 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

+ DataID: uint32 + MaxDataLength: uint32 + MaxDeltaCounter: uint32 + MinDataLength: uint32 + Offset: uint32

ERROR

<span id="page-60-3"></span>**[SWS\_E2E\_91009]** d

*Range*

*Kind* Enumeration

*Available via* E2E.h

<span id="page-60-1"></span>**8.2.9 E2E Profile 8 types**

<span id="page-60-2"></span>**8.2.9.1 E2E\_P08ConfigType**

c*[\(RS\\_E2E\\_08534\)](#page-20-0)*

Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(16\*8). Example: If Offset equals 8, then the high byte of the E2E Length (32 bit) is written

<span id="page-61-1"></span>**[SWS\_E2E\_91033]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

<span id="page-61-0"></span>**8.2.9.2 E2E\_P08ProtectStateType**

*Name* E2E\_P08ProtectStateType

c*[\(RS\\_E2E\\_08527\)](#page-18-1)*

<span id="page-61-2"></span>**[SWS\_E2E\_91042]** d

*Kind* Structure *Elements* Counter

*Name* E2E\_P08ConfigType

<span id="page-61-3"></span>DataID

Offset

MinDataLength

MaxDataLength

MaxDeltaCounter

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Comment* A system-unique identifier of the Data.

*Comment* Bit offset of the first bit of the E2E header from the beginning of the

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Max DataLength. The value shall be >= MinDataLength

*Comment* Maximum allowed gap between two counter values of two

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 08. For each transmitted Data, there is an instance of this typedef.

> «structure» E2E::E2E\_P08Types:: E2E\_P08ProtectStateType + Counter: uint32

**Figure 8.22: E2E Profile 08 Protect state type**

<span id="page-61-4"></span>5

62 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

to byte 1, the next byte is written to byte 2 and so on.

Length. The value shall be >= 16\*8 and <= MaxDataLength.

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

which means that in the first cycle, Counter is 0. Each time E2E\_ P08Protect() is called, it increments the counter up to 0xFF'FF'FF'FF.

> «enumeration» E2E::E2E\_P08Types::E2E\_P08CheckStatusType

 E2E\_P08STATUS\_OK = 0x00 E2E\_P08STATUS\_NONEWDATA = 0x01 E2E\_P08STATUS\_ERROR = 0x07 E2E\_P08STATUS\_REPEATED = 0x08 E2E\_P08STATUS\_OKSOMELOST = 0x20 E2E\_P08STATUS\_WRONGSEQUENCE = 0x40

*Comment* Result of the verification of the Data in this cycle, determined by the

4

Note: The values for the enumeration constants are specified only on the associated

**Figure 8.23: E2E Profile 08 Check state type**

<span id="page-62-2"></span>Check function.

63 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Counter of the data in previous cycle.

*Type* [E2E\\_P08CheckStatusType](#page-63-4)

*Type* uint32

*Description* State of the reception on one single Data protected with E2E Profile 08

*Description* State of the sender for a Data protected with E2E Profile 08.

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-62-0"></span>**8.2.9.3 E2E\_P08CheckStateType**

«structure» E2E::E2E\_P08Types:: E2E\_P08CheckStateType

+ Status: E2E\_P08CheckStatusType

UML diagram (not in the table).

+ Counter: uint32

*Name* E2E\_P08CheckStateType

Status

Counter

<span id="page-62-1"></span>**[SWS\_E2E\_91034]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527\)](#page-18-1)*

*Comment* Counter to be used for protecting the next Data. The initial value is 0,

successful (including counter check, which

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_

(e.g. wrong crc, wrong length, wrong options,

were successful, with the exception of the

successful (including counter check, which was incremented within the allowed

were successful, with the exception of counter jump, which changed more than the

was incremented by 1).

<span id="page-63-4"></span>0x01 Error: the Check function has been invoked

P08STATUS\_REPEATED.

wrong Data ID).

repetition.

0x08 Error: the checks of the Data in this cycle

0x20 OK: the checks of the Data in this cycle were

configured delta).

allowed delta

0x40 Error: the checks of the Data in this cycle

E2E\_P08STATUS\_OK 0x00 OK: the checks of the Data in this cycle were

E2E\_P08STATUS\_ERROR 0x07 Error: error not related to counters occurred

<span id="page-63-0"></span>**8.2.9.4 E2E\_P08CheckStatusType**

*Name* E2E\_P08CheckStatusType

E2E\_P08STATUS\_ NONEWDATA

E2E\_P08STATUS\_ REPEATED

E2E\_P08STATUS\_ OKSOMELOST

E2E\_P08STATUS\_ WRONGSEQUENCE

is new (with respect to E2E Profiles 1 and 2).

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 08.

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08534\)](#page-20-0)* Note that the status E2E\_P08STATUS\_ERROR

«structure» E2E::E2E\_P08mTypes:: E2E\_P08mConfigType

**Figure 8.24: E2E Profile 08m configuration**

64 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

+ DataID: uint32 + MaxDataLength: uint32 + MaxDeltaCounter: uint32 + MinDataLength: uint32 + Offset: uint32

<span id="page-63-3"></span>**[SWS\_E2E\_91035]** d

*Range*

*Kind* Enumeration

*Available via* E2E.h

<span id="page-63-1"></span>**8.2.10 E2E Profile 8m types**

<span id="page-63-2"></span>**8.2.10.1 E2E\_P08mConfigType**

<span id="page-64-1"></span>**[SWS\_E2E\_91073]** d

*Elements*

*Kind* Structure

*Name* E2E\_P08mConfigType

<span id="page-64-3"></span>DataID

MinDataLength

MaxDataLength

MaxDeltaCounter

Offset

*Available via* E2E.h

<span id="page-64-2"></span>**[SWS\_E2E\_91074]** d

*Kind* Structure *Elements* Counter

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-64-0"></span>**8.2.10.2 E2E\_P08mProtectStateType**

*Name* E2E\_P08mProtectStateType

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Comment* A system-unique identifier of the Data.

Length.

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 08m. For each transmitted Data, there is an instance of this typedef.

> «structure» E2E::E2E\_P08mTypes:: E2E\_P08mProtectStateType + Counter: uint32

**Figure 8.25: E2E Profile 08m Protect state type**

<span id="page-64-4"></span>5

65 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Max DataLength. The value shall be >= MinDataLength.

*Comment* Maximum allowed gap between two counter values of two

*Comment* Bit offset of the first bit of the E2E header from the beginning of the

to byte 1, the next byte is written to byte 2 and so on.

The value shall be >= 20\*8 and <= MaxDataLength.

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(16\*8). Example: If Offset equals 8, then the high byte of the E2E Length (32 bit) is written

which means that in the first cycle, Counter is 0. Each time E2E\_ P08mProtect() is called, it increments the counter up to 0xFF'FF'FF'FF.

> «enumeration» E2E::E2E\_P08mTypes::E2E\_P08mCheckStatusType

> E2E\_P08MSTATUS\_OK = 0x00 E2E\_P08MSTATUS\_NONEWDATA = 0x01 E2E\_P08MSTATUS\_ERROR = 0x07 E2E\_P08MSTATUS\_REPEATED = 0x08 E2E\_P08MSTATUS\_OKSOMELOST = 0x20 E2E\_P08MSTATUS\_WRONGSEQUENCE = 0x40

*Comment* Result of the verification of the Data in this cycle, determined by the

4

Note: The values for the enumeration constants are specified only on the associated

**Figure 8.26: E2E Profile 08m Check state type**

<span id="page-65-2"></span>Check function.

66 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Counter of the data in previous cycle.

*Type* [E2E\\_P08mCheckStatusType](#page-66-4)

*Comment* Counter to be used for protecting the next Data. The initial value is 0,

*Type* uint32

*Description* State of the sender for a Data protected with E2E Profile 08m.

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-65-0"></span>**8.2.10.3 E2E\_P08mCheckStateType**

«structure» E2E::E2E\_P08mTypes:: E2E\_P08mCheckStateType

+ Status: E2E\_P08mCheckStatusType

*Name* E2E\_P08mCheckStateType

Status

Counter

*Type* uint32

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)*

*Description* State of the reception on one single Data protected with E2E Profile 08m.

UML diagram (not in the table).

+ Counter: uint32

<span id="page-65-1"></span>**[SWS\_E2E\_91075]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

successful (including counter check, which

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_

(e.g. wrong crc, wrong length, wrong options,

were successful, with the exception of the

successful (including counter check, which was incremented within the allowed

were successful, with the exception of counter jump, which changed more than the

was incremented by 1).

<span id="page-66-4"></span>0x01 Error: the Check function has been invoked

P08MSTATUS\_REPEATED.

0x07 Error: error not related to counters occurred

0x08 Error: the checks of the Data in this cycle

0x20 OK: the checks of the Data in this cycle were

configured delta).

allowed delta.

0x40 Error: the checks of the Data in this cycle

«enumeration» E2E\_P11Types:: E2E\_P11DataIDMode E2E\_P11\_DATAID\_BOTH = 0 E2E\_P11\_DATAID\_NIBBLE = 3

wrong Data ID).

repetition.

E2E\_P08MSTATUS\_OK 0x00 OK: the checks of the Data in this cycle were

<span id="page-66-0"></span>**8.2.10.4 E2E\_P08mCheckStatusType**

*Name* E2E\_P08mCheckStatusType

E2E\_P08MSTATUS\_ NONEWDATA

E2E\_P08MSTATUS\_

E2E\_P08MSTATUS\_ REPEATED

E2E\_P08MSTATUS\_ OKSOMELOST

E2E\_P08MSTATUS\_ WRONGSEQUENCE

«structure» E2E\_P11Types::E2E\_P11ConfigType

+ DataIDMode: E2E\_P11DataIDMode + DataIDNibbleOffset: uint16 + DataLength: uint16 + MaxDeltaCounter: uint8

+ CounterOffset: uint16 + CRCOffset: uint16 + DataID: uint16

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 08m.

P08MSTATUS\_ERROR is new (with respect to E2E Profiles 1 and 2).

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)* Note that the status E2E\_

**Figure 8.27: E2E Profile 11 configuration**

67 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

ERROR

<span id="page-66-3"></span>**[SWS\_E2E\_91076]** d

*Range*

*Kind* Enumeration

*Available via* E2E.h

<span id="page-66-1"></span>**8.2.11 E2E Profile 11 types**

<span id="page-66-2"></span>**8.2.11.1 E2E\_P11ConfigType**

some constraints on the selection of ID values, described in section

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

<span id="page-67-1"></span>**[SWS\_E2E\_00565]** d

*Elements*

*Kind* Structure

*Name* E2E\_P11ConfigType

<span id="page-67-2"></span>DataLength

DataID

MaxDeltaCounter

DataIDMode

CRCOffset

CounterOffset

DataIDNibbleOffset

*Available via* E2E.h

<span id="page-67-0"></span>**8.2.11.2 E2E\_P11ProtectStateType**

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Type* uint16

*Type* uint16

*Type* uint8

*Comment* –

*Type* uint16

*Type* uint16

*Type* uint16

Library). *Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 11. For each transmitted Data, there is an instance of this typedef.

> «structure» E2E\_P11Types:: E2E\_P11ProtectStateType + Counter: uint8

**Figure 8.28: E2E Profile 11 Protect state type**

68 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Type* E2E\_P11DataIDMode

*Comment* Length of data, in bits. The value shall be a multiple of 8.

*Comment* Maximum allowed gap between two counter values of two

*Comment* A unique identifier, for protection against masquerading. There are

"Configuration constraints on Data IDs".

*Comment* Bit offset of CRC (i.e. since \*Data) in MSB first order. In variants 1A

*Comment* Bit offset of Counter in MSB first order. In variants 1A and 1B, Counter Offset is 8. The offset shall be a multiple of 4.

*Comment* Bit offset of the low nibble of the high byte of Data ID. This parameter

NIBBLE (otherwise it is ignored by E2E Library).

and 1B, CRCOffset is 0. The offset shall be a multiple of 8.

is used by E2E Library only if DataIDMode = E2E\_P11\_DATAID\_

For DataIDMode different than E2E\_P11\_DATAID\_NIBBLE, Data IDNibbleOffset shall be initialized to 0 (even if it is ignored by E2E

<span id="page-68-3"></span>which means that in the first cycle, Counter is 0. Each time E2E\_ P11Protect() is called, it increments the counter up to 0x0E.

> «enumeration» E2E\_P11Types::E2E\_P11CheckStatusType

+ E2E\_P11STATUS\_WRONGSEQUENCE = 0x40 + E2E\_P11STATUS\_REPEATED = 0x08 + E2E\_P11STATUS\_OKSOMELOST = 0x20

+ E2E\_P11STATUS\_NONEWDATA = 0x01 + E2E\_P11STATUS\_ERROR = 0x07

+ E2E\_P11STATUS\_OK = 0x00

*Comment* Counter to be used for protecting the next Data. The initial value is 0,

Attributes

*Comment* Result of the verification of the Data in this cycle, determined by the

Note: The values for the enumeration constants are specified only on the associated

**Figure 8.29: E2E Profile 11 Check state type**

<span id="page-68-4"></span>Check function.

69 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Counter of the data in previous cycle. *Description* Description: State of the reception on one single Data protected with E2E Profile 11.

*Type* [E2E\\_P11CheckStatusType](#page-69-4)

<span id="page-68-2"></span>**[SWS\_E2E\_00567]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Name* E2E\_P11ProtectStateType

<span id="page-68-0"></span>**8.2.11.3 E2E\_P11CheckStateType**

«structure» E2E\_P11Types:: E2E\_P11CheckStateType

+ Status: E2E\_P11CheckStatusType

*Name* E2E\_P11CheckStateType

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)*

Status

Counter

*Type* uint8

UML diagram (not in the table).

+ Counter: uint8

<span id="page-68-1"></span>**[SWS\_E2E\_00563]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

Counter

*Type* uint8

*Description* State of the sender for a Data protected with E2E Profile 11.

successful (including counter check, which

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_

was incremented by 1).

<span id="page-69-4"></span>0x01 Error: the Check function has been invoked

P11STATUS\_REPEATED.

0x08 Error: the checks of the Data in this cycle

0x20 OK: the checks of the Data in this cycle were

configured delta).

allowed delta

0x40 Error: the checks of the Data in this cycle

repetition.

(e.g. wrong crc, wrong length).

were successful, with the exception of the

successful (including counter check, which was incremented within the allowed

were successful, with the exception of counter jump, which changed more than the

E2E\_P11STATUS\_OK 0x00 OK: the checks of the Data in this cycle were

E2E\_P11STATUS\_ERROR 0x07 Error: error not related to counters occurred

<span id="page-69-0"></span>**8.2.11.4 E2E\_P11CheckStatusType**

*Name* E2E\_P11CheckStatusType

E2E\_P11STATUS\_ NONEWDATA

E2E\_P11STATUS\_ REPEATED

E2E\_P11STATUS\_ OKSOMELOST

E2E\_P11STATUS\_ WRONGSEQUENCE

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 11.

«structure» E2E\_P22Types:: E2E\_P22ConfigType + DataIDList: uint8[16] + DataLength: uint16 + MaxDeltaCounter: uint8 + Offset: uint16

**Figure 8.30: E2E Profile 22 configuration**

70 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-69-3"></span>**[SWS\_E2E\_00564]** d

*Range*

*Kind* Enumeration

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)*

<span id="page-69-1"></span>**8.2.12 E2E Profile 22 types**

<span id="page-69-2"></span>**8.2.12.1 E2E\_P22ConfigType**

<span id="page-70-2"></span>**[SWS\_E2E\_00571]** d

*Elements*

*Kind* Structure

*Name* E2E\_P22ConfigType

<span id="page-70-3"></span>DataLength

DataIDList

MaxDeltaCounter

Offset

<span id="page-70-0"></span>**8.2.12.2 E2E\_P22ProtectStateType**

*Name* E2E\_P22ProtectStateType

*Type* uint8

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-70-1"></span>**[SWS\_E2E\_00570]** d

*Kind* Structure *Elements* Counter

*Type* uint16

*Size* 16

*Type* uint8

*Type* uint16

*Type* Array of uint8

*Comment* Length of Data, in bits. The value shall be a multiple of 8.

masquerading.

not 4.

*Description* Non-modifiable configuration of the data element sent over an RTE port, for E2E profile 22. The position of the counter and CRC is not configurable in profile 22.

> «structure» E2E\_P22Types:: E2E\_P22ProtectStateType + Counter: uint8

**Figure 8.31: E2E Profile 22 Protect state type**

<span id="page-70-4"></span>5

71 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* An array of appropriately chosen Data IDs for protection against

*Comment* Initial maximum allowed gap between two counter values of two

*Comment* Offset of the E2E header in the Data[] array in bits.

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounterInit is 1, then at the next reception the receiver can accept Counters with values 2 and 3, but

Note that if the receiver does not receive new Data at a consecutive

read, then the receiver increments the tolerance by 1.

It shall be: 0 <= Offset <= MaxDataLength-(2\*8).

means that the first Data will have the counter 0. After the protection

«enumeration» E2E\_P22Types::E2E\_P22CheckStatusType

 E2E\_P22STATUS\_OK = 0x00 E2E\_P22STATUS\_NONEWDATA = 0x01 E2E\_P22STATUS\_ERROR = 0x07 E2E\_P22STATUS\_REPEATED = 0x08 E2E\_P22STATUS\_OKSOMELOST = 0x20 E2E\_P22STATUS\_WRONGSEQUENCE = 0x40

4

Note: The values for the enumeration constants are specified only on the associated

**Figure 8.32: E2E Profile 22 Check state type**

*Comment* Counter of last valid received message.

function.

72 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Result of the verification of the Data, determined by the Check

*Type* [E2E\\_P22CheckStatusType](#page-72-2)

*Description* State of the sender for a Data protected with E2E Profile 22.

*Available via* E2E.h

<span id="page-71-0"></span>**8.2.12.3 E2E\_P22CheckStateType**

«structure» E2E\_P22Types::E2E\_P22CheckStateType

+ Status: E2E\_P22CheckStatusType

*Name* E2E\_P22CheckStateType

<span id="page-71-2"></span>Counter

Status

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)*

*Type* uint8

*Description* State of the sender for a Data protected with E2E Profile 22.

UML diagram (not in the table).

+ Counter: uint8

<span id="page-71-1"></span>**[SWS\_E2E\_00568]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Comment* Counter to be used for protecting the Data. The initial value is 0, which

by the counter, the counter is incremented modulo 16.

according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_ OKSOMELOST. This means that no Data has

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

to communication medium, but the CRC is

according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_ INITIAL, \_OK, or \_OKSOMELOST.

according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter =Max DeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the configured tolerance range.

according to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many Data in the sequence have been probably lost since the

been lost since the last correct data

reception.

incorrect.

0x08 Error: The new data has been received

0x20 OK: The new data has been received

0x40 Error: The new data has been received

last correct/initial reception.

0x01 Error: the Check function has been invoked

<span id="page-72-2"></span>E2E\_P22STATUS\_OK 0x00 OK: The new data has been received

E2E\_P22STATUS\_ERROR 0x07 Error: The data has been received according

<span id="page-72-0"></span>**8.2.12.4 E2E\_P22CheckStatusType**

*Name* E2E\_P22CheckStatusType

E2E\_P22STATUS\_ NONEWDATA

E2E\_P22STATUS\_ REPEATED

E2E\_P22STATUS\_ OKSOMELOST

E2E\_P22STATUS\_ WRONGSEQUENCE

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)*

*Description* Result of the verification of the Data in E2E Profile 22, determined by the Check function.

73 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-72-1"></span>**[SWS\_E2E\_00569]** d

*Range*

*Kind* Enumeration

«structure» E2E::E2E\_P44Types:: E2E\_P44ConfigType

<span id="page-73-3"></span>**Figure 8.33: E2E Profile 44 configuration**

*Comment* A system-unique identifier of the Data.

Length

DataLength.

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 44. For each transmitted Data, there is an instance of this typedef.

74 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Bit offset of the first bit of the E2E header from the beginning of the

to Byte 1, the low Byte is written to Byte 2.

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Max

*Comment* Maximum allowed gap between two counter values of two

Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(12\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4

+ DataID: uint32 + MaxDataLength: uint32 + MaxDeltaCounter: uint16 + MinDataLength: uint32 + Offset: uint32

<span id="page-73-0"></span>**8.2.13 E2E Profile 44 types**

<span id="page-73-2"></span>**[SWS\_E2E\_91023]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Name* E2E\_P44ConfigType

DataID

Offset

MinDataLength

MaxDataLength

MaxDeltaCounter

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint16

<span id="page-73-1"></span>**8.2.13.1 E2E\_P44ConfigType**

*Comment* Counter to be used for protecting the next Data. The initial value is 0,

not reported to the caller.

Note: The values for the enumeration constants are specified only on the associated

**Figure 8.34: E2E Profile 44 Check state type**

<span id="page-74-5"></span>Check function.

75 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Counter of the data in previous cycle.

*Comment* Result of the verification of the Data in this cycle, determined by the

*Type* [E2E\\_P44CheckStatusType](#page-75-4)

*Type* uint16

*Description* State of the reception on one single Data protected with E2E Profile 44.

<span id="page-74-4"></span>which means that in the first cycle, Counter is 0. Each time E2E\_ P44Protect() is called, it increments the counter up to 0xFF'FF. After the maximum value is reached, the next value is 0x0. The overflow is

> «enumeration» E2E::E2E\_P44Types::E2E\_P44CheckStatusType

 E2E\_P44STATUS\_OK = 0x00 E2E\_P44STATUS\_NONEWDATA = 0x01 E2E\_P44STATUS\_ERROR = 0x07 E2E\_P44STATUS\_REPEATED = 0x08 E2E\_P44STATUS\_OKSOMELOST = 0x20 E2E\_P44STATUS\_WRONGSEQUENCE = 0x40

<span id="page-74-0"></span>**8.2.13.2 E2E\_P44ProtectStateType**

*Name* E2E\_P44ProtectStateType

<span id="page-74-1"></span>**8.2.13.3 E2E\_P44CheckStateType**

+ Status: E2E\_P44CheckStatusType

*Name* E2E\_P44CheckStateType

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)*

Status

Counter

«structure» E2E::E2E\_P44Types::E2E\_P44CheckStateType

UML diagram (not in the table).

+ Counter: uint16

<span id="page-74-3"></span>**[SWS\_E2E\_91025]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

Counter

*Type* uint16

*Description* State of the sender for a Data protected with E2E Profile 44.

<span id="page-74-2"></span>**[SWS\_E2E\_91024]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

successful (including counter check, which

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_

(e.g. wrong crc, wrong length, wrong options,

were successful, with the exception of the

successful (including counter check, which was incremented within the allowed

were successful, with the exception of counter jump, which changed more than the

was incremented by 1).

<span id="page-75-4"></span>0x01 Error: the Check function has been invoked

P44STATUS\_REPEATED.

wrong Data ID).

repetition.

0x08 Error: the checks of the Data in this cycle

0x20 OK: the checks of the Data in this cycle were

configured delta).

allowed delta

0x40 Error: the checks of the Data in this cycle

E2E\_P44STATUS\_OK 0x00 OK: the checks of the Data in this cycle were

E2E\_P44STATUS\_ERROR 0x07 Error: error not related to counters occurred

<span id="page-75-0"></span>**8.2.13.4 E2E\_P44CheckStatusType**

*Name* E2E\_P44CheckStatusType

E2E\_P44STATUS\_ NONEWDATA

E2E\_P44STATUS\_ REPEATED

E2E\_P44STATUS\_ OKSOMELOST

E2E\_P44STATUS\_ WRONGSEQUENCE

is new (with respect to E2E Profiles 1 and 2).

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 44.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)* Note that the status E2E\_P44STATUS\_ERROR

«structure» E2E::E2E\_P44mTypes:: E2E\_P44mConfigType

**Figure 8.35: E2E Profile 44m configuration**

76 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

+ DataID: uint32 + MaxDataLength: uint32 + MaxDeltaCounter: uint16 + MinDataLength: uint32 + Offset: uint32

<span id="page-75-3"></span>**[SWS\_E2E\_91026]** d

*Range*

*Kind* Enumeration

*Available via* E2E.h

<span id="page-75-1"></span>**8.2.14 E2E Profile 44m types**

<span id="page-75-2"></span>**8.2.14.1 E2E\_P44mConfigType**

The MinDataLength shall be <= MaxDataLength and shall be >= 16\*8.

The MaxDataLength shall be <= 4.194.304\*8 (4MB) and shall be >=

consecutively received valid Data. For example, if the receiver gets Data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept Counters with values 2, 3 or 4.

Data (bit numbering: bit 0 is the least important). The offset shall be a multiple of 8 and 0 <= Offset <= MaxDataLength-(12\*8). Example: If Offset equals 8, then the high byte of the E2E Length (16 bit) is written

<span id="page-76-1"></span>**[SWS\_E2E\_91077]** d

*Elements*

*Kind* Structure

*Name* E2E\_P44mConfigType

<span id="page-76-2"></span>DataID

MinDataLength

MaxDataLength

MaxDeltaCounter

Offset

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-76-0"></span>**8.2.14.2 E2E\_ P44mProtectStateType**

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint16

*Type* uint32

*Comment* A system-unique identifier of the Data.

Length.

DataLength.

16\*8.

*Description* Configuration of transmitted Data (Data Element or I-PDU), for E2E Profile 44m. For each transmitted Data, there is an instance of this typedef.

> «structure» E2E::E2E\_P44mTypes:: E2E\_P44mProtectStateType

**Figure 8.36: E2E Profile 44m Protect state type**

77 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

+ Counter: uint16

*Comment* Minimal length of Data, in bits. E2E checks that Length is >= MinData

*Comment* Maximal length of Data, in bits. E2E checks that DataLength is <= Max

*Comment* Maximum allowed gap between two counter values of two

*Comment* Bit offset of the first bit of the E2E header from the beginning of the

to Byte 1, the low Byte is written to Byte 2.

<span id="page-77-3"></span>which means that in the first cycle, Counter is 0. Each time E2E\_P44m Protect() is called, it increments the counter up to 0xFF'FF. After the maximum value is reached, the next value is 0x0. The overflow is not

> «enumeration» E2E::E2E\_P44mTypes::E2E\_P44mCheckStatusType

> E2E\_P44MSTATUS\_OK = 0x00 E2E\_P44MSTATUS\_NONEWDATA = 0x01 E2E\_P44MSTATUS\_ERROR = 0x07 E2E\_P44MSTATUS\_REPEATED = 0x08 E2E\_P44MSTATUS\_OKSOMELOST = 0x20 E2E\_P44MSTATUS\_WRONGSEQUENCE = 0x40

*Comment* Counter to be used for protecting the next Data. The initial value is 0,

reported to the caller.

Note: The values for the enumeration constants are specified only on the associated

**Figure 8.37: E2E Profile 44m Check state type**

<span id="page-77-4"></span>Check function.

78 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Comment* Counter of the data in previous cycle.

*Comment* Result of the verification of the Data in this cycle, determined by the

*Type* [E2E\\_P44mCheckStatusType](#page-78-5)

<span id="page-77-1"></span>**[SWS\_E2E\_91078]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-77-0"></span>**8.2.14.3 E2E\_P44mCheckStateType**

«structure» E2E::E2E\_P44mTypes:: E2E\_P44mCheckStateType

+ Status: E2E\_P44mCheckStatusType

*Name* E2E\_P44mCheckStateType

Status

Counter

*Type* uint16

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)*

*Description* State of the reception on one single Data protected with E2E Profile 44m.

UML diagram (not in the table).

+ Counter: uint16

<span id="page-77-2"></span>**[SWS\_E2E\_91079]** d

*Elements*

*Kind* Structure

*Available via* E2E.h

*Name* E2E\_P44mProtectStateType

Counter

*Type* uint16

*Description* State of the sender for a Data protected with E2E Profile 44m.

successful (including counter check, which

but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. This may be considered similar to E2E\_

(e.g. wrong crc, wrong length, wrong options,

were successful, with the exception of the

successful (including counter check, which was incremented within the allowed

were successful, with the exception of counter jump, which changed more than the

successful (including counter check).

successful, with the exception of counter jump, which changed more than the allowed

<span id="page-78-6"></span>0x02 The checks of the Data in this cycle were

delta.

was incremented by 1).

<span id="page-78-5"></span>0x01 Error: the Check function has been invoked

P44MSTATUS\_REPEATED.

0x07 Error: error not related to counters occurred

0x08 Error: the checks of the Data in this cycle

0x20 OK: the checks of the Data in this cycle were

configured delta).

allowed delta.

0x40 Error: the checks of the Data in this cycle

wrong Data ID).

repetition.

E2E\_P44MSTATUS\_OK 0x00 OK: the checks of the Data in this cycle were

<span id="page-78-0"></span>**8.2.14.4 E2E\_P44mCheckStatusType**

*Name* E2E\_P44mCheckStatusType

E2E\_P44MSTATUS\_ NONEWDATA

E2E\_P44MSTATUS\_

E2E\_P44MSTATUS\_ REPEATED

E2E\_P44MSTATUS\_ OKSOMELOST

E2E\_P44MSTATUS\_ WRONGSEQUENCE

*Description* Status of the reception on one single Data in one cycle, protected with E2E Profile 44m.

P44MSTATUS\_ERROR is new (with respect to E2E Profiles 1 and 2).

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08534\)](#page-20-0)* Note that the status E2E\_

E2E\_P\_OK 0x00 OK: the checks of the Data in this cycle were

E2E\_P\_REPEATED 0x01 Data has a repeated counter.

5

79 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

ERROR

<span id="page-78-3"></span>**[SWS\_E2E\_91080]** d

*Range*

*Kind* Enumeration

*Available via* E2E.h

<span id="page-78-4"></span>**[SWS\_E2E\_00347]** d

*Range*

<span id="page-78-1"></span>**8.2.15 E2E state machine types**

<span id="page-78-2"></span>**8.2.15.1 E2E\_PCheckStatusType**

*Name* E2E\_PCheckStatusType

E2E\_P\_

WRONGSEQUENCE

*Kind* Enumeration

wrong crc, wrong length, wrong Data ID) or the return of the check function was not OK.

initialization). This is used as the initialization value for the buffer, it is not returned by any

4

E2E\_P\_NONEWDATA 0x05 No new data is available.

*Description* Profile-independent status of the reception on one single Data in one cycle.

*Available via* E2E.h

<span id="page-79-0"></span>**8.2.15.2 E2E\_SMConfigType**

*Name* E2E\_SMConfigType

WindowSizeValid

MinOkStateInit

MaxErrorStateInit

MinOkStateValid

MaxErrorStateValid

MinOkStateInvalid

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

c*[\(RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-79-1"></span>**[SWS\_E2E\_00342]** d

*Elements*

*Kind* Structure

E2E\_P\_ERROR 0x03 Error not related to counters occurred (e.g.

E2E\_P\_NOTAVAILABLE 0x04 No value has been received yet (e.g. during

reserved 0x07, 0x0F reserved for runtime errors (shall not be used

*Comment* Size of the monitoring window for the state machine during state

*Comment* Minimal number of checks in which ProfileStatus equal to E2E\_P\_OK

*Comment* Maximal number of checks in which ProfileStatus equal to E2E\_P\_

*Comment* Minimal number of checks in which ProfileStatus equal to E2E\_P\_OK

*Comment* Maximal number of checks in which ProfileStatus equal to E2E\_P\_

SM\_VALID) required to keep in state E2E\_SM\_VALID.

state E2E\_SM\_INIT).

state E2E\_SM\_VALID).

5

80 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

SM\_INIT) required to change to state E2E\_SM\_VALID.

was determined within the last WindowSize checks (for the state E2E\_

ERROR was determined, within the last WindowSize checks (for the

was determined within the last WindowSize checks (for the state E2E\_

ERROR was determined, within the last WindowSize checks (for the

<span id="page-79-2"></span>VALID.

E2E profile.

for any status in future).

was determined within the last WindowSize checks (for the state E2E\_

ERROR was determined, within the last WindowSize checks (for the

«enumeration» E2E\_StateMachineTypes:: E2E\_SMStateType

+ E2E\_SM\_VALID = 0x00 + E2E\_SM\_DEINIT = 0x01 + E2E\_SM\_NODATA = 0x02 + E2E\_SM\_INIT = 0x03 + E2E\_SM\_INVALID = 0x04 + reserved = 0x07, 0x0F

Attributes

SM\_INVALID) required to change to state E2E\_SM\_VALID.

4

MaxErrorStateInvalid

WindowSizeInit

WindowSizeInvalid

ClearToInvalid

*Available via* E2E.h

<span id="page-80-0"></span>**8.2.15.3 E2E\_SMCheckStateType**

«structure» E2E\_StateMachineTypes:: E2E\_SMCheckStateType

+ ProfileStatusWindow: uint8\* + SMState: E2E\_SMStateType + WindowTopIndex: uint8

+ ErrorCount: uint8 + OkCount: uint8

*Name* E2E\_SMCheckStateType

*Elements* ProfileStatusWindow

UML diagram (not in the table).

c*[\(RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-80-1"></span>**[SWS\_E2E\_00343]** d

*Kind* Structure

*Type* uint8

*Type* uint8

*Type* uint8

*Type* boolean

*Type* boolean

*Description* Configuration of a communication channel for exchanging Data.

transitToInvalidExtended

*Comment* Minimum number of checks in which ProfileStatus equal to E2E\_P\_OK

*Comment* Maximal number of checks in which ProfileStatus equal to E2E\_P\_

*Comment* Size of the monitoring windows for the state machine during state INIT.

*Comment* Size of the monitoring window for the state machine during state

*Comment* Clear monitoring window data on transition to state INVALID.

*Comment* Restrict/allow tranistion from states INIT/NODATA to INVALID state.

state E2E\_SM\_INVALID).

INVALID.

Note: The values for the enumeration constants are specified only on the associated

**Figure 8.38: E2E SM check state**

<span id="page-80-2"></span>5

81 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

4

*Comment* Pointer to an array, in which the ProfileStatus-es of the last E2E-checks are stored.

The array size shall be WindowSize

*Comment* index in the array, at which the next ProfileStatus is to be written.

*Comment* Count of checks in which ProfileStatus equal to E2E\_P\_OK was

determined, within the last WindowSize checks.

*Comment* Count of checks in which ProfileStatus equal to E2E\_P\_ERROR was determined, within the last WindowSize checks.

*Comment* The current state in the state machine. The value is not explicitly used

<span id="page-81-2"></span>E2E\_SM\_VALID 0x00 Communication functioning properly

E2E\_SM\_DEINIT 0x01 State before E2E\_SMCheckInit() is invoked,

E2E\_SM\_NODATA 0x02 No data from the sender is available since the

E2E\_SM\_INVALID 0x04 Communication not functioning properly, data

reserved 0x07, 0x0F reserved for runtime errors (shall not be used

*Description* Status of the communication channel exchanging the data. If the status is OK, then the data may

82 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_SM\_INIT 0x03 There has been some data received since

UML as UML states.

in the pseudocode of the state machine, because it is expressed in

according to E2E, data can be used.

initialization, data cannot be used.

startup, but it is not yet possible use it, data

data cannot be used.

cannot be used.

cannot be used.

for any state in future)

*Type* uint8\*

*Type* uint8

*Type* uint8

*Type* uint8

*Description* State of the protection of a communication channel.

*Type* [E2E\\_SMStateType](#page-81-2)

WindowTopIndex

OkCount

ErrorCount

SMState

*Available via* E2E.h

<span id="page-81-0"></span>**8.2.15.4 E2E\_SMStateType**

*Name* E2E\_SMStateType *Kind* Enumeration

be used.

c*[\(RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-81-1"></span>**[SWS\_E2E\_00344]** d

*Available via* E2E.h

c*[\(RS\\_E2E\\_08548\)](#page-21-1)*

*Range*

This chapter defines the routines provided by E2E Library. The provided routines can

[const E2E\\_P01ConfigType\\*](#page-34-4) ConfigPtr, [E2E\\_P01ProtectStateType\\*](#page-36-3) StatePtr,

DataPtr Pointer to Data to be transmitted.

*Description* Protects the array/buffer to be transmitted using the E2E profile 1. This includes checksum

83 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

<span id="page-82-0"></span>**8.3 Routine definitions**

be implemented as:

• Functions

• Macros

• Inline functions

<span id="page-82-1"></span>**8.3.1 E2E Profile 1 routines**

*Service Name* E2E\_P01Protect

*Syntax* Std\_ReturnType E2E\_P01Protect (

)

uint8\* DataPtr

*Parameters (in)* ConfigPtr Pointer to static configuration.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

*Parameters (inout)* StatePtr Pointer to port/data communication state.

calculation, handling of counter and Data ID.

<span id="page-82-2"></span>**8.3.1.1 E2E\_P01Protect**

*Service ID [hex]* 0x01

*Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-82-3"></span>**[SWS\_E2E\_00166]** d

<span id="page-83-0"></span>**8.3.1.2 E2E\_P01ProtectInit**

*Service Name* E2E\_P01ProtectInit

)

*Description* Initializes the protection state.

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

setting Counter to 0.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Service Name* E2E\_P01Forward (draft)

)

*Syntax* Std\_ReturnType E2E\_P01Forward (

uint8\* DataPtr

*Parameters (in)* ConfigPtr Pointer to static configuration.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Syntax* Std\_ReturnType E2E\_P01ProtectInit (

[E2E\\_P01ProtectStateType\\*](#page-36-3) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

<span id="page-83-4"></span>**[SWS\_E2E\_00386]** dIn case State is NULL, E2E\_P01ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

> [const E2E\\_P01ConfigType\\*](#page-34-4) ConfigPtr, [E2E\\_PCheckStatusType](#page-78-6) Checkstatus, [E2E\\_P01ProtectStateType\\*](#page-36-3) StatePtr,

Checkstatus E2E Status of the received message

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

DataPtr Pointer to Data to be transmitted.

5

84 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-83-2"></span>**[SWS\_E2E\_00385]** d

*Service ID [hex]* 0x1b

*Available via* E2E.h

<span id="page-83-1"></span>**8.3.1.3 E2E\_P01Forward**

*Service ID [hex]* 0x38

*Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-83-3"></span>**[SWS\_E2E\_00588]**{DRAFT} d

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

4

calculation, handling of counter and Data ID. Detected Errors of received message will be

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Checks the Data received using the E2E profile 1. This includes CRC calculation, handling of

*Description* Protects data which is forwarded by using the E2E profile 01. This includes checksum

[const E2E\\_P01ConfigType\\*](#page-34-4) Config, [E2E\\_P01CheckStateType\\*](#page-37-1) State,

Data Pointer to received data.

*Parameters (inout)* State Pointer to port/data communication state.

reconstruct on output data. **Tags:** atp.Status=draft

*Available via* E2E.h

<span id="page-84-0"></span>**8.3.1.4 E2E\_P01Check**

*Service ID [hex]* 0x02

*Parameters (out)* None

*Available via* E2E.h

<span id="page-84-1"></span>**8.3.1.5 E2E\_P01CheckInit**

<span id="page-84-3"></span>**[SWS\_E2E\_00390]** d

*Service ID [hex]* 0x1c

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Service Name* E2E\_P01CheckInit

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-84-2"></span>**[SWS\_E2E\_00158]** d

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

*Service Name* E2E\_P01Check

*Syntax* Std\_ReturnType E2E\_P01Check (

)

const uint8\* Data

*Parameters (in)* Config Pointer to static configuration.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

Counter and Data ID.

*Syntax* Std\_ReturnType E2E\_P01CheckInit (

[E2E\\_P01CheckStateType\\*](#page-37-1) StatePtr

5

85 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

4

E2E\_E\_OK

<span id="page-85-2"></span>**[SWS\_E2E\_00389]** dIn case State is NULL, E2E\_P01CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

The LastValidCounter is ignored in the first cycle(s) because WaitForFirstData is set to

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

*Parameters (in)* None *Parameters (inout)* None

*Available via* E2E.h

• LastValidCounter = 0

• MaxDeltaCounter = 0

• LostData = 0

• SyncCounter = 0.

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-85-1"></span>**[SWS\_E2E\_00382]** d

*Service ID [hex]* 0x1d

*Sync/Async* Synchronous *Reentrancy* Reentrant

• WaitForFirstData = TRUE

• NewDataAvailable = TRUE

<span id="page-85-0"></span>**8.3.1.6 E2E\_P01MapStatusToSM**

*Service Name* E2E\_P01MapStatusToSM

)

• Status = E2E\_P01STATUS\_NONEWDATA

TRUE, therefore the value does not need to be set to 0xE.

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P01MapStatusToSM (

Std\_ReturnType CheckReturn, [E2E\\_P01CheckStatusType](#page-38-2) Status, boolean profileBehavior

*Parameters (in)* CheckReturn Return value of the E2E\_P01Check function

Status Status determined by E2E\_P01Check function

5

86 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

• NoNewOrRepeatedDataCounter = 0

setting:

*Description* Initializes the check state

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

behaves like new P4/P5/P6 profiles introduced in R4.2

4

*Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. *Description* The function maps the check status of Profile 1 to a generic check status, which can be used by

<span id="page-86-0"></span>**[SWS\_E2E\_00383]** dIf CheckReturn == E2E\_E\_OK and ProfileBehavior == TRUE, then the function E2E\_P01MapStatusToSM shall return the values depending on the

**Table 8.1: Mapping of profile 01**

<span id="page-86-1"></span>**[SWS\_E2E\_00476]** dIf CheckReturn == E2E\_E\_OK and ProfileBehavior == FALSE, then the function E2E\_P01MapStatusToSM shall return the values depending on the

**Table 8.2: Mapping of profile 01**

87 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_P\_OK

E2E\_P\_WRONGSEQUENCE

E2E\_P\_OK

E2E\_P\_WRONGSEQUENCE

this is not relevant for the E2E state machine.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)* This represents the R4.2 behavior:

See [Table](#page-86-2) [8.1](#page-86-2)c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-86-2"></span>Status Return value

E2E\_P01STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P01STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P01STATUS\_NONEWDATA E2E\_P\_NONEWDATA

*Parameters (inout)* None *Parameters (out)* None

*Available via* E2E.h

value of Status:

E2E\_P01STATUS\_OK

E2E\_P01STATUS\_SYNC

E2E\_P01STATUS\_INITIAL

value of Status:

E2E\_P01STATUS\_OK

E2E\_P01STATUS\_INITIAL

E2E\_P01STATUS\_SYNC

E2E\_P01STATUS\_OKSOMELOST

E2E\_P01STATUS\_WRONGSEQUENCE

E2E\_P01STATUS\_OKSOMELOST

E2E\_P01STATUS\_WRONGSEQUENCE

This represents the pre-R4.2 behavior:

See [Table](#page-86-3) [8.2](#page-86-3)c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-86-3"></span>Status Return value

E2E\_P01STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P01STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P01STATUS\_NONEWDATA E2E\_P\_NONEWDATA

profileBehavior FALSE: check has the legacy behavior, before R4.2 TRUE: check

E2E state machine check function. The E2E Profile 1 delivers a more fine-granular status, but

<span id="page-87-5"></span>**[SWS\_E2E\_00384]** dIf CheckReturn != E2E\_E\_OK, then the function E2E\_P01Map StatusToSM() shall return E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_-](#page-19-0)*

> [const E2E\\_P02ConfigType\\*](#page-39-3) ConfigPtr, [E2E\\_P02ProtectStateType\\*](#page-40-2) StatePtr,

DataPtr Pointer to the data to be protected.

*Description* Protects the array/buffer to be transmitted using the E2E profile 2. This includes checksum calculation, handling of sequence counter and Data ID.

[E2E\\_P02ProtectStateType\\*](#page-40-2) StatePtr

5

88 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*[08528,](#page-19-0) [RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-87-0"></span>**8.3.2 E2E Profile 2 routines**

*Service Name* E2E\_P02Protect

*Syntax* Std\_ReturnType E2E\_P02Protect (

)

uint8\* DataPtr

*Parameters (in)* ConfigPtr Pointer to static configuration.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

*Parameters (inout)* StatePtr Pointer to port/data communication state.

<span id="page-87-1"></span>**8.3.2.1 E2E\_P02Protect**

*Service ID [hex]* 0x03

*Parameters (out)* None

*Available via* E2E.h

<span id="page-87-2"></span>**8.3.2.2 E2E\_P02ProtectInit**

<span id="page-87-4"></span>**[SWS\_E2E\_00387]** d

*Service ID [hex]* 0x1e

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Service Name* E2E\_P02ProtectInit

)

*Syntax* Std\_ReturnType E2E\_P02ProtectInit (

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-87-3"></span>**[SWS\_E2E\_00160]** d

4

<span id="page-88-2"></span>**[SWS\_E2E\_00388]** dIn case State is NULL, E2E\_P02ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

> [const E2E\\_P02ConfigType\\*](#page-39-3) ConfigPtr, [E2E\\_PCheckStatusType](#page-78-6) Checkstatus, [E2E\\_P02ProtectStateType\\*](#page-40-2) StatePtr,

Checkstatus E2E Status of the received message

E2E\_E\_INPUTERR\_WRONG

calculation, handling of counter and Data ID. Detected Errors of received message will be

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

DataPtr Pointer to Data to be transmitted.

*Description* Protects data which is forwarded by using the E2E profile 02. This includes checksum

89 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_E\_OK

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

*Description* Initializes the protection state.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

setting Counter to 0.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Service Name* E2E\_P02Forward (draft)

)

*Syntax* Std\_ReturnType E2E\_P02Forward (

uint8\* DataPtr

*Parameters (in)* ConfigPtr Pointer to static configuration.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

reconstruct on output data. **Tags:** atp.Status=draft

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Available via* E2E.h

<span id="page-88-0"></span>**8.3.2.3 E2E\_P02Forward**

*Service ID [hex]* 0x32

*Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-88-1"></span>**[SWS\_E2E\_00583]**{DRAFT} d

<span id="page-89-0"></span>**8.3.2.4 E2E\_P02Check**

*Service ID [hex]* 0x04

*Parameters (out)* None

*Available via* E2E.h

<span id="page-89-1"></span>**8.3.2.5 E2E\_P02CheckInit**

<span id="page-89-3"></span>**[SWS\_E2E\_00391]** d

*Service ID [hex]* 0x1f

*Available via* E2E.h

setting:

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Service Name* E2E\_P02CheckInit

)

*Description* Initializes the check state

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Syntax* Std\_ReturnType E2E\_P02CheckInit (

[E2E\\_P02CheckStateType\\*](#page-41-2) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

<span id="page-89-4"></span>**[SWS\_E2E\_00392]** dIn case State is NULL, E2E\_P02CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

90 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* E2E\_P02Check

*Syntax* Std\_ReturnType E2E\_P02Check (

)

[const E2E\\_P02ConfigType\\*](#page-39-3) ConfigPtr, [E2E\\_P02CheckStateType\\*](#page-41-2) StatePtr,

const uint8\* DataPtr

*Parameters (in)* ConfigPtr Pointer to static configuration. DataPtr –

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

sequence counter and Data ID.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Check the array/buffer using the E2E profile 2. This includes checksum calculation, handling of

<span id="page-89-2"></span>**[SWS\_E2E\_00161]** d

• LastValidCounter = 0

• MaxDeltaCounter = 0

• LostData = 0

• SyncCounter = 0.

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-90-1"></span>**[SWS\_E2E\_00379]** d

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None

*Available via* E2E.h

*Parameters (in)*

Status:

*Sync/Async* Synchronous *Reentrancy* Reentrant

• WaitForFirstData = TRUE

• NewDataAvailable = TRUE

<span id="page-90-0"></span>**8.3.2.6 E2E\_P02MapStatusToSM**

*Service Name* E2E\_P02MapStatusToSM

)

• Status = E2E\_P02STATUS\_NONEWDATA

TRUE, therefore the value does not need to be set to 0xF.

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P02MapStatusToSM (

Std\_ReturnType CheckReturn, [E2E\\_P02CheckStatusType](#page-42-2) Status, boolean profileBehavior

The LastValidCounter is ignored in the first cycle(s) because WaitForFirstData is set to

CheckReturn Return value of the E2E\_P02Check function Status Status determined by E2E\_P02Check function

*Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. *Description* The function maps the check status of Profile 2 to a generic check status, which can be used by

<span id="page-90-2"></span>**[SWS\_E2E\_00380]** dIf CheckReturn == E2E\_E\_OKand ProfileBehavior == 1, then the function E2E\_P02MapStatusToSM shall return the values depending on the value of

91 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

this is not relevant for the E2E state machine.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)* This represents the R4.2 behavior:

See [Table](#page-91-2) [8.3](#page-91-2)c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08548\)](#page-21-1)*

profileBehavior FALSE: check has the legacy behavior, before R4.2 TRUE: check

E2E state machine check function. The E2E Profile 2 delivers a more fine-granular status, but

behaves like new P4/P5/P6 profiles introduced in R4.2

• NoNewOrRepeatedDataCounter = 0

E2E\_P\_OK

**Table 8.3: Mapping of profile 02**

<span id="page-91-1"></span>**[SWS\_E2E\_00477]** dIf CheckReturn == E2E\_E\_OK and ProfileBehavior == 0, then the function E2E\_P02MapStatusToSM shall return the values depending on the value of

**Table 8.4: Mapping of profile 02**

<span id="page-91-0"></span>**[SWS\_E2E\_00381]** dIf CheckReturn != E2E\_E\_OK, then the function E2E\_P02Map StatusToSM() shall return E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_-](#page-19-0)*

92 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_P\_OK

E2E\_P\_WRONGSEQUENCE

E2E\_P\_WRONGSEQUENCE

<span id="page-91-2"></span>Status Return value

E2E\_P02STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P02STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P02STATUS\_NONEWDATA E2E\_P\_NONEWDATA

E2E\_P02STATUS\_OK

E2E\_P02STATUS\_SYNC

E2E\_P02STATUS\_INITIAL

Status:

E2E\_P02STATUS\_OK

E2E\_P02STATUS\_INITIAL

E2E\_P02STATUS\_SYNC

*[08528,](#page-19-0) [RS\\_E2E\\_08548\)](#page-21-1)*

E2E\_P02STATUS\_OKSOMELOST

E2E\_P02STATUS\_WRONGSEQUENCE

E2E\_P02STATUS\_OKSOMELOST

E2E\_P02STATUS\_WRONGSEQUENCE

This represents the pre-R4.2 behavior:

See [Table](#page-91-3) [8.4](#page-91-3)c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-91-3"></span>Status Return value

E2E\_P02STATUS\_WRONGCRC E2E\_P\_ERROR E2E\_P02STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P02STATUS\_NONEWDATA E2E\_P\_NONEWDATA

<span id="page-92-0"></span>**8.3.3 E2E Profile 4 routines**

*Service Name* E2E\_P04Protect

*Syntax* Std\_ReturnType E2E\_P04Protect (

)

uint8\* DataPtr, uint16 Length

*Parameters (in)* ConfigPtr Pointer to static configuration.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Syntax* Std\_ReturnType E2E\_P04ProtectInit (

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Parameters (inout)* StatePtr Pointer to port/data communication state.

calculation, handling of counter and Data ID.

[E2E\\_P04ProtectStateType\\*](#page-44-3) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

93 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[const E2E\\_P04ConfigType\\*](#page-43-3) ConfigPtr, [E2E\\_P04ProtectStateType\\*](#page-44-3) StatePtr,

Length Length of the data in bytes.

DataPtr Pointer to Data to be transmitted.

*Description* Protects the array/buffer to be transmitted using the E2E profile 4. This includes checksum

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

<span id="page-92-1"></span>**8.3.3.1 E2E\_P04Protect**

*Service ID [hex]* 0x70

*Parameters (out)* None

*Available via* E2E.h

<span id="page-92-2"></span>**8.3.3.2 E2E\_P04ProtectInit**

*Service Name* E2E\_P04ProtectInit

)

*Description* Initializes the protection state.

<span id="page-92-4"></span>**[SWS\_E2E\_00373]** d

*Service ID [hex]* 0x22

*Available via* E2E.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-92-3"></span>**[SWS\_E2E\_00338]** d

<span id="page-93-4"></span>**[SWS\_E2E\_00377]** dIn case State is NULL, E2E\_P04ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

[const E2E\\_P04ConfigType\\*](#page-43-3) ConfigPtr,

ConfigPtr Pointer to static configuration. Length Length of the data in bytes.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

reconstruct on output data. **Tags:** atp.Status=draft

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08539\)](#page-21-0)*

*Syntax* Std\_ReturnType E2E\_P04Check (

)

Checkstatus E2E Status of the received message

E2E\_E\_INPUTERR\_WRONG

calculation, handling of counter and Data ID. Detected Errors of received message will be

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

DataPtr Pointer to Data to be transmitted.

*Description* Protects data which is forwarded by using the E2E profile 04. This includes checksum

[const E2E\\_P04ConfigType\\*](#page-43-3) ConfigPtr, [E2E\\_P04CheckStateType\\*](#page-45-4) StatePtr,

5

94 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

const uint8\* DataPtr,

uint16 Length

[E2E\\_PCheckStatusType](#page-78-6) Checkstatus, [E2E\\_P04ProtectStateType](#page-44-3) StatePtr,

setting Counter to 0.c*[\(RS\\_E2E\\_08539\)](#page-21-0)*

*Service Name* E2E\_P04Forward (draft)

)

*Syntax* Std\_ReturnType E2E\_P04Forward (

uint16 Length,

uint8\* DataPtr

<span id="page-93-0"></span>**8.3.3.3 E2E\_P04Forward**

*Service ID [hex]* 0x33

*Parameters (out)* None

*Available via* E2E.h

<span id="page-93-1"></span>**8.3.3.4 E2E\_P04Check**

*Service Name* E2E\_P04Check

<span id="page-93-2"></span>**[SWS\_E2E\_00339]** d

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-93-3"></span>**[SWS\_E2E\_00584]**{DRAFT} d

4

ConfigPtr Pointer to static configuration. DataPtr Pointer to received data.

Length Length of the data in bytes.

E2E\_E\_INPUTERR\_WRONG

The function checks only one single data in one cycle, it does not determine/compute the

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Checks the Data received using the E2E profile 4. This includes CRC calculation, handling of

accumulated state of the communication link.

[E2E\\_P04CheckStateType\\*](#page-45-4) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

<span id="page-94-2"></span>**[SWS\_E2E\_00378]** dIn case State is NULL, E2E\_P04CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

95 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Parameters (inout)* StatePtr Pointer to received data.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

Counter and Data ID.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Syntax* Std\_ReturnType E2E\_P04CheckInit (

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

2. Status to E2E\_P04STATUS\_ERROR.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

*Service ID [hex]* 0x23

*Parameters (out)* None

*Available via* E2E.h

<span id="page-94-0"></span>**8.3.3.5 E2E\_P04CheckInit**

*Service Name* E2E\_P04CheckInit

)

*Description* Initializes the check state

<span id="page-94-1"></span>**[SWS\_E2E\_00350]** d

*Service ID [hex]* 0x24

*Available via* E2E.h

1. Counter to 0xFF'FF.

setting:

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-95-0"></span>**8.3.3.6 E2E\_P04MapStatusToSM**

*Service Name* E2E\_P04MapStatusToSM

)

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P04MapStatusToSM (

Std\_ReturnType CheckReturn, [E2E\\_P04CheckStatusType](#page-45-3) Status

*Parameters (in)* CheckReturn Return value of the E2E\_P04Check function

this is not relevant for the E2E state machine.

StatusToSMshall return the values depending on the value of Status:

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

<span id="page-95-4"></span>Status Return value E2E\_P04STATUS\_OK or E2E\_P04STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P04STATUS\_ERROR E2E\_P\_ERROR E2E\_P04STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P04STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P04STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

Status Status determined by E2E\_P04Check function

E2E state machine check function. The E2E Profile 4 delivers a more fine-granular status, but

*Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. *Description* The function maps the check status of Profile 4 to a generic check status, which can be used by

<span id="page-95-2"></span>**[SWS\_E2E\_00351]** dIf CheckReturn = E2E\_E\_OK, then the function E2E\_P04Map

**Table 8.5: Mapping of profile 04**

<span id="page-95-3"></span>**[SWS\_E2E\_00352]** dIf CheckReturn != E2E\_E\_OK, then the function E2E\_P04Map StatusToSM() shall return E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_-](#page-21-1)*

96 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-95-1"></span>**[SWS\_E2E\_00349]** d

*Service ID [hex]* 0x25

*Parameters (inout)* None *Parameters (out)* None

*Available via* E2E.h

See [Table](#page-95-4) [8.5](#page-95-4)c*[\(RS\\_E2E\\_08548\)](#page-21-1)*

*[08548\)](#page-21-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-96-0"></span>**8.3.4 E2E Profile 4m routines**

*Service Name* E2E\_P04mProtect

*Syntax* Std\_ReturnType E2E\_P04mProtect (

)

uint32 SourceID,

uint8\* DataPtr, uint16 Length

[const E2E\\_P04mConfigType\\*](#page-46-3) ConfigPtr, [E2E\\_P04mProtectStateType\\*](#page-47-2) StatePtr,

ConfigPtr Pointer to static configuration.

Length Length of the data in bytes.

*Description* Protects the array/buffer to be transmitted using the E2E profile 4m. This includes CRC

[E2E\\_P04mProtectStateType\\*](#page-47-2) StatePtr

5

97 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

DataPtr Pointer to Data to be transmitted.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

SourceID A system-unique identifier of the Data Source. MessageType Type of the message (request/response) MessageResult Result of the message (OK/ERROR)

> E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_WRONG

calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID.

For definitions for return values, see SWS\_E2E\_00047.

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

<span id="page-96-1"></span>**8.3.4.1 E2E\_P04mProtect**

<span id="page-96-3"></span>**[SWS\_E2E\_91005]** d

*Service ID [hex]* 0x46

*Parameters (out)* None

*Available via* E2E.h

<span id="page-96-4"></span>**[SWS\_E2E\_91006]** d

*Service ID [hex]* 0x47

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Service Name* E2E\_P04mProtectInit

)

*Syntax* Std\_ReturnType E2E\_P04mProtectInit (

<span id="page-96-2"></span>**8.3.4.2 E2E\_P04mProtectInit**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

E2E\_E\_OK

<span id="page-97-2"></span>**[SWS\_E2E\_00592]** dIn case State is NULL, E2E\_P04mProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

[const E2E\\_P04mConfigType\\*](#page-46-3) ConfigPtr,

ConfigPtr Pointer to static configuration. Length Length of the data in bytes.

Checkstatus E2E Status of the received message

MessageResult Result of the message (OK/ERROR)

DataPtr Pointer to Data to be transmitted.

*Description* Protects data which is forwarded by using the E2E profile 4m. This includes CRC calculation,

98 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

of received message will be reconstruct on output data.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

**Tags:** atp.Status=draft

SourceID A system-unique identifier of the Data Source. MessageType Type of the message (request/response)

> E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_WRONG

handling of Counter, Data ID, Message Type, Message Result, and Source ID. Detected Errors

For definitions for return values, see SWS\_E2E\_00047.

[E2E\\_PCheckStatusType](#page-78-6) Checkstatus, [E2E\\_P04mProtectStateType\\*](#page-47-2) StatePtr,

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

*Parameters (inout)* None

*Available via* E2E.h

<span id="page-97-0"></span>**8.3.4.3 E2E\_P04mForward**

<span id="page-97-1"></span>**[SWS\_E2E\_91007]**{DRAFT} d

*Service ID [hex]* 0x48

*Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08539\)](#page-21-0)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Description* Initializes the protection state.

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

setting Counter to 0.c*[\(RS\\_E2E\\_08539\)](#page-21-0)*

*Service Name* E2E\_P04mForward (draft)

)

*Syntax* Std\_ReturnType E2E\_P04mForward (

uint16 Length,

uint32 SourceID,

uint8\* DataPtr

<span id="page-98-0"></span>**8.3.4.4 E2E\_P04mSourceCheck**

*Service Name* E2E\_P04mSourceCheck

)

*Syntax* Std\_ReturnType E2E\_P04mSourceCheck (

uint32 SourceID,

uint16 Length

*Parameters (inout)* StatePtr Pointer to received data.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

client).

const uint8\* DataPtr,

[const E2E\\_P04mConfigType\\*](#page-46-3) ConfigPtr, [E2E\\_P04mCheckStateType\\*](#page-48-5) StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

Length Length of the data in bytes.

SourceID A system-unique identifier of the Data Source. MessageType Type of the message (request/response) MessageResult Result of the message (OK/ERROR)

> E2E\_E\_INTERR E2E\_E\_OK

*Description* Checks the Data received using the E2E profile 4m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID.

99 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

accumulated state of the communication link.

E2E\_E\_INPUTERR\_WRONG

The function checks only one single data in one cycle, it does not determine/compute the

This function is intended for usage at the data source (i.e., in case of C/S communication at the

For definitions for return values, see SWS\_E2E\_00047.

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

<span id="page-98-1"></span>**[SWS\_E2E\_91002]** d

*Service ID [hex]* 0x43

*Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-99-0"></span>**8.3.4.5 E2E\_P04mSinkCheck**

*Service Name* E2E\_P04mSinkCheck

)

*Syntax* Std\_ReturnType E2E\_P04mSinkCheck (

uint32\* SourceID,

uint16 Length

*Parameters (inout)* StatePtr Pointer to received data.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

server).

*Syntax* Std\_ReturnType E2E\_P04mCheckInit (

const uint8\* DataPtr,

[const E2E\\_P04mConfigType\\*](#page-46-3) ConfigPtr, [E2E\\_P04mCheckStateType](#page-48-5) StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

*Parameters (out)* SourceID A system-unique identifier of the Data Source.

accumulated state of the communication link.

[E2E\\_P04mCheckStateType\\*](#page-48-5) StatePtr

5

100 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Length Length of the data in bytes.

MessageType Type of the message (request/response) MessageResult Result of the message (OK/ERROR)

E2E\_E\_INPUTERR\_WRONG

The function checks only one single data in one cycle, it does not determine/compute the

This function is intended for usage at the data sink (i.e., in case of C/S communication at the

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Checks the Data received using the E2E profile 4m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID.

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

<span id="page-99-3"></span>**[SWS\_E2E\_91003]** d

*Service ID [hex]* 0x44

*Available via* E2E.h

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Service Name* E2E\_P04mCheckInit

)

<span id="page-99-1"></span>**8.3.4.6 E2E\_P04mCheckInit**

<span id="page-99-2"></span>**[SWS\_E2E\_91001]** d

*Service ID [hex]* 0x42

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

E2E\_E\_OK

<span id="page-100-2"></span>**[SWS\_E2E\_00593]** dIn case State is NULL, E2E\_P04mCheckInit shall return immedi-

with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure, setting:

CheckReturn Return value of the E2E\_P04mSinkCheck/E2E\_P04mSource

Status Status determined by E2E\_P04mSinkCheck/E2E\_P04mSource

by E2E state machine check function. The E2E Profile 4m delivers a more fine-granular status,

Check function

Check function

*Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. *Description* The function maps the check status of Profile 4m to a generic check status, which can be used

<span id="page-100-3"></span>**[SWS\_E2E\_00594]** dIf CheckReturn = E2E\_E\_OK, then the function E2E\_P04mMap

101 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

but this is not relevant for the E2E state machine.

StatusToSMshall return the values depending on the value of Status:

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

*Parameters (inout)* None

*Available via* E2E.h

1. Counter to 0xFF'FF.

c*[\(RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-100-1"></span>**[SWS\_E2E\_91004]** d

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

See [Table](#page-101-4) [8.6](#page-101-4)c*[\(RS\\_E2E\\_08539\)](#page-21-0)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

ately

*Description* Initializes the check state

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

2. Status to E2E\_P04MSTATUS\_ERROR.

<span id="page-100-0"></span>**8.3.4.7 E2E\_P04mMapStatusToSM**

*Service Name* E2E\_P04mMapStatusToSM

)

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P04mMapStatusToSM (

Std\_ReturnType CheckReturn, [E2E\\_P04mCheckStatusType](#page-48-4) Status

E2E\_P\_OK

**Table 8.6: Mapping Of profile 04m**

<span id="page-101-3"></span>**[SWS\_E2E\_00595]** dIf CheckReturn != E2E\_E\_OK, then the function E2E\_P04mMap StatusToSM() shall return E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_-](#page-21-0)*

> [const E2E\\_P05ConfigType\\*](#page-49-3) ConfigPtr, [E2E\\_P05ProtectStateType\\*](#page-50-3) StatePtr,

Length Length of the data in bytes

DataPtr Pointer to Data to be transmitted.

*Description* Protects the array/buffer to be transmitted using the E2E profile 5. This includes checksum

102 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

<span id="page-101-4"></span>Status Return value

E2E\_P04MSTATUS\_ERROR E2E\_P\_ERROR E2E\_P04MSTATUS\_REPEATED E2E\_P\_REPEATED E2E\_P04MSTATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P04MSTATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P04MSTATUS\_OK or E2E\_P04MSTATUS\_

<span id="page-101-0"></span>**8.3.5 E2E Profile 5 routines**

*Service Name* E2E\_P05Protect

*Syntax* Std\_ReturnType E2E\_P05Protect (

)

uint8\* DataPtr, uint16 Length

*Parameters (in)* ConfigPtr Pointer to static configuration.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

calculation, handling of counter.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Parameters (inout)* StatePtr Pointer to port/data communication state.

<span id="page-101-1"></span>**8.3.5.1 E2E\_P05Protect**

*Service ID [hex]* 0x26

*Parameters (out)* None

*Available via* E2E.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-101-2"></span>**[SWS\_E2E\_00446]** d

OKSOMELOST

*[08539\)](#page-21-0)*

<span id="page-102-0"></span>**8.3.5.2 E2E\_P05ProtectInit**

*Service Name* E2E\_P05ProtectInit

)

*Description* Initializes the protection state.

setting Counter to 0.c*[\(RS\\_E2E\\_08539\)](#page-21-0)*

*Service Name* E2E\_P05Forward (draft)

)

*Syntax* Std\_ReturnType E2E\_P05Forward (

uint16 Length,

uint8\* DataPtr

*Syntax* Std\_ReturnType E2E\_P05ProtectInit (

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

[E2E\\_P05ProtectStateType\\*](#page-50-3) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

<span id="page-102-4"></span>**[SWS\_E2E\_00448]** dIn case State is NULL, E2E\_P05ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

[const E2E\\_P05ConfigType\\*](#page-49-3) ConfigPtr,

ConfigPtr Pointer to static configuration. Length Length of the data in bytes.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

Checkstatus E2E Status of the received message

DataPtr Pointer to Data to be transmitted.

5

103 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[E2E\\_PCheckStatusType](#page-78-6) Checkstatus, [E2E\\_P05ProtectStateType\\*](#page-50-3) StatePtr,

<span id="page-102-2"></span>**[SWS\_E2E\_00447]** d

*Service ID [hex]* 0x27

*Available via* E2E.h

<span id="page-102-1"></span>**8.3.5.3 E2E\_P05Forward**

*Service ID [hex]* 0x34

*Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-102-3"></span>**[SWS\_E2E\_00585]**{DRAFT} d

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

For definitions for return values, see SWS\_E2E\_00047.

4

*Description* Protects data which is forwarded by using the E2E profile 05. This includes checksum

[const E2E\\_P05ConfigType\\*](#page-49-3) ConfigPtr, [E2E\\_P05CheckStateType\\*](#page-51-4) StatePtr,

ConfigPtr Pointer to static configuration. DataPtr Pointer to received data.

Length Length of the data in bytes.

E2E\_E\_INPUTERR\_WRONG

The function checks only one single data in one cycle, it does not determine/compute the

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Checks the Data received using the E2E profile 5. This includes CRC calculation, handling of

104 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Parameters (inout)* StatePtr Pointer to port/data communication state.

accumulated state of the communication link.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

Counter.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

const uint8\* DataPtr,

uint16 Length

E2E\_E\_INPUTERR\_WRONG

calculation, handling of counter and Data ID. Detected Errors of received message will be

E2E\_E\_INTERR E2E\_E\_OK

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

reconstruct on output data. **Tags:** atp.Status=draft

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08539\)](#page-21-0)*

*Syntax* Std\_ReturnType E2E\_P05Check (

)

*Available via* E2E.h

<span id="page-103-0"></span>**8.3.5.4 E2E\_P05Check**

*Service ID [hex]* 0x28

*Parameters (out)* None

*Available via* E2E.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* E2E\_P05Check

<span id="page-103-1"></span>**[SWS\_E2E\_00449]** d

<span id="page-104-0"></span>**8.3.5.5 E2E\_P05CheckInit**

*Service Name* E2E\_P05CheckInit

)

*Description* Initializes the check state

*Syntax* Std\_ReturnType E2E\_P05CheckInit (

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

2. Status to E2E\_P05STATUS\_ERROR.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-104-1"></span>**8.3.5.6 E2E\_P05MapStatusToSM**

*Service Name* E2E\_P05MapStatusToSM

)

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P05MapStatusToSM (

Std\_ReturnType CheckReturn, [E2E\\_P05CheckStatusType](#page-51-3) Status

*Parameters (in)* CheckReturn Return value of the E2E\_P05Check function

Status Status determined by E2E\_P05Check function

*Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. 5

105 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[E2E\\_P05CheckStateType\\*](#page-51-4) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

<span id="page-104-4"></span>**[SWS\_E2E\_00451]** dIn case State is NULL, E2E\_P05CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

<span id="page-104-2"></span>**[SWS\_E2E\_00450]** d

*Service ID [hex]* 0x29

*Available via* E2E.h

1. Counter to 0xFF

<span id="page-104-3"></span>**[SWS\_E2E\_00452]** d

*Service ID [hex]* 0x2a

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

setting:

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

4 *Description* The function maps the check status of Profile 5 to a generic check status, which can be used by

<span id="page-105-3"></span>**[SWS\_E2E\_00453]** dIf CheckReturn = E2E\_E\_OK, then the function E2E\_P05Map

**Table 8.7: Mapping of profile 05**

<span id="page-105-4"></span>**[SWS\_E2E\_00454]** dIf CheckReturn != E2E\_E\_OK, then the function E2E\_P05Map StatusToSM() shall return E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_-](#page-21-1)*

> [const E2E\\_P06ConfigType\\*](#page-52-3) ConfigPtr, [E2E\\_P06ProtectStateType\\*](#page-53-4) StatePtr,

Length Length of the data in bytes.

DataPtr Pointer to Data to be transmitted.

5

106 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

this is not relevant for the E2E state machine.

StatusToSM shall return the values depending on the value of Status:

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

See [Table](#page-105-5) [8.7](#page-105-5)c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-105-5"></span>Status Return value E2E\_P05STATUS\_OK or E2E\_P05STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P05STATUS\_ERROR E2E\_P\_ERROR E2E\_P05STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P05STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P05STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

*Available via* E2E.h

*[08548\)](#page-21-1)*

<span id="page-105-0"></span>**8.3.6 E2E Profile 6 routines**

*Service Name* E2E\_P06Protect

*Syntax* Std\_ReturnType E2E\_P06Protect (

)

uint8\* DataPtr, uint16 Length

*Parameters (in)* ConfigPtr Pointer to static configuration.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

<span id="page-105-1"></span>**8.3.6.1 E2E\_P06Protect**

*Service ID [hex]* 0x2b

*Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-105-2"></span>**[SWS\_E2E\_00393]** d

E2E state machine check function. The E2E Profile 5 delivers a more fine-granular status, but

For definitions for return values, see SWS\_E2E\_00047.

4

*Description* Protects the array/buffer to be transmitted using the E2E profile 6. This includes checksum

[E2E\\_P06ProtectStateType\\*](#page-53-4) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

<span id="page-106-2"></span>**[SWS\_E2E\_00456]** dIn case State is NULL, E2E\_P06ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

107 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_E\_INPUTERR\_WRONG

E2E\_E\_INTERR E2E\_E\_OK

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

calculation, handling of counter.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Syntax* Std\_ReturnType E2E\_P06ProtectInit (

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

setting Counter to 0.c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

*Available via* E2E.h

<span id="page-106-0"></span>**8.3.6.2 E2E\_P06ProtectInit**

*Service Name* E2E\_P06ProtectInit

)

*Description* Initializes the protection state.

<span id="page-106-1"></span>**[SWS\_E2E\_00455]** d

*Service ID [hex]* 0x2c

*Available via* E2E.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-107-0"></span>**8.3.6.3 E2E\_P06Forward**

*Service ID [hex]* 0x35

*Parameters (out)* None

*Available via* E2E.h

<span id="page-107-1"></span>**8.3.6.4 E2E\_P06Check**

*Service ID [hex]* 0x2d

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* E2E\_P06Check

<span id="page-107-2"></span>**[SWS\_E2E\_00457]** d

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-107-3"></span>**[SWS\_E2E\_00586]**{DRAFT} d

*Service Name* E2E\_P06Forward (draft)

)

*Syntax* Std\_ReturnType E2E\_P06Forward (

uint16 Length,

uint8\* DataPtr

[const E2E\\_P06ConfigType\\*](#page-52-3) ConfigPtr,

ConfigPtr Pointer to static configuration. Length Length of the data in bytes.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

reconstruct on output data. **Tags:** atp.Status=draft

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08539\)](#page-21-0)*

*Syntax* Std\_ReturnType E2E\_P06Check (

)

Checkstatus E2E Status of the received message

E2E\_E\_INPUTERR\_WRONG

calculation, handling of counter and Data ID. Detected Errors of received message will be

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

DataPtr Pointer to Data to be transmitted.

*Description* Protects data which is forwarded by using the E2E profile 06. This includes checksum

[const E2E\\_P06ConfigType\\*](#page-52-3) ConfigPtr, [E2E\\_P06CheckStateType\\*](#page-53-5) StatePtr,

ConfigPtr Pointer to static configuration. DataPtr Pointer to received data.

Length Length of the data in bytes. 5

108 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

const uint8\* DataPtr,

uint16 Length

[E2E\\_PCheckStatusType](#page-78-6) Checkstatus, [E2E\\_P06ProtectStateType\\*](#page-53-4) StatePtr,

For definitions for return values, see SWS\_E2E\_00047.

4

*Description* Checks the Data received using the E2E profile 6. This includes CRC calculation, handling of

E2E\_E\_INPUTERR\_WRONG

The function checks only one single data in one cycle, it does not determine/compute the

E2E\_E\_INTERR E2E\_E\_OK

*Parameters (inout)* StatePtr Pointer to port/data communication state.

accumulated state of the communication link.

[E2E\\_P06CheckStateType\\*](#page-53-5) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

<span id="page-108-2"></span>**[SWS\_E2E\_00459]** dIn case State is NULL, E2E\_P06CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

109 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

Counter.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Syntax* Std\_ReturnType E2E\_P06CheckInit (

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

2. Status to E2E\_P06STATUS\_ERROR.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

*Parameters (out)* None

*Available via* E2E.h

<span id="page-108-0"></span>**8.3.6.5 E2E\_P06CheckInit**

*Service Name* E2E\_P06CheckInit

)

*Description* Initializes the check state

<span id="page-108-1"></span>**[SWS\_E2E\_00458]** d

*Service ID [hex]* 0x2e

*Available via* E2E.h

1. Counter to 0xFF

setting:

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-109-0"></span>**8.3.6.6 E2E\_P06MapStatusToSM**

*Service Name* E2E\_P06MapStatusToSM

)

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P06MapStatusToSM (

Std\_ReturnType CheckReturn, [E2E\\_P06CheckStatusType](#page-54-2) Status

*Parameters (in)* CheckReturn Return value of the E2E\_P06Check function

this is not relevant for the E2E state machine.

StatusToSM shall return the values depending on the value of Status:

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

See [Table](#page-109-4) [8.8](#page-109-4)c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-109-4"></span>Status Return value E2E\_P06STATUS\_OK or E2E\_P06STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P06STATUS\_ERROR E2E\_P\_ERROR E2E\_P06STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P06STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P06STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

Status Status determined by E2E\_P06Check function

E2E state machine check function. The E2E Profile 6 delivers a more fine-granular status, but

*Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. *Description* The function maps the check status of Profile 6 to a generic check status, which can be used by

<span id="page-109-2"></span>**[SWS\_E2E\_00461]** dIf CheckReturn = E2E\_E\_OK, then the function E2E\_P06Map

**Table 8.8: Mapping of profile 06**

<span id="page-109-3"></span>**[SWS\_E2E\_00462]** dIf CheckReturn != E2E\_E\_OK, then the function E2E\_P06Map StatusToSM() shall return E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_-](#page-21-1)*

110 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-109-1"></span>**[SWS\_E2E\_00460]** d

*Service ID [hex]* 0x2f

*Parameters (inout)* None *Parameters (out)* None

*Available via* E2E.h

*[08548\)](#page-21-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-110-0"></span>**8.3.7 E2E Profile 7 routines**

*Service Name* E2E\_P07Protect

*Syntax* Std\_ReturnType E2E\_P07Protect (

)

uint8\* DataPtr, uint32 Length

*Parameters (in)* ConfigPtr Pointer to static configuration.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Syntax* Std\_ReturnType E2E\_P07ProtectInit (

*Parameters (inout)* StatePtr Pointer to port/data communication state.

calculation, handling of counter and Data ID.

[E2E\\_P07ProtectStateType\\*](#page-56-4) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

5

111 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[const E2E\\_P07ConfigType\\*](#page-55-3) ConfigPtr, [E2E\\_P07ProtectStateType\\*](#page-56-4) StatePtr,

Length Length of the data in bytes.

DataPtr Pointer to Data to be transmitted.

*Description* Protects the array/buffer to be transmitted using the E2E profile 7. This includes checksum

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

<span id="page-110-1"></span>**8.3.7.1 E2E\_P07Protect**

*Service ID [hex]* 0x21

*Parameters (out)* None

*Available via* E2E.h

<span id="page-110-2"></span>**8.3.7.2 E2E\_P07ProtectInit**

*Service Name* E2E\_P07ProtectInit

)

<span id="page-110-4"></span>**[SWS\_E2E\_00547]** d

*Service ID [hex]* 0x77

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-110-3"></span>**[SWS\_E2E\_00546]** d

For definitions for return values, see SWS\_E2E\_00047.

4

<span id="page-111-2"></span>**[SWS\_E2E\_00551]** dIn case State is NULL, E2E\_P07ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

E2E\_E\_INPUTERR\_WRONG

E2E\_E\_INTERR E2E\_E\_OK

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

setting Counter to 0.c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

*Description* Initializes the protection state.

*Available via* E2E.h

<span id="page-111-0"></span>**8.3.7.3 E2E\_P07Forward**

*Service ID [hex]* 0x39

*Parameters (out)* None

*Available via* E2E.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-111-1"></span>**[SWS\_E2E\_00590]**{DRAFT} d

*Service Name* E2E\_P07Forward (draft)

)

*Syntax* Std\_ReturnType E2E\_P07Forward (

uint32 Length,

uint8\* DataPtr

[E2E\\_P07ConfigType\\*](#page-55-3) ConfigPtr,

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

reconstruct on output data. **Tags:** atp.Status=draft

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08539\)](#page-21-0)*

[E2E\\_PCheckStatusType](#page-78-6) Checkstatus, [E2E\\_P07ProtectStateType\\*](#page-56-4) StatePtr,

ConfigPtr Pointer to static configuration. Length Length of the data in bytes.

Checkstatus E2E Status of the received message

E2E\_E\_INPUTERR\_WRONG

calculation, handling of counter and Data ID. Detected Errors of received message will be

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

DataPtr Pointer to Data to be transmitted.

*Description* Protects data which is forwarded by using the E2E profile 07. This includes checksum

112 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-112-0"></span>**8.3.7.4 E2E\_P07Check**

*Service ID [hex]* 0x78

*Parameters (out)* None

*Available via* E2E.h

<span id="page-112-1"></span>**8.3.7.5 E2E\_P07CheckInit**

*Service Name* E2E\_P07CheckInit

)

<span id="page-112-3"></span>**[SWS\_E2E\_00549]** d

*Service ID [hex]* 0x79

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* E2E\_P07Check

*Syntax* Std\_ReturnType E2E\_P07Check (

)

[const E2E\\_P07ConfigType\\*](#page-55-3) ConfigPtr, [E2E\\_P07CheckStateType\\*](#page-56-5) StatePtr,

ConfigPtr Pointer to static configuration. DataPtr Pointer to received data.

Length Length of the data in bytes.

E2E\_E\_INPUTERR\_WRONG

The function checks only one single data in one cycle, it does not determine/compute the

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

5

113 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Checks the Data received using the E2E profile 7. This includes CRC calculation, handling of

accumulated state of the communication link.

[E2E\\_P07CheckStateType\\*](#page-56-5) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

const uint8\* DataPtr,

uint32 Length

*Parameters (inout)* StatePtr Pointer to received data.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

Counter and Data ID.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Syntax* Std\_ReturnType E2E\_P07CheckInit (

<span id="page-112-2"></span>**[SWS\_E2E\_00548]** d

4

<span id="page-113-2"></span>**[SWS\_E2E\_00552]** dIn case State is NULL, E2E\_P07CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

*Description* Initializes the check state

1. Counter to 0xFF'FF'FF'FF

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-113-0"></span>**8.3.7.6 E2E\_P07MapStatusToSM**

*Service Name* E2E\_P07MapStatusToSM

)

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P07MapStatusToSM (

[E2E\\_PCheckStatusType](#page-78-6) return, [E2E\\_P07CheckStatusType](#page-57-2) Status

this is not relevant for the E2E state machine.

StatusToSM shall return the values depending on the value of Status:

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

<span id="page-113-4"></span>Status Return value E2E\_P07STATUS\_OK or E2E\_P07STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P07STATUS\_ERROR E2E\_P\_ERROR

return Profile-independent status of the reception on one single Data in

E2E state machine check function. The E2E Profile 7 delivers a more fine-granular status, but

one cycle.

*Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. *Description* The function maps the check status of Profile 7 to a generic check status, which can be used by

<span id="page-113-3"></span>**[SWS\_E2E\_00553]** dIf CheckReturn = E2E\_E\_OK, then the function E2E\_P07Map

5

114 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Status Status determined by E2E\_P07Check function

<span id="page-113-1"></span>**[SWS\_E2E\_00550]** d

*Service ID [hex]* 0x80

*Parameters (inout)* None *Parameters (out)* None

*Available via* E2E.h

See [Table](#page-113-4) [8.9](#page-113-4)c*[\(RS\\_E2E\\_08548\)](#page-21-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

2. Status to E2E\_P07STATUS\_ERROR.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Available via* E2E.h

setting:

4

**Table 8.9: Mapping of profile 07**

<span id="page-114-3"></span>**[SWS\_E2E\_00554]** dIf CheckReturn != E2E\_E\_OK, then the function E2E\_P07Map StatusToSM() shall return E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_-](#page-21-1)*

> [const E2E\\_P07mConfigType\\*](#page-58-3) ConfigPtr, [E2E\\_P07mProtectStateType\\*](#page-59-4) StatePtr,

ConfigPtr Pointer to static configuration.

Length Length of the data in bytes.

*Description* Protects the array/buffer to be transmitted using the E2E profile 7m. This includes CRC

115 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

DataPtr Pointer to Data to be transmitted.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

SourceID A system-unique identifier of the Data Source. MessageType Type of the message (request/response) MessageResult Result of the message (OK/ERROR)

> E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_WRONG

calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID.

For definitions for return values, see SWS\_E2E\_00047.

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

E2E\_P07STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P07STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P07STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

*[08548\)](#page-21-1)*

<span id="page-114-0"></span>**8.3.8 E2E Profile 7m routines**

*Service Name* E2E\_P07mProtect

*Syntax* Std\_ReturnType E2E\_P07mProtect (

)

uint32 SourceID,

uint8\* DataPtr, uint32 Length

<span id="page-114-1"></span>**8.3.8.1 E2E\_P07mProtect**

<span id="page-114-2"></span>**[SWS\_E2E\_91014]** d

*Service ID [hex]* 0x4b

*Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-115-0"></span>**8.3.8.2 E2E\_P07mProtectInit**

*Service Name* E2E\_P07mProtectInit

)

*Description* Initializes the protection state.

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

setting Counter to 0.c*[\(RS\\_E2E\\_08539\)](#page-21-0)*

*Service Name* E2E\_P07mForward (draft)

)

*Syntax* Std\_ReturnType E2E\_P07mForward (

uint32 Length,

uint32 SourceID,

uint8\* DataPtr

*Syntax* Std\_ReturnType E2E\_P07mProtectInit (

[E2E\\_P07mProtectStateType\\*](#page-59-4) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

<span id="page-115-4"></span>**[SWS\_E2E\_00596]** dIn case State is NULL, E2E\_P07mProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

[const E2E\\_P07mConfigType\\*](#page-58-3) ConfigPtr,

ConfigPtr Pointer to static configuration. Length Length of the data in bytes.

Checkstatus E2E Status of the received message

MessageResult Result of the message (OK/ERROR) 5

116 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

SourceID A system-unique identifier of the Data Source. MessageType Type of the message (request/response)

[E2E\\_PCheckStatusType](#page-78-6) Checkstatus, [E2E\\_P07mProtectStateType\\*](#page-59-4) StatePtr,

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

<span id="page-115-2"></span>**[SWS\_E2E\_91015]** d

*Service ID [hex]* 0x4c

*Available via* E2E.h

<span id="page-115-1"></span>**8.3.8.3 E2E\_P07mForward**

<span id="page-115-3"></span>**[SWS\_E2E\_91016]**{DRAFT} d

*Service ID [hex]* 0x4d

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

For definitions for return values, see SWS\_E2E\_00047.

4

DataPtr Pointer to Data to be transmitted.

*Description* Protects data which is forwarded by using the E2E profile 7m. This includes CRC calculation,

of received message will be reconstruct on output data.

[const E2E\\_P07mConfigType\\*](#page-58-3) ConfigPtr, [E2E\\_P07mCheckStateType\\*](#page-59-5) StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

Length Length of the data in bytes.

SourceID A system-unique identifier of the Data Source. MessageType Type of the message (request/response) MessageResult Result of the message (OK/ERROR)

> E2E\_E\_INTERR E2E\_E\_OK

5

117 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

E2E\_E\_INPUTERR\_WRONG

handling of Counter, Data ID, Message Type, Message Result, and Source ID. Detected Errors

E2E\_E\_INTERR E2E\_E\_OK

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

**Tags:** atp.Status=draft

*Syntax* Std\_ReturnType E2E\_P07mSourceCheck (

uint32 SourceID,

uint32 Length

*Parameters (inout)* StatePtr Pointer to received data.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

const uint8\* DataPtr,

*Parameters (out)* None

*Available via* E2E.h

<span id="page-116-1"></span>**[SWS\_E2E\_91018]** d

*Service ID [hex]* 0x4f

*Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-116-0"></span>**8.3.8.4 E2E\_P07mSourceCheck**

*Service Name* E2E\_P07mSourceCheck

)

4 *Description* Checks the Data received using the E2E profile 7m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID.

accumulated state of the communication link.

[const E2E\\_P07mConfigType\\*](#page-58-3) ConfigPtr, [E2E\\_P07mCheckStateType\\*](#page-59-5) StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

*Parameters (out)* SourceID A system-unique identifier of the Data Source.

accumulated state of the communication link.

Length Length of the data in bytes.

MessageType Type of the message (request/response) MessageResult Result of the message (OK/ERROR)

E2E\_E\_INPUTERR\_WRONG

The function checks only one single data in one cycle, it does not determine/compute the

This function is intended for usage at the data sink (i.e., in case of C/S communication at the

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Checks the Data received using the E2E profile 7m. This includes CRC calculation, handling of Counter, Data ID, Message Type, Message Result, and Source ID.

118 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Std\_MessageTypeType MessageType, Std\_MessageResultType MessageResult,

client).

*Available via* E2E.h

<span id="page-117-1"></span>**[SWS\_E2E\_91017]** d

*Service ID [hex]* 0x4e

*Available via* E2E.h

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Service Name* E2E\_P07mSinkCheck

)

*Syntax* Std\_ReturnType E2E\_P07mSinkCheck (

uint32\* SourceID,

uint32 Length

*Parameters (inout)* StatePtr Pointer to received data.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

server).

const uint8\* DataPtr,

<span id="page-117-0"></span>**8.3.8.5 E2E\_P07mSinkCheck**

The function checks only one single data in one cycle, it does not determine/compute the

This function is intended for usage at the data source (i.e., in case of C/S communication at the

<span id="page-118-0"></span>**8.3.8.6 E2E\_P07mCheckInit**

*Service Name* E2E\_P07mCheckInit

)

*Description* Initializes the check state

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

1. Counter to 0xFF'FF'FF'FF.

<span id="page-118-1"></span>**8.3.8.7 E2E\_P07mMapStatusToSM**

*Service Name* E2E\_P07mMapStatusToSM

)

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P07mMapStatusToSM (

Std\_ReturnType CheckReturn, [E2E\\_P07mCheckStatusType](#page-60-4) Status

CheckReturn Return value of the E2E\_P07mSinkCheck/E2E\_P07mSource

Status Status determined by E2E\_P07mSinkCheck/E2E\_P07mSource

Check function

Check function

5

119 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

2. Status to E2E\_P07MSTATUS\_ERROR.

*Syntax* Std\_ReturnType E2E\_P07mCheckInit (

[E2E\\_P07mCheckStateType\\*](#page-59-5) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

<span id="page-118-4"></span>**[SWS\_E2E\_00597]** dIn case State is NULL, E2E\_P07mCheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

<span id="page-118-2"></span>**[SWS\_E2E\_91012]** d

*Service ID [hex]* 0x49

*Available via* E2E.h

setting:

c*[\(RS\\_E2E\\_08539\)](#page-21-0)*

<span id="page-118-3"></span>**[SWS\_E2E\_91013]** d

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

4 *Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. *Description* The function maps the check status of Profile 7m to a generic check status, which can be used

<span id="page-119-3"></span>**[SWS\_E2E\_00598]** dIf CheckReturn = E2E\_E\_OK, then the function E2E\_P07mMap

**Table 8.10: Mapping of profile 07m**

<span id="page-119-4"></span>**[SWS\_E2E\_00599]** dIf CheckReturn != E2E\_E\_OK, then the function E2E\_P07mMap StatusToSM() shall return E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_-](#page-21-0)*

> [const E2E\\_P08ConfigType\\*](#page-61-3) ConfigPtr, [E2E\\_P08ProtectStateType\\*](#page-61-4) StatePtr,

Length Length of the data in bytes

5

120 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_P\_OK

but this is not relevant for the E2E state machine.

StatusToSMshall return the values depending on the value of Status:

<span id="page-119-5"></span>Status Return value

E2E\_P07MSTATUS\_ERROR E2E\_P\_ERROR E2E\_P07MSTATUS\_REPEATED E2E\_P\_REPEATED E2E\_P07MSTATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P07MSTATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

*Available via* E2E.h

c*[\(RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

See [Table](#page-119-5) [8.10](#page-119-5)c*[\(RS\\_E2E\\_08539\)](#page-21-0)*

E2E\_P07MSTATUS\_OK or E2E\_P07MSTATUS\_

<span id="page-119-0"></span>**8.3.9 E2E Profile 8 routines**

*Service Name* E2E\_P08Protect

*Syntax* Std\_ReturnType E2E\_P08Protect (

)

uint8\* DataPtr, uint32 Length

*Parameters (in)* ConfigPtr Pointer to static configuration.

*Parameters (inout)* StatePtr Pointer to port/data communication state. *Parameters (out)* DataPtr Pointer to Data to be transmitted.

<span id="page-119-1"></span>**8.3.9.1 E2E\_P08Protect**

*Service ID [hex]* 0x57

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-119-2"></span>**[SWS\_E2E\_91036]** d

OKSOMELOST

*[08539\)](#page-21-0)*

by E2E state machine check function. The E2E Profile 7m delivers a more fine-granular status,

For definitions for return values, see SWS\_E2E\_00047.

4

*Description* Protects the array/buffer to be transmitted using the E2E profile 08. This includes checksum

calculation, handling of counter and Data ID.

[E2E\\_P08ProtectStateType\\*](#page-61-4) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

setting Counter to 0.c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

E2E\_E\_INPUTERR\_WRONG

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08539\)](#page-21-0)* RS\_E2E\_08528, RS\_E2E\_08539, RS\_

<span id="page-120-2"></span>**[SWS\_E2E\_10004]** dIn case State is NULL, E2E\_P08ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

121 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_E\_INTERR E2E\_E\_OK

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

*Available via* E2E.h

<span id="page-120-0"></span>**8.3.9.2 E2E\_P08ProtectInit**

<span id="page-120-1"></span>**[SWS\_E2E\_91037]** d

*Service ID [hex]* 0x58

*Available via* E2E.h

E2E\_08527)

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08539\)](#page-21-0)*

*Service Name* E2E\_P08ProtectInit

)

*Description* Initializes the protection state.

*Syntax* Std\_ReturnType E2E\_P08ProtectInit (

<span id="page-121-0"></span>**8.3.9.3 E2E\_P08Forward**

*Service ID [hex]* 0x59

*Parameters (out)* None

*Available via* E2E.h

<span id="page-121-1"></span>**8.3.9.4 E2E\_P08Check**

*Service ID [hex]* 0x5a

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-121-3"></span>**[SWS\_E2E\_91039]** d

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08539\)](#page-21-0)*

*Service Name* E2E\_P08Check

*Syntax* Std\_ReturnType E2E\_P08Check (

)

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-121-2"></span>**[SWS\_E2E\_91038]**{DRAFT} d

*Service Name* E2E\_P08Forward (draft)

)

*Syntax* Std\_ReturnType E2E\_P08Forward (

uint32 Length,

uint8\* DataPtr

[const E2E\\_P08ConfigType\\*](#page-61-3) ConfigPtr,

ConfigPtr Pointer to static configuration. Length Length of the data in bytes.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

reconstruct on output data. **Tags:** atp.Status=draft

Checkstatus E2E Status of the received message

E2E\_E\_INPUTERR\_WRONG

calculation, handling of counter and Data ID. Detected Errors of received message will be

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

DataPtr Pointer to Data to be transmitted.

*Description* Protects data which is forwarded by using the E2E profile 08. This includes checksum

[const E2E\\_P08ConfigType\\*](#page-61-3) ConfigPtr, [E2E\\_P08CheckStateType\\*](#page-62-2) StatePtr,

ConfigPtr Pointer to static configuration. DataPtr Pointer to received data.

Length Length of the data in bytes. 5

122 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

const uint8\* DataPtr,

uint32 Length

[E2E\\_PCheckStatusType](#page-78-6) Checkstatus, [E2E\\_P08ProtectStateType](#page-61-4) StatePtr,

For definitions for return values, see SWS\_E2E\_00047.

4

*Description* Checks the Data received using the E2E profile 08. This includes CRC calculation, handling of

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08539\)](#page-21-0)* (RS\_E2E\_08528, RS\_E2E\_08539, RS\_

determine/compute the accumulated state of the communication link.

E2E\_E\_INPUTERR\_WRONG

Counter and Data ID. The function checks only one single data in one cycle, it does not

E2E\_E\_INTERR E2E\_E\_OK

*Parameters (inout)* StatePtr Pointer to received data.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

*Parameters (out)* None

*Available via* E2E.h

<span id="page-122-0"></span>**8.3.9.5 E2E\_P08CheckInit**

*Service Name* E2E\_P08CheckInit

)

*Description* Initializes the check state

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08539\)](#page-21-0)*

1. Counter to 0xFF'FF'FF'FF

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

2. Status to E2E\_P08STATUS\_ERROR.

*Syntax* Std\_ReturnType E2E\_P08CheckInit (

[E2E\\_P08CheckStateType\\*](#page-62-2) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

<span id="page-122-2"></span>**[SWS\_E2E\_10005]** dIn case State is NULL, E2E\_P08CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

123 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-122-1"></span>**[SWS\_E2E\_91040]** d

*Service ID [hex]* 0x5b

*Available via* E2E.h

setting:

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

E2E\_08527)

<span id="page-123-0"></span>**8.3.9.6 E2E\_P08MapStatusToSM**

*Service Name* E2E\_P08MapStatusToSM

)

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P08MapStatusToSM (

Std\_ReturnType CheckReturn, [E2E\\_P08CheckStatusType](#page-63-4) Status

*Parameters (in)* CheckReturn Return value of the E2E\_P08Check function

but this is not relevant for the E2E state machine.

StatusToSM shall return the values depending on the value of Status:

<span id="page-123-4"></span>Status Return value E2E\_P08STATUS\_OK or E2E\_P08STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P08STATUS\_ERROR E2E\_P\_ERROR E2E\_P08STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P08STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P08STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

Status Status determined by E2E\_P08Check function

by E2E state machine check function. The E2E Profile 08 delivers a more fine-granular status,

*Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. *Description* The function maps the check status of Profile 08 to a generic check status, which can be used

<span id="page-123-2"></span>**[SWS\_E2E\_10006]** dIf CheckReturn = E2E\_E\_OK, then the function E2E\_P08Map

**Table 8.11: Mapping of profile 08**

<span id="page-123-3"></span>**[SWS\_E2E\_10007]** dIf CheckReturn != E2E\_E\_OK, then the function E2E\_P08Map StatusToSM() shall return E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_-](#page-21-1)*

124 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-123-1"></span>**[SWS\_E2E\_91041]** d

*Service ID [hex]* 0x5C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* E2E.h

*[08548\)](#page-21-1)*

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08539\)](#page-21-0)*

See [Table](#page-123-4) [8.11](#page-123-4)c*[\(RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-124-0"></span>**8.3.10 E2E Profile 8m routines**

*Service Name* E2E\_P08mProtect

*Syntax* Std\_ReturnType E2E\_P08mProtect (

)

uint32 SourceID,

uint8\* DataPtr, uint32 Length

[const E2E\\_P08mConfigType\\*](#page-64-3) ConfigPtr, [E2E\\_P08mProtectStateType\\*](#page-64-4) StatePtr,

ConfigPtr Pointer to static configuration.

Length Length of the data in bytes.

DataPtr Pointer to Data to be transmitted.

*Description* Protects the array/buffer to be transmitted using the E2E profile 08m. This includes CRC

[E2E\\_P08mProtectStateType\\*](#page-64-4) StatePtr

5

125 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

SourceID A system-unique identifier of the Data Source. MessageType Type of the message (request/response) Messageresult Result of the message (OK/Error)

> E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_WRONG

calculation, handling of counter, Data ID, Message Type, Message Result and Source ID.

For definitions for return values, see SWS\_E2E\_00047.

Std\_MessageTypeType MessageType, Std\_MessageResultType Messageresult,

<span id="page-124-1"></span>**8.3.10.1 E2E\_P08mProtect**

<span id="page-124-3"></span>**[SWS\_E2E\_91081]** d

*Service ID [hex]* 0x60

*Parameters (out)* None

*Available via* E2E.h

<span id="page-124-4"></span>**[SWS\_E2E\_91082]** d

*Service ID [hex]* 0x61

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-124-2"></span>**8.3.10.2 E2E\_P08mProtectInit**

*Service Name* E2E\_P08mProtectInit

)

*Syntax* Std\_ReturnType E2E\_P08mProtectInit (

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

E2E\_E\_OK

<span id="page-125-2"></span>**[SWS\_E2E\_91053]** dIn case State is NULL, E2E\_P08mProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

[const E2E\\_P08mConfigType\\*](#page-64-3) ConfigPtr,

ConfigPtr Pointer to static configuration. Length Length of the data in bytes.

Checkstatus E2E Status of the received message

Messageresult Result of the message (OK/Error)

DataPtr Pointer to Data to be transmitted.

*Description* Protects data which is forwarded by using the E2E profile 08m. This includes checksum

126 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

reconstruct on output data. **Tags:** atp.Status=draft

SourceID A system-unique identifier of the Data Source. MessageType Type of the message (request/response)

> E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_WRONG

calculation, handling of counter and Data ID. Detected Errors of received message will be

For definitions for return values, see SWS\_E2E\_00047.

[E2E\\_PCheckStatusType](#page-78-6) Checkstatus, [E2E\\_P08mProtectStateType\\*](#page-64-4) StatePtr,

Std\_MessageTypeType MessageType, Std\_MessageResultType Messageresult,

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)* RS\_E2E\_08527, RS\_E2E\_08539)

*Parameters (inout)* None

*Available via* E2E.h

*Description* Initializes the protection state.

setting Counter to 0.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Service Name* E2E\_P08mForward (draft)

)

*Syntax* Std\_ReturnType E2E\_P08mForward (

uint32 Length,

uint32 SourceID,

uint8\* DataPtr

<span id="page-125-0"></span>**8.3.10.3 E2E\_P08mForward**

<span id="page-125-1"></span>**[SWS\_E2E\_91083]**{DRAFT} d

*Service ID [hex]* 0x62

*Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-126-0"></span>**8.3.10.4 E2E\_P08mSourceCheck**

*Service Name* E2E\_P08mSourceCheck

)

*Syntax* Std\_ReturnType E2E\_P08mSourceCheck (

uint32 SourceID,

uint32 Length

*Parameters (inout)* StatePtr Pointer to received data.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

communication at the client).

const uint8\* DataPtr,

[const E2E\\_P08mConfigType\\*](#page-64-3) ConfigPtr, [E2E\\_P08mCheckStateType\\*](#page-65-2) StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

Length Length of the data in bytes.

SourceID A system-unique identifier of the Data Source. MessageType Type of the message (request/response) Messageresult Result of the message (OK/Error)

> E2E\_E\_INTERR E2E\_E\_OK

*Description* Checks the Data received using the E2E profile 8m. This includes CRC calculation, handling of

127 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_E\_INPUTERR\_WRONG

Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data source (i.e., in case of C/S

For definitions for return values, see SWS\_E2E\_00047.

Std\_MessageTypeType MessageType, Std\_MessageResultType Messageresult,

<span id="page-126-1"></span>**[SWS\_E2E\_91084]** d

*Service ID [hex]* 0x63

*Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-127-0"></span>**8.3.10.5 E2E\_P08mSinkCheck**

*Service Name* E2E\_P08mSinkCheck

)

*Syntax* Std\_ReturnType E2E\_P08mSinkCheck (

uint32 SourceID,

uint32 Length

*Parameters (inout)* StatePtr Pointer to received data.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

communication at the server).

const uint8\* DataPtr,

[const E2E\\_P08mConfigType\\*](#page-64-3) ConfigPtr, [E2E\\_P08mCheckStateType\\*](#page-65-2) StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

*Parameters (out)* SourceID A system-unique identifier of the Data Source.

[E2E\\_P08mCheckStateType\\*](#page-65-2) StatePtr

5

128 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Length Length of the data in bytes.

MessageType Type of the message (request/response) Messageresult Result of the message (OK/Error)

E2E\_E\_INPUTERR\_WRONG

Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data sink (i.e., in case of C/S

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Checks the Data received using the E2E profile 8m. This includes CRC calculation, handling of

Std\_MessageTypeType MessageType, Std\_MessageResultType Messageresult,

<span id="page-127-2"></span>**[SWS\_E2E\_91085]** d

*Service ID [hex]* 0x64

*Available via* E2E.h

<span id="page-127-3"></span>**[SWS\_E2E\_91086]** d

*Service ID [hex]* 0x65

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

*Service Name* E2E\_P08mCheckInit

)

*Syntax* Std\_ReturnType E2E\_P08mCheckInit (

<span id="page-127-1"></span>**8.3.10.6 E2E\_P08mCheckInit**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

<span id="page-128-3"></span>**[SWS\_E2E\_91072]** dIn case State is NULL, E2E\_P08mCheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

CheckReturn Return value of the E2E\_P08mSinkCheck/E2E\_P08mSource

Status Status determined by E2E\_P08mSinkCheck/E2E\_P08mSource

by E2E state machine check function. The E2E Profile 08m delivers a more fine-granular

Check function

Check function

*Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. *Description* The function maps the check status of Profile 08m to a generic check status, which can be used

<span id="page-128-1"></span>**[SWS\_E2E\_91059]** dIf CheckReturn = E2E\_E\_OK, then the function E2E\_P08mMap

129 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

status, but this is not relevant for the E2E state machine.

StatusToSMshall return the values depending on the value of Status:

See [Table](#page-129-4) [8.12](#page-129-4)c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

E2E\_E\_OK

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

*Parameters (out)* StatePtr Pointer to port/data communication state.

2. Status to E2E\_P08MSTATUS\_ERROR.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P08mMapStatusToSM (

Std\_ReturnType CheckReturn, [E2E\\_P08mCheckStatusType](#page-66-4) Status

*Description* Initializes the check state

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-128-0"></span>**8.3.10.7 E2E\_P08mMapStatusToSM**

*Service Name* E2E\_P08mMapStatusToSM

)

*Available via* E2E.h

1. Counter to 0x FF'FF'FF'FF.

<span id="page-128-2"></span>**[SWS\_E2E\_91087]** d

*Service ID [hex]* 0x66

*Parameters (inout)* None *Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

setting:

E2E\_P\_OK

**Table 8.12: Mapping of profile 08m**

<span id="page-129-3"></span>**[SWS\_E2E\_91060]** dIf CheckReturn != E2E\_E\_OK, then the function E2E\_P08mMap StatusToSM() shall return E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_-](#page-19-0)*

> [const E2E\\_P11ConfigType\\*](#page-67-2) ConfigPtr, [E2E\\_P11ProtectStateType\\*](#page-68-3) StatePtr,

Length Length of the data in bytes

DataPtr Pointer to Data to be transmitted.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL, E2E\_E\_OK, E2E\_E\_INPUTERR\_

*Description* Protects the array/buffer to be transmitted using the E2E profile 11. This includes checksum

130 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

WRONG, For definitions for return values, see SWS\_E2E\_00047.

<span id="page-129-4"></span>Status Return value

E2E\_P08MSTATUS\_ERROR E2E\_P\_ERROR E2E\_P08MSTATUS\_REPEATED E2E\_P\_REPEATED E2E\_P08MSTATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P08MSTATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

E2E\_P08MSTATUS\_OK or E2E\_P08MSTATUS\_

*[08528,](#page-19-0) [RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-129-0"></span>**8.3.11 E2E Profile 11 routines**

*Service Name* E2E\_P11Protect

*Syntax* Std\_ReturnType E2E\_P11Protect (

)

uint8\* DataPtr, uint16 Length

*Parameters (in)* ConfigPtr Pointer to static configuration.

calculation, handling of counter.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

<span id="page-129-1"></span>**8.3.11.1 E2E\_P11Protect**

<span id="page-129-2"></span>**[SWS\_E2E\_00575]** d

*Service ID [hex]* 0x3b

*Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

OKSOMELOST

<span id="page-130-0"></span>**8.3.11.2 E2E\_P11ProtectInit**

*Service Name* E2E\_P11ProtectInit

)

*Description* Initializes the protection state.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

setting Counter to 0.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Service Name* E2E\_P11Forward (draft)

)

*Syntax* Std\_ReturnType E2E\_P11Forward (

uint16 Length,

uint8\* DataPtr

*Syntax* Std\_ReturnType E2E\_P11ProtectInit (

[E2E\\_P11ProtectStateType\\*](#page-68-3) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed, E2E\_E\_OK.

<span id="page-130-4"></span>**[SWS\_E2E\_00555]** dIn case State is NULL, E2E\_P11ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

[const E2E\\_P11ConfigType\\*](#page-67-2) ConfigPtr,

ConfigPtr Pointer to static configuration. Length Length of the data in bytes.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

Checkstatus E2E Status of the received message

DataPtr Pointer to Data to be transmitted.

5

131 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[E2E\\_PCheckStatusType](#page-78-6) Checkstatus, [E2E\\_P11ProtectStateType\\*](#page-68-3) StatePtr,

<span id="page-130-2"></span>**[SWS\_E2E\_00576]** d

*Service ID [hex]* 0x3c

*Available via* E2E.h

<span id="page-130-1"></span>**8.3.11.3 E2E\_P11Forward**

<span id="page-130-3"></span>**[SWS\_E2E\_00587]**{DRAFT} d

*Service ID [hex]* 0x36

*Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

For definitions for return values, see SWS\_E2E\_00047.

WRONG, For definitions for return values, see SWS\_E2E\_00047.

4

*Description* Protects data which is forwarded by using the E2E profile 11. This includes checksum

[const E2E\\_P11ConfigType\\*](#page-67-2) ConfigPtr, [E2E\\_P11CheckStateType\\*](#page-68-4) StatePtr,

DataPtr Pointer to received data.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL, E2E\_E\_OK, E2E\_E\_INPUTERR\_

*Description* Checks the Data received using the E2E profile 11. This includes CRC calculation, handling of

132 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

The function checks only one single data in one cycle, it does not determine/compute the

*Parameters (inout)* StatePtr Pointer to port/data communication state.

accumulated state of the communication link.

const uint8\* DataPtr

*Parameters (in)* ConfigPtr Pointer to static configuration.

E2E\_E\_INPUTERR\_WRONG

calculation, handling of counter and Data ID. Detected Errors of received message will be

E2E\_E\_INTERR E2E\_E\_OK

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

reconstruct on output data. **Tags:** atp.Status=draft

*Available via* E2E.h

<span id="page-131-0"></span>**8.3.11.4 E2E\_P11Check**

*Service ID [hex]* 0x81

*Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* E2E\_P11Check

*Syntax* Std\_ReturnType E2E\_P11Check (

Counter.

)

<span id="page-131-1"></span>**[SWS\_E2E\_00572]** d

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-132-0"></span>**8.3.11.5 E2E\_P11CheckInit**

*Service Name* E2E\_P11CheckInit

)

*Description* Initializes the check state

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

2. Status to E2E\_P11STATUS\_ERROR.

<span id="page-132-1"></span>**8.3.11.6 E2E\_P11MapStatusToSM**

*Service Name* E2E\_P11MapStatusToSM

)

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P11MapStatusToSM (

Std\_ReturnType CheckReturn, [E2E\\_P11CheckStatusType](#page-69-4) Status

*Parameters (in)* CheckReturn Return value of the E2E\_P11Check function

Status Status determined by E2E\_P11Check function

*Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. 5

133 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Syntax* Std\_ReturnType E2E\_P11CheckInit (

[E2E\\_P11CheckStateType\\*](#page-68-4) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK.

<span id="page-132-4"></span>**[SWS\_E2E\_00556]** dIn case State is NULL, E2E\_P11CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

<span id="page-132-2"></span>**[SWS\_E2E\_00573]** d

*Service ID [hex]* 0x82

*Available via* E2E.h

1. Counter to 0xE

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-132-3"></span>**[SWS\_E2E\_00574]** d

*Service ID [hex]* 0x3a

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

setting:

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

4 *Description* The function maps the check status of Profile 11 to a generic check status, which can be used

<span id="page-133-3"></span>**[SWS\_E2E\_00557]** dIf CheckReturn = E2E\_E\_OK, then the function E2E\_P11Map

**Table 8.13: Mapping of profile 11**

<span id="page-133-4"></span>**[SWS\_E2E\_00558]** dIf CheckReturn != E2E\_E\_OK, then the function E2E\_P11Map StatusToSM() shall return E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_-](#page-19-0)*

> [const E2E\\_P22ConfigType\\*](#page-70-3) ConfigPtr, [E2E\\_P22ProtectStateType\\*](#page-70-4) StatePtr,

Length Length of the data in bytes

DataPtr Pointer to Data to be transmitted.

5

134 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

but this is not relevant for the E2E state machine.

StatusToSM shall return the values depending on the value of Status:

*Available via* E2E.h

*[08528,](#page-19-0) [RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-133-0"></span>**8.3.12 E2E Profile 22 routines**

*Service Name* E2E\_P22Protect

*Syntax* Std\_ReturnType E2E\_P22Protect (

)

uint8\* DataPtr, uint16 Length

*Parameters (in)* ConfigPtr Pointer to static configuration.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

<span id="page-133-1"></span>**8.3.12.1 E2E\_P22Protect**

<span id="page-133-2"></span>**[SWS\_E2E\_00580]** d

*Service ID [hex]* 0x40

*Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

See [Table](#page-133-5) [8.13](#page-133-5)c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-133-5"></span>Status Return value E2E\_P11STATUS\_OK or E2E\_P11STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P11STATUS\_ERROR E2E\_P\_ERROR E2E\_P11STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P11STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P11STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

by E2E state machine check function. The E2E Profile 11 delivers a more fine-granular status,

WRONG, For definitions for return values, see SWS\_E2E\_00047.

4 *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL, E2E\_E\_OK, E2E\_E\_INPUTERR\_

*Description* Protects the array/buffer to be transmitted using the E2E profile 22. This includes checksum

[E2E\\_P22ProtectStateType\\*](#page-70-4) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

[E2E\\_P22ConfigType\\*](#page-70-3) ConfigPtr, [E2E\\_PCheckStatusType](#page-78-6) Checkstatus, [E2E\\_P22ProtectStateType\\*](#page-70-4) StatePtr,

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed, E2E\_E\_OK.

<span id="page-134-4"></span>**[SWS\_E2E\_00559]** dIn case State is NULL, E2E\_P22ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

5

135 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

calculation, handling of counter.

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Service Name* E2E\_P22ProtectInit

)

*Description* Initializes the protection state.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

setting Counter to 0.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Service Name* E2E\_P22Forward (draft)

)

*Syntax* Std\_ReturnType E2E\_P22Forward (

uint8 DataPtr

*Syntax* Std\_ReturnType E2E\_P22ProtectInit (

<span id="page-134-0"></span>**8.3.12.2 E2E\_P22ProtectInit**

<span id="page-134-2"></span>**[SWS\_E2E\_00581]** d

*Service ID [hex]* 0x41

*Available via* E2E.h

<span id="page-134-1"></span>**8.3.12.3 E2E\_P22Forward**

<span id="page-134-3"></span>**[SWS\_E2E\_00589]**{DRAFT} d

*Service ID [hex]* 0x37

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

For definitions for return values, see SWS\_E2E\_00047.

WRONG, For definitions for return values, see SWS\_E2E\_00047.

4

Checkstatus E2E Status of the received message

E2E\_E\_INPUTERR\_WRONG

calculation, handling of counter and Data ID. Detected Errors of received message will be

E2E\_E\_INTERR E2E\_E\_OK

DataPtr Pointer to Data to be transmitted.

*Description* Protects data which is forwarded by using the E2E profile 22. This includes checksum

[const E2E\\_P22ConfigType\\*](#page-70-3) ConfigPtr, [E2E\\_P22CheckStateType\\*](#page-71-2) StatePtr,

ConfigPtr Pointer to static configuration. DataPtr Pointer to received data.

Length Length of the data in bytes.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL, E2E\_E\_OK, E2E\_E\_INPUTERR\_

*Description* Checks the Data received using the E2E profile 22. This includes CRC calculation, handling of

136 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

The function checks only one single data in one cycle, it does not determine/compute the

*Parameters (inout)* StatePtr Pointer to port/data communication state.

accumulated state of the communication link.

const uint8\* DataPtr,

uint16 Length

*Parameters (in)* ConfigPtr Pointer to static configuration.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

reconstruct on output data. **Tags:** atp.Status=draft

*Parameters (out)* None

*Available via* E2E.h

<span id="page-135-0"></span>**8.3.12.4 E2E\_P22Check**

*Service ID [hex]* 0x3d

*Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* E2E\_P22Check

*Syntax* Std\_ReturnType E2E\_P22Check (

Counter.

)

<span id="page-135-1"></span>**[SWS\_E2E\_00577]** d

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

*Parameters (inout)* StatePtr Pointer to port/data communication state.

<span id="page-136-0"></span>**8.3.12.5 E2E\_P22CheckInit**

*Service Name* E2E\_P22CheckInit

)

*Description* Initializes the check state

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

2. Status to E2E\_P22STATUS\_ERROR.

<span id="page-136-1"></span>**8.3.12.6 E2E\_P22MapStatusToSM**

*Service Name* E2E\_P22MapStatusToSM

)

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P22MapStatusToSM (

Std\_ReturnType CheckReturn, [E2E\\_P22CheckStatusType](#page-72-2) Status

*Parameters (in)* CheckReturn Return value of the E2E\_P22Check function

Status Status determined by E2E\_P22Check function

*Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. 5

137 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Syntax* Std\_ReturnType E2E\_P22CheckInit (

[E2E\\_P22CheckStateType\\*](#page-71-2) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK.

<span id="page-136-4"></span>**[SWS\_E2E\_00560]** dIn case State is NULL, E2E\_P22CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

<span id="page-136-2"></span>**[SWS\_E2E\_00578]** d

*Service ID [hex]* 0x3e

*Available via* E2E.h

1. Counter to 0xF

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-136-3"></span>**[SWS\_E2E\_00579]** d

*Service ID [hex]* 0x3f

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

setting:

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

4 *Description* The function maps the check status of Profile 22 to a generic check status, which can be used

<span id="page-137-3"></span>**[SWS\_E2E\_00561]** dIf CheckReturn = E2E\_E\_OK, then the function E2E\_P22Map

**Table 8.14: Mapping of profile 22**

<span id="page-137-4"></span>**[SWS\_E2E\_00562]** dIf CheckReturn != E2E\_E\_OK, then the function E2E\_P22Map StatusToSM() shall return E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_-](#page-19-0)*

> [const E2E\\_P44ConfigType\\*](#page-73-3) ConfigPtr, [E2E\\_P44ProtectStateType\\*](#page-74-4) StatePtr,

Length Length of the data in bytes.

DataPtr Pointer to Data to be transmitted.

5

138 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

but this is not relevant for the E2E state machine.

StatusToSM shall return the values depending on the value of Status:

*Available via* E2E.h

*[08528,](#page-19-0) [RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-137-0"></span>**8.3.13 E2E Profile 44 routines**

*Service Name* E2E\_P44Protect

*Syntax* Std\_ReturnType E2E\_P44Protect (

)

uint8\* DataPtr, uint16 Length

*Parameters (in)* ConfigPtr Pointer to static configuration.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

<span id="page-137-1"></span>**8.3.13.1 E2E\_P44Protect**

<span id="page-137-2"></span>**[SWS\_E2E\_91027]** d

*Service ID [hex]* 0x50

*Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

See [Table](#page-137-5) [8.14](#page-137-5)c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-137-5"></span>Status Return value E2E\_P22STATUS\_OK or E2E\_P22STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P22STATUS\_ERROR E2E\_P\_ERROR E2E\_P22STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P22STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P22STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

by E2E state machine check function. The E2E Profile 22 delivers a more fine-granular status,

For definitions for return values, see SWS\_E2E\_00047.

4

*Description* Protects the array/buffer to be transmitted using the E2E profile 44. This includes checksum

calculation, handling of counter and Data ID.

[E2E\\_P44ProtectStateType\\*](#page-74-4) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

E2E\_E\_OK

<span id="page-138-2"></span>**[SWS\_E2E\_10001]** dIn case State is NULL, E2E\_P44ProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

139 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_E\_INPUTERR\_WRONG

E2E\_E\_INTERR E2E\_E\_OK

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

*Service Name* E2E\_P44ProtectInit

)

*Description* Initializes the protection state.

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

setting Counter to 0.c*[\(RS\\_E2E\\_08539\)](#page-21-0)*

*Syntax* Std\_ReturnType E2E\_P44ProtectInit (

<span id="page-138-0"></span>**8.3.13.2 E2E\_P44ProtectInit**

<span id="page-138-1"></span>**[SWS\_E2E\_91028]** d

*Service ID [hex]* 0x51

*Available via* E2E.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-139-0"></span>**8.3.13.3 E2E\_P44Forward**

<span id="page-139-2"></span>**[SWS\_E2E\_91029]**{DRAFT} d

*Service ID [hex]* 0x52

*Parameters (out)* None

*Available via* E2E.h

<span id="page-139-1"></span>**8.3.13.4 E2E\_P44Check**

*Service ID [hex]* 0x53

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* E2E\_P44Check

*Syntax* Std\_ReturnType E2E\_P44Check (

)

<span id="page-139-3"></span>**[SWS\_E2E\_91030]** d

c*[\(RS\\_E2E\\_08527\)](#page-18-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* E2E\_P44Forward (draft)

)

*Syntax* Std\_ReturnType E2E\_P44Forward (

uint16 Length,

uint8\* DataPtr

[const E2E\\_P44ConfigType\\*](#page-73-3) ConfigPtr,

[E2E\\_P44CheckStatusType](#page-75-4) Checkstatus, [E2E\\_P44ProtectStateType](#page-74-4) StatePtr,

ConfigPtr Pointer to static configuration. Length Length of the data in bytes.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

reconstruct on output data. **Tags:** atp.Status=draft

Checkstatus E2E Status of the received message

E2E\_E\_INPUTERR\_WRONG E2E\_E\_INTERR E2E\_E\_OK

calculation, handling of counter and Data ID. Detected Errors of received message will be

For definitions for return values, see SWS\_E2E\_00047.

DataPtr Pointer to Data to be transmitted.

*Description* Protects data which is forwarded by using the E2E profile 44. This includes checksum

[const E2E\\_P44ConfigType\\*](#page-73-3) ConfigPtr, [E2E\\_P44CheckStateType\\*](#page-74-5) StatePtr,

ConfigPtr Pointer to static configuration. DataPtr Pointer to received data.

Length Length of the data in bytes.

5

140 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

const uint8\* DataPtr,

uint16 Length

*Parameters (inout)* StatePtr Pointer to received data.

For definitions for return values, see SWS\_E2E\_00047.

4

*Description* Checks the Data received using the E2E profile 44. This includes CRC calculation, handling of

determine/compute the accumulated state of the communication link.

E2E\_E\_INPUTERR\_WRONG

Counter and Data ID. The function checks only one single data in one cycle, it does not

E2E\_E\_INTERR E2E\_E\_OK

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

*Parameters (out)* None

*Available via* E2E.h

<span id="page-140-0"></span>**8.3.13.5 E2E\_P44CheckInit**

*Service Name* E2E\_P44CheckInit

)

*Description* Initializes the check state.

2. Status to E2E\_P44STATUS\_ERROR.

c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539\)](#page-21-0)*

*Syntax* Std\_ReturnType E2E\_P44CheckInit (

[E2E\\_P44CheckStateType\\*](#page-74-5) StatePtr

*Parameters (out)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

<span id="page-140-2"></span>**[SWS\_E2E\_10002]** dIn case State is NULL, E2E\_P44CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

141 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

c*[\(RS\\_E2E\\_08527\)](#page-18-1)*

<span id="page-140-1"></span>**[SWS\_E2E\_91031]** d

*Service ID [hex]* 0x55

*Available via* E2E.h

1. Counter to 0xFF'FF.

c*[\(RS\\_E2E\\_08527\)](#page-18-1)*

setting:

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-141-0"></span>**8.3.13.6 E2E\_P44MapStatusToSM**

*Service Name* E2E\_P44MapStatusToSM

)

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P44MapStatusToSM (

Std\_ReturnType CheckReturn, [E2E\\_P44CheckStatusType](#page-75-4) Status

*Parameters (in)* CheckReturn Return value of the E2E\_P44Check function

but this is not relevant for the E2E state machine.

StatusToSMshall return the values depending on the value of Status:

turn E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_08548\)](#page-21-1)*

<span id="page-141-3"></span>Status Return value E2E\_P44STATUS\_OK or E2E\_P44STATUS\_OKSOMELOST E2E\_P\_OK E2E\_P44STATUS\_ERROR E2E\_P\_ERROR E2E\_P44STATUS\_REPEATED E2E\_P\_REPEATED E2E\_P44STATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P44STATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

Status Status determined by E2E\_P44Check function

by E2E state machine check function. The E2E Profile 44 delivers a more fine-granular status,

*Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. *Description* The function maps the check status of Profile 44 to a generic check status, which can be used

<span id="page-141-2"></span>**[SWS\_E2E\_10003]** dIf CheckReturn = E2E\_E\_OK, then the function E2E\_P44Map

If CheckReturn != E2E\_E\_OK, then the function E2E\_P44MapStatusToSM() shall re-

**Table 8.15: Mapping of profile 44**

142 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-141-1"></span>**[SWS\_E2E\_91032]** d

*Service ID [hex]* 0x56

*Parameters (inout)* None *Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527\)](#page-18-1)*

See [Table](#page-141-3) [8.15](#page-141-3)

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-142-0"></span>**8.3.14 E2E Profile 44m routines**

*Service Name* E2E\_P44mProtect

*Syntax* Std\_ReturnType E2E\_P44mProtect (

)

uint32 SourceID,

uint8\* DataPtr, uint32 Length

[const E2E\\_P44mConfigType\\*](#page-76-2) ConfigPtr, [E2E\\_P44mProtectStateType\\*](#page-77-3) StatePtr,

ConfigPtr Pointer to static configuration.

Length Length of the data in bytes.

DataPtr Pointer to Data to be transmitted.

*Description* Protects the array/buffer to be transmitted using the E2E profile 44m. This includes CRC

[E2E\\_P44mProtectStateType\\*](#page-77-3) StatePtr

5

143 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

SourceID A system-unique identifier of the Data Source. MessageType Type of the message (request/response) Messageresult Result of the message (OK/Error)

> E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_WRONG

calculation, handling of counter, Data ID, Message Type, Message Result and Source ID.

For definitions for return values, see SWS\_E2E\_00047.

Std\_MessageTypeType MessageType, Std\_MessageResultType Messageresult,

<span id="page-142-1"></span>**8.3.14.1 E2E\_P44mProtect**

<span id="page-142-3"></span>**[SWS\_E2E\_91088]** d

*Service ID [hex]* 0x68

*Parameters (out)* None

*Available via* E2E.h

<span id="page-142-4"></span>**[SWS\_E2E\_91089]** d

*Service ID [hex]* 0x69

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-142-2"></span>**8.3.14.2 E2E\_P44mProtectInit**

*Service Name* E2E\_P44mProtectInit

)

*Syntax* Std\_ReturnType E2E\_P44mProtectInit (

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

E2E\_E\_OK

<span id="page-143-2"></span>**[SWS\_E2E\_91063]** dIn case State is NULL, E2E\_P44mProtectInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

[const E2E\\_P44mConfigType\\*](#page-76-2) ConfigPtr,

ConfigPtr Pointer to static configuration. Length Length of the data in bytes.

Messageresult Result of the message (OK/Error)

DataPtr Pointer to Data to be transmitted.

*Description* Protects data which is forwarded by using the E2E profile 44m. This includes CRC calculation,

144 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

of received message will be reconstruct on output data.

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

**Tags:** atp.Status=draft

SourceID A system-unique identifier of the Data Source. MessageType Type of the message (request/response)

> E2E\_E\_INTERR E2E\_E\_OK

E2E\_E\_INPUTERR\_WRONG

handling of Counter, Data ID, Message Type, Message Result, and Source ID. Detected Errors

For definitions for return values, see SWS\_E2E\_00047.

Std\_MessageTypeType MessageType, Std\_MessageResultType Messageresult, [E2E\\_P44mProtectStateType\\*](#page-77-3) StatePtr,

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

*Parameters (inout)* None

*Available via* E2E.h

*Description* Initializes the protection state.

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

setting Counter to 0.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Service Name* E2E\_P44mForward (draft)

)

*Syntax* Std\_ReturnType E2E\_P44mForward (

uint32 Length, uint32 SourceID,

uint8\* DataPtr

<span id="page-143-0"></span>**8.3.14.3 E2E\_P44mForward**

<span id="page-143-1"></span>**[SWS\_E2E\_91090]**{DRAFT} d

*Service ID [hex]* 0x6A *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

*Parameters (in)*

<span id="page-144-0"></span>**8.3.14.4 E2E\_P44mSourceCheck**

*Service Name* E2E\_P44mSourceCheck

)

*Syntax* Std\_ReturnType E2E\_P44mSourceCheck (

uint32 SourceID,

uint32 Length

*Parameters (inout)* StatePtr Pointer to received data.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

communication at the client).

const uint8\* DataPtr,

[const E2E\\_P44mConfigType\\*](#page-76-2) ConfigPtr, [E2E\\_P44mCheckStateType\\*](#page-77-4) StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

Length Length of the data in bytes.

SourceID A system-unique identifier of the Data Source. MessageType Type of the message (request/response) Messageresult Result of the message (OK/Error)

> E2E\_E\_INTERR E2E\_E\_OK

*Description* Checks the Data received using the E2E profile 44m. This includes CRC calculation, handling

145 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_E\_INPUTERR\_WRONG

of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data source (i.e., in case of C/S

For definitions for return values, see SWS\_E2E\_00047.

Std\_MessageTypeType MessageType, Std\_MessageResultType Messageresult,

<span id="page-144-1"></span>**[SWS\_E2E\_91091]** d

*Service ID [hex]* 0x6B *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

*Parameters (in)*

<span id="page-145-0"></span>**8.3.14.5 E2E\_P44mSinkCheck**

*Service Name* E2E\_P44mSinkCheck

)

*Syntax* Std\_ReturnType E2E\_P44mSinkCheck (

uint32 SourceID,

uint32 Length

*Parameters (inout)* StatePtr Pointer to received data.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

communication at the server).

const uint8\* DataPtr,

[const E2E\\_P44mConfigType\\*](#page-76-2) ConfigPtr, [E2E\\_P44mCheckStateType\\*](#page-77-4) StatePtr,

ConfigPtr Pointer to static configuration.

DataPtr Pointer to received data.

*Parameters (out)* SourceID A system-unique identifier of the Data Source.

[E2E\\_P44mCheckStateType\\*](#page-77-4) StatePtr

5

146 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Length Length of the data in bytes.

MessageType Type of the message (request/response) Messageresult Result of the message (OK/Error)

E2E\_E\_INPUTERR\_WRONG

of Counter, Data ID, Message Type, Message Result, and Source ID. The function checks only one single data in one cycle, it does not determine/compute the accumulated state of the communication link. This function is intended for usage at the data sink (i.e., in case of C/S

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_INTERR E2E\_E\_OK

*Description* Checks the Data received using the E2E profile 44m. This includes CRC calculation, handling

Std\_MessageTypeType MessageType, Std\_MessageResultType Messageresult,

<span id="page-145-2"></span>**[SWS\_E2E\_91092]** d

*Service ID [hex]* 0x6C *Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* E2E.h

<span id="page-145-3"></span>**[SWS\_E2E\_91093]** d

*Service ID [hex]* 0x6E *Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

*Service Name* E2E\_P44mCheckInit

)

*Syntax* Std\_ReturnType E2E\_P44mCheckInit (

<span id="page-145-1"></span>**8.3.14.6 E2E\_P44mCheckInit**

*Parameters (in)*

4

<span id="page-146-3"></span>**[SWS\_E2E\_91068]** dIn case State is NULL, E2E\_P44mCheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL. Otherwise, it shall initialize the state structure,

E2E\_E\_OK

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed E2E\_E\_OK

*Parameters (out)* StatePtr Pointer to port/data communication state.

2. Status to E2E\_P44MSTATUS\_ERROR.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Syntax* [E2E\\_PCheckStatusType](#page-78-6) E2E\_P44mMapStatusToSM (

Std\_ReturnType CheckReturn, [E2E\\_P44mCheckStatusType](#page-78-5) Status

*Parameters (in)* CheckReturn Return value of the E2E\_P44mCheck function

Status Status determined by E2E\_P44mCheck function

by E2E state machine check function. The E2E Profile 44m delivers a more fine-granular

*Return value* [E2E\\_PCheckStatusType](#page-78-6) Profile-independent status of the reception on one single Data in one cycle. *Description* The function maps the check status of Profile 44m to a generic check status, which can be used

<span id="page-146-1"></span>**[SWS\_E2E\_91070]** dIf CheckReturn = E2E\_E\_OK, then the function E2E\_P44mMap

5

147 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_P\_OK

status, but this is not relevant for the E2E state machine.

StatusToSMshall return the values depending on the value of Status:

See [Table](#page-146-4) [8.16](#page-146-4)c*[\(RS\\_E2E\\_08528,](#page-19-0) [RS\\_E2E\\_08539,](#page-21-0) [RS\\_E2E\\_08527\)](#page-18-1)*

<span id="page-146-4"></span>Status Return value

*Description* Initializes the check state

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-146-0"></span>**8.3.14.7 E2E\_P44mMapStatusToSM**

*Service Name* E2E\_P44mMapStatusToSM

)

*Available via* E2E.h

1. Counter to 0x FF'FF'FF'FF.

<span id="page-146-2"></span>**[SWS\_E2E\_91094]** d

*Service ID [hex]* 0x6F

*Parameters (inout)* None *Parameters (out)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08527,](#page-18-1) [RS\\_E2E\\_08528\)](#page-19-0)*

E2E\_P44MSTATUS\_OK or E2E\_P44MSTATUS\_

OKSOMELOST

*Sync/Async* Synchronous *Reentrancy* Reentrant

setting:

4

**Table 8.16: Mapping of profile 44m**

<span id="page-147-2"></span>**[SWS\_E2E\_91071]** dIf CheckReturn != E2E\_E\_OK, then the function E2E\_P44mMap StatusToSM() shall return E2E\_P\_ERROR (regardless of value of Status).c*[\(RS\\_E2E\\_-](#page-19-0)*

> [E2E\\_PCheckStatusType](#page-78-6) ProfileStatus, [const E2E\\_SMConfigType\\*](#page-79-2) ConfigPtr, [E2E\\_SMCheckStateType\\*](#page-80-2) StatePtr

ProfileStatus Profile-independent status of the reception on one single Data in

E2E\_E\_INPUTERR\_WRONG

For definitions for return values, see SWS\_E2E\_00047.

E2E\_E\_WRONGSTATE

application, based on history of checks performed by a corresponding E2E\_P0XCheck()

E2E\_E\_INTERR E2E\_E\_OK

one cycle

ConfigPtr Pointer to static configuration.

*Description* Checks the communication channel. It determines if the data can be used for safety-related

<span id="page-147-3"></span>**[SWS\_E2E\_00371]** dIn case State is NULL or Config is NULL, the function E2E\_SM-

Else, the function E2E\_SMCheck shall perform the logic according to the specified

148 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Parameters (inout)* StatePtr Pointer to port/data communication state.

*Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL

Check shall return immediately with E2E\_E\_INPUTERR\_NULL.

E2E\_P44MSTATUS\_ERROR E2E\_P\_ERROR E2E\_P44MSTATUS\_REPEATED E2E\_P\_REPEATED E2E\_P44MSTATUS\_NONEWDATA E2E\_P\_NONEWDATA E2E\_P44MSTATUS\_WRONGSEQUENCE E2E\_P\_WRONGSEQUENCE

*[08528,](#page-19-0) [RS\\_E2E\\_08527\)](#page-18-1)*

<span id="page-147-1"></span>**8.3.15.1 E2E\_SMCheck**

*Service ID [hex]* 0x30

*Parameters (out)* None

*Available via* E2E.h

state machine.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

c*[\(RS\\_E2E\\_08548\)](#page-21-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* E2E\_SMCheck

*Syntax* Std\_ReturnType E2E\_SMCheck (

function.

)

<span id="page-147-4"></span>**[SWS\_E2E\_00340]** d

<span id="page-147-0"></span>**8.3.15 E2E State machine routines**

<span id="page-148-0"></span>**8.3.15.2 E2E\_SMCheckInit**

*Service Name* E2E\_SMCheckInit

*Syntax* Std\_ReturnType E2E\_SMCheckInit (

)

*Description* Initializes the state machine.

[E2E\\_SMCheckStateType\\*](#page-80-2) StatePtr, [const E2E\\_SMConfigType\\*](#page-79-2) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to configuration of the state machine

*Parameters (out)* StatePtr Pointer to port/data communication state. *Return value* Std\_ReturnType E2E\_E\_INPUTERR\_NULL - null pointer passed

CheckInit shall return immediately with E2E\_E\_INPUTERR\_NULL.

E2E\_E\_OK

<span id="page-148-4"></span>**[SWS\_E2E\_00370]** dIn case State is NULL or Config is NULL, the function E2E\_SM-

Else (i.e. both pointers arenot NULL), the function E2E\_SMCheckInit shall initialize the

1. ProfileStatusWindow[] to E2E\_P\_NOTAVAILABLE on each element of the array

<span id="page-148-3"></span>**[SWS\_E2E\_00353]** d

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Available via* E2E.h

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

State structure, setting:

3. OKCount to 0

2. WindowTopIndex to 0

4. ERRORCount to 0

<span id="page-148-1"></span>**8.3.16 Auxiliary Functions**

<span id="page-148-5"></span>**[SWS\_E2E\_00032]** d

<span id="page-148-2"></span>**8.3.16.1 E2E\_GetVersionInfo**

*Service Name* E2E\_GetVersionInfo

*Syntax* void E2E\_GetVersionInfo (

)

Std\_VersionInfoType\* VersionInfo

5

149 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

5. SMState to E2E\_SM\_NODATA

and it shall return with E2E\_E\_OK.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

<span id="page-149-3"></span>**[SWS\_E2E\_00033]** dThe function E2E\_GetVersionInfo shall return the version infor-

In this chapter, all interfaces required from other modules are listed. The functions of the E2E Library are not allowed to call any other external functions than the listed

<span id="page-149-4"></span>**[SWS\_E2E\_00110]** dThe E2E library shall not call any functions from external modules

150 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

apart from explicitly listed expected interfaces of E2E Library.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*Service ID [hex]* 0x14

*Return value* None

*Available via* E2E.h

c*[\(SRS\\_BSW\\_00003\)](#page-21-2)*

• vendor ID

• module ID

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

• sw\_major\_version

• sw\_minor\_version

• sw\_patch\_version

<span id="page-149-0"></span>**8.4 Callback notifications**

<span id="page-149-1"></span>**8.5 Scheduled functions**

<span id="page-149-2"></span>**8.6 Expected interfaces**

*Description* Returns the version information of this module.

mation of this module. The version information includes:

None. The E2E library does not have call-back notifications.

None. The E2E library does not have scheduled functions.

below. In particular, E2E library does not call RTE.

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

This chapter defines the interfaces, which are required to fulfill the core functionality of

Crc\_CalculateCRC8 Crc\_CalculateCRC16 Crc\_CalculateCRC32P4 Crc\_CalculateCRC8H2F Crc\_CalculateCRC64

**Figure 8.39: Expected mandatory interfaces by E2E library**

151 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

«mandatory» «mandatory» «mandatory» «mandatory» «mandatory»

«module» E2E

<span id="page-150-0"></span>**8.6.1 Mandatory Interfaces**

the module.

This chapter describes how the E2E library is supposed to be invoked by the callers. It

<span id="page-151-3"></span>**[UC\_E2E\_00202]** dDuring its initialization, the Sender shall instantiate the structures PXXConfigType and PXXProtectStateType, separately for each Data to be protected.c

<span id="page-151-4"></span>**[UC\_E2E\_00203]** dDuring its initialization, the Sender shall initialize the PXXConfig Type with the required configured settings, for each Data to be protected.c*[\(RS\\_E2E\\_-](#page-19-0)*

Settings for each instance of PXXConfigType are different for each Data; they are

<span id="page-151-5"></span>**[UC\_E2E\_00204]** dDuring its initialization, the Sender shall initialize the E2E\_PXXProtectStateType for each Data, with the configured following values: Counter = 0.c*[\(RS\\_-](#page-19-0)*

<span id="page-151-6"></span>**[UC\_E2E\_00205]** dIn every send cycle, the Sender shall invoke once the function E2E\_PXXProtect() and then once the function to transmit the data (e.g. Rte\_

This means that is not allowed e.g. to call E2E\_PXXProtect() twice without having Rte\_ Send\_<p>\_<o>() in between. It is also not allowed e.g. to call PduR\_ComTransmit()

The diagram below specifies the overall sequence involving the E2E Library called by the Sender of data elements. The Sender itself can be realized by one or more modules/files. After the diagram, there are requirements specific to Sender of data

152 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

defined in Software Component template in the class EndToEndDescription.

twice without having E2E\_PXXProtect() in between.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

shows how the E2E Library is used to protect data elements and I-PDUs.

<span id="page-151-0"></span>**9 Sequence diagrams**

Send\_<p>\_<o>() or PduR\_ComTransmit()).

<span id="page-151-2"></span>**9.1.1 Sender of data elements**

<span id="page-151-1"></span>**9.1 Sender**

*[\(RS\\_E2E\\_08528\)](#page-19-0)*

*[08528\)](#page-19-0)*

*[E2E\\_08528\)](#page-19-0)*

elements.

**Figure 9.1: Sender of data elements**

After the new data element is available, before calling E2E\_PXXProtect(), the Sender

<span id="page-152-0"></span>**[UC\_E2E\_00230]** dIn case the data element communication is inter-ECU and the data element is not an opaque uint8 array, then the user of the E2E Library shall serialize the data element into the array Data. The content of the array Data shall be the equal to the content of the serialized representation of corresponding signal group in an I-PDU.c

153 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Note that there can be several protected signal groups in an I-PDU.

of data elements, shall:

*[\(RS\\_E2E\\_08528\)](#page-19-0)*

To fulfill the above requirement, the user of E2E library needs to know how safetyrelated data elements are mapped by RTE to signals and then by COM to areas in I-PDUs so that it can replay this step. This is quite a complex activity because this

<span id="page-153-1"></span>**[UC\_E2E\_00232]** dFor sending of data elements different from opaque arrays, the caller of E2E Library shall serialize the data element to Data, then it shall call the E2E\_ PXXProtect() routine and then it shall copy back the control fields from Data to data

By its nature, the serialization involves data copying. If a data element is an opaque array, then there is no need for data serialization to array and the caller can cast adata elementto uint8\*. However, to avoid a special treatment of opaque arrays with respect to other data types, an implementer may decide to apply serialization of data element

The offsets of control fields in Data are defined in Software Component Template meta-

The diagram below species the overall sequence involving the E2E Library by the Sender at the signal group level. The Sender itself can be realized by one or more

The diagram shows the example when there is only one E2E-protected signal group in the I-PDU, but in general it is possible to have several of them (0 or 1 E2E-protections per signal group). In such case, the sender of I-PDUs invokes E2E\_PXXProtect on

154 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

modules/files (e.g. COM plus callouts, or COM plus complex device driver).

means that the Sender needs to do a "user-level" COM.

element.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

to Data also for opaque arrays.

class EndToEndDescription.

<span id="page-153-0"></span>**9.1.2 Sender at signal group level**

each E2E-protected signal group.

**Figure 9.2: Sender of I-PDUs**

155 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-155-1"></span>**[UC\_E2E\_00206]** dDuring its initialization, the Receiver shall instantiate the structures

Note: When selecting the following initialization and configuration parameters the functional behaviour of the enhanced E2E\_PXXCheck()-functions (introduced in AUTOSAR R4.0.4 and R3.2.2) is application-wise backward compatible to the E2E\_PxxCheck()-

<span id="page-155-3"></span>**Figure 9.3: Configuration parameters of the E2E\_PxxCheck() function and their effects**

Clarification regarding SYNC states in Figure [Figure](#page-155-3) [9.3:](#page-155-3) In cycle 9, the counter value is not trustable anymore since the NoNewOrRepeatedData exceeds MaxNoNewOrRepeatedData. The resulting behavior is similar to as if an "unexpected behavior of the counter" is detected in cycle 9. Thus, the "counter continuity check" spans from cycle

<span id="page-155-2"></span>**[UC\_E2E\_00207]** dDuring its initialization, the Receiver shall initialize the PXXConfig

Settings for each instance of PXXConfigType are different for each Data; they are

156 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Type with the required configured settings, for each Data.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

defined in Software Component template in the class EndToEndDescription.

PXXConfigType and PXXReceiverType.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

Config -> MaxNoNewOrRepeatedData := 14 (when using Profile 1);

Config -> MaxNoNewOrRepeatedData := 15 (when using Profile 2);

function of the earlier AUTOSAR releases:

State -> SyncCounter := 0;

Config -> SyncCounterInit := 0;

10-11.

<span id="page-155-0"></span>**9.2 Receiver**

<span id="page-156-0"></span>**[UC\_E2E\_00209]** dIn every receive cycle, the Receiver shall:

Read == RTE\_E\_OK) ? TRUE : FALSE;

2. Update Data, using received data element or I-PDU.

1. Invoke once the function Rte\_IsUpdated\_<p>\_<o>().

• If Rte\_IsUpdated\_<p>\_<o>() returned TRUE :

E2E\_PXXSTATUS\_OK and E2E\_PXXSTATUS\_OKSOMELOST.

not evaluate the attribute State->LostData.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

3. Steps 3.-5. as stated in [UC\_E2E\_00209].

3. Call once the function E2E\_PXXCheck().

ceived without any errors:

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

2. Distinguish

• Invoke once the reception function Rte\_Read\_<p>\_<o>().

channel has no access to Rte\_Read return value).

1. Set the attribute State->NewDataAvailable to TRUE if new data has been re-

4. Handle results (return value and State parameter) returned by E2E\_PXXCheck().

Note: In case of single channel only, the NewDataAvailable flag may additionally incorporate the return value of the Rte\_IsUpdated() API (if available) in the following way:

DataAvailable to FALSE and retRteRead to RTE\_E\_OK

reception indication (callback). Otherwise, corrupted data might be masked.

**–** Invoke once the reception function Rte\_Read\_<p>\_<o>()

This resembles the optional functionality of E2EPW\_Read\_<p>\_<o>() as specified in AR 3.2.1 - 3.2.2 / AR 4.0.1 - AR 4.1.1. It was changed as the functionality of RTE\_IsUpdated\_<p>\_<o>() strongly depends on the underlying Com stack to provide a reliable

The Functions E2E\_PXXCheck() return the results of verification, by means of parameter State. Within the State (structure E2E\_PXXCheckStateType), there is the attribute LostData, which is has a defined value and makes sense only for the following states:

<span id="page-156-1"></span>**[UC\_E2E\_00233]** dIf the return from the function E2E\_PXXCheck() is different than E2E\_PXXSTATUS\_OK and E2E\_PXXSTATUS\_OKSOMELOST, then the caller shall

157 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

• If Rte\_IsUpdated\_<p>\_<o>() returned FALSE : Set the attribute State->New

**–** Set the attribute State->NewDataAvailable to TRUE if Rte\_ Read\_<p>\_<o>() returned RTE\_E\_OK, otherwise set it to FALSE

• In case of single channel or channel 1: State->NewDataAvailable = (retRte

• In case of channel 2: State->NewDataAvailable = TRUE; (note: the second

The diagram below specifies the overall sequence involving the E2E Library called by the Receiver atdata element level. The Sender itself can be realized by one or more modules/files. After the diagram, there are requirements specific to Sender of data

158 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-157-0"></span>**9.2.1 Receiver at data element level**

elements.

**Figure 9.4: Receiver of data elements** 159 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-159-1"></span>**[UC\_E2E\_00277]** dIn case the data element communication is inter-ECU and the data element is not an opaque uint8 array, then the Receiver shall serialize the data element into the array Data. The layout (content) of Data shall be the same as the layout of the corresponding I-PDU over which the data element is sent. Moreover, the Receiver shall also verify that all bits that are not transmitted in I-PDU (i.e. which are not present in

To fulfill the above requirement, the Receiver needs to know how safety-related data elements are mapped by RTE to signals and then by COM to I-PDUs so that it can replay this step. This is quite a complex activity because this means that the Sender

An example of bit verification: Assuming that 10 bits in I-PDU are expanded by COM into 16-bit signal and then by RTE into a 16-bit data element. In this case, the 6 most significant bits of the data element shall be 0. This shall be verified by the Receiver.

<span id="page-159-2"></span>**[UC\_E2E\_00278]** dFor reception of data elements different from opaque arrays, the caller of E2E Library shall serialize the data element to Data, then it shall call the

The diagram below summarizes the sequence involving the E2E Library by the Re-

The diagram shows the example when there is only one E2E-protected signal group in the I-PDU, but in general, it is possible to have several of them (0 or 1 E2E-protections per signal group). In such case, the receiverof I-PDUs invokes E2E\_PXXCheck on

This applies only for channel 2. For channel 1 and single channel, the step is

160 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

"State.NewDataAvailable = (ret0 == RTE\_E\_OK) ? TRUE : FALSE".

Data) are equal to 0.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

needs to do a "user-level" COM.

check routine.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

ceiver at signal group level.

each E2E-protected signal group.

Diagram below shows the step "State.".

<span id="page-159-0"></span>**9.2.2 Receiver at signal group level**

**Figure 9.5: Receiver of I-PDUs**

161 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-161-0"></span>**10 Configuration specification**

*[BSW\\_00171,](#page-22-2) [SRS\\_BSW\\_00170,](#page-22-3) [SRS\\_BSW\\_00101\)](#page-22-4)*

<span id="page-161-1"></span>**10.1 Published Information**

Basic Software Modules].c*[\(SRS\\_BSW\\_00004\)](#page-22-5)*

E2E Library, like all AUTOSAR libraries, has no configuration options. All the information needed for execution of Library functions is passed at runtime by function parameters. For the functions E2E\_PXXProtect() and E2E\_PXXCheck(), one of the

<span id="page-161-3"></span>**[SWS\_E2E\_00037]** dThe E2E library shall not have any configuration options.c*[\(SRS\\_-](#page-24-2) [BSW\\_00344,](#page-24-2) [SRS\\_BSW\\_00345,](#page-24-3) [SRS\\_BSW\\_00159,](#page-22-0) [SRS\\_BSW\\_00167,](#page-22-1) [SRS\\_-](#page-22-2)*

<span id="page-161-2"></span>**[SWS\_E2E\_00038]** dThe standardized common published parameters as required by SRS\_BSW\_00402 in [\[6,](#page-15-8) General Requirements on Basic Software Modules] shall be published within the header file of this module and need to be provided in the BSW Module Description. The according module abbreviation can be found in [\[7,](#page-15-9) List of

162 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Additional module-specific published parameters are listed below if applicable.

parameters is Config, which contains the options for the protection of Data.

<span id="page-162-0"></span>**A Annex A: Safety Manual for usage of E2E Library**

The description how to invoke/call of E2E Library API is defined in [chapter](#page-151-0) [9.](#page-151-0)

<span id="page-162-1"></span>**A.1 E2E profiles and their standard variants**

values for the options are defined asstandard E2E profile 1 variants.

nication.

communication.

*[\(RS\\_E2E\\_08528\)](#page-19-0)*

[A.5.](#page-164-0)

E2E variants.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-162-2"></span>**A.2 E2E error handling**

main steps, as described below.

(e.g.SW-Cs), which haveto react appropriately.

<span id="page-162-3"></span>**A.3 Methodology of usage of E2E Library**

safety-related are those that need to be protected.

This chapter contains requirements on usage of E2E Library when designing and implementing safety-related systems, which are depending on E2E Protection of commu-

E2E Library provides two E2E Profiles. They can be used for inter and intra ECU

Because E2E Profile 1 has several configuration options, the recommended/default

<span id="page-162-4"></span>**[UC\_E2E\_00053]** dAny user of E2E Profile 1 shall use whenever possible the defined

The E2E library itselfdoes not handle detected communication errors. It only detects such errors for single received data elements and returns this information to the callers

A general standardization of the error handing of an application is usually not possible.

<span id="page-162-5"></span>**[UC\_E2E\_00235]** dThe user (caller) of E2E Library, in particular the receiver, shall provide the error handling mechanisms for the faults detected by the E2E Library .c

This section summarizes the steps needed to use the E2E Library. In AUTOSAR R4.0 the usage of E2E Library is not defined by AUTOSAR methodology. There are four

In the first step the user selects the architectural approach how E2E Library is used in a given system (through COM callouts, through E2E Protection wrapper etc). There are several architectural solutions of usage of E2E Library described in Chapter [section](#page-164-0)

In the second step, the user selects which data elements or signal groups need to be protected and with which E2E Profile.In principle, all transmitted data identified as

163 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

In the third step, the user determines the settings for each selected data element or signal group to be protected. The settings are stored in Software Component Template

1. For each signal group to be protected, there is a separate instance of EndToEnd

2. For each data element to be protected, there is a separate instance of End ToEndDescription, associated indirectly to VariableDataPrototype, SenderCom

In the fourth and last step, the user generates (or otherwise develops) the necessary glue code (e.g. E2E Protection Wrapper, COM callouts), responsible for invocation of E2E Library functions. The glue code serves as an adapter between the communica-

In case the E2E Library is used to protect data elements, there are a few constraints

If the protection takes place at the level of I-PDUs, then there are no constraints from

AUTOSAR RTE supports different communication models, like client-server, sender-

The E2E Library is not intended to be used for N:1 sender-receiver multiplicities.

<span id="page-163-4"></span>**[UC\_E2E\_00258]** dIn case the E2E Library is used to protect data elements, then the

Sender-receiver SW-C communication is asynchronous in the sense that the sender does not wait for the receiver. It means that the sender passes the data element to RTE and continues the execution - it does not wait for the receiver to receive the data - this is not configurable. RTE transmits the data to the receiver concurrently to the

164 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-163-0"></span>**A.4 RTE configuration constraints for SW-C level protection**

metaclass EndToEndDescription. The settings include e.g. Data ID, CRC offset.

Description, associated in System Template to ISignalIPdu metaclass.

Spec and ReceiverComSpec metaclasses.

<span id="page-163-1"></span>**A.4.1 Communication model for SW-C level protection**

selected multiplicity shall be 1:N or 1:1.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-163-2"></span>**A.4.2 Multiplicities for SW-C level protection**

tion modules (e.g. COM, RTE) and E2E Library.

how RTE needs to be configured.

receiver, mode switch etc.

<span id="page-163-3"></span>**A.4.3 Explicit access**

execution of the sender.

the side of E2E on RTE configuration.

Now, the question is how the receiver gets the data. There are two ways to do it in

• The receiver waits for new data: it is blocked/waiting until new data element from the sender arrives (RTE communication modes "wake up of wait point" and "acti-

• The receiver gets the currently available data element from RTE, i.e. the most recent data element (RTE communication modes "Implicit data read access" and

E2E Profile 1 and 2 together with the proposed E2E protection wrapper provide timeout detection (which is one of the failure modes to handle - e.g. message loss). This is achieved by having the receiver executing independently from the reception of the data, and by the usage of a counter within E2E Profiles. By this means, if e.g. a data element is lost, it is seen by the receiver that every time the read data element has the same counter. This however requires that the receiver is not solely executed uponthe arrival

In case the receiver is event-driven, then a timeout mechanism at the receiver needs

<span id="page-164-1"></span>**[UC\_E2E\_00089]** dIn case the E2E Library is used to protect data elements, data elements accessed with E2E Protection Wrapper shall use the activation "Explicit data read access" (i.e. it shall not use the activations "Implicit data read access").c*[\(RS\\_-](#page-19-0)*

The following table lists COM features with a brief description and provides a classification of restriction of use in combination with End-to-End communication protection

Note: This list only covers features of the BSW module COM in combination with E2E Library and E2E Protection Wrapper. It does not address features of above layers (e.g. RTE) or use-cases where the E2E Transformer is used. The latter usually is used

• "supported" means that both (E2E COM Callout and E2EPW) do support this

• "use case dependent" means that the feature might be used/usable depending on the actual use case and configuration on sender and receiver side. However, suitability for an actual system and its influence on the safety requirements has

165 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

to be used. The timeout mechanism is not a part of E2E Library.

<span id="page-164-0"></span>**A.5 Restrictions on the use of COM features**

AUTOSAR, which is configurable in RTE:

vation of Runnable entity")

"Explicit data read access")

of data.

*[E2E\\_08528\)](#page-19-0)*

as described in this document.

above the BSW module LdCom.

feature.

to be analysed.

The restriction classes are as follows:

• "not supported" means that at least one variant (either E2E COM Callout or

supported

supported

use case dependent

use case dependent

use case dependent

use case dependent

use case dependent

use case dependent

use case dependent

use case dependent

use case dependent

supported

supported

not supported

not supported

not supported

not supported

not supported

use case dependent

use case dependent

use case dependent

5

166 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2EPW) does not support this feature or a failure mode can be masked.

COM Feature / brief description Classification [SRS\_Com\_02078] Support of endianess conversion supported

[SRS\_Com\_02083] Transmission Modes use case dependent [SRS\_Com\_02082] Two different Transmission Modes use case dependent

[SRS\_Com\_02086] Support of Sign-Extension for received

[SRS\_Com\_02042] Initialization of unused areas/ bits of an

[SRS\_Com\_02113] Signal data based transmission modes

[SRS\_Com\_02080] Cancelation outstanding repetitions in

[SRS\_Com\_02089] Two configurable options to handle

[SRS\_Com\_02077] Signal invalidation mechanism on

[SRS\_Com\_02079] Signal invalidation mechanism on

[SRS\_Com\_02088] Substitution of the last received value by

[SRS\_Com\_00218] Starting/ Stopping communication of

[SRS\_Com\_00192] Enabling/ disabling reception deadline

[SRS\_Com\_02041] Consistent transfer of complex data

[SRS\_Com\_02091] Placement of large or dynamical length

[SRS\_Com\_02092] Support only one dynamic length signal

[SRS\_Com\_02093] Dynamic length signal must be placed

[SRS\_Com\_02094] Dynamic length signals must be of type

[SRS\_Com\_02095] TP shall be used to fragment and reassemble large signals and dynamical signals

[SRS\_Com\_02030] Identify if a signal/signal group is

[SRS\_Com\_02058] Deadline monitoring of receiving

[SRS\_Com\_02101] Transmission and reception using I-PDU

[SRS\_Com\_02099] I-PDU Counter mechanism use case dependent [SRS\_Com\_02100] I-PDU Counter configuration use case dependent

[SRS\_Com\_02102] I-PDU Counter error handling use case dependent [SRS\_Com\_02103] I-PDU Replication mechanism use case dependent

[SRS\_Com\_02087] Substitution of invalid value by

[SRS\_Com\_02046] Configuration of signal notification supported

[SRS\_Com\_02084] Signal data based selection of

signals

I-PDU

Transmission Mode

sender-side

receiver-side

I-PDU groups

types

signals

per I-PDU

last in I PDU

updated by the sender

updated signals/signal groups

UINT8[n]

Counter

configurable data value

monitoring of I-PDU groups

for configured serialized data

case of a new send request

signal timeouts on receiver side

the init value in case of signal timeout

4

**Table A.1: Classification of COM features**

167 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

use case dependent

COM Feature / brief description Classification [SRS\_Com\_02104] I-PDU replication configuration use case dependent

[SRS\_Com\_02106] I-PDU Replication error handling use case dependent Minimum Delay Time use case dependent Filtering at receiver side (e.g. COM273) use case dependent Filtering at sender side use case dependent Multiple Signal groups within an I-PDU use case dependent

[SRS\_Com\_02105] Transmission and reception using I-PDU

Replication

<span id="page-167-0"></span>**B Annex B: Application hints on usage of E2E Library**

To enable the proper usage of the E2E Library different solutions are possible. They may depend e.g. on the integrity of RTE, COM or other basic software modules as well

The user is responsible for selecting the solution for usage of E2E Library that is fulfill-

Each particular implementation based on solutions described in this chapter needs to

The E2E Library can be used in different ways (each explained in a separate section

• COM callouts - non-standard integrator code to protect I-PDUs [\(section](#page-226-0) [B.2\)](#page-226-0).

• Out-of-box protection at RTE level (E2E Transformer)[\(section](#page-234-1) [B.4\)](#page-234-1)

• E2E Protection Wrapper - non-standard integrator software to protect data, above

• For a particular data element, a sender using E2E Protection Wrapper and re-

• In a given ECU network or one ECU: some data elements protected with E2E

The first scenario is useful for network diagnostic (e.g. when a monitoring device without RTE checks messages), or when one of the communication partners does not have

The best situation is when the integrity of operation of RTE and COM for transmitting/ converting safety-related data can be guaranteed. In short, we call this safe RTE and

This annex describes two exemplary,basic solutions how E2E Library can be invoked. First, this is by means of a dedicated sub-layer for a SW-C or several SW-Cs (which is called E2E Protection Wrapper, see [section](#page-168-0) [B.1\)](#page-168-0). Secondly, this can be done by means of dedicated COM Callouts invoking E2E Library to protect signal groups representing

[section](#page-234-0) [B.3](#page-234-0) shows how a component which requires the Protection Wrapper interfaces [\(section](#page-168-0) [B.1\)](#page-168-0) can be integrated on a ECU providing the COM Callout solution [\(section](#page-226-0)

All necessary options, enabling to generate the code for the described solutions are available in AUTOSAR configuration, defined in [\[8,](#page-15-10) System Template] and [\[9,](#page-15-11) Software

168 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Component Template]. This contains e.g. association of I-PDUs with Data IDs.

as the usage of other SW/HW mechanisms.

of this chapter):

RTE.

[B.2\)](#page-226-0).

safe COM.

RTE [\(section](#page-168-0) [B.1\)](#page-168-0)

• hybrid / unused [\(section](#page-234-0) [B.3\)](#page-234-0)

It is also possible to have mixed scenarios, e.g.:

ceiver using COM E2E callouts (or reverse)

protection Wrapper and some with COM E2E callouts.

data elements (which is called COM E2E Callouts, see [section](#page-226-0) [B.2.](#page-226-0)

ing safety requirements of his particular safety-related system.

be evaluated with regard to functional safety prior to their use.

To generate the wrapper, the user defines EndToEnd\* metaclasses and associates them to VariableDataPrototypes (representing complex data elements). To generate the COM E2E callouts for an I-PDU, the user defines EndToEnd\* metaclasses and

There are a few E2E mechanisms in which an I-PDU can be protected. There is a new standard mechanism: E2E Transformer, and there are two de-facto-standard mechanisms COM E2E callouts and E2E Protection Wrapper. Finally, some integrators use their own mechanisms like safe COM module. It makes only sense to use one of

<span id="page-168-1"></span>**[UC\_E2E\_00271]** dA given I-PDU, if protected by E2E, shall be protected by only one

Caveat: The E2E wrapper approach involves technologies that are not subjected to the AUTOSAR standard and is superseded by the superior E2E transformer approach (which is fully standardized by AUTOSAR). Hence, new projects (without legacy constraints due to carry-over parts) shall use the fully standardized E2E transformer ap-

In this approach, every safety-related SW-C has its own additional sub-layer (which is a .h/.c file pair) called E2E Protection Wrapper, which is responsible for marshalling of complex data elements into the layout identical to the corresponding I-PDUs (for inter-ECU communication), and for correct invocation of E2E Library and of RTE.

The usage of E2E Protection Wrapper allows the use of VFB communication between

The communication between such SW-Cs can be within an ECU (which means on the same or different cores or within the same or different memory partitions of a micro-

The end-to-end protection is a systematic solution for protecting SW-C communication, regardless of the communication resources used (e.g. COM and network, OS/ IOC or internal communication within the RTE). Relocation of SW-Cs may only require selection of other protection parameters, but no changes on SW-C application code.

The usage of E2E Protection Wrapper can be optimized by appropriate software/mem-

The E2E Protection Wrapper does not support multiple instantiation of the SW-Cs. This means, if an SW-C is supposed to use E2E Protection Wrapper, then this SW-C must

<span id="page-168-2"></span><sup>1</sup>The term SW-C includes any software module that has an RTE interface, i.e. a sensor/actuator/ap-

169 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

, without the need of further measures to ensure VFB's integrity.

controller) or across ECUs (SW-Cs connected by a VFB also using a network).

associates them to ISignalIPdu metaclass (representing the I-PDU).

the mechanism for a given I-PDU.

E2E mechanism.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-168-0"></span>**B.1 E2E Protection Wrapper**

proach.

SW-Cs[1](#page-168-2)

ory partitioning.

be single-instantiated.

plication SW-C, an AUTOSAR service, or a Complex Driver.

<span id="page-169-3"></span>**[UC\_E2E\_00292]** dIf the E2E Library is invoked from E2E Protection Wrapper (at the level of data elements), then multiple instantiation is not allowed. For an AUTOSAR software component which uses the E2E Protection Wrapper the value of the attribute supportsMultipleInstantiation of the SwcInternalBehavior shall be set to FALSE in the

The E2E Protection Wrapper itself is not a part of E2E Library. However, its options are standardized. Most of the options for E2E Protection Wrapper are defined in [\[8,](#page-15-10) System Template] and some of them are in [\[9,](#page-15-11) Software Component Template].c*[\(RS\\_-](#page-19-0)*

<span id="page-169-1"></span>**[UC\_E2E\_00249]** dThe integrity of the operation of E2E Protection Wrapper (for trans-

The functions of the E2E Protection Wrapper are not reentrant, therefore they are not

<span id="page-169-2"></span>**[UC\_E2E\_00288]** dEach E2E Protection Wrapper function shall not be called concur-

To implement the above requirement, it is recommended to design the SW-Cs and the E2E ports in the way that one particular E2E Protection Wrapper function is called from one Runnable only, i.e. one E2E Protection Wrapper should "belong" to a particular

Note: The caller of E2EPW API functions shall make sure that internal status data structures of E2EPW are initialized correctly. Initialization can be done by ECU start-

The E2E Protection Wrapper functions as a wrapper over the Rte\_Write and Rte\_Read functions, offered to SW-Cs. The E2E Protection Wrapper encapsulates the Rte\_Read/

For a data element to transmit, there is a set of wrapper functions (Read/Write/Init)

The E2E Protection Wrapper functions are responsible for instantiation and initialization of data structures required for calling the E2E Library, for invocation of E2E Library and invocation of Rte\_Read/Rte\_Write functions and for serialization of data elements. The initialization of data structures depend on specific data element, e.g. the Data ID,

The functions E2EPW\_Write\_<p>\_<o>() and E2EPW\_Read\_<p>\_<o>() return 32-bit

[Figure](#page-170-1) [B.1](#page-170-1) shows the overall flow of usage of E2E Library and E2E Protection Wrapper

170 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

from SW-Cs (the 1st number on the labels defines the order of execution):

Write invocations and protection of data exchange using E2E Library.

mitting/converting safety-related data) shall be guaranteed.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

AUTOSAR software component description.

up code or explicitly via E2EPW init functions.

generated for Sender and for the Receiver.

*[E2E\\_08528\)](#page-19-0)*

Runnable.

to be called concurrently.

rently.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-169-0"></span>**B.1.1 Functional overview**

or E2E Profile to be used.

integers that represent the status.

<span id="page-170-1"></span>**Figure B.1: Example E2E Protection Wrapper - overall flow**

It is possible to have one central SW-C to collect safety-related data of severalSW-Cs

On thesender ECU, there is a dedicated SW-C called Transmission Manager, containing E2E Protection Wrapper. The Transmission Manager collects safety-related data from related SW-Cs, combines them and protects them using E2E Protection Wrapper.

On the receiver ECU there may also be a Transmission Manager, which does the re-

The Transmission Manager SW-C modules are not part of E2E Library nor part of

171 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Finally, it provides the combined and protected Data as data element to RTE.

<span id="page-170-0"></span>**B.1.2 Application scenario with Transmission Manager**

on a given ECU to transmit them combined through a network.

verse steps for the reception of such data.

AUTOSAR.

**Figure B.2: Example Transmission Manager - sender ECU**

**Figure B.3: Example Transmission Manager - receiver ECU**

172 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

**Figure B.4: Example Transmission Manager - sender ECU sequence**

In this example, for SW-C1 and SW-C2 it is not visible that the communication is going through such a Transmission Manager, which can support the portability and optimize resource usage of communication network. It is only through AUTOSAR configuration

<span id="page-172-1"></span>**[UC\_E2E\_00213]** dThe implementation of the Transmission Manager (as a safetyrelated Software Component), shall comply with the requirements for the development

This application scenario is similar to the previous one, where the Transmission Manager is split into two separate SW-Cs (E2E Manager and Conversion Manager). The advantage of the scenario is that the E2E Manager can be automatically generated

The Conversion Manager is an SW-C responsible for data conversion, e.g. float-tointeger conversion. On sender ECU, the E2E Manager is responsible for assembling all data elements to be transmitted and protecting them through E2E Protection Wrapper. On receiver ECU, the Conversion Manager is responsible for checking the data through E2E Protection Wrapper and then by filtering out the data that is not needed by receiver

The E2E Manager and Conversion Manager SW-C modules are not part of E2E Library

173 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

where it is visible that the receiver of SW-C1 and of SW-C2 is SW-C3.

of safety-related software for automotive domain.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

Conversion Manager.

nor part of AUTOSAR.

<span id="page-172-0"></span>**B.1.3 Application scenario with E2E Manager and Conversion Manager**

and that Conversion Manager is independent completely from E2E protection.

**Figure B.5: E2E Manager and Conversion Manager - sender ECU**

**Figure B.6: E2E Manager and Conversion Manager - receiver ECU**

In the above example, the SW-Cs of sender ECU generate three data elements (data El1, dataEl2 and dataEl3) but the SW-Cs of receiver ECU use only two data elements (dataEl1 and dataEl2). The unused DataEl3c is not delivered to Conversion Manager.

174 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Thanks to this, if due to e.g. system evolution, the definition of DataEl3 changes, then the receiver SW-Cs (SW-C 5, SW-C 6 and SW-C 7 Conversion Manager) do not need

The corresponding system configuration description looks as shown by Figure [Figure](#page-174-1) [B.7.](#page-174-1) Note that the SW-C 7 has as input only the required data elements. The unused

<span id="page-174-1"></span>**Figure B.7: E2E Manager and Conversion Manager - system configuration**

The application code of E2E manager is responsible only for "routing" of the input data elements into output data elements, which is also straightforward and can be generated. For the example above, the application code of E2E Manager may look as

/\* the input complex data element contains primitive data elements

/\* the output complex data element is a subset of input, with the

/\* copy from Inputswc8 the primitive data elements that are also in

<span id="page-174-0"></span>**[UC\_E2E\_00274]** dE2E Manager shall have complex data elements with prefix Input or with prefix Output. There is one-to-one relationship between the data element with

175 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

The E2E protection wrapper of E2E manager can be automatically generated.

data elements (CRC, counter, dataEl3c) are not provided:

unused by other SW-Cs of the ECU \*/

data used by other SW-Cs of the ECU \*/

Outputswc8Type.dataEl1c = Inputswc8Type.dataEl1c; Outputswc8Type.dataEl2c = Inputswc8Type.dataEl2c;

input prefix and data element with output prefixc*[\(RS\\_E2E\\_08528\)](#page-19-0)*

to be changed.

follows:

typedef struct { uint8 crc; uint8 counter; uint16 dataEl1c; uint16 dataEl2c; uint16 dataEl3c;

} Inputswc8Type;

typedef struct {

...

uint16 dataEl1c; uint16 dataEl2c; } Outputswc8DataType; Inputswc8Type Inputswc8; Outputswc8Type Outputswc8;

outputswc8 \*/

In the example above, there is Inputswc8 and the corresponding Outputswc8.

equal).c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-175-0"></span>**B.1.4 File structure**

<span id="page-175-1"></span>**B.1.5 Methodology**

does not contain dataEl3c, crc, nor counter.

El2c from Inputswc8 to Outputswc8.

related data elements.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

primitive data element of the input complex data element.

are used by Conversion Manager SW-C.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-175-8"></span>**[UC\_E2E\_00275]** dThe output data element shall contain the subset of primitive data elements of those of the corresponding input data element (in particular, they may be

In the example above, Outputswc8 contains the subset of attributes of Inputswc8. It

For each primitive data element of output complex data element, the (generated) application code of E2E manager shall write it with the value read from the corresponding

In the example above, the application code of E2E manager copies dataEl1c and data

<span id="page-175-6"></span>**[UC\_E2E\_00272]** dThe implementation of the Conversion Manager and E2E Manager (as a safety-related Software Component), shall comply with the requirements for the development of safety-related software for automotive domain.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-175-7"></span>**[UC\_E2E\_00273]** dThe E2E Manager SW-C at receiver ECU shall filter out the data elements that are not used by the SW-Cs of the ECU. The E2E Manager SW-C at receiver ECU shall forward to Conversion Manager SW-C only the data elements that

<span id="page-175-2"></span>**[UC\_E2E\_00239]** dThe E2E Protection Wrapper, for the given SW-C identified with <SWC-Type-short name>, shall be made of two files: E2EPW\_<SWC-Type-short

<span id="page-175-3"></span>**[UC\_E2E\_00242]** dThe SW-C implementation files that invoke E2E Protection Wrapper

<span id="page-175-4"></span>**[UC\_E2E\_00256]** dThe E2E Protection Wrapper shall ensure the integrity of the safety-

<span id="page-175-5"></span>**[UC\_E2E\_00257]** dThe implementation of the E2E Protection Wrapper (as a safetyrelated Software Component) shall comply with the requirements for the development

Note: Different releases of AUTOSAR have different names for COM classes. The text description below is generalized to fit to different releases, but the diagrams are slightly

176 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

functions shall include E2EPW\_<SWC-Type-short name>.hc*[\(RS\\_E2E\\_08528\)](#page-19-0)*

name>.c and E2EPW\_<SWC-Type-short name>.h.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

of safety-related software for the automotive domain.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

different (main differences are different names of classes and objects).

During the RTE contract phase (i.e. when SW-C interface files are generated), the standard AUTOSAR RTE generator generates, for an SW-C, the SW-C interface file Rte\_<SWC-Type-short name>.h. This file contains the RTE's generated functions like Rte\_Write\_<p>\_<o>(). For each function in this file used to transmit safety-related

The E2E protection wrapper can be implemented manually, or can be generated/configuredfrom its description. All necessary information required to generate the E2E Protection Wrapper can be configured using AUTOSAR templates (system template,

The generation of the E2E protection wrapper can be done along the execution the

<span id="page-176-0"></span>**[UC\_E2E\_00248]** dThe E2E Protection Wrapper shall be generated for the complex data elements (represented by VariableDataPrototype metaclass) for which the corre-

<span id="page-176-1"></span>**[UC\_E2E\_00289]** dIf the E2EProtection is done in the E2E Wrapper then both End ToEndProtectionISignalIPdu and EndToEndProtectionVariablePrototype shall be de-

177 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

data, there is the corresponding function in Rte\_<SWC-Type-short name>.h.

step "Generate Component API", which step generates "Component API".

Most of the settings are defined under [\[9,](#page-15-11) Software Component Template].

sponding EndToEnd\* metaclasses are defined.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

SW-C template, ECU configuration).

fined.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

**Figure B.8: Release R4.0.1 and newer: E2E Protection Wrapper configuration (hardcopy**

The metaclass EndToEndProtectionVariablePrototype defines that a particular (complex) data element shall be protected. This data element has at most onespecific sender and any quantity of receivers (VariableDataPrototype). The specific settings how the data element shall be protected are defined in the class EndToEndDescription

Apart from configuring EndToEndProtectionVariablePrototype,further settings involve the mapping signal groups to I-PDUs, which is done according to [\[8,](#page-15-10) System Template]:

178 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

(these settings can be reused by different data prototypes).

**from DOC\_EndtoEndProtection)**

**Figure B.9: Release R4.0.1 and newer: E2E Protection Wrapper configuration (hardcopy**

**–** ISignalIPdu.unusedBitPattern:bits that are not used in an I-PDU,

**–** ISignalToIPduMapping.startPosition: offset in bits of a signal in the I-PDU,

**–** EndToEndProtectionISignalIPdu.dataOffset: offset in bits of the signal group

• EndToEndProtectionISignalIPdu: association of one E2E protection to a one I-

179 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

• ISignalToIPduMapping: describes the mapping of signals to I-PDUs,

**from DOC\_PduEndToEndProtection)**

• ISignalIPdu (represents an I-PDU)

PDU and to one signal group,

in the I-PDU.

The important settings are:

CompositeNetworkRepresentation

+compositeNetworkRepresentation 0..\*

ValueSpecification + shortLabel: Identifier [0..1]

«enumeration» TransmissionModeDefinitionEnum

 cyclic triggered cyclicAndOnChange

VariableDataPrototype

DataPrototype

«instanceRef» +leafElement 0..1

DataPrototype AutosarDataPrototype

ApplicationCompositeElementDataPrototype

+dataElement 0..1

NonqueuedSenderComSpec

+dataFilter 0..1 +initValue 0..1

DataFilter

DataFilterTypeEnum [0..1] + mask: UnlimitedInteger [0..1] + max: UnlimitedInteger [0..1] + min: UnlimitedInteger [0..1] + offset: PositiveInteger [0..1] + period: PositiveInteger [0..1] + x: UnlimitedInteger [0..1]

+ dataFilterType:

**Figure B.10: Release R4.0.1 and newer: SenderComSpec (hardcopy from DOC\_Sender**

180 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

It is possible to add several signal groups into one I-PDU using several EndToEnd

The ISignalIPdu.unusedBitPattern is used by COM to create the final I-PDU and by E2E Protection Wrapper, to create a correct I-PDU representation of the protected

It is also necessary to configure SenderComSpec and ReceiverComSpec. Receiver ComSpec may override maxDeltaCounterInit provided by EndToEndDescription (by means of attribute ReceiverComSpec. maxDeltaCounterInit). This may be useful if different receivers of one data element (for the same sender) require different settings.

> «atpVariation» SwDataDefProps

«atpSplitable»

«atpSplitable»

+networkRepresentation 0..1

+networkRepresentation 0..1

ProtectionISignalIPdu elements.

data (on which a correct CRC can be computed).

PPortComSpec

+providedComSpec 0..\*

AbstractProvidedPortPrototype

TransmissionAcknowledgementRequest

+ timeout: TimeValue [0..1]

TransmissionComSpecProps

+ transmissionMode: TransmissionModeDefinitionEnum [0..1]

+ dataUpdatePeriod: TimeValue [0..1] + minimumSendInterval: TimeValue [0..1]

+transmissionAcknowledge 0..1

0..1 +transmissionProps

**ComSpec)**

+ handleOutOfRange: HandleOutOfRangeEnum [0..1]

+ usesEndToEndProtection: Boolean [0..1]

«atpVariation»

«enumeration» HandleOutOfRangeEnum

externalReplacement

 none ignore saturate default invalid

SenderComSpec

PortPrototype

QueuedSenderComSpec

ReceiverComSpec

«atpVariation» SwDataDefProps

«atpSplitable»

«atpSplitable»

RPortComSpec

CompositeNetworkRepresentation DataPrototype

«instanceRef»

«atpVariation»

+ handleOutOfRange: HandleOutOfRangeEnum [0..1] + handleOutOfRangeStatus: HandleOutOfRangeStatusEnum [0..1]

+networkRepresentation 0..1

+networkRepresentation 0..1

+ maxNoNewOrRepeatedData: PositiveInteger [0..1]

+ syncCounterInit: PositiveInteger [0..1]

+ maxDeltaCounterInit: PositiveInteger [0..1] + usesEndToEndProtection: Boolean [0..1]

NonqueuedReceiverComSpec

+ aliveTimeout: TimeValue [0..1] + enableUpdate: Boolean [0..1] + handleDataStatus: Boolean [0..1] + handleNeverReceived: Boolean [0..1]

ValueSpecification + shortLabel: Identifier [0..1]

+ handleTimeoutType: HandleTimeoutEnum [0..1]

+timeoutSubstitutionValue 0..1 +initValue 0..1

**Figure B.11: Release R4.0.1 and newer: ReceiverComSpec (hardcopy from DOC\_Re-**

The wrapper uses the standard E2E error codes of E2E library functions, which are

<span id="page-180-1"></span>**[UC\_E2E\_00302]** dWhere applicable, the following error status shall be used by E2E Wrapper functions within byte 3 of the return value.c*[\(RS\\_E2E\\_08528\)](#page-19-0)* The other error

181 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

codes are already defined by SWS\_E2E\_00047, [section](#page-31-1) [7.1.](#page-31-1)

«enumeration» HandleTimeoutEnum

ApplicationCompositeElementDataPrototype

PortPrototype

VariableAccess + scope: VariableAccessScopeEnum [0..1]

VariableDataPrototype

AutosarDataPrototype

AbstractAccessPoint AtpStructureElement Identifiable

DataPrototype

AbstractRequiredPortPrototype

«enumeration» HandleOutOfRangeStatusEnum

0..1

+dataElement

+replaceWith 0..1

+leafElement

+requiredComSpec

0..\*

0..1

 silent indicate

«enumeration» HandleOutOfRangeEnum

externalReplacement

**ceiverComSpec)**

replaceByTimeoutSubstitutionValue

<span id="page-180-0"></span>**B.1.6 Error classification**

extended with additional error codes.

 replace none

 none ignore saturate default invalid

Protection Library AUTOSAR CP R22-11

0..\* +compositeNetworkRepresentation

+transformationComSpecProps 0..\*

Describable

TransformationComSpecProps

QueuedReceiverComSpec + queueLength: PositiveInteger [0..1]

> ReceptionComSpecProps + dataUpdatePeriod: TimeValue [0..1] + timeout: TimeValue [0..1]

+receptionProps 0..1

DataFilter + dataFilterType: DataFilterTypeEnum [0..1]

+ mask: UnlimitedInteger [0..1] + max: UnlimitedInteger [0..1] + min: UnlimitedInteger [0..1] + offset: PositiveInteger [0..1] + period: PositiveInteger [0..1] + x: UnlimitedInteger [0..1]

+filter 0..1

Production E2EPW\_STATUS\_OK 0x0

NONEWDATA

WRONGCRC

SYNC

INITIAL

REPEATED

OKSOMELOST

WRONGSEQUENCE

Production E2EPW\_STATUS\_

Production E2EPW\_STATUS\_

Production E2EPW\_STATUS\_

Production E2EPW\_STATUS\_

Production E2EPW\_STATUS\_

Production E2EPW\_STATUS\_

Production E2EPW\_STATUS\_

**Table B.1: Error codes of E2E Wrapper functions (in addition to E2E Library error codes)**

Note that the previous versions of E2E Library (R3.2.1, R4.0.1, R4.0.2) returned the value 0x10 as E2EPW\_STATUS\_OK, so in case of upgrade of E2E libraries from those

<span id="page-181-0"></span>**[UC\_E2E\_00303]** dWhere applicable, the following error flags shall be used by E2E Wrapper functions on byte 1 of the return valuec*[\(RS\\_E2E\\_08528\)](#page-19-0)* The other error

182 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

codes are already defined by [SWS\_E2E\_00047] [section](#page-31-1) [7.1\)](#page-31-1):

E2E Wrapper handle it

Type or error or status How should the caller of

OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data has been lost since the last correct

is not available since the last call, according to

Error: The data has been received according to communication medium, but the CRC or Data or part of Data is incorrect/corrupted.This may be caused by corruption, insertion or by addressing faults.

NOT VALID: The new data has been received after detection of an unexpected behaviour of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the counter is not finalized

Error: The new data has been received according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization,

Error: The new data has been received according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_

OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < DeltaCounter <= Max DeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the

Error: The new data has been received according to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_ INITIAL, \_OK, or \_OKSOMELOST. This means that too many Data in the sequence have been probably lost since

versions, the SW-Cs need an update.

so the Counter cannot be verified yet.

INITIAL, \_OK, or \_OKSOMELOST.

configured tolerance range.

the last correct/initial reception.

Error: the Check function has been invoked but no new Data

communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed.

data reception.

yet

Protection Library AUTOSAR CP R22-11

[hex]

0x1

0x2

0x3

0x4

0x8

0x20

0x40

Related code Value

E2E Wrapper handle it

Integration or production

Integration or production

**Table B.2: Error codes of E2E Wrapper functions (in addition to E2E Library error codes)**

<span id="page-182-2"></span>**[SWS\_E2E\_00314]** dThe caller of the E2E Wrapper functions should handle the errors/ stati defined in UC\_E2E\_0302 and UC\_E2E\_0303 according to the column "How do

In other words, the E2E libary does not define any integration errors for itself, it does not call DEM nor DET. However, the caller of E2E library uses the return values of E2E

There are two ways how the wrapper is generated. The first way is to have single channel functions Read and Write. The second way is to have redundant functions Write1, Write2, Read1 and Read2. Typically, the user should use either single channel

<span id="page-182-3"></span>**[UC\_E2E\_00293]** dThe parameter <instance> of the E2E Protection Wrapper routines shall be present if and only if the calling software component is multiply instantiated. Because in the current release multiple instantiation of software components is not supported by E2E Proteciton wrapper, this means that the optional parameter <instance>

Because the above may change in future (the support for multiple instances may be introduced), and because of the goal to have the same API as the corresponding API

To support future protocol and wrapper extensions on one side and the proprietary extensionson the other side, the set of return values are divided (for each byte) into

<span id="page-182-1"></span>**[UC\_E2E\_00304]** dThe return values returned by the E2E Wrapperread/write functions

• For byte 1, 2 and 3 the set of return values ranging from 0x00 to 0x7F (i.e. decimal 0 to 127) is restrictedfor usage within AUTOSAR specifications only and shall not be used for proprietary return values that are not part of AUTOSAR specifications.

• For byte 1, 2 and 3 the set of return values ranging from 0x80 to 0xFE (i.e. decimal 128 to 254) is not restricted and shall be used for proprietary implementation

183 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

specific return values that are not part of AUTOSAR specifications.

Type or error or status How should the caller of

Extension/expansion error(s) occurred. It is the status if bit extension (conversion of shortened I-PDU representation into data elements) is correct. For example, if 12 bits from I-PDU are expanded into 16-bit uint, then the top most 4 bits

The control fields computed by Write1 and Write2 are not equal, i.e. status of voting between Write1 and Write2 failed

caller of E2E shall handle it".c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-182-0"></span>**B.1.7 E2E Protection Wrapper routines**

shall never be present.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

AUTOSAR use and proprietary use.

shall be used as follows:

of RTE, the optional parameter <instance> is kept.

or redundant function sets.

functions and does the corresponding error handling.

shall be 0.

Protection Library AUTOSAR CP R22-11

[hex]

0x3

0x5

Related code Value

E2EPW\_E\_ DESERIALIZATION

E2EPW\_E\_ REDUNDANCY

Rte\_Write function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as

because this function invokes E2E\_PXXProtect function, which updates the values of control fields. The name and data type are

the same as in the corresponding Rte\_Write function.

in the corresponding Rte\_Write function.

• For byte 1, 2 and 3 the value 0xFF (i.e. decimal 255) represents the invalid value..

Only a subset of return values out of the set of restricted return values (i.e. 0x00 to 0x7F) is used within AUTOSAR specifications today, the remaining ones are reserved

<span id="page-183-1"></span>**[UC\_E2E\_00328]** dRedundant wrapper routines shall use separate configuration and

E.g. use config1\_<p>\_<o>/state1\_<p>\_<o> for channel 1 and config2\_<p>\_<o>/state2\_<p>\_<o> for channel 2, as indicated in the code example

*Parameters (in)* <instance> SW-C instance. This parameter is passed to the corresponding

*Parameters (inout)* <data> Data element to be protected and sent. The parameter is inout,

5

184 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

state data structures for each of the redundant channels.c*[\(RS\\_E2E\\_08527\)](#page-18-1)*

<span id="page-183-0"></span>**B.1.7.1 Single channel wrapper routines and init routines**

Rte\_Instance <instance>,

c*[\(RS\\_E2E\\_08527\)](#page-18-1)*

for future use by AUTOSAR.

in [subsubsection](#page-208-1) [B.1.9.2.](#page-208-1)

<span id="page-183-2"></span>**[UC\_E2E\_00279]** d

*Service ID [hex]* 0x71

*Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**B.1.7.1.1 E2EPW\_Write\_<p>\_<o>**

*Service Name* E2EPW\_Write\_<p>\_<o>

*Syntax* uint32 E2EPW\_Write\_<p>\_<o> (

)

- <data>

RTE\_E\_COM\_STOPPED - the RTE could not perform the operation because the COM service is currently not available

RTE\_E\_SEG\_FAULT - a segmentation violation is detected in the handed over parameters to the RTE API. No transmission is

RTE\_E\_OK - data passed to communication service successfully The byte 1 is the status of runtime checks done within E2E

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_INTERR - An internal error has occurred in E2EPW\_ Write (e.g. error detected by program flow monitoring, violated

E2E\_E\_OK - Function E2EPW\_Write completed successfully The byte 2 is the return value of E2E\_PXXProtect function: E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_OK - Function E2E\_PXXProtect completed successfully The byte 3 is a placeholder for future use and takes the following

(inter ECU communication only)

Protection Wrapper function:

invariant or postcondition)

E2EPW\_Write is a NULL pointer

E2E\_PXXProtect is a NULL pointer

violated invariant or postcondition)

E2E\_E\_OK - default case

semantic. It protects data with E2E Library function E2E\_PXXProtect and then it calls the

E2EPW\_Write is erroneous, e.g. out of range

E2E\_PXXProtect is erroneous, e.g. out of range E2E\_E\_INTERR - An internal error has occurred in E2E\_ PXXProtect (e.g. error detected by program flow monitoring,

4 *Return value* uint32 The byte 0 (lowest byte) is the status of Rte\_Write function:

executed

values

*Description* Initiates a safe explicit sender-receiver transmission of a safety-related data element with data

1. If this communication is inter-ECU and the Data element is not an opaque uint8 byte array, then serialize the data element into the layout identical to the one of

3. If this communication is inter-ECU and the Data element is not an opaque uint8

185 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

byte array , store the computed CRC/Counter in the data element

corresponding RTE\_Write function.

<span id="page-184-0"></span>**[UC\_E2E\_00280]** dThe function E2EPW\_Write\_<p>\_<o>() shall:

*Available via* E2EPW\_<SWC-Type-short name>.h

the corresponding area in I-PDU

• Invoke Rte\_Write\_<p>\_<o>()

See also [subsection](#page-199-0) [B.1.8](#page-199-0) and [Figure](#page-204-1) [B.17.](#page-204-1)

2. Invoke E2E Library function E2E\_PXXProtect()

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant

Rte\_Read function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as

OUT. parameter <data> must remain valid until the function call

in the corresponding Rte\_Read function.

E2E\_E\_OK - Function completed successfully

**B.1.7.1.2 E2EPW\_WriteInit\_<p>\_<o>**

*Service Name* E2EPW\_WriteInit\_<p>\_<o>

)

*Available via* E2EPW\_<SWC-Type-short name>.h

*Syntax* Std\_ReturnType E2EPW\_WriteInit\_<p>\_<o> (

*Return value* Std\_ReturnType Status of runtime checks:

PXXProtectStateType\_<p>\_<o> with the following values:

Rte\_Instance <instance>,

Rte\_Instance <instance>

*Parameters (in)* <instance> SW-C instance. This parameter is not used (it is ignored).

or postcondition)

*Description* The function reinitializes the corresponding data structure after a detected error or at startup.

<span id="page-185-2"></span>**[UC\_E2E\_00301]** dThe function E2EPW\_WriteInit\_<p>\_<o>shall initialize the E2E\_

*Parameters (in)* <instance> SW-C instance. This parameter is passed to the corresponding

*Parameters (out)* <data> Parameter to pass back the received data. The pointer to the

returns. 5

186 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-185-1"></span>**[UC\_E2E\_00300]** d

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-185-0"></span>**[UC\_E2E\_00165]** d

*Service ID [hex]* 0x72

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

Counter = 0c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

**B.1.7.1.3 E2EPW\_Read\_<p>\_<o>**

*Service Name* E2EPW\_Read\_<p>\_<o>

*Syntax* uint32 E2EPW\_Read\_<p>\_<o> (

)

- <data>

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

RTE\_E\_MAX\_AGE\_EXCEEDED - data element outdated RTE\_E\_NEVER\_RECEIVED - No data received since system

The byte 1 is the status of runtime checks done within E2E Protection Wrapper function, plus including bit extension checks: E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_INTERR - An internal error has occurred in E2EPW\_ Read (e.g. error detected by program flow monitoring, violated

E2EPW\_E\_DESERIALIZATION - extension/expansion error(s) occurred. It is the status if bit extension (conversion of shortened I-PDU representation into data elements) is correct. For example, if 12 bits from I-PDU are expanded into 16-bit uint, then the top

E2E\_E\_OK - Function E2EPW\_Read completed successfully The byte 2 is the return value of E2E\_PXXCheck function: E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_OK - Function E2E\_PXXCheck completed successfully

The byte 3 is the value of E2E\_PXXCheckStatusType Enumeration, representing the result of the verification of the Data in E2E Profile XX, determined by the Check function. E2EPW\_STATUS\_NONEWDATA - Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. E2EPW\_STATUS\_WRONGCRC - Error: The data has been received according to communication medium, but the CRC or Data or part of Data is incorrect/corrupted. This may be caused

RTE\_E\_UNCONNECTED - Indicates that the receiver port is not

RTE\_E\_INVALID - data element invalid

RTE\_E\_OK - data read successfully

E2EPW\_Read is a NULL pointer

E2E\_PXXCheck is a NULL pointer

violated invariant or postcondition)

E2E\_PXXCheck is erroneous, e.g. out of range E2E\_E\_INTERR - An internal error has occurred in E2E\_ PXXCheck (e.g. error detected by program flow monitoring,

by corruption, insertion or by addressing faults.

E2EPW\_STATUS\_INITIAL - Error: The new data has been received according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be verified yet. E2EPW\_STATUS\_REPEATED - Error: The new data has been received according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. E2EPW\_STATUS\_OK - OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data has been lost since the last correct data

E2EPW\_STATUS\_OKSOMELOST - OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < Delta Counter = MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably 5

invariant or postcondition)

most 4 bits shall be 0.

reception.

5

187 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2EPW\_Read is erroneous, e.g. out of range

start or partition restart

4 *Return value* uint32 The byte 0 (lowest byte) is the status of Rte\_Read function:

connected.

4 lost since the last correct/initial reception, but this is within the

E2EPW\_STATUS\_WRONGSEQUENCE - Error: The new data has been received according to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many Data in the sequence have been probably lost since the

E2EPW\_STATUS\_SYNC - NOT VALID: The new data has been received after detection of an unexpected behaviour of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the counter is not finalized yet.

4

*Description* Performs a safe explicit read on a sender-receiver safety-related communication data element

• If this communication is inter-ECU and the Data element is not an opaque uint8 byte array, then serialize the data element into the layout identical to the one of

received data with E2E\_PXXCheck.

<span id="page-187-0"></span>**[UC\_E2E\_00192]** dThe function E2EPW\_Read\_<p>\_<o>() shall:

*Available via* E2EPW\_<SWC-Type-short name>.h

• Invoke Rte\_Read\_<p>\_<o>()

• Do the deserialization check.

See also [Figure](#page-200-0) [B.13](#page-200-0) and [Figure](#page-201-1) [B.14](#page-201-1)

**B.1.7.1.4 E2EPW\_ReadInit\_<p>\_<o>**

*Service Name* E2EPW\_ReadInit\_<p>\_<o>

)

the corresponding area in I-PDU

• Invoke E2E Library function E2E\_PXXCheck()

*Syntax* Std\_ReturnType E2EPW\_ReadInit\_<p>\_<o> (

Rte\_Instance <instance>

*Parameters (in)* <instance> SW-C instance. This parameter is not used (it is ignored).

5

188 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-187-1"></span>**[UC\_E2E\_00296]** d

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant configured tolerance range

last correct/initial reception.

with data semantics. The function calls the corresponding function RTE\_Read, and then checks

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant

Rte\_Write function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as

in the corresponding Rte\_Write function.

E2E\_E\_OK - Function completed successfully

4

*Description* The function reinitializes the corresponding data structure after a detected error or at startup.

<span id="page-188-2"></span>**[UC\_E2E\_00297]** dThe functionE2EPW\_ReadInit\_<p>\_<o>shall initialize the E2E\_

or postcondition)

*Return value* Std\_ReturnType Status of runtime checks:

PXXCheckStateType\_<p>\_<o> with the following values:

*Available via* E2EPW\_<SWC-Type-short name>.h

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

LastValidCounter 0

LostData = 0

<span id="page-188-1"></span>**[UC\_E2E\_00261]** d

*Service ID [hex]* 0x73

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

MaxDeltaCounter = 0

WaitForFirstData = TRUE

NewDataAvailable = FALSE

Status = E2E\_PXXSTATUS\_NONEWDATA

NoNewOrRepeatedDataCounter = 0

SyncCounter = 0c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-188-0"></span>**B.1.7.2 Redundant wrapper routines**

**B.1.7.2.1 E2EPW\_Write1\_<p>\_<o>**

*Service Name* E2EPW\_Write1\_<p>\_<o>

)

*Syntax* uint32 E2EPW\_Write1\_<p>\_<o> (

- <data>

Rte\_Instance <instance>,

*Parameters (in)* <instance> SW-C instance. This parameter is passed to the corresponding

5

189 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

because this function invokes E2E\_PXXProtect function, which updates the values of control fields. The name and data type are

the same as in the corresponding Rte\_Write function.

The byte 1 is the status of runtime checks done within E2E

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_OK - Function E2EPW\_Write completed successfully The byte 2 is the return value of E2E\_PXXProtect function: E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_OK - Function E2E\_PXXProtect completed successfully The byte 3 is a placeholder for future use and takes the following

E2E\_E\_INTERR - An internal eror has occurred in E2EPW\_Write (e.g. error detected by program flow monitoring, violated invariant

4 *Parameters (inout)* <data> Data element to be protected and sent. The parameter is inout,

*Return value* uint32 The byte 0 (lowest byte) is equal to E2E\_E\_OK (because Rte\_

Write is not invoked)

or postcondition)

values:

• If this communication is inter-ECU and the Data element is not an opaque uint8 byte array, then serialize the data element into the layout identical to the one of

• If this communication is inter-ECU and the Data element is not an opaque uint8

190 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

byte array, store the computed CRC/Counter in the data element.

*Description* It protects data with E2E Library function E2E\_PXXProtect. it does not call the corresponding

RTE\_Write function.

• Invoke E2E Library function E2E\_PXXProtect()

<span id="page-189-0"></span>**[UC\_E2E\_00262]** dThe function E2EPW\_Write1\_<p>\_<o>() shall:

*Available via* E2EPW\_<SWC-Type-short name>.h

the corresponding area in I-PDU.

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

See also [Figure](#page-205-0) [B.18.](#page-205-0)

Protection Wrapper function:

E2EPW\_Write is a NULL pointer

E2E\_PXXProtect is a NULL pointer

violated invariant or postcondition)

E2E\_E\_OK - default case

E2EPW\_Write is erroneous, e.g. out of range

E2E\_PXXProtect is erroneous, e.g. out of range E2E\_E\_INTERR - An internal error has occurred in E2E\_ PXXProtect (e.g. error detected by program flow monitoring,

*Parameters (out)* None

Rte\_Write function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as

because this function compares the calculated protection fields from E2EPW\_Write1 with independently calculated fields from invoking E2E\_PXXProtect. Nothing is changed in <data> in case of success. The name and data type are the same as in the

<instance> SW-C instance. This parameter is passed to the corresponding

<data> Data element to be protected and sent. The parameter is IN,

corresponding Rte\_Write function.

5

191 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

in the corresponding Rte\_Write function.

**B.1.7.2.2 E2EPW\_Write2\_<p>\_<o>**

*Service Name* E2EPW\_Write2\_<p>\_<o>

)

*Syntax* uint32 E2EPW\_Write2\_<p>\_<o> (

- <data>

Rte\_Instance <instance>,

<span id="page-190-0"></span>**[UC\_E2E\_00263]** d

*Parameters (in)*

*Service ID [hex]* 0x74

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

RTE\_E\_COM\_STOPPED - the RTE could not perform the operation because the COM service is currently not available

RTE\_E\_SEG\_FAULT - a segmentation violation is detected in the handed over parameters to the RTE API. No transmission is

RTE\_E\_OK - data passed to communication service successfully The byte 1 is the status of runtime Protects done within E2E

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_INTERR - An internal error has occurred in E2EPW\_ Write (e.g. error detected by program flow monitoring, violated

E2EPW\_E\_REDUNDANCY - The control fields computed by Write1 and Write2 are not equal, i.e. status of voting between

E2E\_E\_OK - Function E2EPW\_Write completed successfully The byte 2 is the return value of E2E\_PXXProtect function: E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_OK - Function E2E\_PXXProtect completed successfully The byte 3 is a placeholder for future use and takes the following

(inter ECU communication only)

Protection Wrapper function:

invariant or postcondition)

Write1 and Write2 failed

E2E\_PXXProtect is a NULL pointer

violated invariant or postcondition)

semantic. It protects data with E2E Library function E2E\_PXXProtect, compares the computed control fields with the ones computed by Write1, and then it calls the corresponding RTE\_Write

E2E\_E\_OK - default case

E2E\_PXXProtect is erroneous, e.g. out of range E2E\_E\_INTERR - An internal error has occurred in E2E\_ PXXProtect (e.g. error detected by program flow monitoring,

E2EPW\_Write is a NULL pointer

E2EPW\_Write is erroneous, e.g. out of range

4 *Return value* uint32 The byte 0 (lowest byte) is the status of Rte\_Write function:

executed

values:

• If this communication is inter-ECU and the Data element is not an opaque uint8 byte array, then serialize the data element into the layout identical to the one of

192 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Description* Initiates a safe explicit sender-receiver transmission of a safety-related data element with data

function. *Available via* E2EPW\_<SWC-Type-short name>.h

the corresponding area in I-PDU

• Invoke Rte\_Write\_<p>\_<o>() .

• Invoke E2E Library function E2E\_PXXProtect()

<span id="page-191-0"></span>**[UC\_E2E\_00264]** dThe function E2EPW\_Write2\_<p>\_<o>() shall:

• Execute voting on control fields between Write1 and Write2

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

See also [Figure](#page-206-0) [B.19.](#page-206-0)

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant

E2E\_E\_OK - Function completed successfully

E2E\_E\_OK - Function completed successfully

**B.1.7.2.3 E2EPW\_WriteInit1\_<p>\_<o>**

*Service Name* E2EPW\_WriteInit1\_<p>\_<o>

)

*Available via* E2EPW\_<SWC-Type-short name>.h

*Syntax* uint8 E2EPW\_WriteInit1\_<p>\_<o> (

Rte\_Instance <instance>

*Return value* uint8 The byte 0 is the status of runtime checks:

*Parameters (in)* <instance> SW-C instance. This parameter is not used (it is ignored).

or postcondition)

*Description* The function reinitializes the corresponding data structure after a detected error or at startup.

<span id="page-192-2"></span>**[SWS\_E2E\_00322]** dThe function E2EPW\_WriteInit1\_<p>\_<o> shall initialize the E2E\_PXXProtectStateType\_<p>\_<o> related to redundant channel 1 with the following

<span id="page-192-0"></span>**[SWS\_E2E\_00318]** d

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-192-1"></span>**[SWS\_E2E\_00319]** d

*Service ID [hex]* 0x18

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

Counter = 0.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

**B.1.7.2.4 E2EPW\_WriteInit2\_<p>\_<o>**

*Service Name* E2EPW\_WriteInit2\_<p>\_<o>

)

*Syntax* uint8 E2EPW\_WriteInit2\_<p>\_<o> (

Rte\_Instance <instance>

*Return value* uint8 The byte 0 is the status of runtime checks:

*Parameters (in)* <instance> SW-C instance. This parameter is not used (it is ignored).

or postcondition)

5

193 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

values:

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

Rte\_Read function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as

OUT. parameter <data> must remain valid until the function call

RTE\_E\_UNCONNECTED - Indicates that the receiver port is not

RTE\_E\_MAX\_AGE\_EXCEEDED - data element outdated RTE\_E\_NEVER\_RECEIVED - No data received since system

The byte 1 is the status of runtime checks done within E2E

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_INTERR - An internal error has occurred in E2EPW\_ Read (e.g. error detected by program flow monitoring, violated

E2EPW\_E\_DESERIALIZATION - extension/expansion error(s) occurred. It is the status if bit extension (conversion of shortened I-PDU representation into data elements) is correct. For example, if 12 bits from I-PDU are expanded into 16-bit uint, then the top 5

in the corresponding Rte\_Read function.

RTE\_E\_INVALID - data element invalid

RTE\_E\_OK - data read successfully

Protection Wrapper function:

invariant or postcondition)

E2EPW\_Read is a NULL pointer

E2EPW\_Read is erroneous, e.g. out of range

start or partition restart

4 *Description* The function reinitializes the corresponding data structure after a detected error or at startup.

<span id="page-193-0"></span>**[SWS\_E2E\_00323]** dThe function E2EPW\_WriteInit2\_<p>\_<o> shall initialize the E2E\_PXXProtectStateType\_<p>\_<o> related to redundant channel 2 with the following

*Parameters (in)* <instance> SW-C instance. This parameter is passed to the corresponding

*Parameters (out)* <data> Parameter to pass back the received data. The pointer to the

returns. *Return value* uint32 The byte 0 (lowest byte) is the status of Rte\_Read function:

connected.

5

194 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

*Available via* E2EPW\_<SWC-Type-short name>.h

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-193-1"></span>**[UC\_E2E\_00265]** d

*Service ID [hex]* 0x75

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

Counter = 0.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

**B.1.7.2.5 E2EPW\_Read1\_<p>\_<o>**

*Service Name* E2EPW\_Read1\_<p>\_<o>

)

*Syntax* uint32 E2EPW\_Read1\_<p>\_<o> (

- <data>

Rte\_Instance <instance>,

values:

4

E2E\_E\_OK - Function E2EPW\_Read completed successfully The byte 2 is the return value of E2E\_PXXCheck function: E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_OK - Function E2E\_PXXCheck completed successfully

The byte 3 is the value of E2E\_PXXCheckStatusType Enumeration, representing the result of the verification of the Data in E2E Profile XX, determined by the Check function. E2EPW\_STATUS\_NONEWDATA - Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. E2EPW\_STATUS\_WRONGCRC - Error: The data has been received according to communication medium, but the CRC or Data or part of Data is incorrect/corrupted. This may be caused

4

reception.

*Description* Performs a safe explicit read on a sender-receiver safety-related communication data element

195 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

received data with E2E\_PXXCheck.

<span id="page-194-0"></span>**[UC\_E2E\_00266]** dThe function E2EPW\_Read1\_<p>\_<o>() shall:

*Available via* E2EPW\_<SWC-Type-short name>.h

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

configured tolerance range.

last correct/initial reception

with data semantics. The function calls the corresponding function RTE\_Read, and then checks

most 4 bits shall be 0.

E2E\_PXXCheck is a NULL pointer

violated invariant or postcondition)

E2E\_PXXCheck is erroneous, e.g. out of range E2E\_E\_INTERR - An internal error has occurred in E2E\_ PXXCheck (e.g. error detected by program flow monitoring,

by corruption, insertion or by addressing faults.

E2EPW\_STATUS\_INITIAL - Error: The new data has been received according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be verified yet. E2EPW\_STATUS\_REPEATED - Error: The new data has been received according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. E2EPW\_STATUS\_OK - OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data has been lost since the last correct data

E2EPW\_STATUS\_OKSOMELOST - OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < Delta Counter = MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the

E2EPW\_STATUS\_WRONGSEQUENCE - Error: The new data has been received according to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many Data in the sequence have been probably lost since the

E2EPW\_STATUS\_SYNC - NOT VALID: The new data has been received after detection of an unexpected behaviour of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the counter is not finalized yet.

• If this communication is inter-ECU and the Data element is not an opaque uint8 byte array, then serialize the data element into the layout identical to the one of

<instance> SW-C instance. This parameter is passed to the corresponding

<data> The received data to be checked. The parameter is IN, because

the function call returns.

Read is not invoked)

Protection Wrapper function:

invariant or postcondition)

most 4 bits shall be 0.

5

196 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2EPW\_Read is a NULL pointer

E2EPW\_Read is erroneous, e.g. out of range

*Return value* uint32 The byte 0 (lowest byte) equal to RTE\_E\_OK (because Rte\_

in the corresponding Rte\_Read function.

Rte\_Read function, and apart from that the parameter is unused by E2E Protection Wrapper. This means that the wrapper ignores the instance of SW-C. The name and data type are the same as

this function re-performs the checks on the already received data (by E2EPW\_Read1\_<p>\_<o>). Nothing is changed in <data>. The pointer to the IN parameter <data> must remain valid until

The byte 1 is the status of runtime checks done within E2E

E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_INTERR - An internal error has occurred in E2EPW\_ Read (e.g. error detected by program flow monitoring, violated

E2EPW\_E\_DESERIALIZATION - extension/expansion error(s) occurred. It is the status if bit extension (conversion of shortened I-PDU representation into data elements) is correct. For example, if 12 bits from I-PDU are expanded into 16-bit uint, then the top

E2E\_E\_OK - Function E2EPW\_Read completed successfully 5

• Invoke Rte\_Read\_<p>\_<o>()

• Do the deserialization check.

**B.1.7.2.6 E2EPW\_Read2\_<p>\_<o>**

*Service Name* E2EPW\_Read2\_<p>\_<o>

)

*Syntax* uint32 E2EPW\_Read2\_<p>\_<o> (

- <data>

Rte\_Instance <instance>,

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

See also [Figure](#page-202-0) [B.15.](#page-202-0)

<span id="page-195-0"></span>**[UC\_E2E\_00267]** d

*Parameters (in)*

*Service ID [hex]* 0x76

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

the corresponding area in I-PDU.

• Invoke E2E Library function E2E\_PXXCheck()

4 The byte 2 is the return value of E2E\_PXXCheck function: E2E\_E\_INPUTERR\_NULL - At least one pointer parameter of

E2E\_E\_INPUTERR\_WRONG - At least one input parameter of

E2E\_E\_OK - Function E2E\_PXXCheck completed successfully

The byte 3 is the value of E2E\_PXXCheckStatusType Enumeration, representing the result of the verification of the Data in E2E Profile XX, determined by the Check function. E2EPW\_STATUS\_NONEWDATA - Error: the Check function has been invoked but no new Data is not available since the last call, according to communication medium (e.g. RTE, COM). As a result, no E2E checks of Data have been consequently executed. E2EPW\_STATUS\_WRONGCRC - Error: The data has been received according to communication medium, but the CRC or Data or part of Data is incorrect/corrupted. This may be caused

4

reception.

*Description* The function re-checks the data received with corresponding function Read1 by means of

197 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

execution of E2E\_PXXCheck.

<span id="page-196-0"></span>**[UC\_E2E\_00268]** dThe function E2EPW\_Read2\_<p>\_<o>() shall:

*Available via* E2EPW\_<SWC-Type-short name>.h

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

configured tolerance range.

last correct/initial reception

E2E\_PXXCheck is a NULL pointer

violated invariant or postcondition)

E2E\_PXXCheck is erroneous, e.g. out of range E2E\_E\_INTERR - An internal error has occurred in E2E\_ PXXCheck (e.g. error detected by program flow monitoring,

by corruption, insertion or by addressing faults.

E2EPW\_STATUS\_INITIAL - Error: The new data has been received according to communication medium, the CRC is correct, but this is the first Data since the receiver's initialization or reinitialization, so the Counter cannot be verified yet. E2EPW\_STATUS\_REPEATED - Error: The new data has been received according to communication medium, the CRC is correct, but the Counter is identical to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. E2EPW\_STATUS\_OK - OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by 1 with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that no Data has been lost since the last correct data

E2EPW\_STATUS\_OKSOMELOST - OK: The new data has been received according to communication medium, the CRC is correct, the Counter is incremented by DeltaCounter (1 < Delta Counter = MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that some Data in the sequence have been probably lost since the last correct/initial reception, but this is within the

E2EPW\_STATUS\_WRONGSEQUENCE - Error: The new data has been received according to communication medium, the CRC is correct, but the Counter Delta is too big (DeltaCounter > MaxDeltaCounter) with respect to the most recent Data received with Status \_INITIAL, \_OK, or \_OKSOMELOST. This means that too many Data in the sequence have been probably lost since the

E2EPW\_STATUS\_SYNC - NOT VALID: The new data has been received after detection of an unexpected behaviour of counter. The data has a correct CRC and a counter within the expected range with respect to the most recent Data received, but the determined continuity check for the counter is not finalized yet.

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant

E2E\_E\_OK - Function completed successfully

• If this communication is inter-ECU and the Data element is not an opaque uint8 byte array, then serialize the data element into the layout identical to the one of

the corresponding area in I-PDU.

• Do the deserialization check.

**B.1.7.2.7 E2EPW\_ReadInit1\_<p>\_<o>**

*Service Name* E2EPW\_ReadInit1\_<p>\_<o>

)

*Available via* E2EPW\_<SWC-Type-short name>.h

*Syntax* uint8 E2EPW\_ReadInit1\_<p>\_<o> (

Rte\_Instance <instance>

*Return value* uint8 The byte 0 is the status of runtime checks:

*Parameters (in)* <instance> SW-C instance. This parameter is not used (it is ignored).

or postcondition)

*Description* The function reinitializes the corresponding data structure after a detected error or at startup.

<span id="page-197-1"></span>**[SWS\_E2E\_00324]** dThe function E2EPW\_ReadInit1\_<p>\_<o> shall initialize the E2E\_PXXCheckStateType\_<p>\_<o> related to redundant channel 1 with the follow-

198 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

See also [Figure](#page-203-0) [B.16.](#page-203-0)

<span id="page-197-0"></span>**[SWS\_E2E\_00320]** d

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

LastValidCounter = 0

MaxDeltaCounter = 0

WaitForFirstData = TRUE

NewDataAvailable = FALSE

Status = E2E\_PXXSTATUS\_NONEWDATA

NoNewOrRepeatedDataCounter = 0

ing values:

LostData = 0

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

• Invoke E2E Library function E2E\_PXXCheck()

E2E\_E\_INTERR - An internal error has occurred in the function (e.g. error detected by program flow monitoring, violated invariant

E2E\_E\_OK - Function completed successfully

SyncCounter = 0.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-198-0"></span>**[SWS\_E2E\_00321]** d

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None

c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

LastValidCounter = 0

MaxDeltaCounter = 0

WaitForFirstData = TRUE

NewDataAvailable = FALSE

Status = E2E\_PXXSTATUS\_NONEWDATA

NoNewOrRepeatedDataCounter = 0

SyncCounter = 0.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

ing values:

LostData = 0

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**B.1.7.2.8 E2EPW\_ReadInit2\_<p>\_<o>**

*Service Name* E2EPW\_ReadInit2\_<p>\_<o>

)

*Available via* E2EPW\_<SWC-Type-short name>.h

*Syntax* uint8 E2EPW\_ReadInit2\_<p>\_<o> (

Rte\_Instance <instance>

*Return value* uint8 The byte 0 is the status of runtime checks:

*Parameters (in)* <instance> SW-C instance. This parameter is not used (it is ignored).

or postcondition)

*Description* The function reinitializes the corresponding data structure after a detected error or at startup.

<span id="page-198-1"></span>**[SWS\_E2E\_00325]** dThe function E2EPW\_ReadInit2\_<p>\_<o> shall initialize the E2E\_PXXCheckStateType\_<p>\_<o> related to redundant channel 2 with the follow-

199 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Sender E2E CRC Library

" -

 - -

/ -

-

- 1 -

- - -

  
-

0-

- . 

write CRC to Data

update State->Counter

Invoke CRC Library multiple times to calculate CRC of Data and DataID: crc

write State->Counter to Data

+ +
) - 

 ,

 + 

 - -

+ + -- . 2
-

+

 - -

 -

+ + (0  -

 -  -

+ +  -

 

 - .

! \* , 

+ + 

> --

<span id="page-199-0"></span>**B.1.8 E2EPW Routines Diagrams**

 

-

-

 

 +- --

 

- - -

-

--2 00 0 )

-

-

-

--

 - - - - 

 -

 -

 -

 6 " - -- 

( -

 0# - - 

8 \$ "  \*

 : \$ " -

 

Evaluate E2EPW\_Write\_Status and handle errors

ret

7

 3 " -

 \$% 44 
- - - 

 \$ 1 - 

> + - - -

1 -- 

 

 

E2EPW\_Write\_<p>\_<o>(&AppDataEl)

-

-- -

- 

retRteWrite

**Figure B.12: E2EPW\_Write sequence diagram**

200 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

 5 \$ 0, -

 

E2E\_PXXProtect(&Config, &State, &Data)

 --

Serialize data element to I-PDU replica array(&AppDataEl, &Data)

retE2EProtect

Write protection information back to data element.

[retE2EProtect is E\_OK]:RTE\_Write\_<p>\_<o>(&AppDataEl)

retE2EProtect and retRteWrite are written to ret

+ -

 

-

- - - 

 

-

 -

-

-

 -- 

-

\$ " -

\*%" -

-

-

9 -

 \$% ! 
-

 -%" -()

-

-

 

> -

> > -()

 " \*  

 -

 - -

  -

-

 - 

 ! " #

> %&'%&
> '() -

%&'%&
'()

 - -

  - - 

 

<span id="page-199-1"></span>**B.1.8.1 Sequence Diagrams - Read and Write**

Sender SWC

AppDataEl.accel = 1

AppDataEl.speed = 250

Sender SWC application Sender SWC RTE E2E Library

Protection Wrapper

Interface

Receiver E2E CRC Library

Rte\_Read\_<port>\_<data>(&DataEl)

Serialize data element to I-PDU replica array(&AppDataEl, &Data)

State->NewDataAvailable = (retRteRead == RTE\_E\_OK) ? TRUE : FALSE

Receiver E2E

E2EPW\_Read\_<p>\_<o>(&dataEl)

 

 -

 - -

5( -

4-

00 \$%

 - -
-

! -

-

-

 

-

- 

& '  '-

-

 -

 (

(

-

-

--

)

1 ( -

ret

<span id="page-200-0"></span>Check return value

'\*-

 

**Figure B.13: E2EPW\_Read sequence diagram**

201 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

 -

-

 

!!"#!"#\$% 
-

 !!"#!"#\$%  -


 - --

-

-

,-

-

-

8-

 

 - -

2 34'-

.  -

+ \* -

6 (7 -

'. --

/ !

Receiver SWC application Receiver SWC E2E Library

Protection Wrapper

RTE Interface

retRteRead

retE2ECheck

Verify that deserialization by COM was correctly done (sign extension/value ranges): bool

ret = combination of (return) values Rte\_Read\_<p>\_<o> (..), E2E\_PXXCheck (..), State->Status, deserialization valid

Protection Library AUTOSAR CP R22-11

update State

Invoke CRC Library multiple times to calculate CRC of Data and DataID: crc Check CRC, Counter, NewDataAvailable

E2E\_PXXCheck(&Config, &State, &Data)

<span id="page-201-0"></span>**B.1.8.2 Activity Diagrams - E2EPW Read, Read1 and Read2**

retRteRead = RTE\_E\_OK; plausibilityChecks = E2E\_E\_OK; retE2ECheck = E2E\_E\_OK;

[TRUE] [FALSE]

E2EPW\_Read\_<p>\_<o> (AppDataEl)

WriteVariable

AppDataEl == NULL

State->NewDataAvailable = TRUE

WriteVariable

plausibilityChecks = E2E\_E\_INPUTERR\_NULL

WriteVariable

rteRead = Rte\_Read\_<p>\_<o> (AppDataEl) (::)

> Check deserialization of AppDataEl

[TRUE]

[TRUE]

retRteRead == RTE\_E\_OK

WriteVariable

[FALSE]

Deserialization invalid?

[FALSE]

State->NewDataAvailable = FALSE

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

> retE2ECheck = E2E\_PXXCheck (Config, State, Data) (::)

<span id="page-201-1"></span>return ret

**Figure B.14: E2EPW\_Read activity diagram**

202 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

ret = ( (retRteRead) | (retE2ECheck<<8) | (plausibilityChecks<<16) | (State->Status<<24) )

WriteVariable

plausibilityChecks = E2EPW\_E\_DESERIALIZATION

WriteVariable

retRteRead == RTE\_E\_OK

WriteVariable

[FALSE]

Deserialization invalid?

[FALSE]

State->NewDataAvailable = FALSE

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

> retE2ECheck = E2E\_PXXCheck (Config1, State1, Data) (::)

AppDataEl == NULL

[FALSE]

State->NewDataAvailable = TRUE

WriteVariable

plausibilityChecks = E2E\_E\_INPUTERR\_NULL

WriteVariable

rteRead = Rte\_Read\_<p>\_<o> (AppDataEl) (::)

[TRUE]

[TRUE]

Check deserialization of AppDataEl

<span id="page-202-0"></span>return ret

**Figure B.15: E2EPW\_Read1 activity diagram**

203 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

ret = ( (retRteRead) | (retE2ECheck<<8) | (plausibilityChecks<<16) | (State1->Status<<24) )

WriteVariable

plausibilityChecks = E2EPW\_E\_DESERIALIZATION

WriteVariable

E2EPW\_Read1\_<p>\_<o> (AppDataEl)

retRteRead = RTE\_E\_OK; plausibilityChecks = E2E\_E\_OK; retE2ECheck = E2E\_E\_OK;

WriteVariable

[TRUE]

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

> retE2ECheck = E2E\_PXXCheck (Config2, State2, Data) (::)

AppDataEl == NULL

[FALSE]

Check deserialization of AppDataEl

State2->NewDataAvailable = TRUE

WriteVariable

[TRUE]

Deserialization invalid?

[FALSE]

<span id="page-203-0"></span>return ret

**Figure B.16: E2EPW\_Read2 activity diagram**

204 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

ret = ( (retRteRead) | (retE2ECheck<<8) | (plausibilityChecks<<16) | (State2->Status<<24) )

WriteVariable

plausibilityChecks = E2EPW\_E\_DESERIALIZATION

WriteVariable

plausibilityChecks = E2E\_E\_INPUTERR\_NULL

WriteVariable

E2EPW\_Read2\_<p>\_<o> (AppDataEl)

retRteRead = RTE\_E\_OK; plausibilityChecks = E2E\_E\_OK; retE2ECheck = E2E\_E\_OK;

WriteVariable

[TRUE]

<span id="page-204-0"></span>**B.1.8.3 Activity Diagrams - E2EPW Write, Write1 and Write2**

WriteVariable

[TRUE]

plausibilityChecks = E2E\_E\_INPUTERR\_NULL

WriteVariable

E2EPW\_Write\_<p>\_<o> (AppDataEl)

retRteWrite = RTE\_E\_OK; retE2EProtect = E2E\_E\_OK; plausibilityChecks = E2E\_E\_OK;

> ret = retRteWrite | (retE2EProtect<<8) | (plausibilityChecks<<16)

> > <span id="page-204-1"></span>return ret

**Figure B.17: E2EPW\_Write activity diagram**

205 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

WriteVariable

AppDataEl == NULL

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

[FALSE]

retE2EProtect = E2E\_PXXProtect (Config, State, Data) (::)

> Write back CRC and Counter from Data to AppDataEl

[FALSE]

[TRUE]

retE2EProtect == E2E\_E\_OK

retRteWrite = Rte\_Write\_<p>\_<o> (AppDataEl) (::)

E2EPW\_Write1\_<p>\_<o> (AppDataEl)

retRteWrite = RTE\_E\_OK; retE2EProtect = E2E\_E\_OK; plausibilityChecks = E2E\_E\_OK;

ret = retRteWrite | (retE2EProtect<<8) | (plausibilityChecks<<16)

<span id="page-205-0"></span>return ret

**Figure B.18: E2EPW\_Write1 activity diagram**

206 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

WriteVariable

AppDataEl == NULL

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

[FALSE]

retE2EProtect = E2E\_PXXProtect (Config1, State1, Data) (::)

[FALSE]

Write back CRC and Counter from Data to AppDataEl

[TRUE]

retE2EProtect == E2E\_E\_OK

WriteVariable

[TRUE]

plausibilityChecks = E2E\_E\_INPUTERR\_NULL

WriteVariable

retRteWrite = Rte\_Write\_<p>\_<o> (AppDataEl) (::)

Crc and Counter value in Data equal CRC and Counter value in data element

retE2EProtect == E2E\_E\_OK

E2EPW\_Write2\_<p>\_<o>

WriteVariable

[TRUE]

retRteWrite = RTE\_E\_OK; retE2EProtect = E2E\_E\_OK; plausibilityChecks = E2E\_E\_OK;

ret = retRteWrite | (retE2EProtect<<8) | (plausibilityChecks<<16)

<span id="page-206-0"></span>return ret

WriteVariable

AppDataEl == NULL

plausibilitychecks = E2EPW\_E\_REDUNDANCY

**Figure B.19: E2EPW\_Write2 activity diagram**

207 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

[FALSE]

SerializeAppDataEl to IPDU representation Data if AppDataEl is complex data element; else it is a byte array, copy it to Data.

[FALSE]

retE2EProtect = E2E\_PXXProtect (Config2, State2, Data) (::)

[TRUE]

[TRUE] [FALSE]

(AppDataEl)

plausibilityChecks = E2E\_E\_INPUTERR\_NULL

WriteVariable

To enable proper memory mapping by the AUTOSAR memmap methodology and to enable the use of init functions, function-static and function-constant variables cannot be used and must be defined on module level. To avoid name clashes,

• For functions E2EPW\_Write\_<p>\_<o> and E2EPW\_Read\_<p>\_<o>: with suffix "\_<p>\_<o>" (e.g. variable\_<p>\_<o>

• For functions E2EPW\_Write1\_<p>\_<o> and E2EPW\_Read1\_<p>\_<o>: with suffix "1\_<p>\_<o>" (e.g. variable

• For functions E2EPW\_Write2\_<p>\_<o> and E2EPW\_Read2\_<p>\_<o>: with suffix "2\_<p>\_<o>" (e.g. variable

The below code example illustrates the possible implementation of E2E Protection

Note: The below code is only pseudocode to provide a better understanding of the intention of the functionality and does not claim to be correct or to be a reference

The code example shows the single channel and redundant wrapper. The single channel wrapper is the simplest way to keep the application logic of SW-C independent from data protection, where the wrapper to protect the data on behalf of theapplication.

The redundant wrapper requires that it is invoked twice by application, but it has the

**–** For each Rte\_Write\* function, there are corresponding E2EPW\_Write1\* and

**–** For each Rte\_Read\* function, there are corresponding E2EPW\_Read1\* and

**–** The functions E2EPW\_Write1\* and E2EPW\_Write2\* on the sender side and E2EPW\_Read1\* and E2EPW\_Write2\* are executed one after each other.

**–** All data used by the redundant wrapper, apart from application data element,

**–** The application data element is instantiated by Rte one time only. To mitigate faults, is written/read by application at each call of E2EPW\_Write1, E2EPW\_

208 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

wrapper. The example shows Profile 1, but this is applicable also for Profile 2.

<span id="page-207-0"></span>**B.1.9 Code Example**

instead of variable)

\_<p>\_<o> instead of variable)

\_<p>\_<o> instead of variable)

In the code example, the suffix is formatted like this: \_<p>\_<o> This is to emphasize that <p> and <o> are placeholders.

Important:

they shall be suffixed. The suffixes used shall be:

implementation.

following additional features:

• Code redundancy:

• Time diversity:

• Data redundancy:

is redundant

E2EPW\_Write2\* functions

E2EPW\_Read2\* functions

Write2, E2EPW\_Read1, E2EPW\_Read2.

There are no configuration options in AUTOSAR templates to select which wrapper shall be generated. Either redundant or single channel functions should be generated (generating both single channel and redundant wrapper calls for the same SW-Cs would signify generation of dead code). The choice which wrapper is generated may be a global option in the wrapper generator. Alternatively, a wrapper may be able to

On the sender side, the two functions Write1 and Write2 compute (create) the values for the control fields (which are CRC and counter for Profiles 1 and 2). Because two different outputs (one from Write1 and one from Write2) are generated, they are

On the receiver side however, there is no creation of control fields. Instead, they are double-checked (once by Read1 and once by Read2). Therefore, it is checked if both Read1 and Read2 functions agree on the check results (e.g. if both Read1 and Read2 report that the CRC is correct). This voting is done by comparing byte 2 of return values

**B.1.9.2.1 Sender- E2EPW\_WriteInit, E2EPW\_WriteInit1 and E2EPW\_WriteInit2**

E2EPW\_WriteInit\_<p>\_<o>(),E2EPW\_WriteInit1\_<p>\_<o>()and E2EPW\_Write Init2\_<p>\_<o>() as well as definition of the module-static configuration and state data structures.<DataLength / 8> is the dataLength configuration value divided by 8 (to represent the length in bytes). The example configuration values are random, but valid

209 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

of Read1 and Read2 (and is executed by application (no by the wrapper).

This chapter presents an example implementation of functions

static const E2E\_P01ConfigType Config\_<p>\_<o> =

static E2E\_P01ProtectStateType State\_<p>\_<o> =

12, /\* DataIDNibbleOffset \*/ E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/

> 1, /\* MaxDeltaCounterInit \*/ 3, /\* MaxNoNewOrRepeatedData \*/

/\* byte array for call of E2Elib \*/

2, /\* SyncCounterInit \*/

generated either single-channel or redundant wrapper only.

compared by Write2 before sending them through RTE.

<span id="page-208-1"></span>**B.1.9.2 Code Example - Sender SW-C**

{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/

64, /\* DataLength \*/

{ 0 /\* Counter \*/

};

};

values.

<span id="page-208-0"></span>**B.1.9.1 Write/Read symmetry**

static uint8 Data\_<p>\_<o>[<DataLength / 8>];

static const E2E\_P01ConfigType Config1\_<p>\_<o> =

static E2E\_P01ProtectStateType State1\_<p>\_<o> =

static const E2E\_P01ConfigType Config2\_<p>\_<o> =

static E2E\_P01ProtectStateType State2\_<p>\_<o> =

static uint8 Data\_<p>\_<o>[<DataLength \* 8>];

/\* byte array for call of E2Elib - only one is needed for redundant

Std\_ReturnType E2EPW\_WriteInit1\_<p>\_<o>(Rte\_Instance Instance) {

Std\_ReturnType E2EPW\_WriteInit2\_<p>\_<o>(Rte\_Instance Instance) {

210 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

State\_<p>\_<o>.Counter = 0;

12, /\* DataIDNibbleOffset \*/ E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/

1, /\* MaxDeltaCounterInit \*/ 3, /\* MaxNoNewOrRepeatedData \*/

12, /\* DataIDNibbleOffset \*/ E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/

1, /\* MaxDeltaCounterInit \*/ 3, /\* MaxNoNewOrRepeatedData \*/

2, /\* SyncCounterInit \*/

State1\_<p>\_<o>.Counter = 0;

State2\_<p>\_<o>.Counter = 0;

2, /\* SyncCounterInit \*/

return E2E\_E\_OK;

{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/

64, /\* DataLength \*/

{ 0 /\* Counter \*/

{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/

64, /\* DataLength \*/

{ 0 /\* Counter \*/

return E2E\_E\_OK;

return E2E\_E\_OK;

}

};

};

};

};

}

}

wrapper \*/

For redundant wrapper:

Std\_ReturnType E2EPW\_WriteInit\_<p>\_<o>(Rte\_Instance Instance) {

**B.1.9.2.2 Sender -E2EPW\_Write and E2EPW\_Write1**

Write\_<p>\_<o>() and E2EPW\_Write1\_<p>\_<o>().

tion part, but only by the E2E Protection Wrapper.

static DataType AppDataElVal;

static uint8 AppDataEl[8];

**B.1.9.2.2.1 Generation / Initialization**

opaque uint8 array (Case B).

Case A (complex data type):

typedef struct {

} DataType;

...

Case B (array):

**B.1.9.2.2.2 Step S0**

Case B (array):

Case A (complex data type)

AppDataEl [3] |= 0xF0; AppDataEl [4] = 0xFF;

This chapter presents an example implementation of functions E2EPW\_

Generation/Initialization: RTE generates a complex data element (case A) or an

The RTE Generator generates the complex data element. The complex data element has additional two data elements crc and counter, which are unused by SW-C applica-

E2E profile 1 only \*/

uint8 crc; /\* additional data el, unused by SW-C \*/ uint8 counter; /\* additional data el, unused by SW-C \*/ uint8 dataIDHighByteNibble; /\* for nibble configuration of

uint16 speed; /\* 16-bit, but 12 bits used in I-PDU\*/

AppDataEl->speed = U16\_V\_MAX; /\*16-bit number, 12 bits used \*/ AppDataEl->accel = U8\_G\_EARTH; /\* 8-bit number, 4 bits used \*/

211 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

uint8 accel; /\* 8-bit number, 4 bits used \*/

static DataType \*AppDataEl = &AppDataElVal;

Step S0: Application writes the values in a complex data type:

AppDataEl [1] = (U8\_G\_EARTH & 0x0F) << 4; AppDataEl [2] = (uint8) (U16\_V\_MAX& 0x00FF); AppDataEl [3] = (uint8) (U16\_V\_MAX) >> 8;

The RTE Generator generates an opaque uint8 array.

**B.1.9.2.2.3 Step S1**

**B.1.9.2.2.4 Step S2**

...

}

Case A (complex data type):

if (AppDataEl == NULL) {

Data\_<p>\_<o>[0] = 0;

Step S1: Application calls E2E Protection Wrapper.

The redundant step is identical, apart from "1" suffix:

uint32 wrapperRet = E2EPW\_Write\_<p>\_<o>(Instance, AppDataEl);

uint32 wrapperRet1 = E2EPW\_Write1\_<p>\_<o>(Instance, AppDataEl);

Step S2: The E2E Wrapper (E2EPW\_Write\_<p>\_<o>, E2EPW\_Write1\_<p>\_<o>())

TheE2E Protection Wrapper (E2EPW\_Write\_<p>\_<o>, E2EPW\_Write1\_<p>\_<o>()) serializes the data to the layout identical with the layout of the corresponding signal group in the I-PDU. It fills in unused bits with a predefined pattern, e.g. '1'-s (as defined

Note that there can be several signal groups in an I-PDU, each protected or not with E2E by means of the wrapper. This means that the Data\_<p>\_<o> array contains the

/\* Data has the same layout as serialized signal group in I-PDU.

212 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Initialize all bytes of Data[] with the unused bit pattern (called

checks for wrong parameters from SW-C and it creates a data copy:

in unusedBitPattern of ISignalIPdu; To get '1'-s, unusedBitPattern is 0xFF).

representation of only one signal group mapped to the I-PDU. Std\_ReturnType plausibilityChecks = E2E\_E\_OK;

/\* example of possible plausibility checks \*/

return (E2E\_E\_INPUTERR\_NULL<< 8);

unusedBitPattern in system template. \*/

/\* in accel, only 4 bits are used, they go

/\* in speed, only 8+4 bits are used. low byte of speed goes to Data[2].\*/

To high nibble of Data[1], next to Counter. \*/ Data\_<p>\_<o>[1] = (AppDataEl->accel & 0x0F) << 4;

Data\_<p>\_<o>[2] = (AppDataEl->speed & 0x00FF);

/\* low nibble of high byte goes to Data[3] \*/

Data\_<p>\_<o>[3] = (AppDataEl->speed & 0x0F00) >> 8;

/\* single channel - Write \*/

/\* redundant - Write1 \*/

/\* high nibble of high byte of Data[3] is unused, so it is set with 1s

/\* Data[4] is unused but transmitted, so it is explicitly set

**Figure B.20: Mapping of Data elements into I-PDU**

TheE2E Protection Wrapper (E2EPW\_Write\_<p>\_<o>, E2EPW\_Write1\_<p>\_<o>())

Step S3: E2E Protection Wrapper (E2EPW\_Write\_<p>\_<o>, E2EPW\_

Std\_ReturnType retE2EProtect = E2E\_P01Protect(&Config1\_<p>\_<o>, &

213 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Std\_ReturnType retE2EProtect = E2E\_P01Protect(&Config\_<p>\_<o>, &State\_<

on each unused bit \*/ Data\_<p>\_<o>[3] |= 0xF0;

Data\_<p>\_<o>[4] = 0xFF;

The above example is illustrated by the figure below:

simply casts the data element to the array and copies it:

if (AppDataEl == NULL) {

Std\_ReturnType plausibilityChecks = E2E\_E\_OK;

/\* example of possible plausibility checks \*/

Write1\_<p>\_<o>()) calls the E2E library to protect the data element.

return (E2E\_E\_INPUTERR\_NULL<< 8);

memcpy(Data\_<p>\_<o>,AppDataEl, 8);

/\* single channel - Write \*/

p>\_<o>, Data\_<p>\_<o>);

/\* redundant - Write1 \*/

The redundant step is identical, apart from "1" suffix:

State1\_<p>\_<o>, Data\_<p>\_<o>);

to 0xFF\*/

Case B (array):

...

}

**B.1.9.2.2.5 Step S3**

**B.1.9.2.2.6 Step S4**

**B.1.9.2.2.7 Step S5**

\*/

Case B (array):

CRC \*/

Case A (complex data type):

Step S5: E2E executes protection, updates State and AppDataEl.

Write1\_<p>\_<o>()) copies back the control fields to AppDataEl.

This is illustrated by [Figure](#page-213-0) [B.22](#page-213-0) he Figure 12-22:

**Figure B.21: Step 4**

Step S5: The E2E Protection Wrapper (E2EPW\_Write\_<p>\_<o>, E2EPW\_

AppDataEl->counter = Data\_<p>\_<o>[1]&0x0F; /\* Copy counter from byte 1

<span id="page-213-0"></span>**Figure B.22: Copy back of CRC and alive from I-PDU copy to data element**

AppDataEl[1] = (AppDataEl[1]&0xF0) | (Data\_<p>\_<o>[1]&0x0F); /\* Copy

214 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

AppDataEl[0] = Data\_<p>\_<o>[0]; /\* Copy CRC from byte 0 \*/

AppDataEl->crc = Data\_<p>\_<o>[0]; /\* Copy CRC from byte 0 \*/

Step S6: Single channel Wrapper (E2EPW\_Write\_<p>\_<o>) calls RTE function to

Std\_ReturnType retRteWrite = Rte\_Write\_<p>\_<o>(Instance, AppDataEl);

Redundant wrapper (E2EPW\_Write\_<p>\_<o>) in step S7 does not call Rte\_

return ((retRteWrite) | (retE2EProtect<<16) | (plausibilityChecks<<8));

Step S8: Caller SW-C checks the return value of the wrapper and handles errors, if

This chapter presents an example implementation of function E2EPW\_

Step S10-S19 are only for the redundant scenario. The step S10 is just the repetition of S0 on the same values. The application rewrites the data in AppDataEl. The values must be identical to the values written in step S0, otherwise the voting in step S17 will fail. This redundant write is to prevent some faults related to AppDataEl (e.g. corruption

215 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

send the data element and returns the extended status to SW-C.

Step S7: The E2E Wrapper creates the return value and returns.

if(wrapperRet != 0) swc\_error\_handler(wrapperRet);

if(wrapperRet1 != 0) swc\_error\_handler(wrapperRet1);

Step S10: Application writes the values in a complex data type.

from outside, random memory fault on that area)

**B.1.9.2.2.8 Step S6**

Write\_<p>\_<o>() function.

**B.1.9.2.2.9 Step S7**

**B.1.9.2.2.10 Step S8**

Write2\_<p>\_<o>().

**B.1.9.2.3.1 Step S10**

/\* Single channel - Write\*/

/\* Redundant - Write1 \*/

Std\_ReturnType retRteWrite = E2E\_E\_OK;

any. This behavior is specific to the application.

/\* single channel - Write \*/

/\* redundant - Write1 \*/

**B.1.9.2.3 Sender - E2EPW\_Write2**

Steps S11-S18 represent the steps of the function E2EPW\_Write2\_<p>\_<o>().

Step S11: Application calls E2E Protection Wrapper for the second time, this time

The step S13 (of function E2EPW\_Write2\_<p>\_<o>()) is 100% identical toStep S2(of

Step S3: E2E Protection Wrapper (E2EPW\_Write2\_<p>\_<o>()) calls the E2E library

The step S14 (of function E2EPW\_Write2\_<p>\_<o>()) is 100% identical to Step S4(of

Contrary to Step S5, there is no copying back of control fields back to AppDataEl in

At this stage, the Wrapper (E2EPW\_Write2\_<p>\_<o>()) has to its disposition the fol-

216 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

**–** crc and counter filled in by E2EPW\_Write1\_<p>\_<o>() based on AppDataEl

• AppDataEl containingdata partly from Step S0 and Step S10:

**–** application data filled in by the SW-C in Step S10

Std\_ReturnType retE2EProtect = E2E\_P01Protect(Config2\_<p>\_<o>, State2\_<

uint32 wrapperRet2 = E2EPW\_Write2\_<p>\_<o>(Instance, AppDataEl);

**B.1.9.2.3.2 Step S11**

**B.1.9.2.3.3 Step S12**

**B.1.9.2.3.4 Step S13**

**B.1.9.2.3.5 Step S14**

to protect the data element.

E2EPW\_Write2\_<p>\_<o>() function.

function E2EPW\_Write1\_<p>\_<o>()).

/\* redundant - Write2 \*/

function E2EPW\_Write1\_<p>\_<o>()).

filled in in step S0.

**B.1.9.2.3.6 Step S15-skipped**

E2EPW\_Write2\_<p>\_<o>().

**B.1.9.2.3.7 Steps S16**

lowing:

p>\_<o>, Data\_<p>\_<o>);

**–** crc and counter filled in by E2EPW\_Write2\_<p>\_<o>(), based on AppData

• The control fields (crc and counter from AppDataEl and from Data) are binary compared by the voter. By this means, the results Write1 and Write2 are voted

• TheAppDataEl at this stage contains the application data filled in step S10, but the control fields are computed on data filled in Step S0. In case of error (difference) that has not been detected by the sender voter, the receiver serves as the second

Only in case of successful voting, the data (application data from second round and

if( (AppDataEl->counter != (Data\_port1\_de1[1] & 0x0F)) || (AppDataEl->

if( ((AppDataEl[1] & 0x0F) != (Data\_port1\_de1[1] & 0x0F)) || (AppDataEl

return ((retRteWrite) | (retE2EProtect<< 16) | (plausibilityChecks<< 8)

217 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

plausibilityChecks = E2EPW\_E\_REDUNDANCY; /\* 0x05 \*/

/\* Write data regardless if redundancy error detected ... \*/

plausibilityChecks= E2EPW\_E\_REDUNDANCY; /\* 0x05 \*/

/\* Write data regardless if redundancy error detected ... \*/

retRteWrite = Rte\_Write\_<p>\_<o>(Instance, AppDataEl);

Step S17: The E2E Wrapper creates the return value and returns.

retRteWrite = Rte\_Write\_<p>\_<o>(Instance, AppDataEl);

• Data containing:

by the sender

voter.

Case A (structure):

Case B (array):

**B.1.9.2.3.8 Step S17**

);

El from Step S10.

There are two safety mechanisms provided:

control fields from first round) is transmitted through RTE.

crc != (Data\_port1\_de1[0] )) )

Std\_ReturnType retRteWrite = E2E\_E\_OK;

[0] != (Data\_port1\_de1[0] )) )

Std\_ReturnType retRteWrite = E2E\_E\_OK;

Step S18: Caller SW-C checks the return value (of function E2EPW\_ Write2\_<p>\_<o>()) and handles errors, if any. It also compares the return values of

**B.1.9.3.1 Receiver - E2EPW\_ReadInit, E2EPW\_ReadInit1 and E2EPW\_ReadInit2**

E2EPW\_Write2\_<p>\_<o>() against return value of E2EPW\_Write1\_<p>\_<o>() .

if(wrapperRet2 != 0) swc\_error\_handler(wrapperRet2);

This chapter presents an example implementation of functions static const E2E\_P01ConfigType Config\_<p>\_<o> =

E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/

static E2E\_P01CheckStateType State\_<p>\_<o> =

E2E\_P01STATUS\_NONEWDATA, /\* Status \*/

0 /\* NoNewOrRepeatedDataCounter \*/

static uint8 Data\_<p>\_<o>[<DataLength / 8>];

State\_<p>\_<o>.Status = E2E\_P01STATUS\_NONEWDATA;

State\_<p>\_<o>.NoNewOrRepeatedDataCounter = 0;

Std\_ReturnType E2EPW\_ReadInit\_<p>\_<o>(Rte\_Instance Instance) {

218 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

/\* byte array for call of E2Elib \*/

State\_<p>\_<o>.LostData = 0;

return E2E\_E\_OK;

For redundant wrapper:

State\_<p>\_<o>.SyncCounter = 0;

State\_<p>\_<o>.LastValidCounter = 0; State\_<p>\_<o>.MaxDeltaCounter = 0; State\_<p>\_<o>.WaitForFirstData = TRUE; State\_<p>\_<o>.NewDataAvailable = FALSE;

12, /\* DataIDNibbleOffset \*/

1, /\* MaxDeltaCounterInit \*/ 3, /\* MaxNoNewOrRepeatedData \*/

2, /\* SyncCounterInit \*/

**B.1.9.2.3.9 Step S18**

<span id="page-217-0"></span>**B.1.9.3 Code Example - Receiver SW-C**

{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/

64, /\* DataLength \*/

{ 0, /\* LastValidCounter \*/ 0, /\* MaxDeltaCounter \*/ TRUE, /\* WaitForFirstData \*/ FALSE, /\* NewDataAvailable \*/

0, /\* LostData \*/

0, /\* SyncCounter \*/

};

};

}

static const E2E\_P01ConfigType Config1\_<p>\_<o> =

static const E2E\_P01ConfigType Config2\_<p>\_<o> =

{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/

64, /\* DataLength \*/

{ 8, /\* CounterOffset \*/ 0, /\* CRCOffset \*/ 0x12, /\* DataID \*/

64, /\* DataLength \*/

};

};

};

};

12, /\* DataIDNibbleOffset \*/

1, /\* MaxDeltaCounterInit \*/ 3, /\* MaxNoNewOrRepeatedData \*/

12, /\* DataIDNibbleOffset \*/

1, /\* MaxDeltaCounterInit \*/ 3, /\* MaxNoNewOrRepeatedData \*/

2, /\* SyncCounterInit \*/

{ 0, /\* LastValidCounter \*/ 0, /\* MaxDeltaCounter \*/ TRUE, /\* WaitForFirstData \*/ FALSE, /\* NewDataAvailable \*/

0, /\* LostData \*/

0, /\* LostData \*/

0, /\* SyncCounter \*/

0, /\* SyncCounter \*/

{ 0, /\* LastValidCounter \*/ 0,/\* MaxDeltaCounter \*/ TRUE, /\* WaitForFirstData \*/ FALSE, /\* NewDataAvailable \*/

2, /\* SyncCounterInit \*/

E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/

E2E\_P01\_DATAID\_BOTH, /\* DataIDMode \*/

static E2E\_P01CheckStateType State1\_<p>\_<o> =

E2E\_P01STATUS\_NONEWDATA, /\* Status \*/

E2E\_P01STATUS\_NONEWDATA, /\* Status \*/

static uint8 Data\_<p>\_<o>[<DataLength \* 8>];

State1\_<p>\_<o>.Status = E2E\_P01STATUS\_NONEWDATA;

State1\_<p>\_<o>.NoNewOrRepeatedDataCounter = 0;

State1\_<p>\_<o>.LastValidCounter = 0; State1\_<p>\_<o>.MaxDeltaCounter = 0; State1\_<p>\_<o>.WaitForFirstData = TRUE; State1\_<p>\_<o>.NewDataAvailable = FALSE;

Std\_ReturnType E2EPW\_ReadInit1\_<p>\_<o>(Rte\_Instance Instance) {

219 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

0 /\* NoNewOrRepeatedDataCounter \*/

/\* byte array for call of E2Elib \*/

State1\_<p>\_<o>.LostData = 0;

State1\_<p>\_<o>.SyncCounter = 0;

static E2E\_P01CheckStateType State2\_<p>\_<o> =

0 /\* NoNewOrRepeatedDataCounter \*/

Std\_ReturnType E2EPW\_ReadInit2\_<p>\_<o>(Rte\_Instance Instance) {

This chapter presents an example implementation of functions E2EPW\_

Generation/Initialization: RTE generates a complex data element (case A) or an

The RTE Generator generates the complex data element for the receiver. The complex data element has additional two data elements crc and counter, which are unused by SW-C application part, but only by the E2E Protection Wrapper. The data element is

> uint8 crc; /\* additional data el, unused by SW-C \*/ uint8 counter; /\* additional data el, unused by SW-C \*/ uint8 dataIDHighByteNibble; /\* for nibble configuration of

uint16 speed; /\* 16-bit, but 12 bits used in I-PDU\*/ uint8 accel; /\* 16-bit, but 12 bits used in I-PDU\*/

220 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

State2\_<p>\_<o>.Status = E2E\_P01STATUS\_NONEWDATA;

State2\_<p>\_<o>.NoNewOrRepeatedDataCounter = 0;

**B.1.9.3.2 Receiver - E2EPW\_Read and E2EPW\_Read1**

State2\_<p>\_<o>.LastValidCounter = 0; State2\_<p>\_<o>.MaxDeltaCounter = 0; State2\_<p>\_<o>.WaitForFirstData = TRUE; State2\_<p>\_<o>.NewDataAvailable = FALSE;

State2\_<p>\_<o>.LostData = 0;

State2\_<p>\_<o>.SyncCounter = 0;

Read\_<p>\_<o>() and E2EPW\_Read1\_<p>\_<o>().

the same on the sender and on the receiver SW-C.

E2E profile 1 only \*/

static DataType AppDataElVal;

static uint8 AppDataEl[8];

static DataType \*AppDataEl = &AppDataElVal;

The RTE Generator generates an opaque uint8 array.

**B.1.9.3.2.1 Generation / Initialization**

opaque uit8 array (Case B).

Case A (complex data type):

typedef struct {

} DataType;

...

Case B (array):

return E2E\_E\_OK;

return E2E\_E\_OK;

}

}

**B.1.9.3.2.2 Step R1**

**B.1.9.3.2.3 Step R2**

**B.1.9.3.2.4 Step R3**

FALSE;

FALSE;

**B.1.9.3.2.5 Step R4**

check the CRC.

/\* redundant \*/

Case A (complex data type):

Data\_<p>\_<o>[0] = 0;

/\* single channel \*/

...

}

/\* single channel - Read \*/

/\* redundant - Read1 \*/

if (AppDataEl == NULL) {

Step R1: Application calls E2E Protection Wrapper to get the data.

uint32 wrapperRet = E2EPW\_Read\_<p>\_<o>(Instance, AppDataEl);

uint32 wrapperRet1 = E2EPW\_Read1\_<p>\_<o>(Instance, AppDataEl);

Step R2: Wrapper (E2EPW\_Read\_<p>\_<o>, E2EPW\_Read1\_<p>\_<o>()) checks the

parameters and then calls RTE functionRte\_Read to receive the data element. Std\_ReturnType plausibilityChecks = E2E\_E\_OK, retRteRead;

retRteRead = Rte\_Read\_<p>\_<o>(Instance, AppDataEl);

Step R3: NewDataAvailable is set if Rte\_Read\_<p>\_<o>() returned without error.

State\_<p>\_<o>.NewDataAvailable = (retRteRead == RTE\_E\_OK) ? TRUE :

State1\_<p>\_<o>.NewDataAvailable = (retRteRead == RTE\_E\_OK) ? TRUE :

Step R4:the E2E Protection Wrapper serializes the data to the layout identical with the one of the corresponding I-PDU. The E2E Protection wrapper needs to do the serialization (I-PDU from the received data), so that E2E Library can compute and

221 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

/\* For storing the same layout as the one of I-PDU \*/

/\* example of possible plausibility checks \*/

return (E2E\_E\_INPUTERR\_NULL);

/\* in accel, only 4 bits are used, they go To high nibble of Data[1],

/\* in speed, only 8+4 bits are used. low byte of speed goes to Data[2].

/\* high nibble of high byte of Data[3] is unused, so it is set with 1s

/\* Data[4] is unused but transmitted, so it is explicitly set to 0xFF\*/

The E2E Protection Wrapper (E2EPW\_Read\_<p>\_<o>, E2EPW\_Read1\_<p>\_<o>())

Step R5: E2E Protection Wrapper calls the E2E library to check the data element.

Std\_ReturnType retE2ECheck = E2E\_P01Check(&Config\_<p>\_<o>, &State\_<p>\_<

Std\_ReturnType retE2ECheck = E2E\_P01Check(&Config1\_<p>\_<o>, &State1\_<p>

222 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Data\_<p>\_<o>[1] = (AppDataEl->accel &0x0F) << 4;

Data\_<p>\_<o>[2] = (AppDataEl->speed & 0x00FF);

/\* low nibble of high byte goes to Data[3] \*/

simply casts the data element to the array and copies it:

/\* Copy from AppDataEl to Data \*/ memcpy(Data\_<p>\_<o>, AppDataEl, 8);

/\* single channel - Read \*/

The redundant step is identical, apart from "1" suffix:

Step R6: E2E computes CRC, and executes the checks.

o>, Data\_<p>\_<o>);

/\* redundant - Read1 \*/

\_<o>, Data\_<p>\_<o>);

Data\_<p>\_<o>[3] = (AppDataEl->speed & 0x0F00) >> 8;

next to Counter. \*/

on each unused bit \*/ Data\_<p>\_<o>[3] |= 0xF0;

Data\_<p>\_<o>[4] = 0xFF;

\*/

**B.1.9.3.2.6 Step R5**

**B.1.9.3.2.7 Step R6**

Case B:

**Figure B.23: b**

Step R7: the E2E Protection Wrapper checks if the deserialization is done correctly

The E2E Protection Wrapper verifies that the bit extensions done by COM are done correctly. This step is needed, because unused most significant bits of primitive data elements are simply cut out (not placed in I-PDUs). On the receiver side, these unused bits shall have a specified value (e.g. they shall be 0 for unsigned numbers). Note that the unused most significant bits of signals are not related to unused bits between

/\* in accel, only 4 bits are used, they go to high nibble of Data[1],

return ( (retRteRead) | (retE2ECheck<<16) | (plausibilityChecks<<8) | (

223 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

/\* in speed, only 8+4 bits are used. tpmost 4 bits shall be 0 \*/

plausibilityChecks = E2EPW\_E\_DESERIALIZATION;

plausibilityChecks = E2EPW\_E\_DESERIALIZATION;

**B.1.9.3.2.8 Step R7**

signals in I-PDUs.

Case B (array):

**B.1.9.3.2.9 Step R8**

/\* single channel \*/

/\* redundant \*/

Case A (complex data type):

next to Counter. \*/

if( (AppDataEl->accel & 0xF0) != 0)

if( (AppDataEl->accel & 0xF000) != 0)

Not present, as there is no bit extension done by COM

Step R8: The E2E wrapper returns to the application.

The redundant step is identical, apart from "1" suffix:

uint32)(State\_<p>\_<o>.Status)<<24 );

plausibilityChecks = E2E\_E\_OK;

return ( (retRteRead) | (retE2ECheck<<16) | (plausibilityChecks<<8) | (

Step R9: Caller SW-C checks the return value and handles errors, if any. This behavior is specific to the application. Then it copies the data from AppDataElto application

Note that the caller may accept some errors on byte 3 (e.g. it may accept if byte 3

(((wrapperRet>>24)&0xFF != E2EPW\_STATUS\_OKSOMELOST) &&

(((wrapperRet1>>24)&0xFF != E2EPW\_STATUS\_OKSOMELOST) &&

(((wrapperRet>>24)&0xFF != E2EPW\_STATUS\_OKSOMELOST) &&

uint16 targetSpeed = (AppDataEl[2]) | (AppDataEl[3]<<8&0x0F);

224 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

((wrapperRet>>24)&0xFF != E2EPW\_STATUS\_OK))

((wrapperRet>>24)&0xFF != E2EPW\_STATUS\_OK))

((wrapperRet1>>24)&0xFF != E2EPW\_STATUS\_OK))

uint32)(State1\_<p>\_<o>.Status)<<24 );

equals to E2E\_PXXSTATUS\_OKSOMELOST).

if( ((wrapperRet )&0xFF != 0) ||

swc\_error\_handler(wrapperRet);

targetSpeed = AppDataEl->speed; targetAccel = AppDataEl->accel;

if( ((wrapperRet1 )&0xFF != 0) ||

swc\_error\_handler(wrapperRet1);

targetSpeed1 = AppDataEl->speed; targetAccel1 = AppDataEl->accel;

if( ((wrapperRet )&0xFF != 0) ||

swc\_error\_handler(wrapperRet);

((wrapperRet>>8 )&0xFF != 0) || ((wrapperRet>>16)&0xFF != 0) ||

/\* single channel \*/

((wrapperRet1>>8 )&0xFF != 0) || ((wrapperRet1>>16)&0xFF != 0) ||

((wrapperRet>>8 )&0xFF != 0) || ((wrapperRet>>16)&0xFF != 0) ||

**B.1.9.3.2.10 Step R9**

buffer and consumes it.

) {

) {

Case B (array):

) {

}

}

}

Case A (complex data type):

/\* redundant \*/

/\* single channel \*/

uint8 targetAccel = AppDataEl[1] >> 4

((wrapperRet1>>8 )&0xFF != 0) || ((wrapperRet1>>16)&0xFF != 0) ||

uint8 targetAccel1 = AppDataEl[1] >> 4;

(((wrapperRet1>>24)&0xFF != E2EPW\_STATUS\_OKSOMELOST) &&

uint16 targetSpeed1 = (AppDataEl[2]) | (AppDataEl[3]<<8&0x0F);

This chapter presents an example implementation of function E2EPW\_

uint32 wrapperRet2 = E2EPW\_Read2\_<p>\_<o>(Instance, AppDataEl);

Contrary to step R2 RTE is not read. Both read steps use the same data from RTE.

Std\_ReturnType plausibilityChecks = E2E\_E\_OK, retRteRead = E2E\_E\_OK;

225 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

((wrapperRet1>>24)&0xFF != E2EPW\_STATUS\_OK))

if(wrapperRet1 != 0) swc\_error\_handler(wrapperRet1);

if( ((wrapperRet1 )&0xFF != 0) ||

swc\_error\_handler(wrapperRet1);

**B.1.9.3.3 Receiver - E2EPW\_Read2**

**B.1.9.3.3.1 Step R10 - skipped**

Value unused to numbering consistency.

Step R11: Application calls the wrapper again.

**B.1.9.3.3.3 Step R12 - partially skipped**

/\* example of possible plausibility checks \*/

return (E2E\_E\_INPUTERR\_NULL);

There is only checking for parameters:

if (AppDataEl == NULL) {

/\* redundant \*/

) {

Read2\_<p>\_<o>().

**B.1.9.3.3.2 Step R11**

...

}

}

**B.1.9.3.3.4 Steps R13**

**B.1.9.3.3.5 Steps R14**

**B.1.9.3.3.6 Step R15**

**B.1.9.3.3.7 Step R16**

**B.1.9.3.3.8 Step R17**

**B.1.9.3.3.9 Step R18**

**B.1.9.3.3.10 Step R19**

Case A (complex data type):

function E2EPW\_Read1\_<p>\_<o>()).

o>, Data\_<p>\_<o>);

function E2EPW\_Read1\_<p>\_<o>()).

R7(of function E2EPW\_Read1\_<p>\_<o>()).

Step R8: The E2E wrapper returns to the application.

(from Read1 and from Read2) and consumes them.

uint32)(State2\_<p>\_<o>.Status)<<24 );

Step R13: contrary to R3, NewDataAvailable is always set.

State2\_<p>\_<o>.NewDataAvailable = TRUE;

/\* set always to true, because Rte\_Read is not invoked. \*/

Thestep R14 (of function E2EPW\_Read2\_<p>\_<o>()) is 100% identical toStep R4 (of

Step R15: E2E Protection Wrapper calls the E2E library to check the data element.

The step R16 (of function E2EPW\_Read2\_<p>\_<o>()) is 100% identical toStep R6 (of

The step R17 (of function E2EPW\_Read2\_<p>\_<o>()) are 100% identical to Step

return ( (retRteRead) | (retE2ECheck<<16) | (plausibilityChecks<<8) | (

Step R19: Application reads the values from the complex data type, compares them

226 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

Std\_ReturnType retE2ECheck = E2E\_P01Check(Config2\_<p>\_<o>, State2\_<p>\_<

/\* copy values from data element \*/ uint16 targetSpeed2 = AppDataEl->speed; uint8 targetAccel2 = AppDataEl->accel;

and Read2 \*/

wrapperRet2);

wrapperRet2);

wrapperRet2);

/\* copy values from data element \*/

and Read2 \*/

wrapperRet2);

wrapperRet2);

wrapperRet2);

<span id="page-226-0"></span>**B.2 COM E2E Callouts**

which are protected and checked by E2E Library.

/\* copy values from data element \*/

uint8 targetAccel2 = AppDataEl[1] >> 4;

/\* check if E2EPW\_Read2 was successful \*/

if(wrapperRet2 != 0) swc\_error\_handler(wrapperRet2);

Case B (array):

/\* check if E2EPW\_Read2 was successful \*/

if(wrapperRet2 != 0) swc\_error\_handler(wrapperRet2);

/\* Check if both Read1 and Read2 report the same status. In particular, byte2 of ret1 and ret2 shall be identical. If not, then it means that there is a disagreement on evaluation of data between Read1

if(wrapperRet2 != wrapperRet1) swc\_error\_handlerR(wrapperRet1,

/\* check for corruption of AppDataEl after CRC has been checked \*/ if(targetSpeed2 != targetSpeed1) swc\_error\_handlerR(wrapperRet1,

if(targetAccel2 != targetAccel1) swc\_error\_handlerR(wrapperRet1,

uint16 targetSpeed2 = (AppDataEl[2]) | (AppDataEl[3]<<8 & 0x0F);

if(wrapperRet2 != wrapperRet1) swc\_error\_handlerR(wrapperRet1,

/\* check for corruption of AppDataEl after CRC has been checked \*/ if(targetSpeed2 != targetSpeed1) swc\_error\_handlerR(wrapperRet1,

if(targetAccel2 != targetAccel1) swc\_error\_handlerR(wrapperRet1,

/\* consume targetSpeed1/targetSpeed2 and targetAccel1/targetAccel2\*/

In this approach, the E2E communication protection protects the data exchange between COM modules. The protection is done at the level of COM's signal groups,

227 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

/\* Check if both Read1 and Read2 report the same status. In particular, byte2 of ret1 and ret2 shall be identical. If not, then it means that there is a disagreement on evaluation of data between Read1

/\* consume targetSpeed1/targetSpeed2 and targetAccel1/targetAccel2\*/

This solution works with all communication models, multiplicities offered by RTE for

The callout invokes the E2E Library,once for each E2E-protected signal group ina given

This solution can be used in the systems where the integrity of operation of COM and

For each I-PDU, there is a separate callout function. Each I-PDU callout function "knows" if and how each signal group of the I-PDU needs to be protected/checked. This means that the callout invokes the E2E Library functions with appropriate settings and state parameters. The E2E Library does now "know" signal groups and their settings - entire information is passed as function parameters to E2E library functions.

On both receiver and sender side, if a callout returns TRUE, then COM continues. If a COM E2E Callout returns FALSE, then COM stops to process the given I-PDU (in this cycle). The COM E2E Callout returns FALSE if and only if there is an internal error,

The sender callout always TRUE if there are no runtime errors detected (e.g. wrong parameter), otherwise FALSE. The receiver callout receiver returns TRUE if there are no runtime errors detected and the result of the check is either E2E\_P02STATUS\_OK

The diagram below summarizes the COM E2E Callout solution on the sender side. The SW-C is completely not impacted, and only additional activities in COM is invocation of the generated callout (step 6). If the return value from the callout is TRUE, then the IpduData modified by E2E Library is then transmitted by PDU router. If false, then

228 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

e.g. program flow error, data corruption error in E2E Lib.

COM stops further processing of this I-PDU in this cycle.

or E2E\_P02STATUS\_OKSOMELOST.

inter-ECU communication.

<span id="page-227-0"></span>**B.2.1 Functional overview**

I-PDU.

RTE is provided.

**Figure B.24: Callout - overall flow - P-port**

The diagram below summarizes the COM E2E Callout solution. The very important step is that the E2E Library overwrites CRC byte in the signal group by the check status bits (E2E\_PXXCheckStateType). Then, this overwritten CRC byte is converted by COM to signals and then by RTE to data elements. As a result, the SW-C receives

**Figure B.25: Callout - overall flow - R-port**

229 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

in the CRC data element the E2E check bits, and not the CRC value.

On the sender COM side, when the I-PDU has been built from signals and the conversions (e.g. Endianness) have taken place, and the I-PDU is ready, then COM calls a callout function. There is a separate callout for each I-PDU (if defined). Once the callout returns, COM invokes the PDU Router to transmit the data (fuction PduR\_Com

The callout function is generated to protect the signal groups of one I-PDU and simply invokes the E2E Library(once per each E2E-protected signal group) with the correct hard-coded settings. The hard-coded settings have been generated from the settings

When the callout returns TRUE, COM invokes PduR\_ComTransmit(), to route the I-

**Figure B.26: Callout - sequence - sending**

boolean <IPDU\_CalloutName> (PduIdType TxPduId, const PduInfoType\* PduInfoPtr)

230 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

According to COM SWS, the callouts shall conform to the following syntax:

<span id="page-229-0"></span>**B.2.1.1 Sending/Calling**

described in the previous section.

PDU through the network.

Transmit).

<span id="page-230-1"></span>**[UC\_E2E\_00250]** dThe transmission callout for usage with E2E shall be the following:

For example, the callout to protect the I-PDU with handle 21 shall have the name IPDU\_

On the receiver COM side, when the I-PDU is available at PDU Router, PDU Router invokes COM's function COM\_RxIndication(). COM then calls the generated I-PDU callout (if configured for the given I-PDU). The callout, generated specifically for that I-PDU, calls the E2E Library with specific parameters (once for each E2E-protected signal group). The E2E Library executes the checks and stores the check results in the

Once E2E Library check function returns, the callout copies the status into the CRC

**Figure B.27: Callout - sequence - reception**

231 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

byte, so that it can be analyzed, if needed, by receiver SW-C.

IPDU\_E2EProtect\_<IPDU ID>(PduIdType TxPduId, PduInfoType\* PduInfoPtr).

E2EProtect\_21().c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-230-0"></span>**B.2.1.2 Reception**

status.

<span id="page-231-1"></span>**[UC\_E2E\_00251]** dThe reception callout for usage with E2E shall be the following:

For example, the callout to protect the signal groups inan I-PDU with handle 21 shall

Note: Different releases of AUTOSAR have different names for COM classes. The text description below is generalized to fit to different releases, but the diagrams are slightly

The information how each signal group needs to be protected (e.g. which E2E Profile, which offset) is defined in [\[8,](#page-15-10) System Template] , [\[9,](#page-15-11) Software Component Template] and [\[10,](#page-15-12) Specification of ECU Configuration]. This configuration information is used to

By means of the settings defined by AUTOSAR templates, it is possible to generate the

different (main differences are different names of classes and objects).

The configuration is done in the following configuration areas:

• Definition of I-PDU details (ECU configuration)

The four above steps are described in more details below.

• Definition of E2E settings ([\[9,](#page-15-11) Software Component Template])

• Association of I-PDUs to E2E protection settings (system template).

First, according to System Template, the I-PDUs exchanged by COM are defined.

Secondly, according to Software Component Template, for each signal group to be protected, the classes EndToEndProtection and EndToEndDescription are defined. The

Thirdly, according to System Template, each I-PDU to be protected is associated to a

Fourth, after the extraction of ECU configuration, according to ECU configuration, the I-PDU handles (numerical I-PDU identifers) and callout functions are defined. COM requires that there is a separate callout function for each I-PDU (separate piece of

Allconfiguration options needed to generate the COM callouts automatically is available in AUTOSAR methodology. For each I-PDU to be protected/checked, a separate callout

<span id="page-231-2"></span>**[UC\_E2E\_00270]** dThe COM E2E callout shall be generated for the I-PDU for which

232 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

routine shall be genrated, which invokes E2E Library (once or several times).

the corresponding EndToEnd\* metaclasses are defined.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

IPDU\_E2ECheck\_<IPDU ID>(PduIdType RxPduId, PduInfoType\* PduInfoPtr).

have the name IPDU\_E2ECheck\_21().c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

<span id="page-231-0"></span>**B.2.2 Methodology**

generate the callout functions.

COM callouts for invoking the E2E Library.

• Definition of I-PDUs (system template)

settings include information like CRC offset.

corresponding EndToEndProtection.

code).

<span id="page-232-0"></span>**[UC\_E2E\_00290]** dIf the E2EProtection is done via COM Callouts then the EndToEnd

**Figure B.28: Release R4.0.1 and newer: COM Callouts Configuration (hardcopy from**

Note that in R3.2 (contrary to >=R4.0), the ISignalIPdu is called "SignalIPdu" and it

**–** ISignalIPdu.unusedBitPattern: bits that are not used in an I-PDU,

233 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

**–** ISignalToIPduMapping.startPosition: offset in bits of a signal in the I-PDU,

• ISignalToIPduMapping: describes the mapping of signals to I-PDUs,

**DOC\_PduEndToEndProtection)**

The important settings are:

inherits the unusedBitPattern attribute from IPdu.

• ISignalIPdu (represents an I-PDU)

ProtectionISignalIPdu shall be defined.c*[\(RS\\_E2E\\_08528\)](#page-19-0)*

• EndToEndProtectionISignalIPdu: association of one E2E protection to a one I-

ISignalIPdu.unusedBitPattern is not used by E2E COM callouts, because they are set

Note that the code examples for the COM E2E callouts are for the case when there is one signal group in the I-PDU. In general, it is possible to have N signal groups in an I-PDU and M signal groups protected by E2E, where 0<= M <= N. In such a case, the callout invokes E2E Library functions M times (for each of the protected signal group).

boolean IPDU\_E2EProtect\_21 (PduIdType RxPduId, PduInfoPtr \*){

static E2E\_P01ConfigType Cfg\_Write\_21 = { 64, 21,

static E2E\_P01ProtectStateType Sta\_Write\_21 = {0};

/\* return TRUE if no error in protect function \*/

static E2E\_P01ConfigType Cfg\_Read\_21 = { 64, 21,

E2E\_P01\_DATAID\_BOTH, 1, 0, 8 };

Sta\_Read\_21.NewDataAvailable = TRUE;

E2E\_P01STATUS\_NONEWDATA};

IPduInfo->SduDataPtr);

counter tolerance \*/

return TRUE;

boolean IPDU\_E2ECheck\_21 (PduIdType RxPduId, const PduInfoPtr \*) {

static E2E\_P01CheckStateType Sta\_Read\_21 = {0, 0, TRUE, FALSE,

Std\_ReturnType ret = E2E\_P01Check(Cfg\_Read\_21, Sta\_Read\_21,

/\* If callout is invoked, this means that new data is available At

/\* return TRUE if no error, possibly only some messages lost Within

if(ret == E2E\_OK && (Sta\_Read\_21.Status == E2E\_P01STATUS\_OK || Sta\_Read\_21.Status == E2E\_P02STATUS\_OKSOMELOST) ) {

234 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

E2E\_P01\_DATAID\_BOTH, 1, 0, 8 };

IPduInfo->SduDataPtr);

return (ret != 0);

/\* At first run, instantiate the structures and set the init Values

Std\_ReturnType ret = E2E\_P01Protect(& Cfg\_Write\_21, & Sta\_Write\_21,

/\* At first run, instantiate the structures and set the init values

by COM and E2E COM callouts operate on the same buffers.

**–** EndToEndProtectionISignalIPdu.dataOffset: offset in bits of the signal group

PDU and to one signal group,

in the I-PDU.

<span id="page-233-0"></span>**B.2.3 Code Example**

\*/

\*/

COM \*/

} else {

Transmitter

}

Receiver

<span id="page-234-0"></span>**B.3 Provision of the Protection Wrapper Interface on a ECU with**

In case an ECU can provide a safe hardware, COM Layer and RTE, it is possible to integrate SWCs which require the E2E Protection Wrapper interfaces by using a direct mapping of E2E Wrapper interfaces to RTE interfaces and perform the E2E protection according to the "COM Callout" approach. By this approach compatibility between the two solutions "E2E Protection Wrapper" and "COM Callout" is achieved. This implies that the CRC and Ctr fields are not yet filled on RTE level in Tx direction. For Rx direction the CRC and Ctr on RTE level are already evaluated by COM and filled with status information and thus do not contain the PDU checksum and counter anymore.

Caveat: The E2E wrapper approach involves technologies that are not subjected to the AUTOSAR standard and is superseded by the superior E2E transformer approach (which is fully standardized by AUTOSAR). Hence, new projects (without legacy constraints due to carry-over parts) shall use the fully standardized E2E transformer ap-

In this scenario, the RTE is considered safety-related. COM is QM. The RTE does the serialization of data elements into one dynamic-size signal, then RTE calls E2E to

This solution is out-of-box, which means that AUTOSAR needs to be configured, but

235 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

protect it. Then, RTE provides this E2E-protected dynamic-size signal to COM.

<span id="page-234-1"></span>**B.4 Protection at RTE level through E2E Transformer**

there is no need of integrator code for the E2E invocation.

This scenario is specified in details in SWS E2E Transformer.

return FALSE;

**COM Callout solution**

}

}

proach.

<span id="page-235-0"></span>**C Not applicable requirements**

*[08521,](#page-30-6) [SRS\\_LIBS\\_08525,](#page-30-7) [SRS\\_LIBS\\_08526\)](#page-30-8)*

236 of 236 Document ID 428: AUTOSAR\_SWS\_E2ELibary

<span id="page-235-1"></span>**[SWS\_E2E\_NA\_00294]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00005,](#page-22-6) [SRS\\_BSW\\_00006,](#page-22-7) [SRS\\_BSW\\_00007,](#page-22-8) [SRS\\_BSW\\_00009,](#page-22-9) [SRS\\_BSW\\_00010,](#page-22-10) [SRS\\_BSW\\_00160,](#page-22-11) [SRS\\_BSW\\_00161,](#page-22-12) [SRS\\_BSW\\_00162,](#page-22-13) [SRS\\_-](#page-22-14) [BSW\\_00164,](#page-22-14) [SRS\\_BSW\\_00168,](#page-22-15) [SRS\\_BSW\\_00172,](#page-23-1) [SRS\\_BSW\\_00300,](#page-23-2) [SRS\\_-](#page-23-3) [BSW\\_00301,](#page-23-3) [SRS\\_BSW\\_00302,](#page-23-4) [SRS\\_BSW\\_00304,](#page-23-5) [SRS\\_BSW\\_00305,](#page-23-6) [SRS\\_-](#page-23-7) [BSW\\_00306,](#page-23-7) [SRS\\_BSW\\_00307,](#page-23-8) [SRS\\_BSW\\_00308,](#page-23-9) [SRS\\_BSW\\_00309,](#page-23-10) [SRS\\_-](#page-23-11) [BSW\\_00310,](#page-23-11) [SRS\\_BSW\\_00312,](#page-23-12) [SRS\\_BSW\\_00314,](#page-23-13) [SRS\\_BSW\\_00318,](#page-23-14) [SRS\\_-](#page-23-15) [BSW\\_00321,](#page-23-15) [SRS\\_BSW\\_00325,](#page-23-16) [SRS\\_BSW\\_00327,](#page-23-17) [SRS\\_BSW\\_00328,](#page-23-18) [SRS\\_-](#page-23-19) [BSW\\_00330,](#page-23-19) [SRS\\_BSW\\_00331,](#page-24-4) [SRS\\_BSW\\_00333,](#page-24-5) [SRS\\_BSW\\_00334,](#page-24-6) [SRS\\_-](#page-24-7) [BSW\\_00335,](#page-24-7) [SRS\\_BSW\\_00336,](#page-24-8) [SRS\\_BSW\\_00339,](#page-24-0) [SRS\\_BSW\\_00341,](#page-24-9) [SRS\\_-](#page-24-10) [BSW\\_00342,](#page-24-10) [SRS\\_BSW\\_00343,](#page-24-11) [SRS\\_BSW\\_00346,](#page-24-12) [SRS\\_BSW\\_00347,](#page-24-13) [SRS\\_-](#page-24-14) [BSW\\_00348,](#page-24-14) [SRS\\_BSW\\_00350,](#page-24-15) [SRS\\_BSW\\_00351,](#page-24-16) [SRS\\_BSW\\_00353,](#page-24-17) [SRS\\_-](#page-24-18) [BSW\\_00357,](#page-24-18) [SRS\\_BSW\\_00358,](#page-24-19) [SRS\\_BSW\\_00359,](#page-25-1) [SRS\\_BSW\\_00360,](#page-25-2) [SRS\\_-](#page-25-0) [BSW\\_00369,](#page-25-0) [SRS\\_BSW\\_00373,](#page-25-3) [SRS\\_BSW\\_00374,](#page-25-4) [SRS\\_BSW\\_00375,](#page-25-5) [SRS\\_-](#page-25-6) [BSW\\_00377,](#page-25-6) [SRS\\_BSW\\_00378,](#page-25-7) [SRS\\_BSW\\_00379,](#page-25-8) [SRS\\_BSW\\_00380,](#page-25-9) [SRS\\_-](#page-25-10) [BSW\\_00383,](#page-25-10) [SRS\\_BSW\\_00384,](#page-25-11) [SRS\\_BSW\\_00385,](#page-25-12) [SRS\\_BSW\\_00386,](#page-25-13) [SRS\\_-](#page-25-14) [BSW\\_00388,](#page-25-14) [SRS\\_BSW\\_00389,](#page-25-15) [SRS\\_BSW\\_00390,](#page-25-16) [SRS\\_BSW\\_00392,](#page-25-17) [SRS\\_-](#page-25-18) [BSW\\_00393,](#page-25-18) [SRS\\_BSW\\_00394,](#page-25-19) [SRS\\_BSW\\_00395,](#page-26-0) [SRS\\_BSW\\_00396,](#page-26-1) [SRS\\_-](#page-26-2) [BSW\\_00397,](#page-26-2) [SRS\\_BSW\\_00398,](#page-26-3) [SRS\\_BSW\\_00399,](#page-26-4) [SRS\\_BSW\\_00400,](#page-26-5) [SRS\\_-](#page-26-6) [BSW\\_00401,](#page-26-6) [SRS\\_BSW\\_00402,](#page-26-7) [SRS\\_BSW\\_00403,](#page-26-8) [SRS\\_BSW\\_00404,](#page-26-9) [SRS\\_-](#page-26-10) [BSW\\_00405,](#page-26-10) [SRS\\_BSW\\_00406,](#page-26-11) [SRS\\_BSW\\_00407,](#page-26-12) [SRS\\_BSW\\_00408,](#page-26-13) [SRS\\_-](#page-26-14) [BSW\\_00409,](#page-26-14) [SRS\\_BSW\\_00410,](#page-26-15) [SRS\\_BSW\\_00411,](#page-27-0) [SRS\\_BSW\\_00413,](#page-27-1) [SRS\\_-](#page-27-2) [BSW\\_00414,](#page-27-2) [SRS\\_BSW\\_00415,](#page-27-3) [SRS\\_BSW\\_00416,](#page-27-4) [SRS\\_BSW\\_00417,](#page-27-5) [SRS\\_-](#page-27-6) [BSW\\_00419,](#page-27-6) [SRS\\_BSW\\_00422,](#page-27-7) [SRS\\_BSW\\_00423,](#page-27-8) [SRS\\_BSW\\_00424,](#page-27-9) [SRS\\_-](#page-27-10) [BSW\\_00425,](#page-27-10) [SRS\\_BSW\\_00426,](#page-27-11) [SRS\\_BSW\\_00427,](#page-27-12) [SRS\\_BSW\\_00428,](#page-27-13) [SRS\\_-](#page-27-14) [BSW\\_00429,](#page-27-14) [SRS\\_BSW\\_00432,](#page-27-15) [SRS\\_BSW\\_00433,](#page-27-16) [SRS\\_BSW\\_00437,](#page-27-17) [SRS\\_-](#page-27-18) [BSW\\_00438,](#page-27-18) [SRS\\_BSW\\_00439,](#page-28-0) [SRS\\_BSW\\_00440,](#page-28-1) [SRS\\_BSW\\_00441,](#page-28-2) [SRS\\_-](#page-28-3) [BSW\\_00447,](#page-28-3) [SRS\\_BSW\\_00448,](#page-28-4) [SRS\\_BSW\\_00449,](#page-28-5) [SRS\\_BSW\\_00450,](#page-28-6) [SRS\\_-](#page-28-7) [BSW\\_00451,](#page-28-7) [SRS\\_BSW\\_00452,](#page-28-8) [SRS\\_BSW\\_00453,](#page-28-9) [SRS\\_BSW\\_00454,](#page-28-10) [SRS\\_-](#page-28-11) [BSW\\_00456,](#page-28-11) [SRS\\_BSW\\_00457,](#page-28-12) [SRS\\_BSW\\_00458,](#page-28-13) [SRS\\_BSW\\_00459,](#page-28-14) [SRS\\_-](#page-28-15) [BSW\\_00460,](#page-28-15) [SRS\\_BSW\\_00461,](#page-28-16) [SRS\\_BSW\\_00462,](#page-28-17) [SRS\\_BSW\\_00463,](#page-28-18) [SRS\\_-](#page-28-19) [BSW\\_00464,](#page-28-19) [SRS\\_BSW\\_00465,](#page-28-20) [SRS\\_BSW\\_00466,](#page-28-21) [SRS\\_BSW\\_00467,](#page-28-22) [SRS\\_-](#page-29-0) [BSW\\_00469,](#page-29-0) [SRS\\_BSW\\_00470,](#page-29-1) [SRS\\_BSW\\_00471,](#page-29-2) [SRS\\_BSW\\_00472,](#page-29-3) [SRS\\_-](#page-29-4) [BSW\\_00473,](#page-29-4) [SRS\\_BSW\\_00477,](#page-29-5) [SRS\\_BSW\\_00478,](#page-29-6) [SRS\\_BSW\\_00479,](#page-29-7) [SRS\\_-](#page-29-8) [BSW\\_00480,](#page-29-8) [SRS\\_BSW\\_00481,](#page-29-9) [SRS\\_BSW\\_00482,](#page-29-10) [SRS\\_BSW\\_00483,](#page-29-11) [SRS\\_-](#page-29-12) [LIBS\\_00001,](#page-29-12) [SRS\\_LIBS\\_00002,](#page-29-13) [SRS\\_LIBS\\_00003,](#page-29-14) [SRS\\_LIBS\\_00004,](#page-29-15) [SRS\\_LIBS\\_-](#page-29-16) [00005,](#page-29-16) [SRS\\_LIBS\\_00007,](#page-29-17) [SRS\\_LIBS\\_00008,](#page-29-18) [SRS\\_LIBS\\_00009,](#page-29-19) [SRS\\_LIBS\\_00010,](#page-29-20) [SRS\\_LIBS\\_00011,](#page-29-21) [SRS\\_LIBS\\_00012,](#page-29-22) [SRS\\_LIBS\\_00013,](#page-30-0) [SRS\\_LIBS\\_00015,](#page-30-1) [SRS\\_-](#page-30-2) [LIBS\\_00016,](#page-30-2) [SRS\\_LIBS\\_00017,](#page-30-3) [SRS\\_LIBS\\_00018,](#page-30-4) [SRS\\_LIBS\\_08518,](#page-30-5) [SRS\\_LIBS\\_-](#page-30-6)*